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
        "rect": [ 59.0, 106.0, 640.0, 480.0 ],
        "description": "545 x 348, containing 7 objects",
        "tags": "audio, m4l",
        "boxes": [
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 203.0, 72.0, 63.0, 22.0 ],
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
                    "patching_rect": [ 203.0, 10.0, 47.0, 48.0 ],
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
                    "patching_rect": [ 116.0, 10.0, 47.0, 48.0 ],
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
                    "patching_rect": [ 116.0, 72.0, 77.0, 22.0 ],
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
                    "patching_rect": [ 274.0, 32.0, 24.0, 24.0 ],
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
                    "patching_rect": [ 274.0, 72.0, 57.0, 22.0 ],
                    "text": "active $1"
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 74.0, 72.0, 33.0, 22.0 ],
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
                    "id": "obj-1",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "dk.corpuslist.maxpat",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "" ],
                    "patching_rect": [ 346.0, 156.0, 235.0, 235.0 ],
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "id": "obj-95",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 6,
                    "outlettype": [ "signal", "signal", "", "signal", "signal", "" ],
                    "patching_rect": [ 36.0, 114.0, 174.0, 22.0 ],
                    "text": "dk.corpussampler~"
                }
            },
            {
                "box": {
                    "id": "obj-99",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 36.0, 156.0, 45.0, 45.0 ]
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
                    "patching_rect": [ 98.0, 156.0, 235.0, 235.0 ],
                    "viewvisibility": 1
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-95", 0 ],
                    "midpoints": [ 107.5, 400.9416446513735, 26.166271209716797, 400.9416446513735, 26.166271209716797, 104.11041116284338, 45.5, 104.11041116284338 ],
                    "source": [ "obj-102", 0 ]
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
                    "destination": [ "obj-95", 0 ],
                    "midpoints": [ 212.5, 104.0, 45.5, 104.0 ],
                    "source": [ "obj-16", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-95", 0 ],
                    "midpoints": [ 125.5, 104.0, 45.5, 104.0 ],
                    "source": [ "obj-30", 0 ]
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
                    "destination": [ "obj-95", 0 ],
                    "midpoints": [ 283.5, 104.0, 45.5, 104.0 ],
                    "source": [ "obj-57", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-95", 0 ],
                    "midpoints": [ 83.5, 104.0, 45.5, 104.0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "midpoints": [ 107.5, 145.5260279071084, 355.5, 145.5260279071084 ],
                    "order": 1,
                    "source": [ "obj-95", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-102", 0 ],
                    "order": 0,
                    "source": [ "obj-95", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-99", 1 ],
                    "source": [ "obj-95", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-99", 0 ],
                    "source": [ "obj-95", 0 ]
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
            "name": "SP - Corpus Sampler",
            "objects": "jpatcher, ezdac~, message, toggle, live.dial",
            "tags": "audio, m4l",
            "description": "545 x 348, containing 7 objects",
            "image": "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5+Pxxx+Pfq/+j2tFRQXf+9736N69O6ZpYhhGtPcEYPv27QBs3bq1zeN7/fXXGTNmDPPmzWPevHns3LmTe++9N9rr9OCDDzZ6/ahRo4C6HoR6lZWVWCwWdu7cyRtvvMH555/P9OnTqays5A9/+EOLbuNt2LCBoqIiZs6cSTAYpKSkhHXr1kWLscNt3ryZgwcPMmPGDPbv309VVRUrV6484nWVlZU8//zzzJw5k7feeovrr7+eCy644Igekfbk8Xjo3r07b775ZnTbli1bmDRpEv379we+/tnm5+fzpz/9KTruq76w7NmzJ1DX0wF15w9QU1PD3r17yczMZNu2bY2O29JBw7HIUUFBARMnTuTaa6/FarVimiamaWKxWOjZs2ejgva5554DYNiwYU22tXTpUs477zyGDx/OzJkzWbZsGRaL5ai/c4d777336NOnD5s2bWLs2LFcc801fPTRR214xiKSSFQEAaZpEg6HCYfD1NTUsHbtWh566CEATjrpJLp164ZhGNx6660cPHiQhx9+mO3bt/Pggw9iGAaHDh0CoF+/fhQXF0ffCNtSeno6Tz/9NPn5+Zx++ulcddVVXHbZZZSXl1NbW8s111xDMBgkNTWV0aNHs337ds4///wm50VJS0tj69atPPvss0ycOJH//u//5oYbbuD9998/ZhyRSIT333+f6dOnE4lE+OCDD44598p7773HRRddRH5+Ph999BHBYLDR9ydNmsTPfvaz6G2WDz74gKuvvrrNBhu3VE1NDZFIpNHPr3///pSUlFBcXAxAnz59yMvLw+v1ct111/HPf/4TgCeeeIJTTz2Vb3/726xYsSLae1a/v81mo3fv3mzevBnTNLFarVitVsLhMJmZmceMLVY5mjt3LoMGDeLhhx9m/fr1nHPOOcydO5dIJEJVVVX0AwDA1VdfTUlJSbNtbdy4kfz8fK699tpoARUIBJr9nWvIbrezaNEiXnvtNQByc3OxWCyccsop7XDWIpIodDvsMJ999hnjx49n0qRJ5OTkcMcdd3D66adjtVqxWCwcOnSIvLw8Zs2aRf/+/XE4HGzfvp2amhrmzJkTHbPQ1s4880x++ctfkpWVxYYNGwgGg4RCIT799FOcTidXXnklvXr14oYbbogOuG1Or169uO2227jgggvYsWMH+fn5R3zyrh9wOn78eJxOZ6Pv1d8S69GjR6NbYQ33TU1NZcSIEQC8++67pKSkMHDgwCZvhe3Zswe32813vvMdMjIyuOKKK0hKSuLjjz9uVY5OVCQS4fPPP2fq1KmcccYZnH322UyYMIGtW7eya9cuqqqquOyyyxg1ahTXXnst06dPj45vKioq4ne/+x12u50f/OAHbNmyhdraWq666irGjh3Lddddh9vtZuvWrZTMCd3/AAAgAElEQVSVlQF147zGjh3baIzV4bmrF6sc2e12gsEgW7ZsoUePHsyePTu6/bPPPuPUU09lxowZzJgxg2uuuQa/39/sOUDdtTB69GgOHjwY7SVr7neuoWAwSGFhIRdeeCFDhw5l5MiRTJo0Sb1AInJCEr4IikQijXoyfv/735Obm8tPfvIT7rvvPvLy8nj00UcJhUK88MILjBs3jueff57LLruMXbt2cdJJJ1FRUcG9995L3759WbhwIdnZ2QCEQqE2i/Oll15iz5493Hvvvfz2t79l//79vPLKK7z77ru89tprzJ49m8cee4y+ffvyyCOPRHsuDu91Adi0aROvv/46V155JX/84x8ZOnQojz/+OJFIJLpuVP1TOAsWLGDKlCmN1pPavXs3e/bs4csvv4w+6RMOh6N53LJlCw6Hg4ceegin08m+ffvYuXMnhYWFfPbZZ0fEk5+fz5NPPskpp5xCUlISF110Ea+99lr0TbLe4T+rttLwvB955BEOHTrET3/6U26++WZ27drFgw8+SEVFBQ888AD9+/fnwQcf5JRTTuHxxx+nrKwsuu+BAwd48cUXmTJlCv369ePBBx9kwIAB3HfffZxzzjm8/PLLvPfee6xbt47PP/+cBQsWcO+991JRUdFs7mKdoyVLllBRUcFTTz3FwoUL2bNnD1DXW/OHP/yBr776il/84hfcfPPNvPvuu7z//vuNzsFisTSKp74IblgMN/c7d7jf/e530d6f6dOnk5eXx5IlS454nWaFFpGWMqZOnXriE3jEkdLS0ha9Ljk5GdM0qaqqarTdarXi8/koKipqcr/MzEwKCwuP2nb9wNLjidPj8WC1WqmoqGi03W634/V6m42rKU6nE6/XS0FBQbOvSUpKOiIHLWG327HZbNTU1OByuXjmmWd45513ePrpp5vdx+Vy8cQTT3DHHXcc1zQDLckrtOwa8Hq9hEIhqqurG203DIOMjIxj/owbvj4zM5OioqIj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"
        },
        "autosave": 0,
        "toolbaradditions": [ "data_knot", "Data Knot" ]
    }
}