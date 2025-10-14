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
		"description" : "335 x 436, containing 16 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-3",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 170.0, 78.0, 63.0, 22.0 ],
					"text" : "lockout $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-5",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 170.0, 16.0, 47.0, 48.0 ],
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
					"id" : "obj-8",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 83.0, 16.0, 47.0, 48.0 ],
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
					"id" : "obj-14",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 83.0, 78.0, 77.0, 22.0 ],
					"text" : "sensitivity $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-4",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 449.0, 123.0, 35.0, 22.0 ],
					"text" : "clear"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-27",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 255.0, 123.0, 49.0, 22.0 ],
					"text" : "train $1"
				}

			}
, 			{
				"box" : 				{
					"activebgcolor" : [ 0.188235294117647, 0.188235294117647, 0.188235294117647, 1.0 ],
					"activebgoncolor" : [ 1.0, 0.349019607843137, 0.372549019607843, 1.0 ],
					"id" : "obj-44",
					"maxclass" : "live.text",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 255.0, 90.0, 53.0, 22.0 ],
					"saved_attribute_attributes" : 					{
						"activebgcolor" : 						{
							"expression" : ""
						}
,
						"activebgoncolor" : 						{
							"expression" : "themecolor.live_record"
						}
,
						"valueof" : 						{
							"parameter_enum" : [ "val1", "val2" ],
							"parameter_linknames" : 1,
							"parameter_longname" : "learn[3]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_shortname" : "learn",
							"parameter_type" : 2
						}

					}
,
					"text" : "train...",
					"texton" : "train...",
					"varname" : "learn[3]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-1",
					"maxclass" : "number",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 295.833333333333258, 211.0, 50.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-2",
					"maxclass" : "number",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 495.0, 90.0, 50.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-6",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 360.0, 123.0, 35.0, 22.0 ],
					"text" : "reset"
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-7",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.plotter.maxpat",
					"numinlets" : 1,
					"numoutlets" : 2,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 49.833333333333258, 211.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-9",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 315.0, 123.0, 34.0, 22.0 ],
					"text" : "write"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-11",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 406.0, 123.0, 32.0, 22.0 ],
					"text" : "print"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-12",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 495.0, 123.0, 67.0, 22.0 ],
					"text" : "clusters $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-19",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "clear", "int", "float" ],
					"patching_rect" : [ 49.833333333333258, 167.0, 262.0, 22.0 ],
					"text" : "dk.clustercreate"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-20",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 4,
					"outlettype" : [ "list", "", "signal", "signal" ],
					"patching_rect" : [ 31.5, 123.0, 74.0, 22.0 ],
					"text" : "dk.mfcc~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-23",
					"maxclass" : "button",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 10.0, 166.0, 24.0, 24.0 ]
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 0 ],
					"midpoints" : [ 415.5, 155.5, 59.333333333333258, 155.5 ],
					"source" : [ "obj-11", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 0 ],
					"midpoints" : [ 504.5, 155.5, 59.333333333333258, 155.5 ],
					"source" : [ "obj-12", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 92.5, 111.5, 41.0, 111.5 ],
					"source" : [ "obj-14", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"midpoints" : [ 180.833333333333258, 199.5, 305.333333333333258, 199.5 ],
					"source" : [ "obj-19", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-7", 0 ],
					"source" : [ "obj-19", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-12", 0 ],
					"source" : [ "obj-2", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 0 ],
					"order" : 0,
					"source" : [ "obj-20", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-23", 0 ],
					"order" : 1,
					"source" : [ "obj-20", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 0 ],
					"midpoints" : [ 264.5, 155.5, 59.333333333333258, 155.5 ],
					"source" : [ "obj-27", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 179.5, 111.5, 41.0, 111.5 ],
					"source" : [ "obj-3", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 0 ],
					"midpoints" : [ 458.5, 156.0, 59.333333333333258, 156.0 ],
					"source" : [ "obj-4", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-27", 0 ],
					"source" : [ "obj-44", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-3", 0 ],
					"source" : [ "obj-5", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 0 ],
					"midpoints" : [ 369.5, 155.5, 59.333333333333258, 155.5 ],
					"source" : [ "obj-6", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-14", 0 ],
					"source" : [ "obj-8", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 0 ],
					"midpoints" : [ 324.5, 155.5, 59.333333333333258, 155.5 ],
					"source" : [ "obj-9", 0 ]
				}

			}
 ],
		"originid" : "pat-44068",
		"parameters" : 		{
			"obj-44" : [ "learn[3]", "learn", 0 ],
			"obj-5" : [ "live.dial[16]", "lockout", 0 ],
			"obj-8" : [ "live.dial[13]", "sensitivity", 0 ],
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
			"name" : "cluster create",
			"objects" : "button, jpatcher, message, number, live.text, live.dial",
			"tags" : "audio, m4l",
			"description" : "335 x 436, containing 16 objects",
			"image" : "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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
	}

}
