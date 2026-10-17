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
        "rect": [ 134.0, 164.0, 769.0, 441.0 ],
        "boxes": [
            {
                "box": {
                    "id": "obj-96",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 162.75, 167.0, 81.0, 22.0 ],
                    "text": "s #0ramptime"
                }
            },
            {
                "box": {
                    "id": "obj-166",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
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
                        "rect": [ 128.0, 100.0, 945.0, 848.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-12",
                                    "linecount": 7,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 622.0, 30.0, 306.0, 100.0 ],
                                    "text": "This is an experimental idea, converting spectral shape features into a filter. Some of the adaptations make more sense than others, but in testing it on a fairly wide range of material, the idea seems to hold up.\n\nI will likely change and adapt the filters and mapping here as I go."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "linecount": 2,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 549.0, 502.0, 79.0, 33.0 ],
                                    "text": "offset to line up shelf filter"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-91",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 648.0, 649.0, 139.0, 22.0 ],
                                    "text": "pack f 20"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-92",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 648.0, 696.0, 34.0, 22.0 ],
                                    "text": "line~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-93",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 768.0, 555.0, 79.0, 22.0 ],
                                    "text": "r #0ramptime"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-87",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 513.0, 602.0, 57.0, 22.0 ],
                                    "text": "pack f 20"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-88",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 513.0, 649.0, 34.0, 22.0 ],
                                    "text": "line~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-90",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 513.0, 696.0, 39.0, 22.0 ],
                                    "text": "mtof~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-79",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 511.0, 320.0, 57.0, 22.0 ],
                                    "text": "pack f 20"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-80",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 511.0, 367.0, 34.0, 22.0 ],
                                    "text": "line~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-81",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 549.0, 273.0, 79.0, 22.0 ],
                                    "text": "r #0ramptime"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-76",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 172.0, 648.0, 57.0, 22.0 ],
                                    "text": "pack f 20"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-77",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 172.0, 695.0, 34.0, 22.0 ],
                                    "text": "line~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-73",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 299.0, 648.0, 57.0, 22.0 ],
                                    "text": "pack f 20"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-74",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 299.0, 695.0, 34.0, 22.0 ],
                                    "text": "line~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-75",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 337.0, 601.0, 79.0, 22.0 ],
                                    "text": "r #0ramptime"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-70",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 228.0, 273.0, 57.0, 22.0 ],
                                    "text": "pack f 20"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-71",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 228.0, 320.0, 34.0, 22.0 ],
                                    "text": "line~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-72",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 266.0, 226.0, 79.0, 22.0 ],
                                    "text": "r #0ramptime"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-69",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 103.0, 273.0, 57.0, 22.0 ],
                                    "text": "pack f 20"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-68",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 103.0, 320.0, 34.0, 22.0 ],
                                    "text": "line~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-61",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 648.0, 602.0, 39.0, 22.0 ],
                                    "text": "atodb"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-49",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 2,
                                            "revision": 0,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "dsp.gen",
                                        "rect": [ 159.0, 115.0, 1080.0, 826.0 ],
                                        "gridonopen": 2,
                                        "toolbarvisible": 0,
                                        "lefttoolbarpinned": 2,
                                        "toptoolbarpinned": 2,
                                        "righttoolbarpinned": 2,
                                        "bottomtoolbarpinned": 2,
                                        "toolbars_unpinned_last_save": 15,
                                        "boxanimatetime": 0,
                                        "subpatcher_template": "PeteSub12",
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 758.0, 19.0, 290.0, 22.0 ],
                                                    "text": "in 4 Quality @default 0.707107 @min 0.05 @max 20"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 498.0, 19.0, 250.0, 22.0 ],
                                                    "text": "in 3 Gain_dB @default 0 @min -30 @max 30"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 175.33333333333331, 19.0, 317.0, 22.0 ],
                                                    "text": "in 2 Frequency_Hz @default 1000 @min 10 @max 20000"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 34.0, 19.0, 88.0, 22.0 ],
                                                    "text": "in 1 AudioInput"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "code": "\r\n// Topology Preserving SVF with audio rate calculated coefficients\r\n// By Pete Dowling for evieve\r\n\r\n// utilities\r\n\r\nexpA(x0)\t\t\t\t\t\t\t// approx exp(x) (more accurate than 'fastexp()')\n{\n\tx = 0.999996 + (0.031261316 + (0.00048274797 + 0.000006 * x0) * x0) * x0;\n\tx *= x; x *= x; x *= x; x *= x; x *= x;\n\treturn x;\n}\n\r\n// excellent accuracy to about +36 dB, after which you are on your own\ndbtoaApprox(db)\t\t\t\t\t\t// using 'expA()'\n{\n\tdbtoaA = expA(0.11512925464970 * db);\n\treturn dbtoaA + 0.000128;\t\t// + offset = 0 dB == 1 amplitude\n}\r\n\r\nmtnA(x)\t\t\t\t\t\t\t\t// approx tan(x), valid for -halfpi < x < +halfpi\n{\n\tx2\t\t= x * x;\n\treturn\tx * (0.999999492001 + x2 * -0.096524608111) / (1 + x2 * (-0.429867256894 + x2 * 0.009981877999));\n}\n\r\n// smoothing\r\n\nlogsad(s)\t\t\t\t\t\t\t// s = time to drop 6dB (in seconds)\n{\n//\treturn\t0.69314718056 / (s * samplerate);\n\treturn\t0.69314718056 / maximum((s * samplerate), 1);\t// incl. maximum check\n}\n\nlogso(x, ad)\n{\n\tHistory z(0);\n\ty = ((x - z) * ad) + z;\n\tz = y;\n\treturn y;\n}\n\nlogsmoothBank3(x1, x2, x3, s)\n{\n\tHistory\tlogsdummy3(0);\n\tad\t\t= logsad(s);\n\ty1\t\t= logso(x1, ad);\n\ty2\t\t= logso(x2, ad);\n\ty3\t\t= logso(x3, ad);\n\treturn\ty1, y2, y3;\n}\r\n\r\n// coefficients\n\n// get all coefficients (use with 'vzSvf()')\t\n\ncalcVzSvfCoeff(F, dB, Q, filter)\n{\n\t// coefficients\n\tg, R2, h\t= 0;\t\t\t\t// g = embedded integrator gain / R2 = damp\n\tcL, cB, cH\t= 0;\t\t\t\t// LP, BP, HP gain staging for core SVF simultaneous outputs\n\r\n\tG\t= dbtoaApprox(dB);\t\t\t// 'G' is amplitude from dB (must be '1.' for non-gain filters)\r\n\tfc\t= PI * F / samplerate;\t\t// pre-warp cutoff for all filter types\n\n/*\tif\t\t\t(filter == 1) {\t\t// HIGHPASS 1-pole\r\n\t\tg\t= mtnA(fc);\n\t\tg\t= g0 / (1 + g0);\r\n\t\tcL\t= 0;\r\n\t\tcH\t= 1;\r\n\t} else if\t(filter == 2) {\t\t// LOWPASS 1-pole\r\n\t\tg\t= mtnA(fc);\n\t\tg\t= g0 / (1 + g0);\r\n\t\tcL\t= 1;\r\n\t\tcH\t= 0;\r\n\t} else if\t(filter == 3) {\t\t// ALLPASS 1-pole\n\t\tg\t= mtnA(fc);\n\t\tg\t=  g0 / (1 + g0);\r\n\t\tcL\t=  1;\r\n\t\tcH\t= -1;\r\n\t} else */if\t(filter == 4) {\t\t// HIGHPASS\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\n\t\tcL\t= 0;\n\t\tcB\t= 0;\n\t\tcH\t= 1;\n\t} else if\t(filter == 5) {\t\t// BANDPASS_SKIRT\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\n\t\tcL\t= 0;\n\t\tcB\t= 1;\n\t\tcH\t= 0;\n\t} else if\t(filter == 6) {\t\t// BANDPASS_PEAK\n\t\tg\t= mtnA(fc);\n//\t\tR2\t= (1 / Q) / G;\t\t\t// uncomment for reverse gain use\n//\t\tR2\t= 1 / Q;\t\t\t\t// comment out for reverse gain use\n\t\tR2\t= 1 / (((Q - 0.05) * 7.07107) + 0.05);\t// comment out for less Q :-)\n\t\tcL\t= 0;\n\t\tcB\t= R2;\t\t\t\t\t// question is whether to include cB in G or not\n\t\tcH\t= 0;\n\t\tR2\t= R2 / G;\t\t\t\t// comment out for reverse gain use\n\t} else if\t(filter == 7) {\t\t// LOWPASS\r\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\t\t\t// 'G' adds gain element to standard filter ...\n\t\tcL\t= 1;\t\t\t\t\t// ... delete if not required\n\t\tcB\t= 0;\n\t\tcH\t= 0;\n\t} else if\t(filter == 8) {\t\t// BANDREJECT (NOTCH)\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\n\t\tcL\t= 1;\n\t\tcB\t= 0;\n\t\tcH\t= 1;\n\t} else if\t(filter == 9) {\t\t// BELL (PeakNotch)\n\t\tg\t= mtnA(fc);\n\t\tr\t= fc / (2 * g * Q);\t\t// access fc for bell\n\t\trr\t= r * r;\n\t\tr\t= g / mtnA(fc / (r + sqrt(rr + 1)));\n\t\tr\t= r * r;\n\t\trr\t= r * r;\n\t\tR2\t= 2 * sqrt(((rr + 1) / r - 2) / (4 * G));\n\t\tcL\t= 1;\n\t\tcB\t= R2 * G;\n\t\tcH\t= 1;\n\t} else if\t(filter == 10) {\t// BELL VAR_Q (analogue)\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);//pow(10, (dB * 0.025));\r\n        A2\t= A * A;\r\n\t\tAA\t= pow(10, (dB * 0.05));\t// !! TODO !!\r\n\t\tvA\t= (AA >= 1) ? (AA) : (1 / AA);\n\t\tvQ\t= Q * sqrt(vA);\r\n\t\tR2\t= 1 / (vQ * A);\r\n\t\tcH\t= 1;\r\n\t\tcL\t= 1;\r\n\t\tcB\t= A2 * R2;\r\n\t} else if\t(filter == 11) {\t// LOWSHELF\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);\n\t\tg  /= sqrt(A);\t\t\t\t// scale SVF-cutoff frequency for shelfs\n\t\tR2\t= 0.5 / Q;\n\t\tR2 += sqrt((R2 * R2) + 1);\n\t\tR2 -= 1 / R2;\n\t\tcL\t= G;\n\t\tcB\t= R2 * A;\n\t\tcH\t= 1;\n\t} else if\t(filter == 12) {\t// HIGHSHELF\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);\n\t\tg  *= sqrt(A);\t\t\t\t// scale SVF-cutoff frequency for shelfs\n\t\tR2\t= 0.5 / Q;\n\t\tR2 += sqrt((R2 * R2) + 1);\n\t\tR2 -= 1 / R2;\n\t\tcL\t= 1;\n\t\tcB\t= R2 * A;\n\t\tcH\t= G;\n\t} else if (filter == 13) {\t\t// TILT\r\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);\r\n        A2\t= A * A;\n        g\t= g * A;\t\t\t\t// g *= sqrt(A) ??\n        R2\t= 1 / (sqrt(2 * (1 / Q - 1) + 2));\n        R2\t= 1 / R2;\n        cL\t= 1 / A2;\n        cB\t= 1;\n        cH\t= A2;\n\t} else if\t(filter == 14) {\t// ALLPASS\n\t\tg\t= mtnA(fc);\n//\t\tR2\t= (1 / Q) / G;\t\t\t// uncomment for reverse gain use\n\t\tR2\t=  1 / Q;\t\t\t\t// comment out for reverse gain use\n\t\tcL\t=  1;\n\t\tcB\t= -R2;\t\t\t\t\t// question is whether to include cB in G or not\n\t\tcH\t=  1;\n\t\tR2\t=  R2 / G;\t\t\t\t// comment out for reverse gain use\r\n\t} else {\t//\t(filter == 0)\t// BYPASS\n\t\tg\t= 0;\t\t\t\t\t// mtnA(halfpi) [tan approx is safely 0]\n\t\tR2\t= 1;\t\t\t\t\t// 1 / Q\n\t\tcL\t= 1; \n\t\tcB\t= R2;\n\t\tcH\t= 1;\n\t}\n\r\n\t// feedback factor\n\th\t= 1 / (1 + R2 * g + g * g);\t// 1 / (1 + (R2 + g) * g)\t// ?\n\n\treturn\tg, R2, h, cL, cB, cH;\n}\n\r\n// TPT ZDF SVF (Linear)\n\n// section\n\nvzSvf(x, g, r, h)\n{\n\tHistory\ts1(0), s2(0);\n\n\t// compute highpass output\n\tyH\t= (x - r * s1 - g * s1 - s2) * h;\t// (x - (r + g) * s1 - s2) * h\t// nonlinear would go here\n\n\t// compute bandpass output by applying 1st integrator to highpass output\n\tyB\t= g * yH + s1;\n\ts1\t= g * yH + yB;\t\t\t\t// state update in 1st integrator\n\n\t// compute lowpass output by applying 2nd integrator to bandpass output\n\tyL\t= g * yB + s2;\n\ts2\t= g * yB + yL;\t\t\t\t// state update in 2nd integrator\n\n\treturn\tyL, yB, yH;\t\t\t\t// lowpass, bandpass, highpass\n}\r\n\r\nParam\tfilter(13, min=0, max=14);\r\nParam\tsmooth(0.022666, min=0, max=1);\t// in seconds\r\n//smsamps\t= smooth * samplerate;\t\t// in samples\r\nfilt\t= int(filter);\r\n\r\nX\t\t= in1 + 0;\r\n\r\nFreq\t= in2;\t// Hz\r\nGain\t= in3;\t// dB\r\nQ\t\t= in4;\t// Q\r\n\r\n// coefficients\r\n\r\ng, r, h, cL, cB, cH\t\t= calcVzSvfCoeff(Freq, Gain, Q, filt);\r\n// we should not have to smooth g, r, h, but should smooth cL, cB, cH\r\n// if no good, let me know and we'll smooth g, r, h as well\r\nif (smooth > 0)\r\n{\r\n\tcL, cB, cH\t\t\t= logsmoothBank3(cL, cB, cH, smooth);\r\n}\r\n\r\n// filters\r\n\r\nyL, yB, yH\t\t\t\t= vzSvf(X, g, r, h);\r\n\r\n// filter\r\n\r\nout1\t= (yL * cL) + (yB * cB) + (yH * cH);\r\n\r\n",
                                                    "fontface": 0,
                                                    "fontname": "<Monospaced>",
                                                    "fontsize": 12.0,
                                                    "id": "obj-3",
                                                    "maxclass": "codebox",
                                                    "numinlets": 4,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 34.0, 58.0, 893.0, 705.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 34.0, 780.0, 62.0, 22.0 ],
                                                    "text": "out 1 SVF"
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
                                                    "destination": [ "obj-4", 0 ],
                                                    "source": [ "obj-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 1 ],
                                                    "midpoints": [ 184.83333333333331, 49.0, 334.8333333333333, 49.0 ],
                                                    "source": [ "obj-5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 2 ],
                                                    "midpoints": [ 507.5, 49.0, 626.1666666666666, 49.0 ],
                                                    "source": [ "obj-6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 3 ],
                                                    "midpoints": [ 767.5, 49.0, 917.5, 49.0 ],
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            }
                                        ],
                                        "styles": [
                                            {
                                                "name": "AudioStatus_Menu",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270,
                                                        "autogradient": 0,
                                                        "color": [ 0.294118, 0.313726, 0.337255, 1 ],
                                                        "color1": [ 0.454902, 0.462745, 0.482353, 0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1 ],
                                                        "proportion": 0.39,
                                                        "type": "color"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Audiomix",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "DP.M4L",
                                                "default": {
                                                    "bgcolor": [ 0.4, 0.4, 0.4, 1.0 ],
                                                    "color": [ 0.960784, 0.827451, 0.156863, 1.0 ],
                                                    "selectioncolor": [ 0.960784, 0.827451, 0.156863, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "DP.M4L-New",
                                                "default": {
                                                    "bgcolor": [ 1.0, 1.0, 1.0, 0.15 ],
                                                    "color": [ 0.960784, 0.827451, 0.156863, 1.0 ],
                                                    "textcolor_inverse": [ 1.0, 1.0, 1.0, 0.15 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "DP.M4L.Test1",
                                                "default": {
                                                    "bgcolor": [ 1.0, 1.0, 1.0, 0.15 ],
                                                    "color": [ 0.345098, 0.513725, 0.572549, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Daan_small10",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default M4L",
                                                "default": {
                                                    "fontname": [ "Arial Bold" ],
                                                    "fontsize": [ 11.0 ],
                                                    "patchlinecolor": [ 0.290196, 0.309804, 0.301961, 0.85 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default M4L Poletti",
                                                "default": {
                                                    "fontname": [ "Arial Bold" ],
                                                    "fontsize": [ 10.0 ],
                                                    "patchlinecolor": [ 0.290196, 0.309804, 0.301961, 0.85 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default M4L-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    },
                                                    "fontface": [ 1 ],
                                                    "fontname": [ "Arial" ],
                                                    "fontsize": [ 11.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default Max7 Poletti",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "M4L 10 Bold",
                                                "default": {
                                                    "fontface": [ 1 ],
                                                    "fontsize": [ 10.0 ],
                                                    "patchlinecolor": [ 0.0, 0.0, 0.0, 0.25 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "M4L10",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1-1",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1-1-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-3",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-4",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-2-1",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-2-2",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-3",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-4",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-3",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-4",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-4-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-4-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-5",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-6",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max For Live",
                                                "default": {
                                                    "patchlinecolor": [ 0.239216, 0.254902, 0.278431, 0.631373 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Yrtsy1",
                                                "default": {
                                                    "accentcolor": [ 0.514471, 0.520931, 0.124564, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Yrtsy1.1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "autogradient": 0.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.514471, 0.520931, 0.124564, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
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
                                                "name": "newobjGreen-1",
                                                "default": {
                                                    "accentcolor": [ 0.0, 0.533333, 0.168627, 1.0 ]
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
                                                "name": "numberGold-1",
                                                "default": {
                                                    "accentcolor": [ 0.764706, 0.592157, 0.101961, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "stb001",
                                                "default": {
                                                    "fontface": [ 1 ],
                                                    "fontname": [ "Arial Bold" ],
                                                    "fontsize": [ 10.0 ]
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
                                            }
                                        ],
                                        "toolbaradditions": [ "transport", "audiosolo", "audiomute" ],
                                        "toolbarexclusions": [ "audiopowerctrl", "browsebeap", "browsevizzie", "lessonbrowser" ],
                                        "bgcolor": [ 0.94902, 0.94902, 0.94902, 1.0 ],
                                        "editing_bgcolor": [ 0.94902, 0.94902, 0.94902, 1.0 ]
                                    },
                                    "patching_rect": [ 448.0, 743.0, 214.0, 22.0 ],
                                    "text": "gen~ @t zdf_svf_audio_rate @filter 12"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-44",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 2,
                                            "revision": 0,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "dsp.gen",
                                        "rect": [ 159.0, 115.0, 1080.0, 826.0 ],
                                        "gridonopen": 2,
                                        "toolbarvisible": 0,
                                        "lefttoolbarpinned": 2,
                                        "toptoolbarpinned": 2,
                                        "righttoolbarpinned": 2,
                                        "bottomtoolbarpinned": 2,
                                        "toolbars_unpinned_last_save": 15,
                                        "boxanimatetime": 0,
                                        "subpatcher_template": "PeteSub12",
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 758.0, 19.0, 290.0, 22.0 ],
                                                    "text": "in 4 Quality @default 0.707107 @min 0.05 @max 20"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 498.0, 19.0, 250.0, 22.0 ],
                                                    "text": "in 3 Gain_dB @default 0 @min -30 @max 30"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 175.33333333333331, 19.0, 317.0, 22.0 ],
                                                    "text": "in 2 Frequency_Hz @default 1000 @min 10 @max 20000"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 34.0, 19.0, 88.0, 22.0 ],
                                                    "text": "in 1 AudioInput"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "code": "\r\n// Topology Preserving SVF with audio rate calculated coefficients\r\n// By Pete Dowling for evieve\r\n\r\n// utilities\r\n\r\nexpA(x0)\t\t\t\t\t\t\t// approx exp(x) (more accurate than 'fastexp()')\n{\n\tx = 0.999996 + (0.031261316 + (0.00048274797 + 0.000006 * x0) * x0) * x0;\n\tx *= x; x *= x; x *= x; x *= x; x *= x;\n\treturn x;\n}\n\r\n// excellent accuracy to about +36 dB, after which you are on your own\ndbtoaApprox(db)\t\t\t\t\t\t// using 'expA()'\n{\n\tdbtoaA = expA(0.11512925464970 * db);\n\treturn dbtoaA + 0.000128;\t\t// + offset = 0 dB == 1 amplitude\n}\r\n\r\nmtnA(x)\t\t\t\t\t\t\t\t// approx tan(x), valid for -halfpi < x < +halfpi\n{\n\tx2\t\t= x * x;\n\treturn\tx * (0.999999492001 + x2 * -0.096524608111) / (1 + x2 * (-0.429867256894 + x2 * 0.009981877999));\n}\n\r\n// smoothing\r\n\nlogsad(s)\t\t\t\t\t\t\t// s = time to drop 6dB (in seconds)\n{\n//\treturn\t0.69314718056 / (s * samplerate);\n\treturn\t0.69314718056 / maximum((s * samplerate), 1);\t// incl. maximum check\n}\n\nlogso(x, ad)\n{\n\tHistory z(0);\n\ty = ((x - z) * ad) + z;\n\tz = y;\n\treturn y;\n}\n\nlogsmoothBank3(x1, x2, x3, s)\n{\n\tHistory\tlogsdummy3(0);\n\tad\t\t= logsad(s);\n\ty1\t\t= logso(x1, ad);\n\ty2\t\t= logso(x2, ad);\n\ty3\t\t= logso(x3, ad);\n\treturn\ty1, y2, y3;\n}\r\n\r\n// coefficients\n\n// get all coefficients (use with 'vzSvf()')\t\n\ncalcVzSvfCoeff(F, dB, Q, filter)\n{\n\t// coefficients\n\tg, R2, h\t= 0;\t\t\t\t// g = embedded integrator gain / R2 = damp\n\tcL, cB, cH\t= 0;\t\t\t\t// LP, BP, HP gain staging for core SVF simultaneous outputs\n\r\n\tG\t= dbtoaApprox(dB);\t\t\t// 'G' is amplitude from dB (must be '1.' for non-gain filters)\r\n\tfc\t= PI * F / samplerate;\t\t// pre-warp cutoff for all filter types\n\n/*\tif\t\t\t(filter == 1) {\t\t// HIGHPASS 1-pole\r\n\t\tg\t= mtnA(fc);\n\t\tg\t= g0 / (1 + g0);\r\n\t\tcL\t= 0;\r\n\t\tcH\t= 1;\r\n\t} else if\t(filter == 2) {\t\t// LOWPASS 1-pole\r\n\t\tg\t= mtnA(fc);\n\t\tg\t= g0 / (1 + g0);\r\n\t\tcL\t= 1;\r\n\t\tcH\t= 0;\r\n\t} else if\t(filter == 3) {\t\t// ALLPASS 1-pole\n\t\tg\t= mtnA(fc);\n\t\tg\t=  g0 / (1 + g0);\r\n\t\tcL\t=  1;\r\n\t\tcH\t= -1;\r\n\t} else */if\t(filter == 4) {\t\t// HIGHPASS\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\n\t\tcL\t= 0;\n\t\tcB\t= 0;\n\t\tcH\t= 1;\n\t} else if\t(filter == 5) {\t\t// BANDPASS_SKIRT\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\n\t\tcL\t= 0;\n\t\tcB\t= 1;\n\t\tcH\t= 0;\n\t} else if\t(filter == 6) {\t\t// BANDPASS_PEAK\n\t\tg\t= mtnA(fc);\n//\t\tR2\t= (1 / Q) / G;\t\t\t// uncomment for reverse gain use\n//\t\tR2\t= 1 / Q;\t\t\t\t// comment out for reverse gain use\n\t\tR2\t= 1 / (((Q - 0.05) * 7.07107) + 0.05);\t// comment out for less Q :-)\n\t\tcL\t= 0;\n\t\tcB\t= R2;\t\t\t\t\t// question is whether to include cB in G or not\n\t\tcH\t= 0;\n\t\tR2\t= R2 / G;\t\t\t\t// comment out for reverse gain use\n\t} else if\t(filter == 7) {\t\t// LOWPASS\r\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\t\t\t// 'G' adds gain element to standard filter ...\n\t\tcL\t= 1;\t\t\t\t\t// ... delete if not required\n\t\tcB\t= 0;\n\t\tcH\t= 0;\n\t} else if\t(filter == 8) {\t\t// BANDREJECT (NOTCH)\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\n\t\tcL\t= 1;\n\t\tcB\t= 0;\n\t\tcH\t= 1;\n\t} else if\t(filter == 9) {\t\t// BELL (PeakNotch)\n\t\tg\t= mtnA(fc);\n\t\tr\t= fc / (2 * g * Q);\t\t// access fc for bell\n\t\trr\t= r * r;\n\t\tr\t= g / mtnA(fc / (r + sqrt(rr + 1)));\n\t\tr\t= r * r;\n\t\trr\t= r * r;\n\t\tR2\t= 2 * sqrt(((rr + 1) / r - 2) / (4 * G));\n\t\tcL\t= 1;\n\t\tcB\t= R2 * G;\n\t\tcH\t= 1;\n\t} else if\t(filter == 10) {\t// BELL VAR_Q (analogue)\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);//pow(10, (dB * 0.025));\r\n        A2\t= A * A;\r\n\t\tAA\t= pow(10, (dB * 0.05));\t// !! TODO !!\r\n\t\tvA\t= (AA >= 1) ? (AA) : (1 / AA);\n\t\tvQ\t= Q * sqrt(vA);\r\n\t\tR2\t= 1 / (vQ * A);\r\n\t\tcH\t= 1;\r\n\t\tcL\t= 1;\r\n\t\tcB\t= A2 * R2;\r\n\t} else if\t(filter == 11) {\t// LOWSHELF\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);\n\t\tg  /= sqrt(A);\t\t\t\t// scale SVF-cutoff frequency for shelfs\n\t\tR2\t= 0.5 / Q;\n\t\tR2 += sqrt((R2 * R2) + 1);\n\t\tR2 -= 1 / R2;\n\t\tcL\t= G;\n\t\tcB\t= R2 * A;\n\t\tcH\t= 1;\n\t} else if\t(filter == 12) {\t// HIGHSHELF\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);\n\t\tg  *= sqrt(A);\t\t\t\t// scale SVF-cutoff frequency for shelfs\n\t\tR2\t= 0.5 / Q;\n\t\tR2 += sqrt((R2 * R2) + 1);\n\t\tR2 -= 1 / R2;\n\t\tcL\t= 1;\n\t\tcB\t= R2 * A;\n\t\tcH\t= G;\n\t} else if (filter == 13) {\t\t// TILT\r\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);\r\n        A2\t= A * A;\n        g\t= g * A;\t\t\t\t// g *= sqrt(A) ??\n        R2\t= 1 / (sqrt(2 * (1 / Q - 1) + 2));\n        R2\t= 1 / R2;\n        cL\t= 1 / A2;\n        cB\t= 1;\n        cH\t= A2;\n\t} else if\t(filter == 14) {\t// ALLPASS\n\t\tg\t= mtnA(fc);\n//\t\tR2\t= (1 / Q) / G;\t\t\t// uncomment for reverse gain use\n\t\tR2\t=  1 / Q;\t\t\t\t// comment out for reverse gain use\n\t\tcL\t=  1;\n\t\tcB\t= -R2;\t\t\t\t\t// question is whether to include cB in G or not\n\t\tcH\t=  1;\n\t\tR2\t=  R2 / G;\t\t\t\t// comment out for reverse gain use\r\n\t} else {\t//\t(filter == 0)\t// BYPASS\n\t\tg\t= 0;\t\t\t\t\t// mtnA(halfpi) [tan approx is safely 0]\n\t\tR2\t= 1;\t\t\t\t\t// 1 / Q\n\t\tcL\t= 1; \n\t\tcB\t= R2;\n\t\tcH\t= 1;\n\t}\n\r\n\t// feedback factor\n\th\t= 1 / (1 + R2 * g + g * g);\t// 1 / (1 + (R2 + g) * g)\t// ?\n\n\treturn\tg, R2, h, cL, cB, cH;\n}\n\r\n// TPT ZDF SVF (Linear)\n\n// section\n\nvzSvf(x, g, r, h)\n{\n\tHistory\ts1(0), s2(0);\n\n\t// compute highpass output\n\tyH\t= (x - r * s1 - g * s1 - s2) * h;\t// (x - (r + g) * s1 - s2) * h\t// nonlinear would go here\n\n\t// compute bandpass output by applying 1st integrator to highpass output\n\tyB\t= g * yH + s1;\n\ts1\t= g * yH + yB;\t\t\t\t// state update in 1st integrator\n\n\t// compute lowpass output by applying 2nd integrator to bandpass output\n\tyL\t= g * yB + s2;\n\ts2\t= g * yB + yL;\t\t\t\t// state update in 2nd integrator\n\n\treturn\tyL, yB, yH;\t\t\t\t// lowpass, bandpass, highpass\n}\r\n\r\nParam\tfilter(13, min=0, max=14);\r\nParam\tsmooth(0.022666, min=0, max=1);\t// in seconds\r\n//smsamps\t= smooth * samplerate;\t\t// in samples\r\nfilt\t= int(filter);\r\n\r\nX\t\t= in1 + 0;\r\n\r\nFreq\t= in2;\t// Hz\r\nGain\t= in3;\t// dB\r\nQ\t\t= in4;\t// Q\r\n\r\n// coefficients\r\n\r\ng, r, h, cL, cB, cH\t\t= calcVzSvfCoeff(Freq, Gain, Q, filt);\r\n// we should not have to smooth g, r, h, but should smooth cL, cB, cH\r\n// if no good, let me know and we'll smooth g, r, h as well\r\nif (smooth > 0)\r\n{\r\n\tcL, cB, cH\t\t\t= logsmoothBank3(cL, cB, cH, smooth);\r\n}\r\n\r\n// filters\r\n\r\nyL, yB, yH\t\t\t\t= vzSvf(X, g, r, h);\r\n\r\n// filter\r\n\r\nout1\t= (yL * cL) + (yB * cB) + (yH * cH);\r\n\r\n",
                                                    "fontface": 0,
                                                    "fontname": "<Monospaced>",
                                                    "fontsize": 12.0,
                                                    "id": "obj-3",
                                                    "maxclass": "codebox",
                                                    "numinlets": 4,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 34.0, 58.0, 893.0, 705.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 34.0, 780.0, 62.0, 22.0 ],
                                                    "text": "out 1 SVF"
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
                                                    "destination": [ "obj-4", 0 ],
                                                    "source": [ "obj-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 1 ],
                                                    "midpoints": [ 184.83333333333331, 49.0, 334.8333333333333, 49.0 ],
                                                    "source": [ "obj-5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 2 ],
                                                    "midpoints": [ 507.5, 49.0, 626.1666666666666, 49.0 ],
                                                    "source": [ "obj-6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 3 ],
                                                    "midpoints": [ 767.5, 49.0, 917.5, 49.0 ],
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            }
                                        ],
                                        "styles": [
                                            {
                                                "name": "AudioStatus_Menu",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270,
                                                        "autogradient": 0,
                                                        "color": [ 0.294118, 0.313726, 0.337255, 1 ],
                                                        "color1": [ 0.454902, 0.462745, 0.482353, 0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1 ],
                                                        "proportion": 0.39,
                                                        "type": "color"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Audiomix",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "DP.M4L",
                                                "default": {
                                                    "bgcolor": [ 0.4, 0.4, 0.4, 1.0 ],
                                                    "color": [ 0.960784, 0.827451, 0.156863, 1.0 ],
                                                    "selectioncolor": [ 0.960784, 0.827451, 0.156863, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "DP.M4L-New",
                                                "default": {
                                                    "bgcolor": [ 1.0, 1.0, 1.0, 0.15 ],
                                                    "color": [ 0.960784, 0.827451, 0.156863, 1.0 ],
                                                    "textcolor_inverse": [ 1.0, 1.0, 1.0, 0.15 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "DP.M4L.Test1",
                                                "default": {
                                                    "bgcolor": [ 1.0, 1.0, 1.0, 0.15 ],
                                                    "color": [ 0.345098, 0.513725, 0.572549, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Daan_small10",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default M4L",
                                                "default": {
                                                    "fontname": [ "Arial Bold" ],
                                                    "fontsize": [ 11.0 ],
                                                    "patchlinecolor": [ 0.290196, 0.309804, 0.301961, 0.85 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default M4L Poletti",
                                                "default": {
                                                    "fontname": [ "Arial Bold" ],
                                                    "fontsize": [ 10.0 ],
                                                    "patchlinecolor": [ 0.290196, 0.309804, 0.301961, 0.85 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default M4L-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    },
                                                    "fontface": [ 1 ],
                                                    "fontname": [ "Arial" ],
                                                    "fontsize": [ 11.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default Max7 Poletti",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "M4L 10 Bold",
                                                "default": {
                                                    "fontface": [ 1 ],
                                                    "fontsize": [ 10.0 ],
                                                    "patchlinecolor": [ 0.0, 0.0, 0.0, 0.25 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "M4L10",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1-1",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1-1-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-3",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-4",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-2-1",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-2-2",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-3",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-4",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-3",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-4",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-4-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-4-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-5",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-6",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max For Live",
                                                "default": {
                                                    "patchlinecolor": [ 0.239216, 0.254902, 0.278431, 0.631373 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Yrtsy1",
                                                "default": {
                                                    "accentcolor": [ 0.514471, 0.520931, 0.124564, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Yrtsy1.1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "autogradient": 0.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.514471, 0.520931, 0.124564, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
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
                                                "name": "newobjGreen-1",
                                                "default": {
                                                    "accentcolor": [ 0.0, 0.533333, 0.168627, 1.0 ]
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
                                                "name": "numberGold-1",
                                                "default": {
                                                    "accentcolor": [ 0.764706, 0.592157, 0.101961, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "stb001",
                                                "default": {
                                                    "fontface": [ 1 ],
                                                    "fontname": [ "Arial Bold" ],
                                                    "fontsize": [ 10.0 ]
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
                                            }
                                        ],
                                        "toolbaradditions": [ "transport", "audiosolo", "audiomute" ],
                                        "toolbarexclusions": [ "audiopowerctrl", "browsebeap", "browsevizzie", "lessonbrowser" ],
                                        "bgcolor": [ 0.94902, 0.94902, 0.94902, 1.0 ],
                                        "editing_bgcolor": [ 0.94902, 0.94902, 0.94902, 1.0 ]
                                    },
                                    "patching_rect": [ 448.0, 461.0, 207.0, 22.0 ],
                                    "text": "gen~ @t zdf_svf_audio_rate @filter 4"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-35",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 217.0, 414.0, 30.0, 22.0 ],
                                    "text": "*~ 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 2,
                                            "revision": 0,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "dsp.gen",
                                        "rect": [ 159.0, 115.0, 1080.0, 826.0 ],
                                        "gridonopen": 2,
                                        "toolbarvisible": 0,
                                        "lefttoolbarpinned": 2,
                                        "toptoolbarpinned": 2,
                                        "righttoolbarpinned": 2,
                                        "bottomtoolbarpinned": 2,
                                        "toolbars_unpinned_last_save": 15,
                                        "boxanimatetime": 0,
                                        "subpatcher_template": "PeteSub12",
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 758.0, 19.0, 290.0, 22.0 ],
                                                    "text": "in 4 Quality @default 0.707107 @min 0.05 @max 20"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 498.0, 19.0, 250.0, 22.0 ],
                                                    "text": "in 3 Gain_dB @default 0 @min -30 @max 30"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 175.33333333333331, 19.0, 317.0, 22.0 ],
                                                    "text": "in 2 Frequency_Hz @default 1000 @min 10 @max 20000"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 34.0, 19.0, 88.0, 22.0 ],
                                                    "text": "in 1 AudioInput"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "code": "\r\n// Topology Preserving SVF with audio rate calculated coefficients\r\n// By Pete Dowling for evieve\r\n\r\n// utilities\r\n\r\nexpA(x0)\t\t\t\t\t\t\t// approx exp(x) (more accurate than 'fastexp()')\n{\n\tx = 0.999996 + (0.031261316 + (0.00048274797 + 0.000006 * x0) * x0) * x0;\n\tx *= x; x *= x; x *= x; x *= x; x *= x;\n\treturn x;\n}\n\r\n// excellent accuracy to about +36 dB, after which you are on your own\ndbtoaApprox(db)\t\t\t\t\t\t// using 'expA()'\n{\n\tdbtoaA = expA(0.11512925464970 * db);\n\treturn dbtoaA + 0.000128;\t\t// + offset = 0 dB == 1 amplitude\n}\r\n\r\nmtnA(x)\t\t\t\t\t\t\t\t// approx tan(x), valid for -halfpi < x < +halfpi\n{\n\tx2\t\t= x * x;\n\treturn\tx * (0.999999492001 + x2 * -0.096524608111) / (1 + x2 * (-0.429867256894 + x2 * 0.009981877999));\n}\n\r\n// smoothing\r\n\nlogsad(s)\t\t\t\t\t\t\t// s = time to drop 6dB (in seconds)\n{\n//\treturn\t0.69314718056 / (s * samplerate);\n\treturn\t0.69314718056 / maximum((s * samplerate), 1);\t// incl. maximum check\n}\n\nlogso(x, ad)\n{\n\tHistory z(0);\n\ty = ((x - z) * ad) + z;\n\tz = y;\n\treturn y;\n}\n\nlogsmoothBank3(x1, x2, x3, s)\n{\n\tHistory\tlogsdummy3(0);\n\tad\t\t= logsad(s);\n\ty1\t\t= logso(x1, ad);\n\ty2\t\t= logso(x2, ad);\n\ty3\t\t= logso(x3, ad);\n\treturn\ty1, y2, y3;\n}\r\n\r\n// coefficients\n\n// get all coefficients (use with 'vzSvf()')\t\n\ncalcVzSvfCoeff(F, dB, Q, filter)\n{\n\t// coefficients\n\tg, R2, h\t= 0;\t\t\t\t// g = embedded integrator gain / R2 = damp\n\tcL, cB, cH\t= 0;\t\t\t\t// LP, BP, HP gain staging for core SVF simultaneous outputs\n\r\n\tG\t= dbtoaApprox(dB);\t\t\t// 'G' is amplitude from dB (must be '1.' for non-gain filters)\r\n\tfc\t= PI * F / samplerate;\t\t// pre-warp cutoff for all filter types\n\n/*\tif\t\t\t(filter == 1) {\t\t// HIGHPASS 1-pole\r\n\t\tg\t= mtnA(fc);\n\t\tg\t= g0 / (1 + g0);\r\n\t\tcL\t= 0;\r\n\t\tcH\t= 1;\r\n\t} else if\t(filter == 2) {\t\t// LOWPASS 1-pole\r\n\t\tg\t= mtnA(fc);\n\t\tg\t= g0 / (1 + g0);\r\n\t\tcL\t= 1;\r\n\t\tcH\t= 0;\r\n\t} else if\t(filter == 3) {\t\t// ALLPASS 1-pole\n\t\tg\t= mtnA(fc);\n\t\tg\t=  g0 / (1 + g0);\r\n\t\tcL\t=  1;\r\n\t\tcH\t= -1;\r\n\t} else */if\t(filter == 4) {\t\t// HIGHPASS\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\n\t\tcL\t= 0;\n\t\tcB\t= 0;\n\t\tcH\t= 1;\n\t} else if\t(filter == 5) {\t\t// BANDPASS_SKIRT\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\n\t\tcL\t= 0;\n\t\tcB\t= 1;\n\t\tcH\t= 0;\n\t} else if\t(filter == 6) {\t\t// BANDPASS_PEAK\n\t\tg\t= mtnA(fc);\n//\t\tR2\t= (1 / Q) / G;\t\t\t// uncomment for reverse gain use\n//\t\tR2\t= 1 / Q;\t\t\t\t// comment out for reverse gain use\n\t\tR2\t= 1 / (((Q - 0.05) * 7.07107) + 0.05);\t// comment out for less Q :-)\n\t\tcL\t= 0;\n\t\tcB\t= R2;\t\t\t\t\t// question is whether to include cB in G or not\n\t\tcH\t= 0;\n\t\tR2\t= R2 / G;\t\t\t\t// comment out for reverse gain use\n\t} else if\t(filter == 7) {\t\t// LOWPASS\r\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\t\t\t// 'G' adds gain element to standard filter ...\n\t\tcL\t= 1;\t\t\t\t\t// ... delete if not required\n\t\tcB\t= 0;\n\t\tcH\t= 0;\n\t} else if\t(filter == 8) {\t\t// BANDREJECT (NOTCH)\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\n\t\tcL\t= 1;\n\t\tcB\t= 0;\n\t\tcH\t= 1;\n\t} else if\t(filter == 9) {\t\t// BELL (PeakNotch)\n\t\tg\t= mtnA(fc);\n\t\tr\t= fc / (2 * g * Q);\t\t// access fc for bell\n\t\trr\t= r * r;\n\t\tr\t= g / mtnA(fc / (r + sqrt(rr + 1)));\n\t\tr\t= r * r;\n\t\trr\t= r * r;\n\t\tR2\t= 2 * sqrt(((rr + 1) / r - 2) / (4 * G));\n\t\tcL\t= 1;\n\t\tcB\t= R2 * G;\n\t\tcH\t= 1;\n\t} else if\t(filter == 10) {\t// BELL VAR_Q (analogue)\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);//pow(10, (dB * 0.025));\r\n        A2\t= A * A;\r\n\t\tAA\t= pow(10, (dB * 0.05));\t// !! TODO !!\r\n\t\tvA\t= (AA >= 1) ? (AA) : (1 / AA);\n\t\tvQ\t= Q * sqrt(vA);\r\n\t\tR2\t= 1 / (vQ * A);\r\n\t\tcH\t= 1;\r\n\t\tcL\t= 1;\r\n\t\tcB\t= A2 * R2;\r\n\t} else if\t(filter == 11) {\t// LOWSHELF\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);\n\t\tg  /= sqrt(A);\t\t\t\t// scale SVF-cutoff frequency for shelfs\n\t\tR2\t= 0.5 / Q;\n\t\tR2 += sqrt((R2 * R2) + 1);\n\t\tR2 -= 1 / R2;\n\t\tcL\t= G;\n\t\tcB\t= R2 * A;\n\t\tcH\t= 1;\n\t} else if\t(filter == 12) {\t// HIGHSHELF\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);\n\t\tg  *= sqrt(A);\t\t\t\t// scale SVF-cutoff frequency for shelfs\n\t\tR2\t= 0.5 / Q;\n\t\tR2 += sqrt((R2 * R2) + 1);\n\t\tR2 -= 1 / R2;\n\t\tcL\t= 1;\n\t\tcB\t= R2 * A;\n\t\tcH\t= G;\n\t} else if (filter == 13) {\t\t// TILT\r\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);\r\n        A2\t= A * A;\n        g\t= g * A;\t\t\t\t// g *= sqrt(A) ??\n        R2\t= 1 / (sqrt(2 * (1 / Q - 1) + 2));\n        R2\t= 1 / R2;\n        cL\t= 1 / A2;\n        cB\t= 1;\n        cH\t= A2;\n\t} else if\t(filter == 14) {\t// ALLPASS\n\t\tg\t= mtnA(fc);\n//\t\tR2\t= (1 / Q) / G;\t\t\t// uncomment for reverse gain use\n\t\tR2\t=  1 / Q;\t\t\t\t// comment out for reverse gain use\n\t\tcL\t=  1;\n\t\tcB\t= -R2;\t\t\t\t\t// question is whether to include cB in G or not\n\t\tcH\t=  1;\n\t\tR2\t=  R2 / G;\t\t\t\t// comment out for reverse gain use\r\n\t} else {\t//\t(filter == 0)\t// BYPASS\n\t\tg\t= 0;\t\t\t\t\t// mtnA(halfpi) [tan approx is safely 0]\n\t\tR2\t= 1;\t\t\t\t\t// 1 / Q\n\t\tcL\t= 1; \n\t\tcB\t= R2;\n\t\tcH\t= 1;\n\t}\n\r\n\t// feedback factor\n\th\t= 1 / (1 + R2 * g + g * g);\t// 1 / (1 + (R2 + g) * g)\t// ?\n\n\treturn\tg, R2, h, cL, cB, cH;\n}\n\r\n// TPT ZDF SVF (Linear)\n\n// section\n\nvzSvf(x, g, r, h)\n{\n\tHistory\ts1(0), s2(0);\n\n\t// compute highpass output\n\tyH\t= (x - r * s1 - g * s1 - s2) * h;\t// (x - (r + g) * s1 - s2) * h\t// nonlinear would go here\n\n\t// compute bandpass output by applying 1st integrator to highpass output\n\tyB\t= g * yH + s1;\n\ts1\t= g * yH + yB;\t\t\t\t// state update in 1st integrator\n\n\t// compute lowpass output by applying 2nd integrator to bandpass output\n\tyL\t= g * yB + s2;\n\ts2\t= g * yB + yL;\t\t\t\t// state update in 2nd integrator\n\n\treturn\tyL, yB, yH;\t\t\t\t// lowpass, bandpass, highpass\n}\r\n\r\nParam\tfilter(13, min=0, max=14);\r\nParam\tsmooth(0.022666, min=0, max=1);\t// in seconds\r\n//smsamps\t= smooth * samplerate;\t\t// in samples\r\nfilt\t= int(filter);\r\n\r\nX\t\t= in1 + 0;\r\n\r\nFreq\t= in2;\t// Hz\r\nGain\t= in3;\t// dB\r\nQ\t\t= in4;\t// Q\r\n\r\n// coefficients\r\n\r\ng, r, h, cL, cB, cH\t\t= calcVzSvfCoeff(Freq, Gain, Q, filt);\r\n// we should not have to smooth g, r, h, but should smooth cL, cB, cH\r\n// if no good, let me know and we'll smooth g, r, h as well\r\nif (smooth > 0)\r\n{\r\n\tcL, cB, cH\t\t\t= logsmoothBank3(cL, cB, cH, smooth);\r\n}\r\n\r\n// filters\r\n\r\nyL, yB, yH\t\t\t\t= vzSvf(X, g, r, h);\r\n\r\n// filter\r\n\r\nout1\t= (yL * cL) + (yB * cB) + (yH * cH);\r\n\r\n",
                                                    "fontface": 0,
                                                    "fontname": "<Monospaced>",
                                                    "fontsize": 12.0,
                                                    "id": "obj-3",
                                                    "maxclass": "codebox",
                                                    "numinlets": 4,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 34.0, 58.0, 893.0, 705.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 34.0, 780.0, 62.0, 22.0 ],
                                                    "text": "out 1 SVF"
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
                                                    "destination": [ "obj-4", 0 ],
                                                    "source": [ "obj-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 1 ],
                                                    "midpoints": [ 184.83333333333331, 49.0, 334.8333333333333, 49.0 ],
                                                    "source": [ "obj-5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 2 ],
                                                    "midpoints": [ 507.5, 49.0, 626.1666666666666, 49.0 ],
                                                    "source": [ "obj-6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 3 ],
                                                    "midpoints": [ 767.5, 49.0, 917.5, 49.0 ],
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            }
                                        ],
                                        "styles": [
                                            {
                                                "name": "AudioStatus_Menu",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270,
                                                        "autogradient": 0,
                                                        "color": [ 0.294118, 0.313726, 0.337255, 1 ],
                                                        "color1": [ 0.454902, 0.462745, 0.482353, 0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1 ],
                                                        "proportion": 0.39,
                                                        "type": "color"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Audiomix",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "DP.M4L",
                                                "default": {
                                                    "bgcolor": [ 0.4, 0.4, 0.4, 1.0 ],
                                                    "color": [ 0.960784, 0.827451, 0.156863, 1.0 ],
                                                    "selectioncolor": [ 0.960784, 0.827451, 0.156863, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "DP.M4L-New",
                                                "default": {
                                                    "bgcolor": [ 1.0, 1.0, 1.0, 0.15 ],
                                                    "color": [ 0.960784, 0.827451, 0.156863, 1.0 ],
                                                    "textcolor_inverse": [ 1.0, 1.0, 1.0, 0.15 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "DP.M4L.Test1",
                                                "default": {
                                                    "bgcolor": [ 1.0, 1.0, 1.0, 0.15 ],
                                                    "color": [ 0.345098, 0.513725, 0.572549, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Daan_small10",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default M4L",
                                                "default": {
                                                    "fontname": [ "Arial Bold" ],
                                                    "fontsize": [ 11.0 ],
                                                    "patchlinecolor": [ 0.290196, 0.309804, 0.301961, 0.85 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default M4L Poletti",
                                                "default": {
                                                    "fontname": [ "Arial Bold" ],
                                                    "fontsize": [ 10.0 ],
                                                    "patchlinecolor": [ 0.290196, 0.309804, 0.301961, 0.85 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default M4L-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    },
                                                    "fontface": [ 1 ],
                                                    "fontname": [ "Arial" ],
                                                    "fontsize": [ 11.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default Max7 Poletti",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "M4L 10 Bold",
                                                "default": {
                                                    "fontface": [ 1 ],
                                                    "fontsize": [ 10.0 ],
                                                    "patchlinecolor": [ 0.0, 0.0, 0.0, 0.25 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "M4L10",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1-1",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1-1-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-3",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-4",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-2-1",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-2-2",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-3",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-4",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-3",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-4",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-4-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-4-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-5",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-6",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max For Live",
                                                "default": {
                                                    "patchlinecolor": [ 0.239216, 0.254902, 0.278431, 0.631373 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Yrtsy1",
                                                "default": {
                                                    "accentcolor": [ 0.514471, 0.520931, 0.124564, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Yrtsy1.1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "autogradient": 0.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.514471, 0.520931, 0.124564, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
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
                                                "name": "newobjGreen-1",
                                                "default": {
                                                    "accentcolor": [ 0.0, 0.533333, 0.168627, 1.0 ]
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
                                                "name": "numberGold-1",
                                                "default": {
                                                    "accentcolor": [ 0.764706, 0.592157, 0.101961, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "stb001",
                                                "default": {
                                                    "fontface": [ 1 ],
                                                    "fontname": [ "Arial Bold" ],
                                                    "fontsize": [ 10.0 ]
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
                                            }
                                        ],
                                        "toolbaradditions": [ "transport", "audiosolo", "audiomute" ],
                                        "toolbarexclusions": [ "audiopowerctrl", "browsebeap", "browsevizzie", "lessonbrowser" ],
                                        "bgcolor": [ 0.94902, 0.94902, 0.94902, 1.0 ],
                                        "editing_bgcolor": [ 0.94902, 0.94902, 0.94902, 1.0 ]
                                    },
                                    "patching_rect": [ 40.0, 367.0, 207.0, 22.0 ],
                                    "text": "gen~ @t zdf_svf_audio_rate @filter 5"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 204.0, 35.0, 133.0, 20.0 ],
                                    "text": "spectral shape features"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 483.0, 795.0, 58.0, 20.0 ],
                                    "text": "audio out"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 74.0, 35.0, 51.0, 20.0 ],
                                    "text": "audio in"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-39",
                                    "linecount": 3,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 660.0, 448.0, 156.77777777777783, 47.0 ],
                                    "text": "use kurtosis to define how much the main body is above the rolled off highs"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-117",
                                    "linecount": 4,
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 161.0, 507.0, 112.0, 60.0 ],
                                    "text": "create \"peakiness\" from reson filter by crossfading it with unfiltered audio"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-107",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 228.0, 179.0, 90.0, 22.0 ],
                                    "text": "scale 0. 2. 0. 3."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-67",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 490.22222222222223, 179.0, 53.0, 22.0 ],
                                    "text": "clip 0. 1."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-31",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 125.0, 507.0, 30.0, 22.0 ],
                                    "text": "*~ 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-122",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 170.0, 414.0, 29.5, 22.0 ],
                                    "text": "!- 1."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-116",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 217.0, 461.0, 29.5, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-115",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 125.0, 461.0, 64.0, 22.0 ],
                                    "text": "*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-100",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 299.0, 507.0, 57.0, 22.0 ],
                                    "text": "clip -4. 4."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-95",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 648.0, 508.0, 60.0, 22.0 ],
                                    "text": "clip 0. 50."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-40",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 648.0, 555.0, 110.0, 22.0 ],
                                    "text": "scale 0. 50. 0.7 0.1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-94",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 513.0, 555.0, 67.0, 22.0 ],
                                    "text": "clip 0. 135."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-84",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 513.0, 508.0, 36.0, 22.0 ],
                                    "text": "+ 6.5"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-86",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 299.0, 554.0, 111.0, 22.0 ],
                                    "text": "scale -4. 4. -10. 10."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-120",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 2,
                                            "revision": 0,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "dsp.gen",
                                        "rect": [ 576.0, 142.0, 1080.0, 826.0 ],
                                        "gridonopen": 2,
                                        "toolbarvisible": 0,
                                        "lefttoolbarpinned": 2,
                                        "toptoolbarpinned": 2,
                                        "righttoolbarpinned": 2,
                                        "bottomtoolbarpinned": 2,
                                        "toolbars_unpinned_last_save": 15,
                                        "boxanimatetime": 0,
                                        "subpatcher_template": "PeteSub12",
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 758.0, 19.0, 290.0, 22.0 ],
                                                    "text": "in 4 Quality @default 0.707107 @min 0.05 @max 20"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 498.0, 19.0, 250.0, 22.0 ],
                                                    "text": "in 3 Gain_dB @default 0 @min -30 @max 30"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 175.33333333333331, 19.0, 317.0, 22.0 ],
                                                    "text": "in 2 Frequency_Hz @default 1000 @min 10 @max 20000"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 34.0, 19.0, 88.0, 22.0 ],
                                                    "text": "in 1 AudioInput"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "code": "\r\n// Topology Preserving SVF with audio rate calculated coefficients\r\n// By Pete Dowling for evieve\r\n\r\n// utilities\r\n\r\nexpA(x0)\t\t\t\t\t\t\t// approx exp(x) (more accurate than 'fastexp()')\n{\n\tx = 0.999996 + (0.031261316 + (0.00048274797 + 0.000006 * x0) * x0) * x0;\n\tx *= x; x *= x; x *= x; x *= x; x *= x;\n\treturn x;\n}\n\r\n// excellent accuracy to about +36 dB, after which you are on your own\ndbtoaApprox(db)\t\t\t\t\t\t// using 'expA()'\n{\n\tdbtoaA = expA(0.11512925464970 * db);\n\treturn dbtoaA + 0.000128;\t\t// + offset = 0 dB == 1 amplitude\n}\r\n\r\nmtnA(x)\t\t\t\t\t\t\t\t// approx tan(x), valid for -halfpi < x < +halfpi\n{\n\tx2\t\t= x * x;\n\treturn\tx * (0.999999492001 + x2 * -0.096524608111) / (1 + x2 * (-0.429867256894 + x2 * 0.009981877999));\n}\n\r\n// smoothing\r\n\nlogsad(s)\t\t\t\t\t\t\t// s = time to drop 6dB (in seconds)\n{\n//\treturn\t0.69314718056 / (s * samplerate);\n\treturn\t0.69314718056 / maximum((s * samplerate), 1);\t// incl. maximum check\n}\n\nlogso(x, ad)\n{\n\tHistory z(0);\n\ty = ((x - z) * ad) + z;\n\tz = y;\n\treturn y;\n}\n\nlogsmoothBank3(x1, x2, x3, s)\n{\n\tHistory\tlogsdummy3(0);\n\tad\t\t= logsad(s);\n\ty1\t\t= logso(x1, ad);\n\ty2\t\t= logso(x2, ad);\n\ty3\t\t= logso(x3, ad);\n\treturn\ty1, y2, y3;\n}\r\n\r\n// coefficients\n\n// get all coefficients (use with 'vzSvf()')\t\n\ncalcVzSvfCoeff(F, dB, Q, filter)\n{\n\t// coefficients\n\tg, R2, h\t= 0;\t\t\t\t// g = embedded integrator gain / R2 = damp\n\tcL, cB, cH\t= 0;\t\t\t\t// LP, BP, HP gain staging for core SVF simultaneous outputs\n\r\n\tG\t= dbtoaApprox(dB);\t\t\t// 'G' is amplitude from dB (must be '1.' for non-gain filters)\r\n\tfc\t= PI * F / samplerate;\t\t// pre-warp cutoff for all filter types\n\n/*\tif\t\t\t(filter == 1) {\t\t// HIGHPASS 1-pole\r\n\t\tg\t= mtnA(fc);\n\t\tg\t= g0 / (1 + g0);\r\n\t\tcL\t= 0;\r\n\t\tcH\t= 1;\r\n\t} else if\t(filter == 2) {\t\t// LOWPASS 1-pole\r\n\t\tg\t= mtnA(fc);\n\t\tg\t= g0 / (1 + g0);\r\n\t\tcL\t= 1;\r\n\t\tcH\t= 0;\r\n\t} else if\t(filter == 3) {\t\t// ALLPASS 1-pole\n\t\tg\t= mtnA(fc);\n\t\tg\t=  g0 / (1 + g0);\r\n\t\tcL\t=  1;\r\n\t\tcH\t= -1;\r\n\t} else */if\t(filter == 4) {\t\t// HIGHPASS\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\n\t\tcL\t= 0;\n\t\tcB\t= 0;\n\t\tcH\t= 1;\n\t} else if\t(filter == 5) {\t\t// BANDPASS_SKIRT\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\n\t\tcL\t= 0;\n\t\tcB\t= 1;\n\t\tcH\t= 0;\n\t} else if\t(filter == 6) {\t\t// BANDPASS_PEAK\n\t\tg\t= mtnA(fc);\n//\t\tR2\t= (1 / Q) / G;\t\t\t// uncomment for reverse gain use\n//\t\tR2\t= 1 / Q;\t\t\t\t// comment out for reverse gain use\n\t\tR2\t= 1 / (((Q - 0.05) * 7.07107) + 0.05);\t// comment out for less Q :-)\n\t\tcL\t= 0;\n\t\tcB\t= R2;\t\t\t\t\t// question is whether to include cB in G or not\n\t\tcH\t= 0;\n\t\tR2\t= R2 / G;\t\t\t\t// comment out for reverse gain use\n\t} else if\t(filter == 7) {\t\t// LOWPASS\r\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\t\t\t// 'G' adds gain element to standard filter ...\n\t\tcL\t= 1;\t\t\t\t\t// ... delete if not required\n\t\tcB\t= 0;\n\t\tcH\t= 0;\n\t} else if\t(filter == 8) {\t\t// BANDREJECT (NOTCH)\n\t\tg\t= mtnA(fc);\n\t\tR2\t= (1 / Q) / G;\n\t\tcL\t= 1;\n\t\tcB\t= 0;\n\t\tcH\t= 1;\n\t} else if\t(filter == 9) {\t\t// BELL (PeakNotch)\n\t\tg\t= mtnA(fc);\n\t\tr\t= fc / (2 * g * Q);\t\t// access fc for bell\n\t\trr\t= r * r;\n\t\tr\t= g / mtnA(fc / (r + sqrt(rr + 1)));\n\t\tr\t= r * r;\n\t\trr\t= r * r;\n\t\tR2\t= 2 * sqrt(((rr + 1) / r - 2) / (4 * G));\n\t\tcL\t= 1;\n\t\tcB\t= R2 * G;\n\t\tcH\t= 1;\n\t} else if\t(filter == 10) {\t// BELL VAR_Q (analogue)\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);//pow(10, (dB * 0.025));\r\n        A2\t= A * A;\r\n\t\tAA\t= pow(10, (dB * 0.05));\t// !! TODO !!\r\n\t\tvA\t= (AA >= 1) ? (AA) : (1 / AA);\n\t\tvQ\t= Q * sqrt(vA);\r\n\t\tR2\t= 1 / (vQ * A);\r\n\t\tcH\t= 1;\r\n\t\tcL\t= 1;\r\n\t\tcB\t= A2 * R2;\r\n\t} else if\t(filter == 11) {\t// LOWSHELF\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);\n\t\tg  /= sqrt(A);\t\t\t\t// scale SVF-cutoff frequency for shelfs\n\t\tR2\t= 0.5 / Q;\n\t\tR2 += sqrt((R2 * R2) + 1);\n\t\tR2 -= 1 / R2;\n\t\tcL\t= G;\n\t\tcB\t= R2 * A;\n\t\tcH\t= 1;\n\t} else if\t(filter == 12) {\t// HIGHSHELF\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);\n\t\tg  *= sqrt(A);\t\t\t\t// scale SVF-cutoff frequency for shelfs\n\t\tR2\t= 0.5 / Q;\n\t\tR2 += sqrt((R2 * R2) + 1);\n\t\tR2 -= 1 / R2;\n\t\tcL\t= 1;\n\t\tcB\t= R2 * A;\n\t\tcH\t= G;\n\t} else if (filter == 13) {\t\t// TILT\r\n\t\tg\t= mtnA(fc);\n\t\tA\t= sqrt(G);\r\n        A2\t= A * A;\n        g\t= g * A;\t\t\t\t// g *= sqrt(A) ??\n        R2\t= 1 / (sqrt(2 * (1 / Q - 1) + 2));\n        R2\t= 1 / R2;\n        cL\t= 1 / A2;\n        cB\t= 1;\n        cH\t= A2;\n\t} else if\t(filter == 14) {\t// ALLPASS\n\t\tg\t= mtnA(fc);\n//\t\tR2\t= (1 / Q) / G;\t\t\t// uncomment for reverse gain use\n\t\tR2\t=  1 / Q;\t\t\t\t// comment out for reverse gain use\n\t\tcL\t=  1;\n\t\tcB\t= -R2;\t\t\t\t\t// question is whether to include cB in G or not\n\t\tcH\t=  1;\n\t\tR2\t=  R2 / G;\t\t\t\t// comment out for reverse gain use\r\n\t} else {\t//\t(filter == 0)\t// BYPASS\n\t\tg\t= 0;\t\t\t\t\t// mtnA(halfpi) [tan approx is safely 0]\n\t\tR2\t= 1;\t\t\t\t\t// 1 / Q\n\t\tcL\t= 1; \n\t\tcB\t= R2;\n\t\tcH\t= 1;\n\t}\n\r\n\t// feedback factor\n\th\t= 1 / (1 + R2 * g + g * g);\t// 1 / (1 + (R2 + g) * g)\t// ?\n\n\treturn\tg, R2, h, cL, cB, cH;\n}\n\r\n// TPT ZDF SVF (Linear)\n\n// section\n\nvzSvf(x, g, r, h)\n{\n\tHistory\ts1(0), s2(0);\n\n\t// compute highpass output\n\tyH\t= (x - r * s1 - g * s1 - s2) * h;\t// (x - (r + g) * s1 - s2) * h\t// nonlinear would go here\n\n\t// compute bandpass output by applying 1st integrator to highpass output\n\tyB\t= g * yH + s1;\n\ts1\t= g * yH + yB;\t\t\t\t// state update in 1st integrator\n\n\t// compute lowpass output by applying 2nd integrator to bandpass output\n\tyL\t= g * yB + s2;\n\ts2\t= g * yB + yL;\t\t\t\t// state update in 2nd integrator\n\n\treturn\tyL, yB, yH;\t\t\t\t// lowpass, bandpass, highpass\n}\r\n\r\nParam\tfilter(13, min=0, max=14);\r\nParam\tsmooth(0.022666, min=0, max=1);\t// in seconds\r\n//smsamps\t= smooth * samplerate;\t\t// in samples\r\nfilt\t= int(filter);\r\n\r\nX\t\t= in1 + 0;\r\n\r\nFreq\t= in2;\t// Hz\r\nGain\t= in3;\t// dB\r\nQ\t\t= in4;\t// Q\r\n\r\n// coefficients\r\n\r\ng, r, h, cL, cB, cH\t\t= calcVzSvfCoeff(Freq, Gain, Q, filt);\r\n// we should not have to smooth g, r, h, but should smooth cL, cB, cH\r\n// if no good, let me know and we'll smooth g, r, h as well\r\nif (smooth > 0)\r\n{\r\n\tcL, cB, cH\t\t\t= logsmoothBank3(cL, cB, cH, smooth);\r\n}\r\n\r\n// filters\r\n\r\nyL, yB, yH\t\t\t\t= vzSvf(X, g, r, h);\r\n\r\n// filter\r\n\r\nout1\t= (yL * cL) + (yB * cB) + (yH * cH);\r\n\r\n",
                                                    "fontface": 0,
                                                    "fontname": "<Monospaced>",
                                                    "fontsize": 12.0,
                                                    "id": "obj-3",
                                                    "maxclass": "codebox",
                                                    "numinlets": 4,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 34.0, 58.0, 893.0, 705.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 34.0, 780.0, 62.0, 22.0 ],
                                                    "text": "out 1 SVF"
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
                                                    "destination": [ "obj-4", 0 ],
                                                    "source": [ "obj-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 1 ],
                                                    "midpoints": [ 184.83333333333331, 49.0, 334.8333333333333, 49.0 ],
                                                    "source": [ "obj-5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 2 ],
                                                    "midpoints": [ 507.5, 49.0, 626.1666666666666, 49.0 ],
                                                    "source": [ "obj-6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 3 ],
                                                    "midpoints": [ 767.5, 49.0, 917.5, 49.0 ],
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            }
                                        ],
                                        "styles": [
                                            {
                                                "name": "AudioStatus_Menu",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270,
                                                        "autogradient": 0,
                                                        "color": [ 0.294118, 0.313726, 0.337255, 1 ],
                                                        "color1": [ 0.454902, 0.462745, 0.482353, 0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1 ],
                                                        "proportion": 0.39,
                                                        "type": "color"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Audiomix",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "DP.M4L",
                                                "default": {
                                                    "bgcolor": [ 0.4, 0.4, 0.4, 1.0 ],
                                                    "color": [ 0.960784, 0.827451, 0.156863, 1.0 ],
                                                    "selectioncolor": [ 0.960784, 0.827451, 0.156863, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "DP.M4L-New",
                                                "default": {
                                                    "bgcolor": [ 1.0, 1.0, 1.0, 0.15 ],
                                                    "color": [ 0.960784, 0.827451, 0.156863, 1.0 ],
                                                    "textcolor_inverse": [ 1.0, 1.0, 1.0, 0.15 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "DP.M4L.Test1",
                                                "default": {
                                                    "bgcolor": [ 1.0, 1.0, 1.0, 0.15 ],
                                                    "color": [ 0.345098, 0.513725, 0.572549, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Daan_small10",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default M4L",
                                                "default": {
                                                    "fontname": [ "Arial Bold" ],
                                                    "fontsize": [ 11.0 ],
                                                    "patchlinecolor": [ 0.290196, 0.309804, 0.301961, 0.85 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default M4L Poletti",
                                                "default": {
                                                    "fontname": [ "Arial Bold" ],
                                                    "fontsize": [ 10.0 ],
                                                    "patchlinecolor": [ 0.290196, 0.309804, 0.301961, 0.85 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default M4L-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    },
                                                    "fontface": [ 1 ],
                                                    "fontname": [ "Arial" ],
                                                    "fontsize": [ 11.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Default Max7 Poletti",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "M4L 10 Bold",
                                                "default": {
                                                    "fontface": [ 1 ],
                                                    "fontsize": [ 10.0 ],
                                                    "patchlinecolor": [ 0.0, 0.0, 0.0, 0.25 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "M4L10",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1-1",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1-1-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-1-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-3",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-1-4",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-2-1",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-2-2",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-3",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-1-4",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-3",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-4",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-4-1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-4-2",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-5",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.376471, 0.384314, 0.4, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max 12 Regular-6",
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Max For Live",
                                                "default": {
                                                    "patchlinecolor": [ 0.239216, 0.254902, 0.278431, 0.631373 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Yrtsy1",
                                                "default": {
                                                    "accentcolor": [ 0.514471, 0.520931, 0.124564, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Yrtsy1.1",
                                                "default": {
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "autogradient": 0.0,
                                                        "color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "color1": [ 0.514471, 0.520931, 0.124564, 1.0 ],
                                                        "color2": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                        "proportion": 0.39,
                                                        "type": "gradient"
                                                    }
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
                                                "name": "newobjGreen-1",
                                                "default": {
                                                    "accentcolor": [ 0.0, 0.533333, 0.168627, 1.0 ]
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
                                                "name": "numberGold-1",
                                                "default": {
                                                    "accentcolor": [ 0.764706, 0.592157, 0.101961, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "stb001",
                                                "default": {
                                                    "fontface": [ 1 ],
                                                    "fontname": [ "Arial Bold" ],
                                                    "fontsize": [ 10.0 ]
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
                                            }
                                        ],
                                        "toolbaradditions": [ "transport", "audiosolo", "audiomute" ],
                                        "toolbarexclusions": [ "audiopowerctrl", "browsebeap", "browsevizzie", "lessonbrowser" ],
                                        "bgcolor": [ 0.94902, 0.94902, 0.94902, 1.0 ],
                                        "editing_bgcolor": [ 0.94902, 0.94902, 0.94902, 1.0 ]
                                    },
                                    "patching_rect": [ 125.0, 742.0, 159.0, 22.0 ],
                                    "text": "gen~ @t zdf_svf_audio_rate"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-59",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 511.0, 414.0, 39.0, 22.0 ],
                                    "text": "mtof~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-34",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 490.22222222222223, 132.5, 105.0, 22.0 ],
                                    "text": "zmap 25. 40. 0. 1."
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 13.0,
                                    "id": "obj-26",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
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
                                        "rect": [ 59.0, 106.0, 178.0, 186.0 ],
                                        "gridonopen": 2,
                                        "gridsize": [ 10.0, 10.0 ],
                                        "gridsnaponopen": 2,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-55",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 10.0, 94.0, 154.0, 22.0 ],
                                                    "text": "expr pow($f1\\,0.5) / ($f1 -1.)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-52",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 10.0, 60.0, 113.0, 22.0 ],
                                                    "text": "expr pow(2\\,($f1/6.))"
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 10.0, 10.0, 30.0, 30.0 ]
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
                                                    "patching_rect": [ 10.0, 130.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-52", 0 ],
                                                    "source": [ "obj-11", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-55", 0 ],
                                                    "source": [ "obj-52", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-12", 0 ],
                                                    "source": [ "obj-55", 0 ]
                                                }
                                            }
                                        ],
                                        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
                                    },
                                    "patching_rect": [ 228.0, 132.0, 117.0, 23.0 ],
                                    "text": "p \"semitones -> Q\""
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-20",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 172.0, 132.0, 32.0, 22.0 ],
                                    "text": "mtof"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 10,
                                    "outlettype": [ "", "", "", "", "", "", "", "", "", "" ],
                                    "patching_rect": [ 172.0, 85.0, 377.0, 22.0 ],
                                    "text": "unjoin 9"
                                }
                            },
                            {
                                "box": {
                                    "comment": "audio in",
                                    "id": "obj-2",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 40.0, 30.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "spectral shape features",
                                    "id": "obj-5",
                                    "index": 2,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "list" ],
                                    "patching_rect": [ 172.0, 30.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "audio out",
                                    "id": "obj-6",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 448.0, 790.0, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-31", 0 ],
                                    "midpoints": [ 49.5, 494.6097412109375, 134.5, 494.6097412109375 ],
                                    "order": 1,
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-35", 0 ],
                                    "midpoints": [ 49.5, 400.765625, 226.5, 400.765625 ],
                                    "order": 0,
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-86", 0 ],
                                    "source": [ "obj-100", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-70", 0 ],
                                    "source": [ "obj-107", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-31", 0 ],
                                    "source": [ "obj-115", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-31", 0 ],
                                    "midpoints": [ 226.5, 494.703125, 134.5, 494.703125 ],
                                    "source": [ "obj-116", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-44", 0 ],
                                    "midpoints": [ 134.5, 774.03125, 430.6556701660156, 774.03125, 430.6556701660156, 450.21875, 457.5, 450.21875 ],
                                    "source": [ "obj-120", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-115", 1 ],
                                    "source": [ "obj-122", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "order": 1,
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-115", 0 ],
                                    "hidden": 1,
                                    "order": 0,
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-69", 0 ],
                                    "midpoints": [ 181.5, 242.07568359375, 112.5, 242.07568359375 ],
                                    "order": 1,
                                    "source": [ "obj-20", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-76", 0 ],
                                    "order": 0,
                                    "source": [ "obj-20", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-107", 0 ],
                                    "source": [ "obj-26", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-100", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-3", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-20", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-26", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-3", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-34", 0 ],
                                    "source": [ "obj-3", 8 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-79", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-3", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-84", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-3", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-95", 0 ],
                                    "hidden": 1,
                                    "source": [ "obj-3", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-120", 0 ],
                                    "source": [ "obj-31", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-67", 0 ],
                                    "source": [ "obj-34", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-116", 0 ],
                                    "source": [ "obj-35", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-61", 0 ],
                                    "source": [ "obj-40", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-49", 0 ],
                                    "source": [ "obj-44", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 0 ],
                                    "source": [ "obj-49", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-44", 1 ],
                                    "source": [ "obj-59", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-91", 0 ],
                                    "source": [ "obj-61", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-116", 1 ],
                                    "hidden": 1,
                                    "order": 0,
                                    "source": [ "obj-67", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-122", 0 ],
                                    "hidden": 1,
                                    "order": 1,
                                    "source": [ "obj-67", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 1 ],
                                    "source": [ "obj-68", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-68", 0 ],
                                    "source": [ "obj-69", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-71", 0 ],
                                    "source": [ "obj-70", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 3 ],
                                    "source": [ "obj-71", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-69", 1 ],
                                    "midpoints": [ 275.5, 259.859375, 150.5, 259.859375 ],
                                    "order": 1,
                                    "source": [ "obj-72", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-70", 1 ],
                                    "order": 0,
                                    "source": [ "obj-72", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-74", 0 ],
                                    "source": [ "obj-73", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-120", 2 ],
                                    "midpoints": [ 308.5, 729.546875, 227.83333333333331, 729.546875 ],
                                    "source": [ "obj-74", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-73", 1 ],
                                    "order": 0,
                                    "source": [ "obj-75", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-76", 1 ],
                                    "midpoints": [ 346.5, 635.609375, 219.5, 635.609375 ],
                                    "order": 1,
                                    "source": [ "obj-75", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-77", 0 ],
                                    "source": [ "obj-76", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-120", 1 ],
                                    "source": [ "obj-77", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-80", 0 ],
                                    "source": [ "obj-79", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-59", 0 ],
                                    "source": [ "obj-80", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-79", 1 ],
                                    "source": [ "obj-81", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-94", 0 ],
                                    "source": [ "obj-84", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-73", 0 ],
                                    "source": [ "obj-86", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-88", 0 ],
                                    "source": [ "obj-87", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-90", 0 ],
                                    "source": [ "obj-88", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-49", 1 ],
                                    "source": [ "obj-90", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-92", 0 ],
                                    "source": [ "obj-91", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-49", 2 ],
                                    "midpoints": [ 657.5, 729.71875, 587.5, 729.71875 ],
                                    "source": [ "obj-92", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-87", 1 ],
                                    "midpoints": [ 777.5, 588.71875, 560.5, 588.71875 ],
                                    "order": 1,
                                    "source": [ "obj-93", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-91", 1 ],
                                    "order": 0,
                                    "source": [ "obj-93", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-87", 0 ],
                                    "source": [ "obj-94", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-40", 0 ],
                                    "source": [ "obj-95", 0 ]
                                }
                            }
                        ],
                        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
                    },
                    "patching_rect": [ 30.0, 345.0, 76.0, 22.0 ],
                    "text": "p filter"
                }
            },
            {
                "box": {
                    "id": "obj-28",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 91.0, 167.0, 40.0, 22.0 ],
                    "text": "* 0.01"
                }
            },
            {
                "box": {
                    "id": "obj-62",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 447.0, 211.0, 55.0, 22.0 ],
                    "text": "zl slice 1"
                }
            },
            {
                "box": {
                    "id": "obj-41",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 378.0, 167.0, 87.50000000000068, 22.0 ],
                    "text": "route list"
                }
            },
            {
                "box": {
                    "id": "obj-22",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 447.0, 256.0, 86.0, 22.0 ],
                    "text": "prepend buffer"
                }
            },
            {
                "box": {
                    "id": "obj-40",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "list" ],
                    "patching_rect": [ 447.0, 300.0, 72.0, 22.0 ],
                    "text": "fluid.buf2list"
                }
            },
            {
                "box": {
                    "id": "obj-19",
                    "linecount": 5,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 439.0, 26.0, 310.0, 74.0 ],
                    "text": "Take output from any of the spectral shape analysis objects and use it to control a cascade of filters.\n\n@gain = gain multiplier for input signal (in %)\n@ramptime = smoothing applied to filter changes (in ms)"
                }
            },
            {
                "box": {
                    "id": "obj-14",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "bang" ],
                    "patching_rect": [ 91.0, 255.0, 54.0, 22.0 ],
                    "text": "line~ 0.8"
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 91.0, 211.0, 57.0, 22.0 ],
                    "text": "pack f 20"
                }
            },
            {
                "box": {
                    "color": [ 1.0, 0.0, 0.0, 1.0 ],
                    "id": "obj-6",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 214.0, 78.0, 209.0, 22.0 ],
                    "text": "patcherargs @gain 80 @ramptime 20"
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "maxclass": "newobj",
                    "numinlets": 5,
                    "numoutlets": 5,
                    "outlettype": [ "", "", "", "", "" ],
                    "patching_rect": [ 91.0, 123.0, 306.0, 22.0 ],
                    "text": "route gain ramptime sigcheck done"
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 30.0, 300.0, 80.0, 22.0 ],
                    "text": "*~"
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 30.0, 255.0, 47.0, 22.0 ],
                    "text": "t signal"
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 30.0, 78.0, 80.0, 22.0 ],
                    "text": "route signal"
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 64.0, 394.0, 58.0, 20.0 ],
                    "text": "audio out"
                }
            },
            {
                "box": {
                    "comment": "audio out",
                    "id": "obj-5",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 389.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 69.0, 31.0, 51.0, 20.0 ],
                    "text": "audio in"
                }
            },
            {
                "box": {
                    "comment": "audio in",
                    "id": "obj-1",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 30.0, 26.0, 30.0, 30.0 ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-8", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-166", 0 ],
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-28", 0 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-41", 0 ],
                    "source": [ "obj-11", 4 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-96", 0 ],
                    "source": [ "obj-11", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-13", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 1 ],
                    "source": [ "obj-14", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "source": [ "obj-166", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-40", 0 ],
                    "source": [ "obj-22", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-13", 0 ],
                    "source": [ "obj-28", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-166", 1 ],
                    "source": [ "obj-40", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-166", 1 ],
                    "source": [ "obj-41", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-62", 0 ],
                    "source": [ "obj-41", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "midpoints": [ 413.5, 111.0, 100.5, 111.0 ],
                    "source": [ "obj-6", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-22", 0 ],
                    "source": [ "obj-62", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "source": [ "obj-8", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "source": [ "obj-9", 0 ]
                }
            }
        ],
        "autosave": 0,
        "toolbaradditions": [ "Data Knot", "data_knot", "dataknot" ]
    }
}