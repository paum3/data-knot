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
					"id" : "obj-5",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 239.0, 95.0, 58.0, 22.0 ],
					"text" : "metric $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-8",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 239.0, 59.0, 131.0, 15.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_enum" : [ "Energy", "High Frequency Content", "Spectral Flux", "Modified Kullback-Leibler", "Itakura-Saito", "Cosine", "Phase Deviation", "Weighted Phase Deviation", "Complex Domain", "Rectified Complex Domain" ],
							"parameter_initial" : [ 0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.menu",
							"parameter_mmax" : 9,
							"parameter_modmode" : 0,
							"parameter_shortname" : "live.menu",
							"parameter_type" : 2
						}

					}
,
					"varname" : "live.menu"
				}

			}
, 			{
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
					"text" : "dk.spectralonset~"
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
, 			{
				"patchline" : 				{
					"destination" : [ "obj-33", 0 ],
					"midpoints" : [ 248.5, 129.5, 41.5, 129.5 ],
					"source" : [ "obj-5", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-5", 0 ],
					"source" : [ "obj-8", 0 ]
				}

			}
 ],
		"originid" : "pat-169",
		"parameters" : 		{
			"obj-38" : [ "live.dial[12]", "lockout", 0 ],
			"obj-39" : [ "live.dial[17]", "sensitivity", 0 ],
			"obj-8" : [ "live.menu", "live.menu", 0 ],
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
			"objects" : "live.dial, message, jpatcher, live.scope~, live.menu",
			"tags" : "audio, m4l",
			"description" : "370 x 254, containing 13 objects",
			"image" : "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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "data_knot", "Data Knot" ]
	}

}
