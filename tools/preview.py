#!/usr/bin/env python3
"""tools/preview.py [out_dir] — renders the device panel and the PERF VIEW window as SVG (+ PNG via qlmanage) in a busy
demo state taken from rytmswitcher.js (tools/preview_state.js), so the layout can be looked at without Max or Live.

An approximation: Arial text, flat live.* controls. Message routing is traced from the generated patcher, so a
selector that is not wired to its box shows up as un-updated placeholder text.
"""
import html, json, os, subprocess, sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
sys.path.insert(0, ROOT)
import build_rytm_switcher as b  # noqa: E402

SCALE = 2


def rgb(c):
    return f"rgb({int(c[0] * 255)},{int(c[1] * 255)},{int(c[2] * 255)})", (c[3] if len(c) > 3 else 1)


def trace(patcher):
    """box id -> {msg: values} from the route boxes fed by js outlet 1 or [r ---rsw.ui]."""
    boxes = {x["box"]["id"]: x["box"] for x in patcher["boxes"]}
    out = {}
    for ln in patcher["lines"]:
        out.setdefault(ln["patchline"]["source"][0], []).append(ln["patchline"])
    feeds = {}
    for bid, bx in boxes.items():
        if not bx.get("text", "").startswith("route ") or bx["text"] == "route set":
            continue
        sels = bx["text"].split()[1:]
        for pl in out.get(bid, []):
            sel = sels[pl["source"][1]] if pl["source"][1] < len(sels) else None
            dst = boxes[pl["destination"][0]]
            if dst.get("text") == "prepend set":
                for pl2 in out.get(dst["id"], []):
                    feeds.setdefault(pl2["destination"][0], []).append((sel, "text"))
            else:
                feeds.setdefault(dst["id"], []).append((sel, "style"))
    return boxes, feeds


def render(patcher, w, h, state):
    boxes, feeds = trace(patcher)
    # square canvas: Quick Look thumbnails are square, so the panel is drawn at the top of one
    svg = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{w * SCALE}" height="{w * SCALE}" viewBox="0 0 {w} {w}">',
           f'<rect width="{w}" height="{h}" fill="#1e1f20"/>']
    for x in reversed(patcher["boxes"]):                # Max draws the first box on top
        bx = x["box"]
        if not bx.get("presentation") or bx.get("hidden"):
            continue
        X, Y, W_, H_ = bx["presentation_rect"]
        attrs, text = dict(bx), bx.get("text", "")
        for sel, kind in feeds.get(bx["id"], []):
            if kind == "text" and sel in state:
                text = " ".join(str(v) for v in state[sel])
            for msg in ("set", "textcolor", "bgfillcolor", "bordercolor"):
                if kind == "style" and f"{sel} {msg}" in state:
                    v = state[f"{sel} {msg}"]
                    if msg == "set":
                        text = v[0]
                    else:
                        attrs[{"textcolor": "textcolor", "bgfillcolor": "bgfillcolor_color", "bordercolor": "bordercolor"}[msg]] = v
        mc = bx["maxclass"]
        if mc == "panel":
            fill, op = rgb(attrs.get("bgfillcolor_color", [0, 0, 0, 1]))
            stroke, _ = rgb(attrs.get("bordercolor", [0, 0, 0, 1]))
            svg.append(f'<rect x="{X}" y="{Y}" width="{W_}" height="{H_}" rx="2" fill="{fill}" fill-opacity="{op}" '
                       f'stroke="{stroke}" stroke-width="{attrs.get("border", 0)}"/>')
            continue
        fs = bx.get("fontsize", 10)
        if mc in b_controls():
            svg.append(f'<rect x="{X}" y="{Y}" width="{W_}" height="{H_}" fill="#3a3b3c" stroke="#555"/>')
            if mc == "live.tab":
                items = bx["saved_attribute_attributes"]["valueof"]["parameter_enum"]
                cw = W_ / len(items)
                sel_i = int(state.get("bank" if len(items) == 8 else "ptn", [0])[0])
                for i, it in enumerate(items):
                    if i == sel_i:
                        svg.append(f'<rect x="{X + cw * i}" y="{Y}" width="{cw}" height="{H_}" fill="rgb(242,107,38)"/>')
                    svg.append(f'<line x1="{X + cw * i}" y1="{Y}" x2="{X + cw * i}" y2="{Y + H_}" stroke="#222"/>')
                    svg.append(txt(X + cw * i + cw / 2, Y, H_, fs, it, "#ddd", "middle"))
                continue
            if mc == "live.numbox":
                text = text or {"BPM": "124.00", "Kit": "8", "Ch": "14"}.get(bx.get("varname"), "0")
            if mc == "umenu":
                text = "008  DORCULA BRK 08"
            svg.append(txt(X + (W_ / 2 if mc == "live.text" else 4), Y, H_, fs, text or "", "#ddd",
                           "middle" if mc == "live.text" else "start"))
            continue
        col, op = rgb(attrs.get("textcolor", [1, 1, 1, 1]))
        anchor = "middle" if bx.get("textjustification") == 1 else "start"
        tx = X + W_ / 2 if anchor == "middle" else X + 1
        svg.append(txt(tx, Y, H_, fs, text, col, anchor, bold=bx.get("fontface") == 1, width=W_))
    svg.append("</svg>")
    return "\n".join(svg)


def b_controls():
    return {"live.text", "live.tab", "live.numbox", "umenu"}


def txt(x, y, h, fs, text, col, anchor, bold=False, width=None):
    weight = ' font-weight="bold"' if bold else ""
    lines = [text]
    if width and len(text) * fs * 0.55 > width:            # naive word wrap, like a multi-line comment
        lines, cur = [], ""
        for word in text.split(" "):
            if len((cur + " " + word).strip()) * fs * 0.55 > width:
                lines.append(cur); cur = word
            else:
                cur = (cur + " " + word).strip()
        lines.append(cur)
    out = []
    for i, ln in enumerate(lines):
        ty = y + fs * 1.0 + i * fs * 1.2 if len(lines) > 1 else y + h / 2 + fs * 0.36
        out.append(f'<text x="{x}" y="{ty:.1f}" font-family="Arial" font-size="{fs}" fill="{col}" '
                   f'text-anchor="{anchor}"{weight}>{html.escape(ln)}</text>')
    return "\n".join(out)


def main():
    out_dir = sys.argv[1] if len(sys.argv) > 1 else "/tmp/rytm-switcher-preview"
    os.makedirs(out_dir, exist_ok=True)
    state = json.loads(subprocess.check_output(["node", os.path.join(ROOT, "tools", "preview_state.js")]))
    state.update({"bank": [1], "ptn": [4]})
    dev = b.build()["patcher"]
    perf = next(x["box"]["patcher"] for x in dev["boxes"] if x["box"].get("text") == "p perf")
    for name, p, w, h in (("device", dev, b.W, b.H), ("perf", perf, b.PERF_W, b.PERF_H)):
        path = os.path.join(out_dir, f"{name}.svg")
        open(path, "w").write(render(p, w, h, state))
        # Quick Look renders a square thumbnail: the panel sits at the top of <name>.png, the rest is blank
        subprocess.run(["qlmanage", "-t", "-s", str(w * SCALE), "-o", out_dir, path], capture_output=True)
        png = os.path.join(out_dir, f"{name}.png")
        os.replace(path + ".png", png)
        print(png)


if __name__ == "__main__":
    main()
