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
        "rect": [ 59.0, 106.0, 725.0, 478.0 ],
        "description": "639 x 366, containing 9 objects",
        "tags": "audio, m4l",
        "boxes": [
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 171.0, 89.0, 63.0, 22.0 ],
                    "text": "lockout $1"
                }
            },
            {
                "box": {
                    "id": "obj-15",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 171.0, 27.0, 47.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_exponent": 3.0,
                            "parameter_initial": [ 30.00000000000001 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "live.dial[16]",
                            "parameter_mmax": 1000.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "lockout",
                            "parameter_type": 0,
                            "parameter_unitstyle": 2
                        }
                    },
                    "varname": "live.dial[3]"
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 84.0, 27.0, 47.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 50 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "live.dial[13]",
                            "parameter_mmax": 100.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "sensitivity",
                            "parameter_type": 0,
                            "parameter_unitstyle": 5
                        }
                    },
                    "varname": "live.dial[4]"
                }
            },
            {
                "box": {
                    "id": "obj-30",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 84.0, 89.0, 77.0, 22.0 ],
                    "text": "sensitivity $1"
                }
            },
            {
                "box": {
                    "id": "obj-56",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 283.0, 93.0, 24.0, 24.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [ "off", "on" ],
                            "parameter_initial": [ 1 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "toggle[1]",
                            "parameter_mmax": 1,
                            "parameter_modmode": 0,
                            "parameter_shortname": "toggle",
                            "parameter_type": 2
                        }
                    },
                    "varname": "toggle"
                }
            },
            {
                "box": {
                    "id": "obj-57",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 283.0, 133.0, 57.0, 22.0 ],
                    "text": "active $1"
                }
            },
            {
                "box": {
                    "id": "obj-98",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "signal" ],
                    "patching_rect": [ 31.0, 222.0, 100.0, 22.0 ],
                    "text": "dk.corpusplayer~"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 31.0, 266.0, 45.0, 45.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-104",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "clear", "" ],
                    "patching_rect": [ 31.0, 177.0, 176.0, 22.0 ],
                    "text": "dk.corpusmatch"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 3,
                    "outlettype": [ "", "signal", "signal" ],
                    "patching_rect": [ 31.0, 133.0, 111.0, 22.0 ],
                    "text": "dk.corpusanalysis~"
                }
            },
            {
                "box": {
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-1",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "dk.corpuslist.maxpat",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "" ],
                    "patching_rect": [ 435.0, 219.0, 235.0, 235.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 235.0, 133.0, 33.0, 22.0 ],
                    "text": "read"
                }
            },
            {
                "box": {
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-102",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "dk.plotter.maxpat",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 188.0, 219.0, 235.0, 235.0 ],
                    "viewvisibility": 1
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "midpoints": [ 92.83333333333334, 209.02602790710844, 444.5, 209.02602790710844 ],
                    "order": 1,
                    "source": [ "obj-104", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-102", 0 ],
                    "midpoints": [ 92.83333333333334, 209.0, 197.5, 209.0 ],
                    "order": 0,
                    "source": [ "obj-104", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-98", 0 ],
                    "source": [ "obj-104", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-30", 0 ],
                    "source": [ "obj-13", 0 ]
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
                    "destination": [ "obj-4", 0 ],
                    "midpoints": [ 180.5, 122.0, 40.5, 122.0 ],
                    "source": [ "obj-16", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-4", 0 ],
                    "midpoints": [ 93.5, 122.0, 40.5, 122.0 ],
                    "source": [ "obj-30", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-104", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-57", 0 ],
                    "source": [ "obj-56", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-104", 0 ],
                    "midpoints": [ 292.5, 166.3052055814217, 40.5, 166.3052055814217 ],
                    "source": [ "obj-57", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-104", 0 ],
                    "midpoints": [ 244.5, 165.8052055814217, 40.5, 165.8052055814217 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 1 ],
                    "source": [ "obj-98", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-98", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-13": [ "live.dial[13]", "sensitivity", 0 ],
            "obj-15": [ "live.dial[16]", "lockout", 0 ],
            "obj-56": [ "toggle[1]", "toggle", 0 ],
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
        "snippetinfo": {
            "name": "SP - Corpus Sampler Unpacked",
            "objects": "jpatcher, message, ezdac~, toggle, live.dial",
            "tags": "audio, m4l",
            "description": "639 x 366, containing 9 objects",
            "image": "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DGESbckY05g6iGNTgecOXttA++GVCgAAAN8IkwAAAPCNMAkAAADfCJMAAADwjXkmMWft2bNnWtcDmB3Lly+f0u0PHz6saDR6xuu/8Y1vTLckANNUKpW0ePHiSd2WMAkAmFXRaFQ//vODTWvPtjwN1zr14e+v029v2Ky1S0qquk1rHm0u6HjafHiVvnZ/hz7xuocUsC3N5QWPg46ne3av1X9tC+gjNz2sujf5nci25emx/lX68Ddi064jm81O/n6nfW8AAAA4b016ZPLaa6+d8PKPXLdet37+P7Rp06bGZd2pDn313W/RX9z7yPQrxIQeeOCBVpcAAADajG3bWrBggY4dOybP85rS5rR3c28fGNabr7pMt933q8Zlb77qMm0fGJ5u0wAAAGgCy7J08803N5YrTaVSqlaruuOOO2TM9Hb8TztMfvepg3r35Su1YkGXdvb1a3VPtxZ2ZvRPD++abtMAAABogle/+tXat2+fhoaGGpel02m9+tWv1p133jmttqd9zGSh5urvHtqhJ0cq6uzu1vaRiv7vQztUqHH0MwAAwFwQj8fHBUlJGhoaUjwen3bbkx6Z/OY3vzntO0Pz9Pb2troEAADQBrq6ulQoFCa8rlAoqKurSwMDA77b52xuAACA57BUKqV8Pj/hdfl8XqlUalrtNy1MXn/5Qn31Qy+WJP3xrWv1x7eubVbTLfenb1+nP3zj81pdBgAAwJzTtEnLk/GgLuhJSJIWdsbk1ptzuvlcsKgrptxotdVlAAAAzDnTCpNveflyvfmlFykadjQ0MnHYevsrVujWly3Xh/5tqx7c3j/uuldd06t3vOpizU9F9csnjuuzX9+mgeGy3vjiC/X2V65QKhHWk/tz+uRXHtXTR0b0J29bp2ULE1q5pEO7Dg7r6SMjumjhPC3siikWCWjT48f00S88LEn67idv0J/900N65KmsQkFb//nxl+t//fOvtPtQXp967watvSitYsXVz7ce1V//+2O65tL5+qM3Xar+XFlrlqW088CwPvUfj2n3ofHDwtet69F7b1mjxd0x1etGdz94SJ/48qP6/Ac3atvTWX3uW9slSTe98IITz89f/lSvuqZXv/2a1epORbRjf04f++IjOnBs9LTH856/2SQAAIB24ns394ZLuvWnb1+nx/Zk9a2f7dOFC+eddpvXblyqD771Mt3+X/tOC5LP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"
        },
        "autosave": 0,
        "toolbaradditions": [ "data_knot", "Data Knot" ]
    }
}