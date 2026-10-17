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
        "rect": [ 84.0, 131.0, 950.0, 451.0 ],
        "description": "496 x 248, containing 10 objects",
        "tags": "audio, m4l",
        "boxes": [
            {
                "box": {
                    "id": "obj-8",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 89.0, 190.0, 33.0, 22.0 ],
                    "text": "read"
                }
            },
            {
                "box": {
                    "id": "obj-26",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 186.0, 139.0, 24.0, 24.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [ "off", "on" ],
                            "parameter_initial": [ 1 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "toggle",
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
                    "id": "obj-27",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 186.0, 190.0, 57.0, 22.0 ],
                    "text": "active $1"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 439.0, 36.0, 41.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 50 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "live.dial[25]",
                            "parameter_mmax": 100.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "loudness",
                            "parameter_type": 0,
                            "parameter_unitstyle": 5
                        }
                    },
                    "varname": "live.dial[5]"
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 439.0, 99.0, 103.0, 22.0 ],
                    "text": "loudnesscomp $1"
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 355.0, 36.0, 41.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "live.dial[31]",
                            "parameter_mmax": 100.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "pitch",
                            "parameter_type": 0,
                            "parameter_unitstyle": 5
                        }
                    },
                    "varname": "live.dial[4]"
                }
            },
            {
                "box": {
                    "id": "obj-17",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 355.0, 99.0, 80.0, 22.0 ],
                    "text": "pitchcomp $1"
                }
            },
            {
                "box": {
                    "id": "obj-154",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 492.0, 190.0, 65.0, 22.0 ],
                    "text": "window $1"
                }
            },
            {
                "box": {
                    "id": "obj-152",
                    "items": [ "sine", ",", "hann", ",", "triangle", ",", "rampdown", ",", "rampup", ",", "onset", ",", "hamming", ",", "blackman", ",", "square" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 452.0, 157.0, 100.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-132",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 384.0, 190.0, 53.0, 22.0 ],
                    "text": "width $1"
                }
            },
            {
                "box": {
                    "id": "obj-130",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 384.0, 131.0, 41.00000000000023, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 50 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "live.dial[22]",
                            "parameter_mmax": 100.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "width",
                            "parameter_type": 0,
                            "parameter_unitstyle": 5
                        }
                    },
                    "varname": "live.dial[3]"
                }
            },
            {
                "box": {
                    "id": "obj-113",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 312.0, 190.0, 58.0, 22.0 ],
                    "text": "speed $1"
                }
            },
            {
                "box": {
                    "id": "obj-112",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 254.0, 190.0, 47.0, 22.0 ],
                    "text": "size $1"
                }
            },
            {
                "box": {
                    "id": "obj-134",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 312.0, 131.0, 41.00000000000023, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_exponent": 1.58,
                            "parameter_initial": [ 100 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "live.dial[23]",
                            "parameter_mmax": 200.0,
                            "parameter_mmin": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "speed",
                            "parameter_type": 0,
                            "parameter_unitstyle": 5
                        }
                    },
                    "varname": "live.dial[1]"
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
                    "patching_rect": [ 254.0, 131.0, 41.00000000000023, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_exponent": 2.8,
                            "parameter_initial": [ 150 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "live.dial[24]",
                            "parameter_mmax": 1000.0,
                            "parameter_mmin": 10.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "size",
                            "parameter_type": 0,
                            "parameter_unitstyle": 5
                        }
                    },
                    "varname": "live.dial[2]"
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 289.0, 33.0, 41.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.0 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "live.dial",
                            "parameter_mmax": 100.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "glitch",
                            "parameter_type": 0,
                            "parameter_unitstyle": 5
                        }
                    },
                    "varname": "live.dial"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 289.0, 99.0, 53.0, 22.0 ],
                    "text": "glitch $1"
                }
            },
            {
                "box": {
                    "id": "obj-156",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 211.0, 99.0, 66.0, 22.0 ],
                    "text": "random $1"
                }
            },
            {
                "box": {
                    "id": "obj-155",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 151.0, 99.0, 46.0, 22.0 ],
                    "text": "rate $1"
                }
            },
            {
                "box": {
                    "id": "obj-84",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 211.0, 53.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 10.55553416410818,
                    "id": "obj-255",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 151.0, 33.0, 41.00000000000023, 51.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_exponent": 1.5,
                            "parameter_initial": [ 100 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "live.dial[4]",
                            "parameter_mmax": 100.0,
                            "parameter_mmin": 5.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "rate",
                            "parameter_type": 0,
                            "parameter_unitstyle": 5
                        }
                    },
                    "varname": "live.dial[6]"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.09782765023003, 0.097827613875914, 0.09782762332443, 1.0 ],
                    "buffername": "74842concat_buffer",
                    "gridcolor": [ 0.349019607843137, 0.349019607843137, 0.349019607843137, 0.0 ],
                    "id": "obj-51",
                    "ignoreclick": 1,
                    "labels": 0,
                    "maxclass": "waveform~",
                    "numinlets": 5,
                    "numoutlets": 6,
                    "outlettype": [ "float", "float", "float", "float", "list", "" ],
                    "patching_rect": [ 152.0, 276.2083341876414, 399.0, 101.17809458428314 ],
                    "reflectioncolor": [ 1.0, 0.725490196078431, 0.003921568627451, 1.0 ],
                    "ruler": 0,
                    "saved_attribute_attributes": {
                        "bgcolor": {
                            "expression": "themecolor.live_contrast_frame"
                        },
                        "reflectioncolor": {
                            "expression": "themecolor.live_display_line_one"
                        },
                        "waveformcolor": {
                            "expression": "themecolor.live_display_line_one"
                        }
                    },
                    "selectioncolor": [ 0.929411764705882, 0.929411764705882, 0.352941176470588, 0.0 ],
                    "vticks": 0,
                    "waveformcolor": [ 1.0, 0.725490196078431, 0.003921568627451, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-24",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 55.0, 276.2083341876414, 45.0, 45.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-20",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "signal", "signal", "" ],
                    "patching_rect": [ 55.0, 235.54166752097478, 116.0, 22.0 ],
                    "text": "dk.concatsynth~",
                    "varname": "dk.concatsynth~"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "midpoints": [ 448.5, 223.3750008543081, 64.5, 223.3750008543081 ],
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "midpoints": [ 263.5, 223.3750008543081, 64.5, 223.3750008543081 ],
                    "source": [ "obj-112", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "midpoints": [ 321.5, 223.3750008543081, 64.5, 223.3750008543081 ],
                    "source": [ "obj-113", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-112", 0 ],
                    "source": [ "obj-13", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-132", 0 ],
                    "source": [ "obj-130", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "midpoints": [ 393.5, 223.3750008543081, 64.5, 223.3750008543081 ],
                    "source": [ "obj-132", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-113", 0 ],
                    "source": [ "obj-134", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-154", 0 ],
                    "source": [ "obj-152", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "midpoints": [ 501.5, 223.3750008543081, 64.5, 223.3750008543081 ],
                    "source": [ "obj-154", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "midpoints": [ 160.5, 223.3750008543081, 64.5, 223.3750008543081 ],
                    "source": [ "obj-155", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "midpoints": [ 220.5, 223.3750008543081, 64.5, 223.3750008543081 ],
                    "source": [ "obj-156", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "midpoints": [ 364.5, 223.3750008543081, 64.5, 223.3750008543081 ],
                    "source": [ "obj-17", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-24", 1 ],
                    "source": [ "obj-20", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-24", 0 ],
                    "source": [ "obj-20", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-51", 0 ],
                    "source": [ "obj-20", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-155", 0 ],
                    "source": [ "obj-255", 0 ]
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
                    "destination": [ "obj-20", 0 ],
                    "midpoints": [ 195.5, 223.7708337604874, 64.5, 223.7708337604874 ],
                    "source": [ "obj-27", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "midpoints": [ 298.5, 223.3750008543081, 64.5, 223.3750008543081 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-4", 0 ],
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-17", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "midpoints": [ 98.5, 223.7708337604874, 64.5, 223.7708337604874 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-156", 0 ],
                    "source": [ "obj-84", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-13": [ "live.dial[24]", "size", 0 ],
            "obj-130": [ "live.dial[22]", "width", 0 ],
            "obj-134": [ "live.dial[23]", "speed", 0 ],
            "obj-255": [ "live.dial[4]", "rate", 0 ],
            "obj-26": [ "toggle", "toggle", 0 ],
            "obj-5": [ "live.dial", "glitch", 0 ],
            "obj-6": [ "live.dial[25]", "loudness", 0 ],
            "obj-7": [ "live.dial[31]", "pitch", 0 ],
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
            "name": "SP - Concat Synth",
            "objects": "jpatcher, ezdac~, waveform~, live.dial, toggle, message, umenu",
            "tags": "audio, m4l",
            "description": "496 x 248, containing 10 objects",
            "image": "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Ywvzc8DhqIVWiYiIyNU8NjNjVvpZ5rz+EKePJXmqCSIiInIDHp3COT83i7lv/5Qjies92QwRERFxweNrPRQXFfDtig883QwREREph8cLBREREam7VCiIiIiISyoURERExCUVCiIiIuKSCgURERFxSYWCiIiIuKRCQURERFxSoSAiIiIuVXj1yKZNm9ZkO0RERKQOqnChYDAYarIdIiIiUgfp1IOIiIi4pEJBREREXFKhICIiIi6pUBARERGXVCiIiIiISyoURERExCUVCiIiIuKSCgURERFxSYWCiIiIuKRCQURERFxSoSAiIiIuqVAQERERl1QoiIiIiEsqFERERMQlFQoiIiLikgoFERERcUmFgoiIiLikQkFERERcUqEgIiIiLqlQEBEREZdUKIiIiIhLKhRERETEJRUKIiIi4pIKBREREXFJhYKIiIi4pEJBREREXFKhICIiIi6pUBARERGXVCiIiIiISyoURERExCUVCiIiIuKSCgURERFxSYWCiIiIuKRCQURERFxSoSAiIiIuqVAQERERl1QoiIiIiEsqFERERMQlFQoiIiLikgoFERERcUmFgoiIiLikQkFERERcUqEgIiIiLqlQEBEREZdUKIiIiIhLKhRERETEJRUKIiIi4pIKBREREXFJhYKIiIi4pEJBREREXFKhICIiIi6pUBARERGXVCiIiIiISyoURERExCUfTzdAKi4uLs7TTRARkQZGhYIX8fX19XQTRESkgdGpBxEREXFJhYKIiIi4pEJBREREXFKhICIiIi6pUBARERGXVCiIiIiISyoURERExCUVCiIiIuKSCgURERFx6f8DuuLoqwQs3n0AAAAASUVORK5CYII="
        },
        "autosave": 0,
        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
    }
}