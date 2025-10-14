{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 9,
			"minor" : 0,
			"revision" : 2,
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
					"id" : "obj-3",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 84.0, 25.0, 63.0, 22.0 ],
					"text" : "readfolder"
				}

			}
, 			{
				"box" : 				{
					"activeslidercolor" : [ 0.9, 0.65, 0.05, 1.0 ],
					"appearance" : 2,
					"fontname" : "Arial",
					"fontsize" : 12.0,
					"id" : "obj-7",
					"ignoreclick" : 1,
					"maxclass" : "live.numbox",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 30.0, 111.0, 240.0, 17.0 ],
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
					"id" : "obj-13",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 30.0, 25.0, 33.0, 22.0 ],
					"text" : "read"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-2",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "int", "" ],
					"patching_rect" : [ 30.0, 68.0, 261.0, 22.0 ],
					"text" : "dk.concatcreate",
					"varname" : "dk.concatcreate"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-10",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 356.0, 25.0, 34.0, 22.0 ],
					"text" : "write"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-42",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 272.0, 111.0, 72.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}

				}

			}
, 			{
				"box" : 				{
					"id" : "obj-31",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 307.0, 25.0, 35.0, 22.0 ],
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
					"patching_rect" : [ 263.0, 25.0, 32.0, 22.0 ],
					"text" : "print"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-2", 0 ],
					"midpoints" : [ 365.5, 57.0, 39.5, 57.0 ],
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
					"destination" : [ "obj-42", 0 ],
					"source" : [ "obj-2", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-7", 0 ],
					"source" : [ "obj-2", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-2", 0 ],
					"midpoints" : [ 272.5, 57.0, 39.5, 57.0 ],
					"source" : [ "obj-29", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-2", 0 ],
					"midpoints" : [ 93.5, 57.0, 39.5, 57.0 ],
					"source" : [ "obj-3", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-2", 0 ],
					"midpoints" : [ 316.5, 57.0, 39.5, 57.0 ],
					"source" : [ "obj-31", 0 ]
				}

			}
 ],
		"originid" : "pat-251467",
		"parameters" : 		{
			"obj-2::obj-29::obj-69" : [ "live.text[3]", "live.text", 0 ],
			"obj-2::obj-29::obj-70" : [ "live.text[2]", "live.text", 0 ],
			"obj-7" : [ "live.numbox", "live.numbox", 0 ],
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
		"tags" : "",
		"snippetinfo" : 		{
			"name" : "corpus create",
			"objects" : "message, comment, jpatcher, live.numbox",
			"tags" : "",
			"description" : "363 x 365, containing 8 objects",
			"image" : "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"
		}
,
		"autosave" : 0
	}

}
