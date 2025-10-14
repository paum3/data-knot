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
		"rect" : [ 59.0, 106.0, 948.0, 969.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "894 x 907, containing 17 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-2",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 16.5, 77.946796398499259, 62.0, 22.0 ],
					"text" : "spread $1"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.555534164108179,
					"id" : "obj-3",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 16.5, 10.0, 41.0, 51.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 50 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[4]",
							"parameter_mmax" : 100.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "spread",
							"parameter_type" : 0,
							"parameter_unitstyle" : 5
						}

					}
,
					"varname" : "live.dial"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-20",
					"linecount" : 2,
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 224.0, 489.106285203001448, 69.0, 33.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "global parameters",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-19",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 155.5, 489.106285203001448, 62.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "aftertouch",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-18",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 16.5, 552.106285203001335, 75.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "note/velocity",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-17",
					"linecount" : 2,
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 76.0, 400.0, 51.0, 33.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "XY position",
					"textjustification" : 1
				}

			}
, 			{
				"box" : 				{
					"candicane2" : [ 0.29392, 0.41441, 0.71583, 1.0 ],
					"candicane3" : [ 0.44088, 0.62161, 0.07375, 1.0 ],
					"candicane4" : [ 0.7348, 0.03601, 0.78958, 1.0 ],
					"candycane" : 4,
					"id" : "obj-15",
					"ignoreclick" : 1,
					"maxclass" : "multislider",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 232.5, 370.106285203001448, 52.0, 117.0 ],
					"setminmax" : [ 0.0, 127.0 ],
					"setstyle" : 1,
					"size" : 4,
					"slidercolor" : [ 0.498, 0.5561, 0.7451, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"candicane2" : [ 0.29392, 0.41441, 0.71583, 1.0 ],
					"candicane3" : [ 0.44088, 0.62161, 0.07375, 1.0 ],
					"candicane4" : [ 0.7348, 0.03601, 0.78958, 1.0 ],
					"candycane" : 4,
					"id" : "obj-13",
					"ignoreclick" : 1,
					"maxclass" : "multislider",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 160.5, 370.106285203001448, 52.0, 117.0 ],
					"setminmax" : [ 0.0, 127.0 ],
					"setstyle" : 1,
					"size" : 4,
					"slidercolor" : [ 0.498, 0.5561, 0.7451, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-1",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 66.0, 370.106285203001448, 71.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-11",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 33.5, 528.106285203001448, 50.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-8",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.boppad.maxpat",
					"numinlets" : 1,
					"numoutlets" : 4,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "", "", "", "" ],
					"patching_rect" : [ 16.5, 122.439598203001424, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-8", 0 ],
					"source" : [ "obj-2", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-2", 0 ],
					"source" : [ "obj-3", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 1 ],
					"midpoints" : [ 98.0, 363.272941703001493, 127.5, 363.272941703001493 ],
					"source" : [ "obj-8", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-11", 1 ],
					"midpoints" : [ 26.0, 518.772941703001493, 74.0, 518.772941703001493 ],
					"source" : [ "obj-8", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-13", 0 ],
					"source" : [ "obj-8", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-15", 0 ],
					"source" : [ "obj-8", 3 ]
				}

			}
 ],
		"originid" : "pat-4676",
		"parameters" : 		{
			"obj-3" : [ "live.dial[4]", "spread", 0 ],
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
			"name" : "SP - BopPad",
			"objects" : "jpatcher, message, multislider, comment, live.dial",
			"tags" : "audio, m4l",
			"description" : "894 x 907, containing 17 objects",
			"image" : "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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
