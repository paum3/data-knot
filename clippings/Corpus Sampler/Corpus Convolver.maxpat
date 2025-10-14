{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 9,
			"minor" : 0,
			"revision" : 5,
			"architecture" : "x64",
			"modernui" : 1
		}
,
		"classnamespace" : "box",
		"rect" : [ 59.0, 106.0, 640.0, 480.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "545 x 348, containing 7 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-16",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 235.0, 116.0, 63.0, 22.0 ],
					"text" : "lockout $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-15",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 235.0, 54.0, 47.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_exponent" : 3.0,
							"parameter_initial" : [ 30.000000000000011 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[16]",
							"parameter_mmax" : 1000.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "lockout",
							"parameter_type" : 0,
							"parameter_unitstyle" : 2
						}

					}
,
					"varname" : "live.dial[3]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-13",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 148.0, 54.0, 47.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 50 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[13]",
							"parameter_mmax" : 100.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "sensitivity",
							"parameter_type" : 0,
							"parameter_unitstyle" : 5
						}

					}
,
					"varname" : "live.dial[4]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-30",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 148.0, 116.0, 77.0, 22.0 ],
					"text" : "sensitivity $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-56",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 306.0, 76.0, 24.0, 24.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "toggle[1]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_shortname" : "toggle",
							"parameter_type" : 2
						}

					}
,
					"varname" : "toggle"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-57",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 306.0, 116.0, 57.0, 22.0 ],
					"text" : "active $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-7",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 106.0, 116.0, 33.0, 22.0 ],
					"text" : "read"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-95",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 5,
					"outlettype" : [ "signal", "signal", "", "signal", "signal" ],
					"patching_rect" : [ 69.0, 158.0, 143.0, 22.0 ],
					"text" : "dk.corpusconvolver~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-99",
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 69.0, 200.0, 45.0, 45.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-102",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.plotter.maxpat",
					"numinlets" : 1,
					"numoutlets" : 2,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 131.0, 200.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-30", 0 ],
					"source" : [ "obj-13", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-16", 0 ],
					"source" : [ "obj-15", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-95", 0 ],
					"midpoints" : [ 244.5, 148.0, 78.5, 148.0 ],
					"source" : [ "obj-16", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-95", 0 ],
					"midpoints" : [ 157.5, 148.0, 78.5, 148.0 ],
					"source" : [ "obj-30", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-57", 0 ],
					"source" : [ "obj-56", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-95", 0 ],
					"midpoints" : [ 315.5, 148.0, 78.5, 148.0 ],
					"source" : [ "obj-57", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-95", 0 ],
					"midpoints" : [ 115.5, 148.0, 78.5, 148.0 ],
					"source" : [ "obj-7", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-102", 0 ],
					"source" : [ "obj-95", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-99", 1 ],
					"source" : [ "obj-95", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-99", 0 ],
					"source" : [ "obj-95", 0 ]
				}

			}
 ],
		"originid" : "pat-15167",
		"parameters" : 		{
			"obj-102::obj-77::obj-255" : [ "number[4]", "number[1]", 0 ],
			"obj-13" : [ "live.dial[13]", "sensitivity", 0 ],
			"obj-15" : [ "live.dial[16]", "lockout", 0 ],
			"obj-56" : [ "toggle[1]", "toggle", 0 ],
			"parameterbanks" : 			{
				"0" : 				{
					"index" : 0,
					"name" : "",
					"parameters" : [ "-", "-", "-", "-", "-", "-", "-", "-" ]
				}

			}
,
			"inherited_shortname" : 1
		}
,
		"snippetinfo" : 		{
			"name" : "SP - Corpus Sampler",
			"objects" : "jpatcher, ezdac~, message, toggle, live.dial",
			"tags" : "audio, m4l",
			"description" : "545 x 348, containing 7 objects",
			"image" : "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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "data_knot", "Data Knot" ]
	}

}
