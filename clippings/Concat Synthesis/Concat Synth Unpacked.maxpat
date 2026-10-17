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
        "rect": [ 94.0, 106.0, 1036.0, 598.0 ],
        "description": "516 x 300, containing 12 objects",
        "tags": "audio, m4l",
        "boxes": [
            {
                "box": {
                    "id": "obj-26",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 284.0, 147.20833418764136, 24.0, 24.0 ],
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
                    "patching_rect": [ 284.0, 198.20833418764136, 57.0, 22.0 ],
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
                    "patching_rect": [ 504.0, 32.0, 41.0, 48.0 ],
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
                    "patching_rect": [ 504.0, 94.0, 103.0, 22.0 ],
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
                    "patching_rect": [ 411.0, 31.977721686307348, 41.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 100 ],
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
                    "patching_rect": [ 411.0, 94.37500085430815, 80.0, 22.0 ],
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
                    "patching_rect": [ 588.0, 198.0, 65.0, 22.0 ],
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
                    "patching_rect": [ 548.0, 165.0, 100.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-132",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 481.0, 198.0, 53.0, 22.0 ],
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
                    "patching_rect": [ 481.0, 139.0, 41.00000000000023, 48.0 ],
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
                    "patching_rect": [ 409.0, 198.0, 58.0, 22.0 ],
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
                    "patching_rect": [ 350.0, 198.0, 47.0, 22.0 ],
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
                    "patching_rect": [ 409.0, 139.0, 41.00000000000023, 48.0 ],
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
                    "patching_rect": [ 350.0, 139.0, 41.00000000000023, 48.0 ],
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
                    "patching_rect": [ 345.0, 28.0, 41.0, 48.0 ],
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
                    "patching_rect": [ 345.0, 94.37500085430815, 53.0, 22.0 ],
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
                    "patching_rect": [ 263.9178527999999, 94.37500085430815, 66.0, 22.0 ],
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
                    "patching_rect": [ 203.75, 94.37500085430815, 46.0, 22.0 ],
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
                    "patching_rect": [ 263.9178527999999, 48.0, 24.0, 24.0 ]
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
                    "patching_rect": [ 203.75, 28.0, 41.00000000000023, 51.0 ],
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
                    "id": "obj-12",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 51.0, 198.20833418764136, 136.0, 22.0 ],
                    "text": "dk.concatmatch",
                    "varname": "dk.concatmatch"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.09782765023003, 0.097827613875914, 0.09782762332443, 1.0 ],
                    "buffername": "1236concat_buffer",
                    "fontsize": 11.934731801347926,
                    "gridcolor": [ 0.349019607843137, 0.349019607843137, 0.349019607843137, 0.0 ],
                    "id": "obj-1",
                    "ignoreclick": 1,
                    "labels": 0,
                    "maxclass": "waveform~",
                    "numinlets": 5,
                    "numoutlets": 6,
                    "outlettype": [ "float", "float", "float", "float", "list", "" ],
                    "patching_rect": [ 168.0, 242.20833418764136, 399.0, 101.17809458428314 ],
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
                    "id": "obj-22",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 51.0, 155.14927320612912, 135.74999999999977, 22.0 ],
                    "text": "dk.concatanalysis~"
                }
            },
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 203.75, 155.14927320612912, 33.0, 22.0 ],
                    "text": "read"
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 51.0, 290.57975965885447, 45.0, 45.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-148",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "signal" ],
                    "patching_rect": [ 51.0, 242.20833418764136, 100.0, 22.0 ],
                    "text": "dk.concatplayer~"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-148", 0 ],
                    "midpoints": [ 513.5, 135.79166752097476, 60.5, 135.79166752097476 ],
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-148", 0 ],
                    "midpoints": [ 359.5, 230.70833418764136, 60.5, 230.70833418764136 ],
                    "source": [ "obj-112", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-148", 0 ],
                    "midpoints": [ 418.5, 230.70833418764136, 60.5, 230.70833418764136 ],
                    "source": [ "obj-113", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-12", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-148", 0 ],
                    "source": [ "obj-12", 0 ]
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
                    "destination": [ "obj-148", 0 ],
                    "midpoints": [ 490.5, 230.70833418764136, 60.5, 230.70833418764136 ],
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
                    "destination": [ "obj-16", 1 ],
                    "source": [ "obj-148", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-16", 0 ],
                    "source": [ "obj-148", 0 ]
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
                    "destination": [ "obj-148", 0 ],
                    "midpoints": [ 597.5, 230.70833418764136, 60.5, 230.70833418764136 ],
                    "source": [ "obj-154", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-22", 0 ],
                    "midpoints": [ 213.25, 135.26213703021864, 60.5, 135.26213703021864 ],
                    "source": [ "obj-155", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-22", 0 ],
                    "midpoints": [ 273.4178527999999, 135.26213703021864, 60.5, 135.26213703021864 ],
                    "source": [ "obj-156", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-148", 0 ],
                    "midpoints": [ 420.5, 135.79166752097476, 60.5, 135.79166752097476 ],
                    "source": [ "obj-17", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "midpoints": [ 213.25, 186.44356894226325, 60.5, 186.44356894226325 ],
                    "source": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "midpoints": [ 177.24999999999977, 187.1788036968852, 60.5, 187.1788036968852 ],
                    "source": [ "obj-22", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "source": [ "obj-22", 0 ]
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
                    "destination": [ "obj-12", 0 ],
                    "midpoints": [ 293.5, 230.20833418764136, 43.876556396484375, 230.20833418764136, 43.876556396484375, 188.20833418764136, 60.5, 188.20833418764136 ],
                    "source": [ "obj-27", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-22", 0 ],
                    "midpoints": [ 354.5, 135.26213703021864, 60.5, 135.26213703021864 ],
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
            "name": "SP - Concat Synth Unpacked",
            "objects": "jpatcher, ezdac~, message, waveform~, live.dial, toggle, umenu",
            "tags": "audio, m4l",
            "description": "516 x 300, containing 12 objects",
            "image": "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+emnn2jVqhWvvfYa58+fZ9++fYwfP56goKCb5r+sffv2YTabefvtt2natCkdOnSgoKAAgPT0dB5++GG+/vproO4m9EgkEsaMGcPevXtZvHgxCxcu5M8//6R///43PS4yMpLi4mLeeustvvrqK3bv3l3u9eTkZN5//31WrFhBYmIivr6+hIaG4ufnR2xsLEeOHGHp0qXIZDIiIyORSqX21ufff/+dV155hePHj1e6vXv37gC88cYbrF+/nk8++YSUlBT69etHSUkJ8+fPZ+XKlXzzzTf29wZIS0vjs88+swdrf/zxB8uXL+fnn3+mRYsW9oWkc3JyeOedd/juu+84dOiQ/dwqa82aNbz77rukpqbSr18/vv76a/r27Ws/vjEsgVIVogVPcAqpqan2b6hDhgxh69atJCYm0rZtW3JycvDw8ODUqVPk5OSQmprKmTNn+Oc//0lqairbtm0DSlsfevfuza+//lou7TVr1pCVlcWUKVPo168fvXr14u2332bXrl3k5OTUeVmhauW1+fbbb1mxYgVeXl7069cPX19funTpYr9JWCwWvL296dOnzw03HQBfX1/69+9vvzAvW7aMtWvXUlRUxNNPP82XX35JXFwcYWFhtGvX7oa81sf66927NwUFBfbyu7m5MXLkyEr3P3z4MAD79++3d399+OGHbN68mZ07d9q7pQCWL1/O2rVr2blzJ7169SIgIICkpKRy6b344ouMHz+eBx54gFmzZnHPPffw1FNPkZOTw4ULF2qv4JVYtGgRx44dIzc3lxdeeIGgoCD7a9f/3fzjH//gyJEj9vOj7EK+KSkp/Otf/wKgR48eBAQE0KJFiwrrq0uXLrRr144FCxawa9cuNmzYwH/+8x/69+/PiRMnAPjoo49ITU2la9euBAUF8eGHH6JQKBg7diwhISH2oLii/Jet85SUFObMmcOUKVOIiori3XffZcuWLbz//vsUFRVRVFRkby2ryUfj3YxGo6Fp06Zs3LjRvi0hIYHIyEh7N7EtL2XzFBAQwPnz5+1lP3nyJH369LG/XrYFvaCgAKlUSpMmTQC49957uffee+2vd+nShaVLl3LXXXcxdepUpk6dytmzZ3nnnXf4+eefK9zevHlzzp8/T1FREYA9wLRdT229AYmJiQD4+PgA2FvY8vPzgdLzCv5am9FWxrKtr6dPn6Znz55IJJIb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aRJTpkzhySefJC8vj8cee4zS0lKkUqlt4f+aYpw3bx4AL730Ei+//DIAt99+O//4xz+QyWRs3ryZTz75pMpre3p64u7uzokTJ4iPj2fFihV88cUXFBcXAzB//nzy8/PJzc1tjqpweo60VUJCAjNmzCArK4uePXtSXl7O0qVL2blzJ1BzO7q5ufHAAw/Qu3dvzGYze/fuZenSpdx3331IpVLefvttAgICWLhwIatWrWLdunUMGzaMadOmce+999o+G5u7bZulB+/OMdH8+PoYfnt3PNPGxtg9Z/q4GH55cxwDugRUe2xCQigrXxjBH+9P5JV7+uHvVTlF+LYRkfz0xhi2fnA9S+YmEdWhcn2YudN68Mb9/Vnx/HC2fXg9S59Mws+rsscsLNCdjx4fzOZFk1gyN4nB3YMAGNozmK9fGMm2D69n86JJPD29JwDvPDQQgKVPDuG6MDW/vDmOF/7Rhw3vjGfdm2O5ISmcV+7px+ZFk1j06CBC/Nwcul5N5QG4a1wM698ex2/vjufBW7s0rBEEoQZSqZRZs2bxf//3f6xatYpPPvnEdntUJpPx8MMP8/nnn7NkyRJmzpxJt27duPXWWwkMDOT999+3JUBxcXEsW7bM9msU4I033mDGjBmoVCoeeughli9fzpdffsmDDz6Ii0v1XuwrE6AjR44wffp0li9fDlRNgJrCrbfeSvfu3fnss8/YsmULkyZNIjExEU9PT8LDw7FYLKxatYqvv/6ab775ho4dO+Lv709ubi6zZs1iwoQJbNmyhR07djBhwgRGjRpV7TU2b95M7969mTp1Kt27d0etVttmxf3www/MnDnT9mXTlGqK1cPDg7CwMPz9/fnmm28ICgqyJVs1xahQKHjxxRcJCQnhu+++o6ioiMceewy1Wk3//v255557OHv2LFu3biUgoPrnO8CuXbswmUy8+uqrBAUF0aVLF0pLSwG4cOECf//731m6dCnQPDsUGAwGEhISABg0aBAdO3akR48eKBQKhg0bxoULFwgODsbPz6/WGNevXw/Azz//bPvSjo6O5ueff+bUqVPcfvvtREdHV3nt8+fPc/z4cR588EHCw8MZMmRIlQV958+fz9y5c8Ve8P/jSFt5eHgQExNDWFgY3377LVKplH/+858AtbbjpEmTGD58ONu3b2fPnj2MHz/e9kNo6NChSKVSevfuTceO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"
        },
        "autosave": 0,
        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
    }
}