"""python3 -m unittest tests/test_layout.py — geometry and readability of the generated presentation (no Max needed).

Text widths are estimated with Arial at ~0.6 em per character (0.65 em bold), which over-estimates mixed-case text.
"""
import math, os, re, sys, unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
import build_rytm_switcher as b  # noqa: E402

CONTROLS = {"live.text", "live.tab", "live.numbox", "umenu"}
GLYPHS = {b.SOLID, b.HOLLOW}


def pres_boxes(patcher):
    return [x["box"] for x in patcher["boxes"] if x["box"].get("presentation")]


def subpatcher(patcher, text):
    return next(x["box"]["patcher"] for x in patcher["boxes"] if x["box"].get("text") == text)


def overlap(r1, r2):
    return r1[0] < r2[0] + r2[2] and r2[0] < r1[0] + r1[2] and r1[1] < r2[1] + r2[3] and r2[1] < r1[1] + r1[3]


def inside(inner, outer):
    return (inner[0] >= outer[0] and inner[1] >= outer[1]
            and inner[0] + inner[2] <= outer[0] + outer[2] and inner[1] + inner[3] <= outer[1] + outer[3])


def label(bx):
    return f"{bx['maxclass']} {bx.get('text', bx.get('varname', ''))!r} {bx['presentation_rect']}"


class Layout:
    """Shared checks; subclasses set self.patcher, self.size and the zone panels."""

    def zones(self):
        return [x for x in pres_boxes(self.patcher) if x["maxclass"] == "panel" and x["presentation_rect"][3] >= 100
                and not x.get("hidden")]

    def items(self):
        return [x for x in pres_boxes(self.patcher) if x["maxclass"] != "panel"]

    def test_inside_bounds_and_zones(self):
        w, h = self.size
        zones = self.zones()
        for x in pres_boxes(self.patcher):
            self.assertTrue(inside(x["presentation_rect"], [0, 0, w, h]), label(x))
        for x in self.items():
            self.assertTrue(any(inside(x["presentation_rect"], z["presentation_rect"]) for z in zones), label(x))

    def test_no_overlap(self):
        items = self.items()
        for i, a in enumerate(items):
            for c in items[i + 1:]:
                self.assertFalse(overlap(a["presentation_rect"], c["presentation_rect"]), f"{label(a)} x {label(c)}")

    def test_readability_floor(self):
        for x in self.items():
            fs, (_, _, w, h) = x.get("fontsize"), x["presentation_rect"]
            self.assertGreaterEqual(fs, 9, label(x))
            if x["maxclass"] in CONTROLS:
                self.assertGreaterEqual(h, 16, label(x))
            if x.get("text") in GLYPHS:
                self.assertGreaterEqual(fs * 0.3, 3.5, "LED radius " + label(x))

    def test_static_text_fits(self):
        for x in self.items():
            if x["maxclass"] != "comment" or x.get("text") in GLYPHS or not x.get("text"):
                continue
            fs, (_, _, w, h), text = x["fontsize"], x["presentation_rect"], x["text"]
            em = 0.65 if x.get("fontface") == 1 else 0.6
            self.assertGreaterEqual(h, fs * 1.15, "height " + label(x))
            lines = math.ceil(len(text) * fs * em / w)
            self.assertLessEqual(lines * fs * 1.2, h, "text " + label(x))


class DeviceLayout(Layout, unittest.TestCase):
    patcher = b.build()["patcher"]
    size = (b.W, b.H)

    def test_device_width(self):
        self.assertEqual(self.patcher["devicewidth"], b.W)
        self.assertEqual(self.patcher["openrect"][2], b.W)
        self.assertLessEqual(b.W, 1400, "stays beside other devices on a laptop screen (report §1)")

    def test_state_words(self):
        by_text = {x.get("text"): x for x in self.items()}
        self.assertGreaterEqual(by_text["ACTIVE  —"]["fontsize"], 14)
        for t in ("arming…", "ARMING", "NOT CONNECTED", "selected kit 1"):
            self.assertGreaterEqual(by_text[t]["fontsize"], 12, t)
        bpm = next(x for x in self.items() if x.get("varname") == "BPM")
        self.assertGreaterEqual(bpm["fontsize"], 18)

    def test_push_bank_names_are_automated_parameters(self):
        params = {}
        for x in self.patcher["boxes"]:
            v = x["box"].get("saved_attribute_attributes", {}).get("valueof")
            if v:
                params[v["parameter_longname"]] = v
        for name in (n for n in b.BANK if n != "-"):
            self.assertIn(name, params)
            self.assertEqual(params[name]["parameter_invisible"], 0, name + " must be Automated and Stored")
            self.assertEqual(params[name]["parameter_shortname"], name, name + ": short == long, whichever live.banks matches")
        self.assertEqual(len(b.BANK), 8)

    def test_every_js_display_selector_is_routed(self):
        js = open(os.path.join(os.path.dirname(__file__), "..", b.JS)).read()
        emitted = set(re.findall(r'show(?:Text|Style)\("(\w+)",', js)) | {f"dot{i}" for i in range(16)}
        routes = [x["box"]["text"].split()[1:] for p in (self.patcher, subpatcher(self.patcher, "p perf"))
                  for x in p["boxes"] if x["box"].get("text", "").startswith("route ")]
        routed = set(sum(routes, []))
        self.assertEqual(emitted - routed, set())


class PerfLayout(Layout, unittest.TestCase):
    patcher = subpatcher(b.build()["patcher"], "p perf")
    size = (b.PERF_W, b.PERF_H)

    def test_big_readouts(self):
        sizes = sorted(x["fontsize"] for x in self.items() if x["maxclass"] == "comment")
        self.assertGreaterEqual(sizes[-1], 48)
        flags = next(x["box"]["text"] for x in self.patcher["boxes"] if "window flags float" in x["box"].get("text", ""))
        self.assertIn("window exec", flags)


if __name__ == "__main__":
    unittest.main()
