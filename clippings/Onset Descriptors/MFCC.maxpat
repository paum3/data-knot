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
		"description" : "349 x 268, containing 13 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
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
					"name" : "dk.descriptordisplay.maxpat",
					"numinlets" : 1,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 42.0, 195.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-16",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 174.0, 107.666666666666671, 63.0, 22.0 ],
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
					"patching_rect" : [ 174.0, 38.0, 47.0, 48.0 ],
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
					"patching_rect" : [ 87.0, 38.0, 47.0, 48.0 ],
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
					"patching_rect" : [ 87.0, 107.666666666666671, 77.0, 22.0 ],
					"text" : "sensitivity $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-29",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 4,
					"outlettype" : [ "list", "", "signal", "signal" ],
					"patching_rect" : [ 42.0, 151.333333333333343, 57.0, 22.0 ],
					"text" : "dk.mfcc~"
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
					"destination" : [ "obj-29", 0 ],
					"midpoints" : [ 183.5, 140.5, 51.5, 140.5 ],
					"source" : [ "obj-16", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"source" : [ "obj-29", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-29", 0 ],
					"midpoints" : [ 96.5, 140.5, 51.5, 140.5 ],
					"source" : [ "obj-30", 0 ]
				}

			}
 ],
		"originid" : "pat-30455",
		"parameters" : 		{
			"obj-13" : [ "live.dial[13]", "sensitivity", 0 ],
			"obj-15" : [ "live.dial[16]", "lockout", 0 ],
			"obj-1::obj-61" : [ "live.numbox[4]", "live.numbox", 0 ],
			"obj-1::obj-64" : [ "live.numbox[5]", "live.numbox", 0 ],
			"obj-1::obj-67" : [ "live.numbox[6]", "live.numbox", 0 ],
			"obj-1::obj-68" : [ "live.numbox[7]", "live.numbox", 0 ],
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
			"name" : "SP - Onset Descriptors",
			"objects" : "jpatcher, message, live.dial",
			"tags" : "audio, m4l",
			"description" : "349 x 268, containing 13 objects",
			"image" : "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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
