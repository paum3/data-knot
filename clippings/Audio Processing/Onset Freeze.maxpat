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
		"rect" : [ 59.0, 125.0, 1000.0, 780.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-11",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 584.0, 49.0, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-1",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 584.0, 100.0, 69.0, 22.0 ],
					"text" : "overdub $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-3",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 101.0, 100.0, 35.0, 22.0 ],
					"text" : "clear"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-205",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 663.0, 100.0, 59.0, 22.0 ],
					"text" : "freeze $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-206",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 663.0, 49.0, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-200",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 495.0, 37.0, 41.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 100 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[73]",
							"parameter_mmax" : 100.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "feedback",
							"parameter_type" : 0,
							"parameter_unitstyle" : 5
						}

					}
,
					"varname" : "live.dial[45]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-201",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 495.0, 100.0, 74.0, 22.0 ],
					"text" : "feedback $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-73",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 422.0, 100.0, 65.0, 22.0 ],
					"text" : "release $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-74",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 366.0, 100.0, 48.0, 22.0 ],
					"text" : "hold $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-78",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 301.0, 100.0, 57.0, 22.0 ],
					"text" : "attack $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-79",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 422.0, 37.0, 41.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_exponent" : 3.0,
							"parameter_initial" : [ 50 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[42]",
							"parameter_mmax" : 5000.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "release",
							"parameter_type" : 0,
							"parameter_unitstyle" : 2
						}

					}
,
					"varname" : "live.dial[7]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-80",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 366.0, 37.0, 41.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_exponent" : 2.0,
							"parameter_initial" : [ 50 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[45]",
							"parameter_mmax" : 500.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "hold",
							"parameter_type" : 0,
							"parameter_unitstyle" : 2
						}

					}
,
					"varname" : "live.dial[18]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-81",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 301.0, 37.0, 41.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_exponent" : 2.0,
							"parameter_initial" : [ 5 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[46]",
							"parameter_mmax" : 200.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "attack",
							"parameter_type" : 0,
							"parameter_unitstyle" : 2
						}

					}
,
					"varname" : "live.dial[19]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-62",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 230.0, 100.0, 63.0, 22.0 ],
					"text" : "lockout $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-67",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 230.0, 37.0, 47.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_exponent" : 3.0,
							"parameter_initial" : [ 60 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[43]",
							"parameter_mmax" : 1000.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "lockout",
							"parameter_type" : 0,
							"parameter_unitstyle" : 2
						}

					}
,
					"varname" : "live.dial[16]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-69",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 146.0, 37.0, 47.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 50 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[44]",
							"parameter_mmax" : 100.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "sensitivity",
							"parameter_type" : 0,
							"parameter_unitstyle" : 5
						}

					}
,
					"varname" : "live.dial[17]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-71",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 146.0, 100.0, 77.0, 22.0 ],
					"text" : "sensitivity $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-23",
					"local" : 1,
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 52.0, 189.0, 45.0, 45.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-26",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 5,
					"outlettype" : [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
					"patching_rect" : [ 52.0, 144.0, 282.0, 22.0 ],
					"text" : "dk.onsetfreeze~",
					"varname" : "dk.onsetfreeze~[1]"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-26", 0 ],
					"midpoints" : [ 593.5, 133.0, 61.5, 133.0 ],
					"source" : [ "obj-1", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"source" : [ "obj-11", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-201", 0 ],
					"source" : [ "obj-200", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-26", 0 ],
					"midpoints" : [ 504.5, 133.0, 61.5, 133.0 ],
					"source" : [ "obj-201", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-26", 0 ],
					"midpoints" : [ 672.5, 133.0, 61.5, 133.0 ],
					"source" : [ "obj-205", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-205", 0 ],
					"source" : [ "obj-206", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-23", 1 ],
					"source" : [ "obj-26", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-23", 0 ],
					"source" : [ "obj-26", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-26", 0 ],
					"midpoints" : [ 110.5, 133.0, 61.5, 133.0 ],
					"source" : [ "obj-3", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-26", 0 ],
					"midpoints" : [ 239.5, 133.0, 61.5, 133.0 ],
					"source" : [ "obj-62", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-62", 0 ],
					"source" : [ "obj-67", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-71", 0 ],
					"source" : [ "obj-69", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-26", 0 ],
					"midpoints" : [ 155.5, 133.0, 61.5, 133.0 ],
					"source" : [ "obj-71", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-26", 0 ],
					"midpoints" : [ 431.5, 133.0, 61.5, 133.0 ],
					"source" : [ "obj-73", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-26", 0 ],
					"midpoints" : [ 375.5, 133.0, 61.5, 133.0 ],
					"source" : [ "obj-74", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-26", 0 ],
					"midpoints" : [ 310.5, 133.0, 61.5, 133.0 ],
					"source" : [ "obj-78", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-73", 0 ],
					"source" : [ "obj-79", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-74", 0 ],
					"source" : [ "obj-80", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-78", 0 ],
					"source" : [ "obj-81", 0 ]
				}

			}
 ],
		"originid" : "pat-32598",
		"parameters" : 		{
			"obj-200" : [ "live.dial[73]", "feedback", 0 ],
			"obj-26::obj-119::obj-144::obj-54::obj-10" : [ "highPass[3]", "highPass", 0 ],
			"obj-26::obj-119::obj-144::obj-54::obj-12" : [ "fdnGain[3]", "fdnGain", 0 ],
			"obj-26::obj-119::obj-144::obj-54::obj-2" : [ "early[3]", "early", 0 ],
			"obj-26::obj-119::obj-144::obj-54::obj-3" : [ "feedback[3]", "feedback", 0 ],
			"obj-26::obj-119::obj-144::obj-54::obj-33" : [ "dryWet[3]", "dryWet", 0 ],
			"obj-26::obj-119::obj-144::obj-54::obj-35" : [ "smoothTime[3]", "smoothTime", 0 ],
			"obj-26::obj-119::obj-144::obj-54::obj-5" : [ "damp[3]", "damp", 0 ],
			"obj-26::obj-119::obj-144::obj-54::obj-9" : [ "crossover[3]", "crossover", 0 ],
			"obj-26::obj-119::obj-149::obj-54::obj-10" : [ "highPass[2]", "highPass", 0 ],
			"obj-26::obj-119::obj-149::obj-54::obj-12" : [ "fdnGain[2]", "fdnGain", 0 ],
			"obj-26::obj-119::obj-149::obj-54::obj-2" : [ "early[2]", "early", 0 ],
			"obj-26::obj-119::obj-149::obj-54::obj-3" : [ "feedback[2]", "feedback", 0 ],
			"obj-26::obj-119::obj-149::obj-54::obj-33" : [ "dryWet[2]", "dryWet", 0 ],
			"obj-26::obj-119::obj-149::obj-54::obj-35" : [ "smoothTime[2]", "smoothTime", 0 ],
			"obj-26::obj-119::obj-149::obj-54::obj-5" : [ "damp[2]", "damp", 0 ],
			"obj-26::obj-119::obj-149::obj-54::obj-9" : [ "crossover[2]", "crossover", 0 ],
			"obj-26::obj-119::obj-151::obj-54::obj-10" : [ "highPass[1]", "highPass", 0 ],
			"obj-26::obj-119::obj-151::obj-54::obj-12" : [ "fdnGain[1]", "fdnGain", 0 ],
			"obj-26::obj-119::obj-151::obj-54::obj-2" : [ "early[1]", "early", 0 ],
			"obj-26::obj-119::obj-151::obj-54::obj-3" : [ "feedback[1]", "feedback", 0 ],
			"obj-26::obj-119::obj-151::obj-54::obj-33" : [ "dryWet[1]", "dryWet", 0 ],
			"obj-26::obj-119::obj-151::obj-54::obj-35" : [ "smoothTime[1]", "smoothTime", 0 ],
			"obj-26::obj-119::obj-151::obj-54::obj-5" : [ "damp[1]", "damp", 0 ],
			"obj-26::obj-119::obj-151::obj-54::obj-9" : [ "crossover[1]", "crossover", 0 ],
			"obj-26::obj-119::obj-153::obj-54::obj-10" : [ "highPass", "highPass", 0 ],
			"obj-26::obj-119::obj-153::obj-54::obj-12" : [ "fdnGain", "fdnGain", 0 ],
			"obj-26::obj-119::obj-153::obj-54::obj-2" : [ "early", "early", 0 ],
			"obj-26::obj-119::obj-153::obj-54::obj-3" : [ "feedback", "feedback", 0 ],
			"obj-26::obj-119::obj-153::obj-54::obj-33" : [ "dryWet", "dryWet", 0 ],
			"obj-26::obj-119::obj-153::obj-54::obj-35" : [ "smoothTime", "smoothTime", 0 ],
			"obj-26::obj-119::obj-153::obj-54::obj-5" : [ "damp", "damp", 0 ],
			"obj-26::obj-119::obj-153::obj-54::obj-9" : [ "crossover", "crossover", 0 ],
			"obj-26::obj-119::obj-33::obj-54::obj-10" : [ "highPass[7]", "highPass", 0 ],
			"obj-26::obj-119::obj-33::obj-54::obj-12" : [ "fdnGain[7]", "fdnGain", 0 ],
			"obj-26::obj-119::obj-33::obj-54::obj-2" : [ "early[7]", "early", 0 ],
			"obj-26::obj-119::obj-33::obj-54::obj-3" : [ "feedback[7]", "feedback", 0 ],
			"obj-26::obj-119::obj-33::obj-54::obj-33" : [ "dryWet[7]", "dryWet", 0 ],
			"obj-26::obj-119::obj-33::obj-54::obj-35" : [ "smoothTime[7]", "smoothTime", 0 ],
			"obj-26::obj-119::obj-33::obj-54::obj-5" : [ "damp[7]", "damp", 0 ],
			"obj-26::obj-119::obj-33::obj-54::obj-9" : [ "crossover[7]", "crossover", 0 ],
			"obj-26::obj-119::obj-35::obj-54::obj-10" : [ "highPass[6]", "highPass", 0 ],
			"obj-26::obj-119::obj-35::obj-54::obj-12" : [ "fdnGain[6]", "fdnGain", 0 ],
			"obj-26::obj-119::obj-35::obj-54::obj-2" : [ "early[6]", "early", 0 ],
			"obj-26::obj-119::obj-35::obj-54::obj-3" : [ "feedback[6]", "feedback", 0 ],
			"obj-26::obj-119::obj-35::obj-54::obj-33" : [ "dryWet[6]", "dryWet", 0 ],
			"obj-26::obj-119::obj-35::obj-54::obj-35" : [ "smoothTime[6]", "smoothTime", 0 ],
			"obj-26::obj-119::obj-35::obj-54::obj-5" : [ "damp[6]", "damp", 0 ],
			"obj-26::obj-119::obj-35::obj-54::obj-9" : [ "crossover[6]", "crossover", 0 ],
			"obj-26::obj-119::obj-38::obj-54::obj-10" : [ "highPass[5]", "highPass", 0 ],
			"obj-26::obj-119::obj-38::obj-54::obj-12" : [ "fdnGain[5]", "fdnGain", 0 ],
			"obj-26::obj-119::obj-38::obj-54::obj-2" : [ "early[5]", "early", 0 ],
			"obj-26::obj-119::obj-38::obj-54::obj-3" : [ "feedback[5]", "feedback", 0 ],
			"obj-26::obj-119::obj-38::obj-54::obj-33" : [ "dryWet[5]", "dryWet", 0 ],
			"obj-26::obj-119::obj-38::obj-54::obj-35" : [ "smoothTime[5]", "smoothTime", 0 ],
			"obj-26::obj-119::obj-38::obj-54::obj-5" : [ "damp[5]", "damp", 0 ],
			"obj-26::obj-119::obj-38::obj-54::obj-9" : [ "crossover[5]", "crossover", 0 ],
			"obj-26::obj-119::obj-40::obj-54::obj-10" : [ "highPass[4]", "highPass", 0 ],
			"obj-26::obj-119::obj-40::obj-54::obj-12" : [ "fdnGain[4]", "fdnGain", 0 ],
			"obj-26::obj-119::obj-40::obj-54::obj-2" : [ "early[4]", "early", 0 ],
			"obj-26::obj-119::obj-40::obj-54::obj-3" : [ "feedback[4]", "feedback", 0 ],
			"obj-26::obj-119::obj-40::obj-54::obj-33" : [ "dryWet[4]", "dryWet", 0 ],
			"obj-26::obj-119::obj-40::obj-54::obj-35" : [ "smoothTime[4]", "smoothTime", 0 ],
			"obj-26::obj-119::obj-40::obj-54::obj-5" : [ "damp[4]", "damp", 0 ],
			"obj-26::obj-119::obj-40::obj-54::obj-9" : [ "crossover[4]", "crossover", 0 ],
			"obj-67" : [ "live.dial[43]", "lockout", 0 ],
			"obj-69" : [ "live.dial[44]", "sensitivity", 0 ],
			"obj-79" : [ "live.dial[42]", "release", 0 ],
			"obj-80" : [ "live.dial[45]", "hold", 0 ],
			"obj-81" : [ "live.dial[46]", "attack", 0 ],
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
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
