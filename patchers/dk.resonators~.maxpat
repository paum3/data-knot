{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 1,
            "revision": 2,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 128.0, 104.0, 1775.0, 891.0 ],
        "boxes": [
            {
                "box": {
                    "id": "obj-118",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1146.5357142857142, 284.6357385728518, 61.0, 22.0 ],
                    "text": "s #0dump"
                }
            },
            {
                "box": {
                    "id": "obj-117",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 156.0, 158.0, 1480.0, 546.0 ],
                        "subpatcher_template": "Default",
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-195",
                                    "linecount": 4,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1261.0, 37.0, 172.0, 60.0 ],
                                    "text": "Take incoming dictionaries and filter out anything coming from the parameterfilter attribute."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-187",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 72.0, 475.0, 73.0, 20.0 ],
                                    "text": "filtered dicts"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-186",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 72.0, 34.0, 118.0, 20.0 ],
                                    "text": "incoming dump dicts"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-176",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 793.0, 422.0, 89.0, 22.0 ],
                                    "text": "prepend preset"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-177",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 793.0, 374.0, 127.5, 22.0 ],
                                    "text": "zl reg"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-178",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 902.0, 181.0, 38.0, 22.0 ],
                                    "text": "zl reg"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-179",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 902.0, 278.0, 96.0, 22.0 ],
                                    "text": "prepend remove"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-180",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 902.0, 230.0, 47.0, 22.0 ],
                                    "text": "zl iter 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-181",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "bang", "bang", "" ],
                                    "patching_rect": [ 793.0, 133.0, 236.0, 22.0 ],
                                    "text": "t b b l"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-182",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                    "patching_rect": [ 902.0, 326.0, 61.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacy": 1,
                                        "parameter_enable": 0,
                                        "parameter_mappable": 0
                                    },
                                    "text": "dict"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-175",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "patching_rect": [ 37.0, 133.0, 60.0, 22.0 ],
                                    "text": "t l b"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-174",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 78.0, 181.0, 38.0, 22.0 ],
                                    "text": "zl reg"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-167",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 541.0, 422.0, 91.0, 22.0 ],
                                    "text": "prepend values"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-168",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 541.0, 374.0, 127.5, 22.0 ],
                                    "text": "zl reg"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-169",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 650.0, 181.0, 38.0, 22.0 ],
                                    "text": "zl reg"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-170",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 650.0, 278.0, 96.0, 22.0 ],
                                    "text": "prepend remove"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-171",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 650.0, 230.0, 47.0, 22.0 ],
                                    "text": "zl iter 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-172",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "bang", "bang", "" ],
                                    "patching_rect": [ 541.0, 133.0, 236.0, 22.0 ],
                                    "text": "t b b l"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-173",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                    "patching_rect": [ 650.0, 326.0, 61.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacy": 1,
                                        "parameter_enable": 0,
                                        "parameter_mappable": 0
                                    },
                                    "text": "dict"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-166",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 289.0, 422.0, 93.0, 22.0 ],
                                    "text": "prepend ranges"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-165",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 289.0, 374.0, 127.5, 22.0 ],
                                    "text": "zl reg"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-164",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 398.0, 181.0, 38.0, 22.0 ],
                                    "text": "zl reg"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-162",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 398.0, 278.0, 96.0, 22.0 ],
                                    "text": "prepend remove"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-163",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 398.0, 230.0, 47.0, 22.0 ],
                                    "text": "zl iter 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-161",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "bang", "bang", "" ],
                                    "patching_rect": [ 289.0, 133.0, 236.0, 22.0 ],
                                    "text": "t b b l"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-160",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                    "patching_rect": [ 398.0, 326.0, 61.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacy": 1,
                                        "parameter_enable": 0,
                                        "parameter_mappable": 0
                                    },
                                    "text": "dict"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-141",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 37.0, 326.0, 117.0, 22.0 ],
                                    "text": "prepend parameters"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-140",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 166.0, 326.0, 92.0, 22.0 ],
                                    "text": "prepend names"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-138",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 5,
                                    "outlettype": [ "", "", "", "", "" ],
                                    "patching_rect": [ 37.0, 85.0, 1027.0, 22.0 ],
                                    "text": "route names ranges values preset"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-135",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 37.0, 278.0, 37.0, 22.0 ],
                                    "text": "zl len"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-137",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 37.0, 230.0, 60.0, 22.0 ],
                                    "text": "zl filter"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-116",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "zlclear" ],
                                    "patching_rect": [ 1087.0, 133.0, 50.0, 22.0 ],
                                    "text": "t zlclear"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-108",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 1087.0, 85.0, 89.0, 22.0 ],
                                    "text": "route clear"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-107",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1087.0, 37.0, 107.0, 22.0 ],
                                    "text": "r #0parameterfilter"
                                }
                            },
                            {
                                "box": {
                                    "comment": "incoming dump dicts",
                                    "id": "obj-183",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 37.0, 29.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "filtered dicts",
                                    "id": "obj-184",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 37.0, 470.0, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-108", 0 ],
                                    "source": [ "obj-107", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-116", 0 ],
                                    "source": [ "obj-108", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-164", 1 ],
                                    "midpoints": [ 1166.5, 164.5, 426.5, 164.5 ],
                                    "order": 2,
                                    "source": [ "obj-108", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-169", 1 ],
                                    "midpoints": [ 1166.5, 164.5, 678.5, 164.5 ],
                                    "order": 1,
                                    "source": [ "obj-108", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-174", 1 ],
                                    "midpoints": [ 1166.5, 164.5, 106.5, 164.5 ],
                                    "order": 3,
                                    "source": [ "obj-108", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-178", 1 ],
                                    "midpoints": [ 1166.5, 164.5, 930.5, 164.5 ],
                                    "order": 0,
                                    "source": [ "obj-108", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-137", 1 ],
                                    "midpoints": [ 1096.5, 214.5, 87.5, 214.5 ],
                                    "order": 4,
                                    "source": [ "obj-116", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-164", 1 ],
                                    "midpoints": [ 1096.5, 172.0, 426.5, 172.0 ],
                                    "order": 2,
                                    "source": [ "obj-116", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-169", 1 ],
                                    "midpoints": [ 1096.5, 172.0, 678.5, 172.0 ],
                                    "order": 1,
                                    "source": [ "obj-116", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-174", 1 ],
                                    "midpoints": [ 1096.5, 172.0, 106.5, 172.0 ],
                                    "order": 3,
                                    "source": [ "obj-116", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-178", 1 ],
                                    "midpoints": [ 1096.5, 172.0, 930.5, 172.0 ],
                                    "order": 0,
                                    "source": [ "obj-116", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-141", 0 ],
                                    "source": [ "obj-135", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-135", 0 ],
                                    "order": 1,
                                    "source": [ "obj-137", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-140", 0 ],
                                    "midpoints": [ 46.5, 264.125, 175.5, 264.125 ],
                                    "order": 0,
                                    "source": [ "obj-137", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-161", 0 ],
                                    "source": [ "obj-138", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-172", 0 ],
                                    "source": [ "obj-138", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-175", 0 ],
                                    "source": [ "obj-138", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-181", 0 ],
                                    "source": [ "obj-138", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-184", 0 ],
                                    "midpoints": [ 175.5, 456.375, 46.5, 456.375 ],
                                    "source": [ "obj-140", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-184", 0 ],
                                    "source": [ "obj-141", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-165", 1 ],
                                    "source": [ "obj-160", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-160", 0 ],
                                    "midpoints": [ 515.5, 311.0, 407.5, 311.0 ],
                                    "source": [ "obj-161", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-164", 0 ],
                                    "source": [ "obj-161", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-165", 0 ],
                                    "source": [ "obj-161", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-160", 0 ],
                                    "source": [ "obj-162", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-162", 0 ],
                                    "source": [ "obj-163", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-163", 0 ],
                                    "source": [ "obj-164", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-166", 0 ],
                                    "source": [ "obj-165", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-184", 0 ],
                                    "midpoints": [ 298.5, 456.5, 46.5, 456.5 ],
                                    "source": [ "obj-166", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-184", 0 ],
                                    "midpoints": [ 550.5, 456.5, 46.5, 456.5 ],
                                    "source": [ "obj-167", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-167", 0 ],
                                    "source": [ "obj-168", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-171", 0 ],
                                    "source": [ "obj-169", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-173", 0 ],
                                    "source": [ "obj-170", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-170", 0 ],
                                    "source": [ "obj-171", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-168", 0 ],
                                    "source": [ "obj-172", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-169", 0 ],
                                    "source": [ "obj-172", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-173", 0 ],
                                    "midpoints": [ 767.5, 311.0, 659.5, 311.0 ],
                                    "source": [ "obj-172", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-168", 1 ],
                                    "source": [ "obj-173", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-137", 1 ],
                                    "source": [ "obj-174", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-137", 0 ],
                                    "source": [ "obj-175", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-174", 0 ],
                                    "source": [ "obj-175", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-184", 0 ],
                                    "midpoints": [ 802.5, 456.625, 46.5, 456.625 ],
                                    "source": [ "obj-176", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-176", 0 ],
                                    "source": [ "obj-177", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-180", 0 ],
                                    "source": [ "obj-178", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-182", 0 ],
                                    "source": [ "obj-179", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-179", 0 ],
                                    "source": [ "obj-180", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-177", 0 ],
                                    "source": [ "obj-181", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-178", 0 ],
                                    "source": [ "obj-181", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-182", 0 ],
                                    "midpoints": [ 1019.5, 311.0, 911.5, 311.0 ],
                                    "source": [ "obj-181", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-177", 1 ],
                                    "source": [ "obj-182", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-138", 0 ],
                                    "source": [ "obj-183", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 632.75, 787.6357385728518, 75.0, 22.0 ],
                    "text": "p dumpFilter"
                }
            },
            {
                "box": {
                    "id": "obj-116",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 503.0, 102.0, 610.0, 486.0 ],
                        "subpatcher_template": "Default",
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 2,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 59.0, 106.0, 776.0, 734.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patcher": {
                                                        "fileversion": 1,
                                                        "appversion": {
                                                            "major": 9,
                                                            "minor": 1,
                                                            "revision": 2,
                                                            "architecture": "x64",
                                                            "modernui": 1
                                                        },
                                                        "classnamespace": "box",
                                                        "rect": [ 457.0, 196.0, 512.0, 349.0 ],
                                                        "boxes": [
                                                            {
                                                                "box": {
                                                                    "id": "obj-75",
                                                                    "maxclass": "message",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 362.0, 220.0, 39.0, 22.0 ],
                                                                    "text": "$1 $4"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-5",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [ "", "" ],
                                                                    "patching_rect": [ 27.0, 79.0, 116.0, 22.0 ],
                                                                    "text": "routepass dictionary"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-6",
                                                                    "linecount": 4,
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 188.0, 28.0, 288.0, 60.0 ],
                                                                    "text": "When receiving the output of a dump message, take the parameter name and value pairs and unpack them to pass forawrd. Otherwise pass incoming messages unchanged."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-4",
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 312.0, 283.0, 100.0, 20.0 ],
                                                                    "text": "parameter output"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-2",
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 59.0, 33.0, 93.0, 20.0 ],
                                                                    "text": "parameter input"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-21",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 362.0, 173.0, 47.0, 22.0 ],
                                                                    "text": "dict.iter"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-15",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 6,
                                                                    "numoutlets": 6,
                                                                    "outlettype": [ "", "", "", "", "", "" ],
                                                                    "patching_rect": [ 124.0, 126.0, 316.0, 22.0 ],
                                                                    "text": "route parameters names ranges values preset"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "parameter input",
                                                                    "id": "obj-38",
                                                                    "index": 1,
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 27.0, 28.0, 30.0, 30.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "parameter output",
                                                                    "id": "obj-39",
                                                                    "index": 1,
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 421.0, 278.0, 30.0, 30.0 ]
                                                                }
                                                            }
                                                        ],
                                                        "lines": [
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-21", 0 ],
                                                                    "source": [ "obj-15", 4 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 0 ],
                                                                    "source": [ "obj-15", 5 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-75", 0 ],
                                                                    "source": [ "obj-21", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-5", 0 ],
                                                                    "source": [ "obj-38", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-15", 0 ],
                                                                    "source": [ "obj-5", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-21", 0 ],
                                                                    "midpoints": [ 36.5, 159.28125, 371.5, 159.28125 ],
                                                                    "source": [ "obj-5", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 0 ],
                                                                    "source": [ "obj-75", 0 ]
                                                                }
                                                            }
                                                        ],
                                                        "toolbaradditions": [ "data_knot", "dataknot", "Data Knot" ]
                                                    },
                                                    "patching_rect": [ 39.0, 81.0, 78.0, 22.0 ],
                                                    "text": "p dictParsing"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-9",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patcher": {
                                                        "fileversion": 1,
                                                        "appversion": {
                                                            "major": 9,
                                                            "minor": 1,
                                                            "revision": 2,
                                                            "architecture": "x64",
                                                            "modernui": 1
                                                        },
                                                        "classnamespace": "box",
                                                        "rect": [ 59.0, 119.0, 711.0, 251.0 ],
                                                        "boxes": [
                                                            {
                                                                "box": {
                                                                    "id": "obj-7",
                                                                    "linecount": 5,
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 432.0, 24.0, 233.0, 74.0 ],
                                                                    "text": "Take incoming messages and whenever \"mode\" is detected, it gets swapped out for a zl-safe alternative. Also converts the message back to \"mode\" if what is received is the safe version."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-5",
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 62.0, 187.0, 122.0, 20.0 ],
                                                                    "text": "processed messages"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-3",
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 58.0, 29.0, 115.0, 20.0 ],
                                                                    "text": "incoming messages"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-17",
                                                                    "linecount": 2,
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 278.0, 168.0, 148.0, 33.0 ],
                                                                    "text": "and also keep everything else untouched"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-16",
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 325.0, 119.0, 60.0, 20.0 ],
                                                                    "text": "decode…"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-15",
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 186.0, 76.0, 48.0, 20.0 ],
                                                                    "text": "encode"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-11",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [ "", "" ],
                                                                    "patching_rect": [ 165.0, 118.0, 158.0, 22.0 ],
                                                                    "text": "substitute zlsafemode mode"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-2",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [ "", "" ],
                                                                    "patching_rect": [ 26.0, 75.0, 158.0, 22.0 ],
                                                                    "text": "substitute mode zlsafemode"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "incoming messages",
                                                                    "id": "obj-9",
                                                                    "index": 1,
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 26.0, 24.0, 30.0, 30.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "processed messages",
                                                                    "id": "obj-10",
                                                                    "index": 1,
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 26.0, 182.0, 30.0, 30.0 ]
                                                                }
                                                            }
                                                        ],
                                                        "lines": [
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-10", 0 ],
                                                                    "midpoints": [ 313.5, 160.5, 35.5, 160.5 ],
                                                                    "source": [ "obj-11", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-10", 0 ],
                                                                    "midpoints": [ 174.5, 160.5, 35.5, 160.5 ],
                                                                    "source": [ "obj-11", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-10", 0 ],
                                                                    "source": [ "obj-2", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-11", 0 ],
                                                                    "source": [ "obj-2", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-2", 0 ],
                                                                    "source": [ "obj-9", 0 ]
                                                                }
                                                            }
                                                        ],
                                                        "toolbaradditions": [ "Data Knot" ]
                                                    },
                                                    "patching_rect": [ 91.0, 619.0, 109.0, 22.0 ],
                                                    "text": "p makemodezlsafe"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-11",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patcher": {
                                                        "fileversion": 1,
                                                        "appversion": {
                                                            "major": 9,
                                                            "minor": 1,
                                                            "revision": 2,
                                                            "architecture": "x64",
                                                            "modernui": 1
                                                        },
                                                        "classnamespace": "box",
                                                        "rect": [ 59.0, 119.0, 711.0, 251.0 ],
                                                        "boxes": [
                                                            {
                                                                "box": {
                                                                    "id": "obj-7",
                                                                    "linecount": 5,
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 432.0, 24.0, 233.0, 74.0 ],
                                                                    "text": "Take incoming messages and whenever \"mode\" is detected, it gets swapped out for a zl-safe alternative. Also converts the message back to \"mode\" if what is received is the safe version."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-5",
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 62.0, 187.0, 122.0, 20.0 ],
                                                                    "text": "processed messages"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-3",
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 58.0, 29.0, 115.0, 20.0 ],
                                                                    "text": "incoming messages"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-17",
                                                                    "linecount": 2,
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 278.0, 168.0, 148.0, 33.0 ],
                                                                    "text": "and also keep everything else untouched"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-16",
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 325.0, 119.0, 60.0, 20.0 ],
                                                                    "text": "decode…"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-15",
                                                                    "maxclass": "comment",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 186.0, 76.0, 48.0, 20.0 ],
                                                                    "text": "encode"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-11",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [ "", "" ],
                                                                    "patching_rect": [ 165.0, 118.0, 158.0, 22.0 ],
                                                                    "text": "substitute zlsafemode mode"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-2",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [ "", "" ],
                                                                    "patching_rect": [ 26.0, 75.0, 158.0, 22.0 ],
                                                                    "text": "substitute mode zlsafemode"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "incoming messages",
                                                                    "id": "obj-9",
                                                                    "index": 1,
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 26.0, 24.0, 30.0, 30.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "processed messages",
                                                                    "id": "obj-10",
                                                                    "index": 1,
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 26.0, 182.0, 30.0, 30.0 ]
                                                                }
                                                            }
                                                        ],
                                                        "lines": [
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-10", 0 ],
                                                                    "midpoints": [ 313.5, 160.5, 35.5, 160.5 ],
                                                                    "source": [ "obj-11", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-10", 0 ],
                                                                    "midpoints": [ 174.5, 160.5, 35.5, 160.5 ],
                                                                    "source": [ "obj-11", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-10", 0 ],
                                                                    "source": [ "obj-2", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-11", 0 ],
                                                                    "source": [ "obj-2", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-2", 0 ],
                                                                    "source": [ "obj-9", 0 ]
                                                                }
                                                            }
                                                        ],
                                                        "toolbaradditions": [ "Data Knot" ]
                                                    },
                                                    "patching_rect": [ 39.0, 130.0, 109.0, 22.0 ],
                                                    "text": "p makemodezlsafe"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-42",
                                                    "linecount": 3,
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 547.0, 32.0, 212.0, 47.0 ],
                                                    "text": "Take incoming parameters and check to see if it is iterated, a laced list, or a raw list, and format it accordingly."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-40",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 131.0, 671.0, 100.0, 20.0 ],
                                                    "text": "parameter output"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-38",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 74.0, 37.0, 93.0, 20.0 ],
                                                    "text": "parameter input"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "parameter input",
                                                    "id": "obj-36",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 39.0, 32.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "parameter output",
                                                    "id": "obj-35",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 91.0, 666.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-34",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 138.0, 325.0, 22.0, 22.0 ],
                                                    "text": "t 3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-33",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 91.0, 325.0, 22.0, 22.0 ],
                                                    "text": "t 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-30",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "" ],
                                                    "patching_rect": [ 162.0, 423.0, 61.0, 22.0 ],
                                                    "text": "t b l"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-28",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 162.0, 472.0, 38.0, 22.0 ],
                                                    "text": "zl reg"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-27",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 162.0, 521.0, 61.0, 22.0 ],
                                                    "text": "zl lace"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-26",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 264.0, 228.0, 29.5, 22.0 ],
                                                    "text": "* 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-15",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 264.0, 32.0, 58.0, 22.0 ],
                                                    "text": "loadbang"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 264.0, 130.0, 133.0, 22.0 ],
                                                    "saved_object_attributes": {
                                                        "legacy": 0
                                                    },
                                                    "text": "dict.unpack resonators:"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-29",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 5,
                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                    "patching_rect": [ 264.0, 81.0, 245.0, 22.0 ],
                                                    "saved_object_attributes": {
                                                        "legacy": 1,
                                                        "parameter_enable": 0,
                                                        "parameter_mappable": 0
                                                    },
                                                    "text": "dict #0synth_definitions dk_synth_definitions"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 344.0, 228.0, 63.0, 22.0 ],
                                                    "text": "array.tolist"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-88",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "", "" ],
                                                    "patching_rect": [ 264.0, 179.0, 179.0, 22.0 ],
                                                    "saved_object_attributes": {
                                                        "legacy": 0
                                                    },
                                                    "text": "dict.unpack parameters: names:"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-14",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 232.0, 570.0, 47.0, 22.0 ],
                                                    "text": "zl iter 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-13",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 186.0, 325.0, 22.0, 22.0 ],
                                                    "text": "t 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-12",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "", "" ],
                                                    "patching_rect": [ 91.0, 374.0, 160.0, 22.0 ],
                                                    "text": "gate 3 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "bang", "bang", "" ],
                                                    "patching_rect": [ 91.0, 277.0, 114.0, 22.0 ],
                                                    "text": "sel 9 18"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-22",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 91.0, 228.0, 37.0, 22.0 ],
                                                    "text": "zl len"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-21",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 39.0, 179.0, 71.0, 22.0 ],
                                                    "text": "t l l"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-88", 0 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-21", 0 ],
                                                    "source": [ "obj-11", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-14", 0 ],
                                                    "source": [ "obj-12", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-30", 0 ],
                                                    "source": [ "obj-12", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-9", 0 ],
                                                    "source": [ "obj-12", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-12", 0 ],
                                                    "midpoints": [ 195.5, 361.20833333333326, 100.5, 361.20833333333326 ],
                                                    "source": [ "obj-13", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-9", 0 ],
                                                    "midpoints": [ 241.5, 605.7916666666663, 100.5, 605.7916666666663 ],
                                                    "source": [ "obj-14", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-29", 0 ],
                                                    "source": [ "obj-15", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-11", 0 ],
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-12", 1 ],
                                                    "midpoints": [ 48.5, 313.23714192708326, 241.5, 313.23714192708326 ],
                                                    "source": [ "obj-21", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-22", 0 ],
                                                    "source": [ "obj-21", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-7", 0 ],
                                                    "source": [ "obj-22", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-7", 2 ],
                                                    "midpoints": [ 273.5, 263.375, 195.5, 263.375 ],
                                                    "source": [ "obj-26", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-14", 0 ],
                                                    "midpoints": [ 171.5, 556.8749999999998, 241.5, 556.8749999999998 ],
                                                    "source": [ "obj-27", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-27", 0 ],
                                                    "source": [ "obj-28", 0 ]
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
                                                    "destination": [ "obj-27", 1 ],
                                                    "source": [ "obj-30", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-28", 0 ],
                                                    "source": [ "obj-30", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-12", 0 ],
                                                    "source": [ "obj-33", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-12", 0 ],
                                                    "midpoints": [ 147.5, 361.20833333333326, 100.5, 361.20833333333326 ],
                                                    "source": [ "obj-34", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-2", 0 ],
                                                    "source": [ "obj-36", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-28", 1 ],
                                                    "midpoints": [ 353.5, 456.00520833333326, 190.5, 456.00520833333326 ],
                                                    "source": [ "obj-5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-13", 0 ],
                                                    "source": [ "obj-7", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-33", 0 ],
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-34", 0 ],
                                                    "source": [ "obj-7", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-26", 0 ],
                                                    "order": 0,
                                                    "source": [ "obj-88", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "source": [ "obj-88", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-7", 1 ],
                                                    "midpoints": [ 273.5, 215.75821940104163, 148.0, 215.75821940104163 ],
                                                    "order": 1,
                                                    "source": [ "obj-88", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-35", 0 ],
                                                    "source": [ "obj-9", 0 ]
                                                }
                                            }
                                        ],
                                        "toolbaradditions": [ "data_knot", "dataknot", "Data Knot" ]
                                    },
                                    "patching_rect": [ 29.0, 78.0, 114.0, 22.0 ],
                                    "text": "p parameterParsing"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-125",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 213.5, 254.0, 61.0, 22.0 ],
                                    "text": "s #0dump"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 163.0, 199.0, 101.0, 33.0 ],
                                    "text": "pass randomize messages"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 152.0, 166.0, 112.0, 22.0 ],
                                    "text": "prepend randomize"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-15",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 2,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 59.0, 119.0, 711.0, 251.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "linecount": 5,
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 432.0, 24.0, 233.0, 74.0 ],
                                                    "text": "Take incoming messages and whenever \"mode\" is detected, it gets swapped out for a zl-safe alternative. Also converts the message back to \"mode\" if what is received is the safe version."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 62.0, 187.0, 122.0, 20.0 ],
                                                    "text": "processed messages"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 58.0, 29.0, 115.0, 20.0 ],
                                                    "text": "incoming messages"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-17",
                                                    "linecount": 2,
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 278.0, 168.0, 148.0, 33.0 ],
                                                    "text": "and also keep everything else untouched"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-16",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 325.0, 119.0, 60.0, 20.0 ],
                                                    "text": "decode…"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-15",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 186.0, 76.0, 48.0, 20.0 ],
                                                    "text": "encode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-11",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 165.0, 118.0, 158.0, 22.0 ],
                                                    "text": "substitute zlsafemode mode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 26.0, 75.0, 158.0, 22.0 ],
                                                    "text": "substitute mode zlsafemode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "incoming messages",
                                                    "id": "obj-9",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 26.0, 24.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "processed messages",
                                                    "id": "obj-10",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 26.0, 182.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-10", 0 ],
                                                    "midpoints": [ 313.5, 160.5, 35.5, 160.5 ],
                                                    "source": [ "obj-11", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-10", 0 ],
                                                    "midpoints": [ 174.5, 160.5, 35.5, 160.5 ],
                                                    "source": [ "obj-11", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-10", 0 ],
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-11", 0 ],
                                                    "source": [ "obj-2", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-2", 0 ],
                                                    "source": [ "obj-9", 0 ]
                                                }
                                            }
                                        ],
                                        "toolbaradditions": [ "Data Knot" ]
                                    },
                                    "patching_rect": [ 275.0, 386.0, 109.0, 22.0 ],
                                    "text": "p makemodezlsafe"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-14",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 2,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 59.0, 119.0, 711.0, 251.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "linecount": 5,
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 432.0, 24.0, 233.0, 74.0 ],
                                                    "text": "Take incoming messages and whenever \"mode\" is detected, it gets swapped out for a zl-safe alternative. Also converts the message back to \"mode\" if what is received is the safe version."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 62.0, 187.0, 122.0, 20.0 ],
                                                    "text": "processed messages"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 58.0, 29.0, 115.0, 20.0 ],
                                                    "text": "incoming messages"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-17",
                                                    "linecount": 2,
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 278.0, 168.0, 148.0, 33.0 ],
                                                    "text": "and also keep everything else untouched"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-16",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 325.0, 119.0, 60.0, 20.0 ],
                                                    "text": "decode…"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-15",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 186.0, 76.0, 48.0, 20.0 ],
                                                    "text": "encode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-11",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 165.0, 118.0, 158.0, 22.0 ],
                                                    "text": "substitute zlsafemode mode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 26.0, 75.0, 158.0, 22.0 ],
                                                    "text": "substitute mode zlsafemode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "incoming messages",
                                                    "id": "obj-9",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 26.0, 24.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "processed messages",
                                                    "id": "obj-10",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 26.0, 182.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-10", 0 ],
                                                    "midpoints": [ 313.5, 160.5, 35.5, 160.5 ],
                                                    "source": [ "obj-11", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-10", 0 ],
                                                    "midpoints": [ 174.5, 160.5, 35.5, 160.5 ],
                                                    "source": [ "obj-11", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-10", 0 ],
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-11", 0 ],
                                                    "source": [ "obj-2", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-2", 0 ],
                                                    "source": [ "obj-9", 0 ]
                                                }
                                            }
                                        ],
                                        "toolbaradditions": [ "Data Knot" ]
                                    },
                                    "patching_rect": [ 473.0, 166.0, 109.0, 22.0 ],
                                    "text": "p makemodezlsafe"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 2,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 59.0, 119.0, 711.0, 251.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "linecount": 5,
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 432.0, 24.0, 233.0, 74.0 ],
                                                    "text": "Take incoming messages and whenever \"mode\" is detected, it gets swapped out for a zl-safe alternative. Also converts the message back to \"mode\" if what is received is the safe version."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 62.0, 187.0, 122.0, 20.0 ],
                                                    "text": "processed messages"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 58.0, 29.0, 115.0, 20.0 ],
                                                    "text": "incoming messages"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-17",
                                                    "linecount": 2,
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 278.0, 168.0, 148.0, 33.0 ],
                                                    "text": "and also keep everything else untouched"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-16",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 325.0, 119.0, 60.0, 20.0 ],
                                                    "text": "decode…"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-15",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 186.0, 76.0, 48.0, 20.0 ],
                                                    "text": "encode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-11",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 165.0, 118.0, 158.0, 22.0 ],
                                                    "text": "substitute zlsafemode mode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 26.0, 75.0, 158.0, 22.0 ],
                                                    "text": "substitute mode zlsafemode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "incoming messages",
                                                    "id": "obj-9",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 26.0, 24.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "processed messages",
                                                    "id": "obj-10",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 26.0, 182.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-10", 0 ],
                                                    "midpoints": [ 313.5, 160.5, 35.5, 160.5 ],
                                                    "source": [ "obj-11", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-10", 0 ],
                                                    "midpoints": [ 174.5, 160.5, 35.5, 160.5 ],
                                                    "source": [ "obj-11", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-10", 0 ],
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-11", 0 ],
                                                    "source": [ "obj-2", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-2", 0 ],
                                                    "source": [ "obj-9", 0 ]
                                                }
                                            }
                                        ],
                                        "toolbaradditions": [ "Data Knot" ]
                                    },
                                    "patching_rect": [ 275.0, 166.0, 109.0, 22.0 ],
                                    "text": "p makemodezlsafe"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-204",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 29.0, 166.0, 109.0, 22.0 ],
                                    "text": "s #0parameterfilter"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-203",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 5,
                                    "outlettype": [ "", "", "", "", "" ],
                                    "patching_rect": [ 29.0, 122.0, 265.0, 22.0 ],
                                    "text": "route parameterfilter randomize randomise done"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-201",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 307.0, 435.0, 109.0, 20.0 ],
                                    "text": "filtered parameters"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-199",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 61.0, 28.0, 121.0, 20.0 ],
                                    "text": "incoming parameters"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-197",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 403.0, 23.0, 179.0, 47.0 ],
                                    "text": "Take incoming parameters and filter out anything coming from the parameterfilter attribute."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-192",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "zlclear" ],
                                    "patching_rect": [ 473.0, 254.0, 50.0, 22.0 ],
                                    "text": "t zlclear"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-193",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 473.0, 210.0, 89.0, 22.0 ],
                                    "text": "route clear"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-190",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 275.0, 342.0, 101.0, 22.0 ],
                                    "text": "join"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-189",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 275.0, 298.0, 69.0, 22.0 ],
                                    "text": "zl filter"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-186",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 275.0, 210.0, 101.0, 22.0 ],
                                    "text": "zl slice 1"
                                }
                            },
                            {
                                "box": {
                                    "comment": "incoming parameters",
                                    "id": "obj-195",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 29.0, 23.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "filtered parameters",
                                    "id": "obj-196",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 275.0, 430.0, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-196", 0 ],
                                    "midpoints": [ 161.5, 416.5, 284.5, 416.5 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-203", 0 ],
                                    "source": [ "obj-10", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-186", 0 ],
                                    "source": [ "obj-11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-193", 0 ],
                                    "source": [ "obj-14", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-196", 0 ],
                                    "source": [ "obj-15", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-189", 0 ],
                                    "source": [ "obj-186", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-190", 1 ],
                                    "source": [ "obj-186", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-190", 0 ],
                                    "source": [ "obj-189", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "source": [ "obj-190", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-189", 1 ],
                                    "midpoints": [ 482.5, 286.5, 334.5, 286.5 ],
                                    "source": [ "obj-192", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-189", 1 ],
                                    "midpoints": [ 552.5, 286.5, 334.5, 286.5 ],
                                    "source": [ "obj-193", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-192", 0 ],
                                    "source": [ "obj-193", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 0 ],
                                    "source": [ "obj-195", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "source": [ "obj-203", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "midpoints": [ 100.0, 151.5, 161.5, 151.5 ],
                                    "source": [ "obj-203", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-11", 0 ],
                                    "source": [ "obj-203", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-125", 0 ],
                                    "source": [ "obj-203", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-14", 0 ],
                                    "midpoints": [ 38.5, 159.5, 482.5, 159.5 ],
                                    "order": 0,
                                    "source": [ "obj-203", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-204", 0 ],
                                    "order": 1,
                                    "source": [ "obj-203", 0 ]
                                }
                            }
                        ],
                        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
                    },
                    "patching_rect": [ 464.75, 117.71999107787175, 100.0, 22.0 ],
                    "text": "p parameterFilter"
                }
            },
            {
                "box": {
                    "id": "obj-45",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "bang", "" ],
                    "patching_rect": [ 1083.0357142857142, 243.63573857285172, 146.0, 22.0 ],
                    "text": "dk.randomsynthpreset"
                }
            },
            {
                "box": {
                    "id": "obj-48",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "dump" ],
                    "patching_rect": [ 1005.75, 201.63573857285172, 45.0, 22.0 ],
                    "text": "t dump"
                }
            },
            {
                "box": {
                    "hidden": 1,
                    "id": "obj-65",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 172.0, 549.0, 739.0, 197.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-4",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 521.8, 28.5, 170.0, 33.0 ],
                                    "text": "Keep track of all parameters for dump output."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 74.0, 35.0, 101.0, 20.0 ],
                                    "text": "parameter values"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-61",
                                    "maxclass": "newobj",
                                    "numinlets": 9,
                                    "numoutlets": 9,
                                    "outlettype": [ "", "", "", "", "", "", "", "", "" ],
                                    "patching_rect": [ 36.0, 90.0, 655.8, 22.0 ],
                                    "text": "route gain pickup position noise impulse input duration width"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-41",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 593.1999999999999, 133.0, 59.0, 22.0 ],
                                    "text": "v #0width"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-42",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 513.5999999999999, 133.0, 75.0, 22.0 ],
                                    "text": "v #0duration"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-43",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 434.0, 133.0, 57.0, 22.0 ],
                                    "text": "v #0input"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-44",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 354.4, 133.0, 73.0, 22.0 ],
                                    "text": "v #0impulse"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-54",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 274.79999999999995, 133.0, 60.0, 22.0 ],
                                    "text": "v #0noise"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-55",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 195.2, 133.0, 73.0, 22.0 ],
                                    "text": "v #0position"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-56",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 115.6, 133.0, 66.0, 22.0 ],
                                    "text": "v #0pickup"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-58",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 36.0, 133.0, 54.0, 22.0 ],
                                    "text": "v #0gain"
                                }
                            },
                            {
                                "box": {
                                    "comment": "parameter values",
                                    "id": "obj-63",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 36.0, 30.0, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-41", 0 ],
                                    "source": [ "obj-61", 7 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-42", 0 ],
                                    "source": [ "obj-61", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-43", 0 ],
                                    "source": [ "obj-61", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-44", 0 ],
                                    "source": [ "obj-61", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-54", 0 ],
                                    "source": [ "obj-61", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-55", 0 ],
                                    "source": [ "obj-61", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-56", 0 ],
                                    "source": [ "obj-61", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-58", 0 ],
                                    "source": [ "obj-61", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-61", 0 ],
                                    "source": [ "obj-63", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 464.75, 201.63573857285172, 79.0, 22.0 ],
                    "text": "p parameters"
                }
            },
            {
                "box": {
                    "id": "obj-52",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 57.0, 107.0, 1420.0, 681.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-30",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 999.0, 128.0, 133.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacy": 0
                                    },
                                    "text": "dict.unpack resonators:"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-29",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                    "patching_rect": [ 999.0, 79.0, 245.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacy": 1,
                                        "parameter_enable": 0,
                                        "parameter_mappable": 0
                                    },
                                    "text": "dict #0synth_definitions dk_synth_definitions"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-78",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 999.0, 225.0, 41.0, 22.0 ],
                                    "text": "t l l"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-73",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 47.0, 518.0, 94.0, 22.0 ],
                                    "text": "zl reg"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-72",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "" ],
                                    "patching_rect": [ 47.0, 323.0, 94.0, 22.0 ],
                                    "text": "t b l"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-71",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                    "patching_rect": [ 122.0, 470.0, 61.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacy": 1,
                                        "parameter_enable": 0,
                                        "parameter_mappable": 0
                                    },
                                    "text": "dict"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-61",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 122.0, 421.0, 96.0, 22.0 ],
                                    "text": "prepend append"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-62",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 122.0, 372.0, 47.0, 22.0 ],
                                    "text": "dict.iter"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1122.0, 225.0, 63.0, 22.0 ],
                                    "text": "array.tolist"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-24",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 227.0, 177.0, 84.0, 22.0 ],
                                    "text": "prepend width"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-23",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 319.0, 177.0, 99.0, 22.0 ],
                                    "text": "prepend duration"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-22",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 423.0, 177.0, 82.0, 22.0 ],
                                    "text": "prepend input"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-21",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 512.0, 177.0, 97.0, 22.0 ],
                                    "text": "prepend impulse"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-20",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 613.0, 177.0, 85.0, 22.0 ],
                                    "text": "prepend noise"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-19",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 702.0, 177.0, 97.0, 22.0 ],
                                    "text": "prepend position"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-18",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 805.0, 177.0, 91.0, 22.0 ],
                                    "text": "prepend pickup"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-17",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                    "patching_rect": [ 227.0, 274.0, 61.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacy": 1,
                                        "parameter_enable": 0,
                                        "parameter_mappable": 0
                                    },
                                    "text": "dict"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-16",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 902.0, 177.0, 79.0, 22.0 ],
                                    "text": "prepend gain"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-15",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 227.0, 225.0, 72.0, 22.0 ],
                                    "text": "prepend set"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-14",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 227.0, 128.0, 59.0, 22.0 ],
                                    "text": "v #0width"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-13",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 319.0, 128.0, 75.0, 22.0 ],
                                    "text": "v #0duration"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 423.0, 128.0, 57.0, 22.0 ],
                                    "text": "v #0input"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 512.0, 128.0, 73.0, 22.0 ],
                                    "text": "v #0impulse"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 613.0, 128.0, 60.0, 22.0 ],
                                    "text": "v #0noise"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 702.0, 128.0, 73.0, 22.0 ],
                                    "text": "v #0position"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 805.0, 128.0, 66.0, 22.0 ],
                                    "text": "v #0pickup"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 902.0, 128.0, 54.0, 22.0 ],
                                    "text": "v #0gain"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1244.0, 225.0, 117.0, 22.0 ],
                                    "text": "prepend parameters"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 85.0, 621.0, 59.0, 20.0 ],
                                    "text": "dump out"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-88",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "", "" ],
                                    "patching_rect": [ 999.0, 177.0, 387.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacy": 0
                                    },
                                    "text": "dict.unpack ranges: names: parameters:"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-144",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 47.0, 567.0, 89.0, 22.0 ],
                                    "text": "prepend preset"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-143",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 227.0, 323.0, 91.0, 22.0 ],
                                    "text": "prepend values"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-137",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1021.0, 274.0, 93.0, 22.0 ],
                                    "text": "prepend ranges"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-135",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1122.0, 274.0, 92.0, 22.0 ],
                                    "text": "prepend names"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-118",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "bang", "bang", "bang" ],
                                    "patching_rect": [ 116.0, 79.0, 241.0, 22.0 ],
                                    "text": "t b b b"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-98",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1217.0, 17.5, 179.0, 47.0 ],
                                    "text": "Dump class names, amount of classes, class means (as dict), etc…"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-87",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 116.0, 30.0, 59.0, 22.0 ],
                                    "text": "r #0dump"
                                }
                            },
                            {
                                "box": {
                                    "comment": "dump out",
                                    "id": "obj-94",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 47.0, 616.0, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-20", 0 ],
                                    "source": [ "obj-10", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-21", 0 ],
                                    "source": [ "obj-11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 0 ],
                                    "midpoints": [ 236.5, 118.00000000000001, 622.5, 118.00000000000001 ],
                                    "order": 3,
                                    "source": [ "obj-118", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-11", 0 ],
                                    "midpoints": [ 236.5, 118.00000000000001, 521.5, 118.00000000000001 ],
                                    "order": 4,
                                    "source": [ "obj-118", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-12", 0 ],
                                    "midpoints": [ 236.5, 118.00000000000001, 432.5, 118.00000000000001 ],
                                    "order": 5,
                                    "source": [ "obj-118", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-13", 0 ],
                                    "midpoints": [ 236.5, 118.00000000000001, 328.5, 118.00000000000001 ],
                                    "order": 6,
                                    "source": [ "obj-118", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-14", 0 ],
                                    "order": 7,
                                    "source": [ "obj-118", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 0 ],
                                    "midpoints": [ 125.5, 256.66666666666663, 236.5, 256.66666666666663 ],
                                    "source": [ "obj-118", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-29", 0 ],
                                    "midpoints": [ 347.5, 111.0, 975.296875, 111.0, 975.296875, 69.0, 1008.5, 69.0 ],
                                    "source": [ "obj-118", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 0 ],
                                    "midpoints": [ 236.5, 118.00000000000001, 911.5, 118.00000000000001 ],
                                    "order": 0,
                                    "source": [ "obj-118", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "midpoints": [ 236.5, 118.00000000000001, 814.5, 118.00000000000001 ],
                                    "order": 1,
                                    "source": [ "obj-118", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "midpoints": [ 236.5, 118.00000000000001, 711.5, 118.00000000000001 ],
                                    "order": 2,
                                    "source": [ "obj-118", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-22", 0 ],
                                    "source": [ "obj-12", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-23", 0 ],
                                    "source": [ "obj-13", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-94", 0 ],
                                    "midpoints": [ 1131.5, 600.25, 56.5, 600.25 ],
                                    "source": [ "obj-135", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-94", 0 ],
                                    "midpoints": [ 1030.5, 600.8333333333333, 56.5, 600.8333333333333 ],
                                    "source": [ "obj-137", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-24", 0 ],
                                    "source": [ "obj-14", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-94", 0 ],
                                    "midpoints": [ 236.5, 600.6666666666665, 56.5, 600.6666666666665 ],
                                    "source": [ "obj-143", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-94", 0 ],
                                    "source": [ "obj-144", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 0 ],
                                    "source": [ "obj-15", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "midpoints": [ 911.5, 211.08333333333334, 236.5, 211.08333333333334 ],
                                    "source": [ "obj-16", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-143", 0 ],
                                    "order": 0,
                                    "source": [ "obj-17", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-72", 0 ],
                                    "midpoints": [ 236.5, 308.74999999999994, 56.5, 308.74999999999994 ],
                                    "order": 1,
                                    "source": [ "obj-17", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "midpoints": [ 814.5, 211.08333333333334, 236.5, 211.08333333333334 ],
                                    "source": [ "obj-18", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "midpoints": [ 711.5, 211.08333333333334, 236.5, 211.08333333333334 ],
                                    "source": [ "obj-19", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "midpoints": [ 622.5, 211.08333333333334, 236.5, 211.08333333333334 ],
                                    "source": [ "obj-20", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "midpoints": [ 521.5, 211.08333333333334, 236.5, 211.08333333333334 ],
                                    "source": [ "obj-21", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "midpoints": [ 432.5, 211.08333333333334, 236.5, 211.08333333333334 ],
                                    "source": [ "obj-22", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "midpoints": [ 328.5, 211.08333333333334, 236.5, 211.08333333333334 ],
                                    "source": [ "obj-23", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "source": [ "obj-24", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-30", 0 ],
                                    "source": [ "obj-29", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-94", 0 ],
                                    "midpoints": [ 1253.5, 600.8333333333333, 56.5, 600.8333333333333 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-88", 0 ],
                                    "source": [ "obj-30", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-135", 0 ],
                                    "source": [ "obj-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-71", 0 ],
                                    "source": [ "obj-61", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-61", 0 ],
                                    "source": [ "obj-62", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-16", 0 ],
                                    "source": [ "obj-7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-73", 1 ],
                                    "source": [ "obj-71", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-62", 0 ],
                                    "source": [ "obj-72", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-73", 0 ],
                                    "source": [ "obj-72", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-144", 0 ],
                                    "source": [ "obj-73", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-137", 0 ],
                                    "source": [ "obj-78", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-71", 0 ],
                                    "midpoints": [ 1008.5, 455.16666666666663, 131.5, 455.16666666666663 ],
                                    "source": [ "obj-78", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-18", 0 ],
                                    "source": [ "obj-8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-118", 0 ],
                                    "source": [ "obj-87", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-88", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "source": [ "obj-88", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-78", 0 ],
                                    "source": [ "obj-88", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-19", 0 ],
                                    "source": [ "obj-9", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 1128.5, 201.63573857285172, 68.0, 22.0 ],
                    "text": "p dumpOut"
                }
            },
            {
                "box": {
                    "id": "obj-46",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 667.75, 834.6357385728518, 59.0, 20.0 ],
                    "text": "dump out"
                }
            },
            {
                "box": {
                    "comment": "dump out",
                    "id": "obj-47",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 632.75, 829.6357385728518, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-40",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 773.75, 494.6357385728517, 63.0, 22.0 ],
                    "text": "array.tolist"
                }
            },
            {
                "box": {
                    "id": "obj-32",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 1161.75, 159.63573857285172, 39.0, 22.0 ],
                    "text": "click~"
                }
            },
            {
                "box": {
                    "id": "obj-34",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 1109.75, 159.63573857285172, 47.0, 22.0 ],
                    "text": "t signal"
                }
            },
            {
                "box": {
                    "id": "obj-35",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 1110.0, 75.71999107787175, 123.0, 22.0 ],
                    "text": "route signal bang"
                }
            },
            {
                "box": {
                    "id": "obj-31",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 325.0, 136.0, 539.0, 284.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-10",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 311.0, 23.00000300000005, 190.0, 47.0 ],
                                    "text": "When loading a json with a default argument make sure it has the appropriate file extension."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 124.0, 228.43636554545458, 83.0, 20.0 ],
                                    "text": "json file name"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 245.0, 116.60000150000008, 185.0, 47.0 ],
                                    "text": "check to see if it has .json extension, if it doesn't, add it for subsequent message parsing"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 65.0, 28.00000300000005, 111.0, 20.0 ],
                                    "text": "incoming argument"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-50",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 121.5, 127.21818427272731, 116.0, 22.0 ],
                                    "text": "combine name .json"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-36",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 5,
                                    "outlettype": [ "", "", "", "", "" ],
                                    "patching_rect": [ 33.0, 79.10909363636368, 137.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacyoutputorder": 1
                                    },
                                    "text": "regexp ^.*.(json|JSON)$"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 92.0, 175.32727490909093, 80.0, 22.0 ],
                                    "text": "prepend read"
                                }
                            },
                            {
                                "box": {
                                    "comment": "incoming argument",
                                    "id": "obj-7",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 33.0, 23.00000300000005, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "json file name",
                                    "id": "obj-20",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 92.0, 223.43636554545458, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-20", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-36", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-50", 0 ],
                                    "source": [ "obj-36", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "midpoints": [ 131.0, 161.77272959090914, 101.5, 161.77272959090914 ],
                                    "source": [ "obj-50", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-36", 0 ],
                                    "source": [ "obj-7", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 953.6071428571429, 75.80424358289177, 107.0, 22.0 ],
                    "text": "p defaultArgument"
                }
            },
            {
                "box": {
                    "id": "obj-62",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 550.0, 129.0, 1084.0, 588.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-30",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 370.2857168288458, 310.8503331082318, 78.0, 22.0 ],
                                    "text": "r #0inputgain"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-52",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 370.2857168288458, 354.0802664865854, 33.0, 22.0 ],
                                    "text": "* 2.5"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-50",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 370.2857168288458, 397.310199864939, 57.0, 22.0 ],
                                    "text": "pack f 20"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-51",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 370.2857168288458, 440.54013324329264, 58.0, 22.0 ],
                                    "text": "line~ 250"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 369.78571174258263, 192.94447967585387, 22.0, 22.0 ],
                                    "text": "t 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 322.7857168288458, 192.94447967585387, 22.0, 22.0 ],
                                    "text": "t 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 322.7857168288458, 267.62039972987816, 121.0, 22.0 ],
                                    "text": "gate~ @ramptime 50"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-16",
                                    "linecount": 6,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 792.0, 27.484612919146628, 253.0, 87.0 ],
                                    "text": "Route audio based on the current input mode.\n\ninput modes:\nonset (0) = no direct audio, triggers only\nrealtime (1) = direct audio only, no triggers \ncombined (2) = both direct and trigger audio"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 354.2857168288458, 525.5, 76.0, 33.0 ],
                                    "text": "direct audio to model"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 242.0, 32.48461291914663, 89.0, 20.0 ],
                                    "text": "mode selection"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 625.0, 32.48461291914663, 100.0, 20.0 ],
                                    "text": "trigger/impulse in"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 79.99998982747366, 32.48461291914663, 51.0, 20.0 ],
                                    "text": "audio in"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-56",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 99.99998982747366, 192.94447967585387, 22.0, 22.0 ],
                                    "text": "t 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-32",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 52.99999491373683, 192.94447967585387, 22.0, 22.0 ],
                                    "text": "t 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-20",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 52.99999491373683, 267.62039972987816, 141.0, 22.0 ],
                                    "text": "gate~ 1 1 @ramptime 50"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-49",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 322.7857168288458, 483.77006662164627, 66.5, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-25",
                                    "maxclass": "newobj",
                                    "numinlets": 7,
                                    "numoutlets": 7,
                                    "outlettype": [ "bang", "bang", "bang", "bang", "bang", "bang", "" ],
                                    "patching_rect": [ 210.0, 78.71454629750025, 435.0, 22.0 ],
                                    "text": "sel 0 onset 1 realtime 2 combined"
                                }
                            },
                            {
                                "box": {
                                    "comment": "audio in",
                                    "id": "obj-57",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 136.99999491373683, 27.484612919146628, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "mode selection",
                                    "id": "obj-58",
                                    "index": 2,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 210.0, 27.484612919146628, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "trigger/impulse in",
                                    "id": "obj-59",
                                    "index": 3,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 729.0, 27.484612919146628, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "direct audio to model",
                                    "id": "obj-60",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 323.0, 526.9999999999999, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-49", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-60", 0 ],
                                    "midpoints": [ 62.49999491373683, 515.810199864939, 332.5, 515.810199864939 ],
                                    "source": [ "obj-20", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-32", 0 ],
                                    "order": 1,
                                    "source": [ "obj-25", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-32", 0 ],
                                    "order": 1,
                                    "source": [ "obj-25", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-32", 0 ],
                                    "order": 1,
                                    "source": [ "obj-25", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-32", 0 ],
                                    "order": 1,
                                    "source": [ "obj-25", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "order": 0,
                                    "source": [ "obj-25", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "order": 0,
                                    "source": [ "obj-25", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-56", 0 ],
                                    "order": 1,
                                    "source": [ "obj-25", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-56", 0 ],
                                    "order": 1,
                                    "source": [ "obj-25", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 0 ],
                                    "order": 0,
                                    "source": [ "obj-25", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 0 ],
                                    "order": 0,
                                    "source": [ "obj-25", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 0 ],
                                    "order": 0,
                                    "source": [ "obj-25", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 0 ],
                                    "order": 0,
                                    "source": [ "obj-25", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-52", 0 ],
                                    "source": [ "obj-30", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-20", 0 ],
                                    "source": [ "obj-32", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-60", 0 ],
                                    "source": [ "obj-49", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "source": [ "obj-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-51", 0 ],
                                    "source": [ "obj-50", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-49", 1 ],
                                    "source": [ "obj-51", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-50", 0 ],
                                    "source": [ "obj-52", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-20", 0 ],
                                    "midpoints": [ 109.49998982747366, 254.782439702866, 62.49999491373683, 254.782439702866 ],
                                    "source": [ "obj-56", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 1 ],
                                    "midpoints": [ 146.49999491373683, 256.05250632451236, 434.2857168288458, 256.05250632451236 ],
                                    "source": [ "obj-57", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-25", 0 ],
                                    "source": [ "obj-58", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-20", 1 ],
                                    "midpoints": [ 738.5, 231.05250632451236, 184.49999491373683, 231.05250632451236 ],
                                    "source": [ "obj-59", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "source": [ "obj-7", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 25.75, 746.6357385728518, 112.99999491373683, 22.0 ],
                    "text": "p inputModes"
                }
            },
            {
                "box": {
                    "id": "obj-29",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 966.75, 243.63573857285172, 80.0, 22.0 ],
                    "text": "s #0inputgain"
                }
            },
            {
                "box": {
                    "id": "obj-24",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 850.75, 243.63573857285172, 75.0, 22.0 ],
                    "text": "s #0duration"
                }
            },
            {
                "box": {
                    "id": "obj-18",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 889.75, 201.63573857285172, 59.0, 22.0 ],
                    "text": "s #0width"
                }
            },
            {
                "box": {
                    "hidden": 1,
                    "id": "obj-36",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 622.0, 640.0, 426.0, 243.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-2",
                                    "linecount": 5,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 12.0, 11.0, 205.0, 74.0 ],
                                    "text": "The mc.reson~ based version of resonators really doesn't like some of the native resonators~ models so those have been removed from the umenu (for now)."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-35",
                                    "linecount": 14,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 241.75, 11.0, 150.0, 194.0 ],
                                    "text": "removed models:\n\nbig bell\nchakoa-1, 8\ndhaki-2\nduggi-4\nhand-dhal-2\nstick dhal 1\ndumbeck-2\ndh1tn\nbridge1-1\nbridge2-1\nbridge2-2\nbridge2-3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-31",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 56.0, 119.37500200000011, 67.0, 20.0 ],
                                    "text": "old models"
                                }
                            },
                            {
                                "box": {
                                    "allowdrag": 0,
                                    "id": "obj-32",
                                    "items": [ "bass", ",", "bigbell", ",", "thinbell", ",", "darkbell", ",", "beating", ",", "<separator>", ",", "chakoa-1", ",", "chakoa-8", ",", "chakoa-9", ",", "dhalki-2", ",", "duggi-4", ",", "hand-dhal-2", ",", "khol-5", ",", "madal-1", ",", "manjeera-1", ",", "mirdangam-1", ",", "mirdangam-4", ",", "mirdangam-15", ",", "mirdangam-low-1", ",", "stick-dhal-1", ",", "stick-dhal-8", ",", "<separator>", ",", "dumbeck-2", ",", "gong-small", ",", "<separator>", ",", "DH1LDGE", ",", "DH1TIN", ",", "NG1GE", ",", "NG1NA", ",", "PK1DIN", ",", "PK1GE", ",", "PK1LOWTA", ",", "<separator>", ",", "gbell_1-1_ff", ",", "gbell_1-1_pp", ",", "gbell_1-2_ff", ",", "gbell_1-2_pp", ",", "gbell_2-1_ff", ",", "gbell_2-1_pp", ",", "gbell_2-2_ff", ",", "gbell_2-2_pp", ",", "gbell_3-1_ff", ",", "gbell_3-1_pp", ",", "gbell_3-2_ff", ",", "gbell_3-2_pp", ",", "gbell_4-1_ff", ",", "gbell_4-1_pp", ",", "gbell_4-2_ff", ",", "gbell_4-2_pp", ",", "gbell_5-1_ff", ",", "gbell_5-1_pp", ",", "gbell_5-2_ff", ",", "gbell_5-2_pp", ",", "gbell_6-1_ff", ",", "gbell_6-1_pp", ",", "gbell_6-2_ff", ",", "gbell_6-2_pp", ",", "gbell_7-1_ff", ",", "gbell_7-1_pp", ",", "gbell_7-2_ff", ",", "gbell_7-2_pp", ",", "gbell_8-1_ff", ",", "gbell_8-1_pp", ",", "gbell_8-2_ff", ",", "gbell_8-2_pp", ",", "gbell_9-1_ff", ",", "gbell_9-1_pp", ",", "gbell_9-2_ff", ",", "gbell_9-2_pp", ",", "<separator>", ",", "bridge1_1", ",", "bridge1_2", ",", "bridge1_3", ",", "bridge2_1", ",", "bridge2_2", ",", "bridge2_3", ",", "bridge3_1", ",", "bridge3_2", ",", "bridge3_3", ",", "bridge3_4", ",", "bridge4_1", ",", "bridge4_2", ",", "bridge4_3", ",", "bridge5_1", ",", "bridge5_2", ",", "bridge5_3", ",", "bridge5_4", ",", "bridge6_1", ",", "bridge6_2", ",", "bridge6_3" ],
                                    "maxclass": "umenu",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "int", "", "" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 22.0, 145.0, 144.0, 22.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_enum": [ "bass", "bigbell", "thinbell", "darkbell", "beating", "chakoa-1", "chakoa-8", "chakoa-9", "dhalki-2", "duggi-4", "hand-dhal-2", "khol-5", "madal-1", "manjeera-1", "mirdangam-1", "mirdangam-4", "mirdangam-15", "mirdangam-low-1", "stick-dhal-1", "stick-dhal-8", "dumbeck-2", "gong-small", "DH1LDGE", "DH1TIN", "NG1GE", "NG1NA", "PK1DIN", "PK1GE", "PK1LOWTA", "gbell_1-1_ff", "gbell_1-1_pp", "gbell_1-2_ff", "gbell_1-2_pp", "gbell_2-1_ff", "gbell_2-1_pp", "gbell_2-2_ff", "gbell_2-2_pp", "gbell_3-1_ff", "gbell_3-1_pp", "gbell_3-2_ff", "gbell_3-2_pp", "gbell_4-1_ff", "gbell_4-1_pp", "gbell_4-2_ff", "gbell_4-2_pp", "gbell_5-1_ff", "gbell_5-1_pp", "gbell_5-2_ff", "gbell_5-2_pp", "gbell_6-1_ff", "gbell_6-1_pp", "gbell_6-2_ff", "gbell_6-2_pp", "gbell_7-1_ff", "gbell_7-1_pp", "gbell_7-2_ff", "gbell_7-2_pp", "gbell_8-1_ff", "gbell_8-1_pp", "gbell_8-2_ff", "gbell_8-2_pp", "gbell_9-1_ff", "gbell_9-1_pp", "gbell_9-2_ff", "gbell_9-2_pp", "bridge1_1", "bridge1_2", "bridge1_3", "bridge2_1", "bridge2_2", "bridge2_3", "bridge3_1", "bridge3_2", "bridge3_3", "bridge3_4", "bridge4_1", "bridge4_2", "bridge4_3", "bridge5_1", "bridge5_2", "bridge5_3", "bridge5_4", "bridge6_1", "bridge6_2", "bridge6_3" ],
                                            "parameter_initial": [ 1.0 ],
                                            "parameter_initial_enable": 1,
                                            "parameter_longname": "umenu[2]",
                                            "parameter_mmax": 84,
                                            "parameter_modmode": 0,
                                            "parameter_shortname": "umenu",
                                            "parameter_type": 2
                                        }
                                    },
                                    "style": "default",
                                    "varname": "umenu[1]"
                                }
                            }
                        ],
                        "lines": []
                    },
                    "patching_rect": [ 337.75, 662.6357385728518, 80.0, 22.0 ],
                    "text": "p updateStuff"
                }
            },
            {
                "box": {
                    "id": "obj-23",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 307.75, 828.6357385728518, 47.0, 33.0 ],
                    "text": "audio out (R)"
                }
            },
            {
                "box": {
                    "comment": "audio out (R)",
                    "id": "obj-9",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 272.75, 829.6357385728518, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-72",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "signal" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 681.0, 135.0, 831.0, 963.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-38",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "clear" ],
                                    "patching_rect": [ 636.5, 579.0, 41.0, 22.0 ],
                                    "text": "t clear"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-35",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 636.5, 537.0, 55.0, 22.0 ],
                                    "text": "r #0clear"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-16",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 607.5, 25.0, 194.0, 33.0 ],
                                    "text": "Create a resonator bank similar to the CNMAT resonators~ external."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 192.5, 315.19999999999993, 42.0, 33.0 ],
                                    "text": "tuned by ear"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-37",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 312.5, 700.0, 132.0, 33.0 ],
                                    "text": "compensate volume when adjust duration"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-36",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 396.5, 363.69999999999993, 132.0, 33.0 ],
                                    "text": "adjust \"duration\" by modifying decayrate"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-31",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 666.75, 263.15, 128.0, 20.0 ],
                                    "text": "mute voices not in use"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-29",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 167.08333333333258, 23.5, 103.0, 33.0 ],
                                    "text": "frequency, gain, decay tuplet list"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-23",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "float" ],
                                    "patching_rect": [ 483.5, 579.0, 143.0, 22.0 ],
                                    "text": "split 10. 100."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-21",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 483.5, 537.0, 73.0, 22.0 ],
                                    "text": "r #0duration"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-19",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 361.0, 201.10000000000002, 73.0, 22.0 ],
                                    "text": "r #0duration"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-14",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 21.0, 30.0, 51.0, 20.0 ],
                                    "text": "audio in"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 189.5, 872.0, 54.0, 33.0 ],
                                    "text": "audio out (L)"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 331.5, 872.0, 56.0, 33.0 ],
                                    "text": "audio out (R)"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-18",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 299.5, 747.0, 57.0, 22.0 ],
                                    "text": "r #0width"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-34",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 607.5, 621.0, 117.0, 22.0 ],
                                    "text": "scale 100. 500. 1. 3."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-33",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 483.5, 621.0, 117.0, 22.0 ],
                                    "text": "scale 10. 100. 0.5 1."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-28",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 266.5, 663.0, 57.0, 22.0 ],
                                    "text": "pack f 50"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-22",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 266.5, 705.0, 44.0, 22.0 ],
                                    "text": "line~ 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-20",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 161.5, 747.0, 124.0, 22.0 ],
                                    "text": "mc.*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 215.5, 75.025, 61.0, 22.0 ],
                                    "text": "delay 100"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-103",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 299.5, 789.0, 40.0, 22.0 ],
                                    "text": "* 0.01"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-244",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "signal" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 2,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 523.0, 280.0, 960.0, 563.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-52",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "bang" ],
                                                    "patching_rect": [ 458.0, 489.341553, 215.0, 22.0 ],
                                                    "text": "buffer~ #0pan stereo_panningLUT.wav"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-56",
                                                    "linecount": 2,
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 677.880981, 483.8415529999999, 94.0, 33.0 ],
                                                    "text": "buffer for equal power panning"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 204.0, 186.38266, 59.0, 22.0 ],
                                                    "text": "pack f 50"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 596.0, 186.38266, 59.0, 22.0 ],
                                                    "text": "pack f 50"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-22",
                                                    "linecount": 7,
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 771.0, 25.5, 168.0, 100.0 ],
                                                    "text": "Create equal power panning while fading the left/right audio streams from center to wide left/right.\n\nCore code from built in Pan2 abstraction."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-12",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 596.0, 133.190903, 134.0, 22.0 ],
                                                    "text": "expr ($f1 * 0.25) + 0.25"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-14",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 594.0, 399.14978, 45.0, 22.0 ],
                                                    "text": "*~"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-15",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 432.0, 399.14978, 45.0, 22.0 ],
                                                    "text": "*~"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-16",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 620.0, 345.958008, 157.0, 35.0 ],
                                                    "text": "cycle~ #0pan @buffer_sizeinsamps 8192."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-17",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 458.0, 345.958008, 157.0, 35.0 ],
                                                    "text": "cycle~ #0pan @buffer_sizeinsamps 8192."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-18",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 596.0, 292.766235, 46.0, 22.0 ],
                                                    "text": "+~ 0.5"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-20",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "signal", "bang" ],
                                                    "patching_rect": [ 596.0, 239.57446300000004, 37.0, 22.0 ],
                                                    "text": "line~"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-11",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 239.0, 494.341553, 87.0, 20.0 ],
                                                    "text": "right audio out"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-9",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 75.5, 494.341553, 79.0, 20.0 ],
                                                    "text": "left audio out"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "linecount": 2,
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 631.0, 25.5, 80.0, 33.0 ],
                                                    "text": "width control parameter"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 347.0, 32.0, 79.0, 20.0 ],
                                                    "text": "right audio in"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-2",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 75.5, 32.0, 72.0, 20.0 ],
                                                    "text": "left audio in"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-233",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 204.0, 133.190887, 134.0, 22.0 ],
                                                    "text": "expr ($f1 * 0.25) + 0.75"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-190",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 202.0, 399.14978, 45.0, 22.0 ],
                                                    "text": "*~"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-192",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 40.0, 399.14978, 45.0, 22.0 ],
                                                    "text": "*~"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-196",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 228.0, 345.957977, 157.0, 35.0 ],
                                                    "text": "cycle~ #0pan @buffer_sizeinsamps 8192."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-197",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 66.0, 345.957977, 157.0, 35.0 ],
                                                    "text": "cycle~ #0pan @buffer_sizeinsamps 8192."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-209",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 204.0, 292.766205, 46.0, 22.0 ],
                                                    "text": "+~ 0.5"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "id": "obj-211",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "signal", "bang" ],
                                                    "patching_rect": [ 204.0, 239.57444799999996, 37.0, 22.0 ],
                                                    "text": "line~"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "left audio in",
                                                    "id": "obj-239",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 40.0, 27.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "width control parameter",
                                                    "id": "obj-240",
                                                    "index": 3,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 596.0, 27.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "right audio in",
                                                    "id": "obj-241",
                                                    "index": 2,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 432.0, 27.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "left audio out",
                                                    "id": "obj-242",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 40.0, 489.341553, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "right audio out",
                                                    "id": "obj-243",
                                                    "index": 2,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 202.0, 489.341553, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "color": [ 0.0, 0.501961, 1.0, 1.0 ],
                                                    "destination": [ "obj-20", 0 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.0, 0.501961, 1.0, 1.0 ],
                                                    "destination": [ "obj-1", 0 ],
                                                    "source": [ "obj-12", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-243", 0 ],
                                                    "source": [ "obj-14", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-242", 0 ],
                                                    "source": [ "obj-15", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-14", 1 ],
                                                    "source": [ "obj-16", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-15", 1 ],
                                                    "source": [ "obj-17", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-17", 1 ],
                                                    "source": [ "obj-18", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-243", 0 ],
                                                    "source": [ "obj-190", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-242", 0 ],
                                                    "source": [ "obj-192", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-190", 1 ],
                                                    "source": [ "obj-196", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-192", 1 ],
                                                    "source": [ "obj-197", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-16", 1 ],
                                                    "order": 0,
                                                    "source": [ "obj-20", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-18", 0 ],
                                                    "order": 1,
                                                    "source": [ "obj-20", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-197", 1 ],
                                                    "source": [ "obj-209", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-196", 1 ],
                                                    "order": 0,
                                                    "source": [ "obj-211", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-209", 0 ],
                                                    "order": 1,
                                                    "source": [ "obj-211", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.0, 0.501961, 1.0, 1.0 ],
                                                    "destination": [ "obj-3", 0 ],
                                                    "source": [ "obj-233", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 1.0, 1.0, 0.0, 1.0 ],
                                                    "destination": [ "obj-190", 0 ],
                                                    "midpoints": [ 49.5, 390.79541, 211.5, 390.79541 ],
                                                    "order": 0,
                                                    "source": [ "obj-239", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 1.0, 1.0, 0.0, 1.0 ],
                                                    "destination": [ "obj-192", 0 ],
                                                    "midpoints": [ 49.5, 248.83430499999997, 49.5, 248.83430499999997 ],
                                                    "order": 1,
                                                    "source": [ "obj-239", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.059509769082069, 0.501929938793182, 0.998454749584198, 1.0 ],
                                                    "destination": [ "obj-12", 0 ],
                                                    "midpoints": [ 605.5, 117.595451, 605.5, 117.595451 ],
                                                    "order": 0,
                                                    "source": [ "obj-240", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.059509769082069, 0.501929938793182, 0.998454749584198, 1.0 ],
                                                    "destination": [ "obj-233", 0 ],
                                                    "midpoints": [ 605.5, 117.59544399999999, 213.5, 117.59544399999999 ],
                                                    "order": 1,
                                                    "source": [ "obj-240", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 1.0, 1.0, 0.0, 1.0 ],
                                                    "destination": [ "obj-14", 0 ],
                                                    "midpoints": [ 441.5, 388.57489, 603.5, 388.57489 ],
                                                    "order": 0,
                                                    "source": [ "obj-241", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 1.0, 1.0, 0.0, 1.0 ],
                                                    "destination": [ "obj-15", 0 ],
                                                    "order": 1,
                                                    "source": [ "obj-241", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.0, 0.501961, 1.0, 1.0 ],
                                                    "destination": [ "obj-211", 0 ],
                                                    "source": [ "obj-3", 0 ]
                                                }
                                            }
                                        ],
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
                                        ]
                                    },
                                    "patching_rect": [ 161.5, 831.0, 157.0, 22.0 ],
                                    "text": "p panningGain"
                                }
                            },
                            {
                                "box": {
                                    "comment": "audio out (R)",
                                    "id": "obj-1",
                                    "index": 2,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 299.5, 873.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-50",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 161.5, 663.0, 92.0, 22.0 ],
                                    "text": "mc.mixdown~ 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-15",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 493.75, 243.125, 90.0, 22.0 ],
                                    "text": "prepend voices"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "int" ],
                                    "patching_rect": [ 493.75, 285.15, 288.0, 22.0 ],
                                    "text": "mc.voiceallocator~ @voices 32 @name #0busystate"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 493.75, 201.10000000000002, 29.5, 22.0 ],
                                    "text": "/ 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 493.75, 159.07500000000002, 141.0, 22.0 ],
                                    "text": "zl len @zlmaxsize 32767"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-26",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 531.5, 327.17499999999995, 123.0, 22.0 ],
                                    "text": "scale 100. 500. 0.3 4."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-25",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "float" ],
                                    "patching_rect": [ 396.5, 285.15, 77.0, 22.0 ],
                                    "text": "split 10. 100."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-17",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "float" ],
                                    "patching_rect": [ 361.0, 243.125, 54.5, 22.0 ],
                                    "text": "t b f"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 133.5833333333328, 117.05000000000001, 143.0, 22.0 ],
                                    "text": "zl reg @zlmaxsize 32767"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 396.5, 327.17499999999995, 123.0, 22.0 ],
                                    "text": "scale 10. 100. 0.1 0.3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-41",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "" ],
                                    "patching_rect": [ 161.5, 453.0, 165.00000000000023, 22.0 ],
                                    "text": "t b l"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-75",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 245.5, 369.19999999999993, 52.0, 22.0 ],
                                    "text": "* 0.3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-65",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 245.5, 327.19999999999993, 130.0, 22.0 ],
                                    "text": "scale 0. 20. 4000. 200."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-59",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 245.5, 285.19999999999993, 41.0, 22.0 ],
                                    "text": "abs 0."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-24",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 342.5, 579.0, 120.0, 22.0 ],
                                    "text": "setvalue 0 0 1000 50"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-32",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 161.5, 579.0, 101.0, 22.0 ],
                                    "text": "prepend setvalue"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-42",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 161.5, 537.0, 165.00000000000023, 22.0 ],
                                    "text": "join"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-47",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "int", "bang" ],
                                    "patching_rect": [ 133.5833333333328, 159.07500000000002, 193.50000000000023, 22.0 ],
                                    "text": "t l 1 b"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-127",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 4,
                                    "outlettype": [ "int", "", "", "int" ],
                                    "patching_rect": [ 161.5, 495.0, 147.50000000000068, 22.0 ],
                                    "text": "counter"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-51",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 161.5, 411.0, 103.0, 22.0 ],
                                    "text": "join 3 @triggers 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-52",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "float", "float", "float" ],
                                    "patching_rect": [ 134.0, 243.125, 74.0, 22.0 ],
                                    "text": "unpack f f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-57",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 133.5833333333328, 201.10000000000002, 47.0, 22.0 ],
                                    "text": "zl iter 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-128",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "signal" ],
                                    "patching_rect": [ 161.5, 789.0, 88.0, 22.0 ],
                                    "text": "mc.unpack~ 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 161.5, 621.0, 305.0, 22.0 ],
                                    "text": "mc.reson~ @chans 1024 @busymapname #0busystate"
                                }
                            },
                            {
                                "box": {
                                    "comment": "audio in",
                                    "id": "obj-69",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 76.0, 25.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "frequency, gain, decay tuplet list",
                                    "id": "obj-70",
                                    "index": 2,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 133.5833333333328, 25.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "audio out (L)",
                                    "id": "obj-71",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 161.5, 873.0, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "source": [ "obj-10", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-244", 2 ],
                                    "source": [ "obj-103", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-75", 1 ],
                                    "midpoints": [ 406.0, 358.68749999999994, 288.0, 358.68749999999994 ],
                                    "source": [ "obj-11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-47", 0 ],
                                    "order": 1,
                                    "source": [ "obj-12", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "midpoints": [ 143.0833333333328, 148.5625, 503.25, 148.5625 ],
                                    "order": 0,
                                    "source": [ "obj-12", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-42", 0 ],
                                    "source": [ "obj-127", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-244", 1 ],
                                    "source": [ "obj-128", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-244", 0 ],
                                    "source": [ "obj-128", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "source": [ "obj-15", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-25", 0 ],
                                    "source": [ "obj-17", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "midpoints": [ 370.5, 275.125, 344.75, 275.125, 344.75, 64.025, 225.0, 64.025 ],
                                    "source": [ "obj-17", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-103", 0 ],
                                    "source": [ "obj-18", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 0 ],
                                    "source": [ "obj-19", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-128", 0 ],
                                    "source": [ "obj-20", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-23", 0 ],
                                    "source": [ "obj-21", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-20", 1 ],
                                    "source": [ "obj-22", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-33", 0 ],
                                    "source": [ "obj-23", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-34", 0 ],
                                    "source": [ "obj-23", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "midpoints": [ 352.0, 610.3374999999999, 171.0, 610.3374999999999 ],
                                    "source": [ "obj-24", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "source": [ "obj-244", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-71", 0 ],
                                    "source": [ "obj-244", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-11", 0 ],
                                    "source": [ "obj-25", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-26", 0 ],
                                    "midpoints": [ 464.0, 316.66249999999997, 541.0, 316.66249999999997 ],
                                    "source": [ "obj-25", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-75", 1 ],
                                    "midpoints": [ 541.0, 358.68749999999994, 288.0, 358.68749999999994 ],
                                    "source": [ "obj-26", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-22", 0 ],
                                    "source": [ "obj-28", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-12", 0 ],
                                    "midpoints": [ 225.0, 106.53750000000002, 143.0833333333328, 106.53750000000002 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "source": [ "obj-32", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-28", 0 ],
                                    "midpoints": [ 493.0, 652.3624999999997, 276.0, 652.3624999999997 ],
                                    "source": [ "obj-33", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-28", 0 ],
                                    "midpoints": [ 617.0, 652.3624999999997, 276.0, 652.3624999999997 ],
                                    "source": [ "obj-34", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-38", 0 ],
                                    "source": [ "obj-35", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "midpoints": [ 646.0, 610.3374999999999, 171.0, 610.3374999999999 ],
                                    "source": [ "obj-38", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-127", 0 ],
                                    "source": [ "obj-41", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-42", 1 ],
                                    "source": [ "obj-41", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-32", 0 ],
                                    "source": [ "obj-42", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-127", 2 ],
                                    "source": [ "obj-47", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-24", 0 ],
                                    "source": [ "obj-47", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-57", 0 ],
                                    "source": [ "obj-47", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-20", 0 ],
                                    "source": [ "obj-50", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-41", 0 ],
                                    "source": [ "obj-51", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-51", 0 ],
                                    "source": [ "obj-52", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-51", 1 ],
                                    "midpoints": [ 143.5, 398.0, 213.0, 398.0 ],
                                    "source": [ "obj-52", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-59", 0 ],
                                    "midpoints": [ 198.5, 274.6375, 255.0, 274.6375 ],
                                    "source": [ "obj-52", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-52", 0 ],
                                    "source": [ "obj-57", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-65", 0 ],
                                    "source": [ "obj-59", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-75", 0 ],
                                    "source": [ "obj-65", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "midpoints": [ 85.5, 610.675, 171.0, 610.675 ],
                                    "source": [ "obj-69", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-12", 0 ],
                                    "source": [ "obj-70", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-51", 2 ],
                                    "source": [ "obj-75", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 0 ],
                                    "source": [ "obj-8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-50", 0 ],
                                    "source": [ "obj-9", 0 ]
                                }
                            }
                        ],
                        "toolbaradditions": [ "data_knot", "dataknot", "Data Knot" ]
                    },
                    "patching_rect": [ 119.75, 787.6357385728518, 172.0, 22.0 ],
                    "text": "p resonators"
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 155.75, 578.6357385728518, 29.5, 22.0 ],
                    "text": "* 2."
                }
            },
            {
                "box": {
                    "hidden": 1,
                    "id": "obj-49",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 59.0, 106.0, 350.0, 263.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-42",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 71.0, 68.09585182982318, 22.0, 22.0 ],
                                    "text": "t b"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-15",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 2,
                                    "outlettype": [ "int", "int" ],
                                    "patching_rect": [ 23.0, 28.0, 99.0, 22.0 ],
                                    "text": "dk.adstatussr"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 155.0, 28.0, 161.0, 33.0 ],
                                    "text": "Scale times according to current sample rate."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-63",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 71.0, 148.28755548946953, 122.0, 22.0 ],
                                    "text": "translate ms samples"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-66",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 71.0, 108.19170365964635, 167.0, 22.0 ],
                                    "text": "loadmess 5.668934 0.340136"
                                }
                            },
                            {
                                "box": {
                                    "comment": "",
                                    "id": "obj-48",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 71.0, 192.287559912088, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-42", 0 ],
                                    "source": [ "obj-15", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-66", 0 ],
                                    "source": [ "obj-42", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-48", 0 ],
                                    "source": [ "obj-63", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-63", 0 ],
                                    "source": [ "obj-66", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 577.75, 243.63573857285172, 56.0, 22.0 ],
                    "text": "p scaling"
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "bang", "" ],
                    "patching_rect": [ 773.75, 368.6357385728517, 29.5, 22.0 ],
                    "text": "t b l"
                }
            },
            {
                "box": {
                    "id": "obj-33",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 84.0, 146.0, 724.0, 628.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-35",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 280.0, 512.0, 116.0, 22.0 ],
                                    "text": "Invalid JSON format"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-32",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 280.0, 565.0, 104.0, 22.0 ],
                                    "text": "print dict @level 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-31",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "int" ],
                                    "patching_rect": [ 280.0, 464.0, 61.0, 22.0 ],
                                    "text": "t b 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-30",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 47.0, 512.0909093636365, 64.0, 22.0 ],
                                    "text": "gate"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-29",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 124.5, 463.9818187272728, 22.0, 22.0 ],
                                    "text": "t 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-21",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "" ],
                                    "patching_rect": [ 125.0, 415.87272809090916, 174.0, 22.0 ],
                                    "text": "sel \"Resonator Model Analysis\""
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-19",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "bang", "" ],
                                    "patching_rect": [ 92.0, 223.43636554545458, 84.0, 22.0 ],
                                    "text": "t l b l"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-16",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 124.5, 367.7636374545455, 113.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacy": 1
                                    },
                                    "text": "dict.unpack header:"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-15",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 124.5, 319.65454681818187, 103.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacy": 1
                                    },
                                    "text": "dict.unpack meta:"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 5,
                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                    "patching_rect": [ 124.5, 271.5454561818182, 50.5, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacy": 1,
                                        "parameter_enable": 0,
                                        "parameter_mappable": 0
                                    },
                                    "text": "dict"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-10",
                                    "linecount": 4,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 457.0, 23.00000300000005, 241.0, 60.0 ],
                                    "text": "When loading a json with a default argument make sure it has the appropriate file extension, then check the json to see if it is the correct kind for this patch."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 79.0, 565.2, 83.0, 20.0 ],
                                    "text": "json file name"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 245.0, 116.60000150000008, 185.0, 47.0 ],
                                    "text": "check to see if it has .json extension, if it doesn't, add it for subsequent message parsing"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 65.0, 28.00000300000005, 111.0, 20.0 ],
                                    "text": "incoming argument"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-50",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 121.5, 127.21818427272731, 116.0, 22.0 ],
                                    "text": "combine name .json"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-36",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 5,
                                    "outlettype": [ "", "", "", "", "" ],
                                    "patching_rect": [ 33.0, 79.10909363636368, 137.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "legacyoutputorder": 1
                                    },
                                    "text": "regexp ^.*.(json|JSON)$"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 92.0, 175.32727490909093, 80.0, 22.0 ],
                                    "text": "prepend read"
                                }
                            },
                            {
                                "box": {
                                    "comment": "incoming argument",
                                    "id": "obj-7",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 33.0, 23.00000300000005, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "json file name",
                                    "id": "obj-20",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 47.0, 560.2, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "source": [ "obj-11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-16", 0 ],
                                    "source": [ "obj-15", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-21", 0 ],
                                    "source": [ "obj-16", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-11", 0 ],
                                    "midpoints": [ 166.5, 257.9909108636364, 134.0, 257.9909108636364 ],
                                    "source": [ "obj-19", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-11", 0 ],
                                    "source": [ "obj-19", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-30", 1 ],
                                    "source": [ "obj-19", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-29", 0 ],
                                    "source": [ "obj-21", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-31", 0 ],
                                    "source": [ "obj-21", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-30", 0 ],
                                    "midpoints": [ 134.0, 498.53636404545466, 56.5, 498.53636404545466 ],
                                    "source": [ "obj-29", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-19", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-20", 0 ],
                                    "source": [ "obj-30", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-30", 0 ],
                                    "midpoints": [ 331.5, 498.53636404545466, 56.5, 498.53636404545466 ],
                                    "source": [ "obj-31", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-35", 0 ],
                                    "source": [ "obj-31", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-32", 0 ],
                                    "source": [ "obj-35", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-36", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-50", 0 ],
                                    "source": [ "obj-36", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "midpoints": [ 131.0, 161.77272959090914, 101.5, 161.77272959090914 ],
                                    "source": [ "obj-50", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-36", 0 ],
                                    "source": [ "obj-7", 0 ]
                                }
                            }
                        ],
                        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
                    },
                    "patching_rect": [ 773.75, 326.6357385728517, 94.0, 22.0 ],
                    "text": "p fileTypeCheck"
                }
            },
            {
                "box": {
                    "id": "obj-30",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "patching_rect": [ 812.75, 284.6357385728517, 67.0, 22.0 ],
                    "text": "opendialog"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 773.75, 452.6357385728517, 109.0, 22.0 ],
                    "saved_object_attributes": {
                        "legacy": 1
                    },
                    "text": "dict.unpack model:"
                }
            },
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 5,
                    "outlettype": [ "dictionary", "", "", "", "" ],
                    "patching_rect": [ 773.75, 410.6357385728517, 50.5, 22.0 ],
                    "saved_object_attributes": {
                        "legacy": 1,
                        "parameter_enable": 0,
                        "parameter_mappable": 0
                    },
                    "text": "dict"
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 291.75, 284.6357385728517, 84.0, 22.0 ],
                    "text": "noisedepth $1"
                }
            },
            {
                "box": {
                    "id": "obj-22",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 235.75, 578.6357385728518, 30.0, 22.0 ],
                    "text": "*~ 3"
                }
            },
            {
                "box": {
                    "id": "obj-14",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 155.75, 410.6357385728517, 40.0, 22.0 ],
                    "text": "* 0.01"
                }
            },
            {
                "box": {
                    "id": "obj-26",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 155.75, 452.6357385728517, 57.0, 22.0 ],
                    "text": "pack f 35"
                }
            },
            {
                "box": {
                    "id": "obj-27",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "bang" ],
                    "patching_rect": [ 155.75, 494.6357385728517, 34.0, 22.0 ],
                    "text": "line~"
                }
            },
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 120.75, 536.6357385728518, 54.0, 22.0 ],
                    "text": "*~"
                }
            },
            {
                "box": {
                    "color": [ 1.0, 0.0, 0.0, 1.0 ],
                    "id": "obj-3",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 502.75, 62.80424358289177, 439.0, 35.0 ],
                    "text": "patcherargs @model bass @gain 100 @pickup 33 @position 20 @noise 10 @input 35 @impulse 50 @duration 100 @width 50"
                }
            },
            {
                "box": {
                    "id": "obj-39",
                    "linecount": 3,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 525.75, 452.6357385728517, 120.0, 47.0 ],
                    "text": "adapt live input envelope based on pickup position"
                }
            },
            {
                "box": {
                    "id": "obj-12",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 472.75, 834.6357385728518, 70.0, 20.0 ],
                    "text": "impulse out"
                }
            },
            {
                "box": {
                    "comment": "impulse out",
                    "id": "obj-13",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 443.75, 829.6357385728518, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-115",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 370.75, 117.71999107787175, 47.0, 22.0 ],
                    "text": "t signal"
                }
            },
            {
                "box": {
                    "id": "obj-98",
                    "maxclass": "newobj",
                    "numinlets": 17,
                    "numoutlets": 17,
                    "outlettype": [ "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" ],
                    "patching_rect": [ 464.75, 159.63573857285172, 637.2857142857142, 22.0 ],
                    "text": "route model pickup position noise input impulse clear gain read load duration width mode inputgain dump done"
                }
            },
            {
                "box": {
                    "id": "obj-97",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 370.75, 75.80424358289177, 113.0, 22.0 ],
                    "text": "route signal"
                }
            },
            {
                "box": {
                    "id": "obj-96",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 406.75, 30.88849608791179, 67.0, 20.0 ],
                    "text": "audio input"
                }
            },
            {
                "box": {
                    "comment": "audio input",
                    "id": "obj-15",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 370.75, 25.88849608791179, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1145.0, 30.719991077871754, 72.0, 20.0 ],
                    "text": "trigger input"
                }
            },
            {
                "box": {
                    "comment": "trigger input",
                    "id": "obj-17",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1110.0, 25.719991077871754, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-19",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 502.75, 368.6357385728517, 57.0, 22.0 ],
                    "text": "pack f 35"
                }
            },
            {
                "box": {
                    "id": "obj-89",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "bang" ],
                    "patching_rect": [ 502.75, 410.6357385728517, 58.0, 22.0 ],
                    "text": "line~ 200"
                }
            },
            {
                "box": {
                    "hidden": 1,
                    "id": "obj-20",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "float", "float" ],
                    "patching_rect": [ 577.75, 284.6357385728517, 61.0, 22.0 ],
                    "text": "unpack f f"
                }
            },
            {
                "box": {
                    "id": "obj-59",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 278.75, 410.6357385728517, 40.0, 22.0 ],
                    "text": "* 0.01"
                }
            },
            {
                "box": {
                    "id": "obj-53",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 278.75, 452.6357385728517, 57.0, 22.0 ],
                    "text": "pack f 35"
                }
            },
            {
                "box": {
                    "id": "obj-57",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "bang" ],
                    "patching_rect": [ 278.75, 494.6357385728517, 34.0, 22.0 ],
                    "text": "line~"
                }
            },
            {
                "box": {
                    "id": "obj-51",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 235.75, 536.6357385728518, 62.5, 22.0 ],
                    "text": "*~ 0"
                }
            },
            {
                "box": {
                    "id": "obj-21",
                    "maxclass": "newobj",
                    "numinlets": 6,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 502.75, 326.6357385728517, 143.0, 22.0 ],
                    "text": "scale 0. 100. 250. 15. 0.5"
                }
            },
            {
                "box": {
                    "id": "obj-37",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 435.75, 452.6357385728517, 86.73076923076945, 22.0 ],
                    "text": "slide~ 0 200"
                }
            },
            {
                "box": {
                    "id": "obj-69",
                    "maxclass": "newobj",
                    "numinlets": 6,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 158.75, 201.63573857285172, 137.0, 22.0 ],
                    "text": "scale 0. 100. 100. 1200."
                }
            },
            {
                "box": {
                    "id": "obj-38",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 291.75, 243.63573857285172, 40.0, 22.0 ],
                    "text": "* 0.01"
                }
            },
            {
                "box": {
                    "id": "obj-64",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 370.75, 494.6357385728517, 83.91208791208771, 22.0 ],
                    "text": "*~"
                }
            },
            {
                "box": {
                    "id": "obj-25",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 218.75, 243.63573857285172, 40.0, 22.0 ],
                    "text": "* 0.01"
                }
            },
            {
                "box": {
                    "id": "obj-28",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 158.75, 284.6357385728517, 49.0, 22.0 ],
                    "text": "tune $1"
                }
            },
            {
                "box": {
                    "id": "obj-54",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 218.75, 284.6357385728517, 67.0, 22.0 ],
                    "text": "position $1"
                }
            },
            {
                "box": {
                    "id": "obj-55",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 2,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [ 603.0, 100.0, 720.0, 793.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 49.0, 745.0, 78.0, 22.0 ],
                                    "text": "out 1 env out"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 49.0, 19.0, 78.0, 22.0 ],
                                    "text": "in 1 trigger in"
                                }
                            },
                            {
                                "box": {
                                    "code": "\r\nHistory countstart(0);\r\nParam tune(36, min=0, max=127);\t\t\t\t// ??\r\nParam position(0.5, min=0, max=1);\t\t\t// ??\t// ??\r\nParam slideup(0, min=0, max=vectorsize);\t// ??\r\nParam slidedown(4, min=1, max=samplerate);\t// ??\r\nParam noisedepth(0, min=0, max=1);\r\nreset = delta(in1) < 0;  // [click~]\r\n\r\nkcnt = counter(countstart, reset, 0);\r\nidel = 1 / tune;\r\nides = samplerate * idel;\r\nid05 = ides * 0.5;\r\nseg1 = position * id05;\r\nseg2 = (1 - position) * ides;\r\nseg3 = seg1;\t// why ?\r\n\r\nenvelope = 0;\r\nenvnoise = envelope;\r\nif (kcnt < ides) { \r\n\tif (kcnt <= seg1)\r\n\t\tenvelope = (1 - (kcnt / seg1)) - 1;\r\n\r\n\telse if (kcnt >= seg1 && kcnt < (seg1 + seg2))\r\n\t\tenvelope = (((kcnt - seg1) / seg2) * 2) - 1;\r\n\r\n\telse if (kcnt >= (seg1 + seg2) && kcnt < (seg1 + seg2 + seg3))\r\n\t\tenvelope = 1 - ((kcnt - (seg1 + seg2)) / seg3);\r\n}\r\nelse /*if (kcnt >= ides) */{\t// >= ??\r\n\tenvelope = 0;\r\n}\r\n\r\nif (reset) countstart = 1;\t// rod is clever\r\n\r\nif (noisedepth > 0)\r\n\tenvnoise = mix(envelope, envelope * noise(), (noisedepth * noisedepth));\r\nelse\r\n\tenvnoise = envelope;\r\n\r\nout1 = slide(envnoise, slideup, slidedown);\r\n\r\n",
                                    "fontface": 0,
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0,
                                    "id": "obj-3",
                                    "maxclass": "codebox",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 49.0, 58.0, 624.0, 670.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 199.0, 739.5, 474.0, 33.0 ],
                                    "text": "adapted from .qasar's post on the cycling74.com forum:\nhttps://cycling74.com/forums/-sharing-nonlinear-allpass-for-physical-modeling-synthesis",
                                    "textjustification": 2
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
                                    "destination": [ "obj-8", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 120.75, 326.6357385728517, 198.0, 22.0 ],
                    "text": "gen~ @t #0triggerThing"
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 272.75, 662.6357385728518, 54.0, 22.0 ],
                    "text": "route list"
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 147.75, 828.6357385728518, 45.0, 33.0 ],
                    "text": "audio out (L)"
                }
            },
            {
                "box": {
                    "id": "obj-112",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 696.75, 201.63573857285172, 57.0, 22.0 ],
                    "text": "s #0clear"
                }
            },
            {
                "box": {
                    "id": "obj-111",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 155.75, 620.6357385728518, 57.0, 22.0 ],
                    "text": "pack f 20"
                }
            },
            {
                "box": {
                    "id": "obj-110",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "bang" ],
                    "patching_rect": [ 155.75, 662.6357385728518, 58.0, 22.0 ],
                    "text": "line~ 500"
                }
            },
            {
                "box": {
                    "id": "obj-107",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 119.75, 704.6357385728518, 55.0, 22.0 ],
                    "text": "*~"
                }
            },
            {
                "box": {
                    "comment": "audio out (L)",
                    "id": "obj-103",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 119.75, 829.6357385728518, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "obj-92",
                    "linecount": 15,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1243.75, 67.63573857285172, 507.0, 208.0 ],
                    "text": "Bank of resonating filters used to create resonant models. Models can be loaded from a preset list or can be added as frequency, gain, and decayrate triplet list in CNMAT format.\n\n@model = select resonator model or submit list formated as frequency, gain, and decaryrate triples\n@gain = output gain (in %)\n@pickup = \"pickup\" parameter in impulse generator algorithm\n@position = \"position\" parameter in impulse generator algorithm\n@noise = amount of noise added to the impulse signal\n@impulse = amount of impulse signal sent to algorithm\n@input = amount of input signal sent to algorithm\n@duration = decay of resonant model (in %)\n@width = width of the stereo spread of the model\n@mode = actuation mode (0 = onset, 1 = realtime, 2 = combined)\n@inputgain = amount of input sent directly to model when in realtime/combined modes"
                }
            },
            {
                "box": {
                    "coll_data": {
                        "count": 84,
                        "data": [
                            {
                                "key": "bass",
                                "value": [ 41.5, 0.08, 0.388112, 83.399994, 0.4, 0.73463, 115.0, 0.3, 5.821497, 125.169991, 0.14, 0.93076, 126.299988, 0.18, 0.717288, 166.25, 0.07, 0.970249, 167.599991, 0.07, 0.831642, 207.269974, 0.03, 1.474098, 208.899994, 0.04, 1.171217, 248.899994, 0.02, 1.669536, 252.139969, 0.02, 1.512206, 286.399994, 0.0125, 1.925262, 287.399994, 0.0125, 1.512206, 333.299988, 0.0125, 1.512206, 335.099976, 0.0135, 0.900255, 375.0, 0.035, 1.670228, 376.799988, 0.035, 1.108857, 415.699982, 0.006, 1.17816, 418.799988, 0.007, 0.693035, 458.299988, 0.025, 4.075054, 461.599976, 0.025, 2.910748, 498.0, 0.007, 2.910748, 499.0, 0.008, 0.977192, 543.0, 0.006, 5.544283, 546.0, 0.0065, 2.910748, 586.0, 0.0125, 11.088566, 591.0, 0.0125, 3.32657, 627.0, 0.0045, 3.645379, 631.0, 0.0045, 2.910748, 667.0, 0.00125, 4.075054, 673.0, 0.00125, 2.199115, 710.0, 0.0015, 5.329429, 713.0, 0.0015, 2.307814, 752.0, 0.0015, 2.349377, 757.0, 0.0065, 19.557446, 793.0, 0.001, 4.892842, 796.0, 0.002, 7.297668, 835.0, 0.00075, 1.884956, 840.0, 0.0017, 7.33232, 875.0, 0.003, 2.633534, 876.699646, 0.006, 8.385727, 917.0, 0.002, 8.870852, 957.299988, 0.003, 8.385727, 968.0, 0.002, 3.880998, 1002.0, 0.002594, 5.472906, 1043.899292, 0.002174, 5.73171, 1086.199585, 0.001819, 6.005406, 1126.099976, 0.001537, 6.27552, 1170.0, 0.001277, 6.586789, 1212.0, 0.00107, 6.899032, 1254.0, 0.000896, 7.226071, 1291.0, 0.000766, 7.526973, 1332.0, 0.000645, 7.875093, 1377.0, 0.000533, 8.275741, 1419.0, 0.000447, 8.668032, 1462.0, 0.000373, 9.088942, 1504.0, 0.000312, 9.519773, 1546.0, 0.000261, 9.971066, 1587.0, 0.00022, 10.43222 ]
                            },
                            {
                                "key": "bigbell",
                                "value": [ 55.033997, 0.007688, 0.22365, 57.453999, 0.001074, 0.275675, 64.974991, 0.000344, 1.205618, 67.100998, 0.000343, 1.19569, 74.752991, 0.00055, 0.422953, 80.709984, 0.000554, 4.355912, 89.092995, 0.000561, 2.821024, 99.332001, 0.000362, 0.778361, 106.003998, 0.001197, 0.982313, 130.531998, 0.000953, 1.696837, 137.360001, 0.000392, 2.690805, 148.563004, 0.000366, 2.265277, 157.608002, 0.000513, 3.611323, 165.25, 0.001761, 3.820774, 174.370987, 0.002966, 1.162609, 181.643982, 0.000576, 1.001477, 186.36998, 0.000834, 1.611794, 191.063965, 0.003771, 2.196068, 206.147995, 0.000571, 2.013352, 210.743973, 0.001398, 0.995539, 214.289963, 0.002871, 2.079766, 240.306, 0.001051, 13.982533, 287.570984, 0.023614, 5.610853, 293.052002, 0.02252, 1.44152, 371.285004, 0.000913, 1.621439, 571.859009, 0.051998, 0.820176, 935.881897, 0.172225, 0.288869, 1367.75, 0.039492, 4.170716, 1370.703125, 0.071488, 3.365682, 1376.578003, 0.088138, 1.652226, 1557.43396, 0.146852, 3.653641, 1879.739502, 0.081108, 1.590494, 1881.360962, 0.050548, 2.569069, 1886.347168, 0.100205, 3.356101, 2238.96875, 0.004383, 3.748203, 2424.685547, 0.003074, 7.335242, 2443.835938, 0.012659, 1.345984, 3051.962891, 0.044948, 6.99262, 3126.86792, 0.017701, 6.850494, 3702.765625, 0.016628, 2.782289, 3989.600586, 0.002295, 16.584969, 4378.521973, 0.018616, 9.424932, 4545.341797, 0.004602, 75.61393, 4705.530762, 0.008206, 5.640258, 4712.428223, 0.013113, 89.576363, 5085.185547, 0.004341, 24.564522, 5191.1875, 0.001106, 29.310265, 5804.791504, 0.002701, 34.254292, 6206.34375, 0.000584, 16.682171, 6238.568848, 0.000975, 18.588646, 6315.720215, 0.004216, 6.86815, 6530.737793, 0.001939, 15.251987, 6662.9375, 0.000525, 3.668626, 7931.773926, 0.004198, 8.956491, 8014.837891, 0.00192, 26.619677, 8839.701172, 0.000511, 46.7752, 9483.171875, 0.002546, 33.862347, 9563.246094, 0.001693, 8.390629, 9952.574219, 0.000427, 47.439774, 11552.598633, 0.000343, 11.630795, 11593.709961, 0.000969, 29.637774, 11601.259766, 0.000865, 40.935738, 12221.638672, 0.000526, 26.091555, 12282.230469, 0.004292, 74.684525, 12834.739258, 0.000656, 14.306746, 12969.5, 0.000366, 20.928431, 12993.40918, 0.000931, 56.3918 ]
                            },
                            {
                                "key": "thinbell",
                                "value": [ 640.0, 0.5, 4.0, 843.5, 0.4, 2.0, 2041.0, 0.3, 8.0 ]
                            },
                            {
                                "key": "darkbell",
                                "value": [ 241.5, 0.08, 0.4, 383.4, 0.4, 0.73, 1115.0, 0.3, 5.8, 925.18, 0.14, 0.93 ]
                            },
                            {
                                "key": "beating",
                                "value": [ 540.0, 0.5, 4.0, 543.5, 0.4, 2.0 ]
                            },
                            {
                                "key": "chakoa-1",
                                "value": [ 47.106953, 0.00016, 5.271755, 196.727859, 0.000362, 13.098182, 221.946915, 0.000291, 9.042477, 283.551239, 0.00043, 10.248155, 341.950195, 0.000349, 7.293957, 368.802643, 0.003722, 16.95273, 419.799316, 0.005644, 19.845236, 452.469299, 0.005604, 14.475399, 494.929688, 0.015744, 16.614916, 522.099304, 0.028181, 31.342155, 548.839844, 0.017085, 5.398543, 595.005493, 0.093371, 92.110748, 636.775085, 0.011952, 21.491934, 734.603516, 0.00506, 9.894726, 775.616333, 0.006429, 9.966357, 831.38269, 0.082915, 7.890341, 898.205811, 0.005376, 8.498455, 920.733398, 0.003912, 14.199345, 1104.104492, 0.006366, 8.221769, 1150.518433, 0.005167, 24.237753, 1178.047852, 0.002327, 9.484009, 1260.621704, 0.012377, 14.618892, 1296.457275, 0.022581, 17.517246, 1338.337891, 0.036712, 15.702362, 1377.113647, 0.026176, 21.394676, 1416.059204, 0.014014, 13.418945, 1455.413818, 0.017489, 15.986772, 1496.713257, 0.036912, 17.540377, 1527.718872, 0.038711, 17.799751, 1586.698364, 0.096543, 8.288835, 1627.035156, 0.004003, 2.593519, 1695.293213, 0.020713, 11.661102, 1733.409058, 0.010177, 14.795283, 1779.641724, 0.010473, 14.816772, 1805.070312, 0.013733, 11.139049, 1853.10376, 0.016816, 10.683862, 1869.871948, 0.039164, 32.720596, 1912.574463, 0.010009, 13.310839, 1950.822266, 0.028806, 23.307247, 2015.992554, 0.033749, 13.024638, 2051.906982, 0.028024, 23.221733, 2100.338623, 0.012043, 13.685341, 2188.469727, 0.096765, 8.990347, 2252.493896, 0.025264, 14.7384, 2280.070557, 0.025801, 15.823545, 2324.454102, 0.011704, 10.353201, 2368.964355, 0.023473, 11.088417, 2392.40625, 0.022383, 30.377392, 2449.396484, 0.004909, 7.54069, 2544.561279, 0.027169, 5.468674, 2619.51416, 0.003901, 3.533936, 2708.485107, 0.032771, 14.910624, 2742.302246, 0.048903, 13.332362, 2767.427734, 0.015269, 15.677023, 2820.849609, 0.001453, 12.426629, 2856.551514, 0.002374, 7.900259, 2884.662598, 0.014839, 21.247229, 2918.044189, 0.046548, 12.769954, 3001.077637, 0.009618, 8.769884, 3065.272461, 0.000854, 5.106383, 3109.932129, 0.01001, 11.702128, 3170.313721, 0.002217, 6.434297, 3280.742188, 0.036979, 9.650723, 3320.261475, 0.029416, 14.711056, 3445.515869, 0.051445, 5.729806, 3491.547363, 0.030361, 17.245319, 3517.92627, 0.011471, 9.772629, 3659.386963, 0.029747, 12.894636, 3780.056396, 0.058635, 25.514456, 3855.281982, 0.007142, 10.751622, 3915.980957, 0.077807, 19.392696, 3939.756104, 0.002403, 8.266223, 3974.185303, 0.001675, 5.96325, 4013.514893, 0.026132, 16.903103, 4107.976074, 0.028624, 12.024396, 4171.066406, 0.038728, 9.948735, 4239.073242, 0.025685, 16.863699, 4255.635742, 0.064095, 8.347857, 4307.575195, 0.026005, 10.236479, 4354.044922, 0.00747, 8.994228, 4434.092285, 0.007889, 6.7502, 4503.293457, 0.008941, 6.398987, 4574.38623, 0.100978, 19.987476, 4611.002441, 0.002102, 11.152371, 4640.788086, 0.011042, 9.259988, 4726.841797, 0.005739, 12.289462, 4753.51709, 0.007206, 11.211708, 4800.179688, 0.006949, 7.611372, 4833.833008, 0.029261, 31.499735, 4860.925781, 0.005538, 12.256214, 4920.975586, 0.015601, 13.110128, 4969.325195, 0.01974, 22.133488, 4996.458496, 0.009814, 12.715055, 5068.683594, 0.019565, 10.34235, 5100.758789, 0.001601, 8.702231, 5143.203125, 0.004583, 9.190436, 5167.642578, 0.008115, 19.373137, 5199.188965, 0.012572, 13.402328, 5230.866211, 0.016068, 15.793361, 5253.659668, 0.005749, 12.470585, 5307.281738, 0.061084, 11.102155, 5354.105469, 0.008032, 12.079437, 5387.532227, 0.005429, 9.189812, 5467.122559, 0.029036, 11.844675, 5536.306152, 0.007521, 3.07982, 5623.006348, 0.0012, 2.329509, 5674.92627, 0.009533, 13.430355, 5712.288086, 0.020724, 12.957067, 5794.710938, 0.037081, 17.701586, 5825.773926, 0.002952, 9.249877, 5869.213379, 0.00965, 12.305394, 5947.438477, 0.009361, 26.726274, 5972.498047, 0.002906, 10.214966, 6000.84668, 0.006835, 12.09781, 6054.458496, 0.00592, 7.56093, 6104.217285, 0.001444, 7.594893, 6143.058594, 0.02658, 11.721963, 6187.234863, 0.022863, 10.278701, 6236.941406, 0.0169, 14.823872, 6367.675781, 0.026327, 5.716845, 6420.3125, 0.01216, 20.629, 6436.791504, 0.049995, 12.86622, 6478.527832, 0.004712, 8.483753, 6515.279297, 0.019742, 13.78986, 6555.366211, 0.013512, 7.00095, 6629.728027, 0.015299, 10.655776, 6661.943848, 0.024901, 9.615684, 6716.561035, 0.018519, 13.799402, 6768.859863, 0.023868, 17.840181, 6797.85498, 0.008476, 10.412954, 6822.789062, 0.029042, 23.332615, 6845.293945, 0.030312, 8.306258, 6896.644043, 0.013652, 7.569993, 6938.231934, 0.084412, 19.578588, 6967.564453, 0.005615, 7.10104, 7014.282715, 0.00599, 8.503743, 7082.245605, 0.028291, 17.084185, 7113.718262, 0.011389, 10.548963, 7175.534668, 0.07651, 19.354334, 7237.960449, 0.052796, 5.529315, 7288.383789, 0.038743, 10.721093, 7327.425293, 0.013491, 12.123083, 7392.466797, 0.010475, 6.185804, 7439.292969, 0.012426, 10.486562, 7484.132324, 0.007975, 14.194838, 7532.112305, 0.024188, 9.900469, 7559.995117, 0.017356, 15.969347, 7583.005371, 0.002278, 8.168511, 7621.227051, 0.051177, 10.357612, 7675.625488, 0.012348, 7.880048, 7718.318848, 0.082997, 9.665265, 7768.09375, 0.044714, 9.089231, 7866.246094, 0.037714, 11.244999, 7975.096191, 0.02465, 16.769886, 8008.290039, 0.003512, 11.301809, 8054.376953, 0.02851, 15.712791, 8131.470703, 0.005145, 14.255823, 8196.444336, 0.039637, 13.095774, 8263.201172, 0.012885, 15.592867, 8320.189453, 0.038973, 5.795486, 8425.97168, 0.016831, 13.125056, 8508.148438, 0.019838, 18.198301, 8555.425781, 0.032371, 11.912991, 8600.37793, 0.014346, 15.534657, 8641.293945, 0.011437, 13.154867, 8677.31543, 0.008361, 14.302682, 8718.099609, 0.025752, 22.959248, 8735.498047, 0.003341, 10.753563, 8834.407227, 0.01423, 10.653927, 8894.620117, 0.007981, 12.690207, 9000.369141, 0.010885, 14.904682, 9009.441406, 0.029643, 31.554056, 9016.367188, 0.013754, 10.436338, 9063.249023, 0.019886, 29.882038, 9111.505859, 0.009903, 12.081059, 9181.119141, 0.031718, 10.323723, 9290.020508, 0.030592, 17.262648, 9356.866211, 0.005468, 13.333854, 9385.0625, 0.007869, 13.777934, 9427.464844, 0.014679, 12.67435, 9533.833984, 0.019195, 12.402998, 9555.035156, 0.017667, 42.949352, 9595.8125, 0.01252, 15.22407, 9675.97168, 0.003317, 5.493668, 9703.47168, 0.082699, 19.531818, 9746.160156, 0.044748, 9.596179, 9934.03418, 0.013787, 12.389396, 9967.753906, 0.030794, 31.713562, 10010.232422, 0.001174, 9.822527, 10069.136719, 0.011201, 11.100213, 10121.320312, 0.008331, 6.801379, 10151.274414, 0.135549, 20.659302, 10219.950195, 0.022977, 12.603263, 10270.555664, 0.00446, 12.094231, 10303.712891, 0.015257, 15.60572, 10326.145508, 0.022716, 16.583464, 10411.529297, 0.002301, 8.135639, 10446.823242, 0.006971, 12.856168, 10494.898438, 0.015982, 21.47776, 10545.427734, 0.020092, 10.989441, 10642.398438, 0.008252, 9.814691, 10669.501953, 0.059187, 87.273811, 10699.820312, 0.017141, 15.94088, 10762.866211, 0.020657, 10.550482, 10851.293945, 0.003893, 7.626001, 10898.198242, 0.050019, 11.626268, 10941.967773, 0.012053, 14.770082, 10993.178711, 0.014239, 13.752702, 11024.305664, 0.042522, 33.06514, 11091.202148, 0.025797, 22.964674, 11112.117188, 0.012238, 12.506769, 11161.789062, 0.074425, 14.354939, 11240.016602, 0.011798, 11.22529, 11282.99707, 0.009061, 9.439848, 11381.226562, 0.0581, 10.470395, 11420.629883, 0.006048, 14.289713, 11465.327148, 0.076776, 10.060663, 11533.902344, 0.022993, 16.611111, 11578.356445, 0.011081, 14.945488, 11658.512695, 0.018726, 9.297049, 11705.725586, 0.243677, 12.735049, 11778.894531, 0.03118, 15.382238, 11804.798828, 0.005768, 14.040056, 11876.46875, 0.012919, 8.913629, 11939.18457, 0.008077, 10.736306, 11989.202148, 0.024708, 12.467771, 12070.099609, 0.008665, 12.075872, 12117.628906, 0.048532, 33.618904, 12134.692383, 0.014612, 13.183094, 12189.579102, 0.020154, 9.450928, 12254.257812, 0.023847, 44.785629, 12306.123047, 0.017087, 11.966009, 12384.223633, 0.020958, 16.038685, 12437.165039, 0.079117, 19.43079, 12494.418945, 0.029833, 17.205343, 12557.513672, 0.024137, 11.105699, 12605.850586, 0.037184, 32.503319, 12630.775391, 0.01062, 11.02167, 12684.541992, 0.009305, 10.805848, 12710.970703, 0.007961, 14.190801, 12738.698242, 0.003619, 10.430598, 12776.853516, 0.03154, 11.506668, 12845.34375, 0.024182, 16.726171, 12864.431641, 0.08572, 36.001457, 12931.726562, 0.013078, 20.854948, 12972.181641, 0.081721, 13.748844, 13047.02832, 0.008901, 11.311906, 13146.902344, 0.006385, 25.123852, 13181.916992, 0.007975, 8.63651, 13222.240234, 0.015159, 11.364572, 13283.649414, 0.021991, 30.303535, 13326.325195, 0.014047, 8.256082, 13396.750977, 0.053891, 6.342298, 13442.386719, 0.027359, 9.601302, 13519.675781, 0.002632, 9.070621, 13586.744141, 0.014082, 12.073231, 13633.902344, 0.017955, 29.454277, 13718.1875, 0.009347, 11.655385, 13736.987305, 0.010392, 14.798915, 13759.72168, 0.042852, 24.540642, 13823.197266, 0.007683, 12.998985, 13904.545898, 0.018251, 18.209873, 14023.987305, 0.011219, 13.846791, 14057.882812, 0.088334, 26.787031, 14082.725586, 0.007309, 13.930149, 14124.478516, 0.028535, 11.958311, 14151.667969, 0.021719, 16.481012, 14214.985352, 0.006524, 13.736654, 14241.104492, 0.004602, 17.611372, 14307.474609, 0.006106, 18.489662, 14319.80957, 0.034695, 12.97077, 14375.370117, 0.004932, 12.797596, 14425.648438, 0.005494, 16.367908, 14452.538086, 0.012147, 13.577014, 14492.540039, 0.006482, 18.675098, 14573.19043, 0.002008, 10.943073, 14610.858398, 0.002494, 12.021008, 14655.694336, 0.009725, 15.606602, 14686.227539, 0.032557, 13.296234, 14774.076172, 0.008843, 10.795302, 14805.753906, 0.061497, 34.610516, 14915.34668, 0.041733, 12.137941, 14975.555664, 0.002715, 15.972895, 14999.799805, 0.003813, 14.129453, 15050.759766, 0.002695, 16.286297, 15210.165039, 0.001526, 11.044909, 15301.886719, 0.014746, 28.6297, 15367.982422, 0.003563, 11.724488, 15401.211914, 0.010703, 12.788588, 15436.529297, 0.026544, 31.091507, 15509.863281, 0.010932, 10.03728, 15544.354492, 0.016726, 15.885019, 15571.401367, 0.021271, 8.151861, 15619.850586, 0.001391, 7.318706, 15662.808594, 0.028104, 17.06912, 15694.890625, 0.010947, 10.271992, 15760.87793, 0.005977, 16.390514, 15831.574219, 0.011034, 40.068321, 15867.616211, 0.003061, 11.986531, 15898.554688, 0.004974, 13.117564, 15930.488281, 0.011725, 8.563591, 16029.553711, 0.002853, 20.096447, 16061.513672, 0.001737, 10.076046, 16110.083008, 0.004387, 16.938896, 16143.467773, 0.009411, 6.643259, 16194.37207, 0.012239, 27.849096, 16316.696289, 0.005919, 9.830736, 16333.202148, 0.009819, 14.669505, 16359.532227, 0.001629, 10.996525, 16412.226562, 0.006722, 11.56152, 16456.240234, 0.003745, 13.88908, 16520.550781, 0.002583, 8.886253, 16605.089844, 0.005285, 18.041292, 16621.607422, 0.002082, 10.894436, 16658.458984, 0.003305, 13.322586, 16732.210938, 0.005339, 18.072689, 16775.076172, 0.014767, 41.851971, 16848.501953, 0.006568, 17.486336, 16900.714844, 0.000666, 8.431119, 16935.441406, 0.00566, 18.253922, 16974.886719, 0.000744, 6.793505, 17044.902344, 0.057533, 11.343658, 17109.128906, 0.001293, 13.973325, 17166.128906, 0.018994, 22.013903, 17225.630859, 0.004009, 18.167091, 17250.388672, 0.004192, 17.321438, 17302.990234, 0.005242, 17.261152, 17396.068359, 0.007444, 14.037629, 17460.992188, 0.001845, 10.854372, 17488.978516, 0.001461, 10.464606, 17512.240234, 0.014482, 41.732471, 17546.796875, 0.003997, 12.618584, 17684.005859, 0.011187, 27.472689, 17769.398438, 0.001196, 10.768435, 17829.251953, 0.000965, 10.324667, 17911.398438, 0.024203, 22.766489, 17943.755859, 0.002211, 15.815841, 18003.744141, 0.000408, 8.831966, 18052.166016, 0.007241, 25.65052, 18081.529297, 0.003749, 16.974554, 18152.603516, 0.001277, 13.132654, 18191.087891, 0.000693, 8.74348, 18228.996094, 0.005915, 36.251099, 18260.798828, 0.001837, 14.758869, 18311.191406, 0.000807, 9.447117, 18366.578125, 0.006165, 16.910858, 18462.910156, 0.007506, 19.130901, 18556.404297, 0.002637, 15.882476, 18597.185547, 0.002374, 17.023609, 18709.478516, 0.007117, 20.261885, 18852.078125, 0.002145, 11.346687, 18876.970703, 0.001572, 14.276194, 18967.830078, 0.00185, 10.41715, 19019.185547, 0.003021, 9.880721, 19075.3125, 0.002282, 8.916656, 19147.541016, 0.016474, 11.399654, 19275.472656, 0.000816, 12.213078, 19334.609375, 0.013928, 21.050457, 19392.748047, 0.004289, 17.393141, 19461.767578, 0.00768, 16.676584, 19541.787109, 0.002061, 16.322512, 19580.939453, 0.004006, 16.16073, 19641.544922, 0.004517, 23.673937, 19672.916016, 0.003334, 19.829435, 19782.689453, 0.003854, 23.009657, 19850.105469, 0.002603, 16.343809, 19930.953125, 0.002436, 21.088499, 20018.078125, 0.006606, 36.927597, 20075.337891, 0.002765, 11.777561, 20222.486328, 0.001693, 14.505228, 20244.814453, 0.003973, 37.275368, 20332.037109, 0.000612, 15.30557, 20367.701172, 0.001046, 15.492211, 20555.019531, 0.012125, 27.809759, 20590.587891, 0.000687, 15.664961, 20667.302734, 0.000561, 15.015406, 20834.134766, 0.003716, 23.350714, 20888.539062, 0.00189, 17.373709, 21074.480469, 0.001227, 18.215767, 21154.035156, 0.00327, 12.160823, 21180.623047, 0.000142, 9.180219, 21355.990234, 0.000441, 18.626459, 21502.546875, 0.001153, 26.239767, 21582.714844, 0.00037, 13.999396, 21738.583984, 0.001626, 49.135597, 21825.636719, 0.000415, 21.100039 ]
                            },
                            {
                                "key": "chakoa-8",
                                "value": [ 45.284706, 0.000143, 4.648251, 542.136902, 0.004226, 12.811975, 549.077454, 0.000219, 2.09487, 684.223022, 0.005874, 19.371822, 713.773926, 0.001398, 8.725307, 728.759521, 0.003241, 13.342192, 746.84491, 0.002217, 9.968077, 774.594666, 0.000514, 1.465093, 841.105652, 0.0012, 8.883173, 863.791565, 0.004629, 12.899978, 878.160767, 0.002275, 8.887296, 908.011902, 0.000563, 6.910716, 937.213501, 0.00423, 14.922428, 959.808838, 0.001676, 10.090592, 1101.841431, 0.001783, 9.988852, 1113.460693, 0.002775, 3.803231, 1153.773926, 0.002644, 8.550072, 1276.855835, 0.001131, 6.464266, 1315.135864, 0.001981, 1.127614, 1356.592285, 0.032264, 22.870823, 1386.613892, 0.004599, 11.896305, 1453.352417, 0.013087, 22.346619, 1489.134644, 0.004108, 13.120256, 1549.077393, 0.000367, 2.064646, 1556.69751, 0.010151, 13.66763, 1614.876587, 0.007757, 3.919213, 1653.994629, 0.021818, 17.240416, 1691.747192, 0.010591, 11.975394, 1773.248291, 0.022175, 12.915089, 1845.24231, 0.002456, 2.216051, 1870.897339, 0.018732, 1.013738, 1990.561279, 0.010804, 14.465019, 2030.727173, 0.004195, 8.537202, 2077.469238, 0.016621, 14.710607, 2090.74292, 0.00077, 3.327253, 2158.327881, 0.012218, 16.620468, 2201.684814, 0.019769, 16.723257, 2209.041016, 0.008915, 9.656974, 2255.946045, 0.014103, 4.297751, 2354.330566, 0.011172, 16.910898, 2389.133301, 0.009717, 17.675924, 2407.515381, 0.010522, 12.728288, 2482.551025, 0.004304, 11.853049, 2540.185303, 0.003544, 0.528741, 2619.418457, 0.00344, 0.911298, 2658.876709, 0.00926, 14.824242, 2709.947998, 0.001314, 9.223888, 2722.537109, 0.021594, 19.432203, 2736.107666, 0.013438, 14.801436, 2782.930664, 0.008906, 12.653861, 2869.355957, 0.001643, 8.212063, 2885.21167, 0.010297, 13.697964, 2972.920166, 0.002818, 10.956886, 3020.708008, 0.010194, 12.580392, 3077.28833, 0.00208, 10.315773, 3091.915039, 0.001462, 4.106157, 3105.27417, 0.001209, 4.830793, 3152.37915, 0.010431, 13.725281, 3185.990479, 0.000811, 4.150386, 3214.080322, 0.025114, 5.094871, 3314.570312, 0.000735, 1.77247, 3348.578369, 0.001496, 4.712549, 3383.774658, 0.013608, 14.287602, 3394.217285, 0.000417, 1.431661, 3445.104736, 0.012421, 14.094497, 3451.515137, 0.000535, 3.719506, 3574.558594, 0.00449, 13.069053, 3592.869873, 0.011928, 17.12097, 3741.071533, 0.002842, 2.184848, 3757.358154, 0.00181, 2.753353, 3900.432617, 0.010663, 2.741603, 3988.197021, 0.005067, 7.287115, 4047.863281, 0.006667, 13.83628, 4163.352051, 0.002197, 12.393256, 4467.770508, 0.000306, 1.848506, 4477.143555, 0.005587, 8.506144, 4565.608887, 0.00104, 1.049337, 4577.143555, 0.005894, 1.171574, 4630.25, 0.00526, 12.277132, 4641.398438, 0.001832, 3.90028, 4673.129883, 0.012738, 2.911086, 4866.659668, 0.009473, 8.686006, 4946.489746, 0.001898, 10.121342, 4969.688965, 0.003444, 11.347395, 5059.318359, 0.007085, 12.907278, 5221.433105, 0.003906, 3.196263, 5306.323242, 0.010865, 14.798161, 5346.543457, 0.003177, 10.24151, 5382.54834, 0.004678, 7.934136, 5414.538574, 0.018919, 4.560766, 5496.852539, 0.004779, 3.857381, 5538.023438, 0.001125, 1.099, 5581.771484, 0.003114, 3.885755, 5597.846191, 0.00359, 11.469184, 5604.17627, 0.002068, 1.190394, 5641.25, 0.014506, 3.436766, 5793.958008, 0.004674, 2.355998, 5898.82373, 0.002571, 11.35145, 5979.47168, 0.002627, 2.305313, 6093.140625, 0.001187, 1.859537, 6189.236328, 0.004047, 12.619159, 6235.207031, 0.010278, 19.102518, 6277.390137, 0.005472, 16.434652, 6348.383301, 0.010863, 17.672926, 6415.969727, 0.007004, 3.898895, 6460.683594, 0.000473, 3.271849, 6533.274902, 0.008755, 1.992941, 6587.177734, 0.001332, 1.163962, 6633.461914, 0.001396, 2.929227, 6657.030762, 0.007539, 13.256644, 6715.506348, 0.004919, 6.047691, 6799.522949, 0.008743, 2.78245, 6856.98584, 0.00578, 1.752505, 6896.735352, 0.00637, 11.322001, 7006.529785, 0.008272, 15.875874, 7051.149414, 0.007643, 13.067575, 7105.241211, 0.017691, 2.954758, 7177.538086, 0.003644, 2.600574, 7187.319824, 0.01962, 15.061462, 7338.050781, 0.019309, 20.364977, 7413.475586, 0.005463, 15.970238, 7468.05127, 0.006252, 17.497171, 7620.099609, 0.006348, 13.900837, 7631.666016, 0.006549, 14.220166, 7672.450195, 0.014408, 20.33004, 7724.388184, 0.009138, 4.022942, 7816.391602, 0.00831, 13.244552, 7860.897949, 0.00392, 1.739377, 7872.104492, 0.001527, 2.320345, 8056.647949, 0.006467, 2.531052, 8206.720703, 0.002554, 2.691458, 8246.832031, 0.013077, 7.078176, 8341.032227, 0.001798, 3.838071, 8389.003906, 0.012795, 12.755162, 8431.381836, 0.012515, 9.296518, 8504.609375, 0.021065, 19.288816, 8546.021484, 0.031175, 19.019533, 8573.524414, 0.00243, 5.304484, 8588.135742, 0.018708, 4.421684, 8773.643555, 0.024412, 9.298848, 8834.520508, 0.047847, 20.939632, 8871.3125, 0.004497, 5.953203, 8979.681641, 0.004706, 6.001046, 9065.981445, 0.008773, 13.359221, 9132.773438, 0.00912, 4.021645, 9254.333008, 0.001101, 3.355165, 9317.455078, 0.012617, 14.128385, 9400.208984, 0.006108, 14.616253, 9574.814453, 0.012463, 4.219312, 9695.445312, 0.011166, 4.192857, 9762.253906, 0.006655, 7.593153, 9833.154297, 0.004336, 7.719674, 9998.413086, 0.029551, 24.168913, 10057.43457, 0.013368, 9.940329, 10131.713867, 0.009951, 15.64806, 10194.716797, 0.005005, 11.245474, 10309.208008, 0.012287, 3.531924, 10379.40332, 0.00038, 3.348799, 10495.916992, 0.008702, 21.085833, 10540.077148, 0.002694, 15.749957, 10674.707031, 0.012227, 4.207199, 10765.459961, 0.00167, 4.515317, 10960.193359, 0.003889, 11.638303, 11031.472656, 0.001909, 10.134007, 11118.666016, 0.020631, 15.167692, 11139.900391, 0.00332, 5.633314, 11262.788086, 0.008457, 13.281667, 11506.430664, 0.045304, 15.872581, 11620.520508, 0.010804, 20.045721, 11770.648438, 0.011958, 20.649235, 11865.388672, 0.015759, 23.638222, 11911.380859, 0.003766, 14.205183, 12051.458008, 0.006118, 17.083292, 12215.991211, 0.015041, 21.575733, 12250.750977, 0.009639, 16.60421, 12294.880859, 0.003737, 5.757899, 12333.586914, 0.001595, 4.860542, 12392.736328, 0.00751, 17.701139, 12475.114258, 0.001614, 10.57715, 12612.957031, 0.008808, 13.367605, 12663.681641, 0.009062, 9.979589, 12779.774414, 0.015294, 23.649553, 12989.585938, 0.000659, 3.929107, 13065.291016, 0.000809, 2.87904, 13147.136719, 0.005656, 17.050404, 13213.104492, 0.004819, 12.09184, 13224.56543, 0.002361, 8.094495, 13359.984375, 0.006864, 18.594507, 13416.983398, 0.002442, 16.310165, 13541.532227, 0.003396, 12.686916, 13730.333984, 0.001861, 13.897467, 13928.813477, 0.00747, 19.404099, 14271.888672, 0.007814, 15.069477, 14348.558594, 0.002375, 10.397467, 14362.37207, 0.005696, 12.452383, 14493.114258, 0.005057, 17.427029, 14669.548828, 0.005547, 19.304703, 14762.117188, 0.009246, 19.79215, 14842.745117, 0.004135, 14.001753, 14940.392578, 0.001544, 9.685121, 15051.416016, 0.007973, 19.736378, 15183.354492, 0.002782, 16.839729, 15226.347656, 0.004297, 18.704706, 15284.774414, 0.003284, 18.09374, 15348.011719, 0.005399, 19.994417, 15445.304688, 0.002199, 16.759539, 15580.896484, 0.010808, 21.331434, 15696.729492, 0.002313, 13.390827, 15968.740234, 0.005451, 12.698311, 16112.444336, 0.002104, 15.317624, 16654.460938, 0.001714, 15.767853, 17105.259766, 0.001839, 11.717776, 17159.082031, 0.001779, 14.768615, 17782.042969, 0.000877, 8.75948, 18127.816406, 0.000659, 12.435854, 18471.585938, 0.001966, 15.391806, 20308.261719, 0.001209, 14.700139 ]
                            },
                            {
                                "key": "chakoa-9",
                                "value": [ 47.472248, 0.000106, 0.481048, 455.854034, 0.000711, 0.266132, 460.420685, 0.000174, 0.456452, 714.107727, 0.000148, 1.417553, 725.375244, 0.000277, 0.668863, 726.87262, 0.000804, 4.969252, 846.687378, 0.010295, 12.805262, 876.993591, 0.008951, 10.273029, 911.755554, 0.002348, 0.703204, 920.741821, 0.000472, 0.697073, 1093.657715, 0.021601, 14.042497, 1148.678589, 0.002812, 0.420057, 1158.558716, 0.000603, 0.785302, 1163.197632, 0.003482, 3.422469, 1165.962524, 0.000495, 0.739307, 1173.282349, 0.000347, 1.200467, 1178.965576, 0.000166, 0.595086, 1425.45105, 0.001186, 0.468003, 1448.190918, 0.000213, 0.987525, 1609.499023, 0.000789, 2.480171, 1715.698853, 0.000591, 0.357625, 1718.648804, 0.000301, 0.36951, 1860.818604, 0.004734, 3.618687, 1873.321045, 0.000224, 1.662639, 2177.989746, 0.00064, 4.920093, 2292.792236, 0.000697, 2.95014, 2299.223145, 0.000222, 1.093894, 2316.510742, 0.000736, 3.485476, 2397.612549, 0.000264, 0.544813, 2401.761719, 0.000453, 0.339593, 2407.227051, 0.000288, 0.259182, 2412.467529, 0.003149, 0.195969, 2747.327393, 0.00145, 7.948542, 2778.877441, 0.004569, 11.570901, 2868.25293, 0.000725, 0.969188, 2888.733643, 0.00019, 1.247269, 2958.081055, 0.002202, 8.780981, 3024.80835, 0.001463, 2.587944, 3032.759521, 0.018701, 5.407692, 3094.011963, 0.028414, 2.818379, 3126.440674, 0.010831, 2.480746, 3149.516113, 0.000747, 2.274292, 3157.539551, 0.00072, 2.456074, 3171.187744, 0.013898, 3.866256, 3195.342041, 0.009037, 0.58972, 3198.048096, 0.002519, 0.604391, 3211.484619, 0.009902, 1.435967, 3224.134033, 0.000675, 0.929899, 3248.346191, 0.023682, 5.050784, 3325.556641, 0.005639, 11.407306, 3386.686768, 0.002249, 3.144998, 3432.200928, 0.010443, 1.645562, 3561.127197, 0.008667, 2.396054, 3612.401123, 0.014642, 1.17618, 3648.254883, 0.002928, 6.067663, 3660.993408, 0.012811, 10.106496, 3745.458252, 0.004357, 0.895408, 3755.853516, 0.001961, 1.714554, 3760.747803, 0.001175, 2.733164, 3818.829834, 0.002159, 1.867859, 3833.644043, 0.000485, 3.652094, 3896.558838, 0.000208, 1.813486, 3924.887207, 0.001695, 2.965451, 3959.050537, 0.000773, 5.838697, 4094.061279, 0.000624, 0.684751, 4102.333008, 0.001513, 0.66044, 4130.720703, 0.000841, 0.558764, 4134.884766, 0.010598, 0.403601, 4354.114746, 0.013974, 0.643129, 4377.919922, 0.002545, 0.692074, 4458.999512, 0.013108, 5.573919, 4516.536133, 0.006024, 0.835752, 4532.094238, 0.003847, 0.647205, 4656.098633, 0.000374, 3.976375, 4778.052246, 0.00126, 8.528377, 4811.077148, 0.00193, 1.825248, 4834.670898, 0.001204, 1.645746, 4894.371094, 0.001893, 7.959314, 4929.053223, 0.001967, 3.060036, 5103.305176, 0.00247, 0.877055, 5110.627441, 0.00055, 0.733995, 5150.570312, 0.001036, 0.822481, 5156.399902, 0.000333, 0.758071, 5246.973145, 0.000254, 2.479257, 5356.087891, 0.00053, 0.816689, 5375.345703, 0.000857, 0.728492, 5470.964844, 0.003577, 4.010241, 5485.60791, 0.000759, 4.416367, 5501.660645, 0.00575, 11.626295, 5548.574707, 0.001767, 1.077227, 5555.620117, 0.016705, 4.417868, 5560.450684, 0.00047, 0.692827, 5582.381836, 0.002781, 6.600661, 5601.967773, 0.00092, 4.236578, 5626.941895, 0.012223, 6.371688, 5745.705566, 0.001272, 2.783251, 5764.668457, 0.000396, 4.223672, 5813.299316, 0.000545, 4.595291, 5841.102539, 0.000267, 2.551704, 5885.805664, 0.000945, 6.425437, 6048.637695, 0.000376, 5.581205, 6079.930176, 0.00016, 1.468674, 6100.305664, 0.000692, 1.435542, 6115.995605, 0.001531, 5.784812, 6207.383789, 0.003998, 1.519475, 6213.95459, 0.017298, 8.665991, 6222.34082, 0.011141, 0.935405, 6255.097168, 0.005626, 3.97743, 6261.774414, 0.003613, 1.376462, 6273.723145, 0.003257, 1.350137, 6280.77832, 0.000441, 1.081876, 6289.146973, 0.000234, 0.983326, 6292.273438, 0.001547, 2.130411, 6304.241211, 0.054776, 3.096788, 6344.741699, 0.013365, 4.695025, 6369.422852, 0.006086, 4.238128, 6380.739746, 0.001985, 2.866068, 6422.072266, 0.004343, 10.530381, 6496.616211, 0.000179, 0.614797, 6506.94873, 0.00302, 1.99534, 6547.445801, 0.00374, 0.768689, 6554.328125, 0.003254, 2.904479, 6575.605957, 0.002807, 0.977973, 6660.88916, 0.001011, 5.259126, 6682.695312, 0.000693, 4.927583, 6697.836914, 0.001855, 7.872988, 6748.112305, 0.002773, 6.536355, 6754.38623, 0.000322, 1.008125, 6766.203125, 0.00447, 7.140809, 6780.066895, 0.000713, 1.564191, 6796.156738, 0.004744, 2.228221, 6932.880371, 0.000801, 2.8855, 6943.898438, 0.000391, 1.21797, 6976.191406, 0.001198, 8.496821, 7030.894043, 0.000149, 1.421667, 7066.219727, 0.0011, 8.611935, 7238.945312, 0.000254, 5.034044, 7297.657715, 0.000543, 5.849113, 7407.73584, 0.001576, 9.31241, 7436.740723, 0.00018, 0.923019, 7448.87793, 0.000472, 1.544351, 7503.089844, 0.000971, 2.611875, 7520.82666, 0.001136, 5.407264, 7569.267578, 0.000338, 3.934891, 7847.760254, 0.008151, 5.113633, 7924.263672, 0.000766, 3.76646, 7940.782227, 0.000297, 1.902497, 7952.738281, 0.002087, 1.854889, 7966.602539, 0.000852, 1.993487, 7979.397949, 0.004416, 5.491684, 7989.071289, 0.0003, 1.860793, 7997.634766, 0.000666, 3.642265, 8024.86377, 0.001965, 8.281172, 8133.945801, 0.001518, 5.51131, 8176.949219, 0.005494, 9.40577, 8189.317871, 0.000241, 1.492144, 8207.589844, 0.013572, 2.566488, 8220.337891, 0.000952, 1.59918, 8273.25293, 0.000188, 1.571066, 8311.963867, 0.002065, 3.091073, 8364.036133, 0.000314, 1.13488, 8477.789062, 0.000802, 5.205229, 8574.49707, 0.001437, 5.346452, 8593.97168, 0.008382, 5.212142, 8625.978516, 0.000637, 3.225112, 8676.546875, 0.000294, 3.83509, 8722.576172, 0.000569, 1.635914, 8772.626953, 0.006942, 2.396525, 8840.467773, 0.002252, 1.883888, 8841.332031, 0.008033, 7.882665, 8962.866211, 0.006019, 8.293545, 8973.47168, 0.000652, 2.620246, 9032.061523, 0.002061, 1.583707, 9032.503906, 0.00745, 3.905281, 9064.510742, 0.001173, 1.635777, 9139.963867, 0.008792, 12.966722, 9222.683594, 0.00124, 3.431848, 9293.279297, 0.00188, 1.815228, 9404.196289, 0.000763, 2.45934, 9421.563477, 0.002133, 1.863176, 9458.693359, 0.001561, 1.744573, 9488.037109, 0.009047, 2.41235, 9558.611328, 0.024706, 11.718203, 9684.324219, 0.000576, 4.591373, 9761.594727, 0.017314, 8.66716, 9773.305664, 0.019461, 7.58618, 9840.44043, 0.008697, 13.355869, 9917.241211, 0.009078, 2.41363, 10078.194336, 0.000564, 4.686684, 10175.521484, 0.000411, 1.433087, 10181.34082, 0.002856, 6.573815, 10246.217773, 0.006753, 1.599984, 10265.967773, 0.000168, 0.897698, 10324.022461, 0.002601, 10.228366, 10622.672852, 0.009243, 10.736918, 10640.572266, 0.001418, 3.44183, 10651.802734, 0.008624, 9.404944, 10685.37793, 0.006689, 10.775586, 10932.345703, 0.002055, 7.791174, 10963.929688, 0.000267, 3.294707, 11000.976562, 0.007448, 12.831106, 11039.737305, 0.010825, 13.830167, 11090.170898, 0.001849, 8.858335, 11182.255859, 0.007275, 9.52963, 11342.876953, 0.001259, 7.560661, 11505.90918, 0.003801, 8.353043, 11521.946289, 0.000478, 3.066189, 11543.21875, 0.000433, 4.185837, 11643.983398, 0.000242, 1.729469, 11655.668945, 0.002894, 9.947067, 11687.086914, 0.000647, 2.407497, 11698.839844, 0.003128, 1.360255, 11771.088867, 0.025736, 1.874251, 11945.955078, 0.000435, 4.25225, 11960.825195, 0.000319, 3.470139, 12037.19043, 0.015439, 6.902385, 12337.258789, 0.000671, 6.632308, 12419.194336, 0.000446, 5.042097, 12448.28125, 0.001512, 5.845356, 12485.175781, 0.000697, 2.606599, 12730.491211, 0.000709, 7.574874, 12798.651367, 0.000252, 4.313389, 12851.962891, 0.000242, 3.033363, 13054.06543, 0.003426, 3.953753, 13076.271484, 0.001709, 5.924302, 13151.362305, 0.000172, 1.91924, 13284.880859, 0.000527, 4.436139, 13318.713867, 0.010351, 5.400834, 13341.495117, 0.005324, 7.870902, 13360.168945, 0.008791, 10.8482, 13397.90332, 0.006232, 9.088522, 13456.231445, 0.005603, 11.808209, 13591.575195, 0.001173, 5.16569, 13606.604492, 0.000391, 3.40956, 13632.748047, 0.005391, 12.027052, 13674.357422, 0.004763, 11.607954, 13784.199219, 0.001175, 6.219774, 13884.455078, 0.000374, 4.824337, 13996.691406, 0.000337, 4.060505, 14569.445312, 0.000433, 6.183053, 14873.488281, 0.00086, 7.644409, 14901.878906, 0.001286, 6.632827, 14998.726562, 0.000427, 4.167984, 15056.526367, 0.006102, 6.44432, 15078.536133, 0.004056, 3.999495, 15288.03125, 0.000585, 4.568175, 15400.798828, 0.000488, 4.336751, 15629.432617, 0.000664, 6.403711, 16348.099609, 0.003051, 2.640626, 16395.591797, 0.000281, 3.483424, 16805.451172, 0.001339, 4.169295, 16849.988281, 0.004838, 9.000317, 19274.210938, 0.000678, 7.471203 ]
                            },
                            {
                                "key": "dhalki-2",
                                "value": [ 16.749903, 0.008856, 3.595107, 23.396839, 0.002868, 3.712571, 39.423965, 0.006717, 4.434454, 47.483479, 0.00159, 4.095917, 71.760223, 0.004481, 3.842149, 97.557854, 0.001004, 3.507088, 128.712891, 0.012778, 5.658045, 147.575073, 0.096309, 2.334496, 165.668472, 0.000373, 3.559479, 188.95343, 0.000384, 3.590404, 274.414642, 0.002712, 14.411265, 295.35202, 0.001684, 7.932993, 359.694183, 0.060888, 17.335426, 468.019104, 0.00155, 2.868606, 507.360107, 0.416251, 7.542068, 644.004272, 0.000934, 7.111854, 679.843323, 0.108145, 20.262138, 757.305969, 0.015051, 21.3752, 910.978821, 0.112232, 3.035167, 1005.994019, 0.01866, 8.580942, 1110.76709, 0.005099, 17.996889, 1169.856812, 0.026822, 8.376196, 1216.524902, 0.005509, 17.280512, 1302.67627, 0.050402, 9.546057, 1349.251709, 0.051696, 5.126431, 1416.651489, 0.015598, 12.586246, 1530.207275, 0.098023, 22.953358, 1659.629639, 0.020429, 9.08068, 1760.567993, 0.028622, 10.001882, 1817.040771, 0.00718, 10.300303, 1895.0448, 0.113332, 11.873438, 1971.223877, 0.002881, 8.001209, 2111.462646, 0.022345, 11.567691, 2164.165527, 0.075692, 11.311871, 2303.625488, 0.017256, 19.698099, 2363.64209, 0.010139, 15.729063, 2408.417969, 0.003909, 14.746313, 2507.247559, 0.001603, 12.876814, 2567.418701, 0.009698, 18.306181, 2608.830078, 0.013701, 17.746946, 2733.032959, 0.007276, 7.941843, 2782.696045, 0.008686, 17.764444, 2959.424316, 0.029386, 13.169981, 3026.289307, 0.006347, 18.598663, 3176.784668, 0.032139, 32.705208, 3296.119873, 0.019194, 35.379738, 3402.82251, 0.00998, 14.619537, 3449.62207, 0.001053, 11.970657, 3558.136475, 0.030954, 15.933627, 3622.02832, 0.001993, 13.610276, 3810.249756, 0.013142, 15.083165, 3952.578125, 0.003671, 18.787552, 4044.883789, 0.0156, 20.434689, 4139.117188, 0.00157, 12.503111, 4191.355957, 0.013544, 27.421305, 4389.953125, 0.011511, 35.595501, 4545.353027, 0.001478, 11.398958, 4587.0625, 0.011216, 29.000872, 4771.396973, 0.005808, 26.447392, 4795.685547, 0.001323, 13.337311, 4993.154785, 0.013468, 28.026146, 5092.65332, 0.005342, 23.118544, 5245.174805, 0.002612, 20.024946, 5325.101562, 0.004403, 31.701591, 5483.120117, 0.003235, 14.982215, 5663.22168, 0.005728, 23.289463, 5877.911133, 0.00291, 22.732224, 5973.162109, 0.001162, 24.195383, 6021.402832, 0.003365, 24.016699, 6098.637207, 0.002841, 27.543291, 6226.006836, 0.003177, 22.754074, 6374.722168, 0.001559, 25.853371, 6545.708496, 0.003415, 30.268721, 6691.59668, 0.004388, 28.837706, 6847.724609, 0.002018, 28.052467, 6999.979004, 0.000873, 26.126293, 7177.145996, 0.00317, 28.011942, 7329.919922, 0.00153, 25.434582, 7634.204102, 0.003789, 30.854523, 7776.357422, 0.002707, 25.842817, 7956.076172, 0.001243, 24.576674, 8194.602539, 0.002366, 29.133642, 8640.193359, 0.001874, 38.161903, 9717.698242, 0.000758, 21.78957, 9938.561523, 0.00225, 27.918207, 10203.619141, 0.001034, 23.539228, 10359.620117, 0.002107, 28.276423, 10642.505859, 0.001107, 23.925232, 10894.285156, 0.000928, 23.518648, 11061.80957, 0.000515, 19.61648, 11492.289062, 0.001064, 24.410503, 11660.022461, 0.001147, 32.550343, 12326.174805, 0.00096, 26.490652, 12456.204102, 0.000454, 27.18071, 12751.233398, 0.001102, 31.430296, 14834.546875, 0.000198, 14.229435, 15094.551758, 0.000839, 33.597935, 15252.338867, 0.000458, 21.916559, 15540.227539, 0.000594, 29.715675, 15955.304688, 0.000983, 29.275486, 16373.736328, 0.000519, 24.503386, 16617.826172, 0.000452, 27.143513, 17382.181641, 0.000385, 24.387959, 17692.527344, 0.000351, 20.434427, 17939.867188, 0.00041, 26.660845 ]
                            },
                            {
                                "key": "duggi-4",
                                "value": [ 47.710678, 0.000365, 0.201282, 145.408707, 0.000427, 5.355247, 161.372879, 0.0056, 13.24537, 226.989105, 0.00035, 1.729665, 264.5466, 0.137312, 4.295018, 344.076965, 0.000873, 9.575496, 470.450012, 0.002762, 8.347131, 528.444336, 0.005191, 8.905778, 656.875305, 0.000769, 9.453683, 791.896423, 0.021941, 12.227877, 1034.529297, 0.015376, 26.697153, 1073.902954, 0.001019, 16.985569, 1148.772339, 0.001794, 20.275822, 1316.268677, 0.00116, 18.413937, 1468.597412, 0.008319, 14.93936, 1597.743652, 0.000324, 11.715676, 1699.887573, 0.000605, 14.597315, 1917.829956, 0.000391, 13.018236, 1956.346069, 0.000696, 14.679988, 2019.594238, 0.000674, 28.762947, 2228.485352, 0.003545, 21.001078, 2462.459473, 0.000876, 10.877804, 2757.626953, 0.002831, 49.865227, 2912.368164, 0.001039, 24.517756, 3024.29248, 0.000704, 23.808916, 3195.704834, 0.001334, 17.249323, 3340.864014, 0.000347, 9.91907, 4039.223877, 0.00173, 18.216921, 4186.057617, 0.00019, 19.033293, 4431.739746, 0.000553, 15.593323, 4587.918945, 0.000562, 23.716822, 4671.371582, 0.000362, 19.674547, 4802.828613, 0.000977, 25.406458, 5386.939941, 0.000304, 20.26626, 5529.479004, 0.000774, 24.242617, 5649.76416, 0.000208, 13.487389, 5747.239746, 0.000235, 20.680613, 5793.967773, 0.000208, 16.889141, 6147.120117, 0.000384, 24.416492, 6241.890137, 0.000595, 36.215961, 6325.739258, 0.000364, 23.932579, 6875.459961, 0.000597, 29.742363, 7188.039551, 0.000227, 27.853075, 7238.518555, 0.000228, 19.577829, 7650.924316, 0.000196, 24.543118, 7876.542969, 0.000281, 22.602217, 10415.224609, 0.000214, 30.057121 ]
                            },
                            {
                                "key": "hand-dhal-2",
                                "value": [ 99.354782, 0.014051, 3.32383, 146.998566, 0.00414, 7.629105, 215.892685, 0.011324, 8.210938, 257.185333, 0.140944, 10.463151, 430.065796, 0.034481, 3.534198, 611.472839, 0.024646, 1.623378, 662.298096, 0.102166, 10.618418, 744.518616, 0.004421, 4.882168, 761.903809, 0.002297, 4.15756, 781.440491, 0.058329, 1.595709, 787.482727, 0.006848, 1.525275, 832.948669, 0.01028, 5.699246, 861.682678, 0.005822, 7.793842, 897.84729, 0.078911, 12.039416, 948.765137, 0.005426, 1.973375, 955.622437, 0.013308, 1.735707, 1035.3927, 0.017664, 4.063222, 1043.742676, 0.00872, 3.466819, 1076.974365, 0.011175, 5.268063, 1113.449463, 0.0369, 2.41766, 1123.132568, 0.001948, 2.028409, 1216.862183, 0.005521, 3.112819, 1227.518188, 0.006029, 3.391944, 1279.920654, 0.023269, 3.070221, 1399.789429, 0.019227, 11.591305, 1450.537476, 0.010845, 6.403794, 1462.742065, 0.009459, 20.760529, 1484.458984, 0.01998, 7.522233, 1513.656616, 0.051006, 10.676353, 1569.838379, 0.015866, 6.777051, 1575.36853, 0.016566, 6.976627, 1611.753662, 0.005544, 3.562811, 1649.455811, 0.007045, 6.561396, 1685.473267, 0.009069, 8.621158, 1735.394531, 0.000959, 2.684673, 1753.522705, 0.043854, 9.367874, 1782.512329, 0.006308, 5.612075, 1841.57019, 0.008805, 7.229816, 1898.731689, 0.003234, 5.656052, 1910.101807, 0.005783, 6.343703, 1927.230957, 0.008531, 10.264826, 1955.745117, 0.002228, 6.007855, 1988.967041, 0.011567, 8.21884, 2028.002808, 0.003502, 6.726543, 2072.902832, 0.023356, 11.18486, 2115.55542, 0.064791, 8.904558, 2134.180908, 0.044004, 5.736327, 2175.914307, 0.002008, 5.750727, 2210.405029, 0.003766, 5.568525, 2277.342529, 0.023011, 8.677633, 2298.043945, 0.01517, 8.969017, 2354.028809, 0.003165, 7.600508, 2420.217773, 0.027342, 9.129604, 2479.356445, 0.00848, 9.905236, 2535.978516, 0.004393, 9.181461, 2548.310059, 0.001711, 5.67808, 2614.207275, 0.020567, 8.77802, 2662.387939, 0.009223, 9.274858, 2743.742432, 0.005511, 6.469339, 2807.494629, 0.00581, 7.161467, 2830.541748, 0.003983, 5.421157, 2884.12793, 0.019128, 8.515053, 2925.998047, 0.009285, 11.701273, 2955.165527, 0.003879, 8.946746, 2976.431396, 0.008168, 10.193888, 2988.205322, 0.003275, 7.864023, 3082.806396, 0.002875, 7.565955, 3096.42627, 0.006467, 19.525282, 3119.341309, 0.002305, 7.800264, 3133.23584, 0.005526, 10.101897, 3191.444092, 0.000298, 2.878097, 3232.692383, 0.02315, 7.147636, 3301.217529, 0.017069, 22.958195, 3351.342041, 0.000158, 2.255955, 3409.727295, 0.000423, 3.646057, 3445.77832, 0.013332, 10.993625, 3544.167969, 0.010061, 8.281386, 3593.736084, 0.002162, 8.144702, 3644.562256, 0.0033, 7.710147, 3693.173584, 0.001752, 7.754323, 3706.043945, 0.004306, 11.63836, 3772.450439, 0.000824, 6.89854, 3790.361328, 0.004306, 11.274489, 3941.717773, 0.007839, 6.095855, 4020.586426, 0.001199, 14.052355, 4050.105957, 0.000527, 4.543797, 4114.947266, 0.005092, 9.422449, 4145.526855, 0.000408, 3.811945, 4159.106934, 0.002972, 14.857472, 4234.586914, 0.006726, 11.558256, 4275.256836, 0.001248, 11.41425, 4300.598145, 0.002525, 16.471003, 4376.730957, 0.009605, 14.303677, 4556.303223, 0.000971, 6.718208, 4623.558105, 0.001368, 7.277385, 4699.138672, 0.004336, 18.226994, 4725.30957, 0.003971, 13.255784, 4807.603516, 0.001561, 9.578665, 4871.299316, 0.003247, 9.460782, 4958.434082, 0.000618, 6.291269, 4975.864258, 0.002339, 16.22191, 5025.937012, 0.00203, 11.4632, 5076.088867, 0.00074, 6.274442, 5117.189453, 0.000565, 11.604956, 5163.808594, 0.001626, 11.905238, 5211.03125, 0.000771, 8.821332, 5276.990234, 0.000296, 4.578676, 5311.878418, 0.002273, 8.396923, 5363.818848, 0.000455, 5.003028, 5436.083984, 0.001696, 11.244499, 5512.018066, 0.000551, 7.162288, 5568.091797, 0.002885, 16.903614, 5600.897461, 0.001482, 9.887753, 5672.395508, 0.000524, 5.710794, 5695.939941, 0.004142, 6.394663, 5750.538086, 0.000229, 4.515084, 5787.503906, 0.001149, 8.625018, 5941.241211, 0.000606, 9.194464, 5967.486816, 0.00138, 14.509303, 6003.234863, 0.000707, 9.187605, 6165.502441, 0.001557, 10.889258, 6264.018555, 0.000851, 12.936226, 6289.320312, 0.000774, 10.596263, 6349.252441, 0.001039, 10.119479, 6428.273438, 0.000425, 7.724186, 6487.182617, 0.000303, 9.58784, 6579.84082, 0.000347, 7.456074, 6677.726562, 0.000247, 8.917043, 6805.450195, 0.000711, 10.480739, 7067.85498, 0.000369, 13.144129, 7127.867676, 0.00054, 9.309573, 7163.199219, 0.000854, 12.950459, 7336.149414, 0.000288, 10.409868, 7433.694336, 0.000198, 8.750637, 7472.12207, 0.000676, 12.186153, 7506.769531, 0.000911, 20.482365, 7616.671875, 0.000285, 8.906881, 7713.398438, 0.000422, 11.149995, 7867.48877, 0.000164, 7.586706, 7926.736816, 0.000372, 9.903523, 8081.581055, 0.001331, 19.532711, 8267.834961, 0.000529, 11.091802, 8322.231445, 0.000171, 7.727598, 8399.225586, 0.000159, 7.489288, 8489.985352, 0.000414, 10.600045, 8663.938477, 0.000398, 10.46567, 8852.498047, 0.000292, 11.614881, 9131.140625, 0.000441, 14.500277, 9344.382812, 0.000991, 20.225262, 9445.042969, 0.000295, 11.013164, 9588.463867, 0.000244, 9.182508, 9709.723633, 0.000175, 7.8145 ]
                            },
                            {
                                "key": "khol-5",
                                "value": [ 77.233894, 0.000587, 1.157778, 94.271507, 0.000223, 0.932378, 113.279213, 0.205102, 0.830976, 181.582535, 0.00189, 0.665249, 187.916641, 0.02245, 0.565421, 255.45636, 0.003176, 1.345451, 269.256439, 0.010275, 1.636979, 337.906433, 0.002923, 1.672468, 352.650391, 0.00171, 2.270463, 394.257355, 0.006485, 1.171542, 421.689575, 0.001376, 3.309921, 455.758087, 0.004436, 4.069703, 494.864197, 0.000293, 2.726664, 548.053223, 0.005935, 9.232844, 624.751587, 0.004442, 3.258722, 652.069519, 0.000359, 4.459059, 750.874451, 0.008442, 3.62999, 873.0979, 0.000801, 3.398121, 929.977783, 0.001452, 7.023459, 981.391724, 0.001996, 14.06698, 1010.746887, 0.000832, 6.512985, 1105.008667, 0.000776, 8.92424, 1201.976929, 0.003017, 15.188628, 1216.973145, 0.00034, 3.840259, 1230.226562, 0.001137, 6.425193, 1332.782349, 0.000161, 3.327841, 1400.470337, 0.000453, 7.474722, 1458.531616, 0.000479, 4.660159, 1501.627441, 0.000458, 7.743718, 1756.226562, 0.000197, 7.293609, 1841.455933, 0.000538, 13.866885, 1889.764526, 0.000167, 4.856386, 1979.49646, 0.000287, 6.154695, 2032.872314, 0.000409, 6.976002, 2125.309326, 0.000556, 5.113563, 2226.60376, 0.000214, 10.651149, 2336.351807, 0.000239, 7.848037, 2573.282471, 0.000314, 5.580267, 3000.634521, 0.000241, 10.192198 ]
                            },
                            {
                                "key": "madal-1",
                                "value": [ 102.180984, 0.005888, 8.740644, 159.361023, 0.004022, 11.978274, 219.694565, 0.135529, 2.102256, 324.282196, 0.000294, 3.419619, 331.377502, 0.00021, 1.688668, 349.848389, 0.003777, 8.084833, 447.493408, 0.001482, 6.70275, 546.760925, 0.023451, 18.152502, 562.933228, 0.019141, 7.37114, 672.171387, 0.06737, 12.340746, 843.051758, 0.00425, 13.815202, 919.328369, 0.0003, 4.344866, 979.217102, 0.005199, 5.735648, 1025.129272, 0.020074, 16.409691, 1095.815796, 0.00028, 2.134175, 1102.772095, 0.001121, 4.216612, 1117.198242, 0.002908, 7.698493, 1164.980713, 0.031625, 18.502066, 1247.060303, 0.000544, 5.223957, 1516.129883, 0.006949, 18.597878, 1561.210938, 0.000716, 7.409773, 1595.513306, 0.01, 13.652895, 1735.839844, 0.003239, 16.307903, 1785.763672, 0.001021, 7.556001, 1835.032349, 0.00552, 14.55523, 1930.338257, 0.002902, 12.956558, 2066.731689, 0.000814, 13.033222, 2193.197266, 0.001551, 14.873931, 2302.69873, 0.000983, 14.313198, 2343.412109, 0.000247, 6.486492, 2462.73999, 0.004406, 8.312331, 2527.720703, 0.000625, 12.169673, 2756.758301, 0.000255, 13.223938, 2881.30249, 0.001162, 21.082792, 2992.372314, 0.000676, 15.881979 ]
                            },
                            {
                                "key": "manjeera-1",
                                "value": [ 47.383156, 0.000343, 0.014847, 2623.441895, 0.002109, 0.317738, 2643.795898, 0.005472, 0.406715, 2656.411377, 0.009627, 0.32805, 2669.240967, 0.015905, 0.369502, 5029.195801, 0.010684, 0.453273, 5065.716309, 0.005549, 0.390095, 5116.422852, 0.000951, 0.495426, 5155.723633, 0.005324, 0.404806, 5313.741699, 0.00017, 0.950746, 7722.153809, 0.000164, 0.819967, 8851.587891, 0.028551, 0.982327, 8864.722656, 0.00521, 1.090558, 8882.736328, 0.021548, 4.525291, 8883.920898, 0.00889, 1.324397, 8971.478516, 0.03357, 1.441152, 8971.53125, 0.030445, 1.098054, 8971.608398, 0.044105, 2.488505, 8971.770508, 0.047183, 5.016875, 9044.131836, 0.03176, 1.430721, 9056.348633, 0.001377, 1.400721, 9056.369141, 0.003238, 0.695115, 9074.436523, 0.016246, 2.175147, 9075.333008, 0.003765, 0.82216, 10232.790039, 0.00023, 0.881203, 13788.988281, 0.001666, 4.511387, 13812.228516, 0.008259, 4.327326, 13912.80957, 0.002535, 1.191887, 13980.533203, 0.00022, 1.776855, 14039.255859, 0.00075, 0.941578, 14073.667969, 0.00049, 1.159219, 14087.993164, 0.000497, 1.967452, 14199.428711, 0.000221, 1.960751 ]
                            },
                            {
                                "key": "mirdangam-1",
                                "value": [ 27.753805, 0.000429, 2.016636, 44.53294, 0.001364, 3.720227, 49.029198, 0.000339, 1.318356, 73.950752, 0.001911, 0.588831, 150.283752, 0.202242, 10.985526, 154.880585, 0.011958, 1.389874, 285.230713, 0.025315, 0.349647, 426.760284, 0.001582, 0.580767, 429.790131, 0.01458, 3.578659, 569.695496, 0.00274, 0.9552, 572.996033, 0.023342, 1.188336, 710.531433, 0.000974, 1.159451, 726.188049, 0.044241, 4.795606, 856.027405, 0.001804, 1.795459, 872.288147, 0.009053, 4.815322, 878.71698, 0.019058, 7.438234, 1144.847046, 0.004938, 3.965686, 1292.241455, 0.010328, 6.795723, 1443.61377, 0.010215, 7.513318, 1580.606567, 0.000504, 2.167306, 1611.079224, 0.000819, 6.130874, 1690.780151, 0.00032, 3.569838, 1717.821289, 0.001329, 4.645543 ]
                            },
                            {
                                "key": "mirdangam-4",
                                "value": [ 74.019875, 0.003863, 0.565902, 154.536255, 0.120962, 0.455991, 285.171448, 0.013673, 0.390297, 308.587769, 0.000194, 1.165676, 414.650421, 0.000677, 1.27134, 425.974792, 0.003378, 0.721002, 432.267426, 0.017791, 2.150758, 438.800659, 0.000409, 0.734026, 463.449219, 0.000372, 1.477, 574.706604, 0.006509, 1.374957, 594.805786, 0.000299, 1.764988, 696.969177, 0.000905, 1.636912, 722.408569, 0.014702, 1.253312, 864.816528, 0.001511, 1.31025, 872.458191, 0.018454, 7.71032, 906.523926, 0.000682, 6.997122, 994.464783, 0.000709, 1.45588, 1005.380066, 0.001656, 1.947074, 1019.051025, 0.021498, 2.018328, 1131.933594, 0.000628, 5.724643, 1144.076782, 0.000546, 2.8923, 1160.277832, 0.000503, 2.884977, 1286.335815, 0.001009, 4.125067, 1447.150757, 0.00034, 2.633157 ]
                            },
                            {
                                "key": "mirdangam-15",
                                "value": [ 47.506199, 0.00084, 0.447003, 49.663631, 0.000712, 3.857131, 221.159821, 0.137091, 2.151609, 330.803833, 0.124017, 1.952192, 526.625916, 0.001842, 5.171381, 605.695129, 0.0114, 4.12941, 785.78241, 0.008451, 9.253022, 854.261108, 0.003049, 6.697486, 882.085205, 0.000541, 4.36461, 937.275818, 0.045537, 11.697216, 985.488525, 0.003372, 5.433744, 1104.592651, 0.002212, 5.006306, 1226.706543, 0.000562, 4.428457, 1459.084961, 0.000864, 6.474723, 1512.284058, 0.001388, 7.043409, 1542.630493, 0.000802, 4.101689, 1984.036621, 0.000336, 3.829147, 2110.735596, 0.00023, 3.318935, 2300.335938, 0.000144, 2.238076, 2956.948486, 0.000225, 3.103461 ]
                            },
                            {
                                "key": "mirdangam-low-1",
                                "value": [ 21.506666, 0.002662, 8.812161, 48.518902, 0.000178, 0.629431, 73.890968, 0.222217, 0.626811, 124.727058, 0.018292, 3.963966, 148.635635, 0.03171, 1.482579, 154.245987, 0.000133, 0.19828, 198.07428, 0.002358, 4.667153, 225.401428, 0.017124, 4.542251, 279.250946, 0.003477, 7.03267, 285.442902, 0.0006, 2.482325, 352.396118, 0.01715, 13.008963, 375.350189, 0.002195, 3.206257, 426.156342, 0.00067, 0.740872, 430.344421, 0.012083, 1.912982, 453.849457, 0.000371, 2.049632, 502.729126, 0.000604, 4.743661, 525.811707, 0.000745, 2.504162, 582.194214, 0.000295, 3.815285, 600.914856, 0.000202, 2.490619, 682.240234, 0.000212, 3.380745, 725.815308, 0.000632, 2.677784, 751.541687, 0.000239, 1.787781, 787.400391, 0.000172, 3.112981, 838.712769, 0.000186, 3.215594, 922.867004, 0.002771, 6.876287, 949.249878, 0.000562, 3.368649, 997.02478, 0.000603, 4.230525, 1013.217163, 0.002016, 6.825799, 1070.760132, 0.000268, 3.68856, 1147.733154, 0.00032, 4.859845, 1200.470093, 0.000254, 2.532682, 1220.686401, 0.000246, 3.576387, 1368.531128, 0.001094, 5.278966, 1405.707031, 0.000265, 4.883171, 1446.519531, 0.000454, 4.376726, 1494.487427, 0.002163, 8.826315, 1564.51709, 0.001543, 8.753761, 1577.541992, 0.000277, 3.655997, 2045.037354, 0.000231, 5.095481, 2342.380371, 0.000595, 5.045687, 2920.500488, 0.000521, 6.530586, 3050.98999, 0.000272, 5.810091, 3168.836182, 0.000269, 5.17223, 3450.472168, 0.000315, 4.915259 ]
                            },
                            {
                                "key": "stick-dhal-1",
                                "value": [ 91.169525, 0.002113, 2.332864, 145.606766, 0.001002, 1.864412, 209.790268, 0.010989, 8.810391, 261.429352, 0.109042, 7.655666, 347.471497, 0.022206, 19.348892, 435.097687, 0.132413, 3.43609, 515.866455, 0.000261, 3.266406, 611.359314, 0.037124, 1.704398, 661.080994, 0.020911, 9.060104, 744.099976, 0.035031, 4.909913, 781.42926, 0.010826, 1.719901, 787.334839, 0.056698, 1.71104, 842.458557, 0.097552, 7.955799, 948.515076, 0.001954, 2.094799, 955.815979, 0.018225, 1.738865, 1035.543823, 0.029396, 3.925828, 1077.098022, 0.043699, 5.133548, 1113.259033, 0.014617, 2.400572, 1123.175049, 0.001195, 1.975721, 1171.806641, 0.014966, 12.479768, 1216.951172, 0.005076, 3.024278, 1227.519897, 0.028246, 3.47217, 1279.845093, 0.012635, 3.024186, 1300.148682, 0.05576, 24.291813, 1396.37085, 0.00966, 3.844065, 1449.345825, 0.021187, 3.834547, 1484.254761, 0.01857, 7.998448, 1512.898804, 0.100485, 9.856271, 1571.494263, 0.01213, 4.725203, 1612.203857, 0.001723, 3.58434, 1665.464111, 0.001168, 6.427122, 1687.178955, 0.017629, 6.846935, 1736.518188, 0.004053, 4.705115, 1750.200806, 0.089881, 8.806572, 1793.692627, 0.019824, 4.654102, 1842.912109, 0.004827, 6.965744, 1900.234619, 0.004239, 5.211859, 1907.383911, 0.016245, 6.233525, 1960.901001, 0.003526, 6.978062, 1990.74646, 0.041128, 7.567612, 2030.049316, 0.0183, 7.227174, 2062.428711, 0.007973, 6.921403, 2074.653076, 0.008657, 9.486136, 2163.497559, 0.018015, 10.58902, 2191.075684, 0.007045, 7.568509, 2230.555664, 0.002813, 6.144346, 2251.139648, 0.001619, 7.312845, 2331.453125, 0.015761, 7.554514, 2401.163574, 0.006267, 8.428247, 2423.247314, 0.007801, 8.890042, 2453.982422, 0.00111, 6.249312, 2500.958008, 0.012048, 8.88433, 2552.049072, 0.000745, 3.766726, 2600.906006, 0.058524, 16.269917, 2622.094482, 0.020673, 11.156822, 2667.903809, 0.002136, 3.675035, 2753.095215, 0.008186, 5.617213, 2807.953125, 0.000714, 2.581937, 2830.535645, 0.005312, 7.341015, 2884.06665, 0.01665, 6.280672, 2956.528564, 0.003863, 7.381092, 2986.552979, 0.002099, 5.459277, 3069.959229, 0.002371, 5.50466, 3090.875, 0.027987, 7.127261, 3143.897949, 0.013719, 13.382105, 3188.285889, 0.001785, 3.482082, 3231.922119, 0.002425, 7.068659, 3273.646729, 0.005772, 9.900003, 3312.159424, 0.002108, 7.360224, 3356.976074, 0.012933, 4.01898, 3397.58374, 0.001724, 4.863125, 3409.266602, 0.003529, 8.135589, 3444.399658, 0.000459, 3.888107, 3500.460693, 0.001196, 6.628134, 3532.375732, 0.014295, 20.242512, 3545.614258, 0.004556, 7.561959, 3556.492676, 0.01355, 12.394423, 3578.997803, 0.015894, 20.558071, 3590.947754, 0.001425, 5.770907, 3670.845459, 0.001292, 6.849263, 3744.518555, 0.00306, 8.16268, 3766.252686, 0.000932, 3.814601, 3773.116699, 0.014631, 10.933199, 3850.479736, 0.001555, 5.147485, 3942.353516, 0.002072, 5.596055, 3969.383789, 0.010315, 8.747526, 4016.234131, 0.004336, 8.317064, 4086.625977, 0.000668, 4.645938, 4119.626465, 0.016647, 7.603575, 4157.0, 0.003308, 10.415236, 4190.678223, 0.007506, 18.326359, 4231.152832, 0.002734, 7.325407, 4298.557617, 0.00262, 15.195149, 4393.027344, 0.007983, 18.509516, 4422.319824, 0.005119, 6.880579, 4472.118652, 0.001737, 5.05114, 4513.652344, 0.005083, 11.221033, 4578.063965, 0.014101, 6.10623, 4629.368652, 0.003914, 6.165832, 4679.951172, 0.001275, 6.260293, 4718.40918, 0.000309, 3.074337, 4830.777832, 0.009911, 7.937058, 4973.562988, 0.003746, 8.576607, 5080.75293, 0.005192, 17.229679, 5108.702637, 0.006054, 11.030737, 5161.939453, 0.000632, 4.779202, 5184.448242, 0.004269, 5.031946, 5205.196289, 0.00356, 5.536711, 5292.267578, 0.004192, 8.394593, 5305.17334, 0.001212, 4.759702, 5360.441895, 0.000392, 4.573236, 5410.522461, 0.001393, 8.576822, 5501.013672, 0.000628, 5.263144, 5525.916992, 0.001965, 14.338547, 5559.773438, 0.000949, 6.158538, 5604.260254, 0.002427, 14.967416, 5645.151855, 0.001535, 8.896513, 5716.298828, 0.000696, 5.692269, 5742.013672, 0.002499, 15.054788, 5784.284668, 0.001503, 6.850688, 5854.861328, 0.000605, 7.574607, 5934.476074, 0.001187, 5.261425, 5986.929688, 0.000945, 9.443361, 6015.355957, 0.000543, 10.511765, 6155.0625, 0.001043, 8.647083, 6289.639648, 0.00196, 8.956362, 6427.20166, 0.001445, 13.425482, 6592.98291, 0.000475, 5.668862, 6654.413574, 0.000881, 13.272705, 6713.992676, 0.000604, 8.639231, 6766.564453, 0.001248, 7.793588, 6805.384766, 0.000818, 9.810925, 6917.635254, 0.000284, 8.587729, 7007.50293, 0.000738, 9.701972, 7043.792969, 0.000512, 7.101176, 7130.411133, 0.000359, 5.206796, 7179.394531, 0.00049, 9.369999, 7218.441895, 0.000745, 11.453086, 7255.685059, 0.001019, 9.050382, 7281.130859, 0.000605, 10.834768, 7349.083496, 0.000615, 10.882887, 7420.085449, 0.001131, 8.332878, 7583.001953, 0.001169, 13.801728, 7702.749512, 0.000341, 9.127991, 7749.759277, 0.000539, 10.441163, 7781.002441, 0.000535, 13.326436, 7875.882324, 0.000472, 8.324159, 7927.124023, 0.000201, 6.120541, 8053.371094, 0.000192, 8.267466, 8102.775391, 0.000588, 8.631598, 8273.74707, 0.000905, 12.031299, 8411.113281, 0.001621, 14.426059, 8610.921875, 0.001371, 21.089802, 8708.151367, 0.000296, 9.015492, 8784.619141, 0.000655, 12.48494, 8927.786133, 0.000679, 11.180226, 9060.560547, 0.000851, 12.140161, 9110.175781, 0.00117, 6.956559, 9352.506836, 0.000824, 12.779066, 9496.230469, 0.00033, 9.034612, 9555.764648, 0.000638, 13.408362, 9683.854492, 0.000543, 13.222093, 9876.097656, 0.000861, 9.071527, 10113.650391, 0.000465, 12.824688, 10162.606445, 0.000509, 16.140493, 10308.552734, 0.000195, 8.576641, 10487.170898, 0.000332, 12.030274, 10664.172852, 0.000276, 12.241871, 10817.080078, 0.000259, 11.47189 ]
                            },
                            {
                                "key": "stick-dhal-8",
                                "value": [ 89.947601, 0.17317, 0.960562, 144.01474, 0.006668, 1.823988, 154.944031, 0.015257, 13.374292, 238.429382, 0.008399, 6.375477, 280.120941, 0.039338, 7.632446, 347.32193, 0.01717, 13.772358, 432.560547, 0.070689, 6.598557, 453.911072, 0.000926, 3.552955, 480.600464, 0.022197, 14.104126, 523.578247, 0.005781, 7.08181, 609.613281, 0.006433, 4.91659, 668.627808, 0.028263, 10.873162, 702.422119, 0.001934, 7.638329, 744.379822, 0.029928, 4.379426, 762.682373, 0.004677, 4.148787, 808.352844, 0.027732, 14.22649, 840.215637, 0.06998, 10.06413, 898.765869, 0.044546, 12.107882, 955.697754, 0.003453, 15.817866, 1076.287598, 0.005665, 8.822139, 1172.151245, 0.010606, 11.41553, 1235.623291, 0.004961, 4.482682, 1302.878784, 0.002132, 8.577421, 1325.489258, 0.002329, 8.621363, 1400.146851, 0.007014, 8.632838, 1456.573364, 0.003771, 8.082145, 1567.172363, 0.003363, 11.725133, 1684.451782, 0.010245, 7.494814, 1771.725098, 0.005406, 11.423288, 1894.959473, 0.006225, 10.989235, 1978.768799, 0.007002, 16.237537, 2045.365845, 0.01059, 12.023615, 2133.303711, 0.003847, 10.692002, 2196.026611, 0.003217, 8.143836, 2209.342041, 0.003789, 10.662573, 2314.209961, 0.003083, 10.260742, 2390.431641, 0.003526, 10.694996, 2466.623779, 0.004382, 10.9457, 2559.568359, 0.003388, 9.262926, 2633.195068, 0.005577, 12.509415, 2741.524902, 0.001036, 4.275532, 2808.992188, 0.000235, 4.487113, 2884.205811, 0.002151, 9.543376, 2929.087402, 0.000484, 4.700785, 2983.841309, 0.000565, 6.126943, 3033.314209, 0.001295, 7.60241, 3071.464111, 0.00031, 3.601703, 3119.673584, 0.000287, 5.636162, 3152.096436, 0.00194, 9.831881, 3188.905762, 0.000938, 3.262204, 3261.542969, 0.000889, 6.243653, 3350.866211, 0.000923, 3.968539, 3398.138184, 0.002709, 7.387082, 3453.490967, 0.003438, 10.03023, 3494.112061, 0.002384, 6.182572, 3603.506592, 0.000258, 5.428565, 3641.196045, 0.000441, 6.210325, 3671.813721, 0.000725, 5.010827, 3734.592285, 0.000972, 8.013993, 3749.51416, 0.001258, 8.701407, 3775.880127, 0.002893, 10.921615, 3917.194824, 0.000357, 5.897627, 3971.848633, 0.001412, 7.601701, 4061.277832, 0.000375, 4.969333, 4281.424805, 0.002119, 13.101184, 4370.132812, 0.00128, 8.549187, 4439.477051, 0.000317, 5.213372, 4471.285156, 0.000593, 5.030945, 4577.842773, 0.000267, 3.999268, 4630.690918, 0.000285, 5.870528, 4644.172852, 0.000452, 6.898907, 4684.233887, 0.000333, 5.024867, 4728.033203, 0.000367, 6.120051, 4790.390137, 0.000303, 6.12264, 4827.005859, 0.000843, 8.39617, 4948.299316, 0.000494, 6.697443, 5012.845703, 0.000372, 7.321781, 5171.692871, 0.0003, 5.723438, 5246.148438, 0.000381, 5.672621, 5273.049805, 0.000521, 5.083563, 5378.164062, 0.000505, 6.740567, 5453.935059, 0.000405, 6.72226, 5505.417969, 0.000377, 5.012821, 5563.537598, 0.000313, 6.109192, 5621.587891, 0.000435, 6.126287, 5699.04248, 0.000406, 6.946245, 5768.14209, 0.000254, 5.450283, 5870.463867, 0.000651, 6.280635, 5934.345703, 0.001344, 6.495234, 6178.664551, 0.001392, 12.85115, 6290.550781, 0.000475, 7.007063, 6387.783691, 0.000232, 6.644537, 6494.355469, 0.000169, 4.609378, 6642.032227, 0.000276, 7.357767, 7020.303223, 0.000239, 7.923162, 7177.396973, 0.000315, 8.076359, 7719.638184, 0.000294, 7.681822 ]
                            },
                            {
                                "key": "dumbeck-2",
                                "value": [ 31.738281, 0.000172, 0.396548, 44.284805, 0.000235, 0.266579, 72.00943, 0.233412, 2.625418, 106.080322, 0.007607, 3.459719, 122.030373, 0.022311, 6.016753, 144.996048, 0.010936, 7.029355, 174.755676, 0.003278, 5.875394, 217.785599, 0.005476, 6.285551, 231.830246, 0.085567, 16.579035, 239.448608, 0.025387, 6.947564, 305.569977, 0.006774, 11.686262, 322.447632, 0.011358, 7.070147, 369.932098, 0.024692, 10.636057, 385.724884, 0.12272, 25.912048, 404.352753, 0.159176, 8.839297, 432.701172, 0.025302, 10.671371, 482.545441, 0.010294, 7.610006, 505.389099, 0.002277, 1.528016, 537.774292, 0.030024, 8.344006, 546.500549, 0.180568, 10.044784, 568.680359, 0.195872, 13.632514, 580.227478, 0.040714, 7.548976, 614.992859, 0.011281, 12.670237, 630.654114, 0.010932, 9.457156, 648.600708, 0.00748, 6.026522, 679.831055, 0.015569, 7.409249, 708.533508, 0.019539, 8.435356, 726.649658, 0.005121, 6.213409, 759.341553, 0.009395, 6.866054, 788.596191, 0.072181, 12.188137, 803.513611, 0.003409, 5.775756, 827.216187, 0.003073, 5.747962, 851.630981, 0.013856, 9.800105, 857.577393, 0.006511, 7.170063, 882.141235, 0.022297, 7.795472, 906.784973, 0.005748, 7.608793, 929.506409, 0.014556, 33.155926, 966.9151, 0.016612, 13.41685, 1038.377563, 0.002874, 6.42703, 1049.223389, 0.005176, 8.375392, 1078.169678, 0.007591, 7.991566, 1106.816772, 0.001172, 4.792686, 1141.537231, 0.016717, 9.32651, 1193.396729, 0.110855, 9.52013, 1210.324585, 0.000751, 4.297676, 1234.544189, 0.01267, 7.428371, 1294.865112, 0.007071, 8.638831, 1319.266724, 0.001193, 5.299477, 1361.594604, 0.002458, 7.677363, 1385.803467, 0.001359, 6.417576, 1413.930054, 0.011765, 7.107959, 1440.230225, 0.002796, 7.55582, 1460.426025, 0.002965, 7.569489, 1474.716675, 0.00488, 11.053529, 1492.976318, 0.00803, 9.298091, 1520.14502, 0.039994, 8.423804, 1536.504272, 0.002481, 7.311313, 1570.832397, 0.005497, 6.830212, 1631.870972, 0.003478, 7.380409, 1659.649048, 0.001203, 9.469136, 1715.055298, 0.005479, 8.979033, 1732.083252, 0.017193, 10.237295, 1749.126343, 0.004879, 8.519648, 1776.906494, 0.004457, 8.334294, 1795.866577, 0.003177, 7.669183, 1842.746216, 0.008749, 9.134907, 1868.661987, 0.001276, 6.498415, 1890.734863, 0.016875, 7.495841, 1911.190186, 0.002758, 7.500624, 1957.814697, 0.002107, 7.074874, 1995.962402, 0.000903, 5.848943, 2045.484985, 0.019881, 7.909241, 2063.883301, 0.000433, 4.387659, 2085.648926, 0.002637, 8.419605, 2122.938721, 0.002519, 7.333227, 2208.293701, 0.005514, 11.321158, 2230.174561, 0.001656, 6.753123, 2258.231201, 0.004452, 8.178239, 2301.974365, 0.003116, 7.768951, 2349.464111, 0.016992, 20.440599, 2403.379883, 0.003592, 10.462463, 2418.008789, 0.003183, 7.100547, 2453.95874, 0.006163, 10.894013, 2477.287354, 0.00159, 6.480909, 2524.54834, 0.003939, 8.95013, 2553.655273, 0.002667, 9.30453, 2606.3125, 0.005887, 11.1798, 2626.359375, 0.00592, 17.139694, 2660.156738, 0.000832, 5.730155, 2726.814453, 0.017145, 13.477727, 2767.101807, 0.003455, 8.355039, 2783.484863, 0.001959, 9.421124, 2803.696777, 0.006633, 17.468641, 2844.742188, 0.0015, 7.005802, 2933.776855, 0.009593, 12.030391, 3025.484863, 0.001559, 8.852, 3063.520508, 0.003403, 9.424335, 3078.160889, 0.003479, 10.400591, 3121.876709, 0.015777, 10.405108, 3149.5979, 0.000771, 6.156692, 3225.090088, 0.003802, 7.956293, 3253.871094, 0.001335, 7.875061, 3305.249756, 0.00276, 8.215108, 3373.136719, 0.005274, 8.402473, 3414.509033, 0.002542, 8.724957, 3451.535156, 0.001946, 9.27997, 3463.691162, 0.003044, 8.98172, 3521.643555, 0.006783, 17.533468, 3544.243164, 0.0056, 12.485327, 3571.298096, 0.00145, 8.71209, 3603.750977, 0.008495, 9.092196, 3629.771973, 0.004594, 12.214481, 3692.873779, 0.001018, 8.030169, 3747.489746, 0.00555, 11.301685, 3773.873047, 0.001583, 7.872123, 3800.343994, 0.011076, 13.926361, 3828.4021, 0.002694, 7.757818, 3873.876221, 0.004562, 8.192844, 3899.631348, 0.003304, 11.197455, 3918.449707, 0.002683, 14.849638, 3978.666504, 0.003266, 9.873162, 3996.691162, 0.018985, 13.674394, 4012.438232, 0.00054, 5.105271, 4083.709961, 0.006956, 9.573971, 4111.840332, 0.000873, 6.810558, 4162.948242, 0.005348, 11.230145, 4191.634277, 0.000885, 7.937413, 4221.092773, 0.002533, 8.498715, 4275.282227, 0.004692, 10.977687, 4337.608398, 0.009143, 12.264923, 4380.171875, 0.002039, 9.370267, 4407.827637, 0.003574, 15.679204, 4435.752441, 0.00182, 7.725593, 4490.754395, 0.001369, 7.923065, 4520.331055, 0.003808, 15.862414, 4535.193848, 0.001693, 7.963663, 4574.07959, 0.013591, 9.772165, 4623.873047, 0.000605, 5.270579, 4698.286621, 0.00043, 4.776681, 4709.312988, 0.001074, 8.133734, 4745.62793, 0.031134, 21.943024, 4778.473145, 0.002089, 9.416799, 4808.078125, 0.005019, 8.330879, 4848.184082, 0.000822, 5.713877, 4879.369141, 0.000627, 6.199164, 4904.244629, 0.001538, 8.397695, 4923.969727, 0.002814, 14.986852, 4937.137695, 0.001264, 8.323375, 4956.869141, 0.004257, 10.790211, 4995.644531, 0.003853, 15.896384, 5060.647949, 0.005404, 9.350422, 5088.09082, 0.000569, 6.688697, 5128.884766, 0.001675, 8.554187, 5155.519043, 0.002576, 9.629216, 5169.195801, 0.017439, 20.26581, 5240.956055, 0.004928, 11.072412, 5263.137207, 0.001687, 8.48047, 5400.953125, 0.002202, 9.5184, 5460.5625, 0.001609, 7.886242, 5550.479492, 0.001824, 9.102031, 5596.79834, 0.008335, 18.129438, 5662.868164, 0.001899, 8.100425, 5689.307617, 0.000596, 8.498208, 5783.376465, 0.001854, 9.899265, 5819.479492, 0.00338, 9.952712, 5833.573242, 0.026418, 21.467726, 5897.466309, 0.001241, 9.336114, 5980.587891, 0.002928, 9.581927, 6017.87207, 0.002218, 9.096733, 6081.359863, 0.013444, 13.008677, 6145.516113, 0.001025, 9.403756, 6188.443359, 0.00178, 7.440691, 6205.71582, 0.001384, 8.623035, 6247.612793, 0.003611, 11.750874, 6261.743164, 0.002531, 10.422668, 6273.618164, 0.001712, 13.548893, 6348.838379, 0.001566, 8.860456, 6408.882324, 0.002414, 7.271833, 6446.209473, 0.00653, 29.260466, 6502.95752, 0.005164, 11.162862, 6596.990723, 0.004684, 9.383595, 6626.013672, 0.000541, 7.130707, 6650.693359, 0.000819, 6.834546, 6704.257324, 0.000966, 7.928798, 6739.094238, 0.000461, 6.304081, 6750.159668, 0.000243, 5.265982, 6797.969727, 0.000829, 7.527706, 6810.516602, 0.002753, 9.949246, 6894.499512, 0.011432, 9.521876, 6927.338379, 0.001718, 9.039977, 6966.824707, 0.000839, 7.930643, 6996.531738, 0.000225, 5.116071, 7039.831543, 0.00142, 9.361515, 7109.018066, 0.001894, 9.227777, 7179.470703, 0.011684, 13.465035, 7220.621582, 0.000597, 7.001819, 7299.765137, 0.00073, 7.388726, 7436.143066, 0.004314, 10.815831, 7487.566895, 0.001925, 9.341076, 7561.560059, 0.001459, 13.086631, 7584.763184, 0.001246, 8.825293, 7629.304688, 0.00446, 27.407928, 7690.558594, 0.000411, 6.281061, 7732.437012, 0.001111, 10.112715, 7765.518066, 0.000986, 10.396083, 7867.794922, 0.003861, 8.712893, 7911.774414, 0.001042, 10.379189, 7943.891602, 0.001707, 9.686433, 8001.317383, 0.001071, 8.162839, 8061.424316, 0.003757, 10.548958, 8129.931152, 0.002066, 11.391591, 8170.123535, 0.002047, 14.984246, 8273.476562, 0.001492, 9.535755, 8345.608398, 0.010132, 12.463032, 8387.240234, 0.000828, 8.118586, 8450.063477, 0.001874, 13.811151, 8508.824219, 0.000591, 6.980866, 8567.727539, 0.00231, 14.416392, 8640.905273, 0.005032, 16.668949, 8673.583008, 0.000454, 6.47386, 8775.271484, 0.000982, 11.27459, 9070.208008, 0.00173, 13.57947, 9196.588867, 0.000988, 12.515446, 9259.818359, 0.000182, 5.061269, 9297.464844, 0.000918, 11.745903, 9319.981445, 0.001597, 12.476135, 9382.285156, 0.000652, 7.169671, 9409.390625, 0.000363, 9.060938, 9480.610352, 0.00251, 14.656412, 9522.161133, 0.001922, 12.359235, 9645.571289, 0.005972, 17.164955, 9804.729492, 0.000769, 11.233482, 9897.027344, 0.000279, 7.17343, 9939.25, 0.000846, 10.740051, 10000.816406, 0.005257, 28.206272, 10092.695312, 0.000425, 9.520774, 10132.913086, 0.000559, 8.225736, 10183.211914, 0.005492, 11.281554, 10241.65332, 0.001812, 22.18742, 10362.298828, 0.000975, 12.248567, 10385.412109, 0.001695, 13.519832, 10455.945312, 0.002793, 25.133099, 10511.15625, 0.001439, 10.192986, 10609.411133, 0.001269, 14.809078, 10700.095703, 0.005384, 11.24311, 10776.62207, 0.000519, 10.421342, 10850.834961, 0.000683, 10.88824, 10882.65918, 0.000371, 7.729792, 10920.980469, 0.001682, 15.88169, 11049.998047, 0.003662, 15.749713, 11114.194336, 0.000645, 11.398818, 11146.532227, 0.003295, 15.444127, 11247.594727, 0.000608, 14.312593, 11317.814453, 0.000694, 11.895682, 11490.459961, 0.003383, 15.519926, 11538.850586, 0.000861, 11.838692, 11583.472656, 0.001006, 12.873171, 11616.601562, 0.000387, 9.278744, 11661.345703, 0.001723, 22.785849, 11776.748047, 0.001957, 9.290633, 11854.265625, 0.001001, 20.147884, 11916.607422, 0.000221, 7.624899, 11967.058594, 0.000965, 19.969162, 12050.889648, 0.000855, 13.988513, 12124.273438, 0.004486, 16.337147, 12195.936523, 0.000423, 11.550996, 12264.911133, 0.000973, 15.686218, 12357.992188, 0.000495, 13.22482, 12457.250977, 0.000595, 13.884861, 12618.336914, 0.001313, 12.78165, 12727.079102, 0.002701, 14.868362, 12810.379883, 0.000323, 8.726525, 12891.439453, 0.001032, 14.169317, 13046.336914, 0.000542, 10.671177, 13185.827148, 0.00144, 13.048542, 13446.125977, 0.000323, 11.075962, 13503.250977, 0.000696, 18.378109, 13607.932617, 0.000415, 11.21174, 13694.34375, 0.001177, 20.932129, 13937.946289, 0.000392, 17.312954, 14066.898438, 0.000355, 15.102196, 14175.799805, 0.000301, 14.310552, 14368.015625, 0.000171, 7.712097, 14668.59082, 0.002308, 51.135235, 14873.670898, 0.000495, 16.724005, 15140.136719, 0.00024, 13.252501, 15204.311523, 0.000409, 13.657435, 15422.192383, 0.000183, 12.912368, 15573.905273, 0.001457, 53.393963, 15713.314453, 0.000479, 19.71843, 16400.875, 0.000517, 52.069134 ]
                            },
                            {
                                "key": "gong-small",
                                "value": [ 8.517279, 0.000631, 0.066413, 9.854028, 0.00053, 0.044406, 12.357166, 0.000578, 0.063131, 13.598477, 0.000873, 0.063474, 19.425253, 0.001868, 0.412942, 20.724792, 0.001935, 0.003003, 41.650322, 0.000246, 0.023517, 43.166817, 0.000174, 0.090456, 47.546852, 0.000228, 0.044105, 48.887447, 0.000264, 0.071565, 50.69799, 0.000263, 0.075145, 54.532055, 0.00035, 0.073111, 55.862129, 0.000945, 3.47019, 57.66684, 0.000784, 0.104539, 62.658409, 0.000149, 0.194042, 72.628494, 0.000221, 0.09695, 78.557091, 0.001391, 6.330218, 87.24437, 0.000422, 0.562288, 88.699753, 0.00016, 0.200086, 101.282928, 0.009188, 5.400745, 107.343346, 0.000963, 0.282769, 114.778351, 0.000129, 0.031365, 116.507019, 0.001759, 0.009208, 120.105721, 0.101306, 0.032555, 121.297272, 0.13109, 1.040901, 122.843903, 0.000199, 0.032167, 131.385147, 0.001093, 0.222315, 134.344238, 0.000179, 0.209823, 140.304611, 0.021917, 0.626134, 141.293839, 0.000226, 0.291221, 145.418472, 0.000411, 0.112098, 172.951706, 0.028651, 15.915144, 176.161087, 0.000657, 0.174858, 182.113693, 0.000288, 0.250978, 185.942673, 0.000271, 0.245694, 189.682877, 0.000311, 0.237836, 193.902267, 0.017167, 0.816284, 207.173172, 0.000563, 0.214902, 217.62851, 0.000337, 0.169058, 218.554459, 0.005896, 5.024158, 241.486557, 0.00789, 0.716609, 250.867355, 0.000287, 0.250736, 252.075714, 0.002115, 0.503076, 255.009567, 0.001086, 0.313126, 258.388275, 0.000548, 0.220149, 262.692474, 0.000293, 0.264407, 265.530029, 0.006065, 0.073058, 267.038879, 0.00563, 0.677662, 270.719147, 0.000159, 0.1999, 274.423767, 0.000664, 0.323336, 279.426697, 0.003955, 0.186639, 280.711761, 0.0083, 0.800636, 301.418945, 0.031501, 0.876369, 315.085052, 0.010952, 0.754454, 317.8461, 0.00099, 0.36197, 328.498718, 0.001395, 0.278964, 331.869812, 0.001495, 0.227359, 335.66687, 0.001473, 0.292691, 337.724945, 0.039292, 0.130474, 340.493256, 0.019533, 0.419627, 343.178009, 0.00915, 0.256132, 345.028229, 0.072981, 0.238081, 346.722412, 0.001786, 0.40907, 348.34317, 0.00196, 0.417089, 352.548248, 0.004044, 0.218171, 366.020477, 0.000847, 0.268804, 369.146179, 0.000443, 0.326162, 378.684296, 0.000392, 0.188433, 381.267548, 0.000228, 0.230958, 387.932648, 0.011837, 0.76342, 396.139008, 0.000153, 0.091858, 403.979553, 0.002363, 0.58626, 404.963043, 0.000934, 0.227743, 410.952454, 0.001275, 0.179803, 417.154144, 0.001692, 0.404364, 426.693756, 0.000345, 0.200385, 427.819244, 0.000222, 0.135218, 430.281342, 0.059427, 1.488401, 432.449036, 0.014272, 0.11936, 434.693573, 0.082379, 0.574507, 436.982513, 0.14284, 0.148417, 438.47345, 0.043901, 0.4873, 441.434784, 0.005081, 0.331236, 442.746094, 0.04389, 0.91464, 450.586517, 0.000238, 0.234707, 455.974976, 0.00126, 0.402212, 457.759491, 0.031778, 6.453996, 463.170013, 0.0489, 0.695617, 469.283569, 0.000652, 0.154087, 477.243988, 0.016227, 0.118843, 483.290405, 0.003455, 0.208906, 485.68634, 0.01328, 0.388745, 488.235168, 0.000211, 0.110247, 491.014801, 0.000524, 0.042907, 499.913544, 0.0007, 0.245781, 507.14325, 0.004646, 0.655514, 511.621368, 0.000684, 0.207216, 525.709778, 0.001215, 0.333448, 532.26239, 0.002699, 0.592852, 535.348755, 0.000332, 0.209699, 539.928528, 0.000637, 0.202016, 541.560181, 0.000291, 0.092005, 543.674744, 0.003049, 0.561435, 546.144958, 0.003532, 0.623884, 547.217041, 0.000293, 0.252454, 550.203857, 0.000906, 0.350328, 552.659424, 0.005367, 6.180368, 560.17395, 0.000426, 0.284991, 560.284668, 0.000663, 0.145107, 565.661194, 0.002012, 0.419355, 567.429993, 0.004746, 0.875486, 572.520935, 0.000679, 0.215788, 573.436829, 0.0003, 0.25462, 578.115112, 0.008688, 5.353187, 582.316345, 0.000569, 0.273879, 587.368042, 0.000287, 0.196308, 589.217773, 0.001669, 0.024416, 590.240967, 0.001959, 0.094302, 590.943176, 0.028761, 6.369302, 592.783264, 0.00365, 0.506961, 595.821167, 0.000418, 0.196751, 597.359192, 0.003033, 0.043681, 600.412476, 0.003959, 0.402275, 602.704651, 0.000859, 0.218454, 603.914856, 0.017221, 0.490122, 605.86676, 0.031705, 0.335204, 607.20166, 0.006121, 0.344361, 610.767273, 0.010185, 0.146538, 612.151672, 0.081242, 0.73957, 614.364929, 0.018284, 0.420207, 615.559692, 0.006342, 0.196036, 618.12323, 0.011314, 0.455171, 625.875, 0.015252, 0.373082, 629.128906, 0.086967, 0.993549, 631.679016, 0.011435, 0.165191, 633.618347, 0.005493, 0.347783, 640.598999, 0.001774, 0.341847, 645.965515, 0.000309, 0.257083, 647.610535, 0.003097, 0.273891, 648.322998, 0.004258, 0.484269, 650.280212, 0.002803, 0.448077, 653.044312, 0.066486, 0.607727, 654.715576, 0.070454, 7.129814, 655.67804, 0.014087, 0.094774, 656.550964, 0.030782, 0.655544, 657.502808, 0.008871, 0.425879, 659.694763, 0.008895, 0.548062, 661.725952, 0.007978, 0.054666, 663.389648, 0.010252, 0.366483, 664.219116, 0.040032, 0.678294, 666.126831, 0.010637, 0.590155, 666.841064, 0.005862, 0.282947, 668.191406, 0.007668, 0.53521, 669.036255, 0.004989, 0.0446, 671.192139, 0.011604, 0.284302, 672.727356, 0.002058, 0.295614, 674.068604, 0.001122, 0.368843, 675.528259, 0.00203, 0.242115, 680.388367, 0.012903, 0.129515, 681.986511, 0.000995, 0.108616, 684.304504, 0.000351, 0.063896, 684.984924, 0.000343, 0.266096, 686.847839, 0.006309, 0.540515, 687.654663, 0.003138, 0.359068, 692.106506, 0.000802, 0.221508, 692.807739, 0.011469, 0.570069, 696.399414, 0.002782, 0.447438, 697.913391, 0.00658, 0.364391, 701.049255, 0.012256, 0.469543, 702.54071, 0.003811, 0.188922, 705.780396, 0.00181, 0.295715, 707.987183, 0.001242, 0.43326, 711.662292, 0.026144, 0.287948, 713.980469, 0.002773, 0.146771, 714.754211, 0.005103, 0.499952, 715.969727, 0.002378, 0.288481, 717.470337, 0.001693, 0.109789, 720.373291, 0.001859, 0.482233, 721.34906, 0.001195, 0.284647, 723.242004, 0.002569, 0.051871, 728.746155, 0.00188, 0.040286, 732.867432, 0.009055, 0.242753, 734.734314, 0.002357, 0.314519, 742.723938, 0.001616, 0.180232, 743.651733, 0.003123, 0.45744, 747.481567, 0.017969, 0.354195, 762.304016, 0.000569, 0.399458, 768.71936, 0.000265, 0.179726, 769.275818, 0.000276, 0.247332, 771.323425, 0.001957, 0.342688, 774.424316, 0.000671, 0.258584, 777.343506, 0.006243, 0.417768, 778.56604, 0.003661, 0.471197, 781.439453, 0.000621, 0.226335, 783.255188, 0.003496, 0.347284, 787.087646, 0.002517, 0.156108, 791.165894, 0.029824, 0.228882, 792.065735, 0.024002, 0.844993, 792.926453, 0.005951, 0.419565, 794.069397, 0.006162, 0.314054, 795.817322, 0.001764, 0.256361, 799.953186, 0.020842, 0.140798, 803.114014, 0.001597, 0.219531, 807.288818, 0.010436, 0.118916, 812.39447, 0.000354, 0.188205, 813.197876, 0.001331, 0.383575, 814.915466, 0.000148, 0.014655, 819.617676, 0.00079, 0.327316, 824.57666, 0.012734, 0.297192, 829.966248, 0.009235, 0.551305, 832.294495, 0.001013, 0.359978, 835.438049, 0.000572, 0.32483, 841.353882, 0.002392, 0.286044, 846.444092, 0.001168, 0.407446, 847.614868, 0.0003, 0.171017, 849.611145, 0.000797, 0.07118, 851.412354, 0.003623, 0.626803, 852.522034, 0.004061, 0.138358, 855.775574, 0.000587, 0.263589, 862.929688, 0.002882, 0.168404, 870.367615, 0.00065, 0.29138, 874.157349, 0.000397, 0.150484, 876.587891, 0.000647, 0.277053, 877.905945, 0.000746, 0.189276, 882.951416, 0.006294, 5.079626, 888.964417, 0.000118, 0.173589, 891.770813, 0.001034, 0.364406, 894.191528, 0.003024, 0.522452, 895.391052, 0.000315, 0.258842, 896.505554, 0.001917, 5.0883, 897.703613, 0.000513, 0.301005, 900.252441, 0.001025, 0.475719, 904.646057, 0.001221, 0.501298, 906.134155, 0.001677, 0.523864, 911.467834, 0.000806, 0.364657, 916.740479, 0.000813, 0.397428, 920.290039, 0.001026, 0.36109, 924.460754, 0.000134, 0.072442, 927.385803, 0.00066, 0.249269, 928.39447, 0.001385, 0.515885, 929.733887, 0.000771, 0.449191, 951.875916, 0.000527, 0.317627, 954.395447, 0.000738, 0.11088, 957.368835, 0.009004, 0.146823, 961.868164, 0.003224, 0.144913, 965.739014, 0.000455, 0.254049, 979.721741, 0.00702, 0.434833, 982.109375, 0.008784, 0.546978, 982.683228, 0.027005, 0.239914, 985.593079, 0.028456, 0.648741, 987.293091, 0.009924, 0.404919, 988.610413, 0.002517, 0.222302, 992.213257, 0.000886, 0.232307, 994.090576, 0.005311, 0.328942, 996.381409, 0.001096, 0.253981, 998.211365, 0.004311, 0.207889, 1004.367432, 0.004122, 0.299821, 1006.035095, 0.00326, 0.424261, 1009.408264, 0.013033, 0.334169, 1014.462585, 0.021056, 0.37872, 1018.589233, 0.000651, 0.172388, 1020.54834, 0.001009, 0.279336, 1025.310669, 0.007158, 0.362894, 1028.079712, 0.000572, 0.139187, 1029.500366, 0.001415, 0.340826, 1030.977539, 0.000867, 0.139462, 1032.692261, 0.005596, 0.4039, 1034.290405, 0.006098, 0.38995, 1037.360352, 0.011809, 0.29501, 1039.194336, 0.004908, 0.245769, 1040.46875, 0.012603, 0.578227, 1042.425293, 0.00201, 0.391687, 1043.808228, 0.012261, 9.409369, 1046.692993, 0.00065, 0.343466, 1048.29126, 0.000216, 0.226192, 1050.634644, 0.000742, 0.353702, 1053.913818, 0.002455, 0.829094, 1055.11438, 0.000494, 0.177304, 1061.998413, 0.000722, 0.293104, 1066.53125, 0.000272, 0.264202, 1069.179321, 0.00116, 0.371721, 1073.19397, 0.002755, 0.59521, 1076.749023, 0.00095, 0.441344, 1078.894043, 0.002253, 0.429163, 1080.511841, 0.000915, 0.275952, 1081.95459, 0.000215, 0.152935, 1085.192383, 0.001658, 0.503178, 1089.772583, 0.004023, 0.051548, 1092.125488, 0.014019, 0.607801, 1098.036987, 0.001383, 0.468879, 1100.264526, 0.009442, 0.381555, 1107.024292, 0.002703, 0.444946, 1109.101929, 0.001061, 0.055101, 1114.720215, 0.000371, 0.251077, 1118.310791, 0.000718, 0.330189, 1123.750977, 0.000709, 0.463091, 1133.373413, 0.001452, 0.493652, 1134.52063, 0.003458, 0.441193, 1138.998657, 0.000807, 0.365118, 1140.275391, 0.000277, 0.173039, 1141.953003, 0.000515, 0.286518, 1146.645752, 0.00062, 0.154947, 1151.352783, 0.008519, 0.725462, 1154.330811, 0.001076, 0.128849, 1157.324951, 0.001975, 0.298835, 1159.40686, 0.002865, 0.005393, 1160.751709, 0.014891, 0.592671, 1163.855347, 0.022626, 0.389069, 1165.009277, 0.035888, 0.668833, 1167.181396, 0.004711, 0.452457, 1170.914429, 0.000936, 0.321837, 1173.939087, 0.001067, 0.110217, 1176.604614, 0.004073, 0.027484, 1179.625122, 0.00171, 0.274101, 1182.127075, 0.009952, 0.148351, 1183.643066, 0.004004, 0.285644, 1185.312622, 0.001252, 0.301659, 1187.679565, 0.001896, 0.245232, 1190.643555, 0.011619, 0.571195, 1191.457153, 0.000406, 0.175378, 1195.791748, 0.001874, 0.334205, 1201.572632, 0.002475, 0.263211, 1203.419312, 0.001797, 0.285868, 1207.34436, 0.003678, 0.438574, 1212.673706, 0.003897, 0.382488, 1214.549927, 0.00217, 0.42592, 1215.598877, 0.013947, 0.782355, 1216.266846, 0.030472, 0.344222, 1220.025757, 0.017112, 0.245821, 1222.967285, 0.002511, 0.214352, 1225.344482, 0.000581, 0.107203, 1226.626587, 0.005568, 0.214825, 1227.310669, 0.005793, 0.51093, 1229.11145, 0.005361, 0.488242, 1230.108154, 0.001123, 0.375415, 1231.815063, 0.002965, 0.452958, 1233.640747, 0.001545, 0.137706, 1235.256226, 0.001602, 0.029301, 1237.207397, 0.011097, 0.488343, 1239.255493, 0.008347, 0.150893, 1244.338379, 0.006274, 0.517835, 1245.062134, 0.005611, 0.439279, 1247.589966, 0.001434, 0.390044, 1251.581055, 0.006269, 0.517766, 1252.286011, 0.016869, 0.233329, 1254.366211, 0.003217, 0.378438, 1255.495361, 0.003258, 0.395054, 1256.744507, 0.003352, 0.292986, 1259.966064, 0.004638, 0.31183, 1262.990479, 0.000526, 0.267021, 1265.31665, 0.000884, 0.457013, 1267.378784, 0.003382, 0.204082, 1270.928101, 0.002114, 0.364157, 1272.086792, 0.000599, 0.238035, 1274.309082, 0.002651, 0.382364, 1277.711914, 0.001624, 0.333481, 1280.209595, 0.001082, 0.218602, 1283.975098, 0.004541, 0.515062, 1284.674805, 0.002261, 0.481459, 1287.161011, 0.000745, 0.320342, 1289.792603, 0.001047, 0.427568, 1293.777832, 0.003696, 11.569202, 1295.279907, 0.00028, 0.24876, 1296.786865, 0.000804, 0.161911, 1297.974976, 0.000511, 0.256958, 1299.665283, 0.001276, 0.471811, 1302.396362, 0.000775, 0.336805, 1303.817871, 0.003083, 0.456322, 1311.880493, 0.000624, 0.347056, 1313.294312, 0.00032, 0.260164, 1323.535278, 0.021859, 0.272228, 1327.265259, 0.000202, 0.220517, 1329.894409, 0.001216, 0.419313, 1333.258057, 0.000537, 0.38801, 1336.800781, 0.000367, 0.272111, 1338.472412, 0.003203, 0.459622, 1339.733398, 0.005492, 0.506316, 1342.447632, 0.000596, 0.172954, 1344.265503, 0.002177, 0.402354, 1346.568237, 0.001865, 0.576355, 1351.901123, 0.000365, 0.248245, 1353.483276, 0.000587, 0.312732, 1355.304932, 0.000411, 0.189333, 1359.035034, 0.001719, 0.504244, 1362.654907, 0.001141, 0.405034, 1369.386841, 0.000218, 0.132337, 1371.617676, 0.00215, 0.425126, 1375.281372, 0.005895, 0.377101, 1377.456299, 0.000933, 0.12911, 1385.165527, 0.001121, 0.187622, 1389.083374, 0.000568, 0.039777, 1392.258179, 0.000845, 0.344225, 1394.295532, 0.000545, 0.226449, 1397.408691, 0.003268, 0.437906, 1399.589722, 0.002795, 0.337885, 1401.353027, 0.000805, 0.240113, 1402.34668, 0.001901, 0.38199, 1403.172852, 0.001125, 0.36904, 1407.351562, 0.002846, 0.149959, 1409.461548, 0.000978, 0.303619, 1412.580444, 0.001, 0.401451, 1415.529785, 0.000871, 0.274092, 1417.833618, 0.005159, 0.052897, 1419.508667, 0.013794, 0.586047, 1423.445801, 0.00095, 0.3737, 1427.667114, 0.006058, 0.336335, 1430.743408, 0.02251, 0.404701, 1434.672852, 0.01186, 0.451559, 1439.529663, 0.001109, 0.194458, 1440.768188, 0.000858, 0.345593, 1442.766357, 0.000314, 0.258436, 1446.901611, 0.000159, 0.051416, 1450.278442, 0.003055, 0.358945, 1453.45752, 0.001665, 0.297265, 1457.042969, 0.006085, 0.592397, 1458.659058, 0.008904, 0.154941, 1463.181885, 0.030443, 0.27877, 1464.469604, 0.007687, 0.254698, 1466.079102, 0.003526, 0.467946, 1467.70459, 0.001856, 0.2828, 1469.285156, 0.003664, 0.48158, 1469.980591, 0.002429, 0.439359, 1472.601318, 0.001774, 0.32805, 1474.147461, 0.00153, 0.395654, 1475.51355, 0.002761, 0.125386, 1477.370605, 0.003005, 0.454097, 1482.622925, 0.002439, 0.153233, 1489.067505, 0.000986, 0.31184, 1491.541382, 0.000224, 0.080029, 1502.594727, 0.002561, 0.476971, 1507.764404, 0.001232, 0.451346, 1509.296753, 0.000329, 0.274951, 1514.460693, 0.003253, 0.21159, 1516.472046, 0.004391, 0.489619, 1520.056519, 0.014237, 0.443322, 1521.39856, 0.033673, 0.395996, 1522.962524, 0.016349, 0.403908, 1525.722412, 0.003067, 0.414132, 1527.464233, 0.00042, 0.138776, 1531.23877, 0.002261, 0.429492, 1532.887695, 0.000175, 0.207837, 1534.733887, 0.002059, 0.512518, 1537.716553, 0.001979, 0.305003, 1547.532227, 0.000721, 0.140942, 1551.531982, 0.001057, 0.293018, 1558.63623, 0.000409, 0.184246, 1567.151123, 0.000234, 0.19159, 1568.290527, 0.000273, 0.280336, 1569.914551, 0.000663, 0.366181, 1572.510132, 0.000264, 0.187415, 1575.641113, 0.001268, 0.482321, 1577.445557, 0.000474, 0.294249, 1581.770996, 0.0184, 0.391685, 1583.328735, 0.004459, 0.343947, 1585.82605, 0.001175, 0.29973, 1592.212769, 0.001249, 0.347224, 1596.306274, 0.006419, 0.184084, 1597.63501, 0.021304, 0.349352, 1599.888184, 0.0023, 0.359603, 1602.713013, 0.003497, 0.340325, 1604.021362, 0.004246, 0.488388, 1605.901123, 0.001176, 0.280257, 1609.277344, 0.001392, 0.228598, 1611.738525, 0.002771, 0.484019, 1612.837769, 0.000993, 0.369241, 1616.519897, 0.000641, 0.301392, 1618.207275, 0.007336, 0.236869, 1619.389771, 0.001372, 0.514784, 1621.669067, 0.001284, 0.38051, 1623.225098, 0.000834, 0.316804, 1626.831299, 0.000356, 0.230665, 1628.168213, 0.000716, 0.3312, 1630.051392, 0.000495, 0.171039, 1633.165039, 0.003505, 0.474565, 1634.639648, 0.000209, 0.130231, 1636.96875, 0.000489, 0.145306, 1639.993652, 0.00726, 0.382485, 1643.068359, 0.027316, 0.312475, 1650.745117, 0.003084, 0.043161, 1652.724121, 0.002452, 0.339694, 1654.517578, 0.001861, 0.145549, 1657.135376, 0.001251, 0.304835, 1662.171875, 0.000271, 0.214929, 1669.069214, 0.000173, 0.298052, 1670.653442, 0.00023, 0.231535, 1672.842407, 0.000469, 0.32313, 1675.258301, 0.000356, 0.284674, 1676.505493, 0.000575, 0.237416, 1680.216431, 0.001251, 0.389138, 1682.533447, 0.002101, 0.423108, 1683.481812, 0.002283, 0.230847, 1688.214233, 0.000356, 0.310186, 1690.589233, 0.000242, 0.146916, 1693.087891, 0.000908, 0.35048, 1699.656738, 0.000354, 0.269038, 1701.290649, 0.001352, 0.369746, 1702.144409, 0.001534, 0.503776, 1706.119751, 0.000444, 0.289729, 1707.826294, 0.000238, 0.171251, 1710.648193, 0.002865, 0.449986, 1713.476318, 0.000328, 0.24197, 1714.430664, 0.000794, 0.351419, 1718.833862, 0.001473, 0.331602, 1723.199585, 0.001212, 0.375465, 1723.972046, 0.000215, 0.099802, 1724.906494, 0.000601, 0.314808, 1725.805054, 0.000811, 0.294005, 1730.573608, 0.01204, 0.574276, 1733.80896, 0.00035, 0.307625, 1738.524414, 0.000191, 0.184923, 1745.225464, 0.000574, 0.44386, 1747.592773, 0.000623, 0.36378, 1749.49707, 0.000466, 0.298638, 1751.406006, 0.00533, 0.217243, 1754.87207, 0.020821, 0.383618, 1759.248779, 0.000463, 0.15231, 1763.232178, 0.005686, 0.509322, 1768.704102, 0.002965, 0.353381, 1769.597534, 0.002458, 0.436697, 1771.124634, 0.012516, 0.270063, 1777.418823, 0.002198, 0.441299, 1779.494751, 0.000855, 0.440491, 1780.758545, 0.000779, 0.450322, 1782.231567, 0.00053, 0.28058, 1786.143433, 0.000556, 0.307985, 1788.59314, 0.000806, 0.340151, 1791.051758, 0.007235, 0.221636, 1793.483032, 0.021299, 0.310319, 1796.694458, 0.001518, 0.187045, 1798.502808, 0.008563, 0.409831, 1803.515869, 0.001665, 0.371956, 1805.760498, 0.001831, 0.501649, 1808.285278, 0.000387, 0.276564, 1810.655273, 0.000891, 0.279138, 1814.104736, 0.008038, 0.53929, 1815.406006, 0.010227, 0.334668, 1819.344604, 0.017323, 0.331968, 1821.76355, 0.026196, 0.641579, 1826.977661, 0.003689, 0.320645, 1831.322754, 0.030212, 0.347668, 1836.720459, 0.009066, 0.459644, 1838.202515, 0.003456, 0.222499, 1845.426025, 0.001242, 0.332158, 1846.941528, 0.001951, 0.482121, 1847.774536, 0.000778, 0.324234, 1849.516968, 0.001816, 0.410501, 1850.241577, 0.000416, 0.079882, 1851.010376, 0.002647, 0.443127, 1857.437378, 0.000678, 0.325245, 1863.013428, 0.006103, 0.321987, 1865.910278, 0.000752, 0.334177, 1869.92334, 0.003196, 0.459437, 1874.585815, 0.013701, 0.472944, 1875.825806, 0.004304, 0.469528, 1879.396729, 0.001039, 0.231059, 1883.450928, 0.009372, 0.310648, 1884.918335, 0.009109, 0.564301, 1888.536255, 0.000291, 0.252046, 1891.293579, 0.003464, 0.311227, 1893.326904, 0.000859, 0.345671, 1894.717041, 0.000549, 0.017781, 1897.431885, 0.001738, 0.105808, 1899.442505, 0.00044, 0.266792, 1904.107788, 0.00039, 0.201817, 1906.585083, 0.000289, 0.258947, 1908.480835, 0.00246, 0.137742, 1909.296509, 0.004853, 0.4956, 1911.157837, 0.002922, 0.230158, 1913.25415, 0.002362, 0.400964, 1915.538086, 0.001827, 0.131109, 1918.456787, 0.003033, 0.353811, 1929.341187, 0.001011, 0.374138, 1932.990845, 0.007516, 0.459038, 1934.705566, 0.019797, 0.289419, 1939.779907, 0.00316, 0.346473, 1941.570923, 0.001648, 0.332905, 1943.27478, 0.003584, 0.490795, 1951.244629, 0.00163, 0.324498, 1953.64856, 0.000424, 0.257777, 1958.420166, 0.000282, 0.238753, 1971.942993, 0.000496, 0.377044, 1978.637329, 0.000246, 0.039862, 1980.499878, 0.000721, 0.330489, 1983.045288, 0.000293, 0.257964, 1988.933105, 0.000532, 0.390126, 1992.877686, 0.00351, 0.353988, 1994.56897, 0.00069, 0.368019, 1997.133667, 0.000437, 0.179121, 1998.317749, 0.001162, 0.289641, 2004.946533, 0.000633, 0.437901, 2010.459595, 0.002666, 0.296044, 2013.8396, 0.000571, 0.24464, 2014.696167, 0.000393, 0.277943, 2017.205566, 0.00043, 0.326008, 2026.196899, 0.000349, 0.374614, 2028.534302, 0.000277, 0.247553, 2030.248657, 0.002087, 0.529522, 2032.603271, 0.000937, 0.398905, 2036.639404, 0.001026, 0.389496, 2041.476562, 0.000859, 0.316819, 2043.004639, 0.001436, 0.429328, 2045.342041, 0.01668, 0.527141, 2048.5625, 0.007601, 0.53445, 2049.432373, 0.005239, 0.454401, 2052.295654, 0.012153, 0.38126, 2053.431152, 0.012505, 0.429685, 2054.945312, 0.00664, 0.395851, 2056.616699, 0.002905, 0.47795, 2059.50708, 0.001947, 0.411641, 2068.939697, 0.002494, 0.448177, 2070.536865, 0.001968, 0.417449, 2072.253174, 0.001556, 0.434325, 2076.087646, 0.001053, 0.195745, 2078.197266, 0.003321, 0.952531, 2081.378418, 0.004372, 0.498039, 2089.771729, 0.004831, 0.233921, 2093.262207, 0.001387, 0.387144, 2095.356445, 0.000834, 0.25507, 2103.851074, 0.010631, 0.368597, 2106.9729, 0.003011, 0.475364, 2107.808594, 0.002021, 0.41294, 2109.875977, 0.003777, 0.500386, 2112.195312, 0.001558, 0.397253, 2114.14624, 0.004754, 0.687313, 2121.99707, 0.001023, 0.461848, 2125.339844, 0.000566, 0.132293, 2126.809814, 0.00073, 0.217374, 2128.130127, 0.005123, 0.490875, 2131.021729, 0.00206, 0.469746, 2132.809326, 0.002741, 0.383971, 2134.759033, 0.005308, 0.503366, 2142.249268, 0.003934, 0.157376, 2148.787354, 0.000942, 0.270604, 2151.846436, 0.000341, 0.2524, 2154.187988, 0.001201, 0.374667, 2154.876221, 0.000935, 0.313268, 2156.530518, 0.004732, 0.23918, 2158.32666, 0.000686, 0.104157, 2159.002686, 0.00924, 0.551358, 2160.196289, 0.010756, 0.283722, 2162.594727, 0.002662, 0.240789, 2164.856689, 0.000867, 0.346485, 2167.15918, 0.001989, 0.447553, 2174.315186, 0.000918, 0.151112, 2175.636475, 0.001149, 0.215241, 2176.82251, 0.001079, 0.365429, 2178.463623, 0.000818, 0.3415, 2181.72998, 0.000633, 0.296215, 2187.713867, 0.000638, 0.319967, 2189.754395, 0.000587, 0.312667, 2190.459229, 0.003712, 0.482703, 2191.706055, 0.004895, 0.501144, 2192.776123, 0.001493, 0.367987, 2195.061279, 0.000794, 0.26079, 2196.122803, 0.001399, 0.387942, 2200.222656, 0.001545, 0.415739, 2203.302979, 0.000353, 0.26875, 2207.291504, 0.001289, 0.481843, 2210.499756, 0.002966, 0.486972, 2212.484619, 0.00252, 0.128965, 2214.83667, 0.005861, 0.500156, 2215.932373, 0.006337, 0.492751, 2216.232666, 0.007947, 0.538305, 2224.4375, 0.003559, 0.468761, 2224.465576, 0.00476, 0.356617, 2229.163086, 0.001214, 0.50269, 2230.57251, 0.000351, 0.248858, 2232.739746, 0.002777, 0.345586, 2232.746338, 0.003603, 0.469819, 2240.330322, 0.000564, 0.312656, 2241.994141, 0.001184, 0.420387, 2252.439209, 0.000592, 0.313496, 2258.196045, 0.003605, 0.486586, 2260.093994, 0.004325, 0.485622, 2263.833252, 0.00652, 0.339122, 2265.5354, 0.004289, 0.444424, 2267.743652, 0.000934, 0.363414, 2276.636475, 0.001107, 0.364783, 2280.749512, 0.001445, 0.390723, 2283.979248, 0.006815, 0.453066, 2285.247803, 0.001827, 0.435673, 2290.598389, 0.014291, 0.425039, 2292.734375, 0.001658, 0.402594, 2296.114014, 0.001379, 0.406954, 2298.257812, 0.003662, 0.519378, 2300.239746, 0.000821, 0.341784, 2303.109863, 0.014343, 0.676842, 2305.14209, 0.007942, 0.538246, 2308.351562, 0.002207, 0.593873, 2310.582764, 0.001318, 0.361985, 2312.961426, 0.00055, 0.22601, 2313.854492, 0.003545, 0.468407, 2315.173828, 0.004265, 0.394501, 2316.162842, 0.005534, 0.506979, 2319.497314, 0.002757, 0.096458, 2320.817627, 0.001718, 0.215567, 2323.467285, 0.004426, 0.208242, 2325.064209, 0.006166, 0.328335, 2328.775146, 0.016358, 0.497585, 2330.429932, 0.003503, 0.377134, 2331.854004, 0.000216, 0.104007, 2333.064209, 0.000636, 0.262637, 2336.167969, 0.001283, 0.358201, 2337.53418, 0.00069, 0.261777, 2338.72168, 0.002108, 0.278749, 2344.499268, 0.00164, 0.36634, 2346.064697, 0.006023, 0.510375, 2346.782227, 0.00364, 0.470714, 2348.899902, 0.00592, 0.264825, 2351.754883, 0.003662, 0.471223, 2353.70874, 0.003407, 0.464968, 2359.474121, 0.001682, 0.403884, 2362.062012, 0.004295, 0.203561, 2368.598633, 0.006565, 0.521765, 2375.329834, 0.000511, 0.292292, 2382.235352, 0.000446, 0.288893, 2391.127197, 0.000812, 0.184418, 2392.93457, 0.00352, 0.467809, 2394.387451, 0.006956, 0.359102, 2395.318115, 0.00891, 0.548209, 2399.85376, 0.000848, 0.329757, 2402.95752, 0.000429, 0.244441, 2405.271973, 0.000662, 0.290765, 2418.395508, 0.000949, 0.431753, 2424.313965, 0.005624, 0.691654, 2426.938477, 0.001622, 0.279377, 2428.55542, 0.000595, 0.313821, 2434.547119, 0.01076, 0.822574, 2444.155029, 0.003379, 0.464271, 2450.462646, 0.00137, 0.208319, 2473.581543, 0.000445, 0.379231, 2476.841064, 0.000344, 0.266439, 2482.342529, 0.000788, 0.358665, 2491.570312, 0.000218, 0.2041, 2492.608154, 0.000278, 0.247996, 2495.391846, 0.002262, 0.429518, 2497.740723, 0.003279, 0.310518, 2500.315918, 0.000215, 0.225814, 2505.837158, 0.003362, 0.463823, 2507.37085, 0.003183, 0.221262, 2508.927246, 0.004882, 0.526339, 2510.197021, 0.002222, 0.408387, 2511.726562, 0.000577, 0.261491, 2518.369385, 0.001236, 0.222619, 2519.595459, 0.003554, 0.219131, 2524.069092, 0.001803, 0.428531, 2524.976318, 0.001957, 0.416965, 2525.771973, 0.00088, 0.304851, 2527.689453, 0.004296, 0.485055, 2529.728027, 0.001732, 0.439718, 2531.762207, 0.001073, 0.36496, 2534.292969, 0.000503, 0.324324, 2538.348145, 0.000831, 0.448245, 2551.317383, 0.000237, 0.314246, 2554.712891, 0.001192, 0.523416, 2557.035645, 0.001116, 0.513251, 2560.334717, 0.002445, 0.599904, 2564.306641, 0.018952, 0.675314, 2567.929932, 0.00278, 0.505675, 2571.006836, 0.002551, 0.477691, 2571.681396, 0.00126, 0.378837, 2573.167969, 0.001174, 0.376161, 2576.696045, 0.005105, 0.358981, 2579.660645, 0.001288, 0.222281, 2585.216553, 0.000283, 0.303127, 2589.04834, 0.004876, 0.366542, 2592.73291, 0.000793, 0.281896, 2597.220703, 0.000589, 0.312965, 2600.224121, 0.000539, 0.231276, 2603.315918, 0.004529, 0.365538, 2610.772949, 0.000293, 0.21976, 2613.832275, 0.007956, 0.540877, 2615.212646, 0.000694, 0.359658, 2618.232178, 0.000654, 0.322024, 2620.31958, 0.005708, 0.387954, 2628.767578, 0.000892, 0.373703, 2634.226562, 0.001123, 0.051476, 2636.597412, 0.00305, 0.465055, 2638.115967, 0.012051, 0.573709, 2639.936279, 0.000499, 0.382786, 2642.580811, 0.005219, 0.455048, 2644.309326, 0.011313, 0.347138, 2645.73291, 0.005122, 0.472851, 2646.988037, 0.004949, 0.536027, 2651.209717, 0.002663, 0.576041, 2656.571777, 0.004357, 0.362684, 2660.591797, 0.000809, 0.34054, 2662.509033, 0.002328, 0.432004, 2665.568359, 0.000966, 0.382056, 2670.397949, 0.003614, 0.396251, 2671.121826, 0.005288, 0.627488, 2678.213623, 0.000805, 0.306311, 2681.868896, 0.002068, 0.456843, 2684.487061, 0.001401, 0.404525, 2685.508789, 0.001543, 0.39642, 2687.085938, 0.012143, 0.456952, 2690.986572, 0.000596, 0.291776, 2692.683594, 0.000703, 0.436171, 2695.809082, 0.001147, 0.370736, 2698.493408, 0.001029, 0.361318, 2699.925537, 0.002115, 0.182826, 2704.388184, 0.001196, 0.184254, 2708.029541, 0.000252, 0.239517, 2712.921387, 0.001459, 0.253943, 2717.246826, 0.00163, 0.201971, 2719.280029, 0.000433, 0.294925, 2720.909912, 0.00058, 0.418261, 2728.785645, 0.003659, 0.387155, 2731.123535, 0.004298, 0.485085, 2740.65625, 0.000314, 0.22162, 2786.293945, 0.000332, 0.280299, 2802.32373, 0.000531, 0.392205, 2807.946777, 0.000595, 0.342745, 2813.17627, 0.000863, 0.346076, 2816.447266, 0.005592, 0.538621, 2820.182861, 0.002787, 0.326331, 2824.36084, 0.001135, 0.344201, 2830.17041, 0.010961, 0.56614, 2833.847656, 0.00084, 0.383014, 2837.312744, 0.001355, 0.458618, 2844.541748, 0.00145, 0.396184, 2845.509766, 0.000556, 0.272928, 2848.937256, 0.001273, 0.379717, 2851.679688, 0.001893, 0.414082, 2855.376709, 0.001148, 0.505823, 2858.428711, 0.001251, 0.361592, 2861.431152, 0.004983, 0.497502, 2864.661133, 0.002625, 0.484334, 2866.321045, 0.002353, 0.432922, 2867.023926, 0.0049, 0.450938, 2871.18457, 0.000537, 0.22804, 2874.144043, 0.000697, 0.389443, 2878.873535, 0.000761, 0.335196, 2894.189697, 0.003333, 0.598763, 2895.625977, 0.003301, 0.341656, 2899.66333, 0.000206, 0.226092, 2909.833252, 0.000214, 0.225548, 2912.313965, 0.00143, 0.442938, 2915.407715, 0.001593, 0.399139, 2926.826172, 0.004379, 0.379358, 2944.846191, 0.000384, 0.283466, 2947.343994, 0.002161, 0.425547, 2951.133545, 0.000803, 0.305963, 2964.999756, 0.000542, 0.382316, 2973.995361, 0.000269, 0.236046, 2978.659668, 0.001273, 0.131032, 2982.674805, 0.002649, 0.507309, 2984.515869, 0.001112, 0.262637, 2985.425781, 0.002802, 0.448059, 2989.82251, 0.000805, 0.350876, 2994.457275, 0.000584, 0.340372, 2996.332275, 0.000236, 0.310028, 3007.418457, 0.000456, 0.256501, 3010.401855, 0.001229, 0.431601, 3023.126221, 0.001475, 0.544663, 3024.848633, 0.000518, 0.408283, 3027.119873, 0.00056, 0.308656, 3029.880615, 0.001336, 0.376624, 3032.407471, 0.002622, 0.560476, 3039.116943, 0.000976, 0.356723, 3040.756104, 0.002013, 0.419417, 3045.783691, 0.000375, 0.373267, 3059.599854, 0.000273, 0.316631, 3064.997803, 0.000366, 0.358149, 3071.789307, 0.002412, 0.511133, 3074.04541, 0.000597, 0.32301, 3080.919922, 0.000463, 0.292105, 3092.419189, 0.000679, 0.341503, 3093.934326, 0.000496, 0.230407, 3096.526611, 0.000353, 0.247982, 3098.789062, 0.000345, 0.270021, 3111.548096, 0.000273, 0.246417, 3140.303711, 0.000181, 0.422449, 3141.135254, 0.000301, 0.254361, 3152.243164, 0.000984, 0.357415, 3155.558594, 0.000909, 0.291547, 3160.532227, 0.000344, 0.316896, 3175.209717, 0.004353, 0.405529, 3180.196045, 0.007644, 0.733646, 3186.961426, 0.000209, 0.239203, 3193.269287, 0.000819, 0.489318, 3207.744873, 0.004824, 0.327081, 3210.569092, 0.002121, 0.529067, 3212.78418, 0.000468, 0.318812, 3214.219727, 0.000884, 0.322998, 3223.484619, 0.000298, 0.257914, 3234.006836, 0.000278, 0.34047, 3236.605957, 0.000223, 0.229109, 3238.071777, 0.000572, 0.337322, 3257.087402, 0.000424, 0.239464, 3260.241699, 0.000706, 0.438839, 3264.620117, 0.000638, 0.249296, 3268.916016, 0.000292, 0.322659, 3271.079346, 0.000404, 0.280293, 3274.408203, 0.001316, 0.258677, 3277.646729, 0.000855, 0.345242, 3286.626465, 0.000605, 0.080749, 3291.803467, 0.000367, 0.310609, 3295.603516, 0.000239, 0.255374, 3321.097656, 0.000273, 4.026982, 3322.420898, 0.002935, 0.481464, 3327.640869, 0.000242, 0.213953, 3331.219238, 0.000577, 0.372046, 3335.508301, 0.000263, 0.330453, 3352.519287, 0.000327, 0.304176, 3357.253418, 0.000852, 0.34904, 3377.27832, 0.000275, 0.331495, 3436.996338, 0.000174, 0.207368, 3449.990234, 0.000283, 0.313246, 3451.831055, 0.000432, 0.286163, 3452.884033, 0.001254, 0.300111, 3453.646973, 0.000961, 0.393297, 3455.587158, 0.000161, 0.200791, 3463.509277, 0.000209, 5.47516, 3477.277344, 0.000433, 0.359334, 3478.936768, 0.001404, 0.289403, 3492.027344, 0.001483, 0.407546, 3493.027588, 0.000887, 0.349363, 3494.048584, 0.001503, 0.417627, 3497.249756, 0.000527, 0.236209, 3500.048584, 0.000242, 0.23766, 3530.505127, 0.00048, 0.374665, 3543.969971, 0.000719, 0.387902, 3564.054932, 0.000255, 0.19963, 3584.736084, 0.000414, 0.309722, 3591.435059, 0.000733, 0.389114, 3622.925781, 0.000677, 0.35038, 3628.527588, 0.000267, 0.249165, 3641.437012, 0.001392, 0.387452, 3647.37793, 0.000811, 0.467428, 3670.45874, 0.000579, 0.385628, 3720.340332, 0.00041, 0.283044, 3761.947266, 0.000353, 0.268599, 3767.448975, 0.000222, 0.244452, 3771.10498, 0.00136, 0.481431, 3772.965576, 0.000452, 0.248577, 3776.43335, 0.000446, 0.396842, 3788.855469, 0.000237, 0.311264, 3799.404053, 0.00019, 5.266292, 3801.17334, 0.000224, 0.306324, 3831.842041, 0.000276, 0.267773, 3834.637207, 0.000183, 2.598489, 3836.168701, 0.00014, 0.188462, 3848.780029, 0.00037, 0.272706, 3900.397949, 0.000156, 4.853074, 3906.789551, 0.000631, 0.44862, 3910.9375, 0.000368, 0.272217, 3916.081055, 0.00016, 3.271271, 3920.039551, 0.00065, 0.321596, 3925.703125, 0.001017, 0.447159, 3932.067383, 0.000677, 0.349587, 3933.604492, 0.000243, 0.296499, 3964.020508, 0.001244, 0.41396, 3985.725342, 0.000262, 0.242781, 3988.231445, 0.001978, 0.586766, 4095.681152, 0.000232, 0.306932, 4100.830078, 0.000552, 0.430222, 4105.521973, 0.000823, 0.374539, 4116.301758, 0.000792, 0.416259, 4137.855469, 0.000224, 5.623644, 4141.648926, 0.001198, 0.387151, 4237.746582, 0.000136, 3.038252, 4248.622559, 0.000205, 2.718255, 4252.513672, 0.001091, 0.484836, 4256.992188, 0.000556, 0.34553, 4264.428711, 0.000164, 3.306725, 4319.281738, 0.006004, 0.514026, 4328.843262, 0.000644, 0.332707, 4467.087891, 0.000125, 2.925138, 4471.198242, 0.000701, 0.451934, 4517.742676, 0.000135, 3.031168, 4552.651855, 0.000234, 0.662602, 4619.541992, 0.000272, 0.336367, 4881.754883, 0.000148, 3.157474, 4923.317871, 0.000187, 2.09306, 4929.58252, 0.000281, 1.80949, 4938.645508, 0.000301, 2.499342, 4960.854004, 0.000177, 0.819349, 5282.894531, 0.000306, 2.512891, 5289.924316, 0.000253, 1.7988, 5322.646484, 0.000225, 3.755369, 5638.51416, 0.000184, 0.965218, 5708.304688, 0.000214, 5.519233, 5949.095215, 0.000149, 2.645616, 6038.602539, 0.000136, 4.553937, 6128.112305, 0.000148, 4.745106, 6406.604492, 0.000372, 3.478337, 6831.207031, 0.000181, 5.16303, 7002.513672, 0.000295, 2.529779 ]
                            },
                            {
                                "key": "DH1LDGE",
                                "value": [ 45.360191, 0.000841, 2.45249, 62.03867, 0.032809, 4.860054, 72.853981, 0.003416, 1.42885, 91.477119, 0.227269, 2.545093, 94.863968, 0.296878, 10.438415, 112.673332, 0.000483, 0.947788, 139.508911, 0.011193, 4.048768, 146.200897, 0.030508, 9.983944, 172.352463, 0.001107, 0.877509, 185.806839, 0.004684, 2.015382, 206.796432, 0.005975, 12.588565, 294.541016, 0.089852, 18.340631, 339.004059, 0.005605, 7.651443, 371.529846, 0.00616, 2.495606, 395.488373, 0.002053, 10.321236, 464.972137, 0.005523, 2.073725, 487.302643, 0.02562, 7.423515, 502.13913, 0.022937, 7.163687, 547.565857, 0.002525, 4.865427, 557.668152, 0.000462, 2.876615, 572.461548, 0.002939, 5.744152, 595.670593, 0.005493, 5.200604, 608.997925, 0.008778, 9.509701, 654.614929, 0.027382, 4.323475, 665.507141, 0.025998, 7.854481, 685.419495, 0.014161, 7.470143, 693.627014, 0.017205, 14.83289, 712.574463, 0.038216, 10.768396, 734.617615, 0.019125, 15.057421, 747.11145, 0.00548, 7.769957, 782.373169, 0.003581, 4.339271, 793.8573, 0.006608, 9.233075, 856.860168, 0.006553, 8.290143, 889.452637, 0.01455, 11.852582, 938.328552, 0.01431, 14.44192, 1001.912292, 0.003091, 6.800076, 1047.993164, 0.004419, 11.948315, 1157.879395, 0.003168, 8.661493, 1178.847168, 0.002792, 10.973889, 1247.596313, 0.00198, 10.244349, 1283.3479, 0.00446, 11.968076, 1326.589233, 0.00289, 11.047373, 1357.840454, 0.003486, 7.755456, 1460.109375, 0.002036, 10.303748, 1518.973389, 0.003215, 15.016827, 1554.056396, 0.001632, 9.234462, 1567.097168, 0.001462, 9.600863, 1619.16394, 0.000361, 4.422657, 1807.362915, 0.001877, 6.83337, 1855.317383, 0.001796, 10.037674, 2012.460571, 0.001467, 10.47433, 2049.32959, 0.001076, 8.951439, 2077.577148, 0.000907, 8.827562, 2154.627441, 0.000721, 6.845865, 2187.71167, 0.001196, 7.496418, 2242.193604, 0.000509, 7.362778, 2272.283447, 0.001251, 8.660321, 2314.453369, 0.001564, 9.743975, 2361.790039, 0.000214, 5.329924, 2393.228271, 0.000611, 7.750939, 2462.175537, 0.00025, 3.987532, 2512.178223, 0.00056, 7.566059, 2553.830566, 0.000288, 6.154321, 2593.228271, 0.000828, 8.887443, 2654.965088, 0.000732, 8.132043, 2680.664551, 0.00189, 9.876754, 2709.042969, 0.001571, 9.753633, 2906.314941, 0.00116, 9.109605, 2931.165527, 0.000642, 8.048508, 2949.292725, 0.000422, 6.966098, 3041.54126, 0.000524, 7.877168, 3098.36377, 0.001201, 11.131898, 3133.446045, 0.000459, 7.307338, 3190.322754, 0.000177, 6.017677, 3239.282715, 0.000512, 7.723928, 3269.848877, 0.000236, 5.728987, 3328.247803, 0.000288, 6.155635, 3386.156494, 0.000325, 6.409432, 3463.936035, 0.000948, 9.984502, 3478.519775, 0.001106, 9.619047, 3540.394775, 0.000308, 6.295431, 3588.139893, 0.000244, 5.80439, 3654.012939, 0.00033, 6.442176, 3695.943604, 0.00085, 8.568133, 3739.333496, 0.00048, 7.236865, 3850.189209, 0.00035, 6.565331, 3937.955811, 0.000193, 5.308105, 3987.374023, 0.00039, 6.795513, 4087.440918, 0.000687, 10.050004, 4186.385254, 0.000238, 6.117024, 4218.97998, 0.000553, 8.595048, 4273.861328, 0.000666, 10.466085, 4306.75, 0.00026, 6.448056, 4655.391602, 0.000292, 7.257071, 4732.451172, 0.000204, 5.422832, 4845.932617, 0.000287, 6.146783, 5047.118164, 0.000242, 5.78824, 5130.139648, 0.000352, 7.242969, 5209.257324, 0.000287, 7.593837, 5340.000488, 0.000235, 7.410753, 5467.408691, 0.000245, 6.791035 ]
                            },
                            {
                                "key": "DH1TIN",
                                "value": [ 99.728638, 0.00096, 7.443296, 150.94162, 0.000356, 8.071231, 197.788101, 0.000474, 10.133956, 251.829117, 0.005578, 17.691196, 373.913116, 0.119142, 7.563741, 484.633698, 0.005368, 6.089044, 508.469574, 0.145201, 8.308638, 557.811157, 0.00257, 5.544183, 566.102417, 0.002755, 9.355412, 624.001221, 0.002136, 5.957262, 652.258667, 0.000925, 3.703496, 715.665283, 0.167184, 4.430152, 756.301331, 0.003512, 6.085605, 776.848145, 0.001778, 5.408778, 888.412659, 0.006051, 18.899666, 925.845947, 0.000228, 3.01234, 953.416687, 0.002458, 6.782048, 993.945679, 0.004405, 4.493204, 1048.571899, 0.001237, 5.091, 1062.327393, 0.027607, 45.681782, 1085.335938, 0.019319, 8.632949, 1122.546631, 0.000956, 5.312145, 1177.161987, 0.001818, 6.317821, 1216.911865, 0.006788, 18.283571, 1251.642334, 0.001595, 5.046011, 1307.612427, 0.001302, 6.499473, 1355.112915, 0.00906, 11.514574, 1396.049194, 0.05541, 7.788836, 1443.101562, 0.004463, 7.525912, 1523.000854, 0.004892, 9.583986, 1611.878906, 0.001363, 7.484459, 1685.035034, 0.007117, 9.32696, 1698.016846, 0.034818, 13.956289, 1764.147949, 0.006582, 7.324728, 1801.309204, 0.001924, 5.830681, 1849.785278, 0.000316, 3.635829, 1921.197754, 0.001161, 6.487653, 1945.031494, 0.00061, 5.368195, 1957.293091, 0.007395, 11.146091, 1974.597046, 0.002726, 6.251512, 1994.484863, 0.011948, 12.016322, 2058.156738, 0.032864, 13.851532, 2112.434814, 0.020164, 8.684958, 2192.969238, 0.002399, 12.478061, 2294.922852, 0.022477, 20.486507, 2399.650635, 0.031766, 46.540936, 2421.586182, 0.00126, 7.437609, 2438.758057, 0.008226, 15.55831, 2464.269287, 0.001274, 8.191523, 2477.699463, 0.002093, 11.224211, 2628.22998, 0.001748, 12.512465, 2713.338135, 0.000624, 11.464113, 2755.192139, 0.013514, 20.360811, 2853.71875, 0.003839, 10.826261, 2894.913086, 0.007564, 37.756657, 3067.17041, 0.000663, 14.951328, 3095.333008, 0.000497, 9.747065, 3225.21167, 0.006817, 25.334024, 3292.527588, 0.00031, 6.108757, 3467.838379, 0.001409, 18.347599, 3496.970459, 0.000277, 9.035627, 3568.278564, 0.003093, 9.565183, 3580.02832, 0.000426, 6.253203, 3610.319336, 0.000405, 10.345025, 3745.626709, 0.007673, 30.39579, 3854.591309, 0.000366, 9.838698, 3960.500244, 0.001032, 8.943629, 4096.922363, 0.001986, 29.571772, 4344.605957, 0.001171, 18.375895, 4636.06543, 0.000192, 7.532372, 4740.554199, 0.000141, 8.080838, 4963.775391, 0.00072, 15.21875, 5052.17041, 0.000506, 13.661493, 5190.989746, 0.00033, 13.474051, 5363.831543, 0.003192, 16.007372, 5666.907227, 0.000547, 21.681572, 5785.514648, 0.000272, 17.410225, 5856.793945, 0.000424, 12.809146, 5999.619141, 0.000712, 23.289751, 6061.982422, 0.000159, 6.948643, 6133.310547, 0.000555, 21.764343, 6198.000977, 0.000275, 15.11739, 6398.456055, 0.000534, 19.121134, 6460.584473, 0.000476, 20.828266, 6547.945312, 0.000327, 14.728312, 6592.888672, 0.000478, 20.854334, 6809.273926, 0.000421, 13.029506, 7159.279297, 0.000648, 17.363531, 7281.708496, 0.000594, 14.438974, 7622.996582, 0.000485, 11.654436, 7796.046387, 0.000318, 18.364819, 7957.77832, 0.00098, 25.245853, 8075.680176, 0.000241, 12.544939, 8258.139648, 0.000415, 19.993542, 8382.685547, 0.000373, 17.95838, 8488.318359, 0.000451, 14.62117, 8729.861328, 0.00061, 11.671845, 8808.151367, 0.000388, 16.743008, 8993.515625, 0.000395, 19.689093, 9116.213867, 0.000362, 16.566931, 9183.893555, 0.000279, 17.560608, 9227.189453, 0.000321, 12.787584, 9481.896484, 0.000322, 15.641602, 9626.34082, 0.000362, 19.15506, 9799.0, 0.00063, 19.359634, 9977.422852, 0.000479, 20.871346, 10231.538086, 0.000905, 21.826389, 10503.827148, 0.00081, 15.420527, 10779.889648, 0.000573, 28.477335, 10902.540039, 0.000563, 27.15085, 11450.40332, 0.000362, 10.210472, 11621.620117, 0.000277, 21.369432, 11846.02832, 0.000211, 15.83495, 12107.112305, 0.000119, 12.342133, 12392.150391, 0.000566, 31.080952, 12437.725586, 0.000305, 14.970834, 12508.841797, 0.000299, 17.990002, 12651.585938, 0.000276, 17.490328, 13236.810547, 0.000266, 17.262772, 13565.917969, 0.000369, 23.927767, 13774.114258, 0.000478, 17.31558, 14060.231445, 0.000263, 17.338482, 14999.859375, 0.000259, 19.578373, 15720.066406, 0.000221, 18.594255, 15855.514648, 0.00021, 16.617582, 16671.019531, 0.000208, 15.744372, 16929.761719, 0.000318, 25.601883, 17942.697266, 0.000265, 20.89765, 20469.9375, 0.000293, 24.683298 ]
                            },
                            {
                                "key": "NG1GE",
                                "value": [ 10.643354, 0.003746, 4.639029, 18.489141, 0.000535, 2.520672, 26.626501, 0.000124, 1.748344, 58.919224, 0.000341, 1.568549, 76.599289, 0.012421, 2.04008, 101.283211, 0.008594, 2.514722, 112.477341, 0.01964, 2.910588, 127.101852, 0.973003, 3.474823, 140.315445, 0.502051, 5.019331, 149.884369, 0.068015, 4.454493, 173.877838, 0.009711, 4.104451, 186.450211, 0.033852, 4.61902, 203.143005, 0.023012, 3.138872, 218.915512, 0.014412, 2.861458, 239.721664, 0.010471, 6.144886, 256.045898, 0.005361, 5.281294, 282.504791, 0.004724, 4.35288, 288.852539, 0.003742, 5.174778, 300.104218, 0.015595, 6.069274, 315.130096, 0.030789, 5.204953, 337.244415, 0.107668, 9.362242, 347.726959, 0.004218, 5.478551, 361.664764, 0.018678, 4.067, 391.079102, 0.018436, 5.976617, 403.000793, 0.003434, 4.137007, 422.003479, 0.042046, 5.00079, 443.070129, 0.003094, 5.596118, 468.473877, 0.004483, 7.183145, 494.092468, 0.00462, 6.02134, 522.251038, 0.010355, 5.997253, 549.977295, 0.015773, 6.174541, 570.460266, 0.049818, 11.392701, 580.288635, 0.031002, 8.656321, 601.354736, 0.009454, 6.66208, 618.101257, 0.008681, 5.017756, 640.806885, 0.001629, 4.915373, 646.291565, 0.000756, 3.260458, 660.203979, 0.006513, 6.385855, 670.340637, 0.003678, 5.455827, 687.179688, 0.009912, 7.418857, 701.875793, 0.016089, 6.141742, 720.676514, 0.000699, 2.931367, 735.858093, 0.016386, 4.197076, 765.212952, 0.017452, 7.4316, 786.578491, 0.011258, 9.334649, 797.993591, 0.020678, 6.590762, 827.988342, 0.015295, 3.952105, 860.956604, 0.01448, 9.7537, 877.207886, 0.015105, 10.983978, 902.745972, 0.007467, 9.67322, 910.361816, 0.001218, 4.692792, 934.141296, 0.000779, 3.54337, 984.556824, 0.00103, 4.091566, 1007.47229, 0.005866, 10.008567, 1049.61084, 0.000454, 2.890938, 1081.492554, 0.007398, 6.52101, 1112.620605, 0.004592, 12.242937, 1126.675171, 0.002254, 7.013015, 1138.416016, 0.001429, 5.985831, 1165.52124, 0.000557, 3.778349, 1180.168213, 0.002817, 10.992754, 1278.113037, 0.003027, 7.870192, 1287.279907, 0.000918, 3.467278, 1328.789062, 0.002084, 4.114252, 1334.425415, 0.014524, 12.231596, 1357.85376, 0.00122, 7.584854, 1377.852051, 0.000294, 3.010051, 1401.662598, 0.000856, 5.946979, 1462.745117, 0.001419, 7.392217, 1494.239868, 0.000336, 4.099433, 1513.273438, 0.002597, 5.410124, 1528.581421, 0.002679, 10.886512, 1581.191284, 0.002349, 12.796334, 1596.965698, 0.001323, 8.344222, 1615.219971, 0.000439, 4.455635, 1652.241943, 0.003481, 9.614491, 1692.207764, 0.000678, 5.492143, 1722.76416, 0.005219, 12.074011, 1768.906494, 0.001205, 4.690528, 1798.698853, 0.000201, 2.694546, 1818.873291, 0.002202, 10.580108, 1832.631592, 0.000288, 4.00887, 1872.707031, 0.002839, 5.624271, 1894.115967, 0.000479, 4.425897, 1920.583496, 0.001122, 4.520017, 1975.039429, 0.001872, 5.063088, 2010.943848, 0.001404, 11.068364, 2029.457642, 0.000345, 3.436784, 2084.855957, 0.002852, 5.509423, 2141.424316, 0.000374, 4.476899, 2152.734619, 0.001843, 7.846952, 2222.553711, 0.000194, 3.130743, 2240.683105, 0.001824, 5.035134, 2294.146729, 0.00105, 9.379274, 2305.615723, 0.000441, 6.410256, 2376.717529, 0.001143, 9.4887, 2440.183838, 0.001119, 11.91718, 2529.29834, 0.000623, 9.839973, 2634.046143, 0.0002, 3.249941, 2647.826416, 0.000764, 7.125181, 2664.292236, 0.000242, 5.786209, 2712.018311, 0.000276, 5.62516, 2783.731689, 0.001175, 10.151264, 2815.486084, 0.000273, 4.173433, 2831.59375, 0.000457, 7.132045, 2903.02002, 0.001111, 6.167989, 2937.81543, 0.000899, 11.161695, 3003.827148, 0.000761, 10.066699, 3079.062988, 0.000214, 5.904831, 3131.224609, 0.000168, 5.011247, 3338.99585, 0.000281, 7.111662, 3366.064697, 0.000323, 6.471549, 3401.756348, 0.001084, 9.901868, 3473.660156, 0.000267, 4.794999, 3596.460449, 0.00026, 5.934813, 3635.061279, 0.000255, 6.050848, 3696.457031, 0.000211, 5.488608, 3769.39502, 0.000468, 5.516233, 3877.092773, 0.000187, 5.236563, 3922.219482, 0.000264, 5.97, 3946.342285, 0.00023, 5.142502, 3970.371826, 0.000249, 6.393024, 4034.36499, 0.000555, 5.944891, 4126.883301, 0.000343, 4.773177, 4234.467773, 0.000266, 6.034802, 4455.367676, 0.00041, 7.612881, 4552.534668, 0.000356, 7.416173, 4647.473145, 0.000264, 5.988726, 4876.740723, 0.000323, 6.657858, 5053.850586, 0.000293, 6.928444, 5434.405762, 0.000381, 4.497723, 5455.295898, 0.000191, 4.02552, 5470.380371, 0.000253, 5.878158, 5606.899902, 0.000307, 5.040766, 6441.718262, 0.000301, 6.684178, 6752.593262, 0.000248, 6.090234 ]
                            },
                            {
                                "key": "NG1NA",
                                "value": [ 36.74955, 0.00029, 3.084965, 310.642059, 0.000381, 4.499707, 393.227814, 0.00079, 3.417221, 449.43045, 0.000157, 3.24607, 501.707001, 0.000852, 7.600597, 512.683533, 0.000214, 1.978319, 541.007019, 0.002446, 5.346506, 564.58374, 0.001457, 4.797034, 598.984497, 0.000184, 2.803752, 614.008667, 0.000213, 3.678671, 659.279663, 0.000214, 3.541868, 687.858521, 0.002388, 3.880128, 726.00885, 0.000837, 5.455298, 768.388611, 0.002685, 6.895577, 790.151245, 0.003184, 6.850981, 829.199219, 0.000681, 4.55144, 926.019775, 0.000507, 4.792436, 983.998718, 0.000476, 3.332891, 991.770447, 0.000902, 5.61409, 1014.955933, 0.002625, 6.489682, 1049.924927, 0.001133, 8.521, 1079.648438, 0.003, 3.83284, 1088.225098, 0.01143, 8.273084, 1127.837402, 0.014151, 6.198263, 1141.200317, 0.014186, 6.045712, 1185.174927, 0.001291, 4.679886, 1211.731689, 0.001692, 5.268293, 1256.495605, 0.000511, 3.800561, 1266.24939, 0.031308, 14.993373, 1274.09668, 0.004314, 6.102517, 1279.794067, 0.039968, 16.621571, 1302.267578, 0.000528, 5.160646, 1456.438599, 0.044582, 4.459904, 1562.442017, 0.056558, 10.829644, 1611.845947, 0.060323, 5.354594, 1663.939697, 0.00061, 4.286701, 1731.792725, 0.010162, 10.216571, 1771.059692, 0.009655, 3.957114, 1785.718018, 0.006586, 5.227657, 1865.510986, 0.000595, 6.355453, 1902.071167, 0.000322, 5.452796, 1914.178345, 0.004028, 12.302135, 1930.162964, 0.002452, 5.349114, 1962.470459, 0.001818, 7.082714, 1981.405518, 0.044382, 16.511374, 2003.018799, 0.001064, 3.228252, 2032.131592, 0.108013, 10.13914, 2082.154541, 0.011535, 2.955446, 2085.088867, 0.00739, 3.004551, 2090.316162, 0.029517, 3.345076, 2160.020996, 0.000713, 5.558328, 2195.496094, 0.024338, 4.501739, 2270.996582, 0.020634, 15.415522, 2289.745361, 0.006413, 8.518736, 2353.885254, 0.015672, 10.100226, 2388.602295, 0.164518, 3.695616, 2479.654541, 0.150509, 13.044099, 2515.224121, 0.003713, 5.663355, 2592.546143, 0.019373, 9.157262, 2620.96875, 0.001763, 5.46836, 2627.446289, 0.00579, 9.435265, 2673.411377, 0.016477, 5.343232, 2695.973877, 0.032651, 2.895662, 2718.2771, 0.001577, 3.486661, 2733.32666, 0.000659, 5.294664, 2776.432373, 0.094574, 7.276369, 2809.566162, 0.002446, 6.417038, 2836.145264, 0.007791, 10.588927, 2859.999268, 0.006219, 8.680696, 2896.535156, 0.016511, 6.105258, 2904.348145, 0.00206, 4.46246, 2940.175049, 0.06109, 8.8384, 2997.143066, 0.030691, 5.252318, 3068.81543, 0.081989, 11.970683, 3116.515381, 0.006881, 7.010911, 3200.428711, 0.050056, 8.824127, 3252.281738, 0.039217, 5.694801, 3275.462402, 0.009793, 4.944807, 3292.919434, 0.057077, 4.468156, 3307.297852, 0.018684, 7.316094, 3348.752441, 0.001137, 5.541263, 3377.290527, 0.000378, 4.082555, 3402.386963, 0.004031, 4.7013, 3421.601562, 0.003802, 11.629033, 3466.212402, 0.021167, 8.896906, 3544.813232, 0.023946, 6.297151, 3570.008545, 0.009347, 6.46086, 3599.201172, 0.045114, 7.352688, 3653.405762, 0.02933, 15.964891, 3688.906494, 0.01369, 9.996984, 3719.149902, 0.01106, 13.409213, 3756.293457, 0.016025, 8.911854, 3808.759277, 0.04614, 7.785701, 3862.851562, 0.014588, 4.345382, 3886.930176, 0.000594, 3.139218, 3913.825928, 0.065201, 5.275935, 3941.063965, 0.006088, 8.667491, 3995.207031, 0.013147, 7.560302, 4000.739014, 0.001409, 3.268161, 4029.028564, 0.002113, 5.637499, 4042.703613, 0.021648, 7.660197, 4073.593262, 0.037918, 6.603941, 4164.065918, 0.018888, 6.012409, 4242.377441, 0.030156, 5.812253, 4263.140137, 0.000376, 3.272833, 4279.881836, 0.025506, 8.317965, 4350.881348, 0.030062, 9.032521, 4384.581055, 0.047685, 7.890636, 4416.779785, 0.000744, 4.372098, 4438.520508, 0.183912, 7.304127, 4477.669922, 0.012665, 7.824264, 4500.909668, 0.018111, 9.72471, 4533.332031, 0.019127, 7.435929, 4567.75293, 0.02206, 6.250179, 4615.058594, 0.012354, 11.08879, 4630.02002, 0.005848, 8.569617, 4646.320801, 0.006567, 9.063191, 4681.791992, 0.010635, 8.135601, 4688.769043, 0.003721, 6.246706, 4742.502441, 0.044661, 5.915798, 4784.783203, 0.000744, 4.35605, 4798.223633, 0.014225, 8.277928, 4857.78418, 0.040711, 8.319901, 4866.918457, 0.043795, 16.815619, 4888.410156, 0.011525, 6.548551, 4921.914062, 0.009205, 10.035663, 4957.259766, 0.037698, 8.248746, 5001.61084, 0.004214, 6.566106, 5018.158203, 0.012067, 7.689174, 5056.420898, 0.005653, 10.545757, 5110.390137, 0.020202, 7.270604, 5150.56543, 0.012355, 10.470016, 5178.084961, 0.021678, 6.671276, 5233.604004, 0.000755, 4.37969, 5260.237305, 0.067376, 8.583921, 5293.699707, 0.017038, 6.98693, 5329.769531, 0.057199, 9.388181, 5397.165039, 0.000429, 3.397382, 5423.722168, 0.013195, 7.562828, 5506.058594, 0.008953, 10.90949, 5520.630371, 0.010489, 5.51309, 5558.098633, 0.002356, 5.884122, 5580.373535, 0.031736, 9.396197, 5635.505859, 0.00184, 3.510017, 5671.634766, 0.024626, 10.061042, 5711.713867, 0.001281, 4.968414, 5742.69043, 0.023866, 9.394185, 5794.106934, 0.004752, 7.973725, 5803.623047, 0.001733, 5.153087, 5809.607422, 0.021568, 10.208331, 5844.375, 0.00327, 7.539435, 5854.631348, 0.003725, 8.931565, 5865.074219, 0.010785, 7.703264, 5884.998535, 0.009804, 6.413967, 5925.349121, 0.006917, 12.899283, 5940.299805, 0.006313, 6.558656, 5989.365723, 0.003273, 9.680532, 6025.363281, 0.024621, 7.336946, 6070.610352, 0.007031, 10.938993, 6090.225098, 0.016277, 8.329371, 6127.492188, 0.003257, 5.244599, 6146.60498, 0.010389, 6.051466, 6181.158203, 0.023448, 7.19233, 6199.085938, 0.001603, 6.531338, 6283.192871, 0.009457, 7.235906, 6311.232422, 0.009855, 13.353148, 6352.746582, 0.000399, 3.3554, 6359.10791, 0.001682, 8.527503, 6401.737793, 0.000991, 2.472294, 6428.536133, 0.012794, 7.986345, 6443.824219, 0.000806, 4.490719, 6458.285645, 0.001497, 6.754656, 6482.077637, 0.023603, 15.503839, 6520.239746, 0.002207, 7.157735, 6542.638672, 0.000352, 4.327361, 6567.199707, 0.006871, 11.297359, 6613.20752, 0.003281, 11.648846, 6658.793457, 0.00903, 11.70145, 6676.98877, 0.009244, 10.219689, 6716.890137, 0.004689, 6.607971, 6772.346191, 0.006531, 10.279629, 6787.690918, 0.000264, 2.905236, 6793.111816, 0.010373, 6.879587, 6844.964355, 0.004411, 7.448457, 6923.223145, 0.009302, 13.527989, 6942.708984, 0.011098, 11.5751, 6975.249023, 0.011385, 11.146208, 6997.053711, 0.001778, 6.030086, 7025.898926, 0.007756, 13.142129, 7065.282715, 0.005031, 6.111811, 7082.481445, 0.003512, 11.651741, 7090.034668, 0.004468, 6.647038, 7162.475098, 0.004182, 12.177733, 7183.751465, 0.006987, 14.568695, 7288.515625, 0.005534, 12.426023, 7347.998047, 0.006776, 7.22642, 7421.824219, 0.002381, 11.285638, 7457.625488, 0.0017, 10.742005, 7503.959961, 0.006168, 14.152944, 7548.313477, 0.002136, 8.70075, 7571.166992, 0.001097, 3.596362, 7617.73584, 0.001938, 7.001162, 7679.390137, 0.00307, 10.76314, 7718.399414, 0.003291, 10.896411, 7799.56543, 0.008019, 3.044441, 7839.564941, 0.00213, 7.357177, 7957.23877, 0.007274, 5.202384, 8077.34375, 0.003272, 12.508149, 8092.104004, 0.00087, 9.154576, 8119.925293, 0.007905, 7.756855, 8193.397461, 0.000658, 8.977364, 8241.137695, 0.003228, 12.854416, 8260.251953, 0.0012, 9.732215, 8303.344727, 0.001291, 9.673802, 8330.420898, 0.001807, 4.020413, 8356.078125, 0.003652, 11.685265, 8400.268555, 0.000952, 5.794251, 8527.828125, 0.001115, 9.027003, 8600.97168, 0.001818, 10.952138, 8653.483398, 0.000233, 2.394682, 8665.259766, 0.018023, 19.66345, 8735.556641, 0.001163, 7.701044, 8905.014648, 0.005221, 14.337659, 8945.25, 0.002716, 10.915721, 8967.268555, 0.000731, 7.790838, 8999.526367, 0.001814, 11.749421, 9047.167969, 0.003283, 4.527232, 9124.595703, 0.002296, 12.942422, 9153.551758, 0.000212, 3.645401, 9181.398438, 0.001368, 8.774473, 9227.861328, 0.000311, 4.143795, 9242.295898, 0.005421, 16.356352, 9291.231445, 0.000502, 7.333971, 9332.939453, 0.000523, 8.193158, 9568.586914, 0.001889, 13.494223, 9597.143555, 0.00196, 13.251904, 9670.042969, 0.001651, 12.493409, 9705.787109, 0.000763, 7.502485, 9717.84082, 0.00123, 10.1408, 9779.607422, 0.001427, 10.47351, 9826.44043, 0.000543, 7.901998, 9895.382812, 0.001472, 12.703793, 9986.454102, 0.000401, 4.978745, 10247.441406, 0.000449, 5.686861, 10287.994141, 0.000787, 5.747686, 10382.307617, 0.003215, 11.064628, 10441.628906, 0.000659, 9.172651, 10524.225586, 0.000223, 5.311334, 10556.894531, 0.000234, 5.406697, 10735.654297, 0.000217, 5.555073, 10793.433594, 0.000461, 8.268348, 10987.724609, 0.001881, 13.500834, 11144.628906, 0.000232, 4.956259, 11250.328125, 0.000546, 8.518947, 11403.226562, 0.000349, 7.749933, 11447.222656, 0.000326, 7.182574, 11511.217773, 0.000364, 8.469364, 11673.453125, 0.000295, 6.147526, 11797.248047, 0.000371, 7.28409, 12098.941406, 0.000238, 6.080153, 13350.77832, 0.000294, 8.163409 ]
                            },
                            {
                                "key": "PK1DIN",
                                "value": [ 87.333733, 0.000252, 0.905649, 117.438858, 0.00038, 2.210192, 127.473686, 0.000842, 1.471121, 151.002014, 0.230047, 0.388752, 276.246552, 0.011178, 0.283545, 278.788666, 0.003276, 0.32997, 301.690979, 0.00072, 2.634092, 411.975647, 0.005415, 0.650705, 422.623199, 0.010716, 1.140144, 452.984436, 0.000398, 1.572657, 562.389099, 0.003281, 1.464316, 570.549438, 0.002995, 1.510909, 686.132812, 0.000507, 1.989196, 701.879028, 0.001124, 2.478392, 707.903442, 0.000902, 1.405714, 871.644653, 0.000946, 2.635617 ]
                            },
                            {
                                "key": "PK1GE",
                                "value": [ 87.302467, 0.171719, 0.870815, 174.220398, 0.015264, 1.731874, 202.388199, 0.000611, 3.884876, 261.121338, 0.010589, 1.989566, 303.31662, 0.006892, 4.809877, 336.695251, 0.002227, 4.597797, 436.063141, 0.00149, 2.354766, 479.215698, 0.000746, 4.062463, 502.671173, 0.001078, 5.359585, 526.029297, 0.000486, 3.262778, 545.063843, 0.000417, 4.096349, 570.825012, 0.000943, 4.95505, 611.119629, 0.000347, 1.241014, 675.409973, 0.000491, 3.270301, 698.43457, 0.000847, 1.599818, 786.499329, 0.000525, 2.401945, 874.088074, 0.001527, 1.837049, 1049.131958, 0.000582, 3.077851, 1133.546143, 0.000862, 2.370162, 1217.069458, 0.000852, 1.602337, 1230.003174, 0.000629, 3.029123, 1303.279663, 0.000616, 2.95525, 1391.354126, 0.000352, 2.49235, 1475.292114, 0.000215, 2.672688, 1567.743286, 0.000268, 2.27163 ]
                            },
                            {
                                "key": "PK1LOWTA",
                                "value": [ 87.194313, 0.005689, 1.028518, 118.96312, 0.0047, 8.149368, 140.51535, 0.019067, 15.051038, 151.614151, 0.009813, 5.456524, 189.148987, 0.003767, 5.804753, 276.11264, 0.075121, 5.307241, 278.644562, 0.001632, 4.2961, 307.553192, 0.000708, 5.161332, 422.331726, 0.112766, 3.17611, 494.683014, 0.004017, 11.745793, 551.726196, 0.001025, 1.369685, 558.734924, 0.021455, 7.650682, 561.721863, 0.004839, 2.449425, 627.516052, 0.002268, 10.533241, 679.13855, 0.000408, 4.397565, 707.450317, 0.050657, 3.601944, 720.23645, 0.008298, 4.21309, 753.837952, 0.000646, 4.196707, 778.297424, 0.00146, 9.597632, 830.066345, 0.004777, 6.056779, 855.230347, 0.00253, 4.427017, 974.13916, 0.004037, 7.389787, 994.278687, 0.000666, 3.966422, 1003.054138, 0.001661, 5.044429, 1013.301941, 0.004812, 8.381506, 1033.337036, 0.001768, 6.66938, 1098.834961, 0.000444, 7.074106, 1126.007202, 0.000759, 5.395182, 1138.930664, 0.003208, 11.268506, 1149.125244, 0.003662, 5.801169, 1221.944824, 0.001636, 5.414069, 1244.526489, 0.001313, 5.744823, 1268.316406, 0.006549, 6.391598, 1299.765503, 0.0064, 7.081611, 1341.69751, 0.000608, 5.438026, 1380.778442, 0.001382, 1.016185, 1422.938599, 0.001524, 6.161314, 1462.145874, 0.000687, 5.331603, 1490.201904, 0.000698, 5.310245, 1513.363892, 0.00135, 4.715705, 1554.558105, 0.000653, 5.260469, 1636.16272, 0.000631, 4.414762, 1658.702637, 0.001692, 3.964328, 1680.721802, 0.000474, 4.995838, 1699.733398, 0.00026, 3.795341, 1756.745972, 0.00295, 5.545279, 1833.738281, 0.000672, 6.570936, 1873.603516, 0.000769, 5.243538, 1894.688599, 0.000593, 4.353065, 1909.674316, 0.000811, 5.567805, 1937.061279, 0.000158, 1.064222, 1942.777954, 0.001645, 4.925747, 1970.848389, 0.000469, 5.249094, 1983.812012, 0.000399, 6.843004, 2037.99707, 0.001336, 4.87633, 2068.688232, 0.001074, 4.473162, 2126.619141, 0.002824, 5.5, 2145.205566, 0.000643, 5.140721, 2170.976318, 0.000591, 5.055048, 2199.770996, 0.000753, 8.193869, 2301.589844, 0.000228, 4.511777, 2338.588135, 0.002359, 5.30801, 2361.025146, 0.00118, 4.573096, 2397.515869, 0.000433, 4.341442, 2423.102295, 0.002157, 5.213149, 2439.779053, 0.000658, 5.722827, 2506.695312, 0.000957, 4.351455, 2544.427002, 0.000487, 4.846808, 2556.612061, 0.000253, 4.040583, 2570.024902, 0.000275, 4.037857, 2596.991943, 0.000385, 6.767751, 2649.077393, 0.000583, 5.405288, 2711.852051, 0.000288, 6.156761, 2746.045166, 0.000311, 6.26118, 2759.882324, 0.000206, 5.443436, 2813.826416, 0.000138, 3.188498, 2852.32959, 0.000296, 6.212371, 2898.921631, 0.00036, 6.629092, 2911.594971, 0.00042, 6.858346, 2988.959473, 0.000259, 4.204583, 3016.357178, 0.000254, 5.360162, 3135.370605, 0.000309, 5.84322, 3152.827393, 0.000396, 6.830415, 3213.686279, 0.00022, 3.722243, 3231.793457, 0.000186, 5.227586, 3404.218018, 0.000479, 6.832215, 3417.686523, 0.000488, 7.273346, 3505.054199, 0.000286, 6.137034, 3533.558594, 0.000245, 4.52874, 3549.894043, 0.00019, 5.270673, 3617.805176, 0.000438, 7.042473, 3894.0, 0.000308, 6.298097, 3961.0354, 0.000232, 5.698465, 4150.976562, 0.000187, 5.24187, 4440.083496, 0.000189, 5.257112, 4783.48584, 0.000205, 5.665597 ]
                            },
                            {
                                "key": "gbell_1-1_ff",
                                "value": [ 421.464569, 0.016121, 0.999971, 495.50882, 0.007077, 7.992257, 525.707031, 0.002546, 7.185756, 579.392883, 0.000564, 7.828952, 678.437439, 0.000263, 4.087176, 975.32196, 0.000315, 7.449343, 1034.52002, 0.001353, 0.498577, 1134.045288, 0.005843, 2.607467, 1360.12793, 0.00035, 8.489037, 1530.468262, 0.000582, 7.907355, 1709.209839, 0.000541, 8.737938, 1831.487793, 0.005298, 3.36731, 1907.236206, 0.02002, 2.431227, 2006.995239, 0.000214, 2.280581, 2065.658447, 0.007875, 8.353326, 2123.000244, 0.003913, 3.88137, 2183.676758, 0.016607, 9.199646, 2265.006348, 0.000808, 10.011852, 2470.040527, 0.000783, 8.666781, 2506.564697, 0.001334, 12.301148, 2615.194824, 0.00115, 9.125075, 2738.533936, 0.002644, 11.176446, 2800.054932, 0.001211, 3.02404, 2872.536377, 0.018548, 5.11977, 2951.480225, 0.000317, 6.543404, 3069.647949, 0.007779, 8.498044, 3134.231445, 0.009445, 10.366796, 3208.725342, 0.00016, 6.197637, 3294.460449, 0.022123, 9.865648, 3360.859375, 0.000622, 7.786613, 3394.363037, 0.000219, 4.313716, 3505.99585, 0.00051, 9.254506, 3542.410645, 0.001273, 11.236372, 3553.752197, 0.001092, 8.930584, 3622.228271, 0.014208, 7.89919, 3683.123535, 0.0044, 7.271105, 3754.084961, 0.007089, 15.781894, 3773.643799, 0.003985, 11.791144, 3811.484619, 0.002871, 5.51667, 3856.266357, 0.00268, 10.354895, 3920.818115, 0.03003, 7.189362, 4007.029297, 0.003878, 11.236979, 4069.906982, 0.012565, 7.364107, 4154.643555, 0.002523, 10.676221, 4228.165039, 0.001152, 7.675819, 4284.949219, 0.017044, 15.123556, 4338.568848, 0.005348, 10.184195, 4409.868164, 0.001044, 8.886078, 4493.850098, 0.00296, 11.42733, 4519.585449, 0.007278, 10.91193, 4617.477051, 0.001511, 10.521571, 4776.678223, 0.001052, 6.674153, 4973.986816, 0.000633, 8.276767, 5048.720703, 0.004023, 11.997374, 5100.928223, 0.008061, 10.646199, 5134.489258, 0.002932, 11.078234, 5147.044434, 0.003, 10.199788, 5198.349121, 0.004952, 9.590877, 5219.67041, 0.010531, 11.212733, 5242.628418, 0.012093, 14.084716, 5339.080078, 0.001647, 9.769854, 5400.65918, 0.00099, 8.774296, 5480.572754, 0.002003, 10.269231, 5562.320801, 0.001256, 9.521786, 5648.212891, 0.00379, 12.42373, 5730.873535, 0.003149, 11.229517, 5800.327637, 0.003097, 10.751705, 5824.944824, 0.005523, 12.766673, 5858.791504, 0.000588, 6.732087, 5915.813477, 0.008433, 8.879889, 5961.390625, 0.000993, 8.78011, 6047.758301, 0.001777, 11.746849, 6101.047852, 0.001546, 11.614255, 6169.082031, 0.002887, 12.840084, 6496.812012, 0.001198, 11.208465, 6744.822266, 0.000585, 9.413475, 6799.49707, 0.000322, 7.478495, 6852.414062, 0.000616, 9.493222, 6947.768066, 0.000219, 5.716385, 7095.515625, 0.003093, 14.002843, 7126.62793, 0.001884, 13.646192, 7271.499023, 0.000336, 8.464024, 7418.038574, 0.001327, 12.375666, 7526.937988, 0.001138, 11.922813, 7664.490234, 0.000464, 7.167134, 7777.073242, 0.000307, 5.568218, 7851.543945, 0.001333, 9.876977, 8033.534668, 0.001043, 10.614106, 8087.424805, 0.001313, 10.59292, 8151.297363, 0.001488, 13.056947, 8321.571289, 0.001191, 11.104103, 8849.631836, 0.0006, 10.074077, 8898.633789, 0.000973, 11.424352, 8944.821289, 0.001734, 11.387327, 9258.710938, 0.001717, 11.114913, 9689.948242, 0.001469, 12.167935, 10881.28125, 0.002095, 11.304838, 10993.463867, 0.001272, 12.295497 ]
                            },
                            {
                                "key": "gbell_1-1_pp",
                                "value": [ 366.841156, 0.000217, 3.698793, 421.536835, 0.021272, 0.845459, 464.295288, 0.005594, 9.006618, 482.388123, 0.013761, 7.179456, 523.565918, 0.001698, 6.612149, 561.506104, 0.001347, 9.030378, 841.796692, 0.000409, 4.60023, 1034.542603, 0.000957, 0.569846, 1134.328003, 0.001761, 2.407791, 1503.711304, 0.000219, 7.089361, 1830.942383, 0.001189, 1.696824, 1907.298706, 0.004882, 2.288094, 2006.887207, 0.000199, 1.726466, 2069.462158, 0.001536, 10.953032, 2871.661377, 0.000453, 4.665748, 3073.190674, 0.000387, 8.213103, 3620.908447, 0.000243, 6.073471, 3787.427002, 0.000157, 3.859616 ]
                            },
                            {
                                "key": "gbell_1-2_ff",
                                "value": [ 608.240356, 0.000546, 6.440103, 706.626465, 0.010641, 2.505574, 766.095093, 0.001063, 9.241152, 781.135376, 0.000731, 6.917985, 895.35968, 0.002017, 11.906215, 1029.503662, 0.000798, 5.543486, 1116.332031, 0.000334, 6.465936, 1265.9104, 0.000356, 8.514435, 1412.842041, 0.000548, 7.829444, 1601.12207, 0.000397, 8.445913, 1831.575439, 0.002357, 3.033506, 2007.243408, 0.023568, 4.960959, 2064.680176, 0.005498, 10.504508, 2387.848145, 0.00032, 7.375203, 2457.627197, 0.000874, 9.579334, 2990.629639, 0.00029, 7.801148, 3232.336426, 0.000566, 8.828081, 3243.383301, 0.000356, 6.103347, 3308.291748, 0.0061, 7.276264, 3683.487061, 0.011305, 10.97771, 3748.601318, 0.000202, 5.427189, 3813.160156, 0.001115, 9.52415, 3888.863525, 0.005539, 11.770066, 3939.289062, 0.000587, 8.082967, 4032.206055, 0.002545, 11.483256, 4086.709961, 0.000552, 7.643304, 4355.561523, 0.000621, 9.50678, 4607.40625, 0.000891, 8.826936, 4751.851074, 0.000283, 7.387567, 4894.428223, 0.000705, 9.327983, 4963.533691, 0.000745, 10.328475, 5089.791504, 0.001192, 9.167905, 5131.125977, 0.002187, 11.047768, 5216.553223, 0.004312, 13.197239, 5235.399902, 0.002265, 9.852456, 5372.749512, 0.000654, 8.040077, 5386.619141, 0.000226, 5.656139, 5405.034668, 0.000327, 6.424804, 5447.339355, 0.000626, 10.165395, 5644.241211, 0.001368, 10.03608, 5716.758301, 0.002587, 12.305395, 5786.664062, 0.003636, 12.89065, 5799.431641, 0.002045, 10.934539, 5831.584473, 0.001183, 7.844014, 5872.889648, 0.003965, 11.13891, 5927.085938, 0.001093, 9.179301, 6096.43457, 0.000718, 10.843603, 6190.644531, 0.000429, 7.001459, 7018.422363, 0.001186, 11.845199, 7314.138184, 0.000468, 9.505863, 7407.056641, 0.001374, 10.325304, 7423.454102, 0.000465, 7.645167, 7489.395996, 0.018354, 10.46005, 7686.345703, 0.000671, 10.454913, 8168.566406, 0.00148, 11.184269, 8275.442383, 0.001969, 9.09008, 8777.826172, 0.004595, 13.429509, 8808.52832, 0.003191, 12.195432 ]
                            },
                            {
                                "key": "gbell_1-2_pp",
                                "value": [ 216.630234, 0.00039, 6.797748, 706.616089, 0.012494, 2.390391, 805.058716, 0.00067, 8.021994, 816.564697, 0.000656, 7.900831, 907.812378, 0.001155, 9.535742, 933.21167, 0.000505, 7.346517, 981.010742, 0.000857, 7.099877, 1028.814697, 0.002135, 7.407975, 1154.516724, 0.000654, 9.560045, 1411.940918, 0.00035, 5.112812, 1831.194458, 0.000805, 3.767221, 2007.14624, 0.004707, 4.65167, 2059.108398, 0.000819, 8.769399, 3307.903076, 0.002124, 5.196733, 3887.830322, 0.00077, 11.038455 ]
                            },
                            {
                                "key": "gbell_2-1_ff",
                                "value": [ 429.132751, 0.005877, 0.823725, 501.834686, 0.001219, 9.978307, 530.407715, 0.001111, 8.05751, 570.872925, 0.004149, 12.118111, 585.311035, 0.003738, 12.212043, 612.804321, 0.002083, 7.129009, 623.925354, 0.00164, 7.01149, 668.470947, 0.003801, 10.678234, 708.605591, 0.000853, 6.177632, 732.673645, 0.000605, 8.239377, 765.793091, 0.000861, 10.766575, 856.625977, 0.000301, 4.18372, 903.489502, 0.000243, 6.885625, 948.930603, 0.000264, 1.787633, 1051.036011, 0.009289, 0.644627, 1132.747803, 0.003905, 4.788296, 1305.993896, 0.000688, 10.188077, 1432.129272, 0.000738, 10.59127, 1517.171753, 0.001333, 9.786386, 1551.932739, 0.000625, 7.211368, 1640.669067, 0.002331, 9.950074, 1688.130737, 0.000994, 9.806168, 1722.449219, 0.00147, 9.713524, 1750.214233, 0.002151, 10.797619, 1819.324463, 0.005824, 11.049843, 1849.634033, 0.009168, 5.39885, 1868.944336, 0.011501, 13.978209, 1907.434692, 0.003066, 12.11703, 2022.085938, 0.010971, 10.789821, 2071.10498, 0.00158, 9.675223, 2136.559326, 0.000404, 7.31128, 2221.596436, 0.00221, 10.477781, 2264.878662, 0.009647, 15.400698, 2302.718994, 0.003092, 8.708989, 2423.297119, 0.002462, 10.707382, 2475.426025, 0.000537, 8.767863, 2548.086182, 0.000321, 6.435306, 2675.789307, 0.005759, 7.354331, 2728.154297, 0.006933, 6.84443, 2775.245361, 0.001193, 8.275674, 2891.620361, 0.007305, 8.503894, 2962.484863, 0.000963, 6.18259, 2994.195068, 0.008413, 10.984002, 3096.419434, 0.007654, 7.007076, 3179.945801, 0.00119, 9.16362, 3268.655029, 0.000908, 6.949571, 3341.352051, 0.00792, 9.010153, 3398.349365, 0.001852, 10.586664, 3446.942383, 0.002208, 10.226295, 3509.466064, 0.001465, 11.521231, 3555.70166, 0.000352, 6.85163, 3598.676025, 0.000159, 4.889715, 3623.737305, 0.000688, 8.593926, 3675.853027, 0.007793, 8.190959, 3744.939453, 0.003012, 9.673597, 3871.922852, 0.001328, 10.462595, 4032.616211, 0.009, 11.742744, 4058.189697, 0.013808, 16.768524, 4102.203125, 0.000817, 9.530545, 4158.30127, 0.000264, 7.667639, 4281.508301, 0.005324, 10.299672, 4358.733398, 0.002922, 11.070963, 4466.750488, 0.001331, 11.411155, 4533.647949, 0.00364, 7.919566, 4823.162109, 0.000219, 5.453437, 4912.089355, 0.006769, 8.577385, 5147.216797, 0.001216, 10.122639, 5201.923828, 0.001012, 8.63215, 5311.544922, 0.002963, 11.100356, 5512.473145, 0.004801, 11.291761, 5601.071777, 0.002461, 8.890227, 5774.79834, 0.000237, 6.061053, 5841.739746, 0.000979, 8.749218, 5857.901855, 0.00109, 8.523317, 5879.148438, 0.000911, 10.52881, 6043.730469, 0.003555, 10.850052, 6205.275391, 0.001017, 7.92275, 6256.186035, 0.001196, 12.333095, 6358.965332, 0.003257, 10.688099, 6759.797363, 0.00126, 11.129923, 7449.597168, 0.001974, 13.87191, 7542.471191, 0.000621, 10.274999, 7733.834473, 0.000508, 9.03571, 7762.670898, 0.004423, 16.5748, 8032.329102, 0.001459, 12.289925, 8175.706543, 0.001806, 12.822937, 8642.866211, 0.0037, 13.502996 ]
                            },
                            {
                                "key": "gbell_2-1_pp",
                                "value": [ 429.141602, 0.011222, 0.974539, 500.70163, 0.001706, 11.281316, 532.187622, 0.001083, 6.914524, 562.577209, 0.001941, 9.980091, 587.289734, 0.007643, 12.355725, 618.03656, 0.005773, 8.343657, 629.327148, 0.003597, 7.614702, 655.828064, 0.005332, 9.603212, 678.076172, 0.006289, 12.697366, 712.732849, 0.001179, 9.801106, 753.376038, 0.000738, 10.379269, 857.627869, 0.000574, 1.847551, 1050.997803, 0.003475, 0.671449, 1132.798218, 0.000711, 3.087487, 1513.849487, 0.000726, 8.246822, 1655.495239, 0.000269, 6.852235, 1760.431763, 0.000515, 7.197933, 1787.873291, 0.001043, 11.513032, 1852.553833, 0.007482, 7.872292, 2018.43689, 0.00534, 7.946162, 2100.002686, 0.000351, 7.451661, 2300.17334, 0.002816, 11.748398, 2672.307617, 0.001046, 6.878773, 2724.808105, 0.000608, 5.159232, 2799.470703, 0.000301, 6.315888, 2889.203125, 0.003065, 9.175591, 2985.814941, 0.000246, 5.814877, 3095.857666, 0.000453, 5.201689, 3333.257324, 0.000208, 5.466519, 3672.618652, 0.000326, 8.021411 ]
                            },
                            {
                                "key": "gbell_2-2_ff",
                                "value": [ 312.511871, 0.001853, 7.456143, 353.029785, 0.000708, 8.061666, 477.753204, 0.000862, 10.548962, 903.175781, 0.004904, 9.946701, 948.157043, 0.022951, 2.435988, 1015.528503, 0.002446, 10.693517, 1037.123535, 0.002232, 10.467896, 1051.4021, 0.001674, 9.910553, 1111.376099, 0.001735, 10.34707, 1247.154785, 0.000855, 8.461922, 1277.167358, 0.000883, 8.525579, 1308.104126, 0.000728, 8.122594, 1510.577881, 0.000358, 6.995065, 2234.622559, 0.024906, 7.808949, 2367.923828, 0.001267, 11.180565, 2475.057861, 0.000518, 7.768269, 2499.637207, 0.000776, 9.040146, 2675.493164, 0.002096, 10.67109, 2717.283936, 0.002503, 10.741804, 2758.710205, 0.007664, 13.11677, 2807.247314, 0.007019, 12.930456, 2927.265625, 0.001036, 8.984794, 2964.470459, 0.000877, 10.471087, 3079.160645, 0.001207, 10.6855, 3095.22583, 0.000854, 8.967029, 3199.971924, 0.000463, 9.318134, 3314.60498, 0.000433, 7.899054, 3546.748291, 0.000399, 8.138567, 3608.012451, 0.000696, 10.399575, 3655.847168, 0.001033, 10.666177, 3879.889893, 0.000338, 6.492287, 3905.250488, 0.000309, 5.812879, 3934.70166, 0.00079, 8.471011, 3980.446289, 0.00709, 12.731034, 4005.768555, 0.000433, 6.353384, 4029.848145, 0.001845, 10.757303, 4055.287354, 0.002364, 10.620815, 4075.345703, 0.00127, 9.836616, 4243.056152, 0.000229, 7.359972, 5061.237793, 0.000461, 9.164459, 5303.633789, 0.000565, 7.582991, 5520.84375, 0.001537, 9.847141, 5548.32959, 0.001367, 9.458696, 5607.618652, 0.001747, 9.998149, 5666.54834, 0.001536, 9.703512, 5685.104004, 0.002231, 11.232838, 5858.525879, 0.001836, 10.279943, 5909.106934, 0.000649, 9.598313, 5995.980469, 0.001718, 10.837424, 6116.617676, 0.001195, 12.355545, 6253.27002, 0.000544, 9.786156, 6355.834473, 0.000451, 9.443511, 6530.702637, 0.001756, 12.828271, 6780.214355, 0.000279, 6.596068, 7481.386719, 0.000214, 6.758012, 7798.572754, 0.000606, 7.731209, 7925.708008, 0.000849, 8.766722, 7968.290527, 0.000846, 8.848726 ]
                            },
                            {
                                "key": "gbell_2-2_pp",
                                "value": [ 300.297516, 0.000957, 8.702455, 333.323639, 0.001069, 5.317708, 357.424988, 0.002378, 10.633915, 897.345703, 0.002442, 8.458611, 948.83551, 0.037128, 1.921516, 985.95105, 0.003267, 8.079664, 1029.5896, 0.007263, 13.30396, 1064.030151, 0.000557, 5.787983, 1102.484375, 0.003028, 11.146209, 1202.659058, 0.001641, 7.272453, 1244.143677, 0.001435, 7.334898, 1305.542969, 0.000717, 8.089054, 1352.381226, 0.000787, 8.528945, 1896.10376, 0.000318, 6.02703, 2234.562012, 0.002529, 8.470316, 2536.037109, 0.000441, 8.619069, 2725.697021, 0.00476, 12.106386, 2840.12793, 0.000234, 2.304607, 3781.956787, 0.000298, 4.152444, 4354.039062, 0.000816, 8.846039, 4727.376465, 0.000332, 4.527893, 5674.964355, 0.000373, 5.247461, 7564.785156, 0.000283, 4.335894, 8507.663086, 0.000187, 5.57927, 9454.428711, 0.000203, 3.915229 ]
                            },
                            {
                                "key": "gbell_3-1_ff",
                                "value": [ 444.088348, 0.002555, 0.576176, 490.52475, 0.00114, 3.629179, 529.7052, 0.000591, 7.590554, 570.018799, 0.003155, 13.514012, 611.807312, 0.001824, 8.296068, 644.978088, 0.00125, 6.396178, 667.367249, 0.0022, 11.4851, 681.644043, 0.004167, 11.823887, 721.768982, 0.000851, 8.591344, 763.195557, 0.001082, 11.160962, 884.513306, 0.000215, 6.425447, 1073.16687, 0.000313, 1.113667, 1155.595215, 0.001772, 1.38036, 1235.772339, 0.004953, 4.349216, 1428.138916, 0.000579, 9.327001, 1517.440674, 0.000801, 8.324755, 1546.84729, 0.000721, 8.381357, 1557.836548, 0.001011, 8.967682, 1615.101929, 0.00082, 10.076851, 1687.690674, 0.000276, 7.250731, 1749.811157, 0.000998, 11.178572, 1835.396606, 0.000691, 8.010892, 1977.821777, 0.012059, 5.568011, 2091.369873, 0.00251, 13.844461, 2131.586426, 0.00062, 8.107949, 2172.519531, 0.020065, 3.646608, 2335.321289, 0.001975, 10.239837, 2385.706299, 0.000875, 9.015443, 2408.906738, 0.003473, 12.531203, 2456.18457, 0.015254, 10.605763, 2467.783691, 0.016179, 14.702397, 2552.929443, 0.000381, 5.573802, 2586.739258, 0.000203, 5.038809, 2693.193604, 0.000437, 8.427789, 2852.94458, 0.000282, 3.722716, 2924.498047, 0.012084, 14.08316, 2966.819824, 0.000229, 5.578988, 2993.3125, 0.00234, 10.609615, 3009.756104, 0.002439, 10.687316, 3024.708984, 0.003298, 11.073611, 3047.477539, 0.003154, 11.232585, 3134.028076, 0.003024, 7.309344, 3144.962158, 0.02487, 10.409913, 3194.893066, 0.000845, 7.421102, 3271.851562, 0.001313, 8.895947, 3384.768799, 0.001822, 10.068007, 3534.843994, 0.000347, 7.399485, 3642.833984, 0.007517, 12.009801, 3656.832031, 0.007816, 13.158662, 3873.084229, 0.001448, 9.58094, 4041.710205, 0.003701, 9.661352, 4157.34375, 0.000692, 9.657403, 4245.772949, 0.008918, 12.895817, 4335.785645, 0.003285, 12.134396, 4388.334473, 0.020697, 8.593317, 4434.647949, 0.002085, 4.141824, 4476.504395, 0.002217, 8.035284, 4601.000977, 0.00092, 5.745942, 4871.963867, 0.007915, 14.300487, 4925.771484, 0.000989, 3.006521, 5007.240234, 0.003178, 15.284553, 5065.729004, 0.002061, 10.834014, 5078.471191, 0.002453, 11.292055, 5188.913574, 0.006482, 11.972234, 5236.541504, 0.001411, 9.938614, 5395.035645, 0.001329, 8.010312, 5504.898438, 0.002107, 10.376422, 5547.415527, 0.001608, 11.127937, 5646.012695, 0.000528, 9.434186, 5763.323242, 0.000976, 9.477044, 5809.594727, 0.003051, 12.553503, 5941.588867, 0.004645, 11.657629, 6023.280762, 0.00071, 8.069934, 6557.071777, 0.000763, 8.234108, 6737.152344, 0.001032, 11.585558, 7434.84668, 0.001646, 13.331992, 7513.52832, 0.001213, 9.20469, 7664.86377, 0.00082, 9.907307, 7834.769531, 0.001161, 10.128722, 8032.251465, 0.002549, 13.010237, 8697.800781, 0.001227, 11.326392, 8896.334961, 0.001628, 12.774166, 10169.003906, 0.000866, 10.740531 ]
                            },
                            {
                                "key": "gbell_3-1_pp",
                                "value": [ 443.900879, 0.003535, 0.748019, 490.414551, 0.000923, 2.192055, 561.64386, 0.001634, 10.140913, 613.881287, 0.001157, 6.492333, 649.665588, 0.005545, 7.646713, 832.8703, 0.000602, 8.807525, 886.631287, 0.00036, 1.729393, 1041.271484, 0.000267, 3.996215, 1072.919067, 0.000434, 1.406891, 1156.12146, 0.004206, 0.963127, 1235.710938, 0.003583, 3.035417, 1513.095581, 0.000571, 7.732725, 1598.331177, 0.000162, 4.937796, 1677.342285, 0.000179, 5.141267, 1977.213257, 0.020981, 5.266306, 2171.610107, 0.00089, 3.419021, 2348.021484, 0.000296, 8.037117, 2470.345215, 0.001178, 8.200539, 2542.961426, 0.00071, 5.37984, 2915.660156, 0.000669, 8.796202, 3133.691406, 0.001503, 9.660157, 3270.035889, 0.000464, 7.167227 ]
                            },
                            {
                                "key": "gbell_3-2_ff",
                                "value": [ 334.055542, 0.003452, 6.45665, 354.744324, 0.003245, 11.29296, 398.248657, 0.004056, 8.020439, 452.086792, 0.001903, 9.640762, 976.471191, 0.000388, 6.318036, 1042.322144, 0.015103, 1.979892, 1073.471802, 0.041837, 1.543133, 1250.72876, 0.001538, 9.709139, 1279.832031, 0.002081, 8.804895, 1308.395508, 0.001357, 9.443627, 1319.588623, 0.001166, 8.090027, 1398.200073, 0.000782, 8.650634, 1510.919067, 0.000672, 7.951995, 1696.18103, 0.000373, 8.614672, 2112.423096, 0.000349, 6.141436, 2143.618164, 0.000477, 4.458333, 2381.033691, 0.000462, 7.889363, 2453.55249, 0.000295, 6.51622, 2582.608154, 0.001073, 2.447266, 2718.0354, 0.000217, 6.692762, 2798.456055, 0.002468, 12.000848, 2854.180176, 0.014921, 5.431544, 2952.766113, 0.000908, 9.204092, 3260.34082, 0.000275, 7.403344, 3311.687256, 0.000377, 8.398057, 3366.806396, 0.000446, 8.708276, 4433.763184, 0.012277, 3.773006, 4923.48291, 0.005231, 9.096667, 5504.083984, 0.000793, 7.068381, 5568.32666, 0.001113, 10.071836, 5637.445312, 0.000841, 11.046576, 5790.584961, 0.003136, 14.306399, 5825.355469, 0.002527, 13.332824, 5910.108398, 0.002254, 12.800541, 6089.32666, 0.005326, 13.256796, 6434.879883, 0.002375, 11.714684, 6504.001953, 0.002248, 11.794356, 6585.080078, 0.000603, 8.594856, 6760.026855, 0.000874, 11.129996, 6783.801758, 0.001569, 12.895069, 6844.226562, 0.000966, 9.71591, 6887.199707, 0.004802, 10.566376, 7213.16748, 0.004505, 12.060324, 7281.419434, 0.000833, 8.455182, 7471.825684, 0.000248, 7.061346, 7527.424805, 0.003831, 14.753813, 7656.081055, 0.001311, 9.369254, 7847.365723, 0.000538, 9.891114, 9017.949219, 0.003952, 14.320674, 10075.782227, 0.001464, 11.558528, 10162.254883, 0.001167, 10.392525 ]
                            },
                            {
                                "key": "gbell_3-2_pp",
                                "value": [ 290.348541, 0.001163, 7.321019, 322.412781, 0.000299, 4.157504, 333.514679, 0.001764, 5.316705, 358.566772, 0.003813, 11.635504, 978.661377, 0.001052, 8.275908, 1042.931763, 0.025993, 1.442649, 1073.430176, 0.017385, 1.560692, 1123.76123, 0.005106, 12.255068, 1151.223633, 0.004967, 12.196335, 1204.179077, 0.002132, 7.368253, 1245.224243, 0.002105, 7.574743, 1311.813477, 0.001327, 9.395762, 1356.906006, 0.001833, 11.797214, 1690.615112, 0.001237, 12.498019, 2083.920166, 0.000348, 4.139437, 2142.094482, 0.000395, 5.004718, 2582.605225, 0.00183, 1.947533, 2852.784668, 0.001237, 4.653009 ]
                            },
                            {
                                "key": "gbell_4-1_ff",
                                "value": [ 475.058838, 0.029546, 3.042084, 581.248718, 0.000385, 1.254733, 659.398743, 0.00027, 6.647447, 742.070557, 0.000387, 2.712685, 1025.499756, 0.000593, 10.122956, 1195.396729, 0.006216, 0.414877, 1371.918091, 0.005762, 4.281344, 1615.693237, 0.000573, 8.979614, 1852.295532, 0.004437, 1.652773, 1865.94458, 0.000745, 1.42018, 1914.378784, 0.000916, 10.447756, 1980.336914, 0.001086, 9.909441, 2030.014282, 0.000437, 3.564824, 2114.912354, 0.030124, 1.465927, 2211.223877, 0.008083, 6.887013, 2259.605713, 0.009285, 6.762041, 2318.127686, 0.002561, 14.188234, 2389.984375, 0.008039, 3.584151, 2428.340332, 0.000258, 3.944483, 2714.638916, 0.000583, 9.888165, 3027.428467, 0.001208, 12.461721, 3111.327637, 0.010928, 6.968267, 3176.420898, 0.002357, 4.245909, 3267.580322, 0.004856, 12.148541, 3310.006592, 0.000228, 2.761167, 3380.450439, 0.00069, 10.540737, 3572.495361, 0.001073, 7.192708, 3628.034424, 0.001732, 13.270587, 3703.975342, 0.003065, 11.610541, 3744.934082, 0.011884, 10.495091, 3866.45752, 0.009882, 5.564489, 3923.491699, 0.001141, 9.368443, 3994.488037, 0.000923, 7.726856, 4013.961182, 0.003128, 13.773151, 4057.518555, 0.003031, 10.155792, 4129.048828, 0.000583, 8.735026, 4229.469238, 0.000861, 7.026135, 4385.048828, 0.001267, 9.797821, 4560.268066, 0.00045, 8.241507, 4650.395508, 0.004528, 13.409653, 4775.924805, 0.002117, 10.032866, 4887.995117, 0.012887, 14.960811, 4966.240723, 0.000543, 9.128501, 5104.798828, 0.005147, 9.651356, 5206.285645, 0.000302, 6.251534, 5296.433105, 0.021173, 8.496837, 5360.08252, 0.005503, 8.403815, 5394.498047, 0.001662, 9.139084, 5437.041992, 0.002399, 7.101368, 5669.671875, 0.002009, 10.275549, 5680.509766, 0.002076, 8.728796, 5762.287109, 0.001725, 9.88832, 5838.275391, 0.001367, 10.597829, 5893.29248, 0.000793, 8.303068, 5959.098145, 0.002104, 12.368778, 5999.389648, 0.000932, 9.414083, 6057.812988, 0.001122, 10.196256, 6141.452637, 0.001563, 9.991138, 6226.006836, 0.007414, 12.226721, 6241.589355, 0.009455, 13.562472, 6263.451172, 0.001171, 9.656384, 6323.214844, 0.002088, 12.581481, 6551.727051, 0.001321, 6.257045, 6658.091309, 0.009028, 7.427336, 6761.48877, 0.021627, 15.318363, 6774.634766, 0.017634, 11.586571, 6859.804688, 0.003302, 10.317466, 6984.093262, 0.005769, 12.922787, 7021.612305, 0.001345, 9.424725, 7096.560547, 0.003438, 12.262499, 7138.344238, 0.000397, 6.833699, 7161.202148, 0.00022, 5.223877, 7278.631348, 0.004079, 15.768607, 7322.710449, 0.003702, 14.043474, 7432.596191, 0.005258, 12.271137, 7516.562012, 0.000487, 9.613401, 7691.755859, 0.001045, 10.503919, 7752.118164, 0.000401, 9.102404, 7908.109863, 0.006254, 13.057536, 7958.339355, 0.000624, 9.334361, 8183.497559, 0.000637, 9.521993, 8400.466797, 0.001804, 11.260386, 8448.948242, 0.003952, 11.583115, 8496.961914, 0.00094, 8.851325, 8622.339844, 0.001261, 12.300777, 8672.162109, 0.004126, 15.989101, 8828.254883, 0.000926, 11.49482, 8964.957031, 0.005779, 12.141266, 9010.964844, 0.002205, 14.377019, 9315.125977, 0.002498, 13.233176, 9413.302734, 0.001437, 11.758458, 9584.361328, 0.002564, 9.571002, 10091.779297, 0.00045, 9.347712, 10358.015625, 0.002254, 13.84153, 10557.982422, 0.002167, 12.707894, 10605.081055, 0.000218, 5.558751, 13114.414062, 0.002499, 13.008242 ]
                            },
                            {
                                "key": "gbell_4-1_pp",
                                "value": [ 475.129089, 0.033053, 4.294383, 581.479675, 0.000729, 1.534919, 621.389038, 0.000697, 8.898431, 658.753906, 0.00032, 6.331839, 742.43335, 0.000212, 5.636887, 947.725769, 0.000183, 5.186404, 1195.334839, 0.002611, 0.365038, 1371.925049, 0.001934, 3.255591, 1852.288696, 0.002255, 1.717622, 1867.938599, 0.000251, 2.344751, 2026.073608, 0.000201, 5.915141, 2114.982422, 0.002821, 1.219576, 2211.520996, 0.003686, 7.709065, 2259.668213, 0.003986, 6.699364, 2390.44873, 0.00046, 2.272975, 2422.36499, 0.002713, 1.301292, 3111.915527, 0.000934, 5.713945, 3176.625732, 0.000203, 3.135236, 3281.217041, 0.000535, 7.857665, 3742.709717, 0.0005, 8.446008, 5210.227051, 0.000743, 9.901469 ]
                            },
                            {
                                "key": "gbell_4-2_ff",
                                "value": [ 175.60672, 0.000182, 3.425235, 482.828308, 0.000695, 8.575713, 656.651245, 0.000443, 4.942928, 742.108093, 0.015482, 1.034152, 902.593872, 0.003964, 11.926224, 936.013733, 0.001738, 9.561292, 1012.119751, 0.001508, 12.161348, 1116.573364, 0.000323, 6.753304, 1865.415527, 0.002015, 2.261773, 2030.264038, 0.003261, 3.890458, 2144.983154, 0.001241, 12.169774, 2834.357422, 0.000894, 10.531804, 2963.388184, 0.00045, 8.744142, 3075.845215, 0.000692, 8.59661, 3117.447754, 0.002002, 10.267786, 3205.714355, 0.002812, 9.839138, 3257.187012, 0.003205, 7.511079, 3315.803467, 0.012722, 7.557259, 3424.626221, 0.001605, 12.76046, 3562.529541, 0.003225, 9.77389, 3616.287354, 0.001281, 9.748851, 3702.793945, 0.006294, 8.466052, 3765.450928, 0.004114, 14.191188, 3862.774902, 0.002523, 11.175319, 3922.82959, 0.006043, 14.069796, 4013.887695, 0.00268, 10.932008, 4179.064453, 0.001057, 9.935231, 4219.402832, 0.003901, 15.766029, 4270.48291, 0.000956, 11.31364, 4317.097168, 0.000734, 8.308987, 4385.345703, 0.001294, 7.02125, 4548.577637, 0.000363, 6.645628, 4719.941895, 0.001396, 9.503646, 4763.781738, 0.00082, 8.375031, 4833.172363, 0.000189, 5.263348, 4897.10498, 0.002052, 12.084899, 4937.918457, 0.000358, 7.224764, 5144.455566, 0.001793, 8.622263, 5675.629883, 0.002707, 14.055909, 5810.529297, 0.003723, 14.737708, 5880.169434, 0.003213, 14.327195, 5955.588867, 0.001136, 12.251282, 6093.757324, 0.000457, 9.486491, 6138.040527, 0.000996, 11.115768, 6937.824707, 0.000766, 10.583309, 6977.215332, 0.001548, 12.468081, 7040.001953, 0.003031, 14.332151, 7352.076172, 0.000473, 9.303739, 7409.254883, 0.000354, 7.249012, 7727.026855, 0.001259, 11.875566, 7919.201172, 0.001548, 12.55738, 8763.556641, 0.002197, 13.234695, 8902.816406, 0.000487, 9.169793, 10124.001953, 0.001342, 12.724948 ]
                            },
                            {
                                "key": "gbell_4-2_pp",
                                "value": [ 174.784454, 0.000143, 3.520818, 580.194031, 0.000425, 9.277506, 664.874146, 0.00071, 7.747369, 742.069824, 0.034804, 1.014977, 806.033508, 0.001526, 8.321408, 861.520203, 0.002678, 9.589098, 890.428223, 0.004775, 12.112638, 933.396362, 0.000992, 8.777116, 972.982483, 0.002437, 2.99953, 1154.380981, 0.00054, 9.616404, 1303.305298, 0.00048, 8.747293, 1482.264526, 0.000123, 2.238511, 1865.247803, 0.003707, 2.210841, 2029.323364, 0.002907, 4.380527, 2221.667725, 0.000354, 6.592849, 2222.939209, 0.000174, 2.544343, 2270.367432, 0.000282, 4.07375, 2271.470947, 0.000164, 1.981001, 3254.544678, 0.003427, 7.904974, 3561.463623, 0.000436, 8.899126, 3705.817871, 0.000592, 3.073401, 4389.35498, 0.000227, 5.645885 ]
                            },
                            {
                                "key": "gbell_5-1_ff",
                                "value": [ 451.580597, 0.000465, 9.196498, 528.521729, 0.00368, 0.529734, 633.655212, 0.00074, 1.265188, 720.729797, 0.000393, 8.106537, 905.934143, 0.000923, 7.36097, 982.313232, 0.000931, 5.550169, 1040.387329, 0.001094, 2.458689, 1408.236816, 0.007545, 0.521962, 1506.661011, 0.000278, 6.198313, 1625.065063, 0.004836, 2.053658, 1827.820801, 0.000435, 8.72487, 1929.708618, 0.000269, 6.005082, 2493.192383, 0.004156, 3.666915, 2546.534668, 0.019644, 3.080925, 2609.259521, 0.001135, 1.162611, 2844.825195, 0.004113, 6.251186, 2917.747803, 0.001666, 8.237026, 2983.933838, 0.002781, 3.281783, 3003.029541, 0.001431, 2.453896, 3076.100098, 0.000508, 5.024813, 3599.88623, 0.000698, 9.44926, 3697.85791, 0.001047, 8.984248, 3856.353271, 0.001776, 10.637785, 3913.077881, 0.011989, 12.31104, 3953.537109, 0.015367, 5.837273, 4018.081543, 0.001056, 9.366367, 4084.806641, 0.005987, 8.989911, 4379.86377, 0.00048, 9.213445, 4495.769043, 0.005163, 6.139343, 4617.289551, 0.000324, 6.40594, 4666.205566, 0.000724, 9.716352, 4719.603027, 0.00115, 7.179886, 5026.35791, 0.00227, 10.891876, 5069.191895, 0.002718, 11.391576, 5302.763672, 0.001301, 9.200606, 5426.59082, 0.001006, 11.781829, 5460.671387, 0.000375, 8.544946, 5523.169434, 0.001196, 9.499009, 5566.277832, 0.031701, 13.677919, 5608.803711, 0.000784, 8.146986, 5628.748535, 0.002065, 13.859217, 5710.192383, 0.002409, 12.831892, 5744.712402, 0.000946, 11.514115, 5794.656738, 0.00245, 10.848779, 5815.887695, 0.003543, 15.205595, 5891.385742, 0.000912, 10.323486, 6047.156738, 0.000269, 6.597826, 6213.897461, 0.000728, 9.736118, 6285.067871, 0.008043, 10.324029, 6651.526367, 0.001251, 7.959046, 7478.604004, 0.001348, 10.050794, 7517.97998, 0.004124, 12.919601, 7769.581055, 0.000536, 9.138153, 7848.005859, 0.000394, 7.77963, 8203.795898, 0.0015, 13.040009, 8293.348633, 0.005397, 13.098911, 8842.661133, 0.003794, 13.352144, 9003.358398, 0.002012, 12.982431, 10521.741211, 0.002813, 14.09873, 10591.356445, 0.001077, 11.677348 ]
                            },
                            {
                                "key": "gbell_5-1_pp",
                                "value": [ 528.536438, 0.021347, 0.53457, 587.466187, 0.019316, 15.078529, 633.859802, 0.001928, 1.990982, 677.633728, 0.002886, 11.044387, 837.169678, 0.00054, 9.387739, 905.086975, 0.000236, 5.730361, 981.088074, 0.000708, 5.779616, 1039.959473, 0.00126, 3.289045, 1408.204834, 0.00927, 0.564947, 1501.164795, 0.000376, 8.356374, 1625.092163, 0.001445, 2.1924, 1935.950195, 0.000182, 5.183256, 2492.657959, 0.001196, 3.744059, 2546.356934, 0.005815, 3.203252, 2608.987793, 0.000228, 2.831219, 2844.840088, 0.001515, 8.474098, 2922.342041, 0.000524, 7.624393, 2983.711182, 0.001878, 4.026482, 3003.269043, 0.000789, 3.711893, 3073.700928, 0.000186, 4.69897, 3953.322021, 0.000455, 3.939779 ]
                            },
                            {
                                "key": "gbell_5-2_ff",
                                "value": [ 318.402771, 0.001172, 6.274427, 466.289551, 0.001394, 12.288731, 513.305359, 0.000471, 9.10441, 934.577637, 0.000506, 5.818141, 981.702026, 0.054738, 4.5507, 1027.813721, 0.019726, 10.769747, 1065.136475, 0.003537, 8.620465, 1112.626221, 0.001462, 8.756421, 1184.444702, 0.001875, 11.529137, 1200.017578, 0.000973, 8.646836, 1241.497559, 0.000314, 6.459836, 1277.05127, 0.000558, 8.044215, 1328.217651, 0.000476, 8.52298, 2503.948242, 0.000965, 9.376531, 2608.942139, 0.005385, 1.846741, 2682.842773, 0.000699, 10.422117, 2965.10791, 0.000549, 9.823103, 3089.438721, 0.009778, 7.077963, 3173.205811, 0.001076, 11.556046, 3895.684082, 0.000899, 10.60156, 3969.212158, 0.001208, 10.627509, 4011.869385, 0.001383, 10.288109, 4070.078857, 0.000809, 10.216368, 4637.582031, 0.00089, 10.398749, 4720.483887, 0.006532, 8.062053, 5034.763184, 0.008815, 13.707131, 5425.602051, 0.004373, 10.176482, 5639.060547, 0.000446, 7.084147, 5749.697754, 0.001528, 10.677029, 5824.322266, 0.004952, 12.333342, 5852.607422, 0.001055, 9.535625, 6048.188965, 0.002499, 10.652935, 6237.818359, 0.000823, 10.611289, 6329.356445, 0.000689, 9.782615, 7262.566895, 0.002986, 12.87044, 7491.613281, 0.000769, 10.994967, 7661.215332, 0.000267, 7.305657, 8214.444336, 0.000818, 11.212777, 8393.287109, 0.002466, 14.356872, 8430.701172, 0.001379, 9.989658, 8475.521484, 0.000968, 11.274868 ]
                            },
                            {
                                "key": "gbell_5-2_pp",
                                "value": [ 290.412018, 0.000912, 7.133286, 333.728577, 0.005124, 6.13124, 838.805725, 0.000491, 7.287467, 900.408203, 0.000653, 7.682773, 982.067749, 0.092543, 5.904479, 1043.103638, 0.014887, 8.79722, 1062.081787, 0.000744, 5.444694, 1156.312988, 0.001999, 10.681808, 1212.834473, 0.000943, 11.445283, 1307.766113, 0.000566, 9.063639, 1491.280029, 0.000254, 7.651762, 1559.204468, 0.001546, 7.681447, 2609.138916, 0.000286, 1.442833, 3089.94165, 0.001783, 5.468085, 4720.633301, 0.000659, 5.691977, 5429.259766, 0.001194, 7.902837 ]
                            },
                            {
                                "key": "gbell_6-1_ff",
                                "value": [ 552.188477, 0.015754, 1.062842, 552.654907, 0.006095, 0.498357, 564.626343, 0.007625, 0.713842, 567.148804, 0.012881, 3.118662, 621.219788, 0.002303, 7.561338, 720.270447, 0.00065, 9.996853, 759.358215, 0.001112, 11.807079, 1444.447876, 0.001642, 1.407776, 1507.609741, 0.000266, 6.187304, 1604.993286, 0.005799, 2.784924, 1655.74939, 0.000173, 2.031211, 2237.824951, 0.000322, 8.149773, 2341.512695, 0.000558, 5.663734, 2435.831299, 0.000153, 4.814848, 2504.88208, 0.000501, 9.020354, 2548.296387, 0.000281, 7.197525, 2685.090088, 0.009022, 3.987684, 2739.281738, 0.026417, 2.398432, 2835.916748, 0.00424, 3.015983, 2925.974609, 0.001819, 4.352031, 2995.518311, 0.001565, 9.806926, 3063.44458, 0.008769, 3.463628, 3297.963379, 0.00038, 7.334312, 3597.577881, 0.000308, 8.190341, 3649.807373, 0.000626, 8.643037, 3693.690186, 0.000524, 7.685145, 3993.20752, 0.002475, 7.922154, 4080.72998, 0.000651, 9.707006, 4155.228027, 0.003741, 11.594747, 4214.681152, 0.000538, 8.336425, 4285.63916, 0.00046, 7.53138, 4340.90625, 0.000482, 6.466569, 4377.631348, 0.005244, 12.447416, 4460.004883, 0.001091, 10.817754, 4517.178711, 0.001713, 9.177657, 4560.362793, 0.003506, 11.779231, 4685.020508, 0.001166, 9.120257, 4894.521973, 0.025691, 9.754793, 4947.906738, 0.000486, 7.93414, 5005.695312, 0.002043, 12.38476, 5176.058594, 0.003009, 11.729337, 5314.211914, 0.002746, 7.934836, 5393.058594, 0.004226, 9.966963, 5473.763672, 0.000821, 10.612453, 5605.123535, 0.001158, 9.107292, 5642.487305, 0.001489, 11.877935, 5694.022949, 0.000626, 8.284274, 5722.918945, 0.002816, 7.793681, 5790.295898, 0.000582, 8.288568, 5872.918457, 0.000611, 9.976071, 6026.443359, 0.001955, 13.12321, 6080.595703, 0.007758, 12.678144, 6228.967773, 0.004696, 11.328218, 6348.146973, 0.00157, 12.003581, 6484.779297, 0.001111, 9.737324, 6523.6875, 0.001178, 12.249902, 6631.852051, 0.003495, 10.589578, 6683.032715, 0.001041, 11.953723, 6712.050781, 0.001586, 10.493183, 6728.959473, 0.001652, 10.023172, 6815.80957, 0.00161, 12.590352, 6884.008301, 0.000556, 7.549697, 6929.785156, 0.000213, 5.517151, 7040.56543, 0.003009, 11.132752, 7124.831055, 0.001669, 13.178516, 7231.941406, 0.003651, 11.74378, 7247.144531, 0.004996, 13.387441, 7312.026367, 0.002143, 12.65315, 7505.413086, 0.001421, 9.97956, 7707.174805, 0.000681, 9.737202, 7774.134277, 0.005423, 12.389801, 7848.347656, 0.000419, 8.064088, 8102.995117, 0.003471, 12.025361, 8184.78125, 0.009776, 13.503037, 8578.946289, 0.000462, 8.685811, 8609.671875, 0.003956, 16.021341, 8791.200195, 0.001902, 12.733811, 8883.651367, 0.00453, 14.911121, 9108.833984, 0.001386, 12.78671, 9864.572266, 0.001754, 13.023703, 10065.253906, 0.001121, 11.433082 ]
                            },
                            {
                                "key": "gbell_6-1_pp",
                                "value": [ 450.833344, 0.000233, 6.945675, 552.029846, 0.034778, 1.027465, 552.671326, 0.012918, 0.528631, 564.644531, 0.017644, 0.70252, 662.629822, 0.003334, 11.35041, 742.457275, 0.000658, 9.603046, 1103.931396, 0.000226, 1.624146, 1444.288574, 0.013647, 1.321512, 1604.637451, 0.005169, 3.111437, 1655.409302, 0.000128, 1.776386, 2340.262451, 0.00256, 5.491875, 2432.596924, 0.000227, 3.767307, 2684.587402, 0.002722, 4.025125, 2738.705566, 0.001117, 2.586062, 2835.62915, 0.006502, 3.544879, 2888.417725, 0.000482, 2.990197, 3062.987549, 0.005667, 3.884562, 3994.780029, 0.000271, 6.577024 ]
                            },
                            {
                                "key": "gbell_6-2_ff",
                                "value": [ 832.978027, 0.000461, 7.150361, 876.898071, 0.000561, 7.701292, 980.76239, 0.049277, 1.473739, 1045.959106, 0.015731, 18.743732, 1064.178711, 0.001031, 6.00863, 1105.759399, 0.002195, 8.44411, 1153.885254, 0.002361, 10.168749, 1200.856445, 0.001503, 7.465515, 1219.973999, 0.002017, 10.283582, 1236.492188, 0.001263, 7.645894, 1280.628052, 0.000863, 8.483668, 1326.987793, 0.001175, 9.138288, 1488.801514, 0.000405, 7.30412, 1657.575928, 0.000203, 5.913439, 1957.268188, 0.000776, 4.242148, 2239.763428, 0.000997, 11.764519, 2432.243408, 0.005032, 1.289767, 2478.600342, 0.001461, 9.600009, 2556.984863, 0.000881, 10.032987, 2679.482178, 0.000813, 8.356066, 2739.75415, 0.01196, 9.455069, 2759.258301, 0.005779, 9.216291, 2936.367676, 0.000184, 2.59895, 3064.681641, 0.00103, 11.339334, 3124.725098, 0.000332, 8.185483, 3183.226074, 0.000578, 8.586259, 3395.750488, 0.000242, 7.017321, 3702.555908, 0.000794, 9.030416, 3820.673096, 0.000788, 8.857372, 3903.022461, 0.000878, 9.328504, 3964.85498, 0.000698, 8.033693, 4001.965088, 0.001594, 9.947129, 4061.124268, 0.000492, 7.589367, 4103.17627, 0.00183, 12.967774, 4148.409668, 0.000358, 6.617075, 4232.723633, 0.001528, 11.908533, 4290.245605, 0.007634, 6.007944, 4392.027832, 0.000671, 9.582765, 4431.864746, 0.000927, 10.080094, 4532.356445, 0.010152, 13.713398, 4559.566895, 0.009722, 13.752625, 4628.626465, 0.001912, 11.144976, 4673.419434, 0.021177, 15.483528, 4769.754883, 0.007297, 12.646914, 4803.328125, 0.016544, 9.440212, 4899.657715, 0.001077, 6.826025, 5058.433105, 0.00049, 9.688633, 5088.291016, 0.000998, 11.741288, 5173.858398, 0.002007, 9.539211, 5186.180664, 0.003085, 12.220868, 5232.880371, 0.00103, 11.793149, 5275.843262, 0.001043, 11.909637, 5328.755859, 0.000322, 7.570673, 5717.532715, 0.001335, 9.66414, 5734.005859, 0.001952, 11.895648, 5902.343262, 0.000532, 8.060142, 6070.995605, 0.00067, 8.042594, 6230.922363, 0.00293, 10.082412, 6589.570801, 0.000566, 9.334222, 6631.541016, 0.00605, 11.806662, 7224.204102, 0.000868, 10.699487, 7766.681152, 0.001444, 12.077104, 7953.392578, 0.000625, 10.005782, 8094.240234, 0.004047, 11.260335, 8219.379883, 0.00188, 13.605675, 8873.231445, 0.002874, 12.247382, 9869.597656, 0.002702, 14.2978 ]
                            },
                            {
                                "key": "gbell_6-2_pp",
                                "value": [ 246.978241, 0.000518, 6.851733, 742.09491, 0.000605, 9.719741, 876.44989, 0.00082, 8.374136, 980.856079, 0.053045, 1.441065, 1037.226074, 0.014993, 14.558644, 1207.715576, 0.000845, 7.017999, 1244.4729, 0.002185, 9.1937, 1428.449951, 0.001599, 12.246145, 1487.11792, 0.000513, 8.357163, 1528.925903, 0.000636, 8.806095, 1957.188965, 0.000467, 4.787051, 2357.527832, 0.000671, 9.147701, 2431.599121, 0.000774, 1.570237, 2740.526123, 0.004782, 8.919443, 4288.087402, 0.000206, 4.124974, 4805.886719, 0.001747, 11.301262, 6232.56543, 0.000252, 7.25136 ]
                            },
                            {
                                "key": "gbell_7-1_ff",
                                "value": [ 570.894348, 0.001943, 12.751009, 601.508789, 0.002552, 6.440838, 635.275146, 0.022091, 0.922172, 729.900024, 0.003885, 7.783417, 752.342957, 0.015761, 15.74638, 802.372375, 0.003507, 11.457721, 866.231384, 0.001913, 11.66031, 957.211975, 0.00031, 6.313115, 1108.869507, 0.000248, 6.95776, 1268.654297, 0.000243, 2.897298, 1528.826172, 0.003039, 3.213745, 1686.140015, 0.000609, 8.199666, 1735.38208, 0.005881, 12.555073, 1822.133667, 0.000209, 5.559698, 1904.532227, 0.00024, 7.527881, 2207.810791, 0.000661, 8.712453, 2642.244629, 0.000413, 9.098437, 2744.898926, 0.000613, 9.046843, 2852.60376, 0.000557, 6.350032, 2961.119385, 0.004985, 4.881696, 3017.551514, 0.000336, 6.035015, 3123.459717, 0.000316, 7.116236, 3204.951172, 0.002676, 10.104816, 3362.564209, 0.002081, 10.682302, 3387.310547, 0.008214, 13.263926, 3408.059814, 0.006849, 5.544701, 3436.304199, 0.000226, 5.034724, 3501.29248, 0.000301, 3.523536, 3543.975098, 0.000687, 9.312319, 3581.377441, 0.000615, 7.890869, 3660.665283, 0.000881, 8.836467, 3686.337891, 0.00188, 8.688166, 3788.351074, 0.000447, 8.608895, 3868.5, 0.000328, 6.638, 3967.525879, 0.000802, 9.424359, 4052.65918, 0.001089, 8.976648, 4098.734863, 0.001094, 4.995558, 4180.820312, 0.016778, 8.813111, 4332.95752, 0.000942, 10.442831, 4559.050293, 0.005156, 10.815486, 4677.777344, 0.000735, 10.034478, 5063.480469, 0.000626, 10.314568, 5121.839844, 0.000863, 8.995642, 5313.88623, 0.001931, 12.07408, 5507.01416, 0.00044, 8.515378, 5598.760742, 0.001627, 11.218946, 5648.928223, 0.001313, 11.613259, 5710.89502, 0.000296, 7.588084, 5748.912109, 0.000617, 10.404583, 5895.553223, 0.001642, 11.363055, 6204.001953, 0.000853, 8.457071, 6655.756348, 0.000244, 5.799766, 7002.653809, 0.002851, 12.442911, 7573.48291, 0.002086, 12.05689, 7738.536621, 0.003835, 11.647702, 8023.92041, 0.000363, 8.773564, 9861.28418, 0.000492, 9.515475 ]
                            },
                            {
                                "key": "gbell_7-1_pp",
                                "value": [ 507.859283, 0.000236, 6.704463, 605.588684, 0.000597, 2.973561, 635.264099, 0.036481, 0.938983, 741.20166, 0.002259, 9.658254, 775.953735, 0.002105, 10.375124, 797.758301, 0.001671, 6.589537, 842.186401, 0.002636, 10.85183, 874.044373, 0.001001, 8.797308, 1267.63562, 0.000273, 3.571805, 1437.41626, 0.000581, 2.421162, 1528.881348, 0.003417, 3.143317, 1701.141602, 0.000288, 7.142424, 1739.980469, 0.001291, 8.708288, 1758.526367, 0.002037, 12.183785, 1924.697144, 0.000854, 10.042703, 2852.494385, 0.000499, 5.768328, 2960.313965, 0.002551, 7.134804, 3406.107422, 0.001016, 5.891506 ]
                            },
                            {
                                "key": "gbell_7-2_ff",
                                "value": [ 397.996063, 0.002682, 7.258984, 463.517853, 0.001009, 9.352818, 509.138214, 0.000419, 8.049192, 620.521301, 0.000577, 7.913841, 1437.931152, 0.021425, 3.75485, 1478.180298, 0.001521, 7.2168, 1510.339844, 0.001278, 8.972704, 1552.284302, 0.001514, 8.482872, 1644.590942, 0.00079, 8.077765, 1690.710083, 0.001267, 8.248132, 1765.730591, 0.001725, 9.952105, 1816.58313, 0.001629, 9.831274, 1934.698853, 0.001429, 10.285691, 2022.828369, 0.000403, 7.903451, 2864.835449, 0.000404, 8.167415, 3442.237793, 0.002302, 11.584278, 3499.015137, 0.005589, 6.302643, 4143.314453, 0.00095, 9.453773, 4186.92334, 0.001608, 7.837957, 4433.880859, 0.000768, 10.543352, 4501.800293, 0.000416, 9.190763, 4609.002441, 0.00053, 9.269905, 5494.226562, 0.001254, 11.354013, 5546.285645, 0.000602, 9.742074, 5841.915039, 0.000869, 8.773871, 5897.6875, 0.000716, 9.585533, 5944.516602, 0.003311, 14.646838, 6035.237305, 0.002225, 13.973997, 6252.01123, 0.012284, 10.422547, 6649.563477, 0.00249, 9.07902, 7773.797852, 0.000706, 10.155234, 7954.901367, 0.000602, 9.310019, 8374.204102, 0.001354, 11.955941, 9011.258789, 0.001087, 8.972737 ]
                            },
                            {
                                "key": "gbell_7-2_pp",
                                "value": [ 377.487366, 0.000383, 6.757481, 396.779419, 0.00027, 4.515403, 507.758636, 0.000354, 6.593429, 630.323181, 0.001927, 10.187558, 642.064148, 0.001969, 9.195068, 1206.835815, 0.000443, 8.728983, 1266.564575, 0.001115, 9.025939, 1297.767334, 0.005851, 11.868322, 1436.908936, 0.008059, 2.755769, 1531.882935, 0.004026, 10.226829, 1571.404907, 0.002668, 10.329566, 1588.418335, 0.00248, 10.72222, 1688.04126, 0.000848, 8.445575, 1864.278198, 0.000302, 6.655688, 2869.615234, 0.000981, 6.594648, 3496.057861, 0.000859, 7.519585, 4091.11377, 0.000216, 5.735999 ]
                            },
                            {
                                "key": "gbell_8-1_ff",
                                "value": [ 434.600403, 0.000404, 7.071843, 650.329651, 0.016988, 0.704813, 711.937622, 0.000969, 6.94023, 730.20575, 0.002069, 7.32436, 763.048157, 0.005441, 14.106777, 868.54126, 0.007128, 12.963045, 930.26062, 0.00055, 6.084802, 976.509766, 0.00032, 6.419514, 1115.018921, 0.000351, 6.575389, 1299.074951, 0.000649, 2.254214, 1408.334351, 0.003725, 5.770588, 1470.623291, 0.005644, 6.618953, 1570.147583, 0.001072, 1.474236, 1822.280884, 0.004222, 7.10746, 2021.703613, 0.000689, 10.33806, 2291.212891, 0.000317, 7.668016, 2368.198242, 0.000705, 9.63593, 2466.733887, 0.000695, 8.1066, 2736.565918, 0.000484, 9.664082, 2830.373535, 0.001413, 4.048701, 2959.030518, 0.00249, 11.721954, 3009.868408, 0.037397, 12.27391, 3023.984131, 0.037426, 11.289595, 3117.334229, 0.000776, 9.615564, 3160.299316, 0.000848, 9.292132, 3286.262451, 0.002024, 9.993536, 3420.538818, 0.001116, 10.326811, 3462.692139, 0.001194, 6.656491, 3568.033691, 0.000183, 5.195489, 4019.306885, 0.001041, 11.046489, 4286.998047, 0.000617, 9.699167, 4387.987305, 0.006959, 7.937795, 4607.726074, 0.000332, 6.774137, 4644.109863, 0.000822, 8.538522, 4699.098145, 0.000933, 9.297124, 4715.76123, 0.001599, 12.626831, 4845.225586, 0.001145, 11.581101, 5120.317383, 0.003745, 10.487582, 5219.52832, 0.003082, 10.230775, 5833.86084, 0.010027, 11.392409, 5876.63916, 0.001684, 10.315526, 5903.864258, 0.003863, 7.775456, 6224.625488, 0.001002, 11.844877, 6489.091797, 0.002125, 9.940121, 6601.352539, 0.00478, 15.313869, 6717.228027, 0.000847, 10.890413, 6894.660156, 0.00149, 11.758891, 7206.717285, 0.000909, 9.846079, 7238.38623, 0.004146, 10.753317, 7252.425293, 0.007853, 16.061958, 7337.90918, 0.000423, 9.198116, 8144.157715, 0.000762, 10.004695 ]
                            },
                            {
                                "key": "gbell_8-1_pp",
                                "value": [ 433.614532, 0.000664, 6.936872, 509.575317, 0.000198, 5.537342, 650.267883, 0.026388, 0.772213, 762.184387, 0.003164, 12.470359, 839.278564, 0.003331, 6.107256, 875.212402, 0.005973, 8.956709, 957.153564, 0.000523, 7.420712, 977.661072, 0.000402, 5.930744, 1098.486328, 0.000873, 10.995184, 1299.23291, 0.000668, 2.836378, 1408.872803, 0.004509, 6.517932, 1470.553345, 0.001485, 6.920628, 1515.93042, 0.001486, 9.74979, 1527.149048, 0.001123, 9.518718, 1570.183472, 0.006925, 1.971075, 1718.406128, 0.000402, 8.833209, 1767.802979, 0.000501, 9.707352, 1821.777344, 0.004356, 6.883104, 1877.188721, 0.000638, 10.268037, 1946.592529, 0.000264, 5.080617, 2218.479736, 0.000188, 5.249182, 2264.199219, 0.000267, 4.347164, 2830.349365, 0.007522, 5.491884, 3014.616455, 0.007288, 10.880666, 3136.138916, 0.000351, 4.95404, 3292.671631, 0.001733, 9.635627, 3474.435547, 0.001609, 9.804416, 4388.84082, 0.000477, 8.395317, 4592.379883, 0.000319, 7.853456, 4649.441895, 0.000525, 8.152694 ]
                            },
                            {
                                "key": "gbell_8-2_ff",
                                "value": [ 9.947373, 0.00019, 2.709269, 435.591156, 0.001657, 9.866718, 507.574799, 0.000652, 10.220674, 665.360291, 0.00081, 9.584887, 1248.542114, 0.000835, 8.412192, 1288.447632, 0.00239, 11.969285, 1407.411133, 0.067109, 8.529009, 1462.84668, 0.098293, 10.70408, 1468.445679, 0.040364, 9.482996, 1514.465332, 0.006266, 10.738163, 1541.983765, 0.003802, 10.686386, 1643.655029, 0.000626, 8.662743, 1692.816528, 0.000586, 7.661428, 1760.008545, 0.000819, 9.207947, 2015.24646, 0.003048, 11.46662, 2316.307373, 0.000358, 8.683833, 2442.221436, 0.000687, 9.908442, 2896.793701, 0.000343, 8.055843, 3292.16626, 0.000781, 9.34435, 3563.687744, 0.005918, 5.027275, 3646.017334, 0.001406, 10.57079, 3948.411621, 0.000881, 9.186123, 4145.373047, 0.000775, 10.26443, 4385.519043, 0.001896, 7.337057, 5790.30957, 0.001718, 11.88986, 6405.992188, 0.001291, 9.736205 ]
                            },
                            {
                                "key": "gbell_8-2_pp",
                                "value": [ 427.334412, 0.002553, 8.613551, 1408.997437, 0.027255, 7.848999, 1472.033813, 0.015771, 11.151457, 1512.22998, 0.007437, 9.447279, 1611.858521, 0.002063, 11.332915 ]
                            },
                            {
                                "key": "gbell_9-1_ff",
                                "value": [ 616.805786, 0.000615, 7.817327, 691.343567, 0.045009, 0.958558, 767.273621, 0.002429, 2.106431, 814.853577, 0.002259, 7.505928, 838.488464, 0.006043, 6.306363, 926.979004, 0.000714, 5.386604, 1351.25, 0.000253, 2.796141, 1381.128296, 0.000228, 2.33901, 1536.510132, 0.000554, 9.372997, 1614.848267, 0.011821, 1.992848, 1781.53418, 0.000608, 10.007358, 1809.723511, 0.000587, 9.758604, 1951.16687, 0.004861, 9.37026, 1970.413818, 0.003864, 11.663747, 2045.605957, 0.000629, 8.805487, 2304.618164, 0.000773, 4.124453, 2381.122803, 0.00063, 9.11373, 2746.969971, 0.001944, 3.798516, 2836.026367, 0.000585, 9.387628, 2913.798584, 0.008197, 7.435953, 3096.42334, 0.013966, 4.578786, 3175.078613, 0.000586, 8.061984, 3229.128906, 0.000416, 4.316475, 3315.235107, 0.000458, 9.221499, 3451.439453, 0.000912, 5.579114, 3784.143311, 0.000372, 7.110745, 3859.747314, 0.00023, 5.879507, 3920.075928, 0.000497, 9.205025, 3950.924072, 0.000612, 8.207988, 3971.733643, 0.000642, 8.246012, 4149.864746, 0.002947, 9.325814, 4180.461426, 0.004783, 9.924342, 4352.159668, 0.006872, 6.631842, 4467.46582, 0.001657, 10.340762, 4518.073242, 0.000524, 8.637959, 4635.799316, 0.000708, 10.022498, 4708.652344, 0.001295, 8.090402, 4906.938965, 0.006318, 10.483515, 5159.532227, 0.000465, 7.647166, 5242.684082, 0.000244, 6.749533, 5265.480469, 0.000536, 9.309117, 5339.991211, 0.000602, 9.974499, 5468.78125, 0.002785, 14.936959, 5537.685059, 0.001409, 12.097621, 5696.293457, 0.004877, 8.930112, 5711.212402, 0.008463, 13.327235, 5790.057129, 0.001247, 6.702562, 5823.086914, 0.001105, 9.468805, 5854.200195, 0.001951, 10.213163, 5903.549316, 0.001115, 9.529563, 5927.046387, 0.002499, 9.760162, 6032.434082, 0.001888, 12.187888, 6191.384766, 0.000917, 9.336329, 6237.763672, 0.001411, 7.771761, 6277.183594, 0.003124, 12.559266, 6328.708008, 0.001019, 11.319365, 6505.037109, 0.000356, 8.349429, 6709.938965, 0.007448, 13.410596, 6725.036133, 0.010466, 16.145788, 6846.276855, 0.000374, 8.358009, 7259.524902, 0.006744, 12.663873, 7301.70459, 0.00121, 9.864049, 7337.014648, 0.000166, 4.989455, 7611.374023, 0.00234, 14.278697, 7735.097168, 0.00067, 10.161481, 7892.678711, 0.004745, 12.099635, 8415.34082, 0.003563, 14.742405, 8758.757812, 0.002658, 11.995746 ]
                            },
                            {
                                "key": "gbell_9-1_pp",
                                "value": [ 617.311951, 0.000874, 8.51056, 691.336853, 0.037122, 0.913976, 767.956055, 0.003768, 3.404888, 832.182251, 0.00937, 9.028927, 908.575989, 0.001356, 9.569348, 964.480774, 0.000154, 4.823815, 1380.776367, 0.00016, 2.636186, 1542.522827, 0.000953, 11.10374, 1615.109497, 0.007618, 2.035449, 1701.474854, 0.000306, 8.205673, 1926.62085, 0.001699, 11.624111, 1982.407837, 0.004895, 14.258615, 2380.711914, 0.000295, 6.891329, 2747.41333, 0.001379, 3.443782, 2909.983398, 0.001169, 6.084517, 3094.750977, 0.000545, 3.748879, 3230.956055, 0.000593, 7.232729, 3437.640381, 0.000214, 5.415698, 4353.870605, 0.000324, 8.038906 ]
                            },
                            {
                                "key": "gbell_9-2_ff",
                                "value": [ 882.207703, 0.00023, 7.259951, 1247.637207, 0.001048, 8.894187, 1280.397949, 0.005972, 12.747252, 1305.127319, 0.006016, 11.115859, 1351.256836, 0.065603, 3.717238, 1416.276978, 0.008952, 13.44655, 1477.010254, 0.000921, 6.450288, 1710.362915, 0.000412, 7.177011, 1736.767334, 0.00047, 7.192641, 1758.398438, 0.001241, 9.25262, 1814.878052, 0.001244, 10.979743, 1908.885132, 0.000536, 7.471935, 2039.328735, 0.000692, 8.845193, 2065.572021, 0.000887, 9.864277, 2135.766357, 0.000296, 6.212348, 2179.713379, 0.00045, 9.30542, 2315.873535, 0.000298, 6.881665, 2457.746582, 0.000452, 7.111397, 2525.732666, 0.000662, 10.298537, 2685.774902, 0.000203, 5.778983, 3188.875488, 0.001816, 10.33443, 3228.476562, 0.00157, 7.314037, 3325.573486, 0.001749, 12.978765, 3431.037842, 0.000459, 7.141225, 3441.807617, 0.000366, 5.98917, 3537.033203, 0.000307, 7.31351, 3584.743896, 0.002357, 14.366076, 3634.150391, 0.000542, 8.016947, 3656.384277, 0.001073, 9.094893, 3947.696533, 0.001051, 8.963411, 4015.319092, 0.001145, 12.097859, 4113.289551, 0.000357, 8.093546, 4316.797852, 0.000813, 10.426705, 4582.850586, 0.000601, 9.860202, 4904.866699, 0.00086, 10.941404, 5374.011719, 0.001849, 9.421772, 5790.294434, 0.003247, 10.929559, 5915.92334, 0.000504, 8.546559, 6481.020508, 0.00073, 10.670035, 6621.807617, 0.000699, 9.314643, 6752.611816, 0.001225, 11.940592, 6793.033691, 0.002407, 12.101177, 6900.687012, 0.014306, 7.87362, 6975.882812, 0.003519, 13.589146, 7032.621582, 0.001222, 10.730692, 7170.26123, 0.000461, 9.470037, 7252.855957, 0.010402, 11.805053, 8874.53418, 0.001117, 9.719969, 10722.897461, 0.001519, 12.57829 ]
                            },
                            {
                                "key": "gbell_9-2_pp",
                                "value": [ 1162.842163, 0.00077, 6.150754, 1239.010254, 0.003244, 15.600764, 1351.468628, 0.069618, 3.911413, 1447.386719, 0.004945, 10.11496, 1538.275146, 0.007764, 7.571383, 1629.028564, 0.001078, 6.758365, 1751.726685, 0.00148, 7.720789, 2682.723145, 0.000847, 12.068578 ]
                            },
                            {
                                "key": "bridge1_1",
                                "value": [ 2.628434, 0.002487, 1.596457, 9.713305, 0.000549, 1.119562, 29.204832, 0.000673, 3.207287, 59.9855, 0.005237, 0.007996, 68.998604, 0.033368, 1.428831, 76.934563, 0.001368, 0.825549, 121.762756, 0.000218, 2.4492, 154.463943, 0.000326, 2.587629, 179.151031, 0.000335, 3.706131, 332.067657, 0.005038, 2.714305, 561.089722, 0.000349, 2.646318, 571.032166, 0.00029, 2.28274, 583.248474, 0.002847, 7.359878, 716.669739, 0.000568, 3.53972, 950.17157, 0.000511, 10.221773, 1079.8302, 0.000246, 2.347546, 1623.258667, 0.000539, 13.807785, 1725.982666, 0.000426, 3.33626, 1753.046265, 0.001759, 13.4437, 1800.584595, 0.003268, 7.555373, 1943.575684, 0.000925, 2.462468, 2012.37439, 0.001985, 7.497026, 2120.727783, 0.001306, 6.255048, 2182.218018, 0.000857, 14.662934, 2454.358887, 0.000267, 11.172521, 3156.538574, 0.000285, 4.097111, 3270.213623, 0.000293, 2.495993, 3332.85498, 0.000197, 3.571752, 3366.813721, 0.000684, 5.338387, 3455.275146, 0.000486, 4.852796, 3531.077148, 0.001299, 6.247118, 3598.949463, 0.000693, 5.357178, 4840.851562, 0.001217, 6.27539, 4909.383301, 0.000573, 7.889854, 4976.890137, 0.004913, 8.133682, 5047.069336, 0.000725, 10.587438, 5200.267578, 0.000325, 8.812523, 5415.776367, 0.000551, 7.725182, 5476.978027, 0.000674, 11.679599, 5584.55957, 0.000849, 10.601092, 6612.974609, 0.003097, 14.134735, 6706.375977, 0.000541, 10.077286, 6808.59668, 0.000312, 8.508991, 6888.230957, 0.000383, 9.095804, 6910.904785, 0.000326, 4.289059, 8426.121094, 0.001743, 10.766791, 8493.332031, 0.007031, 8.64192, 8546.581055, 0.002849, 4.442437, 8592.863281, 0.00827, 10.037022, 8618.632812, 0.006615, 8.555466, 8661.817383, 0.0034, 4.593609, 8687.239258, 0.002484, 7.799046, 10225.913086, 0.000266, 10.618175, 10322.275391, 0.000297, 8.363934, 10529.654297, 0.003951, 15.754561, 11838.133789, 0.001102, 17.691494, 12169.625977, 0.000581, 14.812378, 12281.160156, 0.002051, 18.102589, 12322.666016, 0.000741, 7.216867, 12364.449219, 0.002185, 14.063019, 12432.452148, 0.001731, 13.399282, 13800.813477, 0.005618, 16.759279, 13872.816406, 0.007811, 17.700445, 13943.017578, 0.007259, 17.791077, 14008.84668, 0.002098, 17.670038, 15210.837891, 0.001341, 13.457535, 15262.898438, 0.000334, 8.685766, 15303.520508, 0.002515, 19.350857, 15438.925781, 0.010501, 15.068975, 15599.485352, 0.003087, 14.892852, 15664.449219, 0.004325, 10.69735, 15735.320312, 0.001059, 11.995808, 15777.651367, 0.00213, 6.948665, 15857.349609, 0.000774, 3.327695, 15937.78418, 0.000298, 6.779875, 16007.99707, 0.002145, 15.183102, 16034.571289, 0.002303, 13.953656, 16074.75293, 0.005414, 16.653711, 16121.172852, 0.004911, 14.826262, 16190.5, 0.015847, 19.719824, 16231.136719, 0.00704, 13.350228, 16266.929688, 0.023739, 26.611727, 16307.729492, 0.004964, 16.307013, 16351.193359, 0.022659, 34.922611, 16417.138672, 0.007829, 27.581509, 16875.695312, 0.003152, 23.094604, 17047.509766, 0.004673, 20.716093, 17115.080078, 0.000482, 8.21666, 17163.455078, 0.005139, 18.289656, 17269.222656, 0.003951, 13.728259, 17362.658203, 0.003416, 16.014109, 17540.173828, 0.013077, 19.171478, 17835.679688, 0.00283, 18.90662, 18331.791016, 0.001122, 18.086649, 18957.943359, 0.001256, 8.785168, 19120.064453, 0.002877, 12.987526, 19353.78125, 0.012737, 21.422338, 19519.273438, 0.002907, 14.87811, 19569.876953, 0.000949, 7.261276, 19915.259766, 0.002321, 18.142221, 19947.488281, 0.000809, 13.733994, 20014.171875, 0.00109, 15.264098, 21561.464844, 0.001495, 12.980696, 21715.042969, 0.011834, 14.617366 ]
                            },
                            {
                                "key": "bridge1_2",
                                "value": [ 2.498718, 0.002411, 1.627847, 9.916804, 0.000149, 0.725335, 14.275463, 0.000521, 1.506292, 29.159218, 0.000819, 4.186244, 56.503891, 0.005345, 2.772655, 59.987823, 0.000321, 0.010251, 68.987373, 0.02727, 1.495284, 76.990227, 0.001409, 0.828321, 121.674492, 0.002867, 5.515234, 136.59462, 0.000223, 2.93798, 154.598679, 0.000322, 2.557085, 179.229477, 0.00039, 3.942298, 239.762589, 0.000445, 4.716433, 332.107056, 0.005321, 2.74123, 571.049011, 0.000311, 2.276536, 590.587402, 0.00275, 8.489308, 717.369019, 0.000456, 3.440921, 950.758118, 0.000505, 9.585184, 1079.84021, 0.000241, 2.887012, 1725.925781, 0.000439, 3.524397, 1799.938965, 0.002763, 10.95154, 1877.090942, 0.000245, 3.872021, 1943.561401, 0.000912, 2.466092, 2014.814575, 0.001501, 6.721367, 2122.371338, 0.001192, 9.168181, 3159.447754, 0.000253, 5.880027, 3270.24707, 0.000203, 2.707456, 3336.614258, 0.000189, 5.26095, 3358.557373, 0.000181, 2.586789, 3458.277588, 0.000502, 7.333969, 3533.960938, 0.001259, 9.284694, 3603.596436, 0.00035, 6.564425, 4842.512207, 0.000454, 7.119268, 4912.083008, 0.000607, 8.431993, 4981.598633, 0.00374, 11.594324, 5578.145996, 0.000789, 6.843946, 6616.637207, 0.002634, 13.627468, 8497.535156, 0.006026, 12.606609, 8546.641602, 0.002574, 5.400951, 8592.839844, 0.009885, 9.969324, 8661.941406, 0.000555, 3.772084, 8683.128906, 0.000142, 1.858699, 10531.013672, 0.0061, 11.647381, 10600.611328, 0.000607, 5.157895, 12370.355469, 0.002028, 9.73378, 12448.305664, 0.000385, 4.513301, 13882.895508, 0.00773, 14.729332, 13956.512695, 0.001664, 6.854991, 15481.915039, 0.002758, 9.882123, 15546.198242, 0.005676, 12.976828, 15589.073242, 0.000249, 4.238626, 15654.817383, 0.004822, 12.502424, 15742.486328, 0.00622, 12.673862, 15784.731445, 0.002106, 6.916942, 15838.849609, 0.00048, 4.825429, 15857.324219, 0.00022, 3.25928, 15870.484375, 0.000562, 7.571286, 15913.539062, 0.000371, 4.460355, 15941.333984, 0.000258, 5.92369, 16027.53418, 0.002043, 13.6698, 16135.952148, 0.00685, 16.419058, 16184.645508, 0.013245, 19.15378, 16234.135742, 0.006606, 13.714002, 16312.244141, 0.003943, 15.355535, 17118.261719, 0.000605, 9.335396, 17232.6875, 0.002777, 13.493969, 17270.244141, 0.003641, 10.570904, 17305.761719, 0.001626, 9.826444, 17348.515625, 0.001005, 6.821067, 19119.322266, 0.002767, 13.089498, 19195.474609, 0.002595, 10.818876, 19357.634766, 0.010005, 19.285042, 21426.853516, 0.003, 12.529513, 21709.517578, 0.010937, 14.849744, 21775.265625, 0.007233, 13.493368, 21851.402344, 0.001526, 8.833416 ]
                            },
                            {
                                "key": "bridge1_3",
                                "value": [ 13.803242, 0.00024, 0.797742, 59.975742, 0.000345, 0.023031, 68.870094, 0.018847, 1.025365, 76.798737, 0.001387, 0.812959, 153.632996, 0.000157, 1.709837, 331.670715, 0.005563, 2.718331, 584.910217, 0.003633, 8.470998, 716.436279, 0.000422, 3.576834, 951.031433, 0.000499, 8.975781, 1081.078735, 0.000219, 1.956324, 1723.979126, 0.000256, 2.408033, 1803.259155, 0.002516, 6.264031, 1874.294312, 0.000192, 3.197672, 1943.138672, 0.000867, 2.433625, 2013.626831, 0.001289, 6.823446, 2123.859619, 0.001192, 6.114969, 3161.855713, 0.000241, 3.362504, 3276.757568, 0.000268, 1.102739, 3352.7146, 0.000177, 2.006015, 3461.062012, 0.000656, 4.602165, 3536.530273, 0.001187, 5.335497, 3605.865234, 0.000268, 4.084842, 4844.053711, 0.000419, 6.805682, 4914.829102, 0.000493, 8.114322, 5588.390625, 0.0008, 9.56846, 8557.279297, 0.000664, 4.417527, 8670.727539, 0.000128, 1.556648, 10511.861328, 0.010369, 13.224075, 12354.094727, 0.002859, 10.128166, 12423.429688, 0.000318, 3.70574, 13866.517578, 0.014462, 16.493029, 13931.472656, 0.001243, 5.532115, 15215.597656, 0.00048, 6.74961, 15447.731445, 0.014499, 15.247563, 15513.826172, 0.002359, 6.18425, 15789.638672, 0.002187, 6.090732, 16195.080078, 0.011736, 17.267841, 17310.613281, 0.001164, 7.856104, 17390.949219, 0.002608, 12.661162, 17483.601562, 0.014441, 16.258587, 17534.939453, 0.002646, 7.879301, 17606.703125, 0.000501, 6.552191, 19207.242188, 0.001623, 7.808167, 19279.248047, 0.000914, 8.128489, 19602.009766, 0.00296, 10.865641, 21790.335938, 0.007668, 10.993763 ]
                            },
                            {
                                "key": "bridge2_1",
                                "value": [ 10.741035, 0.000322, 0.241933, 53.529381, 0.000283, 0.795525, 68.982628, 0.01975, 1.035943, 76.944168, 0.001078, 0.141302, 121.249321, 0.000188, 1.775448, 177.010468, 0.000892, 8.987716, 335.542969, 0.003481, 2.315952, 552.24292, 0.000315, 1.607023, 552.358521, 0.000287, 0.846407, 555.681885, 0.003328, 9.615983, 565.269714, 0.000173, 1.713525, 565.343262, 0.000274, 1.134218, 571.777222, 0.002591, 1.594499, 617.290466, 0.002645, 11.370728, 717.572449, 0.001924, 2.784859, 832.160706, 0.001216, 0.644422, 860.371521, 0.000245, 4.166221, 952.931519, 0.002332, 7.752232, 1109.434448, 0.005919, 5.590884, 1210.633911, 0.001028, 17.3055, 1302.6427, 0.002158, 5.284311, 1393.857666, 0.024868, 30.110369, 1482.325317, 0.006388, 13.621048, 1493.11792, 0.001396, 5.589257, 1547.796387, 0.002584, 5.477859, 1634.826782, 0.001811, 10.467644, 1714.722656, 0.001372, 1.128927, 1791.705566, 0.000168, 1.26943, 1826.185547, 0.001484, 2.44059, 1950.388062, 0.002071, 1.940013, 2118.905029, 0.001711, 16.935074, 2317.381104, 0.002444, 7.070245, 2479.703125, 0.000815, 6.682799, 2515.833252, 0.010137, 8.477206, 2561.61084, 0.000391, 3.749389, 2613.110352, 0.001626, 15.019173, 2804.260254, 0.000842, 21.935448, 2883.682617, 0.002305, 27.648201, 3015.0625, 0.001613, 10.331674, 3081.917725, 0.000709, 4.087109, 3111.529785, 0.005472, 10.510063, 3284.137695, 0.000998, 7.449438, 3295.18042, 0.000511, 1.867497, 3368.331299, 0.000213, 4.669041, 3772.708252, 0.000726, 5.320508, 4001.533936, 0.000241, 9.849531, 4124.147461, 0.000802, 7.056365, 4472.957031, 0.002044, 16.079494, 4581.986816, 0.001822, 8.532085, 4669.726074, 0.003026, 9.444813, 4891.569824, 0.002711, 20.160053, 4964.086426, 0.002357, 18.835793, 5082.086426, 0.002569, 12.511778, 5179.504883, 0.000698, 6.807212, 5278.734375, 0.000878, 20.656956, 5566.525391, 0.000525, 16.597622, 5639.368164, 0.00051, 7.764874, 5959.746094, 0.001038, 10.573436, 6025.998047, 0.000775, 12.488637, 6102.941895, 0.000323, 5.420206, 6173.547363, 0.000309, 5.542965, 6189.633301, 0.001275, 14.232457, 6277.474609, 0.000938, 7.338445, 6678.512695, 0.001761, 8.470985, 6786.57666, 0.000846, 13.598018, 6916.273926, 0.000393, 7.503682, 7375.572754, 0.002383, 16.232798, 7562.564941, 0.000855, 20.183184, 7695.012207, 0.000417, 16.043375, 7762.586426, 0.000413, 14.447403, 7863.922363, 0.000209, 8.105968, 7925.215332, 0.000457, 6.043715, 8017.818359, 0.00042, 12.241597, 8041.269531, 0.003872, 26.54183, 8103.96875, 0.001722, 18.105949, 8328.68457, 0.000722, 18.033136, 8586.802734, 0.000336, 16.653969, 8698.495117, 0.000859, 7.180219, 8858.820312, 0.000529, 19.036358, 8957.183594, 0.001841, 26.760918, 9065.344727, 0.000732, 20.392948, 9157.396484, 0.002888, 23.03721, 9269.407227, 0.002551, 26.301285, 9377.011719, 0.001449, 25.39143, 9515.041992, 0.000696, 12.943462, 9562.766602, 0.002269, 13.950555, 9607.667969, 0.005111, 23.578611, 9687.6875, 0.003894, 28.575378, 9989.402344, 0.000399, 15.707764, 10282.552734, 0.001061, 20.208138, 10327.802734, 0.0003, 10.552389, 10488.661133, 0.000235, 12.397579, 10648.508789, 0.001874, 17.262917, 10831.519531, 0.003074, 24.761675, 10864.832031, 0.001249, 16.529461, 10941.869141, 0.000381, 16.718241, 11156.603516, 0.001875, 21.713667, 11254.412109, 0.013178, 36.834866, 11342.352539, 0.001167, 14.919488, 11581.611328, 0.000214, 9.21423, 11965.047852, 0.000325, 10.931469, 12061.789062, 0.001218, 23.644535, 12305.074219, 0.00082, 15.380918, 12385.291992, 0.002583, 29.364182, 12496.516602, 0.001007, 15.01851, 12591.380859, 0.001136, 16.317043, 12665.214844, 0.00501, 28.200871, 12789.878906, 0.003854, 19.872208, 12825.301758, 0.002012, 14.301321, 12867.842773, 0.005022, 27.561678, 12915.612305, 0.00071, 13.972367, 13027.667969, 0.002152, 26.986506, 13064.704102, 0.000925, 13.762746, 13111.56543, 0.000823, 14.285204, 13351.879883, 0.000364, 11.880802, 13464.155273, 0.000762, 6.964271, 13555.791992, 0.001053, 18.429821, 13709.181641, 0.000971, 20.015091, 13772.294922, 0.000487, 12.299965, 13895.378906, 0.001786, 21.528618, 13971.240234, 0.000572, 13.822401, 14027.78125, 0.003946, 10.967069, 14079.694336, 0.005151, 26.425714, 14142.944336, 0.001714, 16.818758, 14185.850586, 0.006692, 28.963013, 14299.363281, 0.004203, 20.327908, 14561.602539, 0.003719, 18.994972, 14608.426758, 0.002286, 13.06953, 14736.058594, 0.004867, 28.558163, 14849.389648, 0.00285, 22.943573, 15050.214844, 0.008497, 25.42787, 15165.344727, 0.014194, 24.587471, 15249.318359, 0.021531, 28.31258, 15290.967773, 0.000324, 5.178834, 15330.946289, 0.011657, 21.990866, 15443.22168, 0.01364, 24.443602, 15470.895508, 0.003525, 17.592661, 15553.310547, 0.001259, 13.866089, 15627.710938, 0.004695, 10.234738, 15764.485352, 0.003827, 20.225008, 15918.038086, 0.002675, 19.367037, 15972.330078, 0.012494, 32.54887, 16054.003906, 0.003774, 15.294157, 16143.079102, 0.002529, 18.360466, 16334.577148, 0.000288, 9.00506, 16389.558594, 0.001368, 23.47513, 16784.992188, 0.002086, 28.040857, 16888.738281, 0.001412, 21.997124, 17058.921875, 0.001706, 26.481009, 17093.212891, 0.000606, 11.492718, 17146.025391, 0.000432, 10.851308, 17167.626953, 0.000863, 15.251913, 17306.832031, 0.000355, 9.436954, 17366.048828, 0.000562, 12.232207, 17436.480469, 0.000889, 7.242637, 17571.832031, 0.006658, 21.849604, 17649.546875, 0.000583, 12.535179, 17793.712891, 0.0003, 12.570252, 18244.339844, 0.000403, 14.145686, 18428.542969, 0.000411, 14.156655, 18502.101562, 0.000282, 12.38803, 18577.035156, 0.000306, 13.113158, 18696.6875, 0.000735, 8.321784, 18801.705078, 0.000556, 15.061402, 18907.255859, 0.000809, 18.031473, 19116.222656, 0.000756, 8.610107, 19211.492188, 0.00051, 19.015539, 19311.804688, 0.000824, 17.440859, 19429.244141, 0.000238, 7.827633, 19459.095703, 0.000792, 19.677588, 19560.162109, 0.000773, 9.5969, 19732.025391, 0.002982, 24.667036, 19771.5625, 0.000543, 12.56244, 19866.396484, 0.001572, 13.247924, 20051.427734, 0.000679, 13.229525, 20149.583984, 0.001052, 13.012257, 20221.664062, 0.000449, 11.736971, 20333.203125, 0.001247, 20.463228, 20384.873047, 0.000734, 18.862093, 20414.990234, 0.00103, 13.234624, 20457.398438, 0.001797, 22.644344, 20518.146484, 0.001556, 21.834213, 20540.365234, 0.000728, 13.229052, 20603.003906, 0.000359, 12.328771, 20749.556641, 0.00066, 17.962471, 20879.238281, 0.000268, 8.494857, 20908.246094, 0.001617, 24.755974, 21156.685547, 0.001038, 19.021475, 21323.166016, 0.001136, 16.336912, 21511.496094, 0.00114, 22.921242, 21604.226562, 0.001325, 15.637077, 21669.640625, 0.002992, 30.051563, 21789.0, 0.000945, 21.157837, 21814.650391, 0.000201, 7.721387, 21957.357422, 0.000553, 7.493587 ]
                            },
                            {
                                "key": "bridge2_2",
                                "value": [ 69.181412, 0.014625, 1.304347, 76.871597, 0.000579, 0.149231, 127.644684, 0.000242, 2.884052, 335.044373, 0.001483, 2.691264, 571.485168, 0.002084, 2.121529, 716.579102, 0.000985, 3.449665, 832.4245, 0.000325, 0.613714, 951.261475, 0.000509, 8.542502, 1111.920776, 0.00241, 6.136787, 1278.496948, 0.000395, 1.736718, 1302.160034, 0.000886, 1.749431, 1488.595093, 0.00145, 5.037213, 1542.657227, 0.000567, 3.110525, 1589.024902, 0.000176, 3.531955, 1632.935425, 0.001302, 7.715878, 1783.452148, 0.000146, 1.932886, 1818.070068, 0.000605, 3.167353, 1894.531738, 0.000506, 8.997136, 1948.147583, 0.000725, 1.952123, 2080.594238, 0.000305, 8.074014, 2323.302246, 0.000225, 7.675617, 2489.460938, 0.000565, 9.904154, 2551.510742, 0.000473, 6.65581, 2614.05835, 0.000815, 3.426316, 3094.906006, 0.001058, 12.155456, 4001.053955, 0.000131, 3.520982, 4085.080811, 0.000202, 7.361584, 4657.909668, 0.000709, 5.941459, 4791.640137, 0.000274, 6.496823, 4948.448242, 0.000308, 12.402355, 5014.07373, 0.000213, 6.771771, 5075.944824, 0.000694, 15.009668, 6239.784668, 0.000839, 13.143253, 7885.071777, 0.000503, 10.002538, 8669.433594, 0.000179, 7.009876, 10617.256836, 0.000288, 11.737617, 11262.395508, 0.001944, 18.73004, 14213.713867, 0.002396, 23.357807, 14273.811523, 0.002406, 21.025373, 14457.322266, 0.001178, 14.104172, 14518.123047, 0.001069, 13.204226, 14579.241211, 0.001406, 15.77701, 14621.328125, 0.000283, 8.269472, 14881.217773, 0.002018, 21.929821, 15084.213867, 0.006375, 28.763313, 15191.053711, 0.000643, 11.38236, 15229.90625, 0.006123, 27.86112, 15325.453125, 0.004348, 10.4251, 15369.987305, 0.001047, 12.328098, 15452.236328, 0.002775, 19.430868, 15529.952148, 0.00026, 6.850427, 15657.22168, 0.006016, 27.382439, 15853.999023, 0.000623, 11.027631, 15936.645508, 0.002064, 17.000223, 15971.40918, 0.000698, 10.336256, 15995.917969, 0.001492, 15.140337, 16044.658203, 0.001056, 15.319195, 17524.625, 0.000835, 12.719286, 19503.644531, 0.000563, 16.134371 ]
                            },
                            {
                                "key": "bridge2_3",
                                "value": [ 3.010823, 0.00211, 0.80225, 11.142573, 0.00018, 0.252358, 52.378033, 0.00022, 0.726848, 59.658108, 0.000141, 0.063934, 68.885727, 0.010489, 0.847209, 76.918999, 0.000482, 0.156377, 335.333923, 0.001747, 3.086407, 564.597656, 0.000145, 1.451819, 571.674805, 0.001914, 1.742992, 716.494995, 0.000787, 3.229338, 831.891541, 0.000546, 0.57682, 951.984924, 0.001174, 7.451522, 1111.151978, 0.004152, 5.829861, 1167.901489, 0.001221, 14.806572, 1369.039673, 0.052137, 23.041216, 1495.944214, 0.000787, 6.859266, 1548.149658, 0.002874, 5.124998, 1633.898071, 0.000669, 8.519763, 1713.106567, 0.000551, 2.32914, 1822.454102, 0.000465, 3.330407, 1949.609741, 0.000686, 1.580619, 2115.049316, 0.002183, 21.006376, 2322.613525, 0.002759, 8.487303, 2516.963379, 0.010606, 8.238982, 2565.446533, 0.005453, 17.325634, 2608.760498, 0.016044, 33.89032, 2999.416016, 0.003497, 20.434521, 3110.754883, 0.002191, 8.108017, 3280.752441, 0.000524, 5.754465, 3368.248535, 0.000138, 3.559171, 3770.00708, 0.001215, 4.879635, 3803.921631, 0.000213, 4.271377, 4008.323975, 0.00054, 3.477668, 4121.489258, 0.000642, 6.087853, 4529.843262, 0.000619, 8.238405, 4553.879395, 0.000933, 13.236378, 4579.533203, 0.00047, 7.383568, 4668.250488, 0.001165, 7.069748, 4881.296875, 0.002669, 23.122305, 5081.041016, 0.000611, 12.884148, 5178.195312, 0.002356, 25.537304, 5362.501465, 0.002002, 25.656942, 5958.213867, 0.001049, 8.571946, 6025.437012, 0.000272, 8.760951, 6157.616211, 0.00078, 12.654201, 6266.520508, 0.001994, 18.851149, 6497.347656, 0.002071, 23.249208, 6677.696289, 0.000624, 6.04301, 6784.410156, 0.000892, 10.454085, 7921.694824, 0.000228, 4.388505, 8040.224609, 0.002956, 13.903334, 8190.756348, 0.000488, 16.342289, 8291.043945, 0.000497, 17.038248, 8579.300781, 0.000339, 13.585431, 8698.805664, 0.000211, 6.247111, 9156.644531, 0.001171, 20.668661, 9549.834961, 0.002349, 8.797608, 9618.710938, 0.000491, 7.917603, 9702.314453, 0.010329, 29.175632, 10581.107422, 0.002262, 26.365643, 10662.875, 0.001976, 23.223764, 11336.423828, 0.007764, 15.717974, 11962.438477, 0.000185, 7.975594, 12733.780273, 0.016229, 38.657822, 12811.816406, 0.004055, 17.961617, 12952.791016, 0.006874, 30.555763, 13463.958984, 0.000646, 6.098532, 13626.319336, 0.001744, 20.680696, 13861.666992, 0.000606, 18.708782, 14012.242188, 0.005557, 26.0012, 14082.051758, 0.015636, 38.660156, 14175.685547, 0.010724, 35.105602, 14445.137695, 0.001569, 15.898761, 14479.606445, 0.003545, 19.519289, 14531.566406, 0.002397, 15.901875, 14575.769531, 0.002163, 13.975792, 14605.644531, 0.012444, 27.272881, 14724.489258, 0.006729, 30.275671, 14811.918945, 0.002783, 22.516815, 14927.876953, 0.003124, 17.434015, 15012.667969, 0.005388, 24.145411, 15147.332031, 0.028781, 17.663378, 15196.333008, 0.00373, 18.658466, 15242.811523, 0.023286, 21.410818, 15331.989258, 0.0172, 17.855293, 15554.124023, 0.005005, 23.317713, 15629.001953, 0.004375, 9.664922, 15731.080078, 0.020639, 36.056664, 15896.051758, 0.005976, 26.754871, 16021.216797, 0.011642, 25.26185, 16279.52832, 0.001665, 24.43363, 16383.25, 0.000614, 17.225456, 17119.650391, 0.000543, 17.665236, 17434.960938, 0.001585, 7.575384, 17585.417969, 0.012437, 14.370623, 17660.5, 0.005588, 29.062799, 18116.005859, 0.001079, 21.990875, 18297.681641, 0.001724, 25.005663, 18541.423828, 0.0004, 16.433176, 18708.677734, 0.000868, 20.527386, 18884.962891, 0.000558, 17.999775, 19562.097656, 0.001644, 8.651575, 19734.658203, 0.002249, 22.116343, 20195.257812, 0.001221, 8.756657, 20264.234375, 0.001127, 21.336208, 20609.128906, 0.000253, 9.276795, 20777.013672, 0.001324, 23.878399, 21234.035156, 0.001407, 24.248718, 21587.873047, 0.00217, 24.948448, 21959.642578, 0.000755, 10.408491 ]
                            },
                            {
                                "key": "bridge3_1",
                                "value": [ 1.508925, 0.002612, 1.433447, 8.248118, 0.000404, 0.641385, 13.765986, 0.000224, 0.501863, 16.102871, 0.000185, 0.660885, 59.983276, 0.00016, 0.150188, 68.965942, 0.003177, 1.01789, 166.461884, 0.002385, 12.442312, 240.896667, 0.001279, 5.567014, 335.17157, 0.000967, 3.371847, 405.814636, 0.000203, 6.294396, 593.562073, 0.001365, 8.96408, 652.540771, 0.000511, 0.512067, 716.872192, 0.000468, 3.420264, 851.503479, 0.001415, 19.72389, 898.860474, 0.001543, 12.788546, 1074.009888, 0.026553, 1.770106, 1105.403198, 0.008989, 4.981238, 1168.046997, 0.007414, 17.942093, 1280.446533, 0.000604, 2.529132, 1304.329834, 0.000385, 1.578557, 1506.510864, 0.000846, 10.006237, 1791.936523, 0.000509, 1.402443, 1807.823975, 0.000821, 7.977401, 1826.823853, 0.000551, 1.65111, 1949.609009, 0.005127, 2.510094, 2020.11084, 0.03625, 12.576616, 2141.938721, 0.01181, 6.683118, 2207.823975, 0.046784, 10.692806, 2353.123047, 0.000185, 8.152187, 3040.422852, 0.025068, 7.443649, 3120.179199, 0.000179, 3.712904, 3306.641113, 0.000726, 3.901677, 4007.989746, 0.000647, 14.245003, 4095.072754, 0.000611, 8.850149, 4111.70459, 0.000535, 7.287564, 4150.338379, 0.00083, 5.189553, 4219.141602, 0.005328, 11.757401, 4329.260742, 0.000784, 15.673055, 5388.863281, 0.00578, 11.922046, 5468.031738, 0.000627, 10.828541, 6063.815918, 0.003863, 12.516408, 6304.600098, 0.000284, 11.264554, 6451.072754, 0.000531, 14.323649, 6564.668457, 0.000433, 13.03677, 6727.897461, 0.002949, 15.956694, 6831.981445, 0.000627, 7.432573, 8063.308105, 0.004048, 18.44334, 8277.77832, 0.002334, 12.321375, 8436.692383, 0.000966, 8.307311, 8718.625, 0.000154, 4.589221, 9529.173828, 0.000582, 13.912266, 9764.964844, 0.002332, 14.442199, 11166.292969, 0.001421, 15.611695, 12543.958984, 0.000672, 13.516374, 15215.387695, 0.000447, 12.397572, 15262.415039, 0.000811, 14.19051, 15364.226562, 0.000221, 5.327751 ]
                            },
                            {
                                "key": "bridge3_2",
                                "value": [ 2.248799, 0.004831, 1.831614, 6.915609, 0.000715, 0.903042, 42.151012, 0.000591, 2.464849, 54.599117, 0.001075, 1.809558, 68.804855, 0.003651, 0.728517, 119.828934, 0.001468, 3.314821, 179.575806, 0.000209, 2.517822, 198.292526, 0.001569, 7.444994, 335.547394, 0.000928, 4.745528, 553.513855, 0.000146, 1.622977, 571.689392, 0.001279, 1.960651, 644.157288, 0.000186, 0.496206, 653.215454, 0.00033, 0.424359, 716.425842, 0.000696, 3.002969, 937.40094, 0.000827, 8.532348, 1000.904785, 0.000163, 2.12591, 1072.072144, 0.043686, 1.773947, 1114.451416, 0.020997, 4.707254, 1178.491455, 0.000822, 4.403052, 1281.330933, 0.000608, 1.883356, 1304.779541, 0.000357, 1.727467, 1494.090332, 0.000945, 8.717725, 1792.306885, 0.000267, 1.354911, 1824.371216, 0.000205, 1.87429, 1880.692749, 0.006414, 18.263588, 1946.504639, 0.002546, 3.716598, 2014.699341, 0.019738, 6.726615, 2141.492432, 0.036537, 3.824445, 2191.29541, 0.02529, 5.396686, 2319.412109, 0.001425, 10.575798, 3035.760498, 0.008407, 5.509841, 3073.632812, 0.000429, 4.326249, 3139.884033, 0.000205, 4.948046, 3199.214355, 0.000993, 6.054691, 4144.802246, 0.00095, 3.491583, 4225.59375, 0.001296, 3.222366, 5378.953125, 0.001611, 9.652519, 6827.48584, 0.000541, 7.377331, 8273.588867, 0.000339, 5.519207, 8432.118164, 0.000246, 6.237939, 10480.022461, 0.001671, 12.531771 ]
                            },
                            {
                                "key": "bridge3_3",
                                "value": [ 3.747894, 0.003768, 1.816976, 11.933357, 0.000277, 0.671984, 14.86301, 0.00021, 0.858157, 59.959984, 0.000154, 0.051097, 69.64801, 0.004161, 1.420802, 77.075172, 0.000275, 0.982257, 117.28421, 0.000262, 2.882924, 180.820877, 0.002927, 4.441645, 333.423462, 0.000798, 2.635395, 414.51474, 0.000221, 7.706454, 593.192566, 0.001553, 9.977828, 652.939087, 0.000541, 0.455315, 715.656738, 0.000506, 3.390082, 884.264587, 0.00035, 5.131414, 946.245789, 0.000317, 4.993124, 1073.27063, 0.033221, 1.656441, 1105.488037, 0.014363, 4.918004, 1141.345459, 0.00064, 4.682444, 1280.056152, 0.000476, 2.090885, 1303.796509, 0.000434, 1.648666, 1504.0802, 0.001054, 8.401617, 1794.418091, 0.000515, 1.733808, 1829.341675, 0.001238, 2.592354, 1946.753662, 0.005583, 4.861243, 2012.37085, 0.051646, 13.320028, 2035.822632, 0.000649, 4.329723, 2143.284424, 0.018492, 5.782314, 2176.017334, 0.001976, 6.895691, 2202.862061, 0.067956, 12.01925, 2264.464844, 0.000794, 3.303191, 2847.260986, 0.00024, 9.021946, 3041.311768, 0.033264, 6.34061, 3145.216309, 0.002969, 10.450456, 3209.701172, 0.000934, 11.398689, 3290.215332, 0.000656, 8.295879, 4136.371094, 0.001156, 7.111701, 4218.243652, 0.003957, 9.151593, 4368.782715, 0.00063, 12.620711, 5387.893066, 0.005972, 9.834026, 5465.194336, 0.000575, 5.954172, 6064.963379, 0.005765, 11.773438, 6453.089355, 0.000419, 9.311151, 6558.389648, 0.000688, 10.209957, 6830.645996, 0.001015, 6.89578, 7174.266602, 0.000825, 8.155178, 8049.311523, 0.003636, 19.101259, 8278.334961, 0.004925, 10.010448, 8436.020508, 0.001001, 9.770394, 8609.711914, 0.000342, 9.725917, 8734.678711, 0.000221, 4.818353, 9427.037109, 0.000751, 11.479291, 9526.957031, 0.000857, 11.064899, 9759.619141, 0.002663, 16.52865, 10498.951172, 0.002311, 9.213052, 10930.569336, 0.000457, 8.565297, 12563.097656, 0.001318, 14.722142, 13977.123047, 0.000463, 10.674807, 14055.928711, 0.000651, 11.136445, 15150.581055, 0.000946, 13.838027, 15230.128906, 0.000587, 10.111196, 15388.430664, 0.000638, 8.724669, 15470.404297, 0.000403, 8.052253, 16246.319336, 0.000921, 12.771616, 17820.376953, 0.000449, 10.399199, 20263.585938, 0.000255, 8.63846 ]
                            },
                            {
                                "key": "bridge3_4",
                                "value": [ 1.62694, 0.000793, 0.376336, 12.223742, 0.000127, 0.06645, 59.936676, 0.00016, 0.372832, 69.039856, 0.005653, 0.986645, 123.157326, 0.001167, 7.179042, 177.086624, 0.000552, 6.846924, 255.941238, 0.000707, 8.14924, 334.900085, 0.000753, 3.921286, 553.232056, 0.000238, 1.960857, 566.04248, 0.000105, 0.823199, 580.845886, 0.001449, 6.562889, 653.347778, 0.000373, 0.447321, 716.902893, 0.000279, 3.441823, 952.323608, 0.000358, 5.724811, 1001.326416, 0.000865, 2.896477, 1074.229248, 0.041705, 3.424556, 1114.939453, 0.064583, 4.402061, 1143.110962, 0.000408, 2.060951, 1183.97876, 0.00233, 5.999122, 1283.540649, 0.001615, 1.681832, 1306.491699, 0.000677, 1.632779, 1512.997925, 0.000558, 7.41154, 1793.442139, 0.000206, 1.261214, 1824.757446, 0.000168, 1.711216, 1883.838135, 0.003451, 16.871883, 1950.966553, 0.003087, 2.869306, 2008.635742, 0.011283, 11.066192, 2143.640625, 0.018242, 5.104819, 2189.156982, 0.008912, 7.816307, 2257.112793, 0.040499, 13.19564, 2327.92627, 0.001382, 8.049598, 2617.451904, 0.000192, 3.628399, 3084.688477, 0.001563, 5.559543, 3150.001709, 0.004456, 10.340909, 3293.996582, 0.001056, 6.103829, 4013.803711, 0.000208, 4.383827, 4144.457031, 0.000826, 5.747004, 4224.736328, 0.005287, 8.444529, 4364.421875, 0.000782, 11.769128, 5398.289551, 0.007559, 12.869051, 5473.098633, 0.001059, 6.107664, 6281.560547, 0.002884, 15.992682, 6579.23877, 0.000978, 9.943731, 6840.202637, 0.00152, 6.632411, 7362.940918, 0.000638, 11.291843, 8083.694336, 0.002351, 14.385659, 8290.017578, 0.00195, 6.994858, 8448.473633, 0.000761, 5.819654, 8723.956055, 0.000208, 7.044412, 9698.34375, 0.000316, 6.188337, 9770.089844, 0.000368, 6.450848, 10490.217773, 0.004077, 15.04781, 10945.949219, 0.001255, 8.245144, 12092.21582, 0.002588, 15.649858, 12310.308594, 0.00036, 9.290936, 13675.261719, 0.000414, 8.961748, 13739.422852, 0.000473, 10.012875, 13844.80957, 0.000276, 5.493377, 13920.643555, 0.000214, 4.852397, 14000.506836, 0.000816, 11.839604, 14053.117188, 0.000387, 9.60094, 15089.257812, 0.000246, 6.360471, 15170.794922, 0.000364, 4.563582, 15292.249023, 0.000198, 6.085302, 15369.666016, 0.000192, 6.159965, 15671.686523, 0.000214, 6.69463 ]
                            },
                            {
                                "key": "bridge4_1",
                                "value": [ 60.061459, 0.001041, 0.095611, 181.166473, 0.012651, 14.684413, 245.131668, 0.006243, 13.976833, 335.97702, 0.005775, 4.766876, 421.707397, 0.004766, 14.545031, 590.482422, 0.005507, 11.269454, 718.168762, 0.002885, 10.62374, 817.052917, 0.011513, 0.694062, 1076.559204, 0.000772, 2.041085, 1498.47644, 0.001217, 8.994442, 1632.675293, 0.033857, 1.615238, 2447.809814, 0.002928, 3.291658, 3229.633057, 0.001771, 7.314033, 3262.477295, 0.000744, 3.875319, 3315.193115, 0.001134, 4.639191, 4910.961426, 0.005228, 9.02508 ]
                            },
                            {
                                "key": "bridge4_2",
                                "value": [ 60.015121, 0.002172, 0.047086, 120.416428, 0.001848, 5.414458, 179.779419, 0.001148, 4.629349, 235.950836, 0.000911, 6.392385, 334.156311, 0.0008, 4.476977, 571.022095, 0.001266, 5.277787, 716.001953, 0.000556, 3.138796, 755.699524, 0.002012, 9.024407, 814.974731, 0.015727, 0.990192, 1079.377441, 0.000903, 1.668959, 1629.870605, 0.02004, 1.531515, 1656.204712, 0.004173, 5.245696, 2130.172852, 0.001959, 4.931314, 2427.457764, 0.007918, 5.807051, 3227.566406, 0.004793, 2.623168, 3313.180908, 0.003065, 5.590382, 4050.076172, 0.00165, 4.082528, 5860.547852, 0.005539, 9.40602, 5997.748047, 0.002263, 5.870232, 6625.908203, 0.0048, 10.463133, 6811.774414, 0.003452, 10.038642 ]
                            },
                            {
                                "key": "bridge4_3",
                                "value": [ 1.876773, 0.000323, 0.233964, 40.402134, 0.000345, 1.995033, 53.501022, 0.00028, 1.034347, 60.034176, 0.030216, 0.042544, 120.004356, 0.000597, 0.035419, 180.233704, 0.000383, 2.079496, 215.708954, 0.000251, 3.745867, 240.336456, 0.000183, 1.674409, 264.644623, 0.000254, 3.575578, 337.061096, 0.003047, 5.218417, 591.133057, 0.006545, 10.425782, 664.065491, 0.003771, 14.486411, 817.014282, 0.013778, 0.587241, 884.471741, 0.006239, 14.597882, 951.543823, 0.000954, 11.417145, 1016.829468, 0.000485, 8.68034, 1083.308716, 0.00108, 2.756226, 1491.301147, 0.00201, 10.824973, 1632.988892, 0.038656, 2.03576, 1790.336182, 0.000767, 2.532841, 1824.701782, 0.000652, 2.426882, 2427.143066, 0.014319, 8.772316, 2446.516357, 0.014836, 2.678695, 2449.673828, 0.000363, 1.230861, 3066.737549, 0.000374, 6.810662, 3234.210449, 0.001919, 4.29491, 3262.109131, 0.001273, 5.728431, 3318.52832, 0.006413, 13.999853, 4060.864014, 0.001591, 3.485189, 4080.678711, 0.001502, 6.124601, 4166.800781, 0.000651, 3.234866, 4875.753418, 0.00054, 3.724969, 4896.099609, 0.003296, 5.877708, 6872.877441, 0.000833, 9.744532, 8306.300781, 0.000524, 7.47252 ]
                            },
                            {
                                "key": "bridge5_1",
                                "value": [ 3.489892, 0.004936, 0.18217, 6.962576, 0.000668, 0.572343, 9.473044, 0.001205, 1.19407, 60.004929, 0.003213, 0.04991, 69.121948, 0.000586, 1.380683, 119.974991, 0.000413, 0.037639, 180.015976, 0.000348, 0.039761, 240.316055, 0.000225, 1.09762, 300.007996, 0.000205, 0.017137, 419.859955, 0.000141, 0.451997, 561.128296, 0.000785, 3.492215, 582.338806, 0.002983, 7.547337, 629.23175, 0.026522, 3.072425, 718.105408, 0.000394, 3.023133, 816.970764, 0.00132, 1.219237, 1085.495239, 0.000523, 1.701464, 1113.491943, 0.002075, 5.957096, 1187.588501, 0.000214, 4.662248, 1253.210327, 0.021265, 4.956497, 1272.750366, 0.014761, 4.70523, 1410.233521, 0.000249, 5.29222, 1513.726196, 0.000289, 5.109911, 1616.013794, 0.002707, 5.231932, 1658.608887, 0.001089, 4.606554, 1795.304199, 0.000259, 1.921727, 1829.966675, 0.000256, 2.966181, 1846.111694, 0.011383, 9.884477, 1860.407349, 0.000746, 2.670676, 1895.48938, 0.015154, 4.919961, 1983.124756, 0.001215, 9.181504, 2017.794556, 0.000865, 5.523695, 2141.770508, 0.005271, 3.996484, 2421.482178, 0.00098, 7.117011, 2504.446045, 0.005169, 7.992173, 2533.698242, 0.008394, 7.286667, 3067.091797, 0.001374, 6.162265, 3125.273193, 0.000512, 6.643832, 3156.55127, 0.001191, 5.228751, 3202.097656, 0.002164, 7.0432, 3218.296387, 0.002849, 6.863196, 3230.795654, 0.000329, 2.141508, 3732.272217, 0.000868, 8.793435, 3788.125, 0.002793, 7.272663, 3865.788818, 0.000258, 4.630651, 3920.044434, 0.002476, 6.975389, 4047.428223, 0.000247, 3.792279, 4658.316895, 0.000866, 8.773506, 4718.266113, 0.000215, 3.59888, 4871.581543, 0.000201, 4.563917, 5777.506836, 0.000285, 5.96221, 6182.834961, 0.000312, 5.848593, 6286.499512, 0.001278, 6.311549, 6299.311035, 0.0036, 9.508874, 6343.623535, 0.00823, 5.362536, 6871.153809, 0.000224, 4.899943, 6910.572266, 0.00051, 4.793546, 6939.720703, 0.001867, 10.120936, 6989.558594, 0.000562, 5.624929, 7200.849121, 0.002197, 8.852717, 7351.815918, 0.002078, 9.918694, 7548.020996, 0.001129, 9.449143, 7834.674316, 0.000462, 7.280205, 8162.70166, 0.000444, 7.181173, 10105.392578, 0.000416, 6.835901, 11377.625977, 0.001292, 8.966243, 11465.633789, 0.000387, 4.145062, 12585.942383, 0.000559, 7.286771, 12630.220703, 0.000764, 7.634803, 12686.951172, 0.001998, 9.708143, 13088.104492, 0.000333, 6.321844, 13142.191406, 0.000441, 6.655074, 13346.764648, 0.000258, 5.291727, 13459.359375, 0.0006, 7.647567, 13699.595703, 0.000221, 4.119453, 13752.580078, 0.000263, 6.072732, 14087.925781, 0.000312, 6.29201, 14274.413086, 0.000453, 6.36198, 14606.84082, 0.000384, 6.620208, 14982.818359, 0.000215, 4.778998, 15048.330078, 0.000916, 8.315126, 15148.865234, 0.002238, 11.019954, 15208.004883, 0.000988, 3.775458, 15265.52832, 0.00134, 4.001154, 15329.330078, 0.000286, 4.530061, 15667.155273, 0.000593, 6.251815, 16510.814453, 0.001186, 8.007251, 16572.683594, 0.000467, 6.757729, 16853.439453, 0.000243, 5.456197, 17152.556641, 0.000349, 6.025558, 17412.890625, 0.000597, 7.243359, 17456.490234, 0.000884, 8.084975, 17520.359375, 0.00144, 8.049395, 17612.605469, 0.001899, 10.017162, 17777.671875, 0.000963, 3.95575, 17873.433594, 0.0018, 8.744143, 17982.921875, 0.001434, 9.678226, 18169.039062, 0.001085, 7.42982, 18201.234375, 0.001097, 9.172513, 18443.589844, 0.000359, 4.049396, 18563.333984, 0.000282, 4.180208, 18752.076172, 0.000436, 6.064416, 18828.048828, 0.000487, 7.395732, 18868.880859, 0.000874, 7.522124, 18962.089844, 0.000266, 4.524827, 19156.154297, 0.000369, 6.017874, 19188.671875, 0.000326, 3.798319, 19371.726562, 0.002095, 4.061873, 19408.439453, 0.002392, 9.481513, 19438.947266, 0.002917, 9.823345, 19473.408203, 0.002104, 8.20237, 19489.96875, 0.001018, 4.088657, 19560.087891, 0.000214, 2.625317, 19630.068359, 0.000244, 4.53258, 19683.294922, 0.001763, 4.068632, 19840.550781, 0.000253, 3.826383, 20214.197266, 0.000247, 3.596692, 20294.654297, 0.000957, 8.01984, 20668.513672, 0.00058, 7.609443, 20716.386719, 0.000656, 6.289616, 20819.462891, 0.000338, 6.489198, 20959.941406, 0.00022, 4.26504, 21019.064453, 0.000178, 3.545516, 21271.228516, 0.000291, 4.77006, 21369.888672, 0.000326, 5.810701, 21408.773438, 0.00029, 5.716063, 21544.400391, 0.000909, 6.854238, 21683.376953, 0.000726, 8.378757, 21708.921875, 0.000624, 7.101525, 21842.871094, 0.000308, 5.716913 ]
                            },
                            {
                                "key": "bridge5_2",
                                "value": [ 8.299981, 0.007239, 1.775538, 35.739708, 0.001158, 3.392185, 60.007156, 0.006661, 0.042963, 562.747314, 0.003058, 6.085718, 627.891785, 0.014007, 3.354573, 819.257935, 0.000462, 1.322437, 1081.473267, 0.000744, 3.215703, 1242.505981, 0.029861, 7.617859, 1257.539551, 0.011642, 3.244442, 1263.381714, 0.003491, 1.515112, 1613.491333, 0.00293, 6.482392, 1656.878662, 0.000942, 4.830327, 1829.395996, 0.004432, 3.999248, 1895.636353, 0.008475, 6.116477, 2009.709595, 0.006119, 9.909979, 2138.261475, 0.00442, 5.340464, 3065.916748, 0.000799, 4.66109, 3174.520996, 0.001824, 4.285288, 3801.982422, 0.001849, 8.557835, 6276.246094, 0.003025, 7.792295, 6353.098145, 0.000973, 3.536233, 6406.86084, 0.00085, 7.069314, 6924.586426, 0.001012, 5.078285, 7189.313477, 0.000993, 6.930074, 12718.061523, 0.000629, 3.094344, 16544.484375, 0.000789, 4.06665, 17635.919922, 0.000562, 4.060733, 17742.580078, 0.000658, 4.312611, 17830.613281, 0.002, 7.592653, 18062.269531, 0.001731, 8.555066, 18265.615234, 0.000518, 2.783976, 18424.265625, 0.001092, 4.025745, 19371.447266, 0.003629, 10.679681, 19686.566406, 0.001023, 5.897242, 20153.109375, 0.000769, 3.504916, 20307.896484, 0.000802, 4.559036, 20464.427734, 0.000651, 5.192434, 20614.480469, 0.000853, 5.478099, 20779.613281, 0.000472, 2.674421, 21569.916016, 0.000555, 2.867651 ]
                            },
                            {
                                "key": "bridge5_3",
                                "value": [ 60.072933, 0.012928, 0.040015, 73.317352, 0.01459, 5.322607, 123.566765, 0.001536, 7.409726, 180.444031, 0.000553, 3.314604, 558.179993, 0.002152, 4.477712, 630.466919, 0.008103, 3.354978, 635.55957, 0.002094, 0.492311, 644.050476, 0.000827, 0.422293, 815.140015, 0.001928, 4.83056, 1112.577637, 0.002676, 7.369462, 1260.604736, 0.011531, 3.592061, 1267.842163, 0.002824, 2.096239, 1612.851807, 0.002169, 5.572941, 1658.484375, 0.000794, 4.33936, 1892.182617, 0.005908, 6.312764, 2134.802002, 0.000614, 4.154952, 2197.965088, 0.004428, 10.446239, 2506.723633, 0.01723, 13.118731, 2548.30957, 0.00105, 4.026087, 3059.779541, 0.001768, 5.305701, 3170.265137, 0.003592, 6.628459, 3324.917969, 0.000869, 3.965643, 3785.700684, 0.002499, 8.571326, 3905.060791, 0.003543, 10.445871, 6331.4375, 0.001107, 5.691866 ]
                            },
                            {
                                "key": "bridge5_4",
                                "value": [ 0.946903, 0.001041, 0.479664, 5.906691, 0.000264, 0.347773, 8.464092, 0.001087, 0.505965, 32.548355, 0.000232, 2.276716, 38.28508, 0.000328, 1.586108, 60.005764, 0.002358, 0.053156, 79.429253, 0.0044, 7.959409, 119.968361, 0.002066, 0.032266, 179.967377, 0.000474, 0.046705, 239.43399, 0.000725, 0.90437, 299.961487, 0.000186, 0.031863, 330.886566, 0.000428, 5.470615, 358.267334, 0.000414, 4.616958, 420.040924, 0.000133, 0.377569, 519.114502, 0.000188, 4.368572, 561.244324, 0.000719, 3.378025, 584.719788, 0.003385, 7.588561, 628.347168, 0.02027, 1.692397, 640.281372, 0.002372, 1.184871, 719.192932, 0.000577, 3.81503, 815.49884, 0.001176, 1.018839, 954.447571, 0.000617, 3.88602, 1021.120117, 0.000163, 4.951565, 1083.7146, 0.000546, 1.872386, 1113.915527, 0.002468, 5.959532, 1144.643433, 0.000874, 7.272288, 1253.673096, 0.015394, 7.298466, 1271.806396, 0.038308, 8.265774, 1327.390381, 0.002181, 11.249752, 1371.069946, 0.002453, 7.859307, 1407.51001, 0.002393, 8.047998, 1515.147461, 0.000921, 10.449086, 1554.298462, 0.000183, 3.458752, 1615.050659, 0.003371, 5.687119, 1648.18811, 0.000758, 3.856453, 1658.538818, 0.001102, 4.565835, 1793.682861, 0.000327, 2.568546, 1824.705933, 0.011463, 5.588517, 1858.663818, 0.0017, 4.188253, 1870.291382, 0.000639, 3.216794, 1897.981079, 0.019958, 10.098625, 1953.50061, 0.00027, 3.946434, 1982.525391, 0.002729, 5.462761, 2017.251465, 0.00531, 8.225462, 2042.296265, 0.000503, 4.912649, 2141.490967, 0.006201, 6.333766, 2196.376465, 0.01482, 14.791643, 2333.989502, 0.000273, 7.746407, 2421.669189, 0.002319, 8.057189, 2475.675781, 0.001261, 6.591143, 2514.595703, 0.0004, 1.996057, 2535.202393, 0.010326, 7.818259, 2545.770508, 0.006534, 5.409133, 2552.753174, 0.020141, 15.16723, 2565.717041, 0.000461, 2.860554, 2704.048828, 0.001032, 6.966419, 3066.133301, 0.001536, 6.470237, 3102.374512, 0.000317, 6.354401, 3157.630615, 0.001409, 5.491266, 3201.807861, 0.004664, 12.063104, 3218.938721, 0.003674, 6.813832, 3315.665527, 0.00149, 6.427564, 3390.365234, 0.00019, 5.267408, 3788.444336, 0.004016, 7.786705, 3868.718506, 0.000577, 6.308004, 3901.119629, 0.003394, 5.593709, 3917.885498, 0.00286, 7.349908, 4046.950439, 0.001173, 6.089607, 4144.898438, 0.000218, 6.847757, 4514.57959, 0.001584, 11.235217, 4585.520996, 0.001196, 10.363161, 4694.767578, 0.000208, 3.64623, 4719.775391, 0.000519, 4.935266, 4870.698242, 0.000332, 5.47857, 4976.573242, 0.00022, 6.273233, 5073.57959, 0.001384, 10.101255, 5101.01123, 0.000229, 3.753368, 5178.092773, 0.000846, 8.986614, 5342.189941, 0.000501, 9.75072, 5461.224121, 0.002475, 7.89046, 5526.116699, 0.00063, 7.813502, 5777.030273, 0.000503, 6.922893, 5826.732422, 0.000773, 9.281801, 5997.189941, 0.000734, 5.426311, 6027.743164, 0.000496, 8.828249, 6150.804688, 0.000401, 6.854067, 6185.983398, 0.00042, 6.500805, 6210.789062, 0.000988, 8.94383, 6249.594238, 0.002095, 10.364131, 6285.380371, 0.00172, 6.731536, 6326.338379, 0.001773, 5.14958, 6345.458984, 0.011507, 5.591739, 6358.276855, 0.001515, 5.259985, 6372.990723, 0.001319, 9.382361, 6537.75293, 0.000954, 6.796947, 6761.944824, 0.000412, 7.105466, 6800.920898, 0.001596, 9.787606, 6874.863281, 0.000198, 4.578426, 6909.448242, 0.00145, 6.388949, 6942.081543, 0.001847, 8.453123, 6995.135742, 0.001444, 6.383667, 7130.436523, 0.002127, 12.441864, 7198.478027, 0.012787, 10.453659, 7238.095215, 0.000272, 5.312433, 7359.587402, 0.001424, 9.545792, 7389.290527, 0.002022, 8.648211, 7549.188477, 0.001481, 9.007718, 7599.828613, 0.000964, 4.358912, 7832.783203, 0.001328, 8.600541, 8154.604492, 0.00032, 6.378765, 8322.727539, 0.010528, 13.790702, 8484.65918, 0.000337, 7.501953, 8642.188477, 0.000279, 6.084585, 8833.746094, 0.000386, 7.857814, 9332.785156, 0.000717, 10.719201, 9437.510742, 0.000218, 6.867609, 9646.900391, 0.000464, 9.168609, 10044.331055, 0.0009, 11.533956, 10086.135742, 0.000435, 7.028788, 10141.220703, 0.000745, 8.394143, 10221.878906, 0.00077, 8.638263, 10282.248047, 0.00037, 6.818353, 10316.542969, 0.000453, 7.459638, 10402.37207, 0.000361, 8.579241, 10500.479492, 0.000892, 7.092868, 10560.523438, 0.000826, 8.388302, 10573.070312, 0.000442, 7.401309, 10759.916016, 0.001569, 9.130523, 10786.063477, 0.001474, 8.034962, 10797.540039, 0.000242, 3.905868, 10846.556641, 0.000379, 6.55107, 10971.260742, 0.001142, 9.473039, 11071.908203, 0.000933, 9.656631, 11176.429688, 0.001024, 11.77644, 11302.533203, 0.000663, 9.725843, 11383.825195, 0.001648, 8.718423, 11412.094727, 0.001288, 9.331512, 11466.328125, 0.000715, 5.047165, 11487.033203, 0.003512, 12.056413, 11592.050781, 0.001233, 9.977703, 11608.670898, 0.002046, 12.736033, 11781.977539, 0.000254, 7.194438, 11861.150391, 0.000319, 7.800865, 12064.203125, 0.000438, 8.984011, 12304.773438, 0.000375, 8.188048, 12377.172852, 0.00019, 4.546533, 12532.939453, 0.000745, 8.170195, 12588.455078, 0.000856, 7.783479, 12628.307617, 0.001011, 6.608756, 12660.957031, 0.000356, 3.46733, 12718.991211, 0.003443, 11.418287, 12732.946289, 0.00187, 6.748642, 12901.356445, 0.000357, 6.610877, 13056.824219, 0.000495, 7.751237, 13148.517578, 0.001517, 7.59375, 13249.246094, 0.000979, 9.049718, 13262.400391, 0.00104, 8.879411, 13297.305664, 0.000547, 8.012874, 13395.398438, 0.000468, 7.670718, 13461.563477, 0.002209, 9.583396, 13560.148438, 0.000637, 9.549962, 13699.780273, 0.00048, 6.247972, 13763.192383, 0.000811, 10.699396, 13810.753906, 0.000146, 4.710088, 13950.475586, 0.000907, 8.589164, 14037.576172, 0.000806, 8.216669, 14095.229492, 0.000652, 8.345522, 14209.114258, 0.001845, 10.241209, 14277.255859, 0.000852, 7.516389, 14301.3125, 0.001579, 9.764192, 14336.674805, 0.000681, 8.016975, 14387.865234, 0.000243, 5.794006, 14520.697266, 0.000606, 7.73344, 14593.689453, 0.000577, 7.627594, 14604.620117, 0.000568, 7.524749, 14648.40625, 0.000154, 3.219635, 14726.000977, 0.000443, 5.103977, 14825.828125, 0.000333, 7.905488, 14920.775391, 0.000525, 7.712472, 14985.365234, 0.000426, 6.180451, 15049.685547, 0.001999, 8.480305, 15208.59082, 0.001641, 4.923397, 15235.576172, 0.000381, 2.376441, 15265.884766, 0.000493, 5.091929, 15328.296875, 0.000546, 5.968081, 15430.625977, 0.000574, 9.430017, 15516.957031, 0.001091, 8.433372, 15564.205078, 0.001203, 7.032526, 15667.732422, 0.001253, 6.182837, 15758.854492, 0.000409, 6.20239, 15800.466797, 0.00065, 6.110267, 15836.689453, 0.000673, 7.955122, 15888.043945, 0.00023, 4.62698, 15934.561523, 0.000367, 6.334414, 16160.404297, 0.000355, 6.76764, 16221.149414, 0.000341, 5.49055, 16325.984375, 0.000659, 6.609178, 16389.953125, 0.002236, 9.639139, 16402.181641, 0.00026, 3.996752, 16455.167969, 0.001392, 7.549222, 16497.851562, 0.002078, 2.690775, 16513.914062, 0.000363, 3.42062, 16525.208984, 0.000381, 4.385846, 16567.972656, 0.000441, 4.704221, 16714.726562, 0.000864, 8.640698, 16803.9375, 0.000931, 10.994866, 16846.505859, 0.000861, 6.619794, 16923.464844, 0.000848, 5.633732, 17054.226562, 0.000745, 7.800542, 17149.15625, 0.000752, 8.565936, 17208.5625, 0.000746, 8.174681, 17252.089844, 0.000838, 8.421116, 17334.152344, 0.002278, 5.271092, 17376.667969, 0.000799, 7.462646, 17391.066406, 0.001503, 9.659274, 17411.457031, 0.00081, 7.365571, 17442.380859, 0.001414, 8.312681, 17472.683594, 0.000317, 4.196601, 17496.736328, 0.001043, 9.619682, 17527.046875, 0.002229, 8.418003, 17553.458984, 0.003899, 11.682551, 17583.011719, 0.00023, 4.607501, 17611.496094, 0.003518, 10.56022, 17653.951172, 0.002203, 5.235718, 17674.902344, 0.00033, 4.291154, 17764.863281, 0.000219, 2.230768, 17778.560547, 0.001259, 4.770633, 17790.441406, 0.001426, 9.548643, 17869.462891, 0.003371, 9.632257, 17928.060547, 0.000215, 2.440438, 17945.386719, 0.003922, 11.016121, 18038.607422, 0.000283, 4.336626, 18073.316406, 0.000246, 2.403617, 18089.892578, 0.006229, 12.677014, 18168.998047, 0.002046, 7.611634, 18198.183594, 0.003381, 5.69015, 18219.847656, 0.000245, 3.59242, 18386.798828, 0.000223, 3.844076, 18406.298828, 0.000386, 3.52882, 18435.945312, 0.000364, 2.432062, 18447.240234, 0.000484, 2.577029, 18462.53125, 0.001821, 4.026969, 18489.423828, 0.00025, 1.978849, 18501.376953, 0.000388, 4.736195, 18559.818359, 0.000637, 5.414361, 18599.759766, 0.000326, 4.502032, 18678.919922, 0.000207, 4.971682, 18713.925781, 0.000498, 7.317937, 18748.214844, 0.000787, 6.979625, 18870.589844, 0.003042, 8.9588, 18959.410156, 0.00116, 9.110365, 19068.986328, 0.000324, 6.402681, 19156.244141, 0.000832, 7.861826, 19191.464844, 0.000666, 5.163455, 19230.851562, 0.002026, 9.452757, 19369.251953, 0.000916, 3.443517, 19380.169922, 0.006699, 9.055891, 19409.685547, 0.004088, 9.639323, 19432.628906, 0.000292, 2.482358, 19559.523438, 0.005153, 6.137295, 19670.253906, 0.00023, 2.381614, 19683.349609, 0.002033, 5.150624, 19784.316406, 0.000891, 8.299515, 19843.882812, 0.000426, 5.111811, 19872.865234, 0.000404, 7.12274, 19911.769531, 0.000245, 6.784688, 19957.654297, 0.000206, 3.989003, 19983.099609, 0.001292, 9.338476, 20074.421875, 0.000262, 5.216259, 20136.664062, 0.000239, 3.999953, 20156.351562, 0.001386, 10.126007, 20212.873047, 0.002923, 5.535855, 20294.675781, 0.001083, 7.0251, 20308.361328, 0.000278, 4.039454, 20320.814453, 0.000926, 8.81881, 20428.845703, 0.000197, 4.006821, 20505.220703, 0.000683, 6.443176, 20636.337891, 0.000316, 4.664916, 20652.273438, 0.000287, 6.145062, 20713.238281, 0.001167, 7.497458, 20774.152344, 0.000928, 8.82368, 20817.181641, 0.000599, 8.096908, 20926.767578, 0.00081, 8.347548, 20958.267578, 0.000433, 5.640096, 20981.283203, 0.000644, 7.861494, 21018.638672, 0.000175, 3.397684, 21066.662109, 0.000423, 6.971498, 21110.515625, 0.000431, 7.571537, 21217.828125, 0.000304, 6.270238, 21270.876953, 0.000641, 7.162467, 21285.449219, 0.00132, 10.489758, 21299.736328, 0.000199, 4.280188, 21326.359375, 0.000793, 9.414182, 21373.873047, 0.000524, 6.623991, 21409.667969, 0.000753, 7.73651, 21446.71875, 0.000608, 8.184502, 21501.369141, 0.00031, 4.053409, 21547.982422, 0.001124, 6.028416, 21568.216797, 0.000281, 2.45886, 21580.986328, 0.000237, 2.592827, 21616.951172, 0.000294, 3.027002, 21631.044922, 0.000316, 4.377427, 21683.179688, 0.000897, 8.32583, 21748.431641, 0.002032, 12.788775, 21791.791016, 0.000755, 8.554077, 21843.423828, 0.00047, 6.085076, 21888.609375, 0.000342, 5.40167, 21921.527344, 0.000821, 6.543921, 21953.328125, 0.000355, 6.305817 ]
                            },
                            {
                                "key": "bridge6_1",
                                "value": [ 2.16785, 0.006094, 0.96784, 7.142631, 0.000739, 0.844969, 16.23596, 0.00066, 0.06512, 23.955393, 0.000166, 0.38148, 25.72032, 0.001897, 1.052177, 53.780205, 0.009896, 1.046683, 60.034012, 0.000884, 0.00464, 68.556183, 0.002194, 0.801711, 76.680534, 0.002702, 0.216626, 110.69133, 0.000874, 2.937969, 119.48674, 0.000158, 1.011203, 136.933075, 0.000372, 2.415047, 153.585892, 0.000291, 1.281058, 180.038559, 0.00088, 0.65314, 208.409943, 0.000573, 2.756026, 259.548218, 0.000174, 3.708112, 300.062347, 0.000232, 0.787193, 334.224426, 0.001538, 2.014314, 389.828674, 0.000231, 1.964249, 420.113129, 0.001954, 2.119701, 456.269379, 0.000253, 2.029846, 480.526184, 0.000592, 5.55515, 528.77063, 0.006143, 0.395395, 569.765259, 0.000436, 2.553933, 589.324341, 0.009096, 5.177787, 600.122375, 0.000196, 0.887467, 631.616516, 0.000259, 5.565726, 670.369629, 0.000172, 2.263756, 716.005615, 0.000324, 4.42836, 951.559631, 0.003985, 7.009616, 1063.638428, 0.00182, 1.30877, 1097.406006, 0.000625, 1.324077, 1497.088257, 0.001339, 6.793465, 1593.24939, 0.002276, 2.303025, 1643.009277, 0.00385, 2.418205, 1685.892456, 0.000341, 3.501929, 1835.206421, 0.000245, 2.357065, 1893.932861, 0.001035, 9.52036, 2065.908447, 0.00029, 6.101888, 2122.40918, 0.000237, 4.045524, 2168.088867, 0.000126, 3.042716, 2469.645752, 0.000545, 6.758931, 2543.824463, 0.000172, 3.498192, 2592.997314, 0.000248, 5.784727, 3259.312988, 0.000211, 3.794062, 3521.670898, 0.000179, 3.908748 ]
                            },
                            {
                                "key": "bridge6_2",
                                "value": [ 1.748639, 0.000948, 0.838897, 6.362057, 0.000254, 0.568533, 9.451305, 0.000369, 0.645587, 12.075245, 0.000844, 0.889361, 13.734016, 0.038052, 8.258667, 21.012615, 0.000319, 0.61571, 27.351831, 0.000131, 0.161943, 52.670021, 0.000948, 0.76295, 60.051872, 0.000831, 0.000472, 66.335732, 0.026258, 2.024458, 68.620872, 0.00421, 0.320251, 76.729271, 0.002057, 0.2386, 104.010391, 0.000578, 2.230386, 120.782196, 0.000766, 1.820173, 137.02301, 0.002049, 1.298162, 153.087128, 0.000254, 1.263203, 167.183975, 0.000729, 2.773939, 180.027847, 0.004799, 0.036057, 203.924713, 0.013754, 1.847867, 239.975525, 0.001871, 2.336159, 256.239777, 0.014773, 2.192499, 270.918182, 0.000536, 1.318782, 300.032196, 0.002231, 1.351137, 321.77652, 0.000572, 3.043917, 334.490906, 0.006906, 1.950935, 343.451019, 0.000965, 3.488236, 362.816315, 0.002286, 6.652398, 394.544983, 0.000401, 0.882347, 420.402985, 0.003526, 2.891133, 460.101196, 0.033488, 2.80786, 474.957214, 0.001949, 2.570644, 496.029999, 0.000956, 3.325268, 527.000122, 0.013839, 0.403312, 530.673584, 0.000606, 0.342627, 569.562378, 0.004862, 3.376061, 587.463928, 0.009179, 7.184673, 621.178589, 0.000334, 3.40694, 636.05896, 0.000489, 3.63798, 665.904907, 0.009712, 1.752828, 699.093994, 0.001182, 6.582506, 733.506897, 0.00235, 4.243301, 780.670288, 0.008477, 6.665381, 799.131775, 0.003193, 5.629359, 827.782959, 0.000273, 3.018148, 841.750671, 0.000316, 2.558084, 848.468689, 0.012167, 7.048812, 854.804504, 0.001002, 4.015025, 896.199463, 0.000242, 2.893955, 921.174194, 0.002396, 5.324658, 955.543701, 0.036836, 8.224203, 992.533264, 0.000917, 3.096209, 1017.733154, 0.000794, 3.997024, 1022.404968, 0.001683, 1.383898, 1058.728027, 0.005133, 6.133157, 1061.234619, 0.000953, 1.011256, 1094.943359, 0.00848, 1.288079, 1131.102905, 0.001839, 4.080585, 1164.127808, 0.001237, 3.698771, 1194.935181, 0.000386, 3.387089, 1266.284058, 0.000879, 4.260834, 1300.88562, 0.000561, 7.591871, 1345.764771, 0.003626, 12.974613, 1375.702637, 0.000866, 6.028361, 1500.138916, 0.026913, 13.998376, 1517.92627, 0.00353, 4.588703, 1560.279297, 0.008087, 12.137032, 1590.355957, 0.006198, 6.690679, 1624.908813, 0.007912, 3.980468, 1732.190186, 0.001102, 6.394908, 1751.490723, 0.008821, 17.231703, 1775.564453, 0.000673, 5.624664, 1799.691284, 0.009922, 1.758669, 1834.241821, 0.000595, 0.990147, 1868.330444, 0.006149, 8.417293, 1880.786133, 0.027764, 17.691799, 1933.153442, 0.010964, 1.997536, 1997.734375, 0.002854, 7.914423, 2028.575806, 0.010367, 7.091504, 2076.29126, 0.013913, 16.180687, 2119.584229, 0.002841, 10.351954, 2161.088623, 0.002486, 4.290993, 2235.399414, 0.001399, 4.908745, 2248.750977, 0.00022, 2.790866, 2297.680908, 0.001815, 11.990625, 2367.802979, 0.001623, 10.68108, 2381.220703, 0.002749, 13.84377, 2411.958008, 0.00241, 10.407885, 2509.546387, 0.004766, 11.950109, 2545.328125, 0.002766, 5.477229, 2599.339844, 0.000505, 2.33695, 2677.761475, 0.003151, 11.465505, 2806.078857, 0.002387, 12.686231, 2925.5896, 0.003431, 14.050606, 3046.007324, 0.008525, 18.276249, 3106.304932, 0.003143, 4.490016, 3181.749023, 0.000812, 10.824025, 3264.702881, 0.001957, 5.109901, 3378.170166, 0.000366, 4.584361, 3401.531494, 0.000336, 3.240419, 3453.733154, 0.005919, 16.341719, 3518.191895, 0.002009, 1.322476, 3586.971191, 0.001247, 2.147654, 3643.550049, 0.001512, 9.673176, 3656.745117, 0.000191, 2.927493, 3709.078125, 0.002168, 12.417353, 3953.70874, 0.002171, 11.340127, 4131.443848, 0.000495, 9.136643, 4310.254395, 0.000833, 8.408067, 4324.212402, 0.000867, 7.405906, 4678.151855, 0.001111, 11.824267, 4730.838379, 0.000558, 7.262497, 4750.101562, 0.000516, 8.405642, 4843.993652, 0.000943, 10.132679, 5105.285156, 0.004205, 11.843252, 5182.296387, 0.004418, 8.432755, 5249.452637, 0.003437, 13.919225, 5269.862793, 0.001309, 8.860936, 5292.436035, 0.00207, 10.339166, 5339.491699, 0.001517, 9.947487, 5354.984863, 0.000742, 8.162659, 5728.464844, 0.001229, 11.951726, 6794.402832, 0.004583, 15.387967, 6849.577637, 0.005428, 12.65723, 6915.125, 0.007437, 14.849909, 7044.648438, 0.01151, 17.441442, 7349.125, 0.009534, 18.027409, 7882.911133, 0.010482, 19.18947, 8175.768066, 0.001209, 12.017606, 8270.131836, 0.007524, 17.342175, 8463.003906, 0.01827, 18.055334, 8595.908203, 0.034352, 16.880514, 8734.751953, 0.01016, 8.636318, 8788.078125, 0.008812, 15.985376, 9007.439453, 0.023978, 19.324211, 9216.547852, 0.03351, 23.175951, 9394.254883, 0.009086, 18.263088, 9582.336914, 0.00526, 14.691793, 10203.672852, 0.010297, 18.61248, 10700.487305, 0.003823, 15.966838, 11347.277344, 0.002926, 11.622463, 13539.772461, 0.000766, 10.225361, 13661.345703, 0.001505, 9.275503, 14769.110352, 0.002426, 13.67117, 15157.62793, 0.005651, 16.34914, 15333.696289, 0.002029, 14.015918, 15407.896484, 0.000568, 9.228592, 15700.851562, 0.001239, 12.173576, 15779.012695, 0.001594, 12.701012, 15957.708008, 0.002554, 11.794255, 16980.214844, 0.001916, 13.506473, 17394.193359, 0.001917, 13.111911, 17611.828125, 0.002884, 14.078096, 17697.751953, 0.00158, 12.433314, 17890.339844, 0.00206, 10.932436, 19048.8125, 0.002732, 14.285769, 19316.851562, 0.001532, 12.744851, 19942.279297, 0.00269, 13.070211, 20098.753906, 0.001489, 6.901012, 20121.478516, 0.005978, 15.594257, 20218.115234, 0.008165, 16.369505, 20328.59375, 0.005909, 16.363007, 20454.689453, 0.007285, 17.289528, 20619.103516, 0.006159, 15.499211, 20885.677734, 0.010938, 19.517126, 20952.025391, 0.002443, 13.573625, 21036.177734, 0.000878, 11.326848, 21082.037109, 0.004452, 16.299585, 21189.958984, 0.004683, 15.262765, 21298.867188, 0.004575, 12.845123, 21636.763672, 0.006496, 16.844673, 21751.818359, 0.008381, 18.445164 ]
                            }
                        ]
                    },
                    "id": "obj-6",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 307.75, 704.6357385728518, 109.75, 22.0 ],
                    "saved_object_attributes": {
                        "embed": 1,
                        "precision": 6
                    },
                    "text": "coll #0models"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-4", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-10", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-72", 1 ],
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-62", 2 ],
                    "source": [ "obj-107", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-55", 0 ],
                    "midpoints": [ 301.25, 316.9251073103017, 130.25, 316.9251073103017 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-107", 1 ],
                    "source": [ "obj-110", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-110", 0 ],
                    "source": [ "obj-111", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-62", 0 ],
                    "midpoints": [ 380.25, 147.6302235427317, 35.25, 147.6302235427317 ],
                    "order": 1,
                    "source": [ "obj-115", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-64", 0 ],
                    "order": 0,
                    "source": [ "obj-115", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-98", 0 ],
                    "source": [ "obj-116", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-47", 0 ],
                    "source": [ "obj-117", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-26", 0 ],
                    "source": [ "obj-14", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-97", 0 ],
                    "source": [ "obj-15", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-35", 0 ],
                    "source": [ "obj-17", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-89", 0 ],
                    "source": [ "obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-107", 0 ],
                    "order": 1,
                    "source": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-13", 0 ],
                    "midpoints": [ 130.25, 566.2089610176317, 453.25, 566.2089610176317 ],
                    "order": 0,
                    "source": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-21", 4 ],
                    "hidden": 1,
                    "source": [ "obj-20", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-21", 3 ],
                    "hidden": 1,
                    "source": [ "obj-20", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-19", 0 ],
                    "source": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-107", 0 ],
                    "midpoints": [ 245.25, 695.2510872701416, 129.25, 695.2510872701416 ],
                    "source": [ "obj-22", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-54", 0 ],
                    "source": [ "obj-25", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-27", 0 ],
                    "source": [ "obj-26", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 1 ],
                    "source": [ "obj-27", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-55", 0 ],
                    "midpoints": [ 168.25, 316.9251073103017, 130.25, 316.9251073103017 ],
                    "source": [ "obj-28", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-116", 0 ],
                    "midpoints": [ 932.25, 109.6864220028234, 474.25, 109.6864220028234 ],
                    "order": 1,
                    "source": [ "obj-3", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-31", 0 ],
                    "midpoints": [ 512.25, 102.80424358289177, 493.67857142857144, 102.80424358289177, 493.67857142857144, 52.80424358289177, 963.1071428571429, 52.80424358289177 ],
                    "source": [ "obj-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-65", 0 ],
                    "hidden": 1,
                    "order": 0,
                    "source": [ "obj-3", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-33", 0 ],
                    "source": [ "obj-30", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-116", 0 ],
                    "midpoints": [ 963.1071428571429, 109.26211733038176, 474.25, 109.26211733038176 ],
                    "source": [ "obj-31", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-37", 0 ],
                    "midpoints": [ 1171.25, 441.9251073103017, 445.25, 441.9251073103017 ],
                    "order": 0,
                    "source": [ "obj-32", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-55", 0 ],
                    "midpoints": [ 1171.25, 273.0514860678317, 130.25, 273.0514860678317 ],
                    "order": 1,
                    "source": [ "obj-32", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "obj-33", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-37", 0 ],
                    "midpoints": [ 1119.25, 441.5322738326467, 445.25, 441.5322738326467 ],
                    "order": 0,
                    "source": [ "obj-34", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-55", 0 ],
                    "midpoints": [ 1119.25, 273.0936123203418, 130.25, 273.0936123203418 ],
                    "order": 1,
                    "source": [ "obj-34", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-32", 0 ],
                    "source": [ "obj-35", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-34", 0 ],
                    "source": [ "obj-35", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-64", 1 ],
                    "source": [ "obj-37", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "source": [ "obj-38", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-40", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-72", 1 ],
                    "midpoints": [ 783.25, 736.3353397751616, 282.25, 736.3353397751616 ],
                    "source": [ "obj-40", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-116", 0 ],
                    "midpoints": [ 1092.5357142857142, 279.6357385728517, 1241.25, 279.6357385728517, 1241.25, 109.06433617064519, 474.25, 109.06433617064519 ],
                    "order": 1,
                    "source": [ "obj-45", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-117", 0 ],
                    "hidden": 1,
                    "midpoints": [ 1219.5357142857142, 765.1357385728518, 642.25, 765.1357385728518 ],
                    "source": [ "obj-45", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-118", 0 ],
                    "source": [ "obj-45", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-65", 0 ],
                    "hidden": 1,
                    "order": 0,
                    "source": [ "obj-45", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-45", 0 ],
                    "midpoints": [ 1015.25, 233.13573857285172, 1092.5357142857142, 233.13573857285172 ],
                    "source": [ "obj-48", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "hidden": 1,
                    "source": [ "obj-49", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-111", 0 ],
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-13", 0 ],
                    "midpoints": [ 245.25, 566.2089610176317, 453.25, 566.2089610176317 ],
                    "order": 0,
                    "source": [ "obj-51", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-22", 0 ],
                    "order": 1,
                    "source": [ "obj-51", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-45", 0 ],
                    "midpoints": [ 1138.0, 233.13573857285172, 1092.5357142857142, 233.13573857285172 ],
                    "source": [ "obj-52", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-57", 0 ],
                    "source": [ "obj-53", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-55", 0 ],
                    "midpoints": [ 228.25, 316.9251073103017, 130.25, 316.9251073103017 ],
                    "source": [ "obj-54", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-55", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-51", 1 ],
                    "source": [ "obj-57", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-53", 0 ],
                    "source": [ "obj-59", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-72", 1 ],
                    "midpoints": [ 317.25, 736.0825822601016, 282.25, 736.0825822601016 ],
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-72", 0 ],
                    "midpoints": [ 35.25, 777.9983297550816, 129.25, 777.9983297550816 ],
                    "source": [ "obj-62", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-51", 0 ],
                    "midpoints": [ 380.25, 526.8082299973132, 245.25, 526.8082299973132 ],
                    "source": [ "obj-64", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-28", 0 ],
                    "source": [ "obj-69", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-7", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-103", 0 ],
                    "source": [ "obj-72", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "obj-72", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-37", 2 ],
                    "source": [ "obj-89", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-115", 0 ],
                    "source": [ "obj-97", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-116", 0 ],
                    "order": 1,
                    "source": [ "obj-97", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-65", 0 ],
                    "hidden": 1,
                    "order": 0,
                    "source": [ "obj-97", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "hidden": 1,
                    "source": [ "obj-98", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-112", 0 ],
                    "source": [ "obj-98", 6 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "hidden": 1,
                    "source": [ "obj-98", 5 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-18", 0 ],
                    "source": [ "obj-98", 11 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-21", 0 ],
                    "order": 0,
                    "source": [ "obj-98", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-24", 0 ],
                    "source": [ "obj-98", 10 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-25", 0 ],
                    "hidden": 1,
                    "source": [ "obj-98", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-29", 0 ],
                    "source": [ "obj-98", 13 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-30", 0 ],
                    "source": [ "obj-98", 9 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-33", 0 ],
                    "source": [ "obj-98", 8 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-38", 0 ],
                    "hidden": 1,
                    "source": [ "obj-98", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-45", 0 ],
                    "source": [ "obj-98", 16 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-48", 0 ],
                    "source": [ "obj-98", 14 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "midpoints": [ 744.75, 573.7987285527718, 165.25, 573.7987285527718 ],
                    "source": [ "obj-98", 7 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 0 ],
                    "hidden": 1,
                    "source": [ "obj-98", 4 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-62", 1 ],
                    "hidden": 1,
                    "source": [ "obj-98", 12 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-69", 0 ],
                    "hidden": 1,
                    "order": 1,
                    "source": [ "obj-98", 1 ]
                }
            }
        ],
        "parameters": {
            "obj-36::obj-32": [ "umenu[2]", "umenu", 0 ],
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
        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
    }
}