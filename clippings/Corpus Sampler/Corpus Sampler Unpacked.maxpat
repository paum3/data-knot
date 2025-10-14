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
		"rect" : [ 59.0, 106.0, 725.0, 478.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "639 x 366, containing 9 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-16",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 171.0, 89.0, 63.0, 22.0 ],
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
					"patching_rect" : [ 171.0, 27.0, 47.0, 48.0 ],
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
					"patching_rect" : [ 84.0, 27.0, 47.0, 48.0 ],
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
					"patching_rect" : [ 84.0, 89.0, 77.0, 22.0 ],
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
					"patching_rect" : [ 283.0, 93.0, 24.0, 24.0 ],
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
					"patching_rect" : [ 283.0, 133.0, 57.0, 22.0 ],
					"text" : "active $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-98",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "signal" ],
					"patching_rect" : [ 31.0, 222.0, 100.0, 22.0 ],
					"text" : "dk.corpusplayer~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-6",
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 31.0, 266.0, 45.0, 45.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-104",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "clear" ],
					"patching_rect" : [ 31.0, 177.0, 176.0, 22.0 ],
					"text" : "dk.corpusmatch"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-4",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 3,
					"outlettype" : [ "", "signal", "signal" ],
					"patching_rect" : [ 31.0, 133.0, 111.0, 22.0 ],
					"text" : "dk.corpusanalysis~"
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-1",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.corpuslist.maxpat",
					"numinlets" : 1,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 435.0, 219.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-7",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 235.0, 133.0, 33.0, 22.0 ],
					"text" : "read"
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
					"patching_rect" : [ 188.0, 219.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"midpoints" : [ 119.0, 209.026027907108443, 444.5, 209.026027907108443 ],
					"order" : 1,
					"source" : [ "obj-104", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-102", 0 ],
					"order" : 0,
					"source" : [ "obj-104", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-98", 0 ],
					"source" : [ "obj-104", 0 ]
				}

			}
, 			{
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
					"destination" : [ "obj-4", 0 ],
					"midpoints" : [ 180.5, 122.0, 40.5, 122.0 ],
					"source" : [ "obj-16", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-4", 0 ],
					"midpoints" : [ 93.5, 122.0, 40.5, 122.0 ],
					"source" : [ "obj-30", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-104", 0 ],
					"source" : [ "obj-4", 0 ]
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
					"destination" : [ "obj-104", 0 ],
					"midpoints" : [ 292.5, 166.305205581421689, 40.5, 166.305205581421689 ],
					"source" : [ "obj-57", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-104", 0 ],
					"midpoints" : [ 244.5, 165.805205581421689, 40.5, 165.805205581421689 ],
					"source" : [ "obj-7", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-6", 1 ],
					"source" : [ "obj-98", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-6", 0 ],
					"source" : [ "obj-98", 0 ]
				}

			}
 ],
		"originid" : "pat-18653",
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
			"name" : "SP - Corpus Sampler Unpacked",
			"objects" : "jpatcher, message, ezdac~, toggle, live.dial",
			"tags" : "audio, m4l",
			"description" : "639 x 366, containing 9 objects",
			"image" : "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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "data_knot", "Data Knot" ]
	}

}
