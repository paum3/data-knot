{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 2,
            "revision": 0,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 730.0, 247.0, 568.0, 331.0 ],
        "openrect": [ 0.0, 0.0, 103.0, 67.0 ],
        "openrectmode": 1,
        "openinpresentation": 1,
        "boxes": [
            {
                "box": {
                    "id": "obj-18",
                    "linecount": 4,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 392.0, 19.0, 152.0, 60.0 ],
                    "text": "Act as a simple UI object pass passthrough for the advanced onset detection  control parameters."
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 74.0, 262.0, 117.0, 20.0 ],
                    "text": "control message out"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 77.5, 24.0, 109.0, 20.0 ],
                    "text": "control message in"
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 261.0, 210.0, 105.0, 22.0 ],
                    "text": "prepend envelope"
                }
            },
            {
                "box": {
                    "comment": "control message out",
                    "id": "obj-2",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 39.0, 257.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "comment": "control message in",
                    "id": "obj-1",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 39.0, 19.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "maxclass": "newobj",
                    "numinlets": 5,
                    "numoutlets": 5,
                    "outlettype": [ "", "", "", "", "" ],
                    "patching_rect": [ 39.0, 75.0, 314.0, 22.0 ],
                    "text": "route onthreshold offthreshold highpassfreq envelope"
                }
            },
            {
                "box": {
                    "id": "obj-96",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 187.0, 163.0, 125.0, 22.0 ],
                    "text": "prepend highpassfreq"
                }
            },
            {
                "box": {
                    "id": "obj-95",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 113.0, 210.0, 118.0, 22.0 ],
                    "text": "prepend offthreshold"
                }
            },
            {
                "box": {
                    "id": "obj-94",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 39.0, 163.0, 119.0, 22.0 ],
                    "text": "prepend onthreshold"
                }
            },
            {
                "box": {
                    "appearance": 1,
                    "id": "obj-78",
                    "lcdcolor": [ 0.6578219498754128, 0.6578217768678122, 0.6578218217762555, 1.0 ],
                    "maxclass": "live.menu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 261.0, 122.0, 69.0, 15.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 31.0, 49.0, 69.0, 15.0 ],
                    "saved_attribute_attributes": {
                        "lcdcolor": {
                            "expression": "themecolor.live_display_scale_text"
                        },
                        "valueof": {
                            "parameter_enum": [ "logarithmic", "linear" ],
                            "parameter_initial": [ 0.0 ],
                            "parameter_initial_enable": 1,
                            "parameter_linknames": 1,
                            "parameter_longname": "envelope",
                            "parameter_mmax": 1,
                            "parameter_modmode": 0,
                            "parameter_shortname": "envelope",
                            "parameter_type": 2
                        }
                    },
                    "varname": "envelope"
                }
            },
            {
                "box": {
                    "id": "obj-76",
                    "maxclass": "live.comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 298.0, 101.0, 23.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 8.0, 47.0, 23.0, 18.0 ],
                    "text": "env",
                    "textjustification": 0
                }
            },
            {
                "box": {
                    "id": "obj-41",
                    "maxclass": "live.comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 198.0, 101.0, 63.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 1.0, 32.0, 63.0, 18.0 ],
                    "text": "highpassfreq",
                    "textjustification": 2
                }
            },
            {
                "box": {
                    "appearance": 4,
                    "id": "obj-43",
                    "lcdcolor": [ 0.6578219498754128, 0.6578217768678122, 0.6578218217762555, 1.0 ],
                    "maxclass": "live.numbox",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 187.0, 122.0, 32.0, 15.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 62.0, 34.0, 38.0, 15.0 ],
                    "saved_attribute_attributes": {
                        "lcdcolor": {
                            "expression": "themecolor.live_display_scale_text"
                        },
                        "valueof": {
                            "parameter_initial": [ 2000.0 ],
                            "parameter_initial_enable": 1,
                            "parameter_linknames": 1,
                            "parameter_longname": "highpassfreq",
                            "parameter_mmax": 20000.0,
                            "parameter_modmode": 3,
                            "parameter_shortname": "highpassfreq",
                            "parameter_type": 0,
                            "parameter_unitstyle": 1
                        }
                    },
                    "varname": "highpassfreq"
                }
            },
            {
                "box": {
                    "id": "obj-14",
                    "maxclass": "live.comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 122.0, 101.0, 61.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 3.0, 16.0, 61.0, 18.0 ],
                    "text": "offthreshold",
                    "textjustification": 2
                }
            },
            {
                "box": {
                    "appearance": 4,
                    "id": "obj-30",
                    "lcdcolor": [ 0.6578219498754128, 0.6578217768678122, 0.6578218217762555, 1.0 ],
                    "maxclass": "live.numbox",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 113.0, 122.0, 32.0, 15.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 62.0, 18.0, 38.0, 15.0 ],
                    "saved_attribute_attributes": {
                        "lcdcolor": {
                            "expression": "themecolor.live_display_scale_text"
                        },
                        "valueof": {
                            "parameter_initial": [ 8.0 ],
                            "parameter_initial_enable": 1,
                            "parameter_linknames": 1,
                            "parameter_longname": "offthreshold",
                            "parameter_modmode": 3,
                            "parameter_shortname": "offthreshold",
                            "parameter_type": 0,
                            "parameter_unitstyle": 1
                        }
                    },
                    "varname": "offthreshold"
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "live.comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 57.0, 101.0, 59.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 5.0, 1.0, 59.0, 18.0 ],
                    "text": "onthreshold",
                    "textjustification": 2
                }
            },
            {
                "box": {
                    "appearance": 4,
                    "id": "obj-4",
                    "lcdcolor": [ 0.6578219498754128, 0.6578217768678122, 0.6578218217762555, 1.0 ],
                    "maxclass": "live.numbox",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 39.0, 122.0, 32.0, 15.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 62.0, 3.0, 38.0, 15.0 ],
                    "saved_attribute_attributes": {
                        "lcdcolor": {
                            "expression": "themecolor.live_display_scale_text"
                        },
                        "valueof": {
                            "parameter_initial": [ 19.0 ],
                            "parameter_initial_enable": 1,
                            "parameter_linknames": 1,
                            "parameter_longname": "onthreshold",
                            "parameter_modmode": 3,
                            "parameter_shortname": "onthreshold",
                            "parameter_type": 0,
                            "parameter_unitstyle": 1
                        }
                    },
                    "varname": "onthreshold"
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "bgcolor": [ 0.2794714185446066, 0.2794713501433647, 0.27947136810449297, 1.0 ],
                    "id": "obj-120",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 318.0, 159.0, 30.0, 30.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.0, 0.0, 103.0, 67.0 ],
                    "proportion": 0.5,
                    "saved_attribute_attributes": {
                        "bgfillcolor": {
                            "expression": "themecolor.live_surface_bg"
                        }
                    }
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-11", 4 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-30", 0 ],
                    "source": [ "obj-11", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-4", 0 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-43", 0 ],
                    "source": [ "obj-11", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-78", 0 ],
                    "source": [ "obj-11", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-95", 0 ],
                    "source": [ "obj-30", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-94", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-96", 0 ],
                    "source": [ "obj-43", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 0 ],
                    "source": [ "obj-78", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-94", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-95", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-96", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-30": [ "offthreshold", "offthreshold", 0 ],
            "obj-4": [ "onthreshold", "onthreshold", 0 ],
            "obj-43": [ "highpassfreq", "highpassfreq", 0 ],
            "obj-78": [ "envelope", "envelope", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0,
        "toolbaradditions": [ "Data Knot" ],
        "bgcolor": [ 0.235, 0.235, 0.235, 0.0 ]
    }
}