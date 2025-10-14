{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 9,
			"minor" : 0,
			"revision" : 4,
			"architecture" : "x64",
			"modernui" : 1
		}
,
		"classnamespace" : "box",
		"rect" : [ 59.0, 106.0, 640.0, 480.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "363 x 365, containing 8 objects",
		"boxes" : [ 			{
				"box" : 				{
					"fontname" : "Arial",
					"fontsize" : 13.0,
					"id" : "obj-24",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 286.0, 210.0, 55.0, 21.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "duration"
				}

			}
, 			{
				"box" : 				{
					"activeslidercolor" : [ 0.9, 0.65, 0.05, 1.0 ],
					"appearance" : 2,
					"fontname" : "Arial",
					"fontsize" : 12.0,
					"id" : "obj-39",
					"ignoreclick" : 1,
					"maxclass" : "live.numbox",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 286.0, 110.0, 240.0, 17.0 ],
					"saved_attribute_attributes" : 					{
						"activeslidercolor" : 						{
							"expression" : "themecolor.live_control_selection"
						}
,
						"valueof" : 						{
							"parameter_longname" : "live.numbox",
							"parameter_mmax" : 100.0,
							"parameter_modmode" : 0,
							"parameter_osc_name" : "<default>",
							"parameter_shortname" : "live.numbox",
							"parameter_type" : 0,
							"parameter_unitstyle" : 5
						}

					}
,
					"varname" : "live.numbox"
				}

			}
, 			{
				"box" : 				{
					"fontname" : "Arial",
					"fontsize" : 13.0,
					"id" : "obj-40",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 286.0, 132.0, 110.0, 21.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "analysis progress"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-15",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 121.0, 24.0, 33.0, 22.0 ],
					"text" : "read"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-13",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 31.0, 24.0, 63.0, 22.0 ],
					"text" : "readfolder"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-2",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 5,
					"outlettype" : [ "clear", "clear", "int", "int", "set" ],
					"patching_rect" : [ 31.0, 67.0, 274.0, 22.0 ],
					"text" : "dk.corpuscreate"
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-11",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.plotter.maxpat",
					"numinlets" : 1,
					"numoutlets" : 2,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 31.0, 110.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-10",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 292.0, 24.0, 34.0, 22.0 ],
					"text" : "write"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-42",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 286.0, 188.0, 72.0, 20.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-31",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 243.0, 24.0, 35.0, 22.0 ],
					"text" : "clear"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-29",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 199.0, 24.0, 32.0, 22.0 ],
					"text" : "print"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-2", 0 ],
					"midpoints" : [ 301.5, 55.5, 40.5, 55.5 ],
					"source" : [ "obj-10", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-2", 0 ],
					"source" : [ "obj-13", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-2", 0 ],
					"midpoints" : [ 130.5, 55.5, 40.5, 55.5 ],
					"source" : [ "obj-15", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-11", 0 ],
					"source" : [ "obj-2", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-39", 0 ],
					"hidden" : 1,
					"midpoints" : [ 168.0, 98.90625, 295.5, 98.90625 ],
					"source" : [ "obj-2", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-42", 0 ],
					"hidden" : 1,
					"source" : [ "obj-2", 4 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-2", 0 ],
					"midpoints" : [ 208.5, 55.5, 40.5, 55.5 ],
					"source" : [ "obj-29", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-2", 0 ],
					"midpoints" : [ 252.5, 55.5, 40.5, 55.5 ],
					"source" : [ "obj-31", 0 ]
				}

			}
 ],
		"originid" : "pat-98923",
		"parameters" : 		{
			"obj-11::obj-77::obj-255" : [ "number[4]", "number[1]", 0 ],
			"obj-2::obj-22::obj-80::obj-26::obj-17::obj-69" : [ "live.text", "live.text", 0 ],
			"obj-2::obj-22::obj-80::obj-26::obj-17::obj-70" : [ "live.text[1]", "live.text", 0 ],
			"obj-2::obj-32::obj-80::obj-26::obj-17::obj-69" : [ "live.text[2]", "live.text", 0 ],
			"obj-2::obj-32::obj-80::obj-26::obj-17::obj-70" : [ "live.text[3]", "live.text", 0 ],
			"obj-39" : [ "live.numbox", "live.numbox", 0 ],
			"parameterbanks" : 			{
				"0" : 				{
					"index" : 0,
					"name" : "",
					"parameters" : [ "-", "-", "-", "-", "-", "-", "-", "-" ]
				}

			}
,
			"parameter_overrides" : 			{
				"obj-2::obj-32::obj-80::obj-26::obj-17::obj-69" : 				{
					"parameter_longname" : "live.text[2]"
				}
,
				"obj-2::obj-32::obj-80::obj-26::obj-17::obj-70" : 				{
					"parameter_longname" : "live.text[3]"
				}

			}
,
			"inherited_shortname" : 1
		}
,
		"tags" : "",
		"snippetinfo" : 		{
			"name" : "corpus create",
			"objects" : "message, comment, jpatcher, live.numbox",
			"tags" : "",
			"description" : "363 x 365, containing 8 objects",
			"image" : "iVBORw0KGgoAAAANSUhEUgAAAgMAAAFVCAYAAABy5OwgAAAABHNCSVQICAgIfAhkiAAAIABJREFUeJzt3Xl4VOX9///nTGYmmUnIHggkAZJAEMKOIFtRlApqtQWpiksRl49ba2tt9eentbXWal1aa2v1q20V64JLC2prFRVFiwjKKiFhSYAskED2yT7r7498MhKSQBKyn9fjurhIZs7yvu8zk3md+yxjmjt3rh8RERExLHNvFyAiIiK9S2FARETE4BQGREREDE5hQERExOAUBkRERAxOYUBERMTgFAZEREQMTmFARETE4BQGREREDM7S0Rnq6+txuVz4fL7uqKdPMJvN2Gw2QkJCeq2GnuznvtDertJT/dZVfdYb76eu3t493YaB9HoV6Ss6FAaqqqrwer3dVUuf4fP5qK+vx+12M2jQoB5ff0/3c2+3t6v0ZL91RZ/11vupK7d3b7RhoLxeRfqSdh8mqK+vN0QQOJ7X66W+vr5H19mb/dwb7e0qvdVvne2zvvB+Ot3t3dtt6M+vV5G+pt1hwOVydWcdfVZPt7u3+7m3199ZvVl3Z9bdV/r5dOroC23oCzWIDATtDgMD+RyBk+npdvd2P/f2+jurN+vuzLr7Sj+fTh19oQ19oQaRgaDPX01gtVoxmUy9XYaIiMiA1afCgMPh4LXXXmPq1KkA3HPPPbz99tusXLmyzXnOOeccXnrppVafu/vuu/mf//mf7ii1Xzuxn43ujjvu4Mc//vFJp7FYLCxbtoy4uLgeqqrRyV7f/Z3FYuG1115j+vTpvda/ItKoT4UBs9lMVFQUVquV8PBw5s+fz7vvvstDDz3U5jwhISHExMS0+lx0dDSRkZHdVW6/dXw/Cxw8eJCsrKyTTpOYmMiKFSsIDw/voaoanez13d95vV42bdqE0+nstf4VkUYdvs9Ak1mzZrF8+XJ8Ph92u53HHnuMc889lxkzZmAymdi0aRN/+ctfaGhoID4+nu9///skJycTHBxMbm4ujz76KEVFRaSnp7NixQqSkpLIy8trLMpi4cknnwysZ+/evfh8Pm666SaSkpIoLy9nzZo1vPfee81qstvt/OhHP2LixIlUVlYSHx/Pxo0bARg5ciS33HILI0eOpKKigjfeeIMPP/ywRTsefPBB9u/f39lu6XLd2c8D2cyZM7nxxhs5duwYKSkpHDp0iL/85S9kZ2dz2223MWrUKOLj4zl8+DA5OTmYzWasVivPPvssGRkZjB8/nuDgYDZs2MBTTz3Fz372MwB+/etf88tf/rJbXiPnn38+l1xyCdHR0ezcuZPnnnuu2fMhISHceOONrW77OXPmcOWVVxIXF4fP5+Pzzz/niSee6NHX93PPPcfKlSv59NNPueiii1i6dCl33303x44d484776S6uhqLxRLo+yNHjhAdHc369ev5yU9+Anzdv263u9X3q4h0j06PDAwaNIiUlBQAcnJyOO+887jgggv45JNP2LhxIxdccAHnnXceADfccAPp6emsWrWK1atXM27cOBYvXozD4eDnP/850dHRvPnmmwwePBho3GNYvXo1AO+//z67du3i9ttvZ/DgwaxevZqqqip+/OMfM3ny5GY13XrrrcyaNYsPPviAkpISHA4H0Hjewf3338/QoUN54403qKio4M477yQ8PLxFO44cOdLZLukW3dnPA1lYWBhJSUnExsby2muvMWTIEO69914sFgtDhw4lPT2drKwsMjMziY+PJyYmBpPJREJCAgsXLuTjjz8mKyuL73znO5xxxhm8++67APz73/+mqKioy+tNT0/njjvuoKamhtdff50zzzyTFStWNJtmxYoVrW77kJAQfvrTn+JyufjrX/9KZmYmF110Eenp6T36+na73cycORNoDLEJCQlMnDgRq9XK2WefTVFRUbO+z8rKIiEhgYiIiGb9W1JS0ub7VUS6R6dHBpo8/PDD5Obm8vrrr5Obm8vHH38MwKhRo5g9ezb/+c9/2Lx5M+vWrSMrK4vRo0dTUVFBZGQko0aNIiYmhl/84hds2rSJvLw8fvnLX+L3+/nss8+49dZb2bp1K+Hh4aSlpXH//fezYcMG3nrrLf75z39y9tlns3fv3kAtM2fOZMOGDTz33HNYLBbWrFkDwNixY4mPj+e1115j+/btZGRk8Mc//jHwh+v4dvRV3dHPRvDkk0+yc+dOKisrufvuuxkxYgQAubm53H///QD86le/ajbPypUreeWVV4iOjuYb3/gGcXFxbNu2DYDNmzdTVVXV5XVOnz49UEttbS3FxcUkJCQ0m2b+/PmtbvsNGzbwyiuv8Nlnn2EymRg0aBBz585tdoisJ17fX3zxBQsWLMBsNjN+/HgAJk6cSFlZGSEhIWzevJnp06cH+t5qtXLZZZcBNOvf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"
		}
,
		"autosave" : 0
	}

}
