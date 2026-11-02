{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 1,
   "revision": 5,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   100.0,
   100.0,
   1400.0,
   1100.0
  ],
  "openrect": [
   0.0,
   0.0,
   960.0,
   168.0
  ],
  "bglocked": 0,
  "openinpresentation": 1,
  "default_fontsize": 10.0,
  "default_fontface": 0,
  "default_fontname": "Arial",
  "gridonopen": 1,
  "gridsize": [
   15.0,
   15.0
  ],
  "gridsnaponopen": 1,
  "objectsnaponopen": 1,
  "statusbarvisible": 2,
  "toolbarvisible": 1,
  "lefttoolbarpinned": 0,
  "toptoolbarpinned": 0,
  "righttoolbarpinned": 0,
  "bottomtoolbarpinned": 0,
  "toolbars_unpinned_last_save": 0,
  "tallnewobj": 0,
  "boxanimatetime": 200,
  "enablehscroll": 1,
  "enablevscroll": 1,
  "devicewidth": 960.0,
  "description": "Rytm Switcher \u2014 Analog Rytm MKII pattern and kit switcher. Bank/pattern selection by Program Change with the loaded pattern read back from the unit (loaded vs queued), kit names scanned from the unit, kit loading through the unofficial sysex work-buffer route. Bank, Pattern and Kit are automatable; clip notes can select patterns. Nothing is transmitted on load or preset restore.",
  "digest": "Analog Rytm pattern and kit switcher",
  "tags": "Analog Rytm Elektron pattern kit program change",
  "style": "",
  "subpatcher_template": "",
  "boxes": [
   {
    "box": {
     "id": "obj-47",
     "maxclass": "comment",
     "patching_rect": [
      150,
      704,
      90,
      12
     ],
     "text": "NOT CONNECTED",
     "presentation": 1,
     "presentation_rect": [
      150,
      4,
      90,
      12
     ],
     "fontsize": 8,
     "fontname": "Arial",
     "textcolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "ignoreclick": 1,
     "hidden": 1
    }
   },
   {
    "box": {
     "id": "obj-46",
     "maxclass": "panel",
     "patching_rect": [
      0,
      700,
      960,
      168
     ],
     "presentation": 1,
     "presentation_rect": [
      0,
      0,
      960,
      168
     ],
     "mode": 0,
     "bgcolor": [
      0.12,
      0.12,
      0.13,
      0.45
     ],
     "bgfillcolor_type": "color",
     "bgfillcolor_color": [
      0.12,
      0.12,
      0.13,
      0.45
     ],
     "border": 0,
     "rounded": 0,
     "ignoreclick": 1,
     "hidden": 1
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "comment",
     "patching_rect": [
      12,
      705,
      70,
      12
     ],
     "text": "PATTERN",
     "presentation": 1,
     "presentation_rect": [
      12,
      5,
      70,
      12
     ],
     "fontsize": 8,
     "fontname": "Arial",
     "textcolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "comment",
     "patching_rect": [
      90,
      704,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      90,
      4,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-4",
     "maxclass": "comment",
     "patching_rect": [
      102,
      706,
      40,
      10
     ],
     "text": "armed",
     "presentation": 1,
     "presentation_rect": [
      102,
      6,
      40,
      10
     ],
     "fontsize": 7,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-5",
     "maxclass": "comment",
     "patching_rect": [
      12,
      723,
      30,
      11
     ],
     "text": "BANK",
     "presentation": 1,
     "presentation_rect": [
      12,
      23,
      30,
      11
     ],
     "fontsize": 7,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-6",
     "maxclass": "live.tab",
     "patching_rect": [
      44,
      721,
      476,
      16
     ],
     "presentation": 1,
     "presentation_rect": [
      44,
      21,
      476,
      16
     ],
     "fontsize": 8,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "mode": 0,
     "spacing_x": 1,
     "spacing_y": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "Bank",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Bank",
       "parameter_longname": "Bank",
       "parameter_type": 2,
       "parameter_invisible": 0,
       "parameter_enum": [
        "A",
        "B",
        "C",
        "D",
        "E",
        "F",
        "G",
        "H"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-7",
     "maxclass": "comment",
     "patching_rect": [
      12,
      745,
      30,
      11
     ],
     "text": "PTN",
     "presentation": 1,
     "presentation_rect": [
      12,
      45,
      30,
      11
     ],
     "fontsize": 7,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "live.tab",
     "patching_rect": [
      44,
      743,
      476,
      16
     ],
     "presentation": 1,
     "presentation_rect": [
      44,
      43,
      476,
      16
     ],
     "fontsize": 8,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "mode": 0,
     "spacing_x": 1,
     "spacing_y": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "Ptn",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Ptn",
       "parameter_longname": "Pattern",
       "parameter_type": 2,
       "parameter_invisible": 0,
       "parameter_enum": [
        "1",
        "2",
        "3",
        "4",
        "5",
        "6",
        "7",
        "8",
        "9",
        "10",
        "11",
        "12",
        "13",
        "14",
        "15",
        "16"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-9",
     "maxclass": "comment",
     "patching_rect": [
      52,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      52,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-10",
     "maxclass": "comment",
     "patching_rect": [
      82,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      82,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-11",
     "maxclass": "comment",
     "patching_rect": [
      112,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      112,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-12",
     "maxclass": "comment",
     "patching_rect": [
      142,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      142,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-13",
     "maxclass": "comment",
     "patching_rect": [
      171,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      171,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-14",
     "maxclass": "comment",
     "patching_rect": [
      201,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      201,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-15",
     "maxclass": "comment",
     "patching_rect": [
      231,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      231,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-16",
     "maxclass": "comment",
     "patching_rect": [
      261,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      261,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "comment",
     "patching_rect": [
      290,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      290,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-18",
     "maxclass": "comment",
     "patching_rect": [
      320,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      320,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-19",
     "maxclass": "comment",
     "patching_rect": [
      350,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      350,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-20",
     "maxclass": "comment",
     "patching_rect": [
      380,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      380,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-21",
     "maxclass": "comment",
     "patching_rect": [
      409,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      409,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-22",
     "maxclass": "comment",
     "patching_rect": [
      439,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      439,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-23",
     "maxclass": "comment",
     "patching_rect": [
      469,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      469,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-24",
     "maxclass": "comment",
     "patching_rect": [
      499,
      760,
      12,
      12
     ],
     "text": "\u25cf",
     "presentation": 1,
     "presentation_rect": [
      499,
      60,
      12,
      12
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.3,
      0.31,
      0.32,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-25",
     "maxclass": "comment",
     "patching_rect": [
      300,
      761,
      220,
      10
     ],
     "text": "\u25cf loaded on the unit    \u25cf queued    \u25cf empty pattern",
     "presentation": 1,
     "presentation_rect": [
      300,
      61,
      220,
      10
     ],
     "fontsize": 6,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-26",
     "maxclass": "comment",
     "patching_rect": [
      12,
      776,
      508,
      16
     ],
     "text": "ACTIVE  \u2014",
     "presentation": 1,
     "presentation_rect": [
      12,
      76,
      508,
      16
     ],
     "fontsize": 11,
     "fontname": "Arial",
     "textcolor": [
      0.88,
      0.89,
      0.9,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-27",
     "maxclass": "comment",
     "patching_rect": [
      12,
      795,
      508,
      13
     ],
     "text": "arming\u2026",
     "presentation": 1,
     "presentation_rect": [
      12,
      95,
      508,
      13
     ],
     "fontsize": 9,
     "fontname": "Arial",
     "textcolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-28",
     "maxclass": "comment",
     "patching_rect": [
      12,
      811,
      508,
      11
     ],
     "text": "",
     "presentation": 1,
     "presentation_rect": [
      12,
      111,
      508,
      11
     ],
     "fontsize": 7,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-29",
     "maxclass": "live.text",
     "patching_rect": [
      12,
      827,
      90,
      17
     ],
     "text": "SEND NOW",
     "presentation": 1,
     "presentation_rect": [
      12,
      127,
      90,
      17
     ],
     "mode": 0,
     "texton": "SEND NOW",
     "fontsize": 8,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "Send",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Send",
       "parameter_longname": "Send",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "0",
        "1"
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-30",
     "maxclass": "live.text",
     "patching_rect": [
      108,
      827,
      100,
      17
     ],
     "text": "SCAN PROJECT",
     "presentation": 1,
     "presentation_rect": [
      108,
      127,
      100,
      17
     ],
     "mode": 0,
     "texton": "SCAN PROJECT",
     "fontsize": 8,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "Scan",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Scan",
       "parameter_longname": "Scan",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "0",
        "1"
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-31",
     "maxclass": "live.text",
     "patching_rect": [
      214,
      827,
      90,
      17
     ],
     "text": "NOTES \u2192 PTN",
     "presentation": 1,
     "presentation_rect": [
      214,
      127,
      90,
      17
     ],
     "mode": 1,
     "texton": "NOTES \u2192 PTN",
     "fontsize": 8,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "NotesToPattern",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "NotesToPattern",
       "parameter_longname": "NotesToPattern",
       "parameter_type": 2,
       "parameter_invisible": 0,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-32",
     "maxclass": "comment",
     "patching_rect": [
      312,
      830,
      34,
      11
     ],
     "text": "PC CH",
     "presentation": 1,
     "presentation_rect": [
      312,
      130,
      34,
      11
     ],
     "fontsize": 7,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-33",
     "maxclass": "live.numbox",
     "patching_rect": [
      346,
      827,
      40,
      17
     ],
     "presentation": 1,
     "presentation_rect": [
      346,
      127,
      40,
      17
     ],
     "fontsize": 8,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "Ch",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Ch",
       "parameter_longname": "PC Channel",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        14
       ],
       "parameter_mmin": 1,
       "parameter_mmax": 16,
       "parameter_unitstyle": 0
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-34",
     "maxclass": "comment",
     "patching_rect": [
      390,
      830,
      130,
      11
     ],
     "text": "= the Rytm's PRG CH IN channel (AUTO \u2192 auto channel)",
     "presentation": 1,
     "presentation_rect": [
      390,
      130,
      130,
      11
     ],
     "fontsize": 6,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-35",
     "maxclass": "comment",
     "patching_rect": [
      12,
      850,
      508,
      11
     ],
     "text": "reading the track's MIDI routing\u2026",
     "presentation": 1,
     "presentation_rect": [
      12,
      150,
      508,
      11
     ],
     "fontsize": 7,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-37",
     "maxclass": "comment",
     "patching_rect": [
      538,
      705,
      60,
      12
     ],
     "text": "KIT",
     "presentation": 1,
     "presentation_rect": [
      538,
      5,
      60,
      12
     ],
     "fontsize": 8,
     "fontname": "Arial",
     "textcolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-38",
     "maxclass": "umenu",
     "patching_rect": [
      538,
      721,
      330,
      16
     ],
     "presentation": 1,
     "presentation_rect": [
      538,
      21,
      330,
      16
     ],
     "fontsize": 8,
     "arrow": 1,
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "items": [
      "(scan the unit for kit names)"
     ],
     "varname": "KitMenu",
     "bgcolor": [
      0.11,
      0.12,
      0.13,
      1.0
     ],
     "textcolor": [
      0.88,
      0.89,
      0.9,
      1.0
     ],
     "bordercolor": [
      0.26,
      0.27,
      0.28,
      1.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-39",
     "maxclass": "comment",
     "patching_rect": [
      874,
      724,
      26,
      11
     ],
     "text": "Kit #",
     "presentation": 1,
     "presentation_rect": [
      874,
      24,
      26,
      11
     ],
     "fontsize": 7,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-40",
     "maxclass": "live.numbox",
     "patching_rect": [
      902,
      721,
      46,
      16
     ],
     "presentation": 1,
     "presentation_rect": [
      902,
      21,
      46,
      16
     ],
     "fontsize": 8,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "varname": "Kit",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "Kit",
       "parameter_longname": "Kit",
       "parameter_type": 1,
       "parameter_invisible": 0,
       "parameter_initial_enable": 1,
       "parameter_initial": [
        1
       ],
       "parameter_mmin": 1,
       "parameter_mmax": 128,
       "parameter_unitstyle": 0
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-41",
     "maxclass": "comment",
     "patching_rect": [
      538,
      742,
      410,
      12
     ],
     "text": "selected kit 1",
     "presentation": 1,
     "presentation_rect": [
      538,
      42,
      410,
      12
     ],
     "fontsize": 8,
     "fontname": "Arial",
     "textcolor": [
      0.88,
      0.89,
      0.9,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "obj-42",
     "maxclass": "live.text",
     "patching_rect": [
      538,
      758,
      160,
      17
     ],
     "text": "LOAD KIT \u2192 WORK BUFFER",
     "presentation": 1,
     "presentation_rect": [
      538,
      58,
      160,
      17
     ],
     "mode": 0,
     "texton": "LOAD KIT \u2192 WORK BUFFER",
     "fontsize": 8,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "LoadKit",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "LoadKit",
       "parameter_longname": "LoadKit",
       "parameter_type": 2,
       "parameter_invisible": 1,
       "parameter_enum": [
        "0",
        "1"
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-43",
     "maxclass": "live.text",
     "patching_rect": [
      704,
      758,
      80,
      17
     ],
     "text": "AUTO-LOAD",
     "presentation": 1,
     "presentation_rect": [
      704,
      58,
      80,
      17
     ],
     "mode": 1,
     "texton": "AUTO-LOAD",
     "fontsize": 8,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "activebgoncolor": [
      0.95,
      0.42,
      0.15,
      1.0
     ],
     "varname": "AutoKit",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_shortname": "AutoKit",
       "parameter_longname": "AutoKit",
       "parameter_type": 2,
       "parameter_invisible": 0,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_initial_enable": 1,
       "parameter_initial": [
        0
       ]
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-44",
     "maxclass": "comment",
     "patching_rect": [
      538,
      780,
      410,
      44
     ],
     "text": "Sysex route (unofficial, verified 2026-10-25): replaces the unsaved work-buffer kit at once, while the sequencer runs or not. The kit SLOT shown on the unit stays the pattern's own, so SAVE KIT on the unit writes into that slot. Unsaved kit edits are lost. Pattern changes recall the pattern's own kit again.",
     "presentation": 1,
     "presentation_rect": [
      538,
      80,
      410,
      44
     ],
     "fontsize": 7,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "linecount": 4
    }
   },
   {
    "box": {
     "id": "obj-45",
     "maxclass": "comment",
     "patching_rect": [
      538,
      828,
      410,
      32
     ],
     "text": "Patterns: Program Change, queued to the pattern end while playing (CHNG). Automate Bank / Pattern / Kit with clip envelopes, or enable NOTES \u2192 PTN: note 0\u2013127 in a clip = pattern A01\u2013H16.",
     "presentation": 1,
     "presentation_rect": [
      538,
      128,
      410,
      32
     ],
     "fontsize": 7,
     "fontname": "Arial",
     "textcolor": [
      0.55,
      0.57,
      0.58,
      1.0
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "linecount": 3
    }
   },
   {
    "box": {
     "id": "obj-48",
     "maxclass": "newobj",
     "patching_rect": [
      400,
      300,
      140,
      22
     ],
     "text": "js rytmswitcher.js",
     "numinlets": 2,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-49",
     "maxclass": "newobj",
     "patching_rect": [
      600,
      220,
      50,
      22
     ],
     "text": "midiin",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "obj-50",
     "maxclass": "newobj",
     "patching_rect": [
      400,
      420,
      50,
      22
     ],
     "text": "midiout",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": []
    }
   },
   {
    "box": {
     "id": "obj-51",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      250,
      110,
      22
     ],
     "text": "prepend bank",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-52",
     "maxclass": "newobj",
     "patching_rect": [
      120,
      250,
      110,
      22
     ],
     "text": "prepend pattern",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-53",
     "maxclass": "newobj",
     "patching_rect": [
      220,
      250,
      110,
      22
     ],
     "text": "prepend chan",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-54",
     "maxclass": "newobj",
     "patching_rect": [
      320,
      250,
      110,
      22
     ],
     "text": "prepend notesptn",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-55",
     "maxclass": "newobj",
     "patching_rect": [
      420,
      250,
      110,
      22
     ],
     "text": "prepend kit",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-56",
     "maxclass": "newobj",
     "patching_rect": [
      520,
      250,
      110,
      22
     ],
     "text": "prepend kitmenu",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-57",
     "maxclass": "newobj",
     "patching_rect": [
      620,
      250,
      110,
      22
     ],
     "text": "prepend autokit",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-58",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      200,
      80,
      22
     ],
     "text": "route 1 bang",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-59",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      228,
      30,
      22
     ],
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-60",
     "maxclass": "message",
     "patching_rect": [
      740,
      262,
      60,
      22
     ],
     "text": "send",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-61",
     "maxclass": "newobj",
     "patching_rect": [
      830,
      200,
      80,
      22
     ],
     "text": "route 1 bang",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-62",
     "maxclass": "newobj",
     "patching_rect": [
      830,
      228,
      30,
      22
     ],
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-63",
     "maxclass": "message",
     "patching_rect": [
      830,
      262,
      60,
      22
     ],
     "text": "scan",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-64",
     "maxclass": "newobj",
     "patching_rect": [
      920,
      200,
      80,
      22
     ],
     "text": "route 1 bang",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-65",
     "maxclass": "newobj",
     "patching_rect": [
      920,
      228,
      30,
      22
     ],
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-66",
     "maxclass": "message",
     "patching_rect": [
      920,
      262,
      60,
      22
     ],
     "text": "loadkit",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-67",
     "maxclass": "newobj",
     "patching_rect": [
      1140,
      330,
      60,
      22
     ],
     "text": "midiinfo",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-68",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      330,
      60,
      22
     ],
     "text": "midiinfo",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-69",
     "maxclass": "newobj",
     "patching_rect": [
      1140,
      270,
      40,
      22
     ],
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-70",
     "maxclass": "message",
     "patching_rect": [
      1220,
      300,
      30,
      22
     ],
     "text": "-1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-71",
     "maxclass": "newobj",
     "patching_rect": [
      1140,
      360,
      75,
      22
     ],
     "text": "prepend portout",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-72",
     "maxclass": "newobj",
     "patching_rect": [
      1220,
      360,
      75,
      22
     ],
     "text": "prepend portin",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-73",
     "maxclass": "newobj",
     "patching_rect": [
      1020,
      200,
      100,
      22
     ],
     "text": "live.thisdevice",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "int",
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "obj-74",
     "maxclass": "newobj",
     "patching_rect": [
      1020,
      232,
      30,
      22
     ],
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "obj-75",
     "maxclass": "message",
     "patching_rect": [
      1020,
      262,
      50,
      22
     ],
     "text": "init",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-76",
     "maxclass": "newobj",
     "patching_rect": [
      400,
      470,
      1200,
      22
     ],
     "text": "route bank ptn kitnum kitmenu kitclear kititem kitsel l1 l2 l3 iolabel armdot dot0 dot1 dot2 dot3 dot4 dot5 dot6 dot7 dot8 dot9 dot10 dot11 dot12 dot13 dot14 dot15 conn",
     "numinlets": 1,
     "numoutlets": 30,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-77",
     "maxclass": "newobj",
     "patching_rect": [
      60,
      510,
      90,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-78",
     "maxclass": "newobj",
     "patching_rect": [
      170,
      510,
      90,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-79",
     "maxclass": "newobj",
     "patching_rect": [
      280,
      510,
      90,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-80",
     "maxclass": "newobj",
     "patching_rect": [
      390,
      510,
      90,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-81",
     "maxclass": "message",
     "patching_rect": [
      520,
      510,
      50,
      22
     ],
     "text": "clear",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-82",
     "maxclass": "newobj",
     "patching_rect": [
      580,
      510,
      110,
      22
     ],
     "text": "prepend append",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-83",
     "maxclass": "newobj",
     "patching_rect": [
      60,
      550,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-84",
     "maxclass": "newobj",
     "patching_rect": [
      160,
      550,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-85",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      550,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-86",
     "maxclass": "newobj",
     "patching_rect": [
      360,
      550,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-87",
     "maxclass": "newobj",
     "patching_rect": [
      460,
      550,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-88",
     "maxclass": "newobj",
     "patching_rect": [
      60,
      600,
      90,
      22
     ],
     "text": "sel 0 1",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-89",
     "maxclass": "message",
     "patching_rect": [
      60,
      630,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-90",
     "maxclass": "message",
     "patching_rect": [
      60,
      656,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-91",
     "maxclass": "newobj",
     "patching_rect": [
      60,
      740,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-92",
     "maxclass": "message",
     "patching_rect": [
      60,
      770,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-93",
     "maxclass": "message",
     "patching_rect": [
      60,
      796,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-94",
     "maxclass": "message",
     "patching_rect": [
      60,
      822,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-95",
     "maxclass": "message",
     "patching_rect": [
      60,
      848,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-96",
     "maxclass": "newobj",
     "patching_rect": [
      220,
      740,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-97",
     "maxclass": "message",
     "patching_rect": [
      220,
      770,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-98",
     "maxclass": "message",
     "patching_rect": [
      220,
      796,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-99",
     "maxclass": "message",
     "patching_rect": [
      220,
      822,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-100",
     "maxclass": "message",
     "patching_rect": [
      220,
      848,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-101",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      740,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-102",
     "maxclass": "message",
     "patching_rect": [
      380,
      770,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-103",
     "maxclass": "message",
     "patching_rect": [
      380,
      796,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-104",
     "maxclass": "message",
     "patching_rect": [
      380,
      822,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-105",
     "maxclass": "message",
     "patching_rect": [
      380,
      848,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-106",
     "maxclass": "newobj",
     "patching_rect": [
      540,
      740,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-107",
     "maxclass": "message",
     "patching_rect": [
      540,
      770,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-108",
     "maxclass": "message",
     "patching_rect": [
      540,
      796,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-109",
     "maxclass": "message",
     "patching_rect": [
      540,
      822,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-110",
     "maxclass": "message",
     "patching_rect": [
      540,
      848,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-111",
     "maxclass": "newobj",
     "patching_rect": [
      700,
      740,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-112",
     "maxclass": "message",
     "patching_rect": [
      700,
      770,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-113",
     "maxclass": "message",
     "patching_rect": [
      700,
      796,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-114",
     "maxclass": "message",
     "patching_rect": [
      700,
      822,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-115",
     "maxclass": "message",
     "patching_rect": [
      700,
      848,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-116",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      740,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-117",
     "maxclass": "message",
     "patching_rect": [
      860,
      770,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-118",
     "maxclass": "message",
     "patching_rect": [
      860,
      796,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-119",
     "maxclass": "message",
     "patching_rect": [
      860,
      822,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-120",
     "maxclass": "message",
     "patching_rect": [
      860,
      848,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-121",
     "maxclass": "newobj",
     "patching_rect": [
      1020,
      740,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-122",
     "maxclass": "message",
     "patching_rect": [
      1020,
      770,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-123",
     "maxclass": "message",
     "patching_rect": [
      1020,
      796,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-124",
     "maxclass": "message",
     "patching_rect": [
      1020,
      822,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-125",
     "maxclass": "message",
     "patching_rect": [
      1020,
      848,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-126",
     "maxclass": "newobj",
     "patching_rect": [
      1180,
      740,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-127",
     "maxclass": "message",
     "patching_rect": [
      1180,
      770,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-128",
     "maxclass": "message",
     "patching_rect": [
      1180,
      796,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-129",
     "maxclass": "message",
     "patching_rect": [
      1180,
      822,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-130",
     "maxclass": "message",
     "patching_rect": [
      1180,
      848,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-131",
     "maxclass": "newobj",
     "patching_rect": [
      60,
      880,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-132",
     "maxclass": "message",
     "patching_rect": [
      60,
      910,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-133",
     "maxclass": "message",
     "patching_rect": [
      60,
      936,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-134",
     "maxclass": "message",
     "patching_rect": [
      60,
      962,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-135",
     "maxclass": "message",
     "patching_rect": [
      60,
      988,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-136",
     "maxclass": "newobj",
     "patching_rect": [
      220,
      880,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-137",
     "maxclass": "message",
     "patching_rect": [
      220,
      910,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-138",
     "maxclass": "message",
     "patching_rect": [
      220,
      936,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-139",
     "maxclass": "message",
     "patching_rect": [
      220,
      962,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-140",
     "maxclass": "message",
     "patching_rect": [
      220,
      988,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-141",
     "maxclass": "newobj",
     "patching_rect": [
      380,
      880,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-142",
     "maxclass": "message",
     "patching_rect": [
      380,
      910,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-143",
     "maxclass": "message",
     "patching_rect": [
      380,
      936,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-144",
     "maxclass": "message",
     "patching_rect": [
      380,
      962,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-145",
     "maxclass": "message",
     "patching_rect": [
      380,
      988,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-146",
     "maxclass": "newobj",
     "patching_rect": [
      540,
      880,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-147",
     "maxclass": "message",
     "patching_rect": [
      540,
      910,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-148",
     "maxclass": "message",
     "patching_rect": [
      540,
      936,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-149",
     "maxclass": "message",
     "patching_rect": [
      540,
      962,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-150",
     "maxclass": "message",
     "patching_rect": [
      540,
      988,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-151",
     "maxclass": "newobj",
     "patching_rect": [
      700,
      880,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-152",
     "maxclass": "message",
     "patching_rect": [
      700,
      910,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-153",
     "maxclass": "message",
     "patching_rect": [
      700,
      936,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-154",
     "maxclass": "message",
     "patching_rect": [
      700,
      962,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-155",
     "maxclass": "message",
     "patching_rect": [
      700,
      988,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-156",
     "maxclass": "newobj",
     "patching_rect": [
      860,
      880,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-157",
     "maxclass": "message",
     "patching_rect": [
      860,
      910,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-158",
     "maxclass": "message",
     "patching_rect": [
      860,
      936,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-159",
     "maxclass": "message",
     "patching_rect": [
      860,
      962,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-160",
     "maxclass": "message",
     "patching_rect": [
      860,
      988,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-161",
     "maxclass": "newobj",
     "patching_rect": [
      1020,
      880,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-162",
     "maxclass": "message",
     "patching_rect": [
      1020,
      910,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-163",
     "maxclass": "message",
     "patching_rect": [
      1020,
      936,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-164",
     "maxclass": "message",
     "patching_rect": [
      1020,
      962,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-165",
     "maxclass": "message",
     "patching_rect": [
      1020,
      988,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-166",
     "maxclass": "newobj",
     "patching_rect": [
      1180,
      880,
      90,
      22
     ],
     "text": "sel 0 1 2 3",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-167",
     "maxclass": "message",
     "patching_rect": [
      1180,
      910,
      150,
      22
     ],
     "text": "textcolor 0.3 0.31 0.32 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-168",
     "maxclass": "message",
     "patching_rect": [
      1180,
      936,
      150,
      22
     ],
     "text": "textcolor 0.35 0.85 0.45 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-169",
     "maxclass": "message",
     "patching_rect": [
      1180,
      962,
      150,
      22
     ],
     "text": "textcolor 0.95 0.42 0.15 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-170",
     "maxclass": "message",
     "patching_rect": [
      1180,
      988,
      150,
      22
     ],
     "text": "textcolor 0.19 0.2 0.21 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-171",
     "maxclass": "newobj",
     "patching_rect": [
      1300,
      600,
      60,
      22
     ],
     "text": "sel 0 1",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "bang",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-172",
     "maxclass": "message",
     "patching_rect": [
      1300,
      630,
      60,
      22
     ],
     "text": "hidden 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-173",
     "maxclass": "message",
     "patching_rect": [
      1370,
      630,
      60,
      22
     ],
     "text": "hidden 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-174",
     "maxclass": "newobj",
     "patching_rect": [
      1300,
      470,
      60,
      22
     ],
     "text": "route set",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-175",
     "maxclass": "newobj",
     "patching_rect": [
      1300,
      510,
      80,
      22
     ],
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "obj-1",
     "maxclass": "panel",
     "patching_rect": [
      6,
      702,
      520,
      164
     ],
     "presentation": 1,
     "presentation_rect": [
      6,
      2,
      520,
      164
     ],
     "mode": 0,
     "bgcolor": [
      0.16,
      0.17,
      0.18,
      1.0
     ],
     "bgfillcolor_type": "color",
     "bgfillcolor_color": [
      0.16,
      0.17,
      0.18,
      1.0
     ],
     "bordercolor": [
      0.26,
      0.27,
      0.28,
      1.0
     ],
     "border": 1,
     "rounded": 2
    }
   },
   {
    "box": {
     "id": "obj-36",
     "maxclass": "panel",
     "patching_rect": [
      532,
      702,
      422,
      164
     ],
     "presentation": 1,
     "presentation_rect": [
      532,
      2,
      422,
      164
     ],
     "mode": 0,
     "bgcolor": [
      0.16,
      0.17,
      0.18,
      1.0
     ],
     "bgfillcolor_type": "color",
     "bgfillcolor_color": [
      0.16,
      0.17,
      0.18,
      1.0
     ],
     "bordercolor": [
      0.26,
      0.27,
      0.28,
      1.0
     ],
     "border": 1,
     "rounded": 2
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-49",
      0
     ],
     "destination": [
      "obj-48",
      1
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-48",
      0
     ],
     "destination": [
      "obj-50",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      0
     ],
     "destination": [
      "obj-51",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-51",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      0
     ],
     "destination": [
      "obj-52",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      0
     ],
     "destination": [
      "obj-53",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-31",
      0
     ],
     "destination": [
      "obj-54",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-54",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-40",
      0
     ],
     "destination": [
      "obj-55",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-38",
      0
     ],
     "destination": [
      "obj-56",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-56",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-43",
      0
     ],
     "destination": [
      "obj-57",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-57",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-29",
      0
     ],
     "destination": [
      "obj-58",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
      0
     ],
     "destination": [
      "obj-59",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
      1
     ],
     "destination": [
      "obj-59",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-59",
      0
     ],
     "destination": [
      "obj-60",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-30",
      0
     ],
     "destination": [
      "obj-61",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-61",
      0
     ],
     "destination": [
      "obj-62",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-61",
      1
     ],
     "destination": [
      "obj-62",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-62",
      0
     ],
     "destination": [
      "obj-63",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-42",
      0
     ],
     "destination": [
      "obj-64",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
      0
     ],
     "destination": [
      "obj-65",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
      1
     ],
     "destination": [
      "obj-65",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-65",
      0
     ],
     "destination": [
      "obj-66",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-48",
      2
     ],
     "destination": [
      "obj-69",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      1
     ],
     "destination": [
      "obj-70",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      0
     ],
     "destination": [
      "obj-68",
      1
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      0
     ],
     "destination": [
      "obj-67",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-67",
      0
     ],
     "destination": [
      "obj-71",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-71",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-68",
      0
     ],
     "destination": [
      "obj-72",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-72",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-73",
      0
     ],
     "destination": [
      "obj-74",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      0
     ],
     "destination": [
      "obj-75",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-75",
      0
     ],
     "destination": [
      "obj-48",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-48",
      1
     ],
     "destination": [
      "obj-76",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      0
     ],
     "destination": [
      "obj-77",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-77",
      0
     ],
     "destination": [
      "obj-6",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      1
     ],
     "destination": [
      "obj-78",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-78",
      0
     ],
     "destination": [
      "obj-8",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      2
     ],
     "destination": [
      "obj-79",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
      0
     ],
     "destination": [
      "obj-40",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      3
     ],
     "destination": [
      "obj-80",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-80",
      0
     ],
     "destination": [
      "obj-38",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      4
     ],
     "destination": [
      "obj-81",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-81",
      0
     ],
     "destination": [
      "obj-38",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      5
     ],
     "destination": [
      "obj-82",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-82",
      0
     ],
     "destination": [
      "obj-38",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      6
     ],
     "destination": [
      "obj-83",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-83",
      0
     ],
     "destination": [
      "obj-41",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      7
     ],
     "destination": [
      "obj-84",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      0
     ],
     "destination": [
      "obj-26",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      8
     ],
     "destination": [
      "obj-85",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-85",
      0
     ],
     "destination": [
      "obj-27",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      9
     ],
     "destination": [
      "obj-86",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-86",
      0
     ],
     "destination": [
      "obj-28",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      10
     ],
     "destination": [
      "obj-87",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-87",
      0
     ],
     "destination": [
      "obj-35",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      11
     ],
     "destination": [
      "obj-88",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
      0
     ],
     "destination": [
      "obj-89",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-89",
      0
     ],
     "destination": [
      "obj-3",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
      1
     ],
     "destination": [
      "obj-90",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-90",
      0
     ],
     "destination": [
      "obj-3",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      12
     ],
     "destination": [
      "obj-91",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
      0
     ],
     "destination": [
      "obj-92",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-92",
      0
     ],
     "destination": [
      "obj-9",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
      1
     ],
     "destination": [
      "obj-93",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-93",
      0
     ],
     "destination": [
      "obj-9",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
      2
     ],
     "destination": [
      "obj-94",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-94",
      0
     ],
     "destination": [
      "obj-9",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
      3
     ],
     "destination": [
      "obj-95",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-95",
      0
     ],
     "destination": [
      "obj-9",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      13
     ],
     "destination": [
      "obj-96",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-96",
      0
     ],
     "destination": [
      "obj-97",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-97",
      0
     ],
     "destination": [
      "obj-10",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-96",
      1
     ],
     "destination": [
      "obj-98",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-98",
      0
     ],
     "destination": [
      "obj-10",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-96",
      2
     ],
     "destination": [
      "obj-99",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-99",
      0
     ],
     "destination": [
      "obj-10",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-96",
      3
     ],
     "destination": [
      "obj-100",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-100",
      0
     ],
     "destination": [
      "obj-10",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      14
     ],
     "destination": [
      "obj-101",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-101",
      0
     ],
     "destination": [
      "obj-102",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-102",
      0
     ],
     "destination": [
      "obj-11",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-101",
      1
     ],
     "destination": [
      "obj-103",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-103",
      0
     ],
     "destination": [
      "obj-11",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-101",
      2
     ],
     "destination": [
      "obj-104",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-104",
      0
     ],
     "destination": [
      "obj-11",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-101",
      3
     ],
     "destination": [
      "obj-105",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-105",
      0
     ],
     "destination": [
      "obj-11",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      15
     ],
     "destination": [
      "obj-106",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-106",
      0
     ],
     "destination": [
      "obj-107",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
      0
     ],
     "destination": [
      "obj-12",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-106",
      1
     ],
     "destination": [
      "obj-108",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-108",
      0
     ],
     "destination": [
      "obj-12",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-106",
      2
     ],
     "destination": [
      "obj-109",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-109",
      0
     ],
     "destination": [
      "obj-12",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-106",
      3
     ],
     "destination": [
      "obj-110",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-110",
      0
     ],
     "destination": [
      "obj-12",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      16
     ],
     "destination": [
      "obj-111",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      0
     ],
     "destination": [
      "obj-112",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-112",
      0
     ],
     "destination": [
      "obj-13",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      1
     ],
     "destination": [
      "obj-113",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-113",
      0
     ],
     "destination": [
      "obj-13",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      2
     ],
     "destination": [
      "obj-114",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-114",
      0
     ],
     "destination": [
      "obj-13",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
      3
     ],
     "destination": [
      "obj-115",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-115",
      0
     ],
     "destination": [
      "obj-13",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      17
     ],
     "destination": [
      "obj-116",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-116",
      0
     ],
     "destination": [
      "obj-117",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-117",
      0
     ],
     "destination": [
      "obj-14",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-116",
      1
     ],
     "destination": [
      "obj-118",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-118",
      0
     ],
     "destination": [
      "obj-14",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-116",
      2
     ],
     "destination": [
      "obj-119",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-119",
      0
     ],
     "destination": [
      "obj-14",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-116",
      3
     ],
     "destination": [
      "obj-120",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-120",
      0
     ],
     "destination": [
      "obj-14",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      18
     ],
     "destination": [
      "obj-121",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-121",
      0
     ],
     "destination": [
      "obj-122",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-122",
      0
     ],
     "destination": [
      "obj-15",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-121",
      1
     ],
     "destination": [
      "obj-123",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-123",
      0
     ],
     "destination": [
      "obj-15",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-121",
      2
     ],
     "destination": [
      "obj-124",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-124",
      0
     ],
     "destination": [
      "obj-15",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-121",
      3
     ],
     "destination": [
      "obj-125",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-125",
      0
     ],
     "destination": [
      "obj-15",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      19
     ],
     "destination": [
      "obj-126",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-126",
      0
     ],
     "destination": [
      "obj-127",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-127",
      0
     ],
     "destination": [
      "obj-16",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-126",
      1
     ],
     "destination": [
      "obj-128",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-128",
      0
     ],
     "destination": [
      "obj-16",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-126",
      2
     ],
     "destination": [
      "obj-129",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-129",
      0
     ],
     "destination": [
      "obj-16",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-126",
      3
     ],
     "destination": [
      "obj-130",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-130",
      0
     ],
     "destination": [
      "obj-16",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      20
     ],
     "destination": [
      "obj-131",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-131",
      0
     ],
     "destination": [
      "obj-132",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-132",
      0
     ],
     "destination": [
      "obj-17",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-131",
      1
     ],
     "destination": [
      "obj-133",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-133",
      0
     ],
     "destination": [
      "obj-17",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-131",
      2
     ],
     "destination": [
      "obj-134",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-134",
      0
     ],
     "destination": [
      "obj-17",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-131",
      3
     ],
     "destination": [
      "obj-135",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-135",
      0
     ],
     "destination": [
      "obj-17",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      21
     ],
     "destination": [
      "obj-136",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-136",
      0
     ],
     "destination": [
      "obj-137",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-137",
      0
     ],
     "destination": [
      "obj-18",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-136",
      1
     ],
     "destination": [
      "obj-138",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-138",
      0
     ],
     "destination": [
      "obj-18",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-136",
      2
     ],
     "destination": [
      "obj-139",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-139",
      0
     ],
     "destination": [
      "obj-18",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-136",
      3
     ],
     "destination": [
      "obj-140",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-140",
      0
     ],
     "destination": [
      "obj-18",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      22
     ],
     "destination": [
      "obj-141",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-141",
      0
     ],
     "destination": [
      "obj-142",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-142",
      0
     ],
     "destination": [
      "obj-19",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-141",
      1
     ],
     "destination": [
      "obj-143",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-143",
      0
     ],
     "destination": [
      "obj-19",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-141",
      2
     ],
     "destination": [
      "obj-144",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-144",
      0
     ],
     "destination": [
      "obj-19",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-141",
      3
     ],
     "destination": [
      "obj-145",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-145",
      0
     ],
     "destination": [
      "obj-19",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      23
     ],
     "destination": [
      "obj-146",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-146",
      0
     ],
     "destination": [
      "obj-147",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-147",
      0
     ],
     "destination": [
      "obj-20",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-146",
      1
     ],
     "destination": [
      "obj-148",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-148",
      0
     ],
     "destination": [
      "obj-20",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-146",
      2
     ],
     "destination": [
      "obj-149",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-149",
      0
     ],
     "destination": [
      "obj-20",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-146",
      3
     ],
     "destination": [
      "obj-150",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-150",
      0
     ],
     "destination": [
      "obj-20",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      24
     ],
     "destination": [
      "obj-151",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-151",
      0
     ],
     "destination": [
      "obj-152",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-152",
      0
     ],
     "destination": [
      "obj-21",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-151",
      1
     ],
     "destination": [
      "obj-153",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-153",
      0
     ],
     "destination": [
      "obj-21",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-151",
      2
     ],
     "destination": [
      "obj-154",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-154",
      0
     ],
     "destination": [
      "obj-21",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-151",
      3
     ],
     "destination": [
      "obj-155",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-155",
      0
     ],
     "destination": [
      "obj-21",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      25
     ],
     "destination": [
      "obj-156",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-156",
      0
     ],
     "destination": [
      "obj-157",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-157",
      0
     ],
     "destination": [
      "obj-22",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-156",
      1
     ],
     "destination": [
      "obj-158",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-158",
      0
     ],
     "destination": [
      "obj-22",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-156",
      2
     ],
     "destination": [
      "obj-159",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-159",
      0
     ],
     "destination": [
      "obj-22",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-156",
      3
     ],
     "destination": [
      "obj-160",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-160",
      0
     ],
     "destination": [
      "obj-22",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      26
     ],
     "destination": [
      "obj-161",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-161",
      0
     ],
     "destination": [
      "obj-162",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-162",
      0
     ],
     "destination": [
      "obj-23",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-161",
      1
     ],
     "destination": [
      "obj-163",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-163",
      0
     ],
     "destination": [
      "obj-23",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-161",
      2
     ],
     "destination": [
      "obj-164",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-164",
      0
     ],
     "destination": [
      "obj-23",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-161",
      3
     ],
     "destination": [
      "obj-165",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-165",
      0
     ],
     "destination": [
      "obj-23",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      27
     ],
     "destination": [
      "obj-166",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-166",
      0
     ],
     "destination": [
      "obj-167",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-167",
      0
     ],
     "destination": [
      "obj-24",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-166",
      1
     ],
     "destination": [
      "obj-168",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-168",
      0
     ],
     "destination": [
      "obj-24",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-166",
      2
     ],
     "destination": [
      "obj-169",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-169",
      0
     ],
     "destination": [
      "obj-24",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-166",
      3
     ],
     "destination": [
      "obj-170",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-170",
      0
     ],
     "destination": [
      "obj-24",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      28
     ],
     "destination": [
      "obj-171",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-171",
      0
     ],
     "destination": [
      "obj-172",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-172",
      0
     ],
     "destination": [
      "obj-46",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-172",
      0
     ],
     "destination": [
      "obj-47",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-171",
      1
     ],
     "destination": [
      "obj-173",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-173",
      0
     ],
     "destination": [
      "obj-46",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-173",
      0
     ],
     "destination": [
      "obj-47",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-48",
      3
     ],
     "destination": [
      "obj-174",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-174",
      0
     ],
     "destination": [
      "obj-175",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   },
   {
    "patchline": {
     "source": [
      "obj-175",
      0
     ],
     "destination": [
      "obj-28",
      0
     ],
     "hidden": 0,
     "midpoints": []
    }
   }
  ],
  "dependency_cache": [],
  "autosave": 0
 }
}