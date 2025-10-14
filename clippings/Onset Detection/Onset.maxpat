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
		"rect" : [ 134.0, 178.0, 1352.0, 963.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "370 x 254, containing 13 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-10",
					"maxclass" : "live.scope~",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 244.0, 182.0, 100.0, 100.0 ],
					"range" : [ -0.1, 1.1 ],
					"samples" : 88200.0
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-13",
					"maxclass" : "live.scope~",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 138.0, 182.0, 100.0, 100.0 ],
					"range" : [ -0.1, 1.1 ],
					"samples" : 88200.0
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-33",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "bang", "signal", "signal" ],
					"patching_rect" : [ 32.0, 142.0, 231.0, 22.0 ],
					"text" : "dk.onset~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-35",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 155.0, 95.0, 63.0, 22.0 ],
					"text" : "lockout $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-36",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 71.0, 95.0, 77.0, 22.0 ],
					"text" : "sensitivity $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-38",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 155.0, 27.0, 47.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_exponent" : 3.0,
							"parameter_initial" : [ 30.000000000000011 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[12]",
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
					"id" : "obj-39",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 71.0, 27.0, 47.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 50.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[17]",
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
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-10", 0 ],
					"source" : [ "obj-33", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-13", 0 ],
					"source" : [ "obj-33", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-33", 0 ],
					"midpoints" : [ 164.5, 129.5, 41.5, 129.5 ],
					"source" : [ "obj-35", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-33", 0 ],
					"midpoints" : [ 80.5, 129.5, 41.5, 129.5 ],
					"source" : [ "obj-36", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-35", 0 ],
					"source" : [ "obj-38", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-36", 0 ],
					"source" : [ "obj-39", 0 ]
				}

			}
 ],
		"originid" : "pat-169",
		"parameters" : 		{
			"obj-38" : [ "live.dial[12]", "lockout", 0 ],
			"obj-39" : [ "live.dial[17]", "sensitivity", 0 ],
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
			"name" : "SP - Onset",
			"objects" : "live.dial, message, jpatcher, live.scope~",
			"tags" : "audio, m4l",
			"description" : "370 x 254, containing 13 objects",
			"image" : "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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "data_knot", "Data Knot" ]
	}

}
