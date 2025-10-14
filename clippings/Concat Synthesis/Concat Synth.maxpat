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
		"rect" : [ 84.0, 131.0, 950.0, 451.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "496 x 248, containing 10 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-8",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 89.0, 190.0, 33.0, 22.0 ],
					"presentation_linecount" : 2,
					"text" : "read"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-26",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 186.0, 139.0, 24.0, 24.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "toggle",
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
					"id" : "obj-27",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 186.0, 190.0, 57.0, 22.0 ],
					"text" : "active $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-6",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 439.0, 36.0, 41.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 50 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[25]",
							"parameter_mmax" : 100.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "loudness",
							"parameter_type" : 0,
							"parameter_unitstyle" : 5
						}

					}
,
					"varname" : "live.dial[5]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-10",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 439.0, 99.0, 103.0, 22.0 ],
					"text" : "loudnesscomp $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-7",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 355.0, 36.0, 41.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[31]",
							"parameter_mmax" : 100.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "pitch",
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
					"id" : "obj-17",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 355.0, 99.0, 80.0, 22.0 ],
					"text" : "pitchcomp $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-154",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 492.0, 190.0, 65.0, 22.0 ],
					"text" : "window $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-152",
					"items" : [ "sine", ",", "hann", ",", "triangle", ",", "rampdown", ",", "rampup", ",", "onset", ",", "hamming", ",", "blackman", ",", "square" ],
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 452.0, 157.0, 100.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-132",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 384.0, 190.0, 53.0, 22.0 ],
					"text" : "width $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-130",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 384.0, 131.0, 41.000000000000227, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 50 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[22]",
							"parameter_mmax" : 100.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "width",
							"parameter_type" : 0,
							"parameter_unitstyle" : 5
						}

					}
,
					"varname" : "live.dial[3]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-113",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 312.0, 190.0, 58.0, 22.0 ],
					"text" : "speed $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-112",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 254.0, 190.0, 47.0, 22.0 ],
					"text" : "size $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-134",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 312.0, 131.0, 41.000000000000227, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_exponent" : 1.58,
							"parameter_initial" : [ 100 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[23]",
							"parameter_mmax" : 200.0,
							"parameter_mmin" : 50.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "speed",
							"parameter_type" : 0,
							"parameter_unitstyle" : 5
						}

					}
,
					"varname" : "live.dial[1]"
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
					"patching_rect" : [ 254.0, 131.0, 41.000000000000227, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_exponent" : 3.333,
							"parameter_initial" : [ 100 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[24]",
							"parameter_mmax" : 1000.0,
							"parameter_mmin" : 10.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "size",
							"parameter_type" : 0,
							"parameter_unitstyle" : 5
						}

					}
,
					"varname" : "live.dial[2]"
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
					"patching_rect" : [ 289.0, 33.0, 41.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 0.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial",
							"parameter_mmax" : 100.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "glitch",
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
					"id" : "obj-4",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 289.0, 99.0, 53.0, 22.0 ],
					"text" : "glitch $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-156",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 211.0, 99.0, 66.0, 22.0 ],
					"text" : "random $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-155",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 151.0, 99.0, 46.0, 22.0 ],
					"text" : "rate $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-84",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 211.0, 53.0, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.555534164108179,
					"id" : "obj-255",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 151.0, 33.0, 41.000000000000227, 51.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_exponent" : 1.5,
							"parameter_initial" : [ 100 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[4]",
							"parameter_mmax" : 100.0,
							"parameter_mmin" : 5.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "rate",
							"parameter_type" : 0,
							"parameter_unitstyle" : 5
						}

					}
,
					"varname" : "live.dial[6]"
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.09782765023003, 0.097827613875914, 0.09782762332443, 1.0 ],
					"buffername" : "74842concat_buffer",
					"gridcolor" : [ 0.349019607843137, 0.349019607843137, 0.349019607843137, 0.0 ],
					"id" : "obj-51",
					"ignoreclick" : 1,
					"labels" : 0,
					"maxclass" : "waveform~",
					"numinlets" : 5,
					"numoutlets" : 6,
					"outlettype" : [ "float", "float", "float", "float", "list", "" ],
					"patching_rect" : [ 152.0, 276.208334187641412, 399.0, 101.178094584283144 ],
					"reflectioncolor" : [ 1.0, 0.725490196078431, 0.003921568627451, 1.0 ],
					"ruler" : 0,
					"saved_attribute_attributes" : 					{
						"bgcolor" : 						{
							"expression" : "themecolor.live_contrast_frame"
						}
,
						"reflectioncolor" : 						{
							"expression" : "themecolor.live_display_line_one"
						}
,
						"waveformcolor" : 						{
							"expression" : "themecolor.live_display_line_one"
						}

					}
,
					"selectioncolor" : [ 0.929411764705882, 0.929411764705882, 0.352941176470588, 0.0 ],
					"vticks" : 0,
					"waveformcolor" : [ 1.0, 0.725490196078431, 0.003921568627451, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-24",
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 55.0, 276.208334187641412, 45.0, 45.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-20",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "signal", "signal", "" ],
					"patching_rect" : [ 55.0, 235.541667520974784, 116.0, 22.0 ],
					"text" : "dk.concatsynth~",
					"varname" : "dk.concatsynth~"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 448.5, 223.375000854308098, 64.5, 223.375000854308098 ],
					"source" : [ "obj-10", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 263.5, 223.375000854308098, 64.5, 223.375000854308098 ],
					"source" : [ "obj-112", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 321.5, 223.375000854308098, 64.5, 223.375000854308098 ],
					"source" : [ "obj-113", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-112", 0 ],
					"source" : [ "obj-13", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-132", 0 ],
					"source" : [ "obj-130", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 393.5, 223.375000854308098, 64.5, 223.375000854308098 ],
					"source" : [ "obj-132", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-113", 0 ],
					"source" : [ "obj-134", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-154", 0 ],
					"source" : [ "obj-152", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 501.5, 223.375000854308098, 64.5, 223.375000854308098 ],
					"source" : [ "obj-154", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 160.5, 223.375000854308098, 64.5, 223.375000854308098 ],
					"source" : [ "obj-155", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 220.5, 223.375000854308098, 64.5, 223.375000854308098 ],
					"source" : [ "obj-156", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 364.5, 223.375000854308098, 64.5, 223.375000854308098 ],
					"source" : [ "obj-17", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-24", 1 ],
					"source" : [ "obj-20", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-24", 0 ],
					"source" : [ "obj-20", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-51", 0 ],
					"source" : [ "obj-20", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-155", 0 ],
					"source" : [ "obj-255", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-27", 0 ],
					"source" : [ "obj-26", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 195.5, 223.770833760487392, 64.5, 223.770833760487392 ],
					"source" : [ "obj-27", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 298.5, 223.375000854308098, 64.5, 223.375000854308098 ],
					"source" : [ "obj-4", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-4", 0 ],
					"source" : [ "obj-5", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-10", 0 ],
					"source" : [ "obj-6", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-17", 0 ],
					"source" : [ "obj-7", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"midpoints" : [ 98.5, 223.770833760487392, 64.5, 223.770833760487392 ],
					"source" : [ "obj-8", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-156", 0 ],
					"source" : [ "obj-84", 0 ]
				}

			}
 ],
		"originid" : "pat-248",
		"parameters" : 		{
			"obj-13" : [ "live.dial[24]", "size", 0 ],
			"obj-130" : [ "live.dial[22]", "width", 0 ],
			"obj-134" : [ "live.dial[23]", "speed", 0 ],
			"obj-255" : [ "live.dial[4]", "rate", 0 ],
			"obj-26" : [ "toggle", "toggle", 0 ],
			"obj-5" : [ "live.dial", "glitch", 0 ],
			"obj-6" : [ "live.dial[25]", "loudness", 0 ],
			"obj-7" : [ "live.dial[31]", "pitch", 0 ],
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
			"name" : "SP - Concat Synth",
			"objects" : "jpatcher, ezdac~, waveform~, live.dial, toggle, message, umenu",
			"tags" : "audio, m4l",
			"description" : "496 x 248, containing 10 objects",
			"image" : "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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
