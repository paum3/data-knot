{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 9,
			"minor" : 1,
			"revision" : 0,
			"architecture" : "x64",
			"modernui" : 1
		}
,
		"classnamespace" : "box",
		"rect" : [ 100.0, 87.0, 1028.0, 638.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"showrootpatcherontab" : 0,
		"showontab" : 0,
		"assistshowspatchername" : 0,
		"commentary" : "",
		"showcommentary" : 0,
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-7",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 0,
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 1,
							"revision" : 0,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 0.0, 26.0, 1028.0, 612.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"showontab" : 1,
						"assistshowspatchername" : 0,
						"commentary" : "",
						"showcommentary" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"bubble" : 1,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-1",
									"linecount" : 3,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 458.0, 294.0, 96.0, 54.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "adjust input latency if needed"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-53",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 409.0, 360.0, 63.0, 22.0 ],
									"text" : "latency $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-82",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 409.0, 297.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 0 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[97]",
											"parameter_mmax" : 128.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "latency",
											"parameter_type" : 1,
											"parameter_units" : "samps",
											"parameter_unitstyle" : 9
										}

									}
,
									"varname" : "live.dial[31]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-186",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 783.0, 360.0, 55.0, 22.0 ],
									"text" : "curve $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-187",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 783.0, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 0 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[78]",
											"parameter_mmax" : 100.0,
											"parameter_mmin" : -100.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "curve",
											"parameter_type" : 0,
											"parameter_unitstyle" : 5
										}

									}
,
									"varname" : "live.dial[40]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 209.5, 360.0, 35.0, 22.0 ],
									"text" : "clear"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-212",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 836.0, 301.0, 97.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "adjust parameters"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"bubbleside" : 3,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-210",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 44.0, 204.0, 57.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "play audio"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-73",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 708.0, 360.0, 65.0, 22.0 ],
									"text" : "release $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-74",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 652.0, 360.0, 48.0, 22.0 ],
									"text" : "hold $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-78",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 587.0, 360.0, 57.0, 22.0 ],
									"text" : "attack $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-79",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 708.0, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_exponent" : 3.0,
											"parameter_initial" : [ 100 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[92]",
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
, 							{
								"box" : 								{
									"id" : "obj-80",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 652.0, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_exponent" : 2.0,
											"parameter_initial" : [ 50 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[93]",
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
, 							{
								"box" : 								{
									"id" : "obj-81",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 587.0, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_exponent" : 2.0,
											"parameter_initial" : [ 50 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[94]",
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
, 							{
								"box" : 								{
									"id" : "obj-62",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 338.5, 360.0, 63.0, 22.0 ],
									"text" : "lockout $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-67",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 338.5, 297.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_exponent" : 3.0,
											"parameter_initial" : [ 60 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[95]",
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
, 							{
								"box" : 								{
									"id" : "obj-69",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 254.5, 297.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 50 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[96]",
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
, 							{
								"box" : 								{
									"id" : "obj-71",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 254.5, 360.0, 77.0, 22.0 ],
									"text" : "sensitivity $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-54",
									"maxclass" : "meter~",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "float" ],
									"patching_rect" : [ 198.0, 449.0, 58.0, 100.0 ]
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-55",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 405.0, 553.0, 34.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "gate"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-56",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 294.0, 553.0, 45.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "trigger"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-58",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 372.0, 449.0, 100.0, 100.0 ],
									"range" : [ 0.0, 1.0 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-59",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 266.0, 449.0, 100.0, 100.0 ],
									"range" : [ 0.0, 1.0 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-42",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 144.0, 292.0, 47.0, 22.0 ],
									"text" : "*~ 0.05"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-43",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 144.0, 337.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-23",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 109.0, 449.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"args" : [ "@source", "Brew-AcousticGuitar.wav" ],
									"bgmode" : 0,
									"border" : 0,
									"clickthrough" : 0,
									"enablehscroll" : 0,
									"enablevscroll" : 0,
									"id" : "obj-24",
									"lockeddragscroll" : 0,
									"lockedsize" : 0,
									"maxclass" : "bpatcher",
									"name" : "dk.demosound.maxpat",
									"numinlets" : 1,
									"numoutlets" : 5,
									"offset" : [ 0.0, 0.0 ],
									"outlettype" : [ "signal", "signal", "signal", "", "dictionary" ],
									"patching_rect" : [ 109.0, 179.0, 343.0, 90.0 ],
									"viewvisibility" : 1
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-26",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 5,
									"outlettype" : [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
									"patching_rect" : [ 109.0, 404.0, 282.0, 22.0 ],
									"text" : "dk.onsetfreeze~ @attack 50 @release 100",
									"varname" : "dk.onsetfreeze~[1]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-6",
									"linecount" : 3,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 10.0, 66.0, 511.0, 47.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "The envelope controls allow you to shape the \"pulse\" of audio that is fed into the freeze algorithm. This lets you control how much energy is put into the system, as well as having the audio fade in more gradually, rather than immediately coming on."
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpname.js",
									"id" : "obj-50",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.onsetfreeze~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 343.11199951171875, 57.599853515625 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-213",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 944.0, 311.0, 20.0, 20.0 ],
									"rounded" : 60.0,
									"saved_attribute_attributes" : 									{
										"bgcolor" : 										{
											"expression" : "themecolor.lesson_step_circle"
										}

									}
,
									"text" : "2",
									"textcolor" : [ 0.34902, 0.34902, 0.34902, 1.0 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-211",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 63.0, 179.0, 20.0, 20.0 ],
									"rounded" : 60.0,
									"saved_attribute_attributes" : 									{
										"bgcolor" : 										{
											"expression" : "themecolor.lesson_step_circle"
										}

									}
,
									"text" : "1",
									"textcolor" : [ 0.34902, 0.34902, 0.34902, 1.0 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 792.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-186", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-186", 0 ],
									"source" : [ "obj-187", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"order" : 1,
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-42", 0 ],
									"order" : 0,
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 1 ],
									"source" : [ "obj-26", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 0 ],
									"source" : [ "obj-26", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-54", 0 ],
									"source" : [ "obj-26", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-58", 0 ],
									"source" : [ "obj-26", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-59", 0 ],
									"source" : [ "obj-26", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 219.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-3", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-43", 1 ],
									"order" : 0,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-43", 0 ],
									"order" : 1,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 418.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-53", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 348.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-62", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-62", 0 ],
									"source" : [ "obj-67", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-71", 0 ],
									"source" : [ "obj-69", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 264.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-71", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 717.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-73", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 661.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-74", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 596.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-78", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-73", 0 ],
									"source" : [ "obj-79", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-74", 0 ],
									"source" : [ "obj-80", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-78", 0 ],
									"source" : [ "obj-81", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-53", 0 ],
									"source" : [ "obj-82", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 46.0, 154.0, 67.0, 22.0 ],
					"text" : "p envelope",
					"varname" : "envelope"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-6",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 0,
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 1,
							"revision" : 0,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 0.0, 26.0, 1028.0, 612.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"showontab" : 1,
						"assistshowspatchername" : 0,
						"commentary" : "",
						"showcommentary" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 209.5, 360.0, 35.0, 22.0 ],
									"text" : "clear"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-121",
									"maxclass" : "toggle",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 492.0, 309.0, 24.0, 24.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-151",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 492.0, 360.0, 51.0, 22.0 ],
									"text" : "latch $1"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-212",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 532.0, 301.0, 99.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "enable latch mode"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"bubbleside" : 3,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-210",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 44.0, 204.0, 57.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "play audio"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-208",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 429.0, 360.0, 48.0, 22.0 ],
									"text" : "gain $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-209",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 429.0, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 100 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[77]",
											"parameter_mmax" : 300.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "gain",
											"parameter_type" : 0,
											"parameter_unitstyle" : 5
										}

									}
,
									"varname" : "live.dial[46]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-62",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 351.0, 360.0, 63.0, 22.0 ],
									"text" : "lockout $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-67",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 351.0, 297.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_exponent" : 3.0,
											"parameter_initial" : [ 60 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[82]",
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
, 							{
								"box" : 								{
									"id" : "obj-69",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 267.0, 297.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 50 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[83]",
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
, 							{
								"box" : 								{
									"id" : "obj-71",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 267.0, 360.0, 77.0, 22.0 ],
									"text" : "sensitivity $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-54",
									"maxclass" : "meter~",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "float" ],
									"patching_rect" : [ 198.0, 449.0, 58.0, 100.0 ]
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-55",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 405.0, 553.0, 34.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "gate"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-56",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 294.0, 553.0, 45.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "trigger"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-58",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 372.0, 449.0, 100.0, 100.0 ],
									"range" : [ 0.0, 1.0 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-59",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 266.0, 449.0, 100.0, 100.0 ],
									"range" : [ 0.0, 1.0 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-42",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 144.0, 292.0, 47.0, 22.0 ],
									"text" : "*~ 0.15"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-43",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 144.0, 337.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-23",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 109.0, 449.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"args" : [ "@source", "WurlitzerLoopHigh.wav" ],
									"bgmode" : 0,
									"border" : 0,
									"clickthrough" : 0,
									"enablehscroll" : 0,
									"enablevscroll" : 0,
									"id" : "obj-24",
									"lockeddragscroll" : 0,
									"lockedsize" : 0,
									"maxclass" : "bpatcher",
									"name" : "dk.demosound.maxpat",
									"numinlets" : 1,
									"numoutlets" : 5,
									"offset" : [ 0.0, 0.0 ],
									"outlettype" : [ "signal", "signal", "signal", "", "dictionary" ],
									"patching_rect" : [ 109.0, 179.0, 343.0, 90.0 ],
									"viewvisibility" : 1
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-26",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 5,
									"outlettype" : [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
									"patching_rect" : [ 109.0, 404.0, 282.0, 22.0 ],
									"text" : "dk.onsetfreeze~",
									"varname" : "dk.onsetfreeze~[1]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-6",
									"linecount" : 4,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 10.0, 66.0, 509.0, 60.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "The default trigger behavior is non-latching, meaning that each new onset will clear the previous one and immediately create a new freeze. You can instead enable latching mode which will alternately freeze and clear based on incoming onsets, allowing for more space in the freezes."
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpname.js",
									"id" : "obj-50",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.onsetfreeze~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 343.11199951171875, 57.599853515625 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-213",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 640.0, 311.0, 20.0, 20.0 ],
									"rounded" : 60.0,
									"saved_attribute_attributes" : 									{
										"bgcolor" : 										{
											"expression" : "themecolor.lesson_step_circle"
										}

									}
,
									"text" : "2",
									"textcolor" : [ 0.34902, 0.34902, 0.34902, 1.0 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-211",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 63.0, 179.0, 20.0, 20.0 ],
									"rounded" : 60.0,
									"saved_attribute_attributes" : 									{
										"bgcolor" : 										{
											"expression" : "themecolor.lesson_step_circle"
										}

									}
,
									"text" : "1",
									"textcolor" : [ 0.34902, 0.34902, 0.34902, 1.0 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-151", 0 ],
									"source" : [ "obj-121", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 501.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-151", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 438.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-208", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-208", 0 ],
									"source" : [ "obj-209", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"order" : 1,
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-42", 0 ],
									"order" : 0,
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 1 ],
									"source" : [ "obj-26", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 0 ],
									"source" : [ "obj-26", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-54", 0 ],
									"source" : [ "obj-26", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-58", 0 ],
									"source" : [ "obj-26", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-59", 0 ],
									"source" : [ "obj-26", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 219.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-3", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-43", 1 ],
									"order" : 0,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-43", 0 ],
									"order" : 1,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 360.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-62", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-62", 0 ],
									"source" : [ "obj-67", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-71", 0 ],
									"source" : [ "obj-69", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 276.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-71", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 46.0, 85.0, 116.0, 22.0 ],
					"text" : "p \"retrigger vs latch\"",
					"varname" : "retrigger vs latch"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-4",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 0,
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 1,
							"revision" : 0,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 0.0, 26.0, 1028.0, 612.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"showontab" : 1,
						"assistshowspatchername" : 0,
						"commentary" : "",
						"showcommentary" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-1",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 481.0, 360.0, 54.0, 22.0 ],
									"text" : "rolloff $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-19",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 481.0, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_exponent" : 2.0,
											"parameter_initial" : [ 20000 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[80]",
											"parameter_mmax" : 20000.0,
											"parameter_mmin" : 20.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "rolloff",
											"parameter_type" : 0,
											"parameter_unitstyle" : 3
										}

									}
,
									"varname" : "live.dial[30]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-83",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 417.0, 360.0, 55.0, 22.0 ],
									"text" : "pretilt $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-84",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 417.0, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 0 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[84]",
											"parameter_mmax" : 100.0,
											"parameter_mmin" : -100.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "pre-tilt",
											"parameter_type" : 0,
											"parameter_unitstyle" : 5
										}

									}
,
									"varname" : "live.dial[32]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-154",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 255.0, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 80 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[85]",
											"parameter_mmax" : 100.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "feedback",
											"parameter_type" : 0,
											"parameter_unitstyle" : 5
										}

									}
,
									"varname" : "live.dial[33]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-155",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 255.0, 360.0, 74.0, 22.0 ],
									"text" : "feedback $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-156",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 544.0, 360.0, 73.0, 22.0 ],
									"text" : "highpass $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-157",
									"maxclass" : "toggle",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 544.0, 309.0, 24.0, 24.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_enum" : [ "off", "on" ],
											"parameter_initial" : [ 1.0 ],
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
, 							{
								"box" : 								{
									"id" : "obj-158",
									"maxclass" : "toggle",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 711.0, 309.0, 24.0, 24.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_enum" : [ "off", "on" ],
											"parameter_initial" : [ 1.0 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "toggle[1]",
											"parameter_mmax" : 1,
											"parameter_modmode" : 0,
											"parameter_shortname" : "toggle[1]",
											"parameter_type" : 2
										}

									}
,
									"varname" : "toggle[1]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-159",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 711.0, 360.0, 51.0, 22.0 ],
									"text" : "early $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-160",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 771.0, 360.0, 48.0, 22.0 ],
									"text" : "gain $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-161",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 771.0, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 100 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[74]",
											"parameter_mmax" : 300.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "gain",
											"parameter_type" : 0,
											"parameter_unitstyle" : 5
										}

									}
,
									"varname" : "live.dial[34]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-162",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 337.0, 360.0, 71.0, 22.0 ],
									"text" : "damping $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-163",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 337.0, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 20 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[87]",
											"parameter_mmax" : 100.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "damping",
											"parameter_type" : 0,
											"parameter_unitstyle" : 5
										}

									}
,
									"varname" : "live.dial[35]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-164",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 625.0, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 3000 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[88]",
											"parameter_mmax" : 10000.0,
											"parameter_mmin" : 10.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "crossover",
											"parameter_type" : 0,
											"parameter_unitstyle" : 3
										}

									}
,
									"varname" : "live.dial[36]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-165",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 625.0, 360.0, 77.0, 22.0 ],
									"text" : "crossover $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 209.5, 360.0, 35.0, 22.0 ],
									"text" : "clear"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-212",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 820.0, 301.0, 104.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "adjust reverb settings"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"bubbleside" : 3,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-210",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 44.0, 204.0, 57.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "play audio"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-54",
									"maxclass" : "meter~",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "float" ],
									"patching_rect" : [ 198.0, 449.0, 58.0, 100.0 ]
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-55",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 405.0, 553.0, 34.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "gate"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-56",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 294.0, 553.0, 45.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "trigger"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-58",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 372.0, 449.0, 100.0, 100.0 ],
									"range" : [ 0.0, 1.0 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-59",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 266.0, 449.0, 100.0, 100.0 ],
									"range" : [ 0.0, 1.0 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-42",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 144.0, 292.0, 40.0, 22.0 ],
									"text" : "*~ 0.1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-43",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 144.0, 337.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-23",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 109.0, 449.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"args" : [ "@source", "Rivero-PercussiveVocals.wav" ],
									"bgmode" : 0,
									"border" : 0,
									"clickthrough" : 0,
									"enablehscroll" : 0,
									"enablevscroll" : 0,
									"id" : "obj-24",
									"lockeddragscroll" : 0,
									"lockedsize" : 0,
									"maxclass" : "bpatcher",
									"name" : "dk.demosound.maxpat",
									"numinlets" : 1,
									"numoutlets" : 5,
									"offset" : [ 0.0, 0.0 ],
									"outlettype" : [ "signal", "signal", "signal", "", "dictionary" ],
									"patching_rect" : [ 109.0, 179.0, 343.0, 90.0 ],
									"viewvisibility" : 1
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-26",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 5,
									"outlettype" : [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
									"patching_rect" : [ 109.0, 404.0, 378.0, 22.0 ],
									"text" : "dk.onsetfreeze~ @feedback 80 @damping 20 @highpass 1 @early 1",
									"varname" : "dk.onsetfreeze~[1]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-6",
									"linecount" : 3,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 10.0, 66.0, 511.0, 47.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "At the core of dk.onsetfreeze~ is a reverb effect with an infinite \"freeze\" ability. You can control the reverb parameters to impact the timbre and behavior of the freeze or by controlling the feedback and damping, create a more traditional reverb effect."
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpname.js",
									"id" : "obj-50",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.onsetfreeze~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 343.11199951171875, 57.599853515625 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-213",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 928.0, 311.0, 20.0, 20.0 ],
									"rounded" : 60.0,
									"saved_attribute_attributes" : 									{
										"bgcolor" : 										{
											"expression" : "themecolor.lesson_step_circle"
										}

									}
,
									"text" : "2",
									"textcolor" : [ 0.34902, 0.34902, 0.34902, 1.0 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-211",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 63.0, 179.0, 20.0, 20.0 ],
									"rounded" : 60.0,
									"saved_attribute_attributes" : 									{
										"bgcolor" : 										{
											"expression" : "themecolor.lesson_step_circle"
										}

									}
,
									"text" : "1",
									"textcolor" : [ 0.34902, 0.34902, 0.34902, 1.0 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 490.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-155", 0 ],
									"source" : [ "obj-154", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 264.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-155", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 553.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-156", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-156", 0 ],
									"source" : [ "obj-157", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-159", 0 ],
									"source" : [ "obj-158", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 720.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-159", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 780.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-160", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-160", 0 ],
									"source" : [ "obj-161", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 346.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-162", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-162", 0 ],
									"source" : [ "obj-163", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-165", 0 ],
									"source" : [ "obj-164", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 634.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-165", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-1", 0 ],
									"source" : [ "obj-19", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"order" : 1,
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-42", 0 ],
									"order" : 0,
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 1 ],
									"midpoints" : [ 208.25, 431.6102294921875, 144.5, 431.6102294921875 ],
									"source" : [ "obj-26", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 0 ],
									"source" : [ "obj-26", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-54", 0 ],
									"midpoints" : [ 298.0, 432.92291259765625, 207.5, 432.92291259765625 ],
									"source" : [ "obj-26", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-58", 0 ],
									"midpoints" : [ 477.5, 440.9755859375, 381.5, 440.9755859375 ],
									"source" : [ "obj-26", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-59", 0 ],
									"midpoints" : [ 387.75, 438.63018798828125, 275.5, 438.63018798828125 ],
									"source" : [ "obj-26", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 219.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-3", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-43", 1 ],
									"order" : 0,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-43", 0 ],
									"order" : 1,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 426.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-83", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-83", 0 ],
									"source" : [ "obj-84", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 46.0, 121.0, 106.0, 22.0 ],
					"text" : "p \"reverb settings\"",
					"varname" : "reverb settings"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-5",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 0,
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 1,
							"revision" : 0,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 0.0, 26.0, 1028.0, 612.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"showontab" : 1,
						"assistshowspatchername" : 0,
						"commentary" : "",
						"showcommentary" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-48",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patcher" : 									{
										"fileversion" : 1,
										"appversion" : 										{
											"major" : 9,
											"minor" : 1,
											"revision" : 0,
											"architecture" : "x64",
											"modernui" : 1
										}
,
										"classnamespace" : "box",
										"rect" : [ 59.0, 106.0, 402.0, 285.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-2",
													"linecount" : 4,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 228.0, 20.0, 150.0, 60.0 ],
													"text" : "You can use triggerdelay to automatically clear frozen moments after a period of time."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-18",
													"maxclass" : "message",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 25.0, 162.0, 35.0, 22.0 ],
													"text" : "clear"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-12",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "bang" ],
													"patching_rect" : [ 25.0, 117.0, 42.0, 22.0 ],
													"text" : "edge~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-8",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 25.0, 72.0, 187.0, 22.0 ],
													"text" : "dk.triggerdelay~ @range 150 500"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-46",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 25.0, 20.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-47",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 25.0, 207.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-18", 0 ],
													"source" : [ "obj-12", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-47", 0 ],
													"source" : [ "obj-18", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-8", 0 ],
													"source" : [ "obj-46", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 0 ],
													"source" : [ "obj-8", 0 ]
												}

											}
 ]
									}
,
									"patching_rect" : [ 157.0, 339.0, 71.0, 22.0 ],
									"text" : "p autoClear"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-45",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patcher" : 									{
										"fileversion" : 1,
										"appversion" : 										{
											"major" : 9,
											"minor" : 1,
											"revision" : 0,
											"architecture" : "x64",
											"modernui" : 1
										}
,
										"classnamespace" : "box",
										"rect" : [ 221.0, 122.0, 709.0, 745.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-11",
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 73.0, 24.0, 43.0, 20.0 ],
													"text" : "trigger"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-8",
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 499.0, 24.0, 136.0, 20.0 ],
													"text" : "trigger from onsetfreeze"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-6",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 577.0, 673.0, 96.0, 33.0 ],
													"text" : "audio to dk.onsetfreeze~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-4",
													"linecount" : 3,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 333.0, 385.0, 150.0, 47.0 ],
													"text" : "create random octave transposition with slight detuning"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-39",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 91.0, 536.0, 166.0, 22.0 ],
													"text" : "*~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-38",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 237.0, 490.0, 183.0, 22.0 ],
													"text" : "dk.triggershape~ @release 5000"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-33",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "signal" ],
													"patching_rect" : [ 218.0, 628.0, 292.0, 22.0 ],
													"text" : "dk.convolver~ rev_spring_large_bright.wav @gain 10"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-20",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 5,
													"outlettype" : [ "signal", "signal", "signal", "signal", "signal" ],
													"patching_rect" : [ 91.0, 629.0, 112.0, 22.0 ],
													"text" : "dk.sift~ @manual 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 91.0, 583.0, 40.0, 22.0 ],
													"text" : "*~ 0.2"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-37",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "float" ],
													"patching_rect" : [ 91.0, 398.0, 235.0, 22.0 ],
													"text" : "* 1."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-29",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 307.0, 351.0, 120.0, 22.0 ],
													"text" : "expr ((1 - $i1) * 2) - 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-27",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "float", "bang" ],
													"patching_rect" : [ 306.0, 583.0, 204.0, 22.0 ],
													"text" : "buffer~ wurly WurlitzerLoopHigh.wav"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-15",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 91.0, 444.0, 31.0, 22.0 ],
													"text" : "sig~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-3",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "signal" ],
													"patching_rect" : [ 91.0, 490.0, 132.0, 22.0 ],
													"text" : "groove~ wurly @loop 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-35",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "bang" ],
													"patching_rect" : [ 91.0, 120.0, 235.0, 22.0 ],
													"text" : "t b b"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-22",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 307.0, 305.0, 44.0, 22.0 ],
													"text" : "decide"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-17",
													"local" : 1,
													"maxclass" : "ezdac~",
													"numinlets" : 2,
													"numoutlets" : 0,
													"patching_rect" : [ 91.0, 675.0, 45.0, 45.0 ]
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-14",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 125.0, 305.0, 153.0, 22.0 ],
													"text" : "random @range -0.01 0.01"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-80",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "float" ],
													"patching_rect" : [ 91.0, 351.0, 52.5, 22.0 ],
													"text" : "+ 0."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-76",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "float", "bang" ],
													"patching_rect" : [ 91.0, 259.0, 52.5, 22.0 ],
													"text" : "t f b"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-151",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 91.0, 212.0, 121.0, 22.0 ],
													"text" : "expr (pow(2\\, $f1 - 2))"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-73",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 91.0, 166.0, 59.0, 22.0 ],
													"text" : "random 3"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-9",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "bang" ],
													"patching_rect" : [ 91.0, 74.0, 42.0, 22.0 ],
													"text" : "edge~"
												}

											}
, 											{
												"box" : 												{
													"comment" : "trigger",
													"id" : "obj-41",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 38.0, 19.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "trigger from onsetfreeze",
													"id" : "obj-42",
													"index" : 2,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 462.0, 19.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "audio to dk.onsetfreeze~",
													"id" : "obj-44",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 549.0, 675.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-80", 1 ],
													"source" : [ "obj-14", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 0 ],
													"source" : [ "obj-15", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-76", 0 ],
													"source" : [ "obj-151", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-20", 0 ],
													"order" : 1,
													"source" : [ "obj-2", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-33", 0 ],
													"midpoints" : [ 100.5, 616.214285714285779, 227.5, 616.214285714285779 ],
													"order" : 0,
													"source" : [ "obj-2", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-17", 1 ],
													"source" : [ "obj-20", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-17", 0 ],
													"source" : [ "obj-20", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-29", 0 ],
													"source" : [ "obj-22", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-37", 1 ],
													"source" : [ "obj-29", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-39", 0 ],
													"order" : 1,
													"source" : [ "obj-3", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-44", 0 ],
													"midpoints" : [ 100.5, 524.509137834821331, 558.5, 524.509137834821331 ],
													"order" : 0,
													"source" : [ "obj-3", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-17", 1 ],
													"midpoints" : [ 227.5, 662.5, 126.5, 662.5 ],
													"order" : 0,
													"source" : [ "obj-33", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-17", 0 ],
													"midpoints" : [ 227.5, 662.5, 100.5, 662.5 ],
													"order" : 1,
													"source" : [ "obj-33", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-22", 0 ],
													"source" : [ "obj-35", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-73", 0 ],
													"source" : [ "obj-35", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-15", 0 ],
													"source" : [ "obj-37", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-39", 1 ],
													"source" : [ "obj-38", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-2", 0 ],
													"source" : [ "obj-39", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-38", 0 ],
													"midpoints" : [ 47.5, 476.436322893415081, 246.5, 476.436322893415081 ],
													"order" : 0,
													"source" : [ "obj-41", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-9", 0 ],
													"midpoints" : [ 47.5, 61.142857142857139, 100.5, 61.142857142857139 ],
													"order" : 1,
													"source" : [ "obj-41", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-20", 2 ],
													"midpoints" : [ 471.5, 569.73092215401789, 193.5, 569.73092215401789 ],
													"source" : [ "obj-42", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-151", 0 ],
													"source" : [ "obj-73", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-14", 0 ],
													"source" : [ "obj-76", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-80", 0 ],
													"source" : [ "obj-76", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-37", 0 ],
													"source" : [ "obj-80", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-35", 0 ],
													"source" : [ "obj-9", 0 ]
												}

											}
 ],
										"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
									}
,
									"patching_rect" : [ 250.0, 339.0, 79.0, 22.0 ],
									"text" : "p wurlyDrone"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-23",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 67.0, 444.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-26",
									"linecount" : 2,
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 5,
									"outlettype" : [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
									"patching_rect" : [ 67.0, 385.0, 364.0, 35.0 ],
									"text" : "dk.onsetfreeze~ @manual 1 @latch 1 @pretilt 30 @rolloff 9000 @gain 400 @feedback 80 @damping 100 @highpass 1 @early 1",
									"varname" : "dk.onsetfreeze~[1]"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"bubbleside" : 3,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-210",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 44.0, 204.0, 57.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "play audio"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-43",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 109.0, 293.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"args" : [ "@source", "GongDrumPerformance.wav" ],
									"bgmode" : 0,
									"border" : 0,
									"clickthrough" : 0,
									"enablehscroll" : 0,
									"enablevscroll" : 0,
									"id" : "obj-24",
									"lockeddragscroll" : 0,
									"lockedsize" : 0,
									"maxclass" : "bpatcher",
									"name" : "dk.demosound.maxpat",
									"numinlets" : 1,
									"numoutlets" : 5,
									"offset" : [ 0.0, 0.0 ],
									"outlettype" : [ "signal", "signal", "signal", "", "dictionary" ],
									"patching_rect" : [ 109.0, 179.0, 343.0, 90.0 ],
									"viewvisibility" : 1
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-6",
									"linecount" : 5,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 10.0, 66.0, 488.0, 74.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "Instead of using the internal onset detection you can instead set dk.onsetfreeze~ to manual mode and control it with your own processes. This can be useful for triggering freezes where there is upstream onset detection or other trigger-generating processes to create more complex effects like in this case where there are short bursts of frozen audio on certain attacks."
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpname.js",
									"id" : "obj-50",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.onsetfreeze~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 343.11199951171875, 57.599853515625 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-60",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "bang", "signal", "signal" ],
									"patching_rect" : [ 190.0, 293.0, 138.0, 22.0 ],
									"text" : "dk.onset~ @lockout 500"
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-211",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 63.0, 179.0, 20.0, 20.0 ],
									"rounded" : 60.0,
									"saved_attribute_attributes" : 									{
										"bgcolor" : 										{
											"expression" : "themecolor.lesson_step_circle"
										}

									}
,
									"text" : "1",
									"textcolor" : [ 0.34902, 0.34902, 0.34902, 1.0 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-43", 1 ],
									"order" : 0,
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-43", 0 ],
									"order" : 1,
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-60", 0 ],
									"source" : [ "obj-24", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 1 ],
									"source" : [ "obj-26", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 0 ],
									"source" : [ "obj-26", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-45", 1 ],
									"midpoints" : [ 335.25, 430.0, 442.64337158203125, 430.0, 442.64337158203125, 332.1824951171875, 319.5, 332.1824951171875 ],
									"source" : [ "obj-26", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 259.5, 373.0, 76.5, 373.0 ],
									"source" : [ "obj-45", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 166.5, 373.0, 76.5, 373.0 ],
									"source" : [ "obj-48", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 2 ],
									"midpoints" : [ 259.0, 323.636474609375, 421.5, 323.636474609375 ],
									"order" : 0,
									"source" : [ "obj-60", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-45", 0 ],
									"order" : 1,
									"source" : [ "obj-60", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-48", 0 ],
									"midpoints" : [ 259.0, 327.0, 166.5, 327.0 ],
									"order" : 2,
									"source" : [ "obj-60", 1 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 46.0, 234.0, 120.0, 22.0 ],
					"text" : "p \"manual triggering\"",
					"varname" : "manual triggering"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-2",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 0,
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 1,
							"revision" : 0,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 0.0, 26.0, 1028.0, 612.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"showontab" : 1,
						"assistshowspatchername" : 0,
						"commentary" : "",
						"showcommentary" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-6",
									"linecount" : 5,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 10.0, 66.0, 482.0, 74.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "The left-most inlet behaves just like it does on dk.onset~, taking messages for sensitivity, lockout etc... Depending on the input mode a filter is also applied to improve onset detection. The 2nd inlet lets you record different audio than you are using for the onset detection. This is ideal if you are using a combination of mics/sensors such as an Sensory Percussion sensor for onset detection and a DPA for audio analysis."
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpname.js",
									"id" : "obj-50",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.onsetfreeze~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 343.11199951171875, 57.599853515625 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-16",
									"maxclass" : "spectroscope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 570.0, 365.0, 169.0, 100.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-15",
									"maxclass" : "spectroscope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 316.0, 365.0, 169.0, 100.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "spectroscope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 60.0, 365.299999999999955, 169.0, 100.0 ]
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-2",
									"linecount" : 8,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 528.0, 39.0, 316.0, 123.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "The different input modes are as follows:\n0 = primary input (onset and recording)\n1 = SP sensor in primary input (onset and recording)\n2 = contact mic in primary input (onset and recording)\n3 = SP sensor + air microphone (secondary input)\n4 = contact mic + air microphone (secondary input)\n5 = primary input + secondary input (recording)\n6 = SP sensor + mic correction"
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-1",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 605.0, 469.0, 99.0, 36.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "SP sensor with mic correction"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-4",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 5,
									"outlettype" : [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
									"patching_rect" : [ 570.0, 324.0, 239.0, 22.0 ],
									"text" : "dk.onsetfreeze~ @input 6 @probability 100",
									"varname" : "dk.onsetfreeze~[2]"
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-12",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 743.0, 397.0, 145.0, 36.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "notice the difference in the frequency response"
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-11",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 361.0, 469.0, 83.0, 36.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "SP sensor + DPA 4060"
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-10",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 96.5, 469.299999999999955, 96.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "only SP sensor"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-9",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 5,
									"outlettype" : [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
									"patching_rect" : [ 316.0, 324.0, 239.0, 22.0 ],
									"text" : "dk.onsetfreeze~ @input 3 @probability 100",
									"varname" : "dk.onsetfreeze~[1]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-29",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 5,
									"outlettype" : [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
									"patching_rect" : [ 60.0, 324.0, 239.0, 22.0 ],
									"text" : "dk.onsetfreeze~ @input 1 @probability 100",
									"varname" : "dk.onsetfreeze~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-218",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 819.0, 324.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"args" : [ "@source", "Constanzo-PreparedSnare.wav" ],
									"bgmode" : 0,
									"border" : 0,
									"clickthrough" : 0,
									"enablehscroll" : 0,
									"enablevscroll" : 0,
									"id" : "obj-13",
									"lockeddragscroll" : 0,
									"lockedsize" : 0,
									"maxclass" : "bpatcher",
									"name" : "dk.demosound.maxpat",
									"numinlets" : 1,
									"numoutlets" : 5,
									"offset" : [ 0.0, 0.0 ],
									"outlettype" : [ "signal", "signal", "signal", "", "dictionary" ],
									"patching_rect" : [ 235.0, 188.0, 343.0, 90.0 ],
									"viewvisibility" : 1
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-218", 1 ],
									"order" : 0,
									"source" : [ "obj-13", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-218", 0 ],
									"order" : 1,
									"source" : [ "obj-13", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-29", 0 ],
									"order" : 2,
									"source" : [ "obj-13", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-4", 0 ],
									"order" : 0,
									"source" : [ "obj-13", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-9", 0 ],
									"order" : 1,
									"source" : [ "obj-13", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-9", 1 ],
									"order" : 2,
									"source" : [ "obj-13", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-3", 0 ],
									"source" : [ "obj-29", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-16", 0 ],
									"source" : [ "obj-4", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-15", 0 ],
									"source" : [ "obj-9", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 46.0, 289.0, 51.0, 22.0 ],
					"text" : "p inputs",
					"varname" : "inputs"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-3",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 0,
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 1,
							"revision" : 0,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 100.0, 113.0, 1028.0, 612.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"showontab" : 1,
						"assistshowspatchername" : 0,
						"commentary" : "",
						"showcommentary" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-29",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 2,
									"outlettype" : [ "signal", "signal" ],
									"patcher" : 									{
										"fileversion" : 1,
										"appversion" : 										{
											"major" : 9,
											"minor" : 1,
											"revision" : 0,
											"architecture" : "x64",
											"modernui" : 1
										}
,
										"classnamespace" : "box",
										"rect" : [ 59.0, 106.0, 564.0, 366.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-3",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 395.0, 58.0, 129.0, 33.0 ],
													"text" : "create short blips and pane them randomly"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-226",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "signal" ],
													"patching_rect" : [ 192.0, 222.0, 294.0, 22.0 ],
													"text" : "dk.convolver~ rev_spring_medium_dark.wav @gain 4"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-209",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 5,
													"outlettype" : [ "signal", "signal", "signal", "signal", "signal" ],
													"patching_rect" : [ 49.0, 223.0, 112.0, 22.0 ],
													"text" : "dk.sift~ @manual 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 134.0, 163.0, 47.0, 22.0 ],
													"text" : "*~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-19",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 49.0, 163.0, 47.0, 22.0 ],
													"text" : "*~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-84",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 162.0, 104.0, 362.0, 22.0 ],
													"text" : "dk.triggershape~ @attack 5 @release 150 @curve 75 @scale 150"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-23",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 49.0, 37.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-24",
													"index" : 2,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 134.0, 36.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-25",
													"index" : 3,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 260.0, 36.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-26",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 49.0, 309.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-27",
													"index" : 2,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 192.0, 308.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-209", 0 ],
													"order" : 1,
													"source" : [ "obj-19", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-226", 0 ],
													"order" : 0,
													"source" : [ "obj-19", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-209", 0 ],
													"order" : 1,
													"source" : [ "obj-2", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-226", 0 ],
													"order" : 0,
													"source" : [ "obj-2", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-26", 0 ],
													"source" : [ "obj-209", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-27", 0 ],
													"source" : [ "obj-209", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-26", 0 ],
													"order" : 1,
													"source" : [ "obj-226", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-27", 0 ],
													"order" : 0,
													"source" : [ "obj-226", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-19", 0 ],
													"source" : [ "obj-23", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-2", 0 ],
													"source" : [ "obj-24", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-209", 2 ],
													"order" : 1,
													"source" : [ "obj-25", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-84", 0 ],
													"order" : 0,
													"source" : [ "obj-25", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-19", 1 ],
													"order" : 1,
													"source" : [ "obj-84", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-2", 1 ],
													"order" : 0,
													"source" : [ "obj-84", 0 ]
												}

											}
 ],
										"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
									}
,
									"patching_rect" : [ 31.0, 397.0, 155.5, 22.0 ],
									"text" : "p freezeGrains"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-22",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 2,
									"outlettype" : [ "signal", "signal" ],
									"patcher" : 									{
										"fileversion" : 1,
										"appversion" : 										{
											"major" : 9,
											"minor" : 1,
											"revision" : 0,
											"architecture" : "x64",
											"modernui" : 1
										}
,
										"classnamespace" : "box",
										"rect" : [ 59.0, 106.0, 732.0, 432.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-3",
													"linecount" : 3,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 178.0, 168.5, 117.0, 47.0 ],
													"text" : "enable timestretch randomly to create different timbre"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 533.0, 232.0, 150.0, 33.0 ],
													"text" : "create random breakbeat based on onsets"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-245",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 121.0, 275.0, 55.0, 22.0 ],
													"text" : "pipe 250"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-244",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "int", "int" ],
													"patching_rect" : [ 121.0, 228.0, 93.0, 22.0 ],
													"text" : "t 0 i"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-243",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 121.0, 322.0, 115.0, 22.0 ],
													"text" : "prepend timestretch"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-242",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 121.0, 181.0, 44.0, 22.0 ],
													"text" : "decide"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-241",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "bang" ],
													"patching_rect" : [ 121.0, 134.0, 42.0, 22.0 ],
													"text" : "edge~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-239",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 4,
													"outlettype" : [ "", "signal", "", "signal" ],
													"patching_rect" : [ 37.0, 87.0, 151.0, 22.0 ],
													"text" : "dk.probability~ 40"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-231",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 253.0, 322.0, 141.0, 22.0 ],
													"text" : "gate~ 1 1 @ramptime 20"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-233",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 412.0, 275.0, 278.0, 22.0 ],
													"text" : "dk.triggerdelay~ @delay 1166 583 291 194 146 73"
												}

											}
, 											{
												"box" : 												{
													"hidden" : 1,
													"id" : "obj-234",
													"maxclass" : "newobj",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patcher" : 													{
														"fileversion" : 1,
														"appversion" : 														{
															"major" : 9,
															"minor" : 1,
															"revision" : 0,
															"architecture" : "x64",
															"modernui" : 1
														}
,
														"classnamespace" : "box",
														"rect" : [ 59.0, 106.0, 275.0, 300.0 ],
														"gridsize" : [ 15.0, 15.0 ],
														"assistshowspatchername" : 0,
														"commentary" : "",
														"showcommentary" : 0,
														"boxes" : [ 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-88",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 5,
																	"outlettype" : [ "", "", "", "", "" ],
																	"patching_rect" : [ 41.0, 135.130029399999955, 61.0, 22.0 ],
																	"text" : "regexp .*/"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-89",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 62.0, 182.195044099999933, 110.0, 22.0 ],
																	"text" : "prepend readfolder"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-91",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 41.0, 41.0, 173.0, 22.0 ],
																	"text" : "loadmess 0001-AmenKick.wav"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-93",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 41.0, 88.065014699999978, 77.0, 22.0 ],
																	"text" : "absolutepath"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "",
																	"id" : "obj-14",
																	"index" : 1,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 62.0, 229.260058799999911, 30.0, 30.0 ]
																}

															}
 ],
														"lines" : [ 															{
																"patchline" : 																{
																	"destination" : [ "obj-89", 0 ],
																	"source" : [ "obj-88", 2 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-14", 0 ],
																	"source" : [ "obj-89", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-93", 0 ],
																	"source" : [ "obj-91", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-88", 0 ],
																	"source" : [ "obj-93", 0 ]
																}

															}
 ],
														"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
													}
,
													"patching_rect" : [ 420.0, 322.0, 88.0, 22.0 ],
													"text" : "p loadSamples"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-17",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 37.0, 32.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-18",
													"index" : 2,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 253.0, 32.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-20",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 81.0, 369.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-21",
													"index" : 2,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 121.0, 369.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-231", 1 ],
													"midpoints" : [ 46.5, 74.424072265625, 384.5, 74.424072265625 ],
													"order" : 1,
													"source" : [ "obj-17", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-233", 0 ],
													"midpoints" : [ 46.5, 74.546096801757812, 421.5, 74.546096801757812 ],
													"order" : 0,
													"source" : [ "obj-17", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-239", 0 ],
													"order" : 2,
													"source" : [ "obj-17", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-231", 0 ],
													"source" : [ "obj-18", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-21", 0 ],
													"midpoints" : [ 262.5, 356.5, 130.5, 356.5 ],
													"source" : [ "obj-231", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-231", 1 ],
													"midpoints" : [ 421.5, 309.5, 384.5, 309.5 ],
													"source" : [ "obj-233", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-21", 0 ],
													"midpoints" : [ 429.5, 356.5, 130.5, 356.5 ],
													"source" : [ "obj-234", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-20", 0 ],
													"order" : 1,
													"source" : [ "obj-239", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-241", 0 ],
													"order" : 0,
													"source" : [ "obj-239", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-242", 0 ],
													"source" : [ "obj-241", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-244", 0 ],
													"source" : [ "obj-242", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-21", 0 ],
													"source" : [ "obj-243", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-243", 0 ],
													"midpoints" : [ 204.5, 308.164276123046875, 130.5, 308.164276123046875 ],
													"source" : [ "obj-244", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-245", 0 ],
													"source" : [ "obj-244", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-243", 0 ],
													"source" : [ "obj-245", 0 ]
												}

											}
 ],
										"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
									}
,
									"patching_rect" : [ 491.0, 304.0, 77.0, 22.0 ],
									"text" : "p drumDelay"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-16",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 451.0, 397.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-15",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 2,
									"outlettype" : [ "signal", "signal" ],
									"patcher" : 									{
										"fileversion" : 1,
										"appversion" : 										{
											"major" : 9,
											"minor" : 1,
											"revision" : 0,
											"architecture" : "x64",
											"modernui" : 1
										}
,
										"classnamespace" : "box",
										"rect" : [ 59.0, 106.0, 484.0, 701.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-2",
													"linecount" : 3,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 242.0, 47.0, 150.0, 47.0 ],
													"text" : "create random bursts which are sent into a \"reverb\" dk.onsetfreeze~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-10",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 54.0, 83.0, 70.0, 22.0 ],
													"text" : "gate~ 1 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-64",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "bang" ],
													"patching_rect" : [ 54.0, 173.0, 216.0, 22.0 ],
													"text" : "t b b"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-47",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "float" ],
													"patching_rect" : [ 54.0, 441.0, 216.0, 22.0 ],
													"text" : "* 1."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-49",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 251.0, 397.0, 120.0, 22.0 ],
													"text" : "expr ((1 - $i1) * 2) - 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-51",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 54.0, 486.0, 31.0, 22.0 ],
													"text" : "sig~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-52",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "signal" ],
													"patching_rect" : [ 54.0, 531.0, 132.0, 22.0 ],
													"text" : "groove~ wurly @loop 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-57",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 251.0, 352.0, 44.0, 22.0 ],
													"text" : "decide"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-60",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 88.0, 352.0, 153.0, 22.0 ],
													"text" : "random @range -0.01 0.01"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-29",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "float" ],
													"patching_rect" : [ 54.0, 397.0, 52.5, 22.0 ],
													"text" : "+ 0."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-76",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "float", "bang" ],
													"patching_rect" : [ 54.0, 307.0, 52.5, 22.0 ],
													"text" : "t f b"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-61",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 54.0, 262.0, 121.0, 22.0 ],
													"text" : "expr (pow(2\\, $f1 - 2))"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-30",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 54.0, 217.0, 59.0, 22.0 ],
													"text" : "random 3"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-63",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "bang" ],
													"patching_rect" : [ 54.0, 128.0, 42.0, 22.0 ],
													"text" : "edge~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-175",
													"linecount" : 2,
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 5,
													"outlettype" : [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
													"patching_rect" : [ 54.0, 576.0, 371.0, 35.0 ],
													"text" : "dk.onsetfreeze~ @manual 1 @latch 1 @pretilt 30 @rolloff 9000 @gain 250 @feedback 80 @damping 100 @highpass 1 @early 1",
													"varname" : "dk.onsetfreeze~[1]"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-11",
													"index" : 2,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 156.0, 21.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-12",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 105.0, 21.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-13",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 54.0, 637.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-14",
													"index" : 2,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 142.0, 637.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-175", 2 ],
													"midpoints" : [ 63.5, 117.862045288085938, 415.5, 117.862045288085938 ],
													"order" : 0,
													"source" : [ "obj-10", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-63", 0 ],
													"order" : 1,
													"source" : [ "obj-10", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-10", 0 ],
													"midpoints" : [ 165.5, 67.0, 63.5, 67.0 ],
													"source" : [ "obj-11", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-10", 1 ],
													"source" : [ "obj-12", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-13", 0 ],
													"source" : [ "obj-175", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-14", 0 ],
													"source" : [ "obj-175", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-47", 0 ],
													"source" : [ "obj-29", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-61", 0 ],
													"source" : [ "obj-30", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-51", 0 ],
													"source" : [ "obj-47", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-47", 1 ],
													"source" : [ "obj-49", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-52", 0 ],
													"source" : [ "obj-51", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-175", 0 ],
													"source" : [ "obj-52", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-49", 0 ],
													"source" : [ "obj-57", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-29", 1 ],
													"source" : [ "obj-60", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-76", 0 ],
													"source" : [ "obj-61", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-64", 0 ],
													"source" : [ "obj-63", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-30", 0 ],
													"source" : [ "obj-64", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-57", 0 ],
													"source" : [ "obj-64", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-29", 0 ],
													"source" : [ "obj-76", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-60", 0 ],
													"source" : [ "obj-76", 1 ]
												}

											}
 ],
										"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
									}
,
									"patching_rect" : [ 896.0, 346.0, 69.0, 22.0 ],
									"text" : "p padStabs",
									"varname" : "patcher"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-9",
									"maxclass" : "live.text",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 946.0, 244.0, 53.0, 22.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_enum" : [ "val1", "val2" ],
											"parameter_initial" : [ 1.0 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.text[8]",
											"parameter_mmax" : 1,
											"parameter_modmode" : 0,
											"parameter_shortname" : "live.text",
											"parameter_type" : 2
										}

									}
,
									"text" : "stabs",
									"texton" : "stabs",
									"varname" : "live.text[4]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-8",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 31.0, 295.0, 141.0, 22.0 ],
									"text" : "gate~ 1 1 @ramptime 50"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-7",
									"maxclass" : "live.text",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 31.0, 244.0, 53.0, 22.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_enum" : [ "val1", "val2" ],
											"parameter_initial" : [ 1.0 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.text[7]",
											"parameter_mmax" : 1,
											"parameter_modmode" : 0,
											"parameter_shortname" : "live.text",
											"parameter_type" : 2
										}

									}
,
									"text" : "grains",
									"texton" : "grains",
									"varname" : "live.text[3]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-232",
									"maxclass" : "live.text",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 549.0, 244.0, 53.0, 22.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_enum" : [ "val1", "val2" ],
											"parameter_initial" : [ 1.0 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.text[1]",
											"parameter_mmax" : 1,
											"parameter_modmode" : 0,
											"parameter_shortname" : "live.text",
											"parameter_type" : 2
										}

									}
,
									"text" : "drums",
									"texton" : "drums",
									"varname" : "live.text[2]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-235",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 549.0, 539.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"args" : [ "@speed", 80, "@voices", 2 ],
									"bgmode" : 0,
									"border" : 0,
									"clickthrough" : 0,
									"enablehscroll" : 0,
									"enablevscroll" : 0,
									"id" : "obj-236",
									"lockeddragscroll" : 0,
									"lockedsize" : 0,
									"maxclass" : "bpatcher",
									"name" : "dk.sampler~.maxpat",
									"numinlets" : 1,
									"numoutlets" : 2,
									"offset" : [ 0.0, 0.0 ],
									"outlettype" : [ "signal", "signal" ],
									"patching_rect" : [ 549.0, 346.0, 322.0, 169.0 ],
									"viewvisibility" : 1
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-228",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patcher" : 									{
										"fileversion" : 1,
										"appversion" : 										{
											"major" : 9,
											"minor" : 1,
											"revision" : 0,
											"architecture" : "x64",
											"modernui" : 1
										}
,
										"classnamespace" : "box",
										"rect" : [ 59.0, 106.0, 704.0, 623.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-226",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "signal" ],
													"patching_rect" : [ 68.0, 506.0, 301.0, 22.0 ],
													"text" : "dk.convolver~ rev_spring_medium_bright.wav @gain 4"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-27",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 156.0, 364.0, 40.0, 22.0 ],
													"text" : "*~ 0.1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-26",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 156.0, 316.0, 82.0, 22.0 ],
													"text" : "overdrive~ 60"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-13",
													"index" : 3,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 628.0, 23.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-6",
													"linecount" : 3,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 475.0, 263.0, 149.0, 47.0 ],
													"text" : "use spectral shape to add dynamic modulation to mangrove parameters"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-40",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 156.0, 223.0, 85.0, 22.0 ],
													"text" : "prepend curve"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-35",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 284.0, 223.0, 69.0, 22.0 ],
													"text" : "prepend air"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-5",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 411.0, 223.0, 87.0, 22.0 ],
													"text" : "prepend barrel"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-4",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "", "" ],
													"patching_rect" : [ 156.0, 80.0, 437.0, 22.0 ],
													"text" : "dk.spectralshapert~ @history 80 @select skewness percentilemid percentilehigh"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-37",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 3,
													"outlettype" : [ "float", "float", "float" ],
													"patching_rect" : [ 156.0, 128.0, 274.0, 22.0 ],
													"text" : "unpack f f f"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-25",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 284.0, 176.0, 114.0, 22.0 ],
													"text" : "scale 60. 100. -1. 1."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-29",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 411.0, 176.0, 114.0, 22.0 ],
													"text" : "scale 60. 100. -1. 1."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-31",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 156.0, 176.0, 98.0, 22.0 ],
													"text" : "scale -4. 4. 1. -1."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-18",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 34.0, 459.0, 141.0, 22.0 ],
													"text" : "gate~ 1 1 @ramptime 50"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-3",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 223.0, 364.0, 302.0, 22.0 ],
													"text" : "dk.triggershape~ @attack 5 @hold 100 @release 2500"
												}

											}
, 											{
												"box" : 												{
													"fontsize" : 12.0,
													"id" : "obj-51",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 156.0, 411.0, 86.0, 22.0 ],
													"text" : "*~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-19",
													"maxclass" : "newobj",
													"numinlets" : 7,
													"numoutlets" : 6,
													"outlettype" : [ "signal", "signal", "signal", "signal", "signal", "" ],
													"patching_rect" : [ 156.0, 271.0, 302.0, 22.0 ],
													"text" : "dk.mangrove~ @ramptime 10 @frequency 130.812783",
													"varname" : "dk.mangrove~"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-42",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 34.0, 23.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-43",
													"index" : 2,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 156.0, 23.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-44",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 34.0, 557.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 0 ],
													"midpoints" : [ 637.5, 345.751983642578125, 232.5, 345.751983642578125 ],
													"source" : [ "obj-13", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-226", 0 ],
													"order" : 0,
													"source" : [ "obj-18", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-44", 0 ],
													"order" : 1,
													"source" : [ "obj-18", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-26", 0 ],
													"source" : [ "obj-19", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-44", 0 ],
													"source" : [ "obj-226", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-35", 0 ],
													"source" : [ "obj-25", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-27", 0 ],
													"source" : [ "obj-26", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-51", 0 ],
													"source" : [ "obj-27", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-5", 0 ],
													"source" : [ "obj-29", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-51", 1 ],
													"source" : [ "obj-3", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-40", 0 ],
													"source" : [ "obj-31", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-19", 0 ],
													"midpoints" : [ 293.5, 258.0, 165.5, 258.0 ],
													"source" : [ "obj-35", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-25", 0 ],
													"source" : [ "obj-37", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-29", 0 ],
													"source" : [ "obj-37", 2 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-31", 0 ],
													"source" : [ "obj-37", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-37", 0 ],
													"source" : [ "obj-4", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-19", 0 ],
													"source" : [ "obj-40", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-18", 0 ],
													"source" : [ "obj-42", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-4", 0 ],
													"source" : [ "obj-43", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-19", 0 ],
													"midpoints" : [ 420.5, 258.0, 165.5, 258.0 ],
													"source" : [ "obj-5", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-18", 1 ],
													"source" : [ "obj-51", 0 ]
												}

											}
 ],
										"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
									}
,
									"patching_rect" : [ 451.0, 346.0, 59.0, 22.0 ],
									"text" : "p bass"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-229",
									"maxclass" : "live.text",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 416.0, 244.0, 53.0, 22.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_enum" : [ "val1", "val2" ],
											"parameter_initial" : [ 1.0 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.text[6]",
											"parameter_mmax" : 1,
											"parameter_modmode" : 0,
											"parameter_shortname" : "live.text",
											"parameter_type" : 2
										}

									}
,
									"text" : "bass",
									"texton" : "bass",
									"varname" : "live.text[1]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-181",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "signal", "signal" ],
									"patching_rect" : [ 335.0, 295.0, 94.0, 22.0 ],
									"text" : "dk.triggercloud~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-198",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "bang", "signal", "signal" ],
									"patching_rect" : [ 283.0, 244.0, 61.0, 22.0 ],
									"text" : "dk.onset~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-173",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 896.0, 397.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-101",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 192.0, 244.0, 54.0, 22.0 ],
									"text" : "*~ 0.555"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-102",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 192.0, 288.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-137",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 31.0, 448.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"args" : [ "@source", "WurlitzerLoopHigh.wav" ],
									"bgmode" : 0,
									"border" : 0,
									"clickthrough" : 0,
									"enablehscroll" : 0,
									"enablevscroll" : 0,
									"id" : "obj-138",
									"lockeddragscroll" : 0,
									"lockedsize" : 0,
									"maxclass" : "bpatcher",
									"name" : "dk.demosound.maxpat",
									"numinlets" : 1,
									"numoutlets" : 5,
									"offset" : [ 0.0, 0.0 ],
									"outlettype" : [ "signal", "signal", "signal", "", "dictionary" ],
									"patching_rect" : [ 153.0, 125.0, 343.0, 90.0 ],
									"viewvisibility" : 1
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-139",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 5,
									"outlettype" : [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
									"patching_rect" : [ 31.0, 346.0, 292.0, 22.0 ],
									"text" : "dk.onsetfreeze~ @attack 5 @release 150 @curve 75",
									"varname" : "dk.onsetfreeze~[2]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-1",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 10.0, 66.0, 482.0, 33.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "In this example multiple instances of dk.onsetfreeze~ are being used to create glitchy and granular atmosphere behind a breakbeat and bassline."
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpname.js",
									"id" : "obj-50",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.onsetfreeze~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 343.11199951171875, 57.599853515625 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-102", 1 ],
									"order" : 0,
									"source" : [ "obj-101", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-102", 0 ],
									"order" : 1,
									"source" : [ "obj-101", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-101", 0 ],
									"midpoints" : [ 162.5, 229.5, 201.5, 229.5 ],
									"order" : 2,
									"source" : [ "obj-138", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-198", 0 ],
									"midpoints" : [ 162.5, 229.5, 292.5, 229.5 ],
									"order" : 1,
									"source" : [ "obj-138", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-228", 1 ],
									"midpoints" : [ 162.5, 229.711517333984375, 480.5, 229.711517333984375 ],
									"order" : 0,
									"source" : [ "obj-138", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-8", 1 ],
									"order" : 3,
									"source" : [ "obj-138", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-29", 1 ],
									"source" : [ "obj-139", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-29", 0 ],
									"source" : [ "obj-139", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-173", 1 ],
									"source" : [ "obj-15", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-173", 0 ],
									"source" : [ "obj-15", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-139", 2 ],
									"midpoints" : [ 344.5, 331.5, 313.5, 331.5 ],
									"order" : 0,
									"source" : [ "obj-181", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-29", 2 ],
									"midpoints" : [ 344.5, 383.289398193359375, 177.0, 383.289398193359375 ],
									"order" : 1,
									"source" : [ "obj-181", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-139", 2 ],
									"order" : 3,
									"source" : [ "obj-198", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-15", 0 ],
									"midpoints" : [ 313.5, 284.949859619140625, 905.5, 284.949859619140625 ],
									"order" : 0,
									"source" : [ "obj-198", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-181", 0 ],
									"midpoints" : [ 313.5, 284.782745361328125, 344.5, 284.782745361328125 ],
									"order" : 2,
									"source" : [ "obj-198", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-22", 0 ],
									"midpoints" : [ 313.5, 285.0, 500.5, 285.0 ],
									"order" : 1,
									"source" : [ "obj-198", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-29", 2 ],
									"midpoints" : [ 313.5, 383.097930908203125, 177.0, 383.097930908203125 ],
									"order" : 4,
									"source" : [ "obj-198", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-228", 2 ],
									"source" : [ "obj-22", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-236", 0 ],
									"source" : [ "obj-22", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-16", 1 ],
									"order" : 0,
									"source" : [ "obj-228", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-16", 0 ],
									"order" : 1,
									"source" : [ "obj-228", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-228", 0 ],
									"midpoints" : [ 425.5, 271.92486572265625, 460.5, 271.92486572265625 ],
									"source" : [ "obj-229", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-22", 1 ],
									"source" : [ "obj-232", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-235", 1 ],
									"midpoints" : [ 861.5, 527.099999999999909, 584.5, 527.099999999999909 ],
									"source" : [ "obj-236", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-235", 0 ],
									"source" : [ "obj-236", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-137", 1 ],
									"midpoints" : [ 177.0, 433.5, 66.5, 433.5 ],
									"source" : [ "obj-29", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-137", 0 ],
									"source" : [ "obj-29", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-8", 0 ],
									"source" : [ "obj-7", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-139", 0 ],
									"source" : [ "obj-8", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-15", 1 ],
									"source" : [ "obj-9", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 46.0, 330.0, 116.0, 22.0 ],
					"text" : "p \"musical example\"",
					"varname" : "musical example"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-1",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 0,
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 1,
							"revision" : 0,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 0.0, 26.0, 1028.0, 612.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"showontab" : 1,
						"assistshowspatchername" : 0,
						"commentary" : "",
						"showcommentary" : 0,
						"boxes" : [  ],
						"lines" : [  ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 46.0, 378.0, 25.0, 22.0 ],
					"text" : "p ?"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-38",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 0,
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 1,
							"revision" : 0,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 0.0, 26.0, 1028.0, 612.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"showontab" : 1,
						"assistshowspatchername" : 0,
						"commentary" : "",
						"showcommentary" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-121",
									"maxclass" : "toggle",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 490.0, 309.0, 24.0, 24.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_enum" : [ "off", "on" ],
											"parameter_initial" : [ 1.0 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "toggle[4]",
											"parameter_mmax" : 1,
											"parameter_modmode" : 0,
											"parameter_shortname" : "toggle[4]",
											"parameter_type" : 2
										}

									}
,
									"varname" : "toggle"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-151",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 490.0, 360.0, 51.0, 22.0 ],
									"text" : "latch $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-147",
									"maxclass" : "number",
									"minimum" : 1,
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "bang" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 605.0, 310.0, 50.0, 22.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-148",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 605.0, 360.0, 55.0, 22.0 ],
									"text" : "every $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-149",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 671.0, 360.0, 80.0, 22.0 ],
									"text" : "probability $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-150",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 671.0, 297.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 100 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[98]",
											"parameter_mmax" : 100.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "probability",
											"parameter_type" : 0,
											"parameter_unitstyle" : 5
										}

									}
,
									"varname" : "live.dial[29]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 209.5, 360.0, 35.0, 22.0 ],
									"text" : "clear"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-212",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 733.0, 301.0, 99.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "adjust probability"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"bubbleside" : 3,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-210",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 44.0, 204.0, 57.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "play audio"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-208",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 429.0, 360.0, 48.0, 22.0 ],
									"text" : "gain $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-209",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 429.0, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 100 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[75]",
											"parameter_mmax" : 300.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "gain",
											"parameter_type" : 0,
											"parameter_unitstyle" : 5
										}

									}
,
									"varname" : "live.dial[46]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-62",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 351.0, 360.0, 63.0, 22.0 ],
									"text" : "lockout $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-67",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 351.0, 297.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_exponent" : 3.0,
											"parameter_initial" : [ 60 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[90]",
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
, 							{
								"box" : 								{
									"id" : "obj-69",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 267.0, 297.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 50 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[91]",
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
, 							{
								"box" : 								{
									"id" : "obj-71",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 267.0, 360.0, 77.0, 22.0 ],
									"text" : "sensitivity $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-54",
									"maxclass" : "meter~",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "float" ],
									"patching_rect" : [ 198.0, 449.0, 58.0, 100.0 ]
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-55",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 405.0, 553.0, 34.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "gate"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-56",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 294.0, 553.0, 45.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "trigger"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-58",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 372.0, 449.0, 100.0, 100.0 ],
									"range" : [ 0.0, 1.0 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-59",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 266.0, 449.0, 100.0, 100.0 ],
									"range" : [ 0.0, 1.0 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-42",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 144.0, 292.0, 47.0, 22.0 ],
									"text" : "*~ 0.35"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-43",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 144.0, 337.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-23",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 109.0, 449.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"args" : [ "@source", "Ferreira-BeatBoxing.wav" ],
									"bgmode" : 0,
									"border" : 0,
									"clickthrough" : 0,
									"enablehscroll" : 0,
									"enablevscroll" : 0,
									"id" : "obj-24",
									"lockeddragscroll" : 0,
									"lockedsize" : 0,
									"maxclass" : "bpatcher",
									"name" : "dk.demosound.maxpat",
									"numinlets" : 1,
									"numoutlets" : 5,
									"offset" : [ 0.0, 0.0 ],
									"outlettype" : [ "signal", "signal", "signal", "", "dictionary" ],
									"patching_rect" : [ 109.0, 179.0, 343.0, 90.0 ],
									"viewvisibility" : 1
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-26",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 5,
									"outlettype" : [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
									"patching_rect" : [ 109.0, 404.0, 282.0, 22.0 ],
									"text" : "dk.onsetfreeze~ @latch 1",
									"varname" : "dk.onsetfreeze~[1]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-6",
									"linecount" : 3,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 10.0, 66.0, 512.0, 47.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "You can set a probability for an onset to go through as a % or you can set it so every nth onset goes through. Combining both will mean that every nth step will have a % of a chance of happening."
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpname.js",
									"id" : "obj-50",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.onsetfreeze~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 343.11199951171875, 57.599853515625 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-213",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 841.0, 311.0, 20.0, 20.0 ],
									"rounded" : 60.0,
									"saved_attribute_attributes" : 									{
										"bgcolor" : 										{
											"expression" : "themecolor.lesson_step_circle"
										}

									}
,
									"text" : "2",
									"textcolor" : [ 0.34902, 0.34902, 0.34902, 1.0 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-211",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 63.0, 179.0, 20.0, 20.0 ],
									"rounded" : 60.0,
									"saved_attribute_attributes" : 									{
										"bgcolor" : 										{
											"expression" : "themecolor.lesson_step_circle"
										}

									}
,
									"text" : "1",
									"textcolor" : [ 0.34902, 0.34902, 0.34902, 1.0 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-151", 0 ],
									"source" : [ "obj-121", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-148", 0 ],
									"source" : [ "obj-147", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 614.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-148", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 680.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-149", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-149", 0 ],
									"source" : [ "obj-150", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 499.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-151", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 438.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-208", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-208", 0 ],
									"source" : [ "obj-209", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"order" : 1,
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-42", 0 ],
									"order" : 0,
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 1 ],
									"source" : [ "obj-26", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 0 ],
									"source" : [ "obj-26", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-54", 0 ],
									"source" : [ "obj-26", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-58", 0 ],
									"source" : [ "obj-26", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-59", 0 ],
									"source" : [ "obj-26", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 219.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-3", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-43", 1 ],
									"order" : 0,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-43", 0 ],
									"order" : 1,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 360.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-62", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-62", 0 ],
									"source" : [ "obj-67", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-71", 0 ],
									"source" : [ "obj-69", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 276.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-71", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 46.0, 194.0, 130.0, 22.0 ],
					"text" : "p \"probability vs every\"",
					"varname" : "probability vs every"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-37",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 0,
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 1,
							"revision" : 0,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 0.0, 26.0, 1028.0, 612.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"showontab" : 1,
						"assistshowspatchername" : 0,
						"commentary" : "",
						"showcommentary" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-11",
									"maxclass" : "toggle",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 691.5, 309.0, 24.0, 24.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-1",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 691.5, 360.0, 69.0, 22.0 ],
									"text" : "overdub $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 209.5, 360.0, 35.0, 22.0 ],
									"text" : "clear"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-212",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 808.0, 301.0, 97.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "adjust parameters"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"bubbleside" : 3,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-210",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 44.0, 204.0, 57.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "play audio"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-205",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 771.0, 360.0, 59.0, 22.0 ],
									"text" : "freeze $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-206",
									"maxclass" : "toggle",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 771.0, 309.0, 24.0, 24.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-200",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 603.5, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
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
, 							{
								"box" : 								{
									"id" : "obj-201",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 603.5, 360.0, 74.0, 22.0 ],
									"text" : "feedback $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-73",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 530.5, 360.0, 65.0, 22.0 ],
									"text" : "release $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-74",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 474.5, 360.0, 48.0, 22.0 ],
									"text" : "hold $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-78",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 409.5, 360.0, 57.0, 22.0 ],
									"text" : "attack $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-79",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 530.5, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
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
, 							{
								"box" : 								{
									"id" : "obj-80",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 474.5, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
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
, 							{
								"box" : 								{
									"id" : "obj-81",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 409.5, 297.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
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
, 							{
								"box" : 								{
									"id" : "obj-62",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 338.5, 360.0, 63.0, 22.0 ],
									"text" : "lockout $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-67",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 338.5, 297.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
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
, 							{
								"box" : 								{
									"id" : "obj-69",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 254.5, 297.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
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
, 							{
								"box" : 								{
									"id" : "obj-71",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 254.5, 360.0, 77.0, 22.0 ],
									"text" : "sensitivity $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-54",
									"maxclass" : "meter~",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "float" ],
									"patching_rect" : [ 198.0, 449.0, 58.0, 100.0 ]
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-55",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 405.0, 553.0, 34.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "gate"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-56",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 294.0, 553.0, 45.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "trigger"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-58",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 372.0, 449.0, 100.0, 100.0 ],
									"range" : [ 0.0, 1.0 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-59",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 266.0, 449.0, 100.0, 100.0 ],
									"range" : [ 0.0, 1.0 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-42",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 144.0, 292.0, 47.0, 22.0 ],
									"text" : "*~ 0.25"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-43",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 144.0, 337.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-23",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 109.0, 449.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"args" : [ "@source", "Brew-AcousticGuitar.wav" ],
									"bgmode" : 0,
									"border" : 0,
									"clickthrough" : 0,
									"enablehscroll" : 0,
									"enablevscroll" : 0,
									"id" : "obj-24",
									"lockeddragscroll" : 0,
									"lockedsize" : 0,
									"maxclass" : "bpatcher",
									"name" : "dk.demosound.maxpat",
									"numinlets" : 1,
									"numoutlets" : 5,
									"offset" : [ 0.0, 0.0 ],
									"outlettype" : [ "signal", "signal", "signal", "", "dictionary" ],
									"patching_rect" : [ 109.0, 179.0, 343.0, 90.0 ],
									"viewvisibility" : 1
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-26",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 5,
									"outlettype" : [ "signal", "signal", "multichannelsignal", "signal", "signal" ],
									"patching_rect" : [ 109.0, 404.0, 282.0, 22.0 ],
									"text" : "dk.onsetfreeze~",
									"varname" : "dk.onsetfreeze~[1]"
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpdetails.js",
									"id" : "obj-91",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.onsetfreeze~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 535.0, 145.0 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-213",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 916.0, 311.0, 20.0, 20.0 ],
									"rounded" : 60.0,
									"saved_attribute_attributes" : 									{
										"bgcolor" : 										{
											"expression" : "themecolor.lesson_step_circle"
										}

									}
,
									"text" : "2",
									"textcolor" : [ 0.34902, 0.34902, 0.34902, 1.0 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-211",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 63.0, 179.0, 20.0, 20.0 ],
									"rounded" : 60.0,
									"saved_attribute_attributes" : 									{
										"bgcolor" : 										{
											"expression" : "themecolor.lesson_step_circle"
										}

									}
,
									"text" : "1",
									"textcolor" : [ 0.34902, 0.34902, 0.34902, 1.0 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 701.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-1", 0 ],
									"source" : [ "obj-11", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-201", 0 ],
									"source" : [ "obj-200", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 613.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-201", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 780.5, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-205", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-205", 0 ],
									"source" : [ "obj-206", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"order" : 1,
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-42", 0 ],
									"order" : 0,
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 1 ],
									"source" : [ "obj-26", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 0 ],
									"source" : [ "obj-26", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-54", 0 ],
									"source" : [ "obj-26", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-58", 0 ],
									"source" : [ "obj-26", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-59", 0 ],
									"source" : [ "obj-26", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 219.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-3", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-43", 1 ],
									"order" : 0,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-43", 0 ],
									"order" : 1,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 348.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-62", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-62", 0 ],
									"source" : [ "obj-67", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-71", 0 ],
									"source" : [ "obj-69", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 264.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-71", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 540.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-73", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 484.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-74", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"midpoints" : [ 419.0, 393.0, 118.5, 393.0 ],
									"source" : [ "obj-78", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-73", 0 ],
									"source" : [ "obj-79", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-74", 0 ],
									"source" : [ "obj-80", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-78", 0 ],
									"source" : [ "obj-81", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 46.0, 20.0, 47.0, 22.0 ],
					"text" : "p basic",
					"varname" : "basic"
				}

			}
 ],
		"lines" : [  ],
		"parameters" : 		{
			"obj-2::obj-13::obj-43" : [ "live.gain~[7]", "live.gain~[1]", 0 ],
			"obj-2::obj-29::obj-119::obj-144::obj-54::obj-10" : [ "highPass[69]", "highPass", 0 ],
			"obj-2::obj-29::obj-119::obj-144::obj-54::obj-12" : [ "fdnGain[69]", "fdnGain", 0 ],
			"obj-2::obj-29::obj-119::obj-144::obj-54::obj-2" : [ "early[70]", "early", 0 ],
			"obj-2::obj-29::obj-119::obj-144::obj-54::obj-3" : [ "feedback[69]", "feedback", 0 ],
			"obj-2::obj-29::obj-119::obj-144::obj-54::obj-33" : [ "dryWet[71]", "dryWet", 0 ],
			"obj-2::obj-29::obj-119::obj-144::obj-54::obj-35" : [ "smoothTime[70]", "smoothTime", 0 ],
			"obj-2::obj-29::obj-119::obj-144::obj-54::obj-5" : [ "damp[68]", "damp", 0 ],
			"obj-2::obj-29::obj-119::obj-144::obj-54::obj-9" : [ "crossover[70]", "crossover", 0 ],
			"obj-2::obj-29::obj-119::obj-149::obj-54::obj-10" : [ "highPass[68]", "highPass", 0 ],
			"obj-2::obj-29::obj-119::obj-149::obj-54::obj-12" : [ "fdnGain[68]", "fdnGain", 0 ],
			"obj-2::obj-29::obj-119::obj-149::obj-54::obj-2" : [ "early[69]", "early", 0 ],
			"obj-2::obj-29::obj-119::obj-149::obj-54::obj-3" : [ "feedback[68]", "feedback", 0 ],
			"obj-2::obj-29::obj-119::obj-149::obj-54::obj-33" : [ "dryWet[70]", "dryWet", 0 ],
			"obj-2::obj-29::obj-119::obj-149::obj-54::obj-35" : [ "smoothTime[69]", "smoothTime", 0 ],
			"obj-2::obj-29::obj-119::obj-149::obj-54::obj-5" : [ "damp[67]", "damp", 0 ],
			"obj-2::obj-29::obj-119::obj-149::obj-54::obj-9" : [ "crossover[69]", "crossover", 0 ],
			"obj-2::obj-29::obj-119::obj-151::obj-54::obj-10" : [ "highPass[67]", "highPass", 0 ],
			"obj-2::obj-29::obj-119::obj-151::obj-54::obj-12" : [ "fdnGain[67]", "fdnGain", 0 ],
			"obj-2::obj-29::obj-119::obj-151::obj-54::obj-2" : [ "early[68]", "early", 0 ],
			"obj-2::obj-29::obj-119::obj-151::obj-54::obj-3" : [ "feedback[67]", "feedback", 0 ],
			"obj-2::obj-29::obj-119::obj-151::obj-54::obj-33" : [ "dryWet[69]", "dryWet", 0 ],
			"obj-2::obj-29::obj-119::obj-151::obj-54::obj-35" : [ "smoothTime[68]", "smoothTime", 0 ],
			"obj-2::obj-29::obj-119::obj-151::obj-54::obj-5" : [ "damp[66]", "damp", 0 ],
			"obj-2::obj-29::obj-119::obj-151::obj-54::obj-9" : [ "crossover[68]", "crossover", 0 ],
			"obj-2::obj-29::obj-119::obj-153::obj-54::obj-10" : [ "highPass[66]", "highPass", 0 ],
			"obj-2::obj-29::obj-119::obj-153::obj-54::obj-12" : [ "fdnGain[66]", "fdnGain", 0 ],
			"obj-2::obj-29::obj-119::obj-153::obj-54::obj-2" : [ "early[67]", "early", 0 ],
			"obj-2::obj-29::obj-119::obj-153::obj-54::obj-3" : [ "feedback[66]", "feedback", 0 ],
			"obj-2::obj-29::obj-119::obj-153::obj-54::obj-33" : [ "dryWet[68]", "dryWet", 0 ],
			"obj-2::obj-29::obj-119::obj-153::obj-54::obj-35" : [ "smoothTime[67]", "smoothTime", 0 ],
			"obj-2::obj-29::obj-119::obj-153::obj-54::obj-5" : [ "damp[65]", "damp", 0 ],
			"obj-2::obj-29::obj-119::obj-153::obj-54::obj-9" : [ "crossover[67]", "crossover", 0 ],
			"obj-2::obj-29::obj-119::obj-33::obj-54::obj-10" : [ "highPass[73]", "highPass", 0 ],
			"obj-2::obj-29::obj-119::obj-33::obj-54::obj-12" : [ "fdnGain[73]", "fdnGain", 0 ],
			"obj-2::obj-29::obj-119::obj-33::obj-54::obj-2" : [ "early[74]", "early", 0 ],
			"obj-2::obj-29::obj-119::obj-33::obj-54::obj-3" : [ "feedback[73]", "feedback", 0 ],
			"obj-2::obj-29::obj-119::obj-33::obj-54::obj-33" : [ "dryWet[75]", "dryWet", 0 ],
			"obj-2::obj-29::obj-119::obj-33::obj-54::obj-35" : [ "smoothTime[74]", "smoothTime", 0 ],
			"obj-2::obj-29::obj-119::obj-33::obj-54::obj-5" : [ "damp[72]", "damp", 0 ],
			"obj-2::obj-29::obj-119::obj-33::obj-54::obj-9" : [ "crossover[74]", "crossover", 0 ],
			"obj-2::obj-29::obj-119::obj-35::obj-54::obj-10" : [ "highPass[72]", "highPass", 0 ],
			"obj-2::obj-29::obj-119::obj-35::obj-54::obj-12" : [ "fdnGain[72]", "fdnGain", 0 ],
			"obj-2::obj-29::obj-119::obj-35::obj-54::obj-2" : [ "early[73]", "early", 0 ],
			"obj-2::obj-29::obj-119::obj-35::obj-54::obj-3" : [ "feedback[72]", "feedback", 0 ],
			"obj-2::obj-29::obj-119::obj-35::obj-54::obj-33" : [ "dryWet[74]", "dryWet", 0 ],
			"obj-2::obj-29::obj-119::obj-35::obj-54::obj-35" : [ "smoothTime[73]", "smoothTime", 0 ],
			"obj-2::obj-29::obj-119::obj-35::obj-54::obj-5" : [ "damp[71]", "damp", 0 ],
			"obj-2::obj-29::obj-119::obj-35::obj-54::obj-9" : [ "crossover[73]", "crossover", 0 ],
			"obj-2::obj-29::obj-119::obj-38::obj-54::obj-10" : [ "highPass[71]", "highPass", 0 ],
			"obj-2::obj-29::obj-119::obj-38::obj-54::obj-12" : [ "fdnGain[71]", "fdnGain", 0 ],
			"obj-2::obj-29::obj-119::obj-38::obj-54::obj-2" : [ "early[72]", "early", 0 ],
			"obj-2::obj-29::obj-119::obj-38::obj-54::obj-3" : [ "feedback[71]", "feedback", 0 ],
			"obj-2::obj-29::obj-119::obj-38::obj-54::obj-33" : [ "dryWet[73]", "dryWet", 0 ],
			"obj-2::obj-29::obj-119::obj-38::obj-54::obj-35" : [ "smoothTime[72]", "smoothTime", 0 ],
			"obj-2::obj-29::obj-119::obj-38::obj-54::obj-5" : [ "damp[70]", "damp", 0 ],
			"obj-2::obj-29::obj-119::obj-38::obj-54::obj-9" : [ "crossover[72]", "crossover", 0 ],
			"obj-2::obj-29::obj-119::obj-40::obj-54::obj-10" : [ "highPass[70]", "highPass", 0 ],
			"obj-2::obj-29::obj-119::obj-40::obj-54::obj-12" : [ "fdnGain[70]", "fdnGain", 0 ],
			"obj-2::obj-29::obj-119::obj-40::obj-54::obj-2" : [ "early[71]", "early", 0 ],
			"obj-2::obj-29::obj-119::obj-40::obj-54::obj-3" : [ "feedback[70]", "feedback", 0 ],
			"obj-2::obj-29::obj-119::obj-40::obj-54::obj-33" : [ "dryWet[72]", "dryWet", 0 ],
			"obj-2::obj-29::obj-119::obj-40::obj-54::obj-35" : [ "smoothTime[71]", "smoothTime", 0 ],
			"obj-2::obj-29::obj-119::obj-40::obj-54::obj-5" : [ "damp[69]", "damp", 0 ],
			"obj-2::obj-29::obj-119::obj-40::obj-54::obj-9" : [ "crossover[71]", "crossover", 0 ],
			"obj-2::obj-4::obj-119::obj-144::obj-54::obj-10" : [ "highPass[147]", "highPass", 0 ],
			"obj-2::obj-4::obj-119::obj-144::obj-54::obj-12" : [ "fdnGain[98]", "fdnGain", 0 ],
			"obj-2::obj-4::obj-119::obj-144::obj-54::obj-2" : [ "early[102]", "early", 0 ],
			"obj-2::obj-4::obj-119::obj-144::obj-54::obj-3" : [ "feedback[101]", "feedback", 0 ],
			"obj-2::obj-4::obj-119::obj-144::obj-54::obj-33" : [ "dryWet[147]", "dryWet", 0 ],
			"obj-2::obj-4::obj-119::obj-144::obj-54::obj-35" : [ "smoothTime[111]", "smoothTime", 0 ],
			"obj-2::obj-4::obj-119::obj-144::obj-54::obj-5" : [ "damp[147]", "damp", 0 ],
			"obj-2::obj-4::obj-119::obj-144::obj-54::obj-9" : [ "crossover[122]", "crossover", 0 ],
			"obj-2::obj-4::obj-119::obj-149::obj-54::obj-10" : [ "highPass[146]", "highPass", 0 ],
			"obj-2::obj-4::obj-119::obj-149::obj-54::obj-12" : [ "fdnGain[102]", "fdnGain", 0 ],
			"obj-2::obj-4::obj-119::obj-149::obj-54::obj-2" : [ "early[145]", "early", 0 ],
			"obj-2::obj-4::obj-119::obj-149::obj-54::obj-3" : [ "feedback[122]", "feedback", 0 ],
			"obj-2::obj-4::obj-119::obj-149::obj-54::obj-33" : [ "dryWet[89]", "dryWet", 0 ],
			"obj-2::obj-4::obj-119::obj-149::obj-54::obj-35" : [ "smoothTime[87]", "smoothTime", 0 ],
			"obj-2::obj-4::obj-119::obj-149::obj-54::obj-5" : [ "damp[146]", "damp", 0 ],
			"obj-2::obj-4::obj-119::obj-149::obj-54::obj-9" : [ "crossover[121]", "crossover", 0 ],
			"obj-2::obj-4::obj-119::obj-151::obj-54::obj-10" : [ "highPass[145]", "highPass", 0 ],
			"obj-2::obj-4::obj-119::obj-151::obj-54::obj-12" : [ "fdnGain[87]", "fdnGain", 0 ],
			"obj-2::obj-4::obj-119::obj-151::obj-54::obj-2" : [ "early[90]", "early", 0 ],
			"obj-2::obj-4::obj-119::obj-151::obj-54::obj-3" : [ "feedback[86]", "feedback", 0 ],
			"obj-2::obj-4::obj-119::obj-151::obj-54::obj-33" : [ "dryWet[88]", "dryWet", 0 ],
			"obj-2::obj-4::obj-119::obj-151::obj-54::obj-35" : [ "smoothTime[86]", "smoothTime", 0 ],
			"obj-2::obj-4::obj-119::obj-151::obj-54::obj-5" : [ "damp[145]", "damp", 0 ],
			"obj-2::obj-4::obj-119::obj-151::obj-54::obj-9" : [ "crossover[87]", "crossover", 0 ],
			"obj-2::obj-4::obj-119::obj-153::obj-54::obj-10" : [ "highPass[84]", "highPass", 0 ],
			"obj-2::obj-4::obj-119::obj-153::obj-54::obj-12" : [ "fdnGain[86]", "fdnGain", 0 ],
			"obj-2::obj-4::obj-119::obj-153::obj-54::obj-2" : [ "early[89]", "early", 0 ],
			"obj-2::obj-4::obj-119::obj-153::obj-54::obj-3" : [ "feedback[82]", "feedback", 0 ],
			"obj-2::obj-4::obj-119::obj-153::obj-54::obj-33" : [ "dryWet[63]", "dryWet", 0 ],
			"obj-2::obj-4::obj-119::obj-153::obj-54::obj-35" : [ "smoothTime[60]", "smoothTime", 0 ],
			"obj-2::obj-4::obj-119::obj-153::obj-54::obj-5" : [ "damp[108]", "damp", 0 ],
			"obj-2::obj-4::obj-119::obj-153::obj-54::obj-9" : [ "crossover[86]", "crossover", 0 ],
			"obj-2::obj-4::obj-119::obj-33::obj-54::obj-10" : [ "highPass[151]", "highPass", 0 ],
			"obj-2::obj-4::obj-119::obj-33::obj-54::obj-12" : [ "fdnGain[147]", "fdnGain", 0 ],
			"obj-2::obj-4::obj-119::obj-33::obj-54::obj-2" : [ "early[148]", "early", 0 ],
			"obj-2::obj-4::obj-119::obj-33::obj-54::obj-3" : [ "feedback[148]", "feedback", 0 ],
			"obj-2::obj-4::obj-119::obj-33::obj-54::obj-33" : [ "dryWet[151]", "dryWet", 0 ],
			"obj-2::obj-4::obj-119::obj-33::obj-54::obj-35" : [ "smoothTime[121]", "smoothTime", 0 ],
			"obj-2::obj-4::obj-119::obj-33::obj-54::obj-5" : [ "damp[151]", "damp", 0 ],
			"obj-2::obj-4::obj-119::obj-33::obj-54::obj-9" : [ "crossover[116]", "crossover", 0 ],
			"obj-2::obj-4::obj-119::obj-35::obj-54::obj-10" : [ "highPass[150]", "highPass", 0 ],
			"obj-2::obj-4::obj-119::obj-35::obj-54::obj-12" : [ "fdnGain[146]", "fdnGain", 0 ],
			"obj-2::obj-4::obj-119::obj-35::obj-54::obj-2" : [ "early[147]", "early", 0 ],
			"obj-2::obj-4::obj-119::obj-35::obj-54::obj-3" : [ "feedback[147]", "feedback", 0 ],
			"obj-2::obj-4::obj-119::obj-35::obj-54::obj-33" : [ "dryWet[150]", "dryWet", 0 ],
			"obj-2::obj-4::obj-119::obj-35::obj-54::obj-35" : [ "smoothTime[107]", "smoothTime", 0 ],
			"obj-2::obj-4::obj-119::obj-35::obj-54::obj-5" : [ "damp[150]", "damp", 0 ],
			"obj-2::obj-4::obj-119::obj-35::obj-54::obj-9" : [ "crossover[115]", "crossover", 0 ],
			"obj-2::obj-4::obj-119::obj-38::obj-54::obj-10" : [ "highPass[149]", "highPass", 0 ],
			"obj-2::obj-4::obj-119::obj-38::obj-54::obj-12" : [ "fdnGain[145]", "fdnGain", 0 ],
			"obj-2::obj-4::obj-119::obj-38::obj-54::obj-2" : [ "early[146]", "early", 0 ],
			"obj-2::obj-4::obj-119::obj-38::obj-54::obj-3" : [ "feedback[146]", "feedback", 0 ],
			"obj-2::obj-4::obj-119::obj-38::obj-54::obj-33" : [ "dryWet[149]", "dryWet", 0 ],
			"obj-2::obj-4::obj-119::obj-38::obj-54::obj-35" : [ "smoothTime[106]", "smoothTime", 0 ],
			"obj-2::obj-4::obj-119::obj-38::obj-54::obj-5" : [ "damp[149]", "damp", 0 ],
			"obj-2::obj-4::obj-119::obj-38::obj-54::obj-9" : [ "crossover[107]", "crossover", 0 ],
			"obj-2::obj-4::obj-119::obj-40::obj-54::obj-10" : [ "highPass[148]", "highPass", 0 ],
			"obj-2::obj-4::obj-119::obj-40::obj-54::obj-12" : [ "fdnGain[103]", "fdnGain", 0 ],
			"obj-2::obj-4::obj-119::obj-40::obj-54::obj-2" : [ "early[122]", "early", 0 ],
			"obj-2::obj-4::obj-119::obj-40::obj-54::obj-3" : [ "feedback[102]", "feedback", 0 ],
			"obj-2::obj-4::obj-119::obj-40::obj-54::obj-33" : [ "dryWet[148]", "dryWet", 0 ],
			"obj-2::obj-4::obj-119::obj-40::obj-54::obj-35" : [ "smoothTime[112]", "smoothTime", 0 ],
			"obj-2::obj-4::obj-119::obj-40::obj-54::obj-5" : [ "damp[148]", "damp", 0 ],
			"obj-2::obj-4::obj-119::obj-40::obj-54::obj-9" : [ "crossover[106]", "crossover", 0 ],
			"obj-2::obj-9::obj-119::obj-144::obj-54::obj-10" : [ "highPass[77]", "highPass", 0 ],
			"obj-2::obj-9::obj-119::obj-144::obj-54::obj-12" : [ "fdnGain[77]", "fdnGain", 0 ],
			"obj-2::obj-9::obj-119::obj-144::obj-54::obj-2" : [ "early[78]", "early", 0 ],
			"obj-2::obj-9::obj-119::obj-144::obj-54::obj-3" : [ "feedback[77]", "feedback", 0 ],
			"obj-2::obj-9::obj-119::obj-144::obj-54::obj-33" : [ "dryWet[79]", "dryWet", 0 ],
			"obj-2::obj-9::obj-119::obj-144::obj-54::obj-35" : [ "smoothTime[78]", "smoothTime", 0 ],
			"obj-2::obj-9::obj-119::obj-144::obj-54::obj-5" : [ "damp[76]", "damp", 0 ],
			"obj-2::obj-9::obj-119::obj-144::obj-54::obj-9" : [ "crossover[78]", "crossover", 0 ],
			"obj-2::obj-9::obj-119::obj-149::obj-54::obj-10" : [ "highPass[76]", "highPass", 0 ],
			"obj-2::obj-9::obj-119::obj-149::obj-54::obj-12" : [ "fdnGain[76]", "fdnGain", 0 ],
			"obj-2::obj-9::obj-119::obj-149::obj-54::obj-2" : [ "early[77]", "early", 0 ],
			"obj-2::obj-9::obj-119::obj-149::obj-54::obj-3" : [ "feedback[76]", "feedback", 0 ],
			"obj-2::obj-9::obj-119::obj-149::obj-54::obj-33" : [ "dryWet[78]", "dryWet", 0 ],
			"obj-2::obj-9::obj-119::obj-149::obj-54::obj-35" : [ "smoothTime[77]", "smoothTime", 0 ],
			"obj-2::obj-9::obj-119::obj-149::obj-54::obj-5" : [ "damp[75]", "damp", 0 ],
			"obj-2::obj-9::obj-119::obj-149::obj-54::obj-9" : [ "crossover[77]", "crossover", 0 ],
			"obj-2::obj-9::obj-119::obj-151::obj-54::obj-10" : [ "highPass[75]", "highPass", 0 ],
			"obj-2::obj-9::obj-119::obj-151::obj-54::obj-12" : [ "fdnGain[75]", "fdnGain", 0 ],
			"obj-2::obj-9::obj-119::obj-151::obj-54::obj-2" : [ "early[76]", "early", 0 ],
			"obj-2::obj-9::obj-119::obj-151::obj-54::obj-3" : [ "feedback[75]", "feedback", 0 ],
			"obj-2::obj-9::obj-119::obj-151::obj-54::obj-33" : [ "dryWet[77]", "dryWet", 0 ],
			"obj-2::obj-9::obj-119::obj-151::obj-54::obj-35" : [ "smoothTime[76]", "smoothTime", 0 ],
			"obj-2::obj-9::obj-119::obj-151::obj-54::obj-5" : [ "damp[74]", "damp", 0 ],
			"obj-2::obj-9::obj-119::obj-151::obj-54::obj-9" : [ "crossover[76]", "crossover", 0 ],
			"obj-2::obj-9::obj-119::obj-153::obj-54::obj-10" : [ "highPass[74]", "highPass", 0 ],
			"obj-2::obj-9::obj-119::obj-153::obj-54::obj-12" : [ "fdnGain[74]", "fdnGain", 0 ],
			"obj-2::obj-9::obj-119::obj-153::obj-54::obj-2" : [ "early[75]", "early", 0 ],
			"obj-2::obj-9::obj-119::obj-153::obj-54::obj-3" : [ "feedback[74]", "feedback", 0 ],
			"obj-2::obj-9::obj-119::obj-153::obj-54::obj-33" : [ "dryWet[76]", "dryWet", 0 ],
			"obj-2::obj-9::obj-119::obj-153::obj-54::obj-35" : [ "smoothTime[75]", "smoothTime", 0 ],
			"obj-2::obj-9::obj-119::obj-153::obj-54::obj-5" : [ "damp[73]", "damp", 0 ],
			"obj-2::obj-9::obj-119::obj-153::obj-54::obj-9" : [ "crossover[75]", "crossover", 0 ],
			"obj-2::obj-9::obj-119::obj-33::obj-54::obj-10" : [ "highPass[81]", "highPass", 0 ],
			"obj-2::obj-9::obj-119::obj-33::obj-54::obj-12" : [ "fdnGain[81]", "fdnGain", 0 ],
			"obj-2::obj-9::obj-119::obj-33::obj-54::obj-2" : [ "early[82]", "early", 0 ],
			"obj-2::obj-9::obj-119::obj-33::obj-54::obj-3" : [ "feedback[81]", "feedback", 0 ],
			"obj-2::obj-9::obj-119::obj-33::obj-54::obj-33" : [ "dryWet[83]", "dryWet", 0 ],
			"obj-2::obj-9::obj-119::obj-33::obj-54::obj-35" : [ "smoothTime[82]", "smoothTime", 0 ],
			"obj-2::obj-9::obj-119::obj-33::obj-54::obj-5" : [ "damp[80]", "damp", 0 ],
			"obj-2::obj-9::obj-119::obj-33::obj-54::obj-9" : [ "crossover[82]", "crossover", 0 ],
			"obj-2::obj-9::obj-119::obj-35::obj-54::obj-10" : [ "highPass[80]", "highPass", 0 ],
			"obj-2::obj-9::obj-119::obj-35::obj-54::obj-12" : [ "fdnGain[80]", "fdnGain", 0 ],
			"obj-2::obj-9::obj-119::obj-35::obj-54::obj-2" : [ "early[81]", "early", 0 ],
			"obj-2::obj-9::obj-119::obj-35::obj-54::obj-3" : [ "feedback[80]", "feedback", 0 ],
			"obj-2::obj-9::obj-119::obj-35::obj-54::obj-33" : [ "dryWet[82]", "dryWet", 0 ],
			"obj-2::obj-9::obj-119::obj-35::obj-54::obj-35" : [ "smoothTime[81]", "smoothTime", 0 ],
			"obj-2::obj-9::obj-119::obj-35::obj-54::obj-5" : [ "damp[79]", "damp", 0 ],
			"obj-2::obj-9::obj-119::obj-35::obj-54::obj-9" : [ "crossover[81]", "crossover", 0 ],
			"obj-2::obj-9::obj-119::obj-38::obj-54::obj-10" : [ "highPass[79]", "highPass", 0 ],
			"obj-2::obj-9::obj-119::obj-38::obj-54::obj-12" : [ "fdnGain[79]", "fdnGain", 0 ],
			"obj-2::obj-9::obj-119::obj-38::obj-54::obj-2" : [ "early[80]", "early", 0 ],
			"obj-2::obj-9::obj-119::obj-38::obj-54::obj-3" : [ "feedback[79]", "feedback", 0 ],
			"obj-2::obj-9::obj-119::obj-38::obj-54::obj-33" : [ "dryWet[81]", "dryWet", 0 ],
			"obj-2::obj-9::obj-119::obj-38::obj-54::obj-35" : [ "smoothTime[80]", "smoothTime", 0 ],
			"obj-2::obj-9::obj-119::obj-38::obj-54::obj-5" : [ "damp[78]", "damp", 0 ],
			"obj-2::obj-9::obj-119::obj-38::obj-54::obj-9" : [ "crossover[80]", "crossover", 0 ],
			"obj-2::obj-9::obj-119::obj-40::obj-54::obj-10" : [ "highPass[78]", "highPass", 0 ],
			"obj-2::obj-9::obj-119::obj-40::obj-54::obj-12" : [ "fdnGain[78]", "fdnGain", 0 ],
			"obj-2::obj-9::obj-119::obj-40::obj-54::obj-2" : [ "early[79]", "early", 0 ],
			"obj-2::obj-9::obj-119::obj-40::obj-54::obj-3" : [ "feedback[78]", "feedback", 0 ],
			"obj-2::obj-9::obj-119::obj-40::obj-54::obj-33" : [ "dryWet[80]", "dryWet", 0 ],
			"obj-2::obj-9::obj-119::obj-40::obj-54::obj-35" : [ "smoothTime[79]", "smoothTime", 0 ],
			"obj-2::obj-9::obj-119::obj-40::obj-54::obj-5" : [ "damp[77]", "damp", 0 ],
			"obj-2::obj-9::obj-119::obj-40::obj-54::obj-9" : [ "crossover[79]", "crossover", 0 ],
			"obj-37::obj-200" : [ "live.dial[73]", "feedback", 0 ],
			"obj-37::obj-24::obj-43" : [ "live.gain~[1]", "live.gain~[1]", 0 ],
			"obj-37::obj-26::obj-119::obj-144::obj-54::obj-10" : [ "highPass[30]", "highPass", 0 ],
			"obj-37::obj-26::obj-119::obj-144::obj-54::obj-12" : [ "fdnGain[30]", "fdnGain", 0 ],
			"obj-37::obj-26::obj-119::obj-144::obj-54::obj-2" : [ "early[31]", "early", 0 ],
			"obj-37::obj-26::obj-119::obj-144::obj-54::obj-3" : [ "feedback[30]", "feedback", 0 ],
			"obj-37::obj-26::obj-119::obj-144::obj-54::obj-33" : [ "dryWet[32]", "dryWet", 0 ],
			"obj-37::obj-26::obj-119::obj-144::obj-54::obj-35" : [ "smoothTime[31]", "smoothTime", 0 ],
			"obj-37::obj-26::obj-119::obj-144::obj-54::obj-5" : [ "damp[29]", "damp", 0 ],
			"obj-37::obj-26::obj-119::obj-144::obj-54::obj-9" : [ "crossover[31]", "crossover", 0 ],
			"obj-37::obj-26::obj-119::obj-149::obj-54::obj-10" : [ "highPass[29]", "highPass", 0 ],
			"obj-37::obj-26::obj-119::obj-149::obj-54::obj-12" : [ "fdnGain[29]", "fdnGain", 0 ],
			"obj-37::obj-26::obj-119::obj-149::obj-54::obj-2" : [ "early[30]", "early", 0 ],
			"obj-37::obj-26::obj-119::obj-149::obj-54::obj-3" : [ "feedback[29]", "feedback", 0 ],
			"obj-37::obj-26::obj-119::obj-149::obj-54::obj-33" : [ "dryWet[31]", "dryWet", 0 ],
			"obj-37::obj-26::obj-119::obj-149::obj-54::obj-35" : [ "smoothTime[30]", "smoothTime", 0 ],
			"obj-37::obj-26::obj-119::obj-149::obj-54::obj-5" : [ "damp[28]", "damp", 0 ],
			"obj-37::obj-26::obj-119::obj-149::obj-54::obj-9" : [ "crossover[30]", "crossover", 0 ],
			"obj-37::obj-26::obj-119::obj-151::obj-54::obj-10" : [ "highPass[28]", "highPass", 0 ],
			"obj-37::obj-26::obj-119::obj-151::obj-54::obj-12" : [ "fdnGain[28]", "fdnGain", 0 ],
			"obj-37::obj-26::obj-119::obj-151::obj-54::obj-2" : [ "early[29]", "early", 0 ],
			"obj-37::obj-26::obj-119::obj-151::obj-54::obj-3" : [ "feedback[28]", "feedback", 0 ],
			"obj-37::obj-26::obj-119::obj-151::obj-54::obj-33" : [ "dryWet[30]", "dryWet", 0 ],
			"obj-37::obj-26::obj-119::obj-151::obj-54::obj-35" : [ "smoothTime[29]", "smoothTime", 0 ],
			"obj-37::obj-26::obj-119::obj-151::obj-54::obj-5" : [ "damp[27]", "damp", 0 ],
			"obj-37::obj-26::obj-119::obj-151::obj-54::obj-9" : [ "crossover[29]", "crossover", 0 ],
			"obj-37::obj-26::obj-119::obj-153::obj-54::obj-10" : [ "highPass[27]", "highPass", 0 ],
			"obj-37::obj-26::obj-119::obj-153::obj-54::obj-12" : [ "fdnGain[27]", "fdnGain", 0 ],
			"obj-37::obj-26::obj-119::obj-153::obj-54::obj-2" : [ "early[8]", "early", 0 ],
			"obj-37::obj-26::obj-119::obj-153::obj-54::obj-3" : [ "feedback[27]", "feedback", 0 ],
			"obj-37::obj-26::obj-119::obj-153::obj-54::obj-33" : [ "dryWet[29]", "dryWet", 0 ],
			"obj-37::obj-26::obj-119::obj-153::obj-54::obj-35" : [ "smoothTime[8]", "smoothTime", 0 ],
			"obj-37::obj-26::obj-119::obj-153::obj-54::obj-5" : [ "damp[26]", "damp", 0 ],
			"obj-37::obj-26::obj-119::obj-153::obj-54::obj-9" : [ "crossover[8]", "crossover", 0 ],
			"obj-37::obj-26::obj-119::obj-33::obj-54::obj-10" : [ "highPass[34]", "highPass", 0 ],
			"obj-37::obj-26::obj-119::obj-33::obj-54::obj-12" : [ "fdnGain[34]", "fdnGain", 0 ],
			"obj-37::obj-26::obj-119::obj-33::obj-54::obj-2" : [ "early[35]", "early", 0 ],
			"obj-37::obj-26::obj-119::obj-33::obj-54::obj-3" : [ "feedback[34]", "feedback", 0 ],
			"obj-37::obj-26::obj-119::obj-33::obj-54::obj-33" : [ "dryWet[36]", "dryWet", 0 ],
			"obj-37::obj-26::obj-119::obj-33::obj-54::obj-35" : [ "smoothTime[35]", "smoothTime", 0 ],
			"obj-37::obj-26::obj-119::obj-33::obj-54::obj-5" : [ "damp[33]", "damp", 0 ],
			"obj-37::obj-26::obj-119::obj-33::obj-54::obj-9" : [ "crossover[35]", "crossover", 0 ],
			"obj-37::obj-26::obj-119::obj-35::obj-54::obj-10" : [ "highPass[33]", "highPass", 0 ],
			"obj-37::obj-26::obj-119::obj-35::obj-54::obj-12" : [ "fdnGain[33]", "fdnGain", 0 ],
			"obj-37::obj-26::obj-119::obj-35::obj-54::obj-2" : [ "early[34]", "early", 0 ],
			"obj-37::obj-26::obj-119::obj-35::obj-54::obj-3" : [ "feedback[33]", "feedback", 0 ],
			"obj-37::obj-26::obj-119::obj-35::obj-54::obj-33" : [ "dryWet[35]", "dryWet", 0 ],
			"obj-37::obj-26::obj-119::obj-35::obj-54::obj-35" : [ "smoothTime[34]", "smoothTime", 0 ],
			"obj-37::obj-26::obj-119::obj-35::obj-54::obj-5" : [ "damp[32]", "damp", 0 ],
			"obj-37::obj-26::obj-119::obj-35::obj-54::obj-9" : [ "crossover[34]", "crossover", 0 ],
			"obj-37::obj-26::obj-119::obj-38::obj-54::obj-10" : [ "highPass[32]", "highPass", 0 ],
			"obj-37::obj-26::obj-119::obj-38::obj-54::obj-12" : [ "fdnGain[32]", "fdnGain", 0 ],
			"obj-37::obj-26::obj-119::obj-38::obj-54::obj-2" : [ "early[33]", "early", 0 ],
			"obj-37::obj-26::obj-119::obj-38::obj-54::obj-3" : [ "feedback[32]", "feedback", 0 ],
			"obj-37::obj-26::obj-119::obj-38::obj-54::obj-33" : [ "dryWet[34]", "dryWet", 0 ],
			"obj-37::obj-26::obj-119::obj-38::obj-54::obj-35" : [ "smoothTime[33]", "smoothTime", 0 ],
			"obj-37::obj-26::obj-119::obj-38::obj-54::obj-5" : [ "damp[31]", "damp", 0 ],
			"obj-37::obj-26::obj-119::obj-38::obj-54::obj-9" : [ "crossover[33]", "crossover", 0 ],
			"obj-37::obj-26::obj-119::obj-40::obj-54::obj-10" : [ "highPass[31]", "highPass", 0 ],
			"obj-37::obj-26::obj-119::obj-40::obj-54::obj-12" : [ "fdnGain[31]", "fdnGain", 0 ],
			"obj-37::obj-26::obj-119::obj-40::obj-54::obj-2" : [ "early[32]", "early", 0 ],
			"obj-37::obj-26::obj-119::obj-40::obj-54::obj-3" : [ "feedback[31]", "feedback", 0 ],
			"obj-37::obj-26::obj-119::obj-40::obj-54::obj-33" : [ "dryWet[33]", "dryWet", 0 ],
			"obj-37::obj-26::obj-119::obj-40::obj-54::obj-35" : [ "smoothTime[32]", "smoothTime", 0 ],
			"obj-37::obj-26::obj-119::obj-40::obj-54::obj-5" : [ "damp[30]", "damp", 0 ],
			"obj-37::obj-26::obj-119::obj-40::obj-54::obj-9" : [ "crossover[32]", "crossover", 0 ],
			"obj-37::obj-67" : [ "live.dial[43]", "lockout", 0 ],
			"obj-37::obj-69" : [ "live.dial[44]", "sensitivity", 0 ],
			"obj-37::obj-79" : [ "live.dial[42]", "release", 0 ],
			"obj-37::obj-80" : [ "live.dial[45]", "hold", 0 ],
			"obj-37::obj-81" : [ "live.dial[46]", "attack", 0 ],
			"obj-38::obj-121" : [ "toggle[4]", "toggle[4]", 0 ],
			"obj-38::obj-150" : [ "live.dial[98]", "probability", 0 ],
			"obj-38::obj-209" : [ "live.dial[75]", "gain", 0 ],
			"obj-38::obj-24::obj-43" : [ "live.gain~[5]", "live.gain~[1]", 0 ],
			"obj-38::obj-26::obj-119::obj-144::obj-54::obj-10" : [ "highPass[93]", "highPass", 0 ],
			"obj-38::obj-26::obj-119::obj-144::obj-54::obj-12" : [ "fdnGain[93]", "fdnGain", 0 ],
			"obj-38::obj-26::obj-119::obj-144::obj-54::obj-2" : [ "early[94]", "early", 0 ],
			"obj-38::obj-26::obj-119::obj-144::obj-54::obj-3" : [ "feedback[93]", "feedback", 0 ],
			"obj-38::obj-26::obj-119::obj-144::obj-54::obj-33" : [ "dryWet[95]", "dryWet", 0 ],
			"obj-38::obj-26::obj-119::obj-144::obj-54::obj-35" : [ "smoothTime[94]", "smoothTime", 0 ],
			"obj-38::obj-26::obj-119::obj-144::obj-54::obj-5" : [ "damp[92]", "damp", 0 ],
			"obj-38::obj-26::obj-119::obj-144::obj-54::obj-9" : [ "crossover[94]", "crossover", 0 ],
			"obj-38::obj-26::obj-119::obj-149::obj-54::obj-10" : [ "highPass[92]", "highPass", 0 ],
			"obj-38::obj-26::obj-119::obj-149::obj-54::obj-12" : [ "fdnGain[92]", "fdnGain", 0 ],
			"obj-38::obj-26::obj-119::obj-149::obj-54::obj-2" : [ "early[93]", "early", 0 ],
			"obj-38::obj-26::obj-119::obj-149::obj-54::obj-3" : [ "feedback[92]", "feedback", 0 ],
			"obj-38::obj-26::obj-119::obj-149::obj-54::obj-33" : [ "dryWet[94]", "dryWet", 0 ],
			"obj-38::obj-26::obj-119::obj-149::obj-54::obj-35" : [ "smoothTime[93]", "smoothTime", 0 ],
			"obj-38::obj-26::obj-119::obj-149::obj-54::obj-5" : [ "damp[91]", "damp", 0 ],
			"obj-38::obj-26::obj-119::obj-149::obj-54::obj-9" : [ "crossover[93]", "crossover", 0 ],
			"obj-38::obj-26::obj-119::obj-151::obj-54::obj-10" : [ "highPass[91]", "highPass", 0 ],
			"obj-38::obj-26::obj-119::obj-151::obj-54::obj-12" : [ "fdnGain[91]", "fdnGain", 0 ],
			"obj-38::obj-26::obj-119::obj-151::obj-54::obj-2" : [ "early[92]", "early", 0 ],
			"obj-38::obj-26::obj-119::obj-151::obj-54::obj-3" : [ "feedback[91]", "feedback", 0 ],
			"obj-38::obj-26::obj-119::obj-151::obj-54::obj-33" : [ "dryWet[93]", "dryWet", 0 ],
			"obj-38::obj-26::obj-119::obj-151::obj-54::obj-35" : [ "smoothTime[92]", "smoothTime", 0 ],
			"obj-38::obj-26::obj-119::obj-151::obj-54::obj-5" : [ "damp[90]", "damp", 0 ],
			"obj-38::obj-26::obj-119::obj-151::obj-54::obj-9" : [ "crossover[92]", "crossover", 0 ],
			"obj-38::obj-26::obj-119::obj-153::obj-54::obj-10" : [ "highPass[90]", "highPass", 0 ],
			"obj-38::obj-26::obj-119::obj-153::obj-54::obj-12" : [ "fdnGain[90]", "fdnGain", 0 ],
			"obj-38::obj-26::obj-119::obj-153::obj-54::obj-2" : [ "early[91]", "early", 0 ],
			"obj-38::obj-26::obj-119::obj-153::obj-54::obj-3" : [ "feedback[90]", "feedback", 0 ],
			"obj-38::obj-26::obj-119::obj-153::obj-54::obj-33" : [ "dryWet[92]", "dryWet", 0 ],
			"obj-38::obj-26::obj-119::obj-153::obj-54::obj-35" : [ "smoothTime[91]", "smoothTime", 0 ],
			"obj-38::obj-26::obj-119::obj-153::obj-54::obj-5" : [ "damp[89]", "damp", 0 ],
			"obj-38::obj-26::obj-119::obj-153::obj-54::obj-9" : [ "crossover[91]", "crossover", 0 ],
			"obj-38::obj-26::obj-119::obj-33::obj-54::obj-10" : [ "highPass[121]", "highPass", 0 ],
			"obj-38::obj-26::obj-119::obj-33::obj-54::obj-12" : [ "fdnGain[121]", "fdnGain", 0 ],
			"obj-38::obj-26::obj-119::obj-33::obj-54::obj-2" : [ "early[120]", "early", 0 ],
			"obj-38::obj-26::obj-119::obj-33::obj-54::obj-3" : [ "feedback[120]", "feedback", 0 ],
			"obj-38::obj-26::obj-119::obj-33::obj-54::obj-33" : [ "dryWet[120]", "dryWet", 0 ],
			"obj-38::obj-26::obj-119::obj-33::obj-54::obj-35" : [ "smoothTime[120]", "smoothTime", 0 ],
			"obj-38::obj-26::obj-119::obj-33::obj-54::obj-5" : [ "damp[95]", "damp", 0 ],
			"obj-38::obj-26::obj-119::obj-33::obj-54::obj-9" : [ "crossover[120]", "crossover", 0 ],
			"obj-38::obj-26::obj-119::obj-35::obj-54::obj-10" : [ "highPass[120]", "highPass", 0 ],
			"obj-38::obj-26::obj-119::obj-35::obj-54::obj-12" : [ "fdnGain[120]", "fdnGain", 0 ],
			"obj-38::obj-26::obj-119::obj-35::obj-54::obj-2" : [ "early[97]", "early", 0 ],
			"obj-38::obj-26::obj-119::obj-35::obj-54::obj-3" : [ "feedback[119]", "feedback", 0 ],
			"obj-38::obj-26::obj-119::obj-35::obj-54::obj-33" : [ "dryWet[98]", "dryWet", 0 ],
			"obj-38::obj-26::obj-119::obj-35::obj-54::obj-35" : [ "smoothTime[97]", "smoothTime", 0 ],
			"obj-38::obj-26::obj-119::obj-35::obj-54::obj-5" : [ "damp[119]", "damp", 0 ],
			"obj-38::obj-26::obj-119::obj-35::obj-54::obj-9" : [ "crossover[97]", "crossover", 0 ],
			"obj-38::obj-26::obj-119::obj-38::obj-54::obj-10" : [ "highPass[95]", "highPass", 0 ],
			"obj-38::obj-26::obj-119::obj-38::obj-54::obj-12" : [ "fdnGain[95]", "fdnGain", 0 ],
			"obj-38::obj-26::obj-119::obj-38::obj-54::obj-2" : [ "early[96]", "early", 0 ],
			"obj-38::obj-26::obj-119::obj-38::obj-54::obj-3" : [ "feedback[95]", "feedback", 0 ],
			"obj-38::obj-26::obj-119::obj-38::obj-54::obj-33" : [ "dryWet[97]", "dryWet", 0 ],
			"obj-38::obj-26::obj-119::obj-38::obj-54::obj-35" : [ "smoothTime[96]", "smoothTime", 0 ],
			"obj-38::obj-26::obj-119::obj-38::obj-54::obj-5" : [ "damp[94]", "damp", 0 ],
			"obj-38::obj-26::obj-119::obj-38::obj-54::obj-9" : [ "crossover[96]", "crossover", 0 ],
			"obj-38::obj-26::obj-119::obj-40::obj-54::obj-10" : [ "highPass[94]", "highPass", 0 ],
			"obj-38::obj-26::obj-119::obj-40::obj-54::obj-12" : [ "fdnGain[94]", "fdnGain", 0 ],
			"obj-38::obj-26::obj-119::obj-40::obj-54::obj-2" : [ "early[95]", "early", 0 ],
			"obj-38::obj-26::obj-119::obj-40::obj-54::obj-3" : [ "feedback[94]", "feedback", 0 ],
			"obj-38::obj-26::obj-119::obj-40::obj-54::obj-33" : [ "dryWet[96]", "dryWet", 0 ],
			"obj-38::obj-26::obj-119::obj-40::obj-54::obj-35" : [ "smoothTime[95]", "smoothTime", 0 ],
			"obj-38::obj-26::obj-119::obj-40::obj-54::obj-5" : [ "damp[93]", "damp", 0 ],
			"obj-38::obj-26::obj-119::obj-40::obj-54::obj-9" : [ "crossover[95]", "crossover", 0 ],
			"obj-38::obj-67" : [ "live.dial[90]", "lockout", 0 ],
			"obj-38::obj-69" : [ "live.dial[91]", "sensitivity", 0 ],
			"obj-3::obj-138::obj-43" : [ "live.gain~[8]", "live.gain~[1]", 0 ],
			"obj-3::obj-139::obj-119::obj-144::obj-54::obj-10" : [ "highPass[138]", "highPass", 0 ],
			"obj-3::obj-139::obj-119::obj-144::obj-54::obj-12" : [ "fdnGain[140]", "fdnGain", 0 ],
			"obj-3::obj-139::obj-119::obj-144::obj-54::obj-2" : [ "early[140]", "early", 0 ],
			"obj-3::obj-139::obj-119::obj-144::obj-54::obj-3" : [ "feedback[141]", "feedback", 0 ],
			"obj-3::obj-139::obj-119::obj-144::obj-54::obj-33" : [ "dryWet[140]", "dryWet", 0 ],
			"obj-3::obj-139::obj-119::obj-144::obj-54::obj-35" : [ "smoothTime[159]", "smoothTime", 0 ],
			"obj-3::obj-139::obj-119::obj-144::obj-54::obj-5" : [ "damp[135]", "damp", 0 ],
			"obj-3::obj-139::obj-119::obj-144::obj-54::obj-9" : [ "crossover[152]", "crossover", 0 ],
			"obj-3::obj-139::obj-119::obj-149::obj-54::obj-10" : [ "highPass[102]", "highPass", 0 ],
			"obj-3::obj-139::obj-119::obj-149::obj-54::obj-12" : [ "fdnGain[139]", "fdnGain", 0 ],
			"obj-3::obj-139::obj-119::obj-149::obj-54::obj-2" : [ "early[85]", "early", 0 ],
			"obj-3::obj-139::obj-119::obj-149::obj-54::obj-3" : [ "feedback[140]", "feedback", 0 ],
			"obj-3::obj-139::obj-119::obj-149::obj-54::obj-33" : [ "dryWet[139]", "dryWet", 0 ],
			"obj-3::obj-139::obj-119::obj-149::obj-54::obj-35" : [ "smoothTime[158]", "smoothTime", 0 ],
			"obj-3::obj-139::obj-119::obj-149::obj-54::obj-5" : [ "damp[134]", "damp", 0 ],
			"obj-3::obj-139::obj-119::obj-149::obj-54::obj-9" : [ "crossover[151]", "crossover", 0 ],
			"obj-3::obj-139::obj-119::obj-151::obj-54::obj-10" : [ "highPass[124]", "highPass", 0 ],
			"obj-3::obj-139::obj-119::obj-151::obj-54::obj-12" : [ "fdnGain[101]", "fdnGain", 0 ],
			"obj-3::obj-139::obj-119::obj-151::obj-54::obj-2" : [ "early[84]", "early", 0 ],
			"obj-3::obj-139::obj-119::obj-151::obj-54::obj-3" : [ "feedback[139]", "feedback", 0 ],
			"obj-3::obj-139::obj-119::obj-151::obj-54::obj-33" : [ "dryWet[138]", "dryWet", 0 ],
			"obj-3::obj-139::obj-119::obj-151::obj-54::obj-35" : [ "smoothTime[157]", "smoothTime", 0 ],
			"obj-3::obj-139::obj-119::obj-151::obj-54::obj-5" : [ "damp[100]", "damp", 0 ],
			"obj-3::obj-139::obj-119::obj-151::obj-54::obj-9" : [ "crossover[113]", "crossover", 0 ],
			"obj-3::obj-139::obj-119::obj-153::obj-54::obj-10" : [ "highPass[123]", "highPass", 0 ],
			"obj-3::obj-139::obj-119::obj-153::obj-54::obj-12" : [ "fdnGain[100]", "fdnGain", 0 ],
			"obj-3::obj-139::obj-119::obj-153::obj-54::obj-2" : [ "early[118]", "early", 0 ],
			"obj-3::obj-139::obj-119::obj-153::obj-54::obj-3" : [ "feedback[114]", "feedback", 0 ],
			"obj-3::obj-139::obj-119::obj-153::obj-54::obj-33" : [ "dryWet[122]", "dryWet", 0 ],
			"obj-3::obj-139::obj-119::obj-153::obj-54::obj-35" : [ "smoothTime[156]", "smoothTime", 0 ],
			"obj-3::obj-139::obj-119::obj-153::obj-54::obj-5" : [ "damp[99]", "damp", 0 ],
			"obj-3::obj-139::obj-119::obj-153::obj-54::obj-9" : [ "crossover[112]", "crossover", 0 ],
			"obj-3::obj-139::obj-119::obj-33::obj-54::obj-10" : [ "highPass[108]", "highPass", 0 ],
			"obj-3::obj-139::obj-119::obj-33::obj-54::obj-12" : [ "fdnGain[142]", "fdnGain", 0 ],
			"obj-3::obj-139::obj-119::obj-33::obj-54::obj-2" : [ "early[119]", "early", 0 ],
			"obj-3::obj-139::obj-119::obj-33::obj-54::obj-3" : [ "feedback[142]", "feedback", 0 ],
			"obj-3::obj-139::obj-119::obj-33::obj-54::obj-33" : [ "dryWet[143]", "dryWet", 0 ],
			"obj-3::obj-139::obj-119::obj-33::obj-54::obj-35" : [ "smoothTime[108]", "smoothTime", 0 ],
			"obj-3::obj-139::obj-119::obj-33::obj-54::obj-5" : [ "damp[101]", "damp", 0 ],
			"obj-3::obj-139::obj-119::obj-33::obj-54::obj-9" : [ "crossover[114]", "crossover", 0 ],
			"obj-3::obj-139::obj-119::obj-35::obj-54::obj-10" : [ "highPass[107]", "highPass", 0 ],
			"obj-3::obj-139::obj-119::obj-35::obj-54::obj-12" : [ "fdnGain[107]", "fdnGain", 0 ],
			"obj-3::obj-139::obj-119::obj-35::obj-54::obj-2" : [ "early[107]", "early", 0 ],
			"obj-3::obj-139::obj-119::obj-35::obj-54::obj-3" : [ "feedback[107]", "feedback", 0 ],
			"obj-3::obj-139::obj-119::obj-35::obj-54::obj-33" : [ "dryWet[142]", "dryWet", 0 ],
			"obj-3::obj-139::obj-119::obj-35::obj-54::obj-35" : [ "smoothTime[161]", "smoothTime", 0 ],
			"obj-3::obj-139::obj-119::obj-35::obj-54::obj-5" : [ "damp[138]", "damp", 0 ],
			"obj-3::obj-139::obj-119::obj-35::obj-54::obj-9" : [ "crossover[155]", "crossover", 0 ],
			"obj-3::obj-139::obj-119::obj-38::obj-54::obj-10" : [ "highPass[140]", "highPass", 0 ],
			"obj-3::obj-139::obj-119::obj-38::obj-54::obj-12" : [ "fdnGain[106]", "fdnGain", 0 ],
			"obj-3::obj-139::obj-119::obj-38::obj-54::obj-2" : [ "early[142]", "early", 0 ],
			"obj-3::obj-139::obj-119::obj-38::obj-54::obj-3" : [ "feedback[106]", "feedback", 0 ],
			"obj-3::obj-139::obj-119::obj-38::obj-54::obj-33" : [ "dryWet[106]", "dryWet", 0 ],
			"obj-3::obj-139::obj-119::obj-38::obj-54::obj-35" : [ "smoothTime[160]", "smoothTime", 0 ],
			"obj-3::obj-139::obj-119::obj-38::obj-54::obj-5" : [ "damp[137]", "damp", 0 ],
			"obj-3::obj-139::obj-119::obj-38::obj-54::obj-9" : [ "crossover[154]", "crossover", 0 ],
			"obj-3::obj-139::obj-119::obj-40::obj-54::obj-10" : [ "highPass[139]", "highPass", 0 ],
			"obj-3::obj-139::obj-119::obj-40::obj-54::obj-12" : [ "fdnGain[141]", "fdnGain", 0 ],
			"obj-3::obj-139::obj-119::obj-40::obj-54::obj-2" : [ "early[141]", "early", 0 ],
			"obj-3::obj-139::obj-119::obj-40::obj-54::obj-3" : [ "feedback[105]", "feedback", 0 ],
			"obj-3::obj-139::obj-119::obj-40::obj-54::obj-33" : [ "dryWet[141]", "dryWet", 0 ],
			"obj-3::obj-139::obj-119::obj-40::obj-54::obj-35" : [ "smoothTime[105]", "smoothTime", 0 ],
			"obj-3::obj-139::obj-119::obj-40::obj-54::obj-5" : [ "damp[136]", "damp", 0 ],
			"obj-3::obj-139::obj-119::obj-40::obj-54::obj-9" : [ "crossover[153]", "crossover", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-144::obj-54::obj-10" : [ "highPass[105]", "highPass", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-144::obj-54::obj-12" : [ "fdnGain[108]", "fdnGain", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-144::obj-54::obj-2" : [ "early[88]", "early", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-144::obj-54::obj-3" : [ "feedback[143]", "feedback", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-144::obj-54::obj-33" : [ "dryWet[85]", "dryWet", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-144::obj-54::obj-35" : [ "smoothTime[85]", "smoothTime", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-144::obj-54::obj-5" : [ "damp[140]", "damp", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-144::obj-54::obj-9" : [ "crossover[85]", "crossover", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-149::obj-54::obj-10" : [ "highPass[141]", "highPass", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-149::obj-54::obj-12" : [ "fdnGain[84]", "fdnGain", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-149::obj-54::obj-2" : [ "early[87]", "early", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-149::obj-54::obj-3" : [ "feedback[121]", "feedback", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-149::obj-54::obj-33" : [ "dryWet[62]", "dryWet", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-149::obj-54::obj-35" : [ "smoothTime[84]", "smoothTime", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-149::obj-54::obj-5" : [ "damp[139]", "damp", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-149::obj-54::obj-9" : [ "crossover[84]", "crossover", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-151::obj-54::obj-10" : [ "highPass[83]", "highPass", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-151::obj-54::obj-12" : [ "fdnGain[83]", "fdnGain", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-151::obj-54::obj-2" : [ "early[86]", "early", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-151::obj-54::obj-3" : [ "feedback[85]", "feedback", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-151::obj-54::obj-33" : [ "dryWet[61]", "dryWet", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-151::obj-54::obj-35" : [ "smoothTime[83]", "smoothTime", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-151::obj-54::obj-5" : [ "damp[82]", "damp", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-151::obj-54::obj-9" : [ "crossover[83]", "crossover", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-153::obj-54::obj-10" : [ "highPass[82]", "highPass", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-153::obj-54::obj-12" : [ "fdnGain[82]", "fdnGain", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-153::obj-54::obj-2" : [ "early[59]", "early", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-153::obj-54::obj-3" : [ "feedback[84]", "feedback", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-153::obj-54::obj-33" : [ "dryWet[60]", "dryWet", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-153::obj-54::obj-35" : [ "smoothTime[59]", "smoothTime", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-153::obj-54::obj-5" : [ "damp[81]", "damp", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-153::obj-54::obj-9" : [ "crossover[59]", "crossover", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-33::obj-54::obj-10" : [ "highPass[144]", "highPass", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-33::obj-54::obj-12" : [ "fdnGain[144]", "fdnGain", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-33::obj-54::obj-2" : [ "early[144]", "early", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-33::obj-54::obj-3" : [ "feedback[145]", "feedback", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-33::obj-54::obj-33" : [ "dryWet[146]", "dryWet", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-33::obj-54::obj-35" : [ "smoothTime[104]", "smoothTime", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-33::obj-54::obj-5" : [ "damp[144]", "damp", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-33::obj-54::obj-9" : [ "crossover[105]", "crossover", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-35::obj-54::obj-10" : [ "highPass[143]", "highPass", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-35::obj-54::obj-12" : [ "fdnGain[143]", "fdnGain", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-35::obj-54::obj-2" : [ "early[143]", "early", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-35::obj-54::obj-3" : [ "feedback[144]", "feedback", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-35::obj-54::obj-33" : [ "dryWet[145]", "dryWet", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-35::obj-54::obj-35" : [ "smoothTime[110]", "smoothTime", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-35::obj-54::obj-5" : [ "damp[143]", "damp", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-35::obj-54::obj-9" : [ "crossover[104]", "crossover", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-38::obj-54::obj-10" : [ "highPass[142]", "highPass", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-38::obj-54::obj-12" : [ "fdnGain[110]", "fdnGain", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-38::obj-54::obj-2" : [ "early[135]", "early", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-38::obj-54::obj-3" : [ "feedback[100]", "feedback", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-38::obj-54::obj-33" : [ "dryWet[144]", "dryWet", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-38::obj-54::obj-35" : [ "smoothTime[109]", "smoothTime", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-38::obj-54::obj-5" : [ "damp[142]", "damp", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-38::obj-54::obj-9" : [ "crossover[99]", "crossover", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-40::obj-54::obj-10" : [ "highPass[106]", "highPass", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-40::obj-54::obj-12" : [ "fdnGain[109]", "fdnGain", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-40::obj-54::obj-2" : [ "early[134]", "early", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-40::obj-54::obj-3" : [ "feedback[99]", "feedback", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-40::obj-54::obj-33" : [ "dryWet[86]", "dryWet", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-40::obj-54::obj-35" : [ "smoothTime[103]", "smoothTime", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-40::obj-54::obj-5" : [ "damp[141]", "damp", 0 ],
			"obj-3::obj-15::obj-175::obj-119::obj-40::obj-54::obj-9" : [ "crossover[103]", "crossover", 0 ],
			"obj-3::obj-229" : [ "live.text[6]", "live.text", 0 ],
			"obj-3::obj-232" : [ "live.text[1]", "live.text", 0 ],
			"obj-3::obj-236::obj-104" : [ "live.drop[4]", "live.drop", 0 ],
			"obj-3::obj-236::obj-11" : [ "loop", "loop", 0 ],
			"obj-3::obj-236::obj-126" : [ "lengthabsolute", "lengthabsolute", 0 ],
			"obj-3::obj-236::obj-128" : [ "startabsolute", "startabsolute", 0 ],
			"obj-3::obj-236::obj-138" : [ "voices", "voices", 0 ],
			"obj-3::obj-236::obj-140" : [ "steal", "steal", 0 ],
			"obj-3::obj-236::obj-167" : [ "gain", "gain", 0 ],
			"obj-3::obj-236::obj-173" : [ "absoluteview", "absoluteview", 0 ],
			"obj-3::obj-236::obj-193" : [ "pitch", "pitch", 0 ],
			"obj-3::obj-236::obj-197" : [ "timestretch", "timestretch", 0 ],
			"obj-3::obj-236::obj-2" : [ "out", "out", 0 ],
			"obj-3::obj-236::obj-216" : [ "tabopen", "tabopen", 1 ],
			"obj-3::obj-236::obj-255" : [ "speed", "speed", 0 ],
			"obj-3::obj-236::obj-38" : [ "in", "in", 0 ],
			"obj-3::obj-236::obj-46" : [ "incurve", "incurve", 0 ],
			"obj-3::obj-236::obj-52" : [ "algorithm", "algorithm", 0 ],
			"obj-3::obj-236::obj-55" : [ "start", "start", 0 ],
			"obj-3::obj-236::obj-58" : [ "length", "length", 0 ],
			"obj-3::obj-236::obj-67" : [ "outcurve", "outcurve", 0 ],
			"obj-3::obj-7" : [ "live.text[7]", "live.text", 0 ],
			"obj-3::obj-9" : [ "live.text[8]", "live.text", 0 ],
			"obj-4::obj-154" : [ "live.dial[85]", "feedback", 0 ],
			"obj-4::obj-157" : [ "toggle", "toggle", 0 ],
			"obj-4::obj-158" : [ "toggle[1]", "toggle[1]", 0 ],
			"obj-4::obj-161" : [ "live.dial[74]", "gain", 0 ],
			"obj-4::obj-163" : [ "live.dial[87]", "damping", 0 ],
			"obj-4::obj-164" : [ "live.dial[88]", "crossover", 0 ],
			"obj-4::obj-19" : [ "live.dial[80]", "rolloff", 0 ],
			"obj-4::obj-24::obj-43" : [ "live.gain~[3]", "live.gain~[1]", 0 ],
			"obj-4::obj-26::obj-119::obj-144::obj-54::obj-10" : [ "highPass[45]", "highPass", 0 ],
			"obj-4::obj-26::obj-119::obj-144::obj-54::obj-12" : [ "fdnGain[45]", "fdnGain", 0 ],
			"obj-4::obj-26::obj-119::obj-144::obj-54::obj-2" : [ "early[46]", "early", 0 ],
			"obj-4::obj-26::obj-119::obj-144::obj-54::obj-3" : [ "feedback[45]", "feedback", 0 ],
			"obj-4::obj-26::obj-119::obj-144::obj-54::obj-33" : [ "dryWet[47]", "dryWet", 0 ],
			"obj-4::obj-26::obj-119::obj-144::obj-54::obj-35" : [ "smoothTime[46]", "smoothTime", 0 ],
			"obj-4::obj-26::obj-119::obj-144::obj-54::obj-5" : [ "damp[44]", "damp", 0 ],
			"obj-4::obj-26::obj-119::obj-144::obj-54::obj-9" : [ "crossover[46]", "crossover", 0 ],
			"obj-4::obj-26::obj-119::obj-149::obj-54::obj-10" : [ "highPass[44]", "highPass", 0 ],
			"obj-4::obj-26::obj-119::obj-149::obj-54::obj-12" : [ "fdnGain[44]", "fdnGain", 0 ],
			"obj-4::obj-26::obj-119::obj-149::obj-54::obj-2" : [ "early[45]", "early", 0 ],
			"obj-4::obj-26::obj-119::obj-149::obj-54::obj-3" : [ "feedback[44]", "feedback", 0 ],
			"obj-4::obj-26::obj-119::obj-149::obj-54::obj-33" : [ "dryWet[46]", "dryWet", 0 ],
			"obj-4::obj-26::obj-119::obj-149::obj-54::obj-35" : [ "smoothTime[45]", "smoothTime", 0 ],
			"obj-4::obj-26::obj-119::obj-149::obj-54::obj-5" : [ "damp[43]", "damp", 0 ],
			"obj-4::obj-26::obj-119::obj-149::obj-54::obj-9" : [ "crossover[45]", "crossover", 0 ],
			"obj-4::obj-26::obj-119::obj-151::obj-54::obj-10" : [ "highPass[43]", "highPass", 0 ],
			"obj-4::obj-26::obj-119::obj-151::obj-54::obj-12" : [ "fdnGain[43]", "fdnGain", 0 ],
			"obj-4::obj-26::obj-119::obj-151::obj-54::obj-2" : [ "early[44]", "early", 0 ],
			"obj-4::obj-26::obj-119::obj-151::obj-54::obj-3" : [ "feedback[43]", "feedback", 0 ],
			"obj-4::obj-26::obj-119::obj-151::obj-54::obj-33" : [ "dryWet[45]", "dryWet", 0 ],
			"obj-4::obj-26::obj-119::obj-151::obj-54::obj-35" : [ "smoothTime[44]", "smoothTime", 0 ],
			"obj-4::obj-26::obj-119::obj-151::obj-54::obj-5" : [ "damp[42]", "damp", 0 ],
			"obj-4::obj-26::obj-119::obj-151::obj-54::obj-9" : [ "crossover[44]", "crossover", 0 ],
			"obj-4::obj-26::obj-119::obj-153::obj-54::obj-10" : [ "highPass[42]", "highPass", 0 ],
			"obj-4::obj-26::obj-119::obj-153::obj-54::obj-12" : [ "fdnGain[42]", "fdnGain", 0 ],
			"obj-4::obj-26::obj-119::obj-153::obj-54::obj-2" : [ "early[43]", "early", 0 ],
			"obj-4::obj-26::obj-119::obj-153::obj-54::obj-3" : [ "feedback[42]", "feedback", 0 ],
			"obj-4::obj-26::obj-119::obj-153::obj-54::obj-33" : [ "dryWet[44]", "dryWet", 0 ],
			"obj-4::obj-26::obj-119::obj-153::obj-54::obj-35" : [ "smoothTime[43]", "smoothTime", 0 ],
			"obj-4::obj-26::obj-119::obj-153::obj-54::obj-5" : [ "damp[41]", "damp", 0 ],
			"obj-4::obj-26::obj-119::obj-153::obj-54::obj-9" : [ "crossover[43]", "crossover", 0 ],
			"obj-4::obj-26::obj-119::obj-33::obj-54::obj-10" : [ "highPass[49]", "highPass", 0 ],
			"obj-4::obj-26::obj-119::obj-33::obj-54::obj-12" : [ "fdnGain[49]", "fdnGain", 0 ],
			"obj-4::obj-26::obj-119::obj-33::obj-54::obj-2" : [ "early[50]", "early", 0 ],
			"obj-4::obj-26::obj-119::obj-33::obj-54::obj-3" : [ "feedback[49]", "feedback", 0 ],
			"obj-4::obj-26::obj-119::obj-33::obj-54::obj-33" : [ "dryWet[51]", "dryWet", 0 ],
			"obj-4::obj-26::obj-119::obj-33::obj-54::obj-35" : [ "smoothTime[50]", "smoothTime", 0 ],
			"obj-4::obj-26::obj-119::obj-33::obj-54::obj-5" : [ "damp[48]", "damp", 0 ],
			"obj-4::obj-26::obj-119::obj-33::obj-54::obj-9" : [ "crossover[50]", "crossover", 0 ],
			"obj-4::obj-26::obj-119::obj-35::obj-54::obj-10" : [ "highPass[48]", "highPass", 0 ],
			"obj-4::obj-26::obj-119::obj-35::obj-54::obj-12" : [ "fdnGain[48]", "fdnGain", 0 ],
			"obj-4::obj-26::obj-119::obj-35::obj-54::obj-2" : [ "early[49]", "early", 0 ],
			"obj-4::obj-26::obj-119::obj-35::obj-54::obj-3" : [ "feedback[48]", "feedback", 0 ],
			"obj-4::obj-26::obj-119::obj-35::obj-54::obj-33" : [ "dryWet[50]", "dryWet", 0 ],
			"obj-4::obj-26::obj-119::obj-35::obj-54::obj-35" : [ "smoothTime[49]", "smoothTime", 0 ],
			"obj-4::obj-26::obj-119::obj-35::obj-54::obj-5" : [ "damp[47]", "damp", 0 ],
			"obj-4::obj-26::obj-119::obj-35::obj-54::obj-9" : [ "crossover[49]", "crossover", 0 ],
			"obj-4::obj-26::obj-119::obj-38::obj-54::obj-10" : [ "highPass[47]", "highPass", 0 ],
			"obj-4::obj-26::obj-119::obj-38::obj-54::obj-12" : [ "fdnGain[47]", "fdnGain", 0 ],
			"obj-4::obj-26::obj-119::obj-38::obj-54::obj-2" : [ "early[48]", "early", 0 ],
			"obj-4::obj-26::obj-119::obj-38::obj-54::obj-3" : [ "feedback[47]", "feedback", 0 ],
			"obj-4::obj-26::obj-119::obj-38::obj-54::obj-33" : [ "dryWet[49]", "dryWet", 0 ],
			"obj-4::obj-26::obj-119::obj-38::obj-54::obj-35" : [ "smoothTime[48]", "smoothTime", 0 ],
			"obj-4::obj-26::obj-119::obj-38::obj-54::obj-5" : [ "damp[46]", "damp", 0 ],
			"obj-4::obj-26::obj-119::obj-38::obj-54::obj-9" : [ "crossover[48]", "crossover", 0 ],
			"obj-4::obj-26::obj-119::obj-40::obj-54::obj-10" : [ "highPass[46]", "highPass", 0 ],
			"obj-4::obj-26::obj-119::obj-40::obj-54::obj-12" : [ "fdnGain[46]", "fdnGain", 0 ],
			"obj-4::obj-26::obj-119::obj-40::obj-54::obj-2" : [ "early[47]", "early", 0 ],
			"obj-4::obj-26::obj-119::obj-40::obj-54::obj-3" : [ "feedback[46]", "feedback", 0 ],
			"obj-4::obj-26::obj-119::obj-40::obj-54::obj-33" : [ "dryWet[48]", "dryWet", 0 ],
			"obj-4::obj-26::obj-119::obj-40::obj-54::obj-35" : [ "smoothTime[47]", "smoothTime", 0 ],
			"obj-4::obj-26::obj-119::obj-40::obj-54::obj-5" : [ "damp[45]", "damp", 0 ],
			"obj-4::obj-26::obj-119::obj-40::obj-54::obj-9" : [ "crossover[47]", "crossover", 0 ],
			"obj-4::obj-84" : [ "live.dial[84]", "pre-tilt", 0 ],
			"obj-5::obj-24::obj-43" : [ "live.gain~[6]", "live.gain~[1]", 0 ],
			"obj-5::obj-26::obj-119::obj-144::obj-54::obj-10" : [ "highPass[98]", "highPass", 0 ],
			"obj-5::obj-26::obj-119::obj-144::obj-54::obj-12" : [ "fdnGain[96]", "fdnGain", 0 ],
			"obj-5::obj-26::obj-119::obj-144::obj-54::obj-2" : [ "early[104]", "early", 0 ],
			"obj-5::obj-26::obj-119::obj-144::obj-54::obj-3" : [ "feedback[133]", "feedback", 0 ],
			"obj-5::obj-26::obj-119::obj-144::obj-54::obj-33" : [ "dryWet[101]", "dryWet", 0 ],
			"obj-5::obj-26::obj-119::obj-144::obj-54::obj-35" : [ "smoothTime[146]", "smoothTime", 0 ],
			"obj-5::obj-26::obj-119::obj-144::obj-54::obj-5" : [ "damp[116]", "damp", 0 ],
			"obj-5::obj-26::obj-119::obj-144::obj-54::obj-9" : [ "crossover[145]", "crossover", 0 ],
			"obj-5::obj-26::obj-119::obj-149::obj-54::obj-10" : [ "highPass[97]", "highPass", 0 ],
			"obj-5::obj-26::obj-119::obj-149::obj-54::obj-12" : [ "fdnGain[116]", "fdnGain", 0 ],
			"obj-5::obj-26::obj-119::obj-149::obj-54::obj-2" : [ "early[100]", "early", 0 ],
			"obj-5::obj-26::obj-119::obj-149::obj-54::obj-3" : [ "feedback[97]", "feedback", 0 ],
			"obj-5::obj-26::obj-119::obj-149::obj-54::obj-33" : [ "dryWet[100]", "dryWet", 0 ],
			"obj-5::obj-26::obj-119::obj-149::obj-54::obj-35" : [ "smoothTime[145]", "smoothTime", 0 ],
			"obj-5::obj-26::obj-119::obj-149::obj-54::obj-5" : [ "damp[115]", "damp", 0 ],
			"obj-5::obj-26::obj-119::obj-149::obj-54::obj-9" : [ "crossover[144]", "crossover", 0 ],
			"obj-5::obj-26::obj-119::obj-151::obj-54::obj-10" : [ "highPass[96]", "highPass", 0 ],
			"obj-5::obj-26::obj-119::obj-151::obj-54::obj-12" : [ "fdnGain[123]", "fdnGain", 0 ],
			"obj-5::obj-26::obj-119::obj-151::obj-54::obj-2" : [ "early[99]", "early", 0 ],
			"obj-5::obj-26::obj-119::obj-151::obj-54::obj-3" : [ "feedback[96]", "feedback", 0 ],
			"obj-5::obj-26::obj-119::obj-151::obj-54::obj-33" : [ "dryWet[99]", "dryWet", 0 ],
			"obj-5::obj-26::obj-119::obj-151::obj-54::obj-35" : [ "smoothTime[101]", "smoothTime", 0 ],
			"obj-5::obj-26::obj-119::obj-151::obj-54::obj-5" : [ "damp[106]", "damp", 0 ],
			"obj-5::obj-26::obj-119::obj-151::obj-54::obj-9" : [ "crossover[101]", "crossover", 0 ],
			"obj-5::obj-26::obj-119::obj-153::obj-54::obj-10" : [ "highPass[122]", "highPass", 0 ],
			"obj-5::obj-26::obj-119::obj-153::obj-54::obj-12" : [ "fdnGain[122]", "fdnGain", 0 ],
			"obj-5::obj-26::obj-119::obj-153::obj-54::obj-2" : [ "early[121]", "early", 0 ],
			"obj-5::obj-26::obj-119::obj-153::obj-54::obj-3" : [ "feedback[112]", "feedback", 0 ],
			"obj-5::obj-26::obj-119::obj-153::obj-54::obj-33" : [ "dryWet[87]", "dryWet", 0 ],
			"obj-5::obj-26::obj-119::obj-153::obj-54::obj-35" : [ "smoothTime[100]", "smoothTime", 0 ],
			"obj-5::obj-26::obj-119::obj-153::obj-54::obj-5" : [ "damp[105]", "damp", 0 ],
			"obj-5::obj-26::obj-119::obj-153::obj-54::obj-9" : [ "crossover[100]", "crossover", 0 ],
			"obj-5::obj-26::obj-119::obj-33::obj-54::obj-10" : [ "highPass[115]", "highPass", 0 ],
			"obj-5::obj-26::obj-119::obj-33::obj-54::obj-12" : [ "fdnGain[85]", "fdnGain", 0 ],
			"obj-5::obj-26::obj-119::obj-33::obj-54::obj-2" : [ "early[116]", "early", 0 ],
			"obj-5::obj-26::obj-119::obj-33::obj-54::obj-3" : [ "feedback[113]", "feedback", 0 ],
			"obj-5::obj-26::obj-119::obj-33::obj-54::obj-33" : [ "dryWet[114]", "dryWet", 0 ],
			"obj-5::obj-26::obj-119::obj-33::obj-54::obj-35" : [ "smoothTime[150]", "smoothTime", 0 ],
			"obj-5::obj-26::obj-119::obj-33::obj-54::obj-5" : [ "damp[85]", "damp", 0 ],
			"obj-5::obj-26::obj-119::obj-33::obj-54::obj-9" : [ "crossover[149]", "crossover", 0 ],
			"obj-5::obj-26::obj-119::obj-35::obj-54::obj-10" : [ "highPass[135]", "highPass", 0 ],
			"obj-5::obj-26::obj-119::obj-35::obj-54::obj-12" : [ "fdnGain[135]", "fdnGain", 0 ],
			"obj-5::obj-26::obj-119::obj-35::obj-54::obj-2" : [ "early[115]", "early", 0 ],
			"obj-5::obj-26::obj-119::obj-35::obj-54::obj-3" : [ "feedback[98]", "feedback", 0 ],
			"obj-5::obj-26::obj-119::obj-35::obj-54::obj-33" : [ "dryWet[113]", "dryWet", 0 ],
			"obj-5::obj-26::obj-119::obj-35::obj-54::obj-35" : [ "smoothTime[149]", "smoothTime", 0 ],
			"obj-5::obj-26::obj-119::obj-35::obj-54::obj-5" : [ "damp[107]", "damp", 0 ],
			"obj-5::obj-26::obj-119::obj-35::obj-54::obj-9" : [ "crossover[148]", "crossover", 0 ],
			"obj-5::obj-26::obj-119::obj-38::obj-54::obj-10" : [ "highPass[134]", "highPass", 0 ],
			"obj-5::obj-26::obj-119::obj-38::obj-54::obj-12" : [ "fdnGain[134]", "fdnGain", 0 ],
			"obj-5::obj-26::obj-119::obj-38::obj-54::obj-2" : [ "early[133]", "early", 0 ],
			"obj-5::obj-26::obj-119::obj-38::obj-54::obj-3" : [ "feedback[136]", "feedback", 0 ],
			"obj-5::obj-26::obj-119::obj-38::obj-54::obj-33" : [ "dryWet[135]", "dryWet", 0 ],
			"obj-5::obj-26::obj-119::obj-38::obj-54::obj-35" : [ "smoothTime[148]", "smoothTime", 0 ],
			"obj-5::obj-26::obj-119::obj-38::obj-54::obj-5" : [ "damp[97]", "damp", 0 ],
			"obj-5::obj-26::obj-119::obj-38::obj-54::obj-9" : [ "crossover[147]", "crossover", 0 ],
			"obj-5::obj-26::obj-119::obj-40::obj-54::obj-10" : [ "highPass[99]", "highPass", 0 ],
			"obj-5::obj-26::obj-119::obj-40::obj-54::obj-12" : [ "fdnGain[97]", "fdnGain", 0 ],
			"obj-5::obj-26::obj-119::obj-40::obj-54::obj-2" : [ "early[101]", "early", 0 ],
			"obj-5::obj-26::obj-119::obj-40::obj-54::obj-3" : [ "feedback[134]", "feedback", 0 ],
			"obj-5::obj-26::obj-119::obj-40::obj-54::obj-33" : [ "dryWet[134]", "dryWet", 0 ],
			"obj-5::obj-26::obj-119::obj-40::obj-54::obj-35" : [ "smoothTime[147]", "smoothTime", 0 ],
			"obj-5::obj-26::obj-119::obj-40::obj-54::obj-5" : [ "damp[96]", "damp", 0 ],
			"obj-5::obj-26::obj-119::obj-40::obj-54::obj-9" : [ "crossover[146]", "crossover", 0 ],
			"obj-6::obj-209" : [ "live.dial[77]", "gain", 0 ],
			"obj-6::obj-24::obj-43" : [ "live.gain~[2]", "live.gain~[1]", 0 ],
			"obj-6::obj-26::obj-119::obj-144::obj-54::obj-10" : [ "highPass[37]", "highPass", 0 ],
			"obj-6::obj-26::obj-119::obj-144::obj-54::obj-12" : [ "fdnGain[37]", "fdnGain", 0 ],
			"obj-6::obj-26::obj-119::obj-144::obj-54::obj-2" : [ "early[38]", "early", 0 ],
			"obj-6::obj-26::obj-119::obj-144::obj-54::obj-3" : [ "feedback[37]", "feedback", 0 ],
			"obj-6::obj-26::obj-119::obj-144::obj-54::obj-33" : [ "dryWet[39]", "dryWet", 0 ],
			"obj-6::obj-26::obj-119::obj-144::obj-54::obj-35" : [ "smoothTime[38]", "smoothTime", 0 ],
			"obj-6::obj-26::obj-119::obj-144::obj-54::obj-5" : [ "damp[36]", "damp", 0 ],
			"obj-6::obj-26::obj-119::obj-144::obj-54::obj-9" : [ "crossover[38]", "crossover", 0 ],
			"obj-6::obj-26::obj-119::obj-149::obj-54::obj-10" : [ "highPass[36]", "highPass", 0 ],
			"obj-6::obj-26::obj-119::obj-149::obj-54::obj-12" : [ "fdnGain[36]", "fdnGain", 0 ],
			"obj-6::obj-26::obj-119::obj-149::obj-54::obj-2" : [ "early[37]", "early", 0 ],
			"obj-6::obj-26::obj-119::obj-149::obj-54::obj-3" : [ "feedback[36]", "feedback", 0 ],
			"obj-6::obj-26::obj-119::obj-149::obj-54::obj-33" : [ "dryWet[38]", "dryWet", 0 ],
			"obj-6::obj-26::obj-119::obj-149::obj-54::obj-35" : [ "smoothTime[37]", "smoothTime", 0 ],
			"obj-6::obj-26::obj-119::obj-149::obj-54::obj-5" : [ "damp[35]", "damp", 0 ],
			"obj-6::obj-26::obj-119::obj-149::obj-54::obj-9" : [ "crossover[37]", "crossover", 0 ],
			"obj-6::obj-26::obj-119::obj-151::obj-54::obj-10" : [ "highPass[35]", "highPass", 0 ],
			"obj-6::obj-26::obj-119::obj-151::obj-54::obj-12" : [ "fdnGain[35]", "fdnGain", 0 ],
			"obj-6::obj-26::obj-119::obj-151::obj-54::obj-2" : [ "early[36]", "early", 0 ],
			"obj-6::obj-26::obj-119::obj-151::obj-54::obj-3" : [ "feedback[35]", "feedback", 0 ],
			"obj-6::obj-26::obj-119::obj-151::obj-54::obj-33" : [ "dryWet[37]", "dryWet", 0 ],
			"obj-6::obj-26::obj-119::obj-151::obj-54::obj-35" : [ "smoothTime[36]", "smoothTime", 0 ],
			"obj-6::obj-26::obj-119::obj-151::obj-54::obj-5" : [ "damp[34]", "damp", 0 ],
			"obj-6::obj-26::obj-119::obj-151::obj-54::obj-9" : [ "crossover[36]", "crossover", 0 ],
			"obj-6::obj-26::obj-119::obj-153::obj-54::obj-10" : [ "highPass", "highPass", 0 ],
			"obj-6::obj-26::obj-119::obj-153::obj-54::obj-12" : [ "fdnGain", "fdnGain", 0 ],
			"obj-6::obj-26::obj-119::obj-153::obj-54::obj-2" : [ "early", "early", 0 ],
			"obj-6::obj-26::obj-119::obj-153::obj-54::obj-3" : [ "feedback", "feedback", 0 ],
			"obj-6::obj-26::obj-119::obj-153::obj-54::obj-33" : [ "dryWet", "dryWet", 0 ],
			"obj-6::obj-26::obj-119::obj-153::obj-54::obj-35" : [ "smoothTime", "smoothTime", 0 ],
			"obj-6::obj-26::obj-119::obj-153::obj-54::obj-5" : [ "damp", "damp", 0 ],
			"obj-6::obj-26::obj-119::obj-153::obj-54::obj-9" : [ "crossover", "crossover", 0 ],
			"obj-6::obj-26::obj-119::obj-33::obj-54::obj-10" : [ "highPass[41]", "highPass", 0 ],
			"obj-6::obj-26::obj-119::obj-33::obj-54::obj-12" : [ "fdnGain[41]", "fdnGain", 0 ],
			"obj-6::obj-26::obj-119::obj-33::obj-54::obj-2" : [ "early[42]", "early", 0 ],
			"obj-6::obj-26::obj-119::obj-33::obj-54::obj-3" : [ "feedback[41]", "feedback", 0 ],
			"obj-6::obj-26::obj-119::obj-33::obj-54::obj-33" : [ "dryWet[43]", "dryWet", 0 ],
			"obj-6::obj-26::obj-119::obj-33::obj-54::obj-35" : [ "smoothTime[42]", "smoothTime", 0 ],
			"obj-6::obj-26::obj-119::obj-33::obj-54::obj-5" : [ "damp[40]", "damp", 0 ],
			"obj-6::obj-26::obj-119::obj-33::obj-54::obj-9" : [ "crossover[42]", "crossover", 0 ],
			"obj-6::obj-26::obj-119::obj-35::obj-54::obj-10" : [ "highPass[40]", "highPass", 0 ],
			"obj-6::obj-26::obj-119::obj-35::obj-54::obj-12" : [ "fdnGain[40]", "fdnGain", 0 ],
			"obj-6::obj-26::obj-119::obj-35::obj-54::obj-2" : [ "early[41]", "early", 0 ],
			"obj-6::obj-26::obj-119::obj-35::obj-54::obj-3" : [ "feedback[40]", "feedback", 0 ],
			"obj-6::obj-26::obj-119::obj-35::obj-54::obj-33" : [ "dryWet[42]", "dryWet", 0 ],
			"obj-6::obj-26::obj-119::obj-35::obj-54::obj-35" : [ "smoothTime[41]", "smoothTime", 0 ],
			"obj-6::obj-26::obj-119::obj-35::obj-54::obj-5" : [ "damp[39]", "damp", 0 ],
			"obj-6::obj-26::obj-119::obj-35::obj-54::obj-9" : [ "crossover[41]", "crossover", 0 ],
			"obj-6::obj-26::obj-119::obj-38::obj-54::obj-10" : [ "highPass[39]", "highPass", 0 ],
			"obj-6::obj-26::obj-119::obj-38::obj-54::obj-12" : [ "fdnGain[39]", "fdnGain", 0 ],
			"obj-6::obj-26::obj-119::obj-38::obj-54::obj-2" : [ "early[40]", "early", 0 ],
			"obj-6::obj-26::obj-119::obj-38::obj-54::obj-3" : [ "feedback[39]", "feedback", 0 ],
			"obj-6::obj-26::obj-119::obj-38::obj-54::obj-33" : [ "dryWet[41]", "dryWet", 0 ],
			"obj-6::obj-26::obj-119::obj-38::obj-54::obj-35" : [ "smoothTime[40]", "smoothTime", 0 ],
			"obj-6::obj-26::obj-119::obj-38::obj-54::obj-5" : [ "damp[38]", "damp", 0 ],
			"obj-6::obj-26::obj-119::obj-38::obj-54::obj-9" : [ "crossover[40]", "crossover", 0 ],
			"obj-6::obj-26::obj-119::obj-40::obj-54::obj-10" : [ "highPass[38]", "highPass", 0 ],
			"obj-6::obj-26::obj-119::obj-40::obj-54::obj-12" : [ "fdnGain[38]", "fdnGain", 0 ],
			"obj-6::obj-26::obj-119::obj-40::obj-54::obj-2" : [ "early[39]", "early", 0 ],
			"obj-6::obj-26::obj-119::obj-40::obj-54::obj-3" : [ "feedback[38]", "feedback", 0 ],
			"obj-6::obj-26::obj-119::obj-40::obj-54::obj-33" : [ "dryWet[40]", "dryWet", 0 ],
			"obj-6::obj-26::obj-119::obj-40::obj-54::obj-35" : [ "smoothTime[39]", "smoothTime", 0 ],
			"obj-6::obj-26::obj-119::obj-40::obj-54::obj-5" : [ "damp[37]", "damp", 0 ],
			"obj-6::obj-26::obj-119::obj-40::obj-54::obj-9" : [ "crossover[39]", "crossover", 0 ],
			"obj-6::obj-67" : [ "live.dial[82]", "lockout", 0 ],
			"obj-6::obj-69" : [ "live.dial[83]", "sensitivity", 0 ],
			"obj-7::obj-187" : [ "live.dial[78]", "curve", 0 ],
			"obj-7::obj-24::obj-43" : [ "live.gain~[4]", "live.gain~[1]", 0 ],
			"obj-7::obj-26::obj-119::obj-144::obj-54::obj-10" : [ "highPass[53]", "highPass", 0 ],
			"obj-7::obj-26::obj-119::obj-144::obj-54::obj-12" : [ "fdnGain[53]", "fdnGain", 0 ],
			"obj-7::obj-26::obj-119::obj-144::obj-54::obj-2" : [ "early[54]", "early", 0 ],
			"obj-7::obj-26::obj-119::obj-144::obj-54::obj-3" : [ "feedback[53]", "feedback", 0 ],
			"obj-7::obj-26::obj-119::obj-144::obj-54::obj-33" : [ "dryWet[55]", "dryWet", 0 ],
			"obj-7::obj-26::obj-119::obj-144::obj-54::obj-35" : [ "smoothTime[54]", "smoothTime", 0 ],
			"obj-7::obj-26::obj-119::obj-144::obj-54::obj-5" : [ "damp[52]", "damp", 0 ],
			"obj-7::obj-26::obj-119::obj-144::obj-54::obj-9" : [ "crossover[54]", "crossover", 0 ],
			"obj-7::obj-26::obj-119::obj-149::obj-54::obj-10" : [ "highPass[52]", "highPass", 0 ],
			"obj-7::obj-26::obj-119::obj-149::obj-54::obj-12" : [ "fdnGain[52]", "fdnGain", 0 ],
			"obj-7::obj-26::obj-119::obj-149::obj-54::obj-2" : [ "early[53]", "early", 0 ],
			"obj-7::obj-26::obj-119::obj-149::obj-54::obj-3" : [ "feedback[52]", "feedback", 0 ],
			"obj-7::obj-26::obj-119::obj-149::obj-54::obj-33" : [ "dryWet[54]", "dryWet", 0 ],
			"obj-7::obj-26::obj-119::obj-149::obj-54::obj-35" : [ "smoothTime[53]", "smoothTime", 0 ],
			"obj-7::obj-26::obj-119::obj-149::obj-54::obj-5" : [ "damp[51]", "damp", 0 ],
			"obj-7::obj-26::obj-119::obj-149::obj-54::obj-9" : [ "crossover[53]", "crossover", 0 ],
			"obj-7::obj-26::obj-119::obj-151::obj-54::obj-10" : [ "highPass[51]", "highPass", 0 ],
			"obj-7::obj-26::obj-119::obj-151::obj-54::obj-12" : [ "fdnGain[51]", "fdnGain", 0 ],
			"obj-7::obj-26::obj-119::obj-151::obj-54::obj-2" : [ "early[52]", "early", 0 ],
			"obj-7::obj-26::obj-119::obj-151::obj-54::obj-3" : [ "feedback[51]", "feedback", 0 ],
			"obj-7::obj-26::obj-119::obj-151::obj-54::obj-33" : [ "dryWet[53]", "dryWet", 0 ],
			"obj-7::obj-26::obj-119::obj-151::obj-54::obj-35" : [ "smoothTime[52]", "smoothTime", 0 ],
			"obj-7::obj-26::obj-119::obj-151::obj-54::obj-5" : [ "damp[50]", "damp", 0 ],
			"obj-7::obj-26::obj-119::obj-151::obj-54::obj-9" : [ "crossover[52]", "crossover", 0 ],
			"obj-7::obj-26::obj-119::obj-153::obj-54::obj-10" : [ "highPass[50]", "highPass", 0 ],
			"obj-7::obj-26::obj-119::obj-153::obj-54::obj-12" : [ "fdnGain[50]", "fdnGain", 0 ],
			"obj-7::obj-26::obj-119::obj-153::obj-54::obj-2" : [ "early[51]", "early", 0 ],
			"obj-7::obj-26::obj-119::obj-153::obj-54::obj-3" : [ "feedback[50]", "feedback", 0 ],
			"obj-7::obj-26::obj-119::obj-153::obj-54::obj-33" : [ "dryWet[52]", "dryWet", 0 ],
			"obj-7::obj-26::obj-119::obj-153::obj-54::obj-35" : [ "smoothTime[51]", "smoothTime", 0 ],
			"obj-7::obj-26::obj-119::obj-153::obj-54::obj-5" : [ "damp[49]", "damp", 0 ],
			"obj-7::obj-26::obj-119::obj-153::obj-54::obj-9" : [ "crossover[51]", "crossover", 0 ],
			"obj-7::obj-26::obj-119::obj-33::obj-54::obj-10" : [ "highPass[57]", "highPass", 0 ],
			"obj-7::obj-26::obj-119::obj-33::obj-54::obj-12" : [ "fdnGain[57]", "fdnGain", 0 ],
			"obj-7::obj-26::obj-119::obj-33::obj-54::obj-2" : [ "early[58]", "early", 0 ],
			"obj-7::obj-26::obj-119::obj-33::obj-54::obj-3" : [ "feedback[57]", "feedback", 0 ],
			"obj-7::obj-26::obj-119::obj-33::obj-54::obj-33" : [ "dryWet[59]", "dryWet", 0 ],
			"obj-7::obj-26::obj-119::obj-33::obj-54::obj-35" : [ "smoothTime[58]", "smoothTime", 0 ],
			"obj-7::obj-26::obj-119::obj-33::obj-54::obj-5" : [ "damp[56]", "damp", 0 ],
			"obj-7::obj-26::obj-119::obj-33::obj-54::obj-9" : [ "crossover[58]", "crossover", 0 ],
			"obj-7::obj-26::obj-119::obj-35::obj-54::obj-10" : [ "highPass[56]", "highPass", 0 ],
			"obj-7::obj-26::obj-119::obj-35::obj-54::obj-12" : [ "fdnGain[56]", "fdnGain", 0 ],
			"obj-7::obj-26::obj-119::obj-35::obj-54::obj-2" : [ "early[57]", "early", 0 ],
			"obj-7::obj-26::obj-119::obj-35::obj-54::obj-3" : [ "feedback[56]", "feedback", 0 ],
			"obj-7::obj-26::obj-119::obj-35::obj-54::obj-33" : [ "dryWet[58]", "dryWet", 0 ],
			"obj-7::obj-26::obj-119::obj-35::obj-54::obj-35" : [ "smoothTime[57]", "smoothTime", 0 ],
			"obj-7::obj-26::obj-119::obj-35::obj-54::obj-5" : [ "damp[55]", "damp", 0 ],
			"obj-7::obj-26::obj-119::obj-35::obj-54::obj-9" : [ "crossover[57]", "crossover", 0 ],
			"obj-7::obj-26::obj-119::obj-38::obj-54::obj-10" : [ "highPass[55]", "highPass", 0 ],
			"obj-7::obj-26::obj-119::obj-38::obj-54::obj-12" : [ "fdnGain[55]", "fdnGain", 0 ],
			"obj-7::obj-26::obj-119::obj-38::obj-54::obj-2" : [ "early[56]", "early", 0 ],
			"obj-7::obj-26::obj-119::obj-38::obj-54::obj-3" : [ "feedback[55]", "feedback", 0 ],
			"obj-7::obj-26::obj-119::obj-38::obj-54::obj-33" : [ "dryWet[57]", "dryWet", 0 ],
			"obj-7::obj-26::obj-119::obj-38::obj-54::obj-35" : [ "smoothTime[56]", "smoothTime", 0 ],
			"obj-7::obj-26::obj-119::obj-38::obj-54::obj-5" : [ "damp[54]", "damp", 0 ],
			"obj-7::obj-26::obj-119::obj-38::obj-54::obj-9" : [ "crossover[56]", "crossover", 0 ],
			"obj-7::obj-26::obj-119::obj-40::obj-54::obj-10" : [ "highPass[54]", "highPass", 0 ],
			"obj-7::obj-26::obj-119::obj-40::obj-54::obj-12" : [ "fdnGain[54]", "fdnGain", 0 ],
			"obj-7::obj-26::obj-119::obj-40::obj-54::obj-2" : [ "early[55]", "early", 0 ],
			"obj-7::obj-26::obj-119::obj-40::obj-54::obj-3" : [ "feedback[54]", "feedback", 0 ],
			"obj-7::obj-26::obj-119::obj-40::obj-54::obj-33" : [ "dryWet[56]", "dryWet", 0 ],
			"obj-7::obj-26::obj-119::obj-40::obj-54::obj-35" : [ "smoothTime[55]", "smoothTime", 0 ],
			"obj-7::obj-26::obj-119::obj-40::obj-54::obj-5" : [ "damp[53]", "damp", 0 ],
			"obj-7::obj-26::obj-119::obj-40::obj-54::obj-9" : [ "crossover[55]", "crossover", 0 ],
			"obj-7::obj-67" : [ "live.dial[95]", "lockout", 0 ],
			"obj-7::obj-69" : [ "live.dial[96]", "sensitivity", 0 ],
			"obj-7::obj-79" : [ "live.dial[92]", "release", 0 ],
			"obj-7::obj-80" : [ "live.dial[93]", "hold", 0 ],
			"obj-7::obj-81" : [ "live.dial[94]", "attack", 0 ],
			"obj-7::obj-82" : [ "live.dial[97]", "latency", 0 ],
			"parameterbanks" : 			{
				"0" : 				{
					"index" : 0,
					"name" : "",
					"parameters" : [ "-", "-", "-", "-", "-", "-", "-", "-" ],
					"buttons" : [ "-", "-", "-", "-", "-", "-", "-", "-" ]
				}

			}
,
			"parameter_overrides" : 			{
				"obj-2::obj-13::obj-43" : 				{
					"parameter_longname" : "live.gain~[7]"
				}
,
				"obj-38::obj-24::obj-43" : 				{
					"parameter_longname" : "live.gain~[5]"
				}
,
				"obj-3::obj-138::obj-43" : 				{
					"parameter_longname" : "live.gain~[8]"
				}
,
				"obj-4::obj-24::obj-43" : 				{
					"parameter_longname" : "live.gain~[3]"
				}
,
				"obj-5::obj-24::obj-43" : 				{
					"parameter_longname" : "live.gain~[6]"
				}
,
				"obj-6::obj-24::obj-43" : 				{
					"parameter_longname" : "live.gain~[2]"
				}
,
				"obj-7::obj-24::obj-43" : 				{
					"parameter_longname" : "live.gain~[4]"
				}

			}
,
			"inherited_shortname" : 1
		}
,
		"autosave" : 0,
		"styles" : [ 			{
				"name" : "AudioStatus_Menu",
				"default" : 				{
					"bgfillcolor" : 					{
						"angle" : 270.0,
						"autogradient" : 0,
						"color" : [ 0.294118, 0.313726, 0.337255, 1 ],
						"color1" : [ 0.454902, 0.462745, 0.482353, 0.0 ],
						"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
						"proportion" : 0.39,
						"type" : "color"
					}

				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "Luca",
				"default" : 				{
					"accentcolor" : [ 0.32549, 0.345098, 0.372549, 1.0 ],
					"bgcolor" : [ 0.904179, 0.895477, 0.842975, 0.56 ],
					"bgfillcolor" : 					{
						"angle" : 270.0,
						"autogradient" : 0,
						"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
						"color1" : [ 0.862745, 0.870588, 0.878431, 1.0 ],
						"color2" : [ 0.65098, 0.666667, 0.662745, 1.0 ],
						"proportion" : 0.39,
						"type" : "gradient"
					}
,
					"color" : [ 0.475135, 0.293895, 0.251069, 1.0 ],
					"elementcolor" : [ 0.786675, 0.801885, 0.845022, 1.0 ],
					"fontname" : [ "Open Sans Semibold" ],
					"selectioncolor" : [ 0.720698, 0.16723, 0.080014, 1.0 ],
					"textcolor_inverse" : [ 0.239216, 0.254902, 0.278431, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "Matt",
				"default" : 				{
					"fontface" : [ 1 ],
					"fontsize" : [ 10.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "PAt_style0",
				"default" : 				{
					"accentcolor" : [ 0.65098, 0.666667, 0.662745, 1.0 ],
					"bgcolor" : [ 0.901961, 0.901961, 0.901961, 1.0 ],
					"bgfillcolor" : 					{
						"angle" : 270.0,
						"autogradient" : 0,
						"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
						"color1" : [ 0.862745, 0.870588, 0.878431, 1.0 ],
						"color2" : [ 0.862745, 0.870588, 0.878431, 1.0 ],
						"proportion" : 0.39,
						"type" : "gradient"
					}
,
					"clearcolor" : [ 1.0, 0.947758, 0.687073, 1.0 ],
					"color" : [ 0.952941, 0.564706, 0.098039, 1.0 ],
					"fontname" : [ "Arial" ],
					"fontsize" : [ 12.0 ],
					"textcolor_inverse" : [ 0.0, 0.0, 0.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "WTF",
				"default" : 				{
					"accentcolor" : [ 0.50764, 0.065317, 0.112129, 1.0 ],
					"bgcolor" : [ 0.163647, 0.174699, 0.17409, 1.0 ],
					"bgfillcolor" : 					{
						"angle" : 270.0,
						"autogradient" : 0,
						"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
						"color1" : [ 0.32549, 0.345098, 0.372549, 1.0 ],
						"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
						"proportion" : 0.39,
						"type" : "gradient"
					}
,
					"color" : [ 0.113725, 0.580392, 0.737255, 1.0 ],
					"elementcolor" : [ 0.461105, 0.492646, 0.591878, 1.0 ],
					"fontname" : [ "HydrogenType" ],
					"fontsize" : [ 18.0 ],
					"patchlinecolor" : [ 0.231373, 0.121569, 0.305882, 0.9 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classic",
				"default" : 				{
					"accentcolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ],
					"bgcolor" : [ 0.83978, 0.839941, 0.839753, 1.0 ],
					"bgfillcolor" : 					{
						"angle" : 270.0,
						"color" : [ 0.839216, 0.839216, 0.839216, 1.0 ],
						"color1" : [ 0.83978, 0.839941, 0.839753, 1.0 ],
						"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
						"proportion" : 0.39,
						"type" : "color"
					}
,
					"color" : [ 0.498039, 0.498039, 0.498039, 1.0 ],
					"fontname" : [ "Geneva" ],
					"fontsize" : [ 9.0 ],
					"patchlinecolor" : [ 0.0, 0.0, 0.0, 1.0 ],
					"textcolor_inverse" : [ 0.0, 0.0, 0.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicButton",
				"default" : 				{
					"color" : [ 1.0, 0.890196, 0.090196, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicDial",
				"default" : 				{
					"color" : [ 1.0, 0.890196, 0.090196, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicGain~",
				"default" : 				{
					"color" : [ 0.380392, 0.380392, 0.380392, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicGswitch",
				"default" : 				{
					"accentcolor" : [ 1.0, 1.0, 1.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicGswitch2",
				"default" : 				{
					"accentcolor" : [ 1.0, 1.0, 1.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicKslider",
				"default" : 				{
					"bgcolor" : [ 0.0, 0.0, 0.0, 1.0 ],
					"color" : [ 1.0, 1.0, 1.0, 1.0 ],
					"elementcolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ],
					"selectioncolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicLed",
				"default" : 				{
					"color" : [ 1.0, 0.0, 0.0, 1.0 ],
					"elementcolor" : [ 0.6, 0.0, 0.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicMatrixctrl",
				"default" : 				{
					"color" : [ 1.0, 0.0, 0.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicMeter~",
				"default" : 				{
					"bgcolor" : [ 0.380392, 0.380392, 0.380392, 1.0 ],
					"elementcolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicNodes",
				"default" : 				{
					"color" : [ 0.839216, 0.839216, 0.839216, 1.0 ],
					"elementcolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ],
					"fontsize" : [ 9.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicNslider",
				"default" : 				{
					"color" : [ 0.0, 0.0, 0.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicNumber",
				"default" : 				{
					"selectioncolor" : [ 1.0, 0.890196, 0.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicPictslider",
				"default" : 				{
					"elementcolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicPreset",
				"default" : 				{
					"color" : [ 1.0, 0.890196, 0.090196, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicScope~",
				"default" : 				{
					"bgcolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ],
					"color" : [ 0.462745, 0.933333, 0.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicTab",
				"default" : 				{
					"color" : [ 0.498039, 0.498039, 0.498039, 1.0 ],
					"elementcolor" : [ 0.839216, 0.839216, 0.839216, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicTextbutton",
				"default" : 				{
					"accentcolor" : [ 0.0, 0.0, 0.0, 1.0 ],
					"color" : [ 1.0, 1.0, 1.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicToggle",
				"default" : 				{
					"color" : [ 0.380392, 0.380392, 0.380392, 1.0 ],
					"elementcolor" : [ 0.376471, 0.384314, 0.4, 0.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicUmenu",
				"default" : 				{
					"color" : [ 1.0, 1.0, 1.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "classicWaveform~",
				"default" : 				{
					"color" : [ 0.380392, 0.380392, 0.380392, 1.0 ],
					"selectioncolor" : [ 0.498039, 0.498039, 0.498039, 0.5 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "dark-night-patch",
				"default" : 				{
					"accentcolor" : [ 0.952941, 0.564706, 0.098039, 1.0 ],
					"bgfillcolor" : 					{
						"angle" : 270.0,
						"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
						"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
						"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
						"proportion" : 0.39,
						"type" : "gradient"
					}
,
					"patchlinecolor" : [ 0.439216, 0.74902, 0.254902, 0.898039 ],
					"textcolor" : [ 0.862745, 0.870588, 0.878431, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "jpatcher001",
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "jpatcher002",
				"default" : 				{
					"bgfillcolor" : 					{
						"angle" : 270.0,
						"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
						"color1" : [ 0.32549, 0.345098, 0.372549, 0.0 ],
						"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
						"proportion" : 0.39,
						"type" : "color"
					}
,
					"clearcolor" : [ 0.32549, 0.345098, 0.372549, 0.0 ],
					"fontname" : [ "Ableton Sans Book" ],
					"fontsize" : [ 9.5 ],
					"patchlinecolor" : [ 0.65098, 0.65098, 0.65098, 0.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "jpink",
				"default" : 				{
					"accentcolor" : [ 0.619608, 0.0, 0.360784, 1.0 ],
					"bgcolor" : [ 0.862745, 0.870588, 0.878431, 1.0 ],
					"bgfillcolor" : 					{
						"angle" : 270.0,
						"autogradient" : 0,
						"color" : [ 0.619608, 0.0, 0.360784, 1.0 ],
						"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
						"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
						"proportion" : 0.39,
						"type" : "color"
					}
,
					"clearcolor" : [ 0.113725, 0.607843, 0.607843, 1.0 ],
					"color" : [ 0.619608, 0.0, 0.360784, 1.0 ],
					"elementcolor" : [ 0.619608, 0.0, 0.360784, 1.0 ],
					"patchlinecolor" : [ 0.65, 0.65, 0.65, 1.0 ],
					"selectioncolor" : [ 0.619608, 0.0, 0.360784, 1.0 ],
					"textcolor" : [ 0.619608, 0.0, 0.360784, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "ksliderWhite",
				"default" : 				{
					"color" : [ 1.0, 1.0, 1.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "lightbutton",
				"default" : 				{
					"bgcolor" : [ 0.309495, 0.299387, 0.299789, 1.0 ],
					"elementcolor" : [ 0.654902, 0.572549, 0.376471, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "max6box",
				"default" : 				{
					"accentcolor" : [ 0.8, 0.839216, 0.709804, 1.0 ],
					"bgcolor" : [ 1.0, 1.0, 1.0, 0.5 ],
					"textcolor_inverse" : [ 0.0, 0.0, 0.0, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "max6inlet",
				"default" : 				{
					"color" : [ 0.423529, 0.372549, 0.27451, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "max6message",
				"default" : 				{
					"bgfillcolor" : 					{
						"angle" : 270.0,
						"autogradient" : 0,
						"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
						"color1" : [ 0.866667, 0.866667, 0.866667, 1.0 ],
						"color2" : [ 0.788235, 0.788235, 0.788235, 1.0 ],
						"proportion" : 0.39,
						"type" : "gradient"
					}
,
					"textcolor_inverse" : [ 0.0, 0.0, 0.0, 1.0 ]
				}
,
				"parentstyle" : "max6box",
				"multi" : 0
			}
, 			{
				"name" : "max6outlet",
				"default" : 				{
					"color" : [ 0.0, 0.454902, 0.498039, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "newobjBlue-1",
				"default" : 				{
					"accentcolor" : [ 0.317647, 0.654902, 0.976471, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "newobjBrown-1",
				"default" : 				{
					"accentcolor" : [ 0.654902, 0.572549, 0.376471, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "newobjCyan-1",
				"default" : 				{
					"accentcolor" : [ 0.029546, 0.773327, 0.821113, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "newobjGreen-1",
				"default" : 				{
					"accentcolor" : [ 0.0, 0.533333, 0.168627, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "newobjMagenta-1",
				"default" : 				{
					"accentcolor" : [ 0.840663, 0.060168, 0.769195, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "newobjRed-1",
				"default" : 				{
					"accentcolor" : [ 0.784314, 0.145098, 0.023529, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "newobjYellow-1",
				"default" : 				{
					"accentcolor" : [ 0.82517, 0.78181, 0.059545, 1.0 ],
					"fontsize" : [ 12.059008 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "newobjYellow-2",
				"default" : 				{
					"accentcolor" : [ 0.82517, 0.78181, 0.059545, 1.0 ],
					"fontsize" : [ 12.059008 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "numberGold-1",
				"default" : 				{
					"accentcolor" : [ 0.764706, 0.592157, 0.101961, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "purple",
				"default" : 				{
					"bgcolor" : [ 0.304029, 0.250694, 0.285628, 1.0 ],
					"textcolor_inverse" : [ 0.701961, 0.415686, 0.886275, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "receives",
				"default" : 				{
					"accentcolor" : [ 0.870588, 0.415686, 0.062745, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "rsliderGold",
				"default" : 				{
					"bgcolor" : [ 0.764706, 0.592157, 0.101961, 1.0 ],
					"color" : [ 0.646639, 0.821777, 0.854593, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "sends",
				"default" : 				{
					"accentcolor" : [ 0.0, 0.533333, 0.168627, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "sliderGold-1",
				"default" : 				{
					"accentcolor" : [ 0.764706, 0.592157, 0.101961, 1.0 ],
					"color" : [ 0.907107, 0.934609, 0.842715, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "tap",
				"default" : 				{
					"fontname" : [ "Lato Light" ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "tastefulltoggle",
				"default" : 				{
					"bgcolor" : [ 0.185512, 0.263736, 0.260626, 1.0 ],
					"color" : [ 0.941176, 0.690196, 0.196078, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "tastefultoggle",
				"default" : 				{
					"bgcolor" : [ 0.287863, 0.333333, 0.329398, 1.0 ],
					"color" : [ 0.941176, 0.690196, 0.196078, 1.0 ],
					"elementcolor" : [ 0.654902, 0.572549, 0.376471, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "test",
				"default" : 				{
					"fontface" : [ 1 ],
					"fontsize" : [ 10.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
, 			{
				"name" : "whitey",
				"default" : 				{
					"fontname" : [ "Dirty Ego" ],
					"fontsize" : [ 36.0 ],
					"patchlinecolor" : [ 0.199068, 0.062496, 0.060031, 0.9 ],
					"selectioncolor" : [ 0.011765, 0.396078, 0.752941, 1.0 ],
					"textcolor_inverse" : [ 0.65098, 0.666667, 0.662745, 1.0 ]
				}
,
				"parentstyle" : "",
				"multi" : 0
			}
 ],
		"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
	}

}
