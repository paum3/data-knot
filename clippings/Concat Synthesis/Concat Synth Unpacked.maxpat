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
		"rect" : [ 94.0, 106.0, 1036.0, 598.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "516 x 300, containing 12 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-26",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 284.0, 147.208334187641356, 24.0, 24.0 ],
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
					"patching_rect" : [ 284.0, 198.208334187641356, 57.0, 22.0 ],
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
					"patching_rect" : [ 504.0, 32.0, 41.0, 48.0 ],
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
					"patching_rect" : [ 504.0, 94.0, 103.0, 22.0 ],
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
					"patching_rect" : [ 411.0, 31.977721686307348, 41.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 100 ],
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
					"patching_rect" : [ 411.0, 94.375000854308155, 80.0, 22.0 ],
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
					"patching_rect" : [ 588.0, 198.0, 65.0, 22.0 ],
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
					"patching_rect" : [ 548.0, 165.0, 100.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-132",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 481.0, 198.0, 53.0, 22.0 ],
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
					"patching_rect" : [ 481.0, 139.0, 41.000000000000227, 48.0 ],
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
					"patching_rect" : [ 409.0, 198.0, 58.0, 22.0 ],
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
					"patching_rect" : [ 350.0, 198.0, 47.0, 22.0 ],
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
					"patching_rect" : [ 409.0, 139.0, 41.000000000000227, 48.0 ],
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
					"patching_rect" : [ 350.0, 139.0, 41.000000000000227, 48.0 ],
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
					"patching_rect" : [ 345.0, 28.0, 41.0, 48.0 ],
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
					"patching_rect" : [ 345.0, 94.375000854308155, 53.0, 22.0 ],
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
					"patching_rect" : [ 263.917852799999878, 94.375000854308155, 66.0, 22.0 ],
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
					"patching_rect" : [ 203.75, 94.375000854308155, 46.0, 22.0 ],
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
					"patching_rect" : [ 263.917852799999878, 48.0, 24.0, 24.0 ]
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
					"patching_rect" : [ 203.75, 28.0, 41.000000000000227, 51.0 ],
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
					"id" : "obj-12",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 51.0, 198.208334187641356, 136.0, 22.0 ],
					"text" : "dk.concatmatch",
					"varname" : "dk.concatmatch"
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.09782765023003, 0.097827613875914, 0.09782762332443, 1.0 ],
					"buffername" : "1236concat_buffer",
					"fontsize" : 11.934731801347926,
					"gridcolor" : [ 0.349019607843137, 0.349019607843137, 0.349019607843137, 0.0 ],
					"id" : "obj-1",
					"ignoreclick" : 1,
					"labels" : 0,
					"maxclass" : "waveform~",
					"numinlets" : 5,
					"numoutlets" : 6,
					"outlettype" : [ "float", "float", "float", "float", "list", "" ],
					"patching_rect" : [ 168.0, 242.208334187641356, 399.0, 101.178094584283144 ],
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
					"id" : "obj-22",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 51.0, 155.149273206129124, 135.749999999999773, 22.0 ],
					"text" : "dk.concatanalysis~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-2",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 203.75, 155.149273206129124, 33.0, 22.0 ],
					"text" : "read"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-16",
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 51.0, 290.579759658854471, 45.0, 45.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-148",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "signal" ],
					"patching_rect" : [ 51.0, 242.208334187641356, 100.0, 22.0 ],
					"text" : "dk.concatplayer~"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-148", 0 ],
					"midpoints" : [ 513.5, 135.791667520974755, 60.5, 135.791667520974755 ],
					"source" : [ "obj-10", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-148", 0 ],
					"midpoints" : [ 359.5, 230.708334187641356, 60.5, 230.708334187641356 ],
					"source" : [ "obj-112", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-148", 0 ],
					"midpoints" : [ 418.5, 230.708334187641356, 60.5, 230.708334187641356 ],
					"source" : [ "obj-113", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"source" : [ "obj-12", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-148", 0 ],
					"source" : [ "obj-12", 0 ]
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
					"destination" : [ "obj-148", 0 ],
					"midpoints" : [ 490.5, 230.708334187641356, 60.5, 230.708334187641356 ],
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
					"destination" : [ "obj-16", 1 ],
					"source" : [ "obj-148", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-16", 0 ],
					"source" : [ "obj-148", 0 ]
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
					"destination" : [ "obj-148", 0 ],
					"midpoints" : [ 597.5, 230.708334187641356, 60.5, 230.708334187641356 ],
					"source" : [ "obj-154", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"midpoints" : [ 213.25, 135.262137030218639, 60.5, 135.262137030218639 ],
					"source" : [ "obj-155", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"midpoints" : [ 273.417852799999878, 135.262137030218639, 60.5, 135.262137030218639 ],
					"source" : [ "obj-156", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-148", 0 ],
					"midpoints" : [ 420.5, 135.791667520974755, 60.5, 135.791667520974755 ],
					"source" : [ "obj-17", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-12", 0 ],
					"midpoints" : [ 213.25, 186.443568942263255, 60.5, 186.443568942263255 ],
					"source" : [ "obj-2", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-12", 0 ],
					"midpoints" : [ 177.249999999999773, 187.178803696885211, 60.5, 187.178803696885211 ],
					"source" : [ "obj-22", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-12", 0 ],
					"source" : [ "obj-22", 0 ]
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
					"destination" : [ "obj-12", 0 ],
					"midpoints" : [ 293.5, 230.208334187641356, 43.876556396484375, 230.208334187641356, 43.876556396484375, 188.208334187641356, 60.5, 188.208334187641356 ],
					"source" : [ "obj-27", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"midpoints" : [ 354.5, 135.262137030218639, 60.5, 135.262137030218639 ],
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
					"destination" : [ "obj-156", 0 ],
					"source" : [ "obj-84", 0 ]
				}

			}
 ],
		"originid" : "pat-6060",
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
			"name" : "SP - Concat Synth Unpacked",
			"objects" : "jpatcher, ezdac~, message, waveform~, live.dial, toggle, umenu",
			"tags" : "audio, m4l",
			"description" : "516 x 300, containing 12 objects",
			"image" : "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+emnn2jVqhWvvfYa58+fZ9++fYwfP56goKCb5r+sffv2YTabefvtt2natCkdOnSgoKAAgPT0dB5++GG+/vproO4m9EgkEsaMGcPevXtZvHgxCxcu5M8//6R///43PS4yMpLi4mLeeustvvrqK3bv3l3u9eTkZN5//31WrFhBYmIivr6+hIaG4ufnR2xsLEeOHGHp0qXIZDIiIyORSqX21ufff/+dV155hePHj1e6vXv37gC88cYbrF+/nk8++YSUlBT69etHSUkJ8+fPZ+XKlXzzzTf29wZIS0vjs88+swdrf/zxB8uXL+fnn3+mRYsW9oWkc3JyeOedd/juu+84dOiQ/dwqa82aNbz77rukpqbSr18/vv76a/r27Ws/vjEsgVIVogVPcAqpqan2b6hDhgxh69atJCYm0rZtW3JycvDw8ODUqVPk5OSQmprKmTNn+Oc//0lqairbtm0DSlsfevfuza+//lou7TVr1pCVlcWUKVPo168fvXr14u2332bXrl3k5OTUeVmhauW1+fbbb1mxYgVeXl7069cPX19funTpYr9JWCwWvL296dOnzw03HQBfX1/69+9vvzAvW7aMtWvXUlRUxNNPP82XX35JXFwcYWFhtGvX7oa81sf66927NwUFBfbyu7m5MXLkyEr3P3z4MAD79++3d399+OGHbN68mZ07d9q7pQCWL1/O2rVr2blzJ7169SIgIICkpKRy6b344ouMHz+eBx54gFmzZnHPPffw1FNPkZOTw4ULF2qv4JVYtGgRx44dIzc3lxdeeIGgoCD7a9f/3fzjH//gyJEj9vOj7EK+KSkp/Otf/wKgR48eBAQE0KJFiwrrq0uXLrRr144FCxawa9cuNmzYwH/+8x/69+/PiRMnAPjoo49ITU2la9euBAUF8eGHH6JQKBg7diwhISH2oLii/Jet85SUFObMmcOUKVOIiori3XffZcuWLbz//vsUFRVRVFRkby2ryUfj3YxGo6Fp06Zs3LjRvi0hIYHIyEh7N7EtL2XzFBAQwPnz5+1lP3nyJH369LG/XrYFvaCgAKlUSpMmTQC49957uffee+2vd+nShaVLl3LXXXcxdepUpk6dytmzZ3nnnXf4+eefK9zevHlzzp8/T1FREYA9wLRdT229AYmJiQD4+PgA2FvY8vPzgdLzCv5am9FWxrKtr6dPn6Znz55IJJIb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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
