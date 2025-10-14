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
		"rect" : [ 59.0, 106.0, 717.0, 480.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "419 x 253, containing 19 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-16",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 170.0, 92.0, 63.0, 22.0 ],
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
					"patching_rect" : [ 170.0, 25.0, 47.0, 48.0 ],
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
					"patching_rect" : [ 83.0, 25.0, 47.0, 48.0 ],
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
					"patching_rect" : [ 83.0, 92.0, 77.0, 22.0 ],
					"text" : "sensitivity $1"
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-18",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.descriptordisplay.maxpat",
					"numinlets" : 1,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 13.0, 217.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-95",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "bang", "signal", "signal" ],
					"patching_rect" : [ 13.0, 134.0, 61.0, 22.0 ],
					"text" : "dk.onset~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-104",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 13.0, 175.0, 57.0, 22.0 ],
					"text" : "dk.speed"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-18", 0 ],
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
					"destination" : [ "obj-95", 0 ],
					"midpoints" : [ 179.5, 124.0, 22.5, 124.0 ],
					"source" : [ "obj-16", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-95", 0 ],
					"midpoints" : [ 92.5, 124.0, 22.5, 124.0 ],
					"source" : [ "obj-30", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-104", 0 ],
					"source" : [ "obj-95", 0 ]
				}

			}
 ],
		"originid" : "pat-29965",
		"parameters" : 		{
			"obj-13" : [ "live.dial[13]", "sensitivity", 0 ],
			"obj-15" : [ "live.dial[16]", "lockout", 0 ],
			"obj-18::obj-61" : [ "live.numbox[4]", "live.numbox", 0 ],
			"obj-18::obj-64" : [ "live.numbox[5]", "live.numbox", 0 ],
			"obj-18::obj-67" : [ "live.numbox[6]", "live.numbox", 0 ],
			"obj-18::obj-68" : [ "live.numbox[7]", "live.numbox", 0 ],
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
			"name" : "SP - Speed",
			"objects" : "jpatcher, message, live.dial",
			"tags" : "audio, m4l",
			"description" : "419 x 253, containing 19 objects",
			"image" : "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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
