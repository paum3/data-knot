{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 1,
            "revision": 0,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 110.0, 93.0, 1565.0, 881.0 ],
        "showrootpatcherontab": 0,
        "showontab": 0,
        "boxes": [
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 0,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 0.0, 26.0, 1565.0, 855.0 ],
                        "showontab": 1,
                        "boxes": [],
                        "lines": [],
                        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
                    },
                    "patching_rect": [ 38.0, 341.0, 25.0, 22.0 ],
                    "text": "p ?"
                }
            },
            {
                "box": {
                    "id": "obj-38",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 0,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 110.0, 119.0, 1565.0, 855.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 0,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 59.0, 106.0, 352.0, 232.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-115",
                                                    "local": 1,
                                                    "maxclass": "ezdac~",
                                                    "numinlets": 2,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 34.0, 150.0, 45.0, 45.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-117",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 5,
                                                    "outlettype": [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
                                                    "patching_rect": [ 34.0, 84.5, 240.0, 35.0 ],
                                                    "text": "dk.onsetfreeze~ @feedback 80 @damping 20 @highpass 1 @early 1 @manual 1",
                                                    "varname": "dk.onsetfreeze~[1]"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-8",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 34.0, 24.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-9",
                                                    "index": 2,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 255.0, 24.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-115", 1 ],
                                                    "source": [ "obj-117", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-115", 0 ],
                                                    "source": [ "obj-117", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-117", 0 ],
                                                    "source": [ "obj-8", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-117", 2 ],
                                                    "source": [ "obj-9", 0 ]
                                                }
                                            }
                                        ],
                                        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
                                    },
                                    "patching_rect": [ 260.81818181818187, 547.0, 53.0, 22.0 ],
                                    "text": "p reverb",
                                    "varname": "patcher"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-19",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 0,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 59.0, 106.0, 388.0, 292.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-100",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "bang" ],
                                                    "patching_rect": [ 43.0, 131.0, 82.0, 22.0 ],
                                                    "text": "t b b"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-97",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "bang" ],
                                                    "patching_rect": [ 182.0, 131.0, 82.0, 22.0 ],
                                                    "text": "t b b"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-88",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 245.0, 179.0, 58.0, 22.0 ],
                                                    "text": "speed 50"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-90",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 106.0, 179.0, 58.0, 22.0 ],
                                                    "text": "speed 25"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-64",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "", "" ],
                                                    "patching_rect": [ 43.0, 82.0, 297.0, 22.0 ],
                                                    "text": "dk.filter @filter centroid > 50"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-16",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 43.0, 26.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-17",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 43.0, 228.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-17", 0 ],
                                                    "source": [ "obj-100", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-90", 0 ],
                                                    "source": [ "obj-100", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-64", 0 ],
                                                    "source": [ "obj-16", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-100", 0 ],
                                                    "source": [ "obj-64", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-97", 0 ],
                                                    "source": [ "obj-64", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-17", 0 ],
                                                    "source": [ "obj-88", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-17", 0 ],
                                                    "source": [ "obj-90", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-17", 0 ],
                                                    "source": [ "obj-97", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-88", 0 ],
                                                    "source": [ "obj-97", 1 ]
                                                }
                                            }
                                        ],
                                        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
                                    },
                                    "patching_rect": [ 47.0, 547.0, 89.0, 22.0 ],
                                    "text": "p octaveJumps"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-14",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 0,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 59.0, 106.0, 321.0, 494.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-116",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 168.0, 283.0, 47.0, 22.0 ],
                                                    "text": "*~ 0.05"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-54",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 110.0, 283.0, 40.0, 22.0 ],
                                                    "text": "*~ 0.1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-132",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 110.0, 187.0, 105.0, 22.0 ],
                                                    "text": "lores~ 1050 0.242"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-55",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 110.0, 235.0, 82.0, 22.0 ],
                                                    "text": "overdrive~ 15"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-133",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "tapconnect" ],
                                                    "patching_rect": [ 110.0, 92.0, 72.0, 22.0 ],
                                                    "text": "tapin~ 5000"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-134",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 110.0, 140.0, 72.0, 22.0 ],
                                                    "text": "tapout~ 100"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-66",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 50.0, 378.0, 40.0, 22.0 ],
                                                    "text": "*~ 0.1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-24",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 50.0, 331.0, 88.0, 22.0 ],
                                                    "text": "overdrive~ 200"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-11",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 50.0, 36.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-12",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 50.0, 426.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-133", 0 ],
                                                    "order": 0,
                                                    "source": [ "obj-11", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-24", 0 ],
                                                    "order": 1,
                                                    "source": [ "obj-11", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-133", 0 ],
                                                    "midpoints": [ 177.5, 315.0, 231.46875, 315.0, 231.46875, 82.0, 119.5, 82.0 ],
                                                    "source": [ "obj-116", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-55", 0 ],
                                                    "source": [ "obj-132", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-134", 0 ],
                                                    "source": [ "obj-133", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-132", 0 ],
                                                    "source": [ "obj-134", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-66", 0 ],
                                                    "source": [ "obj-24", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-24", 0 ],
                                                    "source": [ "obj-54", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-116", 0 ],
                                                    "order": 0,
                                                    "source": [ "obj-55", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-54", 0 ],
                                                    "order": 1,
                                                    "source": [ "obj-55", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-12", 0 ],
                                                    "source": [ "obj-66", 0 ]
                                                }
                                            }
                                        ],
                                        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
                                    },
                                    "patching_rect": [ 1245.5, 592.0, 95.0, 22.0 ],
                                    "text": "p distortedDelay"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-27",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "multichannelsignal", "multichannelsignal" ],
                                    "patching_rect": [ 47.0, 258.8, 166.0, 22.0 ],
                                    "text": "mc.separate~ 4"
                                }
                            },
                            {
                                "box": {
                                    "hidden": 1,
                                    "id": "obj-106",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 0,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 59.0, 106.0, 288.0, 227.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 32.0, 31.0, 173.0, 22.0 ],
                                                    "text": "loadmess 0002-AmenKick.wav"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-89",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 32.0, 119.0, 80.0, 22.0 ],
                                                    "text": "prepend read"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-91",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 66.0, 75.0, 173.0, 22.0 ],
                                                    "text": "loadmess 0001-AmenKick.wav"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-14",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 32.0, 163.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-89", 0 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-14", 0 ],
                                                    "source": [ "obj-89", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-89", 0 ],
                                                    "source": [ "obj-91", 0 ]
                                                }
                                            }
                                        ],
                                        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
                                    },
                                    "patching_rect": [ 164.0, 547.0, 88.0, 22.0 ],
                                    "text": "p loadSamples"
                                }
                            },
                            {
                                "box": {
                                    "hidden": 1,
                                    "id": "obj-105",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 0,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 59.0, 106.0, 288.0, 227.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 32.0, 31.0, 182.0, 22.0 ],
                                                    "text": "loadmess 0004-AmenSnare.wav"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-89",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 32.0, 119.0, 80.0, 22.0 ],
                                                    "text": "prepend read"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-91",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 66.0, 75.0, 182.0, 22.0 ],
                                                    "text": "loadmess 0003-AmenSnare.wav"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-14",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 32.0, 163.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-89", 0 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-14", 0 ],
                                                    "source": [ "obj-89", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-89", 0 ],
                                                    "source": [ "obj-91", 0 ]
                                                }
                                            }
                                        ],
                                        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
                                    },
                                    "patching_rect": [ 385.0, 547.0, 88.0, 22.0 ],
                                    "text": "p loadSamples"
                                }
                            },
                            {
                                "box": {
                                    "args": [ "@timestretch", 1, "@speed", 10, "@voices", 8, "@pitch", 12, "@gain", 60 ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-119",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "dk.sampler~.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "signal", "signal" ],
                                    "patching_rect": [ 719.0, 592.0, 322.0, 169.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "args": [ "@size", "small" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-118",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "dk.plotter.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 1055.0, 592.0, 169.0, 169.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-96",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "dk.sampler~.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "signal", "signal" ],
                                    "patching_rect": [ 385.0, 592.0, 322.0, 169.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-82",
                                    "local": 1,
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 47.0, 787.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "args": [ "@speed", 50 ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-67",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "dk.sampler~.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "signal", "signal" ],
                                    "patching_rect": [ 47.0, 592.0, 322.0, 169.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-65",
                                    "local": 1,
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1245.5, 641.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "args": [ "@size", "small" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-53",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "dk.plotter.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 1374.5, 592.0, 169.0, 169.0 ],
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-23",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 1246.0, 440.0, 62.0, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-18",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 1289.0, 397.0, 98.0, 22.0 ],
                                    "text": "dk.triggershape~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-15",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "signal" ],
                                    "patching_rect": [ 1245.5, 487.0, 260.0, 22.0 ],
                                    "text": "dk.convolver~ correctionMeinl.wav @gain 3000"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-104",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "signal", "signal", "", "signal", "signal" ],
                                    "patching_rect": [ 1245.5, 534.0, 278.0, 35.0 ],
                                    "text": "dk.corpusconvolver~ corpus_toypiano @gain 90 @highpass 650 @highshelf 9.3 @filter index < 37"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "", "clear" ],
                                    "patching_rect": [ 719.0, 547.0, 404.0, 22.0 ],
                                    "text": "dk.corpusmatch corpus_voice @filter centroid < 50 @weights centroid 800"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-63",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 781.0, 512.0, 30.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "gate"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-62",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 877.0, 399.4000000000001, 84.0, 22.0 ],
                                    "text": "mc.unpack~ 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-61",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 877.0, 352.4000000000001, 164.0, 22.0 ],
                                    "text": "mc.mixdown~ 1 @autogain 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-60",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "bang", "signal", "signal" ],
                                    "patching_rect": [ 746.0, 352.4000000000001, 104.0, 22.0 ],
                                    "text": "dk.onset~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-59",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "signal", "signal" ],
                                    "patching_rect": [ 475.0, 352.40000000000003, 261.0, 22.0 ],
                                    "text": "dk.corpusanalysis~ @sensitivity 100 @floor -65"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-58",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "bang", "signal", "signal" ],
                                    "patching_rect": [ 261.0, 352.40000000000003, 161.0, 22.0 ],
                                    "text": "dk.onset~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-57",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "signal", "signal", "signal", "signal" ],
                                    "patching_rect": [ 47.0, 305.6, 660.4545454545455, 22.0 ],
                                    "text": "mc.unpack~ 4"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-49",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 711.0, 512.0, 40.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "trigger"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-50",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 766.0, 446.00000000000006, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-51",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 700.0, 446.00000000000006, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-43",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 585.0, 512.0, 30.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "gate"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-44",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 515.0, 512.0, 40.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "trigger"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-45",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 570.0, 446.00000000000006, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-46",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 504.0, 446.00000000000006, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-39",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 389.0, 512.0, 30.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "gate"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-40",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 319.0, 512.0, 40.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "trigger"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-41",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 374.0, 446.00000000000006, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-42",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 308.0, 446.00000000000006, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-30",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 194.0, 512.0, 30.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "gate"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-31",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 123.0, 512.0, 40.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "trigger"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-32",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 178.0, 446.00000000000006, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-33",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 112.0, 446.00000000000006, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-29",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "signal", "signal" ],
                                    "patching_rect": [ 47.0, 352.40000000000003, 161.5454545454545, 22.0 ],
                                    "text": "dk.descriptors~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-218",
                                    "local": 1,
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 877.0, 446.4000000000001, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "allowreorder": 0,
                                    "channelcount": 8,
                                    "clipheight": 89.0,
                                    "data": {
                                        "clips": [
                                            {
                                                "absolutepath": "MultiChannelDrums.wav",
                                                "filename": "MultiChannelDrums.wav",
                                                "filekind": "audiofile",
                                                "id": "u845016149",
                                                "selection": [ 0.059210526315789, 0.396929824561404 ],
                                                "loop": 1,
                                                "content_state": {
                                                    "loop": 1
                                                }
                                            }
                                        ]
                                    },
                                    "id": "obj-13",
                                    "maxclass": "mc.playlist~",
                                    "mode": "basic",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "multichannelsignal", "signal", "", "dictionary" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 47.0, 144.0, 343.0, 90.0 ],
                                    "quality": "basic",
                                    "saved_attribute_attributes": {
                                        "candicane2": {
                                            "expression": ""
                                        },
                                        "candicane3": {
                                            "expression": ""
                                        },
                                        "candicane4": {
                                            "expression": ""
                                        },
                                        "candicane5": {
                                            "expression": ""
                                        },
                                        "candicane6": {
                                            "expression": ""
                                        },
                                        "candicane7": {
                                            "expression": ""
                                        },
                                        "candicane8": {
                                            "expression": ""
                                        }
                                    }
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 12,
                                    "numoutlets": 13,
                                    "outlettype": [ "", "signal", "signal", "", "signal", "signal", "", "signal", "signal", "", "signal", "signal", "int" ],
                                    "patching_rect": [ 47.0, 399.20000000000005, 803.0, 22.0 ],
                                    "text": "dk.crosstalk~"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpname.js",
                                    "id": "obj-340",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "dk.crosstalk~" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 280.4000244140625, 57.599853515625 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-85",
                                    "linecount": 4,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 10.0, 66.0, 485.0, 60.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "In this musical example there is a typical multi-channel drumset input (kick, snare, tom, ride) all going into dk.crosstalk~ and then being fed into different processes. This ensures that each channel can have completely independent processing without sacrificing onset detection sensitivity."
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 1 ],
                                    "midpoints": [ 317.8333333333333, 534.8109375, 304.31818181818187, 534.8109375 ],
                                    "order": 1,
                                    "source": [ "obj-1", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-18", 0 ],
                                    "midpoints": [ 709.8333333333334, 431.20000000000005, 1399.3502604166667, 431.20000000000005, 1399.3502604166667, 383.0, 1298.5, 383.0 ],
                                    "order": 0,
                                    "source": [ "obj-1", 10 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-19", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "midpoints": [ 448.5, 540.5609375, 728.5, 540.5609375 ],
                                    "source": [ "obj-1", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-32", 0 ],
                                    "source": [ "obj-1", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-33", 0 ],
                                    "source": [ "obj-1", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-41", 0 ],
                                    "source": [ "obj-1", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-42", 0 ],
                                    "order": 0,
                                    "source": [ "obj-1", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-45", 0 ],
                                    "source": [ "obj-1", 8 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-46", 0 ],
                                    "source": [ "obj-1", 7 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-50", 0 ],
                                    "source": [ "obj-1", 11 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-51", 0 ],
                                    "order": 1,
                                    "source": [ "obj-1", 10 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-96", 0 ],
                                    "midpoints": [ 317.8333333333333, 578.01015625, 394.5, 578.01015625 ],
                                    "order": 2,
                                    "source": [ "obj-1", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-14", 0 ],
                                    "source": [ "obj-104", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-53", 0 ],
                                    "source": [ "obj-104", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-96", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-105", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-67", 0 ],
                                    "hidden": 1,
                                    "midpoints": [ 173.5, 580.5, 56.5, 580.5 ],
                                    "source": [ "obj-106", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-82", 1 ],
                                    "midpoints": [ 1031.5, 774.0, 82.5, 774.0 ],
                                    "source": [ "obj-119", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-82", 0 ],
                                    "midpoints": [ 728.5, 774.0, 56.5, 774.0 ],
                                    "source": [ "obj-119", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-27", 0 ],
                                    "source": [ "obj-13", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-65", 1 ],
                                    "order": 0,
                                    "source": [ "obj-14", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-65", 0 ],
                                    "order": 1,
                                    "source": [ "obj-14", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-104", 0 ],
                                    "source": [ "obj-15", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-23", 1 ],
                                    "source": [ "obj-18", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-67", 0 ],
                                    "source": [ "obj-19", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "source": [ "obj-23", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-57", 0 ],
                                    "source": [ "obj-27", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-61", 0 ],
                                    "midpoints": [ 203.5, 293.20000000000005, 886.5, 293.20000000000005 ],
                                    "source": [ "obj-27", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 2 ],
                                    "source": [ "obj-29", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 1 ],
                                    "source": [ "obj-29", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "source": [ "obj-29", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-118", 0 ],
                                    "midpoints": [ 921.0, 580.5, 1064.5, 580.5 ],
                                    "source": [ "obj-3", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-119", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 0 ],
                                    "order": 1,
                                    "source": [ "obj-57", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-23", 0 ],
                                    "midpoints": [ 697.9545454545455, 339.628125, 1255.5, 339.628125 ],
                                    "order": 0,
                                    "source": [ "obj-57", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-29", 0 ],
                                    "source": [ "obj-57", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-58", 0 ],
                                    "order": 0,
                                    "source": [ "obj-57", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-59", 0 ],
                                    "source": [ "obj-57", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-60", 0 ],
                                    "midpoints": [ 697.9545454545455, 340.00000000000006, 755.5, 340.00000000000006 ],
                                    "order": 1,
                                    "source": [ "obj-57", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 5 ],
                                    "source": [ "obj-58", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 4 ],
                                    "source": [ "obj-58", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 8 ],
                                    "source": [ "obj-59", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 7 ],
                                    "source": [ "obj-59", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 6 ],
                                    "source": [ "obj-59", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 11 ],
                                    "source": [ "obj-60", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 10 ],
                                    "source": [ "obj-60", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-62", 0 ],
                                    "source": [ "obj-61", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-218", 1 ],
                                    "order": 0,
                                    "source": [ "obj-62", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-218", 0 ],
                                    "order": 1,
                                    "source": [ "obj-62", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-82", 1 ],
                                    "midpoints": [ 359.5, 774.0, 82.5, 774.0 ],
                                    "source": [ "obj-67", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-82", 0 ],
                                    "source": [ "obj-67", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-82", 1 ],
                                    "midpoints": [ 697.5, 774.0, 82.5, 774.0 ],
                                    "source": [ "obj-96", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-82", 0 ],
                                    "midpoints": [ 394.5, 774.0, 56.5, 774.0 ],
                                    "source": [ "obj-96", 0 ]
                                }
                            }
                        ],
                        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
                    },
                    "patching_rect": [ 38.0, 244.0, 116.0, 22.0 ],
                    "text": "p \"musical example\"",
                    "varname": "musical example"
                }
            },
            {
                "box": {
                    "id": "obj-37",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 0,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 0.0, 26.0, 1565.0, 855.0 ],
                        "showontab": 1,
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-18",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 1030.0, 422.0, 40.0, 22.0 ],
                                    "text": "*~ 0.3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-19",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "signal" ],
                                    "patching_rect": [ 733.0, 369.0, 260.0, 22.0 ],
                                    "text": "dk.convolver~ correctionMeinl.wav @gain 3000"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-27",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "multichannelsignal", "multichannelsignal" ],
                                    "patching_rect": [ 91.0, 269.0, 92.0, 22.0 ],
                                    "text": "mc.separate~ 4"
                                }
                            },
                            {
                                "box": {
                                    "bubble": 1,
                                    "fontname": "Arial",
                                    "fontsize": 13.0,
                                    "id": "obj-66",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 868.0, 707.0, 134.0, 54.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "notice descriptors coming only one at a time"
                                }
                            },
                            {
                                "box": {
                                    "bubble": 1,
                                    "bubbleside": 3,
                                    "fontname": "Arial",
                                    "fontsize": 13.0,
                                    "id": "obj-10",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 28.0, 179.0, 57.0, 40.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "play audio"
                                }
                            },
                            {
                                "box": {
                                    "bubble": 1,
                                    "bubblepoint": 0.0,
                                    "bubbleside": 2,
                                    "fontname": "Arial",
                                    "fontsize": 13.0,
                                    "id": "obj-14",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 902.0, 601.0, 77.0, 40.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "onset index"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-63",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 825.0, 615.0, 30.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "gate"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-62",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 1030.0, 369.0, 84.0, 22.0 ],
                                    "text": "mc.unpack~ 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-61",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 1030.0, 316.0, 164.0, 22.0 ],
                                    "text": "mc.mixdown~ 1 @autogain 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-60",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "signal", "signal" ],
                                    "patching_rect": [ 733.0, 422.0, 263.0, 49.0 ],
                                    "text": "dk.descriptors~ @envelope lin @highpassfreq 8000 @floor -35 @onthreshold 2.2 @offthreshold 1.5 @minslicelength 3307"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-59",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "signal", "signal" ],
                                    "patching_rect": [ 519.0, 456.0, 161.5454545454545, 22.0 ],
                                    "text": "dk.descriptors~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-58",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "signal", "signal" ],
                                    "patching_rect": [ 305.0, 456.0, 161.5454545454545, 22.0 ],
                                    "text": "dk.descriptors~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-57",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "signal", "signal", "signal", "signal" ],
                                    "patching_rect": [ 91.0, 316.0, 660.9999999999999, 22.0 ],
                                    "text": "mc.unpack~ 4"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-49",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 755.0, 615.0, 40.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "trigger"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-50",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 810.0, 549.0, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-51",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 744.0, 549.0, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "args": [ "@size", "small" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-52",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "dk.descriptordisplay.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 679.0, 649.0, 169.0, 169.0 ],
                                    "varname": "rbtnk.autoBpatcher_81897[4]",
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-43",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 629.0, 615.0, 30.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "gate"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-44",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 559.0, 615.0, 40.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "trigger"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-45",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 614.0, 549.0, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-46",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 548.0, 549.0, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "args": [ "@size", "small" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-47",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "dk.descriptordisplay.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 483.0, 649.0, 169.0, 169.0 ],
                                    "varname": "rbtnk.autoBpatcher_81897[3]",
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-39",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 433.0, 615.0, 30.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "gate"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-40",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 363.0, 615.0, 40.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "trigger"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-41",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 418.0, 549.0, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-42",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 352.0, 549.0, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "args": [ "@size", "small" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-48",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "dk.descriptordisplay.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 287.0, 649.0, 169.0, 169.0 ],
                                    "varname": "rbtnk.autoBpatcher_81897[2]",
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-30",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 238.0, 615.0, 30.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "gate"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 11.0,
                                    "id": "obj-31",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 167.0, 615.0, 40.0, 19.0 ],
                                    "saved_attribute_attributes": {
                                        "textcolor": {
                                            "expression": "themecolor.theme_textcolor"
                                        }
                                    },
                                    "text": "trigger"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-32",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 222.0, 549.0, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-33",
                                    "maxclass": "live.scope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 156.0, 549.0, 61.0, 64.0 ],
                                    "range": [ 0.0, 1.0 ],
                                    "samples": 88200.0
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 875.0, 649.0, 50.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "args": [ "@size", "small" ],
                                    "bgmode": 0,
                                    "border": 0,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "id": "obj-3",
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "maxclass": "bpatcher",
                                    "name": "dk.descriptordisplay.maxpat",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "offset": [ 0.0, 0.0 ],
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 91.0, 649.0, 169.0, 169.0 ],
                                    "varname": "rbtnk.autoBpatcher_81897[1]",
                                    "viewvisibility": 1
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-29",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "signal", "signal" ],
                                    "patching_rect": [ 91.0, 456.0, 161.5454545454545, 22.0 ],
                                    "text": "dk.descriptors~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-218",
                                    "local": 1,
                                    "maxclass": "ezdac~",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1030.0, 479.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "allowreorder": 0,
                                    "channelcount": 8,
                                    "clipheight": 89.0,
                                    "data": {
                                        "clips": [
                                            {
                                                "absolutepath": "MultiChannelDrums.wav",
                                                "filename": "MultiChannelDrums.wav",
                                                "filekind": "audiofile",
                                                "id": "u845016149",
                                                "loop": 1,
                                                "content_state": {
                                                    "loop": 1
                                                }
                                            }
                                        ]
                                    },
                                    "id": "obj-13",
                                    "maxclass": "mc.playlist~",
                                    "mode": "basic",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "multichannelsignal", "signal", "", "dictionary" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 91.0, 154.0, 343.0, 90.0 ],
                                    "quality": "basic",
                                    "saved_attribute_attributes": {
                                        "candicane2": {
                                            "expression": ""
                                        },
                                        "candicane3": {
                                            "expression": ""
                                        },
                                        "candicane4": {
                                            "expression": ""
                                        },
                                        "candicane5": {
                                            "expression": ""
                                        },
                                        "candicane6": {
                                            "expression": ""
                                        },
                                        "candicane7": {
                                            "expression": ""
                                        },
                                        "candicane8": {
                                            "expression": ""
                                        }
                                    }
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 12,
                                    "numoutlets": 13,
                                    "outlettype": [ "", "signal", "signal", "", "signal", "signal", "", "signal", "signal", "", "signal", "signal", "int" ],
                                    "patching_rect": [ 91.0, 502.0, 803.0, 22.0 ],
                                    "text": "dk.crosstalk~"
                                }
                            },
                            {
                                "box": {
                                    "border": 0,
                                    "filename": "helpdetails.js",
                                    "id": "obj-219",
                                    "ignoreclick": 1,
                                    "jsarguments": [ "dk.crosstalk~" ],
                                    "maxclass": "jsui",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 10.0, 10.0, 535.0, 130.0 ]
                                }
                            },
                            {
                                "box": {
                                    "background": 1,
                                    "bgcolor": [ 0.9, 0.65, 0.05, 1.0 ],
                                    "fontface": 1,
                                    "hint": "",
                                    "id": "obj-11",
                                    "ignoreclick": 1,
                                    "legacytextcolor": 1,
                                    "maxclass": "textbutton",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "", "int" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 47.0, 154.0, 20.0, 20.0 ],
                                    "rounded": 60.0,
                                    "saved_attribute_attributes": {
                                        "bgcolor": {
                                            "expression": "themecolor.lesson_step_circle"
                                        }
                                    },
                                    "text": "1",
                                    "textcolor": [ 0.34902, 0.34902, 0.34902, 1.0 ]
                                }
                            },
                            {
                                "box": {
                                    "background": 1,
                                    "bgcolor": [ 0.9, 0.65, 0.05, 1.0 ],
                                    "fontface": 1,
                                    "hint": "",
                                    "id": "obj-5",
                                    "ignoreclick": 1,
                                    "legacytextcolor": 1,
                                    "maxclass": "textbutton",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "", "int" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 1006.0, 724.0, 20.0, 20.0 ],
                                    "rounded": 60.0,
                                    "saved_attribute_attributes": {
                                        "bgcolor": {
                                            "expression": "themecolor.lesson_step_circle"
                                        }
                                    },
                                    "text": "2",
                                    "textcolor": [ 0.34902, 0.34902, 0.34902, 1.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-32", 0 ],
                                    "source": [ "obj-1", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-33", 0 ],
                                    "source": [ "obj-1", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-41", 0 ],
                                    "source": [ "obj-1", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-42", 0 ],
                                    "source": [ "obj-1", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-45", 0 ],
                                    "source": [ "obj-1", 8 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-46", 0 ],
                                    "source": [ "obj-1", 7 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-47", 0 ],
                                    "source": [ "obj-1", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-48", 0 ],
                                    "source": [ "obj-1", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-50", 0 ],
                                    "source": [ "obj-1", 11 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-51", 0 ],
                                    "source": [ "obj-1", 10 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-52", 0 ],
                                    "source": [ "obj-1", 9 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "source": [ "obj-1", 12 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-27", 0 ],
                                    "source": [ "obj-13", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-218", 1 ],
                                    "order": 0,
                                    "source": [ "obj-18", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-218", 0 ],
                                    "order": 1,
                                    "source": [ "obj-18", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-60", 0 ],
                                    "source": [ "obj-19", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-57", 0 ],
                                    "source": [ "obj-27", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-61", 0 ],
                                    "midpoints": [ 173.5, 303.5, 1039.5, 303.5 ],
                                    "source": [ "obj-27", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 2 ],
                                    "source": [ "obj-29", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 1 ],
                                    "source": [ "obj-29", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "source": [ "obj-29", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-19", 0 ],
                                    "source": [ "obj-57", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-29", 0 ],
                                    "source": [ "obj-57", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-58", 0 ],
                                    "source": [ "obj-57", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-59", 0 ],
                                    "source": [ "obj-57", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 5 ],
                                    "source": [ "obj-58", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 4 ],
                                    "source": [ "obj-58", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 3 ],
                                    "source": [ "obj-58", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 8 ],
                                    "source": [ "obj-59", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 7 ],
                                    "source": [ "obj-59", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 6 ],
                                    "source": [ "obj-59", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 11 ],
                                    "midpoints": [ 986.5, 491.85247802734375, 884.5, 491.85247802734375 ],
                                    "source": [ "obj-60", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 10 ],
                                    "midpoints": [ 905.1666666666666, 481.97125244140625, 813.2272727272727, 481.97125244140625 ],
                                    "source": [ "obj-60", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 9 ],
                                    "source": [ "obj-60", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-62", 0 ],
                                    "source": [ "obj-61", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-18", 0 ],
                                    "source": [ "obj-62", 0 ]
                                }
                            }
                        ],
                        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
                    },
                    "patching_rect": [ 38.0, 190.0, 47.0, 22.0 ],
                    "text": "p basic"
                }
            }
        ],
        "lines": [],
        "parameters": {
            "obj-37::obj-3::obj-61": [ "live.numbox[13]", "live.numbox", 0 ],
            "obj-37::obj-3::obj-64": [ "live.numbox[10]", "live.numbox", 0 ],
            "obj-37::obj-3::obj-67": [ "live.numbox[8]", "live.numbox", 0 ],
            "obj-37::obj-3::obj-68": [ "live.numbox[12]", "live.numbox", 0 ],
            "obj-37::obj-47::obj-61": [ "live.numbox[37]", "live.numbox", 0 ],
            "obj-37::obj-47::obj-64": [ "live.numbox[39]", "live.numbox", 0 ],
            "obj-37::obj-47::obj-67": [ "live.numbox[38]", "live.numbox", 0 ],
            "obj-37::obj-47::obj-68": [ "live.numbox[20]", "live.numbox", 0 ],
            "obj-37::obj-48::obj-61": [ "live.numbox[36]", "live.numbox", 0 ],
            "obj-37::obj-48::obj-64": [ "live.numbox[18]", "live.numbox", 0 ],
            "obj-37::obj-48::obj-67": [ "live.numbox[17]", "live.numbox", 0 ],
            "obj-37::obj-48::obj-68": [ "live.numbox[19]", "live.numbox", 0 ],
            "obj-37::obj-52::obj-61": [ "live.numbox[43]", "live.numbox", 0 ],
            "obj-37::obj-52::obj-64": [ "live.numbox[40]", "live.numbox", 0 ],
            "obj-37::obj-52::obj-67": [ "live.numbox[41]", "live.numbox", 0 ],
            "obj-37::obj-52::obj-68": [ "live.numbox[42]", "live.numbox", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-144::obj-54::obj-10": [ "highPass[21]", "highPass", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-144::obj-54::obj-12": [ "fdnGain[20]", "fdnGain", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-144::obj-54::obj-2": [ "early[21]", "early", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-144::obj-54::obj-3": [ "feedback[20]", "feedback", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-144::obj-54::obj-33": [ "dryWet[20]", "dryWet", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-144::obj-54::obj-35": [ "smoothTime[22]", "smoothTime", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-144::obj-54::obj-5": [ "damp[22]", "damp", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-144::obj-54::obj-9": [ "crossover[20]", "crossover", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-149::obj-54::obj-10": [ "highPass[20]", "highPass", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-149::obj-54::obj-12": [ "fdnGain[21]", "fdnGain", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-149::obj-54::obj-2": [ "early[20]", "early", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-149::obj-54::obj-3": [ "feedback[21]", "feedback", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-149::obj-54::obj-33": [ "dryWet[21]", "dryWet", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-149::obj-54::obj-35": [ "smoothTime[21]", "smoothTime", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-149::obj-54::obj-5": [ "damp[21]", "damp", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-149::obj-54::obj-9": [ "crossover[21]", "crossover", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-151::obj-54::obj-10": [ "highPass[19]", "highPass", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-151::obj-54::obj-12": [ "fdnGain[19]", "fdnGain", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-151::obj-54::obj-2": [ "early[19]", "early", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-151::obj-54::obj-3": [ "feedback[19]", "feedback", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-151::obj-54::obj-33": [ "dryWet[19]", "dryWet", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-151::obj-54::obj-35": [ "smoothTime[19]", "smoothTime", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-151::obj-54::obj-5": [ "damp[19]", "damp", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-151::obj-54::obj-9": [ "crossover[19]", "crossover", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-153::obj-54::obj-10": [ "highPass", "highPass", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-153::obj-54::obj-12": [ "fdnGain", "fdnGain", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-153::obj-54::obj-2": [ "early", "early", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-153::obj-54::obj-3": [ "feedback", "feedback", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-153::obj-54::obj-33": [ "dryWet", "dryWet", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-153::obj-54::obj-35": [ "smoothTime", "smoothTime", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-153::obj-54::obj-5": [ "damp", "damp", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-153::obj-54::obj-9": [ "crossover", "crossover", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-33::obj-54::obj-10": [ "highPass[25]", "highPass", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-33::obj-54::obj-12": [ "fdnGain[25]", "fdnGain", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-33::obj-54::obj-2": [ "early[25]", "early", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-33::obj-54::obj-3": [ "feedback[25]", "feedback", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-33::obj-54::obj-33": [ "dryWet[25]", "dryWet", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-33::obj-54::obj-35": [ "smoothTime[25]", "smoothTime", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-33::obj-54::obj-5": [ "damp[25]", "damp", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-33::obj-54::obj-9": [ "crossover[25]", "crossover", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-35::obj-54::obj-10": [ "highPass[24]", "highPass", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-35::obj-54::obj-12": [ "fdnGain[24]", "fdnGain", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-35::obj-54::obj-2": [ "early[24]", "early", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-35::obj-54::obj-3": [ "feedback[24]", "feedback", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-35::obj-54::obj-33": [ "dryWet[24]", "dryWet", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-35::obj-54::obj-35": [ "smoothTime[24]", "smoothTime", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-35::obj-54::obj-5": [ "damp[24]", "damp", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-35::obj-54::obj-9": [ "crossover[24]", "crossover", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-38::obj-54::obj-10": [ "highPass[23]", "highPass", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-38::obj-54::obj-12": [ "fdnGain[23]", "fdnGain", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-38::obj-54::obj-2": [ "early[23]", "early", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-38::obj-54::obj-3": [ "feedback[23]", "feedback", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-38::obj-54::obj-33": [ "dryWet[23]", "dryWet", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-38::obj-54::obj-35": [ "smoothTime[23]", "smoothTime", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-38::obj-54::obj-5": [ "damp[23]", "damp", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-38::obj-54::obj-9": [ "crossover[23]", "crossover", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-40::obj-54::obj-10": [ "highPass[22]", "highPass", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-40::obj-54::obj-12": [ "fdnGain[22]", "fdnGain", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-40::obj-54::obj-2": [ "early[22]", "early", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-40::obj-54::obj-3": [ "feedback[22]", "feedback", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-40::obj-54::obj-33": [ "dryWet[22]", "dryWet", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-40::obj-54::obj-35": [ "smoothTime[20]", "smoothTime", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-40::obj-54::obj-5": [ "damp[20]", "damp", 0 ],
            "obj-38::obj-10::obj-117::obj-119::obj-40::obj-54::obj-9": [ "crossover[22]", "crossover", 0 ],
            "obj-38::obj-119::obj-104": [ "live.drop[6]", "live.drop", 0 ],
            "obj-38::obj-119::obj-11": [ "loop[2]", "loop", 0 ],
            "obj-38::obj-119::obj-126": [ "lengthabsolute[2]", "lengthabsolute", 0 ],
            "obj-38::obj-119::obj-128": [ "startabsolute[2]", "startabsolute", 0 ],
            "obj-38::obj-119::obj-138": [ "voices[2]", "voices", 0 ],
            "obj-38::obj-119::obj-140": [ "steal[2]", "steal", 0 ],
            "obj-38::obj-119::obj-167": [ "gain[2]", "gain", 0 ],
            "obj-38::obj-119::obj-173": [ "absoluteview[2]", "absoluteview", 0 ],
            "obj-38::obj-119::obj-193": [ "pitch[2]", "pitch", 0 ],
            "obj-38::obj-119::obj-197": [ "timestretch[2]", "timestretch", 0 ],
            "obj-38::obj-119::obj-2": [ "out[2]", "out", 0 ],
            "obj-38::obj-119::obj-216": [ "tabopen[2]", "tabopen", 1 ],
            "obj-38::obj-119::obj-255": [ "speed[2]", "speed", 0 ],
            "obj-38::obj-119::obj-38": [ "in[2]", "in", 0 ],
            "obj-38::obj-119::obj-46": [ "incurve[2]", "incurve", 0 ],
            "obj-38::obj-119::obj-52": [ "algorithm[2]", "algorithm", 0 ],
            "obj-38::obj-119::obj-55": [ "start[2]", "start", 0 ],
            "obj-38::obj-119::obj-58": [ "length[2]", "length", 0 ],
            "obj-38::obj-119::obj-67": [ "outcurve[2]", "outcurve", 0 ],
            "obj-38::obj-67::obj-104": [ "live.drop[4]", "live.drop", 0 ],
            "obj-38::obj-67::obj-11": [ "loop", "loop", 0 ],
            "obj-38::obj-67::obj-126": [ "lengthabsolute", "lengthabsolute", 0 ],
            "obj-38::obj-67::obj-128": [ "startabsolute", "startabsolute", 0 ],
            "obj-38::obj-67::obj-138": [ "voices", "voices", 0 ],
            "obj-38::obj-67::obj-140": [ "steal", "steal", 0 ],
            "obj-38::obj-67::obj-167": [ "gain", "gain", 0 ],
            "obj-38::obj-67::obj-173": [ "absoluteview", "absoluteview", 0 ],
            "obj-38::obj-67::obj-193": [ "pitch", "pitch", 0 ],
            "obj-38::obj-67::obj-197": [ "timestretch", "timestretch", 0 ],
            "obj-38::obj-67::obj-2": [ "out", "out", 0 ],
            "obj-38::obj-67::obj-216": [ "tabopen", "tabopen", 1 ],
            "obj-38::obj-67::obj-255": [ "speed", "speed", 0 ],
            "obj-38::obj-67::obj-38": [ "in", "in", 0 ],
            "obj-38::obj-67::obj-46": [ "incurve", "incurve", 0 ],
            "obj-38::obj-67::obj-52": [ "algorithm", "algorithm", 0 ],
            "obj-38::obj-67::obj-55": [ "start", "start", 0 ],
            "obj-38::obj-67::obj-58": [ "length", "length", 0 ],
            "obj-38::obj-67::obj-67": [ "outcurve", "outcurve", 0 ],
            "obj-38::obj-96::obj-104": [ "live.drop[5]", "live.drop", 0 ],
            "obj-38::obj-96::obj-11": [ "loop[1]", "loop", 0 ],
            "obj-38::obj-96::obj-126": [ "lengthabsolute[1]", "lengthabsolute", 0 ],
            "obj-38::obj-96::obj-128": [ "startabsolute[1]", "startabsolute", 0 ],
            "obj-38::obj-96::obj-138": [ "voices[1]", "voices", 0 ],
            "obj-38::obj-96::obj-140": [ "steal[1]", "steal", 0 ],
            "obj-38::obj-96::obj-167": [ "gain[1]", "gain", 0 ],
            "obj-38::obj-96::obj-173": [ "absoluteview[1]", "absoluteview", 0 ],
            "obj-38::obj-96::obj-193": [ "pitch[1]", "pitch", 0 ],
            "obj-38::obj-96::obj-197": [ "timestretch[1]", "timestretch", 0 ],
            "obj-38::obj-96::obj-2": [ "out[1]", "out", 0 ],
            "obj-38::obj-96::obj-216": [ "tabopen[1]", "tabopen", 1 ],
            "obj-38::obj-96::obj-255": [ "speed[1]", "speed", 0 ],
            "obj-38::obj-96::obj-38": [ "in[1]", "in", 0 ],
            "obj-38::obj-96::obj-46": [ "incurve[1]", "incurve", 0 ],
            "obj-38::obj-96::obj-52": [ "algorithm[1]", "algorithm", 0 ],
            "obj-38::obj-96::obj-55": [ "start[1]", "start", 0 ],
            "obj-38::obj-96::obj-58": [ "length[1]", "length", 0 ],
            "obj-38::obj-96::obj-67": [ "outcurve[1]", "outcurve", 0 ],
            "parameter_overrides": {
                "obj-37::obj-3::obj-61": {
                    "parameter_longname": "live.numbox[13]"
                },
                "obj-37::obj-3::obj-64": {
                    "parameter_longname": "live.numbox[10]"
                },
                "obj-37::obj-3::obj-67": {
                    "parameter_longname": "live.numbox[8]"
                },
                "obj-37::obj-3::obj-68": {
                    "parameter_longname": "live.numbox[12]"
                },
                "obj-37::obj-47::obj-61": {
                    "parameter_longname": "live.numbox[37]"
                },
                "obj-37::obj-47::obj-64": {
                    "parameter_longname": "live.numbox[39]"
                },
                "obj-37::obj-47::obj-67": {
                    "parameter_longname": "live.numbox[38]"
                },
                "obj-37::obj-47::obj-68": {
                    "parameter_longname": "live.numbox[20]"
                },
                "obj-37::obj-48::obj-61": {
                    "parameter_longname": "live.numbox[36]"
                },
                "obj-37::obj-48::obj-64": {
                    "parameter_longname": "live.numbox[18]"
                },
                "obj-37::obj-48::obj-67": {
                    "parameter_longname": "live.numbox[17]"
                },
                "obj-37::obj-48::obj-68": {
                    "parameter_longname": "live.numbox[19]"
                },
                "obj-37::obj-52::obj-61": {
                    "parameter_longname": "live.numbox[43]"
                },
                "obj-37::obj-52::obj-64": {
                    "parameter_longname": "live.numbox[40]"
                },
                "obj-37::obj-52::obj-67": {
                    "parameter_longname": "live.numbox[41]"
                },
                "obj-37::obj-52::obj-68": {
                    "parameter_longname": "live.numbox[42]"
                },
                "obj-38::obj-119::obj-104": {
                    "parameter_longname": "live.drop[6]"
                },
                "obj-38::obj-119::obj-11": {
                    "parameter_longname": "loop[2]"
                },
                "obj-38::obj-119::obj-126": {
                    "parameter_longname": "lengthabsolute[2]"
                },
                "obj-38::obj-119::obj-128": {
                    "parameter_longname": "startabsolute[2]"
                },
                "obj-38::obj-119::obj-138": {
                    "parameter_longname": "voices[2]"
                },
                "obj-38::obj-119::obj-140": {
                    "parameter_longname": "steal[2]"
                },
                "obj-38::obj-119::obj-167": {
                    "parameter_longname": "gain[2]"
                },
                "obj-38::obj-119::obj-173": {
                    "parameter_longname": "absoluteview[2]"
                },
                "obj-38::obj-119::obj-193": {
                    "parameter_longname": "pitch[2]"
                },
                "obj-38::obj-119::obj-197": {
                    "parameter_longname": "timestretch[2]"
                },
                "obj-38::obj-119::obj-2": {
                    "parameter_longname": "out[2]"
                },
                "obj-38::obj-119::obj-216": {
                    "parameter_longname": "tabopen[2]"
                },
                "obj-38::obj-119::obj-255": {
                    "parameter_longname": "speed[2]"
                },
                "obj-38::obj-119::obj-38": {
                    "parameter_longname": "in[2]"
                },
                "obj-38::obj-119::obj-46": {
                    "parameter_longname": "incurve[2]"
                },
                "obj-38::obj-119::obj-52": {
                    "parameter_longname": "algorithm[2]"
                },
                "obj-38::obj-119::obj-55": {
                    "parameter_longname": "start[2]"
                },
                "obj-38::obj-119::obj-58": {
                    "parameter_longname": "length[2]"
                },
                "obj-38::obj-119::obj-67": {
                    "parameter_longname": "outcurve[2]"
                },
                "obj-38::obj-96::obj-104": {
                    "parameter_longname": "live.drop[5]"
                },
                "obj-38::obj-96::obj-11": {
                    "parameter_longname": "loop[1]"
                },
                "obj-38::obj-96::obj-126": {
                    "parameter_longname": "lengthabsolute[1]"
                },
                "obj-38::obj-96::obj-128": {
                    "parameter_longname": "startabsolute[1]"
                },
                "obj-38::obj-96::obj-138": {
                    "parameter_longname": "voices[1]"
                },
                "obj-38::obj-96::obj-140": {
                    "parameter_longname": "steal[1]"
                },
                "obj-38::obj-96::obj-167": {
                    "parameter_longname": "gain[1]"
                },
                "obj-38::obj-96::obj-173": {
                    "parameter_longname": "absoluteview[1]"
                },
                "obj-38::obj-96::obj-193": {
                    "parameter_longname": "pitch[1]"
                },
                "obj-38::obj-96::obj-197": {
                    "parameter_longname": "timestretch[1]"
                },
                "obj-38::obj-96::obj-2": {
                    "parameter_longname": "out[1]"
                },
                "obj-38::obj-96::obj-216": {
                    "parameter_longname": "tabopen[1]"
                },
                "obj-38::obj-96::obj-255": {
                    "parameter_longname": "speed[1]"
                },
                "obj-38::obj-96::obj-38": {
                    "parameter_longname": "in[1]"
                },
                "obj-38::obj-96::obj-46": {
                    "parameter_longname": "incurve[1]"
                },
                "obj-38::obj-96::obj-52": {
                    "parameter_longname": "algorithm[1]"
                },
                "obj-38::obj-96::obj-55": {
                    "parameter_longname": "start[1]"
                },
                "obj-38::obj-96::obj-58": {
                    "parameter_longname": "length[1]"
                },
                "obj-38::obj-96::obj-67": {
                    "parameter_longname": "outcurve[1]"
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0,
        "styles": [
            {
                "name": "AudioStatus_Menu",
                "default": {
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0,
                        "color": [ 0.294118, 0.313726, 0.337255, 1 ],
                        "color1": [ 0.454902, 0.462745, 0.482353, 0.0 ],
                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                        "proportion": 0.39,
                        "type": "color"
                    }
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "Luca",
                "default": {
                    "accentcolor": [ 0.32549, 0.345098, 0.372549, 1.0 ],
                    "bgcolor": [ 0.904179, 0.895477, 0.842975, 0.56 ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0,
                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                        "color1": [ 0.862745, 0.870588, 0.878431, 1.0 ],
                        "color2": [ 0.65098, 0.666667, 0.662745, 1.0 ],
                        "proportion": 0.39,
                        "type": "gradient"
                    },
                    "color": [ 0.475135, 0.293895, 0.251069, 1.0 ],
                    "elementcolor": [ 0.786675, 0.801885, 0.845022, 1.0 ],
                    "fontname": [ "Open Sans Semibold" ],
                    "selectioncolor": [ 0.720698, 0.16723, 0.080014, 1.0 ],
                    "textcolor_inverse": [ 0.239216, 0.254902, 0.278431, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "Matt",
                "default": {
                    "fontface": [ 1 ],
                    "fontsize": [ 10.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "PAt_style0",
                "default": {
                    "accentcolor": [ 0.65098, 0.666667, 0.662745, 1.0 ],
                    "bgcolor": [ 0.901961, 0.901961, 0.901961, 1.0 ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0,
                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                        "color1": [ 0.862745, 0.870588, 0.878431, 1.0 ],
                        "color2": [ 0.862745, 0.870588, 0.878431, 1.0 ],
                        "proportion": 0.39,
                        "type": "gradient"
                    },
                    "clearcolor": [ 1.0, 0.947758, 0.687073, 1.0 ],
                    "color": [ 0.952941, 0.564706, 0.098039, 1.0 ],
                    "fontname": [ "Arial" ],
                    "fontsize": [ 12.0 ],
                    "textcolor_inverse": [ 0.0, 0.0, 0.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "WTF",
                "default": {
                    "accentcolor": [ 0.50764, 0.065317, 0.112129, 1.0 ],
                    "bgcolor": [ 0.163647, 0.174699, 0.17409, 1.0 ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0,
                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                        "color1": [ 0.32549, 0.345098, 0.372549, 1.0 ],
                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                        "proportion": 0.39,
                        "type": "gradient"
                    },
                    "color": [ 0.113725, 0.580392, 0.737255, 1.0 ],
                    "elementcolor": [ 0.461105, 0.492646, 0.591878, 1.0 ],
                    "fontname": [ "HydrogenType" ],
                    "fontsize": [ 18.0 ],
                    "patchlinecolor": [ 0.231373, 0.121569, 0.305882, 0.9 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classic",
                "default": {
                    "accentcolor": [ 0.498039, 0.498039, 0.498039, 1.0 ],
                    "bgcolor": [ 0.83978, 0.839941, 0.839753, 1.0 ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "color": [ 0.839216, 0.839216, 0.839216, 1.0 ],
                        "color1": [ 0.83978, 0.839941, 0.839753, 1.0 ],
                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                        "proportion": 0.39,
                        "type": "color"
                    },
                    "color": [ 0.498039, 0.498039, 0.498039, 1.0 ],
                    "fontname": [ "Geneva" ],
                    "fontsize": [ 9.0 ],
                    "patchlinecolor": [ 0.0, 0.0, 0.0, 1.0 ],
                    "textcolor_inverse": [ 0.0, 0.0, 0.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicButton",
                "default": {
                    "color": [ 1.0, 0.890196, 0.090196, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicDial",
                "default": {
                    "color": [ 1.0, 0.890196, 0.090196, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicGain~",
                "default": {
                    "color": [ 0.380392, 0.380392, 0.380392, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicGswitch",
                "default": {
                    "accentcolor": [ 1.0, 1.0, 1.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicGswitch2",
                "default": {
                    "accentcolor": [ 1.0, 1.0, 1.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicKslider",
                "default": {
                    "bgcolor": [ 0.0, 0.0, 0.0, 1.0 ],
                    "color": [ 1.0, 1.0, 1.0, 1.0 ],
                    "elementcolor": [ 0.498039, 0.498039, 0.498039, 1.0 ],
                    "selectioncolor": [ 0.498039, 0.498039, 0.498039, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicLed",
                "default": {
                    "color": [ 1.0, 0.0, 0.0, 1.0 ],
                    "elementcolor": [ 0.6, 0.0, 0.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicMatrixctrl",
                "default": {
                    "color": [ 1.0, 0.0, 0.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicMeter~",
                "default": {
                    "bgcolor": [ 0.380392, 0.380392, 0.380392, 1.0 ],
                    "elementcolor": [ 0.498039, 0.498039, 0.498039, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicNodes",
                "default": {
                    "color": [ 0.839216, 0.839216, 0.839216, 1.0 ],
                    "elementcolor": [ 0.498039, 0.498039, 0.498039, 1.0 ],
                    "fontsize": [ 9.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicNslider",
                "default": {
                    "color": [ 0.0, 0.0, 0.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicNumber",
                "default": {
                    "selectioncolor": [ 1.0, 0.890196, 0.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicPictslider",
                "default": {
                    "elementcolor": [ 0.498039, 0.498039, 0.498039, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicPreset",
                "default": {
                    "color": [ 1.0, 0.890196, 0.090196, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicScope~",
                "default": {
                    "bgcolor": [ 0.498039, 0.498039, 0.498039, 1.0 ],
                    "color": [ 0.462745, 0.933333, 0.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicTab",
                "default": {
                    "color": [ 0.498039, 0.498039, 0.498039, 1.0 ],
                    "elementcolor": [ 0.839216, 0.839216, 0.839216, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicTextbutton",
                "default": {
                    "accentcolor": [ 0.0, 0.0, 0.0, 1.0 ],
                    "color": [ 1.0, 1.0, 1.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicToggle",
                "default": {
                    "color": [ 0.380392, 0.380392, 0.380392, 1.0 ],
                    "elementcolor": [ 0.376471, 0.384314, 0.4, 0.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicUmenu",
                "default": {
                    "color": [ 1.0, 1.0, 1.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "classicWaveform~",
                "default": {
                    "color": [ 0.380392, 0.380392, 0.380392, 1.0 ],
                    "selectioncolor": [ 0.498039, 0.498039, 0.498039, 0.5 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "dark-night-patch",
                "default": {
                    "accentcolor": [ 0.952941, 0.564706, 0.098039, 1.0 ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                        "proportion": 0.39,
                        "type": "gradient"
                    },
                    "patchlinecolor": [ 0.439216, 0.74902, 0.254902, 0.898039 ],
                    "textcolor": [ 0.862745, 0.870588, 0.878431, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "jpatcher001",
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "jpatcher002",
                "default": {
                    "bgfillcolor": {
                        "angle": 270.0,
                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                        "color1": [ 0.32549, 0.345098, 0.372549, 0.0 ],
                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                        "proportion": 0.39,
                        "type": "color"
                    },
                    "clearcolor": [ 0.32549, 0.345098, 0.372549, 0.0 ],
                    "fontname": [ "Ableton Sans Book" ],
                    "fontsize": [ 9.5 ],
                    "patchlinecolor": [ 0.65098, 0.65098, 0.65098, 0.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "jpink",
                "default": {
                    "accentcolor": [ 0.619608, 0.0, 0.360784, 1.0 ],
                    "bgcolor": [ 0.862745, 0.870588, 0.878431, 1.0 ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0,
                        "color": [ 0.619608, 0.0, 0.360784, 1.0 ],
                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                        "proportion": 0.39,
                        "type": "color"
                    },
                    "clearcolor": [ 0.113725, 0.607843, 0.607843, 1.0 ],
                    "color": [ 0.619608, 0.0, 0.360784, 1.0 ],
                    "elementcolor": [ 0.619608, 0.0, 0.360784, 1.0 ],
                    "patchlinecolor": [ 0.65, 0.65, 0.65, 1.0 ],
                    "selectioncolor": [ 0.619608, 0.0, 0.360784, 1.0 ],
                    "textcolor": [ 0.619608, 0.0, 0.360784, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "ksliderWhite",
                "default": {
                    "color": [ 1.0, 1.0, 1.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "lightbutton",
                "default": {
                    "bgcolor": [ 0.309495, 0.299387, 0.299789, 1.0 ],
                    "elementcolor": [ 0.654902, 0.572549, 0.376471, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "max6box",
                "default": {
                    "accentcolor": [ 0.8, 0.839216, 0.709804, 1.0 ],
                    "bgcolor": [ 1.0, 1.0, 1.0, 0.5 ],
                    "textcolor_inverse": [ 0.0, 0.0, 0.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "max6inlet",
                "default": {
                    "color": [ 0.423529, 0.372549, 0.27451, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "max6message",
                "default": {
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0,
                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                        "color1": [ 0.866667, 0.866667, 0.866667, 1.0 ],
                        "color2": [ 0.788235, 0.788235, 0.788235, 1.0 ],
                        "proportion": 0.39,
                        "type": "gradient"
                    },
                    "textcolor_inverse": [ 0.0, 0.0, 0.0, 1.0 ]
                },
                "parentstyle": "max6box",
                "multi": 0
            },
            {
                "name": "max6outlet",
                "default": {
                    "color": [ 0.0, 0.454902, 0.498039, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "newobjBlue-1",
                "default": {
                    "accentcolor": [ 0.317647, 0.654902, 0.976471, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "newobjBrown-1",
                "default": {
                    "accentcolor": [ 0.654902, 0.572549, 0.376471, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "newobjCyan-1",
                "default": {
                    "accentcolor": [ 0.029546, 0.773327, 0.821113, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "newobjGreen-1",
                "default": {
                    "accentcolor": [ 0.0, 0.533333, 0.168627, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "newobjMagenta-1",
                "default": {
                    "accentcolor": [ 0.840663, 0.060168, 0.769195, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "newobjRed-1",
                "default": {
                    "accentcolor": [ 0.784314, 0.145098, 0.023529, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "newobjYellow-1",
                "default": {
                    "accentcolor": [ 0.82517, 0.78181, 0.059545, 1.0 ],
                    "fontsize": [ 12.059008 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "newobjYellow-2",
                "default": {
                    "accentcolor": [ 0.82517, 0.78181, 0.059545, 1.0 ],
                    "fontsize": [ 12.059008 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "numberGold-1",
                "default": {
                    "accentcolor": [ 0.764706, 0.592157, 0.101961, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "purple",
                "default": {
                    "bgcolor": [ 0.304029, 0.250694, 0.285628, 1.0 ],
                    "textcolor_inverse": [ 0.701961, 0.415686, 0.886275, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "receives",
                "default": {
                    "accentcolor": [ 0.870588, 0.415686, 0.062745, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "rsliderGold",
                "default": {
                    "bgcolor": [ 0.764706, 0.592157, 0.101961, 1.0 ],
                    "color": [ 0.646639, 0.821777, 0.854593, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "sends",
                "default": {
                    "accentcolor": [ 0.0, 0.533333, 0.168627, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "sliderGold-1",
                "default": {
                    "accentcolor": [ 0.764706, 0.592157, 0.101961, 1.0 ],
                    "color": [ 0.907107, 0.934609, 0.842715, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "tap",
                "default": {
                    "fontname": [ "Lato Light" ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "tastefulltoggle",
                "default": {
                    "bgcolor": [ 0.185512, 0.263736, 0.260626, 1.0 ],
                    "color": [ 0.941176, 0.690196, 0.196078, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "tastefultoggle",
                "default": {
                    "bgcolor": [ 0.287863, 0.333333, 0.329398, 1.0 ],
                    "color": [ 0.941176, 0.690196, 0.196078, 1.0 ],
                    "elementcolor": [ 0.654902, 0.572549, 0.376471, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "test",
                "default": {
                    "fontface": [ 1 ],
                    "fontsize": [ 10.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "whitey",
                "default": {
                    "fontname": [ "Dirty Ego" ],
                    "fontsize": [ 36.0 ],
                    "patchlinecolor": [ 0.199068, 0.062496, 0.060031, 0.9 ],
                    "selectioncolor": [ 0.011765, 0.396078, 0.752941, 1.0 ],
                    "textcolor_inverse": [ 0.65098, 0.666667, 0.662745, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            }
        ],
        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
    }
}