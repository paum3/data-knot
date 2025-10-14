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
		"rect" : [ 83.0, 87.0, 1085.0, 648.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"showrootpatcherontab" : 0,
		"showontab" : 0,
		"assistshowspatchername" : 0,
		"commentary" : "",
		"showcommentary" : 0,
		"boxes" : [ 			{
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
						"rect" : [ 0.0, 26.0, 1085.0, 622.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"showontab" : 1,
						"assistshowspatchername" : 0,
						"commentary" : "",
						"showcommentary" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-5",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 244.0, 531.0, 34.0, 21.0 ],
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
									"id" : "obj-28",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 131.0, 531.0, 45.0, 21.0 ],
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
									"id" : "obj-4",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 461.0, 332.0, 48.0, 22.0 ],
									"text" : "hold $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-1",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 461.0, 262.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 0 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[1]",
											"parameter_mmax" : 100.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "hold",
											"parameter_type" : 0,
											"parameter_unitstyle" : 2
										}

									}
,
									"varname" : "live.dial[1]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-75",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 532.0, 332.0, 65.0, 22.0 ],
									"text" : "release $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-72",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 532.0, 262.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_exponent" : 3.0,
											"parameter_initial" : [ 200 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[18]",
											"parameter_mmax" : 5000.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "release",
											"parameter_type" : 0,
											"parameter_unitstyle" : 2
										}

									}
,
									"varname" : "live.dial[8]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-71",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 390.0, 262.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 0 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[28]",
											"parameter_mmax" : 100.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "attack",
											"parameter_type" : 0,
											"parameter_unitstyle" : 2
										}

									}
,
									"varname" : "live.dial[9]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-15",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 211.0, 429.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-22",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 103.5, 429.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"bubbleside" : 2,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-2",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 424.0, 214.0, 115.0, 40.0 ],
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
									"id" : "obj-57",
									"maxclass" : "newobj",
									"numinlets" : 4,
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
										"rect" : [ 59.0, 106.0, 520.0, 323.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-30",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 396.0, 124.0, 80.0, 22.0 ],
													"text" : "slide~ 5 2205"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-14",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 356.0, 207.0, 59.0, 22.0 ],
													"text" : "*~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-13",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 29.0, 207.0, 59.0, 22.0 ],
													"text" : "*~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-3",
													"maxclass" : "newobj",
													"numinlets" : 8,
													"numoutlets" : 5,
													"outlettype" : [ "signal", "signal", "signal", "signal", "" ],
													"patching_rect" : [ 29.0, 124.0, 264.0, 22.0 ],
													"text" : "dk.rungler~"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-49",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 29.0, 32.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-50",
													"index" : 2,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 64.0, 32.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-51",
													"index" : 3,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 99.0, 32.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-52",
													"index" : 4,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 134.0, 32.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-54",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 29.0, 253.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-55",
													"index" : 2,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 356.0, 253.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-54", 0 ],
													"source" : [ "obj-13", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-55", 0 ],
													"source" : [ "obj-14", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-13", 0 ],
													"source" : [ "obj-3", 3 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-13", 0 ],
													"source" : [ "obj-3", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-14", 0 ],
													"source" : [ "obj-3", 2 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-14", 0 ],
													"source" : [ "obj-3", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-13", 1 ],
													"order" : 1,
													"source" : [ "obj-30", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-14", 1 ],
													"order" : 0,
													"source" : [ "obj-30", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 7 ],
													"order" : 0,
													"source" : [ "obj-49", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 0 ],
													"order" : 1,
													"source" : [ "obj-49", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 6 ],
													"order" : 0,
													"source" : [ "obj-50", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 1 ],
													"order" : 1,
													"source" : [ "obj-50", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 5 ],
													"order" : 0,
													"source" : [ "obj-51", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 2 ],
													"order" : 1,
													"source" : [ "obj-51", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 4 ],
													"order" : 1,
													"source" : [ "obj-52", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 3 ],
													"order" : 2,
													"source" : [ "obj-52", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-30", 0 ],
													"order" : 0,
													"source" : [ "obj-52", 0 ]
												}

											}
 ]
									}
,
									"patching_rect" : [ 324.0, 429.0, 88.0, 22.0 ],
									"text" : "p rungler"
								}

							}
, 							{
								"box" : 								{
									"activelinecolor" : [ 0.131344810128212, 0.999677240848541, 0.023624084889889, 1.0 ],
									"id" : "obj-39",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 84.0, 255.0, 273.0, 99.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"automatic" : 1,
									"bgcolor" : [ 0.156862745098039, 0.156862745098039, 0.156862745098039, 1.0 ],
									"bufsize" : 256,
									"calccount" : 6,
									"fgcolor" : [ 1.0, 0.709803921568627, 0.196078431372549, 1.0 ],
									"gridcolor" : [ 0.349019607843137, 0.349019607843137, 0.349019607843137, 0.0 ],
									"id" : "obj-95",
									"maxclass" : "scope~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 554.0, 429.0, 120.0, 100.0 ],
									"range" : [ -2.0, 2.0 ]
								}

							}
, 							{
								"box" : 								{
									"automatic" : 1,
									"bgcolor" : [ 0.156862745098039, 0.156862745098039, 0.156862745098039, 1.0 ],
									"bufsize" : 256,
									"calccount" : 6,
									"fgcolor" : [ 1.0, 0.709803921568627, 0.196078431372549, 1.0 ],
									"gridcolor" : [ 0.349019607843137, 0.349019607843137, 0.349019607843137, 0.0 ],
									"id" : "obj-96",
									"maxclass" : "scope~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 426.0, 429.0, 120.0, 100.0 ],
									"range" : [ -2.0, 2.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-56",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 324.0, 484.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-31",
									"maxclass" : "newobj",
									"numinlets" : 1,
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
										"rect" : [ 290.0, 164.0, 402.0, 478.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-3",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 35.0, 376.0, 121.0, 22.0 ],
													"text" : "gate~ @ramptime 50"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-7",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 249.0, 182.0, 114.0, 22.0 ],
													"text" : "scale~ -1 1 0.1 10 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-8",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 249.0, 133.0, 68.0, 22.0 ],
													"text" : "onepole~ 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-9",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 249.0, 85.0, 86.0, 22.0 ],
													"text" : "rand~ 0.22351"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-6",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 327.0, 88.0, 22.0 ],
													"text" : "scale~ -1 1 0 1"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-5",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 35.0, 424.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-4",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 182.0, 104.0, 22.0 ],
													"text" : "scale~ -1 1 1 20 2"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-1",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 133.0, 68.0, 22.0 ],
													"text" : "onepole~ 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 85.0, 73.0, 22.0 ],
													"text" : "rand~ 0.333"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-12",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 279.0, 131.0, 22.0 ],
													"text" : "onepole~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-10",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 230.0, 40.0, 22.0 ],
													"text" : "rand~"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-28",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 35.0, 28.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-4", 0 ],
													"source" : [ "obj-1", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 0 ],
													"source" : [ "obj-10", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-6", 0 ],
													"source" : [ "obj-12", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-1", 0 ],
													"source" : [ "obj-2", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 0 ],
													"source" : [ "obj-28", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-5", 0 ],
													"source" : [ "obj-3", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-10", 0 ],
													"source" : [ "obj-4", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 1 ],
													"source" : [ "obj-6", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 1 ],
													"source" : [ "obj-7", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-7", 0 ],
													"source" : [ "obj-8", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-8", 0 ],
													"source" : [ "obj-9", 0 ]
												}

											}
 ]
									}
,
									"patching_rect" : [ 56.0, 207.0, 58.0, 22.0 ],
									"text" : "p fakeCV"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-26",
									"maxclass" : "toggle",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 56.0, 155.0, 24.0, 24.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-7",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 5,
									"outlettype" : [ "bang", "signal", "signal", "signal", "signal" ],
									"patching_rect" : [ 56.0, 381.0, 209.0, 22.0 ],
									"text" : "dk.cvonset~ @attack 0 @release 200"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-74",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 390.0, 332.0, 57.0, 22.0 ],
									"text" : "attack $1"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-45",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 91.0, 147.0, 65.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "create CV"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-33",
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
									"text" : "You can use the attack and release parameters to adjust the smoothing applied *after* the gating. You can use this to tailor the signal to whatever it is you are trying to control."
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpname.js",
									"id" : "obj-47",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.cvonset~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 259.54400634765625, 57.599853515625 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-46",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 161.0, 157.0, 20.0, 20.0 ],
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
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-3",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 471.0, 189.0, 20.0, 20.0 ],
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
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-4", 0 ],
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-31", 0 ],
									"source" : [ "obj-26", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-39", 0 ],
									"order" : 0,
									"source" : [ "obj-31", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 0 ],
									"order" : 1,
									"source" : [ "obj-31", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 0 ],
									"midpoints" : [ 470.5, 367.5, 65.5, 367.5 ],
									"source" : [ "obj-4", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-56", 1 ],
									"order" : 1,
									"source" : [ "obj-57", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-56", 0 ],
									"order" : 1,
									"source" : [ "obj-57", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-95", 0 ],
									"hidden" : 1,
									"midpoints" : [ 402.5, 461.0, 418.24285888671875, 461.0, 418.24285888671875, 419.0, 563.5, 419.0 ],
									"order" : 0,
									"source" : [ "obj-57", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-96", 0 ],
									"hidden" : 1,
									"midpoints" : [ 333.5, 461.0, 417.8067626953125, 461.0, 417.8067626953125, 419.0, 435.5, 419.0 ],
									"order" : 0,
									"source" : [ "obj-57", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-15", 0 ],
									"midpoints" : [ 160.5, 416.0, 220.5, 416.0 ],
									"order" : 1,
									"source" : [ "obj-7", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-22", 0 ],
									"order" : 1,
									"source" : [ "obj-7", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-57", 3 ],
									"midpoints" : [ 255.5, 416.0, 402.5, 416.0 ],
									"source" : [ "obj-7", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-57", 2 ],
									"midpoints" : [ 208.0, 416.0, 379.5, 416.0 ],
									"source" : [ "obj-7", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-57", 1 ],
									"midpoints" : [ 160.5, 416.0, 356.5, 416.0 ],
									"order" : 0,
									"source" : [ "obj-7", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-57", 0 ],
									"midpoints" : [ 113.0, 416.0, 333.5, 416.0 ],
									"order" : 0,
									"source" : [ "obj-7", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-74", 0 ],
									"source" : [ "obj-71", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-75", 0 ],
									"source" : [ "obj-72", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 0 ],
									"midpoints" : [ 399.5, 367.5, 65.5, 367.5 ],
									"source" : [ "obj-74", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 0 ],
									"midpoints" : [ 541.5, 367.5, 65.5, 367.5 ],
									"source" : [ "obj-75", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 44.0, 209.0, 113.0, 22.0 ],
					"text" : "p \"attack & release\""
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
						"rect" : [ 0.0, 26.0, 1085.0, 622.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"showontab" : 1,
						"assistshowspatchername" : 0,
						"commentary" : "",
						"showcommentary" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"bubble" : 1,
									"bubbleside" : 2,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-42",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 606.0, 213.0, 115.0, 40.0 ],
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
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-43",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 91.0, 147.0, 65.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "create CV"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-44",
									"maxclass" : "toggle",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 56.0, 155.0, 24.0, 24.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-48",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 507.0, 332.0, 65.0, 22.0 ],
									"text" : "release $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-49",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 440.0, 332.0, 57.0, 22.0 ],
									"text" : "attack $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-50",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 507.0, 262.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_exponent" : 3.0,
											"parameter_initial" : [ 100 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[25]",
											"parameter_mmax" : 5000.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "release",
											"parameter_type" : 0,
											"parameter_unitstyle" : 2
										}

									}
,
									"varname" : "live.dial[1]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-51",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 440.0, 262.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 10 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[26]",
											"parameter_mmax" : 100.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "attack",
											"parameter_type" : 0,
											"parameter_unitstyle" : 2
										}

									}
,
									"varname" : "live.dial[2]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-52",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 675.0, 262.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_exponent" : 0.74,
											"parameter_initial" : [ 100 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[14]",
											"parameter_mmax" : 500.0,
											"parameter_mmin" : -500.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "scale",
											"parameter_type" : 0,
											"parameter_unitstyle" : 5
										}

									}
,
									"varname" : "live.dial[3]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-53",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 675.0, 332.0, 53.0, 22.0 ],
									"text" : "scale $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-54",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 611.0, 332.0, 54.0, 22.0 ],
									"text" : "offset $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-55",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 611.0, 262.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 0.0 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[29]",
											"parameter_mmax" : 300.0,
											"parameter_mmin" : -300.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "offset",
											"parameter_type" : 0,
											"parameter_unitstyle" : 5
										}

									}
,
									"varname" : "live.dial[4]"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 10.0,
									"id" : "obj-15",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 78.0, 511.0, 22.0, 18.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "-5v"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 10.0,
									"id" : "obj-16",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 81.0, 430.0, 19.0, 18.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "5v"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-4",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 239.0, 531.0, 34.0, 21.0 ],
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
									"id" : "obj-1",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 206.0, 429.0, 100.0, 100.0 ],
									"range" : [ -5.1, 5.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-6",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 126.0, 531.0, 45.0, 21.0 ],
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
									"id" : "obj-9",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 99.0, 429.0, 100.0, 100.0 ],
									"range" : [ -5.1, 5.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"automatic" : 1,
									"bgcolor" : [ 0.156862745098039, 0.156862745098039, 0.156862745098039, 1.0 ],
									"bufsize" : 256,
									"calccount" : 6,
									"fgcolor" : [ 1.0, 0.709803921568627, 0.196078431372549, 1.0 ],
									"gridcolor" : [ 0.349019607843137, 0.349019607843137, 0.349019607843137, 0.0 ],
									"id" : "obj-95",
									"maxclass" : "scope~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 555.0, 429.0, 120.0, 100.0 ],
									"range" : [ -2.0, 2.0 ]
								}

							}
, 							{
								"box" : 								{
									"automatic" : 1,
									"bgcolor" : [ 0.156862745098039, 0.156862745098039, 0.156862745098039, 1.0 ],
									"bufsize" : 256,
									"calccount" : 6,
									"fgcolor" : [ 1.0, 0.709803921568627, 0.196078431372549, 1.0 ],
									"gridcolor" : [ 0.349019607843137, 0.349019607843137, 0.349019607843137, 0.0 ],
									"id" : "obj-37",
									"maxclass" : "scope~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 427.0, 429.0, 120.0, 100.0 ],
									"range" : [ -2.0, 2.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-2",
									"maxclass" : "newobj",
									"numinlets" : 5,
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
										"rect" : [ 87.0, 87.0, 753.0, 363.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-6",
													"index" : 2,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 277.0, 296.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-1",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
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
														"rect" : [ 41.0, 238.0, 378.0, 464.0 ],
														"gridsize" : [ 15.0, 15.0 ],
														"assistshowspatchername" : 0,
														"commentary" : "",
														"showcommentary" : 0,
														"boxes" : [ 															{
																"box" : 																{
																	"id" : "obj-5",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 241.0, 31.0, 98.0, 20.0 ],
																	"text" : "Simple FM synth"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-60",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 41.0, 132.75, 39.0, 22.0 ],
																	"text" : "mtof~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-58",
																	"maxclass" : "newobj",
																	"numinlets" : 6,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 41.0, 85.875, 97.0, 22.0 ],
																	"text" : "scale~ 0 1 10 50"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-28",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 162.75, 179.625, 30.0, 22.0 ],
																	"text" : "*~ 8"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-27",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 109.25, 132.75, 30.0, 22.0 ],
																	"text" : "*~ 8"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-12",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 41.0, 367.125, 43.0, 22.0 ],
																	"text" : "cycle~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-14",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 41.0, 320.25, 61.75, 22.0 ],
																	"text" : "+~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-19",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 83.75, 273.375, 72.5, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-22",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 83.75, 226.5, 43.0, 22.0 ],
																	"text" : "cycle~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-23",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 137.25, 226.5, 44.5, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-25",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 83.75, 179.625, 44.5, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "",
																	"id" : "obj-2",
																	"index" : 1,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 41.0, 31.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "",
																	"id" : "obj-3",
																	"index" : 2,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 109.25, 31.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "",
																	"id" : "obj-4",
																	"index" : 3,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 162.75, 31.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "",
																	"id" : "obj-7",
																	"index" : 1,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 41.0, 414.0, 30.0, 30.0 ]
																}

															}
 ],
														"lines" : [ 															{
																"patchline" : 																{
																	"destination" : [ "obj-7", 0 ],
																	"source" : [ "obj-12", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-12", 0 ],
																	"source" : [ "obj-14", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-14", 1 ],
																	"source" : [ "obj-19", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-58", 0 ],
																	"source" : [ "obj-2", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-19", 0 ],
																	"source" : [ "obj-22", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-19", 1 ],
																	"source" : [ "obj-23", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-22", 0 ],
																	"order" : 1,
																	"source" : [ "obj-25", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-23", 0 ],
																	"order" : 0,
																	"source" : [ "obj-25", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-25", 1 ],
																	"source" : [ "obj-27", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-23", 1 ],
																	"source" : [ "obj-28", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-27", 0 ],
																	"source" : [ "obj-3", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-28", 0 ],
																	"source" : [ "obj-4", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-60", 0 ],
																	"source" : [ "obj-58", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-14", 0 ],
																	"order" : 1,
																	"source" : [ "obj-60", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-25", 0 ],
																	"order" : 0,
																	"source" : [ "obj-60", 0 ]
																}

															}
 ]
													}
,
													"patching_rect" : [ 277.0, 155.0, 95.0, 22.0 ],
													"text" : "p FMsynth"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 401.0, 202.0, 39.0, 22.0 ],
													"text" : "mtof~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-3",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 401.0, 155.0, 104.0, 22.0 ],
													"text" : "scale~ 0 1 120 50"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-4",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 277.0, 249.0, 143.0, 22.0 ],
													"text" : "onepole~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-5",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 277.0, 202.0, 94.75, 22.0 ],
													"text" : "*~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-30",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 519.0, 155.0, 80.0, 22.0 ],
													"text" : "slide~ 5 2205"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-12",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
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
														"rect" : [ 41.0, 238.0, 378.0, 464.0 ],
														"gridsize" : [ 15.0, 15.0 ],
														"assistshowspatchername" : 0,
														"commentary" : "",
														"showcommentary" : 0,
														"boxes" : [ 															{
																"box" : 																{
																	"id" : "obj-5",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 241.0, 31.0, 98.0, 20.0 ],
																	"text" : "Simple FM synth"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-60",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 41.0, 132.75, 39.0, 22.0 ],
																	"text" : "mtof~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-58",
																	"maxclass" : "newobj",
																	"numinlets" : 6,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 41.0, 85.875, 97.0, 22.0 ],
																	"text" : "scale~ 0 1 10 50"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-28",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 162.75, 179.625, 30.0, 22.0 ],
																	"text" : "*~ 8"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-27",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 109.25, 132.75, 30.0, 22.0 ],
																	"text" : "*~ 8"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-12",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 41.0, 367.125, 43.0, 22.0 ],
																	"text" : "cycle~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-14",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 41.0, 320.25, 61.75, 22.0 ],
																	"text" : "+~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-19",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 83.75, 273.375, 72.5, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-22",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 83.75, 226.5, 43.0, 22.0 ],
																	"text" : "cycle~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-23",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 137.25, 226.5, 44.5, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-25",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 83.75, 179.625, 44.5, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "",
																	"id" : "obj-2",
																	"index" : 1,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 41.0, 31.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "",
																	"id" : "obj-3",
																	"index" : 2,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 109.25, 31.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "",
																	"id" : "obj-4",
																	"index" : 3,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 162.75, 31.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "",
																	"id" : "obj-7",
																	"index" : 1,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 41.0, 414.0, 30.0, 30.0 ]
																}

															}
 ],
														"lines" : [ 															{
																"patchline" : 																{
																	"destination" : [ "obj-7", 0 ],
																	"source" : [ "obj-12", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-12", 0 ],
																	"source" : [ "obj-14", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-14", 1 ],
																	"source" : [ "obj-19", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-58", 0 ],
																	"source" : [ "obj-2", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-19", 0 ],
																	"source" : [ "obj-22", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-19", 1 ],
																	"source" : [ "obj-23", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-22", 0 ],
																	"order" : 1,
																	"source" : [ "obj-25", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-23", 0 ],
																	"order" : 0,
																	"source" : [ "obj-25", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-25", 1 ],
																	"source" : [ "obj-27", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-23", 1 ],
																	"source" : [ "obj-28", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-27", 0 ],
																	"source" : [ "obj-3", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-28", 0 ],
																	"source" : [ "obj-4", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-60", 0 ],
																	"source" : [ "obj-58", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-14", 0 ],
																	"order" : 1,
																	"source" : [ "obj-60", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-25", 0 ],
																	"order" : 0,
																	"source" : [ "obj-60", 0 ]
																}

															}
 ]
													}
,
													"patching_rect" : [ 38.0, 155.0, 95.0, 22.0 ],
													"text" : "p FMsynth"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-82",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 162.0, 202.0, 39.0, 22.0 ],
													"text" : "mtof~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-83",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 162.0, 155.0, 104.0, 22.0 ],
													"text" : "scale~ 0 1 120 50"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-81",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 38.0, 249.0, 143.0, 22.0 ],
													"text" : "onepole~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-35",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 38.0, 202.0, 94.75, 22.0 ],
													"text" : "*~"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-21",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 38.0, 32.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-22",
													"index" : 2,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 76.0, 32.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-23",
													"index" : 3,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 114.0, 32.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-24",
													"index" : 4,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 162.0, 32.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-27",
													"index" : 5,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 519.0, 32.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-28",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 38.0, 296.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-5", 0 ],
													"source" : [ "obj-1", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-35", 0 ],
													"source" : [ "obj-12", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-4", 1 ],
													"source" : [ "obj-2", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-1", 0 ],
													"order" : 0,
													"source" : [ "obj-21", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 0 ],
													"order" : 1,
													"source" : [ "obj-21", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-1", 2 ],
													"order" : 0,
													"source" : [ "obj-22", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 1 ],
													"order" : 1,
													"source" : [ "obj-22", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-1", 1 ],
													"order" : 0,
													"source" : [ "obj-23", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 2 ],
													"order" : 1,
													"source" : [ "obj-23", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 0 ],
													"order" : 0,
													"source" : [ "obj-24", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-83", 0 ],
													"order" : 1,
													"source" : [ "obj-24", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-30", 0 ],
													"source" : [ "obj-27", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-2", 0 ],
													"source" : [ "obj-3", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-35", 1 ],
													"midpoints" : [ 528.5, 189.5, 123.25, 189.5 ],
													"order" : 1,
													"source" : [ "obj-30", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-5", 1 ],
													"midpoints" : [ 528.5, 189.5, 362.25, 189.5 ],
													"order" : 0,
													"source" : [ "obj-30", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-81", 0 ],
													"source" : [ "obj-35", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-6", 0 ],
													"source" : [ "obj-4", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-4", 0 ],
													"source" : [ "obj-5", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-28", 0 ],
													"source" : [ "obj-81", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-81", 1 ],
													"source" : [ "obj-82", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-82", 0 ],
													"source" : [ "obj-83", 0 ]
												}

											}
 ]
									}
,
									"patching_rect" : [ 317.0, 429.0, 101.0, 22.0 ],
									"text" : "p simpleFMSynth"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-7",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 317.0, 484.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"activelinecolor" : [ 0.131344810128212, 0.999677240848541, 0.023624084889889, 1.0 ],
									"id" : "obj-39",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 84.0, 255.0, 273.0, 99.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-31",
									"maxclass" : "newobj",
									"numinlets" : 1,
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
										"rect" : [ 607.0, 110.0, 404.0, 478.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-3",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 35.0, 376.0, 121.0, 22.0 ],
													"text" : "gate~ @ramptime 50"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-7",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 249.0, 182.0, 114.0, 22.0 ],
													"text" : "scale~ -1 1 0.1 10 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-8",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 249.0, 133.0, 68.0, 22.0 ],
													"text" : "onepole~ 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-9",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 249.0, 85.0, 86.0, 22.0 ],
													"text" : "rand~ 0.22351"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-6",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 327.0, 88.0, 22.0 ],
													"text" : "scale~ -1 1 0 1"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-5",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 35.0, 424.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-4",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 182.0, 104.0, 22.0 ],
													"text" : "scale~ -1 1 1 20 2"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-1",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 133.0, 68.0, 22.0 ],
													"text" : "onepole~ 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 85.0, 73.0, 22.0 ],
													"text" : "rand~ 0.333"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-12",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 279.0, 131.0, 22.0 ],
													"text" : "onepole~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-10",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 230.0, 40.0, 22.0 ],
													"text" : "rand~"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-28",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 35.0, 28.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-4", 0 ],
													"source" : [ "obj-1", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 0 ],
													"source" : [ "obj-10", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-6", 0 ],
													"source" : [ "obj-12", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-1", 0 ],
													"source" : [ "obj-2", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 0 ],
													"source" : [ "obj-28", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-5", 0 ],
													"source" : [ "obj-3", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-10", 0 ],
													"source" : [ "obj-4", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 1 ],
													"source" : [ "obj-6", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 1 ],
													"source" : [ "obj-7", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-7", 0 ],
													"source" : [ "obj-8", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-8", 0 ],
													"source" : [ "obj-9", 0 ]
												}

											}
 ]
									}
,
									"patching_rect" : [ 56.0, 207.0, 58.0, 22.0 ],
									"text" : "p fakeCV"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-28",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 5,
									"outlettype" : [ "bang", "signal", "signal", "signal", "signal" ],
									"patching_rect" : [ 56.0, 381.0, 191.0, 22.0 ],
									"text" : "dk.cvonset~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-33",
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
									"text" : "You can offset and scale the output signal to cover a wide range of use cases. The paradigm is similar to the common attenuverter used in modular synthesis."
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpname.js",
									"id" : "obj-47",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.cvonset~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 259.54400634765625, 57.599853515625 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-56",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 161.0, 157.0, 20.0, 20.0 ],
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
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-3",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 653.0, 188.0, 20.0, 20.0 ],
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
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-37", 0 ],
									"hidden" : 1,
									"midpoints" : [ 326.5, 461.0, 422.645263671875, 461.0, 422.645263671875, 419.0, 436.5, 419.0 ],
									"order" : 0,
									"source" : [ "obj-2", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 1 ],
									"order" : 1,
									"source" : [ "obj-2", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 0 ],
									"order" : 1,
									"source" : [ "obj-2", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-95", 0 ],
									"hidden" : 1,
									"midpoints" : [ 408.5, 461.0, 422.185546875, 461.0, 422.185546875, 419.0, 564.5, 419.0 ],
									"order" : 0,
									"source" : [ "obj-2", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-1", 0 ],
									"source" : [ "obj-28", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-2", 4 ],
									"midpoints" : [ 237.5, 416.0, 408.5, 416.0 ],
									"order" : 0,
									"source" : [ "obj-28", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-2", 3 ],
									"midpoints" : [ 237.5, 416.0, 388.0, 416.0 ],
									"order" : 1,
									"source" : [ "obj-28", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-2", 2 ],
									"midpoints" : [ 194.5, 416.0, 367.5, 416.0 ],
									"source" : [ "obj-28", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-2", 1 ],
									"midpoints" : [ 108.5, 416.0, 347.0, 416.0 ],
									"order" : 0,
									"source" : [ "obj-28", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-2", 0 ],
									"midpoints" : [ 108.5, 416.0, 326.5, 416.0 ],
									"order" : 1,
									"source" : [ "obj-28", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-9", 0 ],
									"order" : 2,
									"source" : [ "obj-28", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-28", 0 ],
									"order" : 1,
									"source" : [ "obj-31", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-39", 0 ],
									"order" : 0,
									"source" : [ "obj-31", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-31", 0 ],
									"source" : [ "obj-44", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-28", 0 ],
									"midpoints" : [ 516.5, 367.5, 65.5, 367.5 ],
									"source" : [ "obj-48", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-28", 0 ],
									"midpoints" : [ 449.5, 367.5, 65.5, 367.5 ],
									"source" : [ "obj-49", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-48", 0 ],
									"source" : [ "obj-50", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-49", 0 ],
									"source" : [ "obj-51", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-53", 0 ],
									"source" : [ "obj-52", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-28", 0 ],
									"midpoints" : [ 684.5, 367.5, 65.5, 367.5 ],
									"source" : [ "obj-53", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-28", 0 ],
									"midpoints" : [ 620.5, 367.5, 65.5, 367.5 ],
									"source" : [ "obj-54", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-54", 0 ],
									"source" : [ "obj-55", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 44.0, 245.0, 99.0, 22.0 ],
					"text" : "p \"offset & scale\""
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
						"rect" : [ 0.0, 26.0, 1085.0, 622.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"showontab" : 1,
						"assistshowspatchername" : 0,
						"commentary" : "",
						"showcommentary" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-131",
									"maxclass" : "newobj",
									"numinlets" : 1,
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
										"rect" : [ 59.0, 106.0, 714.0, 694.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-13",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 4,
													"outlettype" : [ "", "signal", "", "signal" ],
													"patching_rect" : [ 42.0, 126.0, 96.0, 22.0 ],
													"text" : "dk.probability~ 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-6",
													"linecount" : 2,
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 385.0, 173.0, 97.0, 35.0 ],
													"text" : "random @range 5000. 10500."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-21",
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 418.0, 640.0, 78.0, 20.0 ],
													"text" : "audio out (R)"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-18",
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 78.0, 640.0, 76.0, 20.0 ],
													"text" : "audio out (L)"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 74.0, 32.0, 55.0, 20.0 ],
													"text" : "trigger in"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-124",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "bang" ],
													"patching_rect" : [ 42.0, 81.0, 42.0, 22.0 ],
													"text" : "edge~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-120",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 42.0, 589.0, 40.0, 22.0 ],
													"text" : "*~ 0.2"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-119",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 385.0, 589.0, 40.0, 22.0 ],
													"text" : "*~ 0.2"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-100",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "" ],
													"patching_rect" : [ 485.0, 219.0, 70.0, 22.0 ],
													"text" : "sel 0"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-101",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 485.0, 173.0, 44.0, 22.0 ],
													"text" : "decide"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-102",
													"maxclass" : "message",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 536.0, 265.0, 35.0, 22.0 ],
													"text" : "5000"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-103",
													"maxclass" : "message",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 485.0, 265.0, 39.0, 22.0 ],
													"text" : "-5000"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-106",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "float" ],
													"patching_rect" : [ 458.0, 311.0, 46.0, 22.0 ],
													"text" : "- 1000."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-107",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 385.0, 358.0, 91.5, 22.0 ],
													"text" : "join"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-111",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 385.0, 496.0, 182.0, 22.0 ],
													"text" : "gen~ @expr (phasor(in1) * 2) - 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-112",
													"maxclass" : "message",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 606.0, 450.0, 83.0, 22.0 ],
													"text" : "1, 0 5000 -0.7"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-115",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 385.0, 543.0, 239.5, 22.0 ],
													"text" : "*~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-116",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "bang" ],
													"patching_rect" : [ 606.0, 496.0, 45.0, 22.0 ],
													"text" : "curve~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-117",
													"maxclass" : "message",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 385.0, 404.0, 112.0, 22.0 ],
													"text" : "$1, $1 100 $2 5000"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-118",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "bang" ],
													"patching_rect" : [ 385.0, 450.0, 34.0, 22.0 ],
													"text" : "line~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-25",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "" ],
													"patching_rect" : [ 142.0, 219.0, 70.0, 22.0 ],
													"text" : "sel 0"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-26",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 142.0, 173.0, 44.0, 22.0 ],
													"text" : "decide"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-45",
													"maxclass" : "message",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 193.0, 265.0, 35.0, 22.0 ],
													"text" : "5000"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-46",
													"maxclass" : "message",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 142.0, 265.0, 39.0, 22.0 ],
													"text" : "-5000"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-66",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "float" ],
													"patching_rect" : [ 115.0, 311.0, 46.0, 22.0 ],
													"text" : "- 1000."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-67",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 42.0, 358.0, 91.5, 22.0 ],
													"text" : "join"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-75",
													"linecount" : 2,
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 42.0, 173.0, 97.0, 35.0 ],
													"text" : "random @range 5000. 10500."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-77",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 42.0, 496.0, 182.0, 22.0 ],
													"text" : "gen~ @expr (phasor(in1) * 2) - 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-80",
													"maxclass" : "message",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 263.0, 450.0, 83.0, 22.0 ],
													"text" : "1, 0 5000 -0.7"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-93",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 42.0, 543.0, 239.5, 22.0 ],
													"text" : "*~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-95",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "bang" ],
													"patching_rect" : [ 263.0, 496.0, 45.0, 22.0 ],
													"text" : "curve~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-96",
													"maxclass" : "message",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 42.0, 404.0, 112.0, 22.0 ],
													"text" : "$1, $1 100 $2 5000"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-97",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "bang" ],
													"patching_rect" : [ 42.0, 450.0, 34.0, 22.0 ],
													"text" : "line~"
												}

											}
, 											{
												"box" : 												{
													"comment" : "trigger in",
													"id" : "obj-127",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 42.0, 27.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "audio out (L)",
													"id" : "obj-128",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 42.0, 635.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "audio out (R)",
													"id" : "obj-130",
													"index" : 2,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 385.0, 635.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-102", 0 ],
													"source" : [ "obj-100", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-103", 0 ],
													"source" : [ "obj-100", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-100", 0 ],
													"source" : [ "obj-101", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-106", 1 ],
													"midpoints" : [ 545.5, 299.125, 494.5, 299.125 ],
													"source" : [ "obj-102", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-106", 1 ],
													"source" : [ "obj-103", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-107", 1 ],
													"source" : [ "obj-106", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-117", 0 ],
													"source" : [ "obj-107", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-115", 0 ],
													"source" : [ "obj-111", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-116", 0 ],
													"source" : [ "obj-112", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-119", 0 ],
													"source" : [ "obj-115", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-115", 1 ],
													"source" : [ "obj-116", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-112", 0 ],
													"midpoints" : [ 394.5, 437.875, 615.5, 437.875 ],
													"order" : 0,
													"source" : [ "obj-117", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-118", 0 ],
													"order" : 1,
													"source" : [ "obj-117", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-111", 0 ],
													"source" : [ "obj-118", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-130", 0 ],
													"source" : [ "obj-119", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-128", 0 ],
													"source" : [ "obj-120", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-13", 0 ],
													"source" : [ "obj-124", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-124", 0 ],
													"source" : [ "obj-127", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-101", 0 ],
													"midpoints" : [ 51.5, 160.875, 494.5, 160.875 ],
													"order" : 0,
													"source" : [ "obj-13", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-26", 0 ],
													"midpoints" : [ 51.5, 160.875, 151.5, 160.875 ],
													"order" : 2,
													"source" : [ "obj-13", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-6", 0 ],
													"midpoints" : [ 51.5, 160.875, 394.5, 160.875 ],
													"order" : 1,
													"source" : [ "obj-13", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-75", 0 ],
													"order" : 3,
													"source" : [ "obj-13", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-45", 0 ],
													"source" : [ "obj-25", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-46", 0 ],
													"source" : [ "obj-25", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-25", 0 ],
													"source" : [ "obj-26", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-66", 1 ],
													"midpoints" : [ 202.5, 299.125, 151.5, 299.125 ],
													"source" : [ "obj-45", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-66", 1 ],
													"source" : [ "obj-46", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-106", 0 ],
													"midpoints" : [ 394.5, 299.125, 467.5, 299.125 ],
													"order" : 0,
													"source" : [ "obj-6", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-107", 0 ],
													"order" : 1,
													"source" : [ "obj-6", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-67", 1 ],
													"source" : [ "obj-66", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-96", 0 ],
													"source" : [ "obj-67", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-66", 0 ],
													"midpoints" : [ 51.5, 299.125, 124.5, 299.125 ],
													"order" : 0,
													"source" : [ "obj-75", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-67", 0 ],
													"order" : 1,
													"source" : [ "obj-75", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-93", 0 ],
													"source" : [ "obj-77", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-95", 0 ],
													"source" : [ "obj-80", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-120", 0 ],
													"source" : [ "obj-93", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-93", 1 ],
													"source" : [ "obj-95", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-80", 0 ],
													"midpoints" : [ 51.5, 437.875, 272.5, 437.875 ],
													"order" : 0,
													"source" : [ "obj-96", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-97", 0 ],
													"order" : 1,
													"source" : [ "obj-96", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-77", 0 ],
													"source" : [ "obj-97", 0 ]
												}

											}
 ]
									}
,
									"patching_rect" : [ 833.0, 414.0, 59.0, 22.0 ],
									"text" : "p sweeps"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-52",
									"maxclass" : "newobj",
									"numinlets" : 1,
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
										"rect" : [ 59.0, 106.0, 401.0, 406.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-3",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 31.0, 284.0, 74.0, 22.0 ],
													"text" : "*~ 0.654321"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-49",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 4,
													"outlettype" : [ "", "signal", "", "signal" ],
													"patching_rect" : [ 31.0, 117.0, 103.0, 22.0 ],
													"text" : "dk.probability~ 50"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-48",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 31.0, 200.0, 29.5, 22.0 ],
													"text" : "+ 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-43",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 31.0, 158.0, 44.0, 22.0 ],
													"text" : "decide"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-41",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "bang" ],
													"patching_rect" : [ 31.0, 75.0, 42.0, 22.0 ],
													"text" : "edge~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-37",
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
														"rect" : [ 259.0, 362.0, 285.0, 365.0 ],
														"gridsize" : [ 15.0, 15.0 ],
														"assistshowspatchername" : 0,
														"commentary" : "",
														"showcommentary" : 0,
														"boxes" : [ 															{
																"box" : 																{
																	"id" : "obj-100",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 36.0, 184.284195314285625, 77.0, 22.0 ],
																	"text" : "absolutepath"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-9",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 36.0, 231.378927085714167, 96.0, 22.0 ],
																	"text" : "prepend append"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-1",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 36.0, 90.094731771428542, 36.0, 22.0 ],
																	"text" : "defer"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-65",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "bang" ],
																	"patching_rect" : [ 36.0, 43.0, 58.0, 22.0 ],
																	"text" : "loadbang"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-16",
																	"maxclass" : "message",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 36.0, 137.189463542857084, 180.0, 22.0 ],
																	"text" : "0001-Kick.wav, 0002-Snare.wav"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "",
																	"id" : "obj-23",
																	"index" : 1,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 36.0, 278.473658857142709, 30.0, 30.0 ]
																}

															}
 ],
														"lines" : [ 															{
																"patchline" : 																{
																	"destination" : [ "obj-16", 0 ],
																	"source" : [ "obj-1", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-9", 0 ],
																	"source" : [ "obj-100", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-100", 0 ],
																	"source" : [ "obj-16", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-1", 0 ],
																	"source" : [ "obj-65", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-23", 0 ],
																	"source" : [ "obj-9", 0 ]
																}

															}
 ]
													}
,
													"patching_rect" : [ 233.0, 158.0, 88.0, 22.0 ],
													"text" : "p loadSamples"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-39",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "", "bang" ],
													"patching_rect" : [ 233.0, 200.0, 125.0, 22.0 ],
													"text" : "polybuffer~ 808drums"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-40",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "signal" ],
													"patching_rect" : [ 31.0, 242.0, 327.0, 22.0 ],
													"text" : "dk.corpusplayer~ @buffer 808drums @speed 66 @voices 4"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-50",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 31.0, 25.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-51",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 31.0, 337.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-51", 0 ],
													"source" : [ "obj-3", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-39", 0 ],
													"source" : [ "obj-37", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 0 ],
													"source" : [ "obj-40", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-49", 0 ],
													"source" : [ "obj-41", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-48", 0 ],
													"source" : [ "obj-43", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-40", 0 ],
													"source" : [ "obj-48", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-43", 0 ],
													"source" : [ "obj-49", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-41", 0 ],
													"source" : [ "obj-50", 0 ]
												}

											}
 ]
									}
,
									"patching_rect" : [ 773.0, 414.0, 52.0, 22.0 ],
									"text" : "p drums"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-35",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 658.0, 459.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-436",
									"maxclass" : "newobj",
									"numinlets" : 1,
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
										"rect" : [ 405.0, 141.0, 887.0, 677.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-29",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "bang" ],
													"patching_rect" : [ 46.0, 78.0, 42.0, 22.0 ],
													"text" : "edge~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-27",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 649.0, 127.0, 135.0, 22.0 ],
													"text" : "random @range 0. 100."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-26",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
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
														"rect" : [ 191.0, 329.0, 403.0, 346.0 ],
														"gridsize" : [ 15.0, 15.0 ],
														"assistshowspatchername" : 0,
														"commentary" : "",
														"showcommentary" : 0,
														"boxes" : [ 															{
																"box" : 																{
																	"id" : "obj-55",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 68.0, 284.545440999999983, 58.0, 20.0 ],
																	"text" : "audio out"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-53",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 237.0, 39.0, 65.0, 20.0 ],
																	"text" : "air amount"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-51",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 68.0, 39.0, 51.0, 20.0 ],
																	"text" : "audio in"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-49",
																	"maxclass" : "newobj",
																	"numinlets" : 0,
																	"numoutlets" : 0,
																	"patcher" : 																	{
																		"fileversion" : 1,
																		"appversion" : 																		{
																			"major" : 9,
																			"minor" : 1,
																			"revision" : 0,
																			"architecture" : "x64",
																			"modernui" : 1
																		}
,
																		"classnamespace" : "box",
																		"rect" : [ 59.0, 104.0, 308.0, 340.0 ],
																		"gridsize" : [ 15.0, 15.0 ],
																		"assistshowspatchername" : 0,
																		"commentary" : "",
																		"showcommentary" : 0,
																		"boxes" : [ 																			{
																				"box" : 																				{
																					"id" : "obj-48",
																					"maxclass" : "newobj",
																					"numinlets" : 1,
																					"numoutlets" : 1,
																					"outlettype" : [ "bang" ],
																					"patching_rect" : [ 33.166666666666742, 72.0, 58.0, 22.0 ],
																					"text" : "loadbang"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"id" : "obj-40",
																					"maxclass" : "newobj",
																					"numinlets" : 2,
																					"numoutlets" : 3,
																					"outlettype" : [ "bang", "bang", "int" ],
																					"patching_rect" : [ 33.166666666666742, 117.0, 47.0, 22.0 ],
																					"text" : "uzi 512"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"coll_data" : 																					{
																						"count" : 512,
																						"data" : [ 																							{
																								"key" : 1,
																								"value" : [ 1.0 ]
																							}
, 																							{
																								"key" : 2,
																								"value" : [ 0.99412915851272 ]
																							}
, 																							{
																								"key" : 3,
																								"value" : [ 0.98825831702544 ]
																							}
, 																							{
																								"key" : 4,
																								"value" : [ 0.98238747553816 ]
																							}
, 																							{
																								"key" : 5,
																								"value" : [ 0.976516634050881 ]
																							}
, 																							{
																								"key" : 6,
																								"value" : [ 0.970645792563601 ]
																							}
, 																							{
																								"key" : 7,
																								"value" : [ 0.964774951076321 ]
																							}
, 																							{
																								"key" : 8,
																								"value" : [ 0.958904109589041 ]
																							}
, 																							{
																								"key" : 9,
																								"value" : [ 0.953033268101761 ]
																							}
, 																							{
																								"key" : 10,
																								"value" : [ 0.947162426614481 ]
																							}
, 																							{
																								"key" : 11,
																								"value" : [ 0.941291585127202 ]
																							}
, 																							{
																								"key" : 12,
																								"value" : [ 0.935420743639922 ]
																							}
, 																							{
																								"key" : 13,
																								"value" : [ 0.929549902152642 ]
																							}
, 																							{
																								"key" : 14,
																								"value" : [ 0.923679060665362 ]
																							}
, 																							{
																								"key" : 15,
																								"value" : [ 0.917808219178082 ]
																							}
, 																							{
																								"key" : 16,
																								"value" : [ 0.911937377690802 ]
																							}
, 																							{
																								"key" : 17,
																								"value" : [ 0.906066536203523 ]
																							}
, 																							{
																								"key" : 18,
																								"value" : [ 0.900195694716243 ]
																							}
, 																							{
																								"key" : 19,
																								"value" : [ 0.894324853228963 ]
																							}
, 																							{
																								"key" : 20,
																								"value" : [ 0.888454011741683 ]
																							}
, 																							{
																								"key" : 21,
																								"value" : [ 0.882583170254403 ]
																							}
, 																							{
																								"key" : 22,
																								"value" : [ 0.876712328767123 ]
																							}
, 																							{
																								"key" : 23,
																								"value" : [ 0.870841487279844 ]
																							}
, 																							{
																								"key" : 24,
																								"value" : [ 0.864970645792564 ]
																							}
, 																							{
																								"key" : 25,
																								"value" : [ 0.859099804305284 ]
																							}
, 																							{
																								"key" : 26,
																								"value" : [ 0.853228962818004 ]
																							}
, 																							{
																								"key" : 27,
																								"value" : [ 0.847358121330724 ]
																							}
, 																							{
																								"key" : 28,
																								"value" : [ 0.841487279843444 ]
																							}
, 																							{
																								"key" : 29,
																								"value" : [ 0.835616438356165 ]
																							}
, 																							{
																								"key" : 30,
																								"value" : [ 0.829745596868885 ]
																							}
, 																							{
																								"key" : 31,
																								"value" : [ 0.823874755381605 ]
																							}
, 																							{
																								"key" : 32,
																								"value" : [ 0.818003913894325 ]
																							}
, 																							{
																								"key" : 33,
																								"value" : [ 0.812133072407045 ]
																							}
, 																							{
																								"key" : 34,
																								"value" : [ 0.806262230919765 ]
																							}
, 																							{
																								"key" : 35,
																								"value" : [ 0.800391389432485 ]
																							}
, 																							{
																								"key" : 36,
																								"value" : [ 0.794520547945206 ]
																							}
, 																							{
																								"key" : 37,
																								"value" : [ 0.788649706457926 ]
																							}
, 																							{
																								"key" : 38,
																								"value" : [ 0.782778864970646 ]
																							}
, 																							{
																								"key" : 39,
																								"value" : [ 0.776908023483366 ]
																							}
, 																							{
																								"key" : 40,
																								"value" : [ 0.771037181996086 ]
																							}
, 																							{
																								"key" : 41,
																								"value" : [ 0.765166340508806 ]
																							}
, 																							{
																								"key" : 42,
																								"value" : [ 0.759295499021527 ]
																							}
, 																							{
																								"key" : 43,
																								"value" : [ 0.753424657534247 ]
																							}
, 																							{
																								"key" : 44,
																								"value" : [ 0.747553816046967 ]
																							}
, 																							{
																								"key" : 45,
																								"value" : [ 0.741682974559687 ]
																							}
, 																							{
																								"key" : 46,
																								"value" : [ 0.735812133072407 ]
																							}
, 																							{
																								"key" : 47,
																								"value" : [ 0.729941291585127 ]
																							}
, 																							{
																								"key" : 48,
																								"value" : [ 0.724070450097848 ]
																							}
, 																							{
																								"key" : 49,
																								"value" : [ 0.718199608610568 ]
																							}
, 																							{
																								"key" : 50,
																								"value" : [ 0.712328767123288 ]
																							}
, 																							{
																								"key" : 51,
																								"value" : [ 0.706457925636008 ]
																							}
, 																							{
																								"key" : 52,
																								"value" : [ 0.700587084148728 ]
																							}
, 																							{
																								"key" : 53,
																								"value" : [ 0.697181996086106 ]
																							}
, 																							{
																								"key" : 54,
																								"value" : [ 0.694050880626223 ]
																							}
, 																							{
																								"key" : 55,
																								"value" : [ 0.690919765166341 ]
																							}
, 																							{
																								"key" : 56,
																								"value" : [ 0.687788649706458 ]
																							}
, 																							{
																								"key" : 57,
																								"value" : [ 0.684657534246575 ]
																							}
, 																							{
																								"key" : 58,
																								"value" : [ 0.681526418786693 ]
																							}
, 																							{
																								"key" : 59,
																								"value" : [ 0.67839530332681 ]
																							}
, 																							{
																								"key" : 60,
																								"value" : [ 0.675264187866928 ]
																							}
, 																							{
																								"key" : 61,
																								"value" : [ 0.672133072407045 ]
																							}
, 																							{
																								"key" : 62,
																								"value" : [ 0.669001956947163 ]
																							}
, 																							{
																								"key" : 63,
																								"value" : [ 0.66587084148728 ]
																							}
, 																							{
																								"key" : 64,
																								"value" : [ 0.662739726027397 ]
																							}
, 																							{
																								"key" : 65,
																								"value" : [ 0.659608610567515 ]
																							}
, 																							{
																								"key" : 66,
																								"value" : [ 0.656477495107632 ]
																							}
, 																							{
																								"key" : 67,
																								"value" : [ 0.65334637964775 ]
																							}
, 																							{
																								"key" : 68,
																								"value" : [ 0.650215264187867 ]
																							}
, 																							{
																								"key" : 69,
																								"value" : [ 0.647084148727984 ]
																							}
, 																							{
																								"key" : 70,
																								"value" : [ 0.643953033268102 ]
																							}
, 																							{
																								"key" : 71,
																								"value" : [ 0.640821917808219 ]
																							}
, 																							{
																								"key" : 72,
																								"value" : [ 0.637690802348337 ]
																							}
, 																							{
																								"key" : 73,
																								"value" : [ 0.634559686888454 ]
																							}
, 																							{
																								"key" : 74,
																								"value" : [ 0.631428571428572 ]
																							}
, 																							{
																								"key" : 75,
																								"value" : [ 0.628297455968689 ]
																							}
, 																							{
																								"key" : 76,
																								"value" : [ 0.625166340508806 ]
																							}
, 																							{
																								"key" : 77,
																								"value" : [ 0.622035225048924 ]
																							}
, 																							{
																								"key" : 78,
																								"value" : [ 0.618904109589041 ]
																							}
, 																							{
																								"key" : 79,
																								"value" : [ 0.615772994129159 ]
																							}
, 																							{
																								"key" : 80,
																								"value" : [ 0.612641878669276 ]
																							}
, 																							{
																								"key" : 81,
																								"value" : [ 0.609510763209394 ]
																							}
, 																							{
																								"key" : 82,
																								"value" : [ 0.606379647749511 ]
																							}
, 																							{
																								"key" : 83,
																								"value" : [ 0.603248532289628 ]
																							}
, 																							{
																								"key" : 84,
																								"value" : [ 0.600117416829746 ]
																							}
, 																							{
																								"key" : 85,
																								"value" : [ 0.596986301369863 ]
																							}
, 																							{
																								"key" : 86,
																								"value" : [ 0.593855185909981 ]
																							}
, 																							{
																								"key" : 87,
																								"value" : [ 0.590724070450098 ]
																							}
, 																							{
																								"key" : 88,
																								"value" : [ 0.587592954990215 ]
																							}
, 																							{
																								"key" : 89,
																								"value" : [ 0.584461839530333 ]
																							}
, 																							{
																								"key" : 90,
																								"value" : [ 0.58133072407045 ]
																							}
, 																							{
																								"key" : 91,
																								"value" : [ 0.578199608610568 ]
																							}
, 																							{
																								"key" : 92,
																								"value" : [ 0.575068493150685 ]
																							}
, 																							{
																								"key" : 93,
																								"value" : [ 0.571937377690802 ]
																							}
, 																							{
																								"key" : 94,
																								"value" : [ 0.56880626223092 ]
																							}
, 																							{
																								"key" : 95,
																								"value" : [ 0.565675146771037 ]
																							}
, 																							{
																								"key" : 96,
																								"value" : [ 0.562544031311154 ]
																							}
, 																							{
																								"key" : 97,
																								"value" : [ 0.559412915851272 ]
																							}
, 																							{
																								"key" : 98,
																								"value" : [ 0.556281800391389 ]
																							}
, 																							{
																								"key" : 99,
																								"value" : [ 0.553150684931507 ]
																							}
, 																							{
																								"key" : 100,
																								"value" : [ 0.550019569471624 ]
																							}
, 																							{
																								"key" : 101,
																								"value" : [ 0.546888454011742 ]
																							}
, 																							{
																								"key" : 102,
																								"value" : [ 0.543757338551859 ]
																							}
, 																							{
																								"key" : 103,
																								"value" : [ 0.540626223091976 ]
																							}
, 																							{
																								"key" : 104,
																								"value" : [ 0.539060665362035 ]
																							}
, 																							{
																								"key" : 105,
																								"value" : [ 0.537886497064579 ]
																							}
, 																							{
																								"key" : 106,
																								"value" : [ 0.536712328767123 ]
																							}
, 																							{
																								"key" : 107,
																								"value" : [ 0.535538160469667 ]
																							}
, 																							{
																								"key" : 108,
																								"value" : [ 0.534363992172211 ]
																							}
, 																							{
																								"key" : 109,
																								"value" : [ 0.533189823874755 ]
																							}
, 																							{
																								"key" : 110,
																								"value" : [ 0.532015655577299 ]
																							}
, 																							{
																								"key" : 111,
																								"value" : [ 0.530841487279843 ]
																							}
, 																							{
																								"key" : 112,
																								"value" : [ 0.529667318982387 ]
																							}
, 																							{
																								"key" : 113,
																								"value" : [ 0.528493150684931 ]
																							}
, 																							{
																								"key" : 114,
																								"value" : [ 0.527318982387475 ]
																							}
, 																							{
																								"key" : 115,
																								"value" : [ 0.526144814090019 ]
																							}
, 																							{
																								"key" : 116,
																								"value" : [ 0.524970645792563 ]
																							}
, 																							{
																								"key" : 117,
																								"value" : [ 0.523796477495107 ]
																							}
, 																							{
																								"key" : 118,
																								"value" : [ 0.522622309197651 ]
																							}
, 																							{
																								"key" : 119,
																								"value" : [ 0.521448140900195 ]
																							}
, 																							{
																								"key" : 120,
																								"value" : [ 0.520273972602739 ]
																							}
, 																							{
																								"key" : 121,
																								"value" : [ 0.519099804305283 ]
																							}
, 																							{
																								"key" : 122,
																								"value" : [ 0.517925636007827 ]
																							}
, 																							{
																								"key" : 123,
																								"value" : [ 0.516751467710372 ]
																							}
, 																							{
																								"key" : 124,
																								"value" : [ 0.515577299412916 ]
																							}
, 																							{
																								"key" : 125,
																								"value" : [ 0.51440313111546 ]
																							}
, 																							{
																								"key" : 126,
																								"value" : [ 0.513228962818004 ]
																							}
, 																							{
																								"key" : 127,
																								"value" : [ 0.512054794520548 ]
																							}
, 																							{
																								"key" : 128,
																								"value" : [ 0.510880626223092 ]
																							}
, 																							{
																								"key" : 129,
																								"value" : [ 0.509706457925636 ]
																							}
, 																							{
																								"key" : 130,
																								"value" : [ 0.50853228962818 ]
																							}
, 																							{
																								"key" : 131,
																								"value" : [ 0.507358121330724 ]
																							}
, 																							{
																								"key" : 132,
																								"value" : [ 0.506183953033268 ]
																							}
, 																							{
																								"key" : 133,
																								"value" : [ 0.505009784735812 ]
																							}
, 																							{
																								"key" : 134,
																								"value" : [ 0.503835616438356 ]
																							}
, 																							{
																								"key" : 135,
																								"value" : [ 0.5026614481409 ]
																							}
, 																							{
																								"key" : 136,
																								"value" : [ 0.501487279843444 ]
																							}
, 																							{
																								"key" : 137,
																								"value" : [ 0.500313111545988 ]
																							}
, 																							{
																								"key" : 138,
																								"value" : [ 0.499138943248532 ]
																							}
, 																							{
																								"key" : 139,
																								"value" : [ 0.497964774951076 ]
																							}
, 																							{
																								"key" : 140,
																								"value" : [ 0.49679060665362 ]
																							}
, 																							{
																								"key" : 141,
																								"value" : [ 0.495616438356164 ]
																							}
, 																							{
																								"key" : 142,
																								"value" : [ 0.494442270058708 ]
																							}
, 																							{
																								"key" : 143,
																								"value" : [ 0.493268101761252 ]
																							}
, 																							{
																								"key" : 144,
																								"value" : [ 0.492093933463796 ]
																							}
, 																							{
																								"key" : 145,
																								"value" : [ 0.49091976516634 ]
																							}
, 																							{
																								"key" : 146,
																								"value" : [ 0.489745596868884 ]
																							}
, 																							{
																								"key" : 147,
																								"value" : [ 0.488571428571428 ]
																							}
, 																							{
																								"key" : 148,
																								"value" : [ 0.487397260273972 ]
																							}
, 																							{
																								"key" : 149,
																								"value" : [ 0.486223091976516 ]
																							}
, 																							{
																								"key" : 150,
																								"value" : [ 0.48504892367906 ]
																							}
, 																							{
																								"key" : 151,
																								"value" : [ 0.483874755381604 ]
																							}
, 																							{
																								"key" : 152,
																								"value" : [ 0.482700587084148 ]
																							}
, 																							{
																								"key" : 153,
																								"value" : [ 0.481526418786692 ]
																							}
, 																							{
																								"key" : 154,
																								"value" : [ 0.480352250489236 ]
																							}
, 																							{
																								"key" : 155,
																								"value" : [ 0.47945205479452 ]
																							}
, 																							{
																								"key" : 156,
																								"value" : [ 0.478669275929549 ]
																							}
, 																							{
																								"key" : 157,
																								"value" : [ 0.477886497064579 ]
																							}
, 																							{
																								"key" : 158,
																								"value" : [ 0.477103718199608 ]
																							}
, 																							{
																								"key" : 159,
																								"value" : [ 0.476320939334638 ]
																							}
, 																							{
																								"key" : 160,
																								"value" : [ 0.475538160469667 ]
																							}
, 																							{
																								"key" : 161,
																								"value" : [ 0.474755381604696 ]
																							}
, 																							{
																								"key" : 162,
																								"value" : [ 0.473972602739726 ]
																							}
, 																							{
																								"key" : 163,
																								"value" : [ 0.473189823874755 ]
																							}
, 																							{
																								"key" : 164,
																								"value" : [ 0.472407045009784 ]
																							}
, 																							{
																								"key" : 165,
																								"value" : [ 0.471624266144814 ]
																							}
, 																							{
																								"key" : 166,
																								"value" : [ 0.470841487279843 ]
																							}
, 																							{
																								"key" : 167,
																								"value" : [ 0.470058708414872 ]
																							}
, 																							{
																								"key" : 168,
																								"value" : [ 0.469275929549902 ]
																							}
, 																							{
																								"key" : 169,
																								"value" : [ 0.468493150684931 ]
																							}
, 																							{
																								"key" : 170,
																								"value" : [ 0.46771037181996 ]
																							}
, 																							{
																								"key" : 171,
																								"value" : [ 0.46692759295499 ]
																							}
, 																							{
																								"key" : 172,
																								"value" : [ 0.466144814090019 ]
																							}
, 																							{
																								"key" : 173,
																								"value" : [ 0.465362035225048 ]
																							}
, 																							{
																								"key" : 174,
																								"value" : [ 0.464579256360078 ]
																							}
, 																							{
																								"key" : 175,
																								"value" : [ 0.463796477495107 ]
																							}
, 																							{
																								"key" : 176,
																								"value" : [ 0.463013698630136 ]
																							}
, 																							{
																								"key" : 177,
																								"value" : [ 0.462230919765166 ]
																							}
, 																							{
																								"key" : 178,
																								"value" : [ 0.461448140900195 ]
																							}
, 																							{
																								"key" : 179,
																								"value" : [ 0.460665362035225 ]
																							}
, 																							{
																								"key" : 180,
																								"value" : [ 0.459882583170254 ]
																							}
, 																							{
																								"key" : 181,
																								"value" : [ 0.459099804305283 ]
																							}
, 																							{
																								"key" : 182,
																								"value" : [ 0.458317025440313 ]
																							}
, 																							{
																								"key" : 183,
																								"value" : [ 0.457534246575342 ]
																							}
, 																							{
																								"key" : 184,
																								"value" : [ 0.456751467710371 ]
																							}
, 																							{
																								"key" : 185,
																								"value" : [ 0.455968688845401 ]
																							}
, 																							{
																								"key" : 186,
																								"value" : [ 0.45518590998043 ]
																							}
, 																							{
																								"key" : 187,
																								"value" : [ 0.454403131115459 ]
																							}
, 																							{
																								"key" : 188,
																								"value" : [ 0.453620352250489 ]
																							}
, 																							{
																								"key" : 189,
																								"value" : [ 0.452837573385518 ]
																							}
, 																							{
																								"key" : 190,
																								"value" : [ 0.452054794520547 ]
																							}
, 																							{
																								"key" : 191,
																								"value" : [ 0.451272015655577 ]
																							}
, 																							{
																								"key" : 192,
																								"value" : [ 0.450489236790606 ]
																							}
, 																							{
																								"key" : 193,
																								"value" : [ 0.449706457925635 ]
																							}
, 																							{
																								"key" : 194,
																								"value" : [ 0.448923679060665 ]
																							}
, 																							{
																								"key" : 195,
																								"value" : [ 0.448140900195694 ]
																							}
, 																							{
																								"key" : 196,
																								"value" : [ 0.447358121330723 ]
																							}
, 																							{
																								"key" : 197,
																								"value" : [ 0.446575342465753 ]
																							}
, 																							{
																								"key" : 198,
																								"value" : [ 0.445792563600782 ]
																							}
, 																							{
																								"key" : 199,
																								"value" : [ 0.445009784735811 ]
																							}
, 																							{
																								"key" : 200,
																								"value" : [ 0.444227005870841 ]
																							}
, 																							{
																								"key" : 201,
																								"value" : [ 0.44344422700587 ]
																							}
, 																							{
																								"key" : 202,
																								"value" : [ 0.4426614481409 ]
																							}
, 																							{
																								"key" : 203,
																								"value" : [ 0.441878669275929 ]
																							}
, 																							{
																								"key" : 204,
																								"value" : [ 0.441095890410958 ]
																							}
, 																							{
																								"key" : 205,
																								"value" : [ 0.440313111545988 ]
																							}
, 																							{
																								"key" : 206,
																								"value" : [ 0.439882583170254 ]
																							}
, 																							{
																								"key" : 207,
																								"value" : [ 0.439686888454012 ]
																							}
, 																							{
																								"key" : 208,
																								"value" : [ 0.439491193737769 ]
																							}
, 																							{
																								"key" : 209,
																								"value" : [ 0.439295499021526 ]
																							}
, 																							{
																								"key" : 210,
																								"value" : [ 0.439099804305284 ]
																							}
, 																							{
																								"key" : 211,
																								"value" : [ 0.438904109589041 ]
																							}
, 																							{
																								"key" : 212,
																								"value" : [ 0.438708414872798 ]
																							}
, 																							{
																								"key" : 213,
																								"value" : [ 0.438512720156556 ]
																							}
, 																							{
																								"key" : 214,
																								"value" : [ 0.438317025440313 ]
																							}
, 																							{
																								"key" : 215,
																								"value" : [ 0.43812133072407 ]
																							}
, 																							{
																								"key" : 216,
																								"value" : [ 0.437925636007828 ]
																							}
, 																							{
																								"key" : 217,
																								"value" : [ 0.437729941291585 ]
																							}
, 																							{
																								"key" : 218,
																								"value" : [ 0.437534246575342 ]
																							}
, 																							{
																								"key" : 219,
																								"value" : [ 0.4373385518591 ]
																							}
, 																							{
																								"key" : 220,
																								"value" : [ 0.437142857142857 ]
																							}
, 																							{
																								"key" : 221,
																								"value" : [ 0.436947162426614 ]
																							}
, 																							{
																								"key" : 222,
																								"value" : [ 0.436751467710372 ]
																							}
, 																							{
																								"key" : 223,
																								"value" : [ 0.436555772994129 ]
																							}
, 																							{
																								"key" : 224,
																								"value" : [ 0.436360078277886 ]
																							}
, 																							{
																								"key" : 225,
																								"value" : [ 0.436164383561644 ]
																							}
, 																							{
																								"key" : 226,
																								"value" : [ 0.435968688845401 ]
																							}
, 																							{
																								"key" : 227,
																								"value" : [ 0.435772994129158 ]
																							}
, 																							{
																								"key" : 228,
																								"value" : [ 0.435577299412916 ]
																							}
, 																							{
																								"key" : 229,
																								"value" : [ 0.435381604696673 ]
																							}
, 																							{
																								"key" : 230,
																								"value" : [ 0.43518590998043 ]
																							}
, 																							{
																								"key" : 231,
																								"value" : [ 0.434990215264188 ]
																							}
, 																							{
																								"key" : 232,
																								"value" : [ 0.434794520547945 ]
																							}
, 																							{
																								"key" : 233,
																								"value" : [ 0.434598825831702 ]
																							}
, 																							{
																								"key" : 234,
																								"value" : [ 0.43440313111546 ]
																							}
, 																							{
																								"key" : 235,
																								"value" : [ 0.434207436399217 ]
																							}
, 																							{
																								"key" : 236,
																								"value" : [ 0.434011741682974 ]
																							}
, 																							{
																								"key" : 237,
																								"value" : [ 0.433816046966732 ]
																							}
, 																							{
																								"key" : 238,
																								"value" : [ 0.433620352250489 ]
																							}
, 																							{
																								"key" : 239,
																								"value" : [ 0.433424657534246 ]
																							}
, 																							{
																								"key" : 240,
																								"value" : [ 0.433228962818004 ]
																							}
, 																							{
																								"key" : 241,
																								"value" : [ 0.433033268101761 ]
																							}
, 																							{
																								"key" : 242,
																								"value" : [ 0.432837573385518 ]
																							}
, 																							{
																								"key" : 243,
																								"value" : [ 0.432641878669276 ]
																							}
, 																							{
																								"key" : 244,
																								"value" : [ 0.432446183953033 ]
																							}
, 																							{
																								"key" : 245,
																								"value" : [ 0.43225048923679 ]
																							}
, 																							{
																								"key" : 246,
																								"value" : [ 0.432054794520548 ]
																							}
, 																							{
																								"key" : 247,
																								"value" : [ 0.431859099804305 ]
																							}
, 																							{
																								"key" : 248,
																								"value" : [ 0.431663405088062 ]
																							}
, 																							{
																								"key" : 249,
																								"value" : [ 0.43146771037182 ]
																							}
, 																							{
																								"key" : 250,
																								"value" : [ 0.431272015655577 ]
																							}
, 																							{
																								"key" : 251,
																								"value" : [ 0.431076320939334 ]
																							}
, 																							{
																								"key" : 252,
																								"value" : [ 0.430880626223092 ]
																							}
, 																							{
																								"key" : 253,
																								"value" : [ 0.430684931506849 ]
																							}
, 																							{
																								"key" : 254,
																								"value" : [ 0.430489236790606 ]
																							}
, 																							{
																								"key" : 255,
																								"value" : [ 0.430293542074364 ]
																							}
, 																							{
																								"key" : 256,
																								"value" : [ 0.430097847358121 ]
																							}
, 																							{
																								"key" : 257,
																								"value" : [ 0.430195694716243 ]
																							}
, 																							{
																								"key" : 258,
																								"value" : [ 0.430587084148728 ]
																							}
, 																							{
																								"key" : 259,
																								"value" : [ 0.430978473581214 ]
																							}
, 																							{
																								"key" : 260,
																								"value" : [ 0.431369863013699 ]
																							}
, 																							{
																								"key" : 261,
																								"value" : [ 0.431761252446184 ]
																							}
, 																							{
																								"key" : 262,
																								"value" : [ 0.43215264187867 ]
																							}
, 																							{
																								"key" : 263,
																								"value" : [ 0.432544031311155 ]
																							}
, 																							{
																								"key" : 264,
																								"value" : [ 0.43293542074364 ]
																							}
, 																							{
																								"key" : 265,
																								"value" : [ 0.433326810176126 ]
																							}
, 																							{
																								"key" : 266,
																								"value" : [ 0.433718199608611 ]
																							}
, 																							{
																								"key" : 267,
																								"value" : [ 0.434109589041096 ]
																							}
, 																							{
																								"key" : 268,
																								"value" : [ 0.434500978473582 ]
																							}
, 																							{
																								"key" : 269,
																								"value" : [ 0.434892367906067 ]
																							}
, 																							{
																								"key" : 270,
																								"value" : [ 0.435283757338552 ]
																							}
, 																							{
																								"key" : 271,
																								"value" : [ 0.435675146771038 ]
																							}
, 																							{
																								"key" : 272,
																								"value" : [ 0.436066536203523 ]
																							}
, 																							{
																								"key" : 273,
																								"value" : [ 0.436457925636008 ]
																							}
, 																							{
																								"key" : 274,
																								"value" : [ 0.436849315068494 ]
																							}
, 																							{
																								"key" : 275,
																								"value" : [ 0.437240704500979 ]
																							}
, 																							{
																								"key" : 276,
																								"value" : [ 0.437632093933464 ]
																							}
, 																							{
																								"key" : 277,
																								"value" : [ 0.43802348336595 ]
																							}
, 																							{
																								"key" : 278,
																								"value" : [ 0.438414872798435 ]
																							}
, 																							{
																								"key" : 279,
																								"value" : [ 0.43880626223092 ]
																							}
, 																							{
																								"key" : 280,
																								"value" : [ 0.439197651663406 ]
																							}
, 																							{
																								"key" : 281,
																								"value" : [ 0.439589041095891 ]
																							}
, 																							{
																								"key" : 282,
																								"value" : [ 0.439980430528376 ]
																							}
, 																							{
																								"key" : 283,
																								"value" : [ 0.440371819960862 ]
																							}
, 																							{
																								"key" : 284,
																								"value" : [ 0.440763209393347 ]
																							}
, 																							{
																								"key" : 285,
																								"value" : [ 0.441154598825832 ]
																							}
, 																							{
																								"key" : 286,
																								"value" : [ 0.441545988258318 ]
																							}
, 																							{
																								"key" : 287,
																								"value" : [ 0.441937377690803 ]
																							}
, 																							{
																								"key" : 288,
																								"value" : [ 0.442328767123288 ]
																							}
, 																							{
																								"key" : 289,
																								"value" : [ 0.442720156555774 ]
																							}
, 																							{
																								"key" : 290,
																								"value" : [ 0.443111545988259 ]
																							}
, 																							{
																								"key" : 291,
																								"value" : [ 0.443502935420744 ]
																							}
, 																							{
																								"key" : 292,
																								"value" : [ 0.44389432485323 ]
																							}
, 																							{
																								"key" : 293,
																								"value" : [ 0.444285714285715 ]
																							}
, 																							{
																								"key" : 294,
																								"value" : [ 0.4446771037182 ]
																							}
, 																							{
																								"key" : 295,
																								"value" : [ 0.445068493150686 ]
																							}
, 																							{
																								"key" : 296,
																								"value" : [ 0.445459882583171 ]
																							}
, 																							{
																								"key" : 297,
																								"value" : [ 0.445851272015656 ]
																							}
, 																							{
																								"key" : 298,
																								"value" : [ 0.446242661448142 ]
																							}
, 																							{
																								"key" : 299,
																								"value" : [ 0.446634050880627 ]
																							}
, 																							{
																								"key" : 300,
																								"value" : [ 0.447025440313112 ]
																							}
, 																							{
																								"key" : 301,
																								"value" : [ 0.447416829745597 ]
																							}
, 																							{
																								"key" : 302,
																								"value" : [ 0.447808219178083 ]
																							}
, 																							{
																								"key" : 303,
																								"value" : [ 0.448199608610568 ]
																							}
, 																							{
																								"key" : 304,
																								"value" : [ 0.448590998043053 ]
																							}
, 																							{
																								"key" : 305,
																								"value" : [ 0.448982387475539 ]
																							}
, 																							{
																								"key" : 306,
																								"value" : [ 0.449373776908024 ]
																							}
, 																							{
																								"key" : 307,
																								"value" : [ 0.449765166340509 ]
																							}
, 																							{
																								"key" : 308,
																								"value" : [ 0.450156555772995 ]
																							}
, 																							{
																								"key" : 309,
																								"value" : [ 0.45054794520548 ]
																							}
, 																							{
																								"key" : 310,
																								"value" : [ 0.450939334637965 ]
																							}
, 																							{
																								"key" : 311,
																								"value" : [ 0.451330724070451 ]
																							}
, 																							{
																								"key" : 312,
																								"value" : [ 0.451722113502936 ]
																							}
, 																							{
																								"key" : 313,
																								"value" : [ 0.452113502935421 ]
																							}
, 																							{
																								"key" : 314,
																								"value" : [ 0.452504892367907 ]
																							}
, 																							{
																								"key" : 315,
																								"value" : [ 0.452896281800392 ]
																							}
, 																							{
																								"key" : 316,
																								"value" : [ 0.453287671232877 ]
																							}
, 																							{
																								"key" : 317,
																								"value" : [ 0.453679060665363 ]
																							}
, 																							{
																								"key" : 318,
																								"value" : [ 0.454070450097848 ]
																							}
, 																							{
																								"key" : 319,
																								"value" : [ 0.454461839530333 ]
																							}
, 																							{
																								"key" : 320,
																								"value" : [ 0.454853228962819 ]
																							}
, 																							{
																								"key" : 321,
																								"value" : [ 0.455244618395304 ]
																							}
, 																							{
																								"key" : 322,
																								"value" : [ 0.455636007827789 ]
																							}
, 																							{
																								"key" : 323,
																								"value" : [ 0.456027397260275 ]
																							}
, 																							{
																								"key" : 324,
																								"value" : [ 0.45641878669276 ]
																							}
, 																							{
																								"key" : 325,
																								"value" : [ 0.456810176125245 ]
																							}
, 																							{
																								"key" : 326,
																								"value" : [ 0.457201565557731 ]
																							}
, 																							{
																								"key" : 327,
																								"value" : [ 0.457592954990216 ]
																							}
, 																							{
																								"key" : 328,
																								"value" : [ 0.457984344422701 ]
																							}
, 																							{
																								"key" : 329,
																								"value" : [ 0.458375733855187 ]
																							}
, 																							{
																								"key" : 330,
																								"value" : [ 0.458767123287672 ]
																							}
, 																							{
																								"key" : 331,
																								"value" : [ 0.459158512720157 ]
																							}
, 																							{
																								"key" : 332,
																								"value" : [ 0.459549902152643 ]
																							}
, 																							{
																								"key" : 333,
																								"value" : [ 0.459941291585128 ]
																							}
, 																							{
																								"key" : 334,
																								"value" : [ 0.460332681017613 ]
																							}
, 																							{
																								"key" : 335,
																								"value" : [ 0.460724070450098 ]
																							}
, 																							{
																								"key" : 336,
																								"value" : [ 0.461115459882584 ]
																							}
, 																							{
																								"key" : 337,
																								"value" : [ 0.461506849315069 ]
																							}
, 																							{
																								"key" : 338,
																								"value" : [ 0.461898238747554 ]
																							}
, 																							{
																								"key" : 339,
																								"value" : [ 0.46228962818004 ]
																							}
, 																							{
																								"key" : 340,
																								"value" : [ 0.462681017612525 ]
																							}
, 																							{
																								"key" : 341,
																								"value" : [ 0.46307240704501 ]
																							}
, 																							{
																								"key" : 342,
																								"value" : [ 0.463463796477496 ]
																							}
, 																							{
																								"key" : 343,
																								"value" : [ 0.463855185909981 ]
																							}
, 																							{
																								"key" : 344,
																								"value" : [ 0.464246575342466 ]
																							}
, 																							{
																								"key" : 345,
																								"value" : [ 0.464637964774952 ]
																							}
, 																							{
																								"key" : 346,
																								"value" : [ 0.465029354207437 ]
																							}
, 																							{
																								"key" : 347,
																								"value" : [ 0.465420743639922 ]
																							}
, 																							{
																								"key" : 348,
																								"value" : [ 0.465812133072408 ]
																							}
, 																							{
																								"key" : 349,
																								"value" : [ 0.466203522504893 ]
																							}
, 																							{
																								"key" : 350,
																								"value" : [ 0.466594911937378 ]
																							}
, 																							{
																								"key" : 351,
																								"value" : [ 0.466986301369863 ]
																							}
, 																							{
																								"key" : 352,
																								"value" : [ 0.467377690802349 ]
																							}
, 																							{
																								"key" : 353,
																								"value" : [ 0.467769080234834 ]
																							}
, 																							{
																								"key" : 354,
																								"value" : [ 0.468160469667319 ]
																							}
, 																							{
																								"key" : 355,
																								"value" : [ 0.468551859099805 ]
																							}
, 																							{
																								"key" : 356,
																								"value" : [ 0.46894324853229 ]
																							}
, 																							{
																								"key" : 357,
																								"value" : [ 0.469334637964775 ]
																							}
, 																							{
																								"key" : 358,
																								"value" : [ 0.469726027397261 ]
																							}
, 																							{
																								"key" : 359,
																								"value" : [ 0.470176125244619 ]
																							}
, 																							{
																								"key" : 360,
																								"value" : [ 0.470763209393347 ]
																							}
, 																							{
																								"key" : 361,
																								"value" : [ 0.471350293542075 ]
																							}
, 																							{
																								"key" : 362,
																								"value" : [ 0.471937377690803 ]
																							}
, 																							{
																								"key" : 363,
																								"value" : [ 0.472524461839531 ]
																							}
, 																							{
																								"key" : 364,
																								"value" : [ 0.473111545988259 ]
																							}
, 																							{
																								"key" : 365,
																								"value" : [ 0.473698630136987 ]
																							}
, 																							{
																								"key" : 366,
																								"value" : [ 0.474285714285715 ]
																							}
, 																							{
																								"key" : 367,
																								"value" : [ 0.474872798434443 ]
																							}
, 																							{
																								"key" : 368,
																								"value" : [ 0.475459882583171 ]
																							}
, 																							{
																								"key" : 369,
																								"value" : [ 0.476046966731899 ]
																							}
, 																							{
																								"key" : 370,
																								"value" : [ 0.476634050880627 ]
																							}
, 																							{
																								"key" : 371,
																								"value" : [ 0.477221135029355 ]
																							}
, 																							{
																								"key" : 372,
																								"value" : [ 0.477808219178083 ]
																							}
, 																							{
																								"key" : 373,
																								"value" : [ 0.478395303326811 ]
																							}
, 																							{
																								"key" : 374,
																								"value" : [ 0.478982387475539 ]
																							}
, 																							{
																								"key" : 375,
																								"value" : [ 0.479569471624266 ]
																							}
, 																							{
																								"key" : 376,
																								"value" : [ 0.480156555772994 ]
																							}
, 																							{
																								"key" : 377,
																								"value" : [ 0.480743639921722 ]
																							}
, 																							{
																								"key" : 378,
																								"value" : [ 0.48133072407045 ]
																							}
, 																							{
																								"key" : 379,
																								"value" : [ 0.481917808219178 ]
																							}
, 																							{
																								"key" : 380,
																								"value" : [ 0.482504892367906 ]
																							}
, 																							{
																								"key" : 381,
																								"value" : [ 0.483091976516634 ]
																							}
, 																							{
																								"key" : 382,
																								"value" : [ 0.483679060665362 ]
																							}
, 																							{
																								"key" : 383,
																								"value" : [ 0.48426614481409 ]
																							}
, 																							{
																								"key" : 384,
																								"value" : [ 0.484853228962818 ]
																							}
, 																							{
																								"key" : 385,
																								"value" : [ 0.485440313111546 ]
																							}
, 																							{
																								"key" : 386,
																								"value" : [ 0.486027397260274 ]
																							}
, 																							{
																								"key" : 387,
																								"value" : [ 0.486614481409002 ]
																							}
, 																							{
																								"key" : 388,
																								"value" : [ 0.48720156555773 ]
																							}
, 																							{
																								"key" : 389,
																								"value" : [ 0.487788649706458 ]
																							}
, 																							{
																								"key" : 390,
																								"value" : [ 0.488375733855186 ]
																							}
, 																							{
																								"key" : 391,
																								"value" : [ 0.488962818003914 ]
																							}
, 																							{
																								"key" : 392,
																								"value" : [ 0.489549902152642 ]
																							}
, 																							{
																								"key" : 393,
																								"value" : [ 0.49013698630137 ]
																							}
, 																							{
																								"key" : 394,
																								"value" : [ 0.490724070450098 ]
																							}
, 																							{
																								"key" : 395,
																								"value" : [ 0.491311154598826 ]
																							}
, 																							{
																								"key" : 396,
																								"value" : [ 0.491898238747554 ]
																							}
, 																							{
																								"key" : 397,
																								"value" : [ 0.492485322896282 ]
																							}
, 																							{
																								"key" : 398,
																								"value" : [ 0.49307240704501 ]
																							}
, 																							{
																								"key" : 399,
																								"value" : [ 0.493659491193738 ]
																							}
, 																							{
																								"key" : 400,
																								"value" : [ 0.494246575342466 ]
																							}
, 																							{
																								"key" : 401,
																								"value" : [ 0.494833659491194 ]
																							}
, 																							{
																								"key" : 402,
																								"value" : [ 0.495420743639922 ]
																							}
, 																							{
																								"key" : 403,
																								"value" : [ 0.49600782778865 ]
																							}
, 																							{
																								"key" : 404,
																								"value" : [ 0.496594911937378 ]
																							}
, 																							{
																								"key" : 405,
																								"value" : [ 0.497181996086105 ]
																							}
, 																							{
																								"key" : 406,
																								"value" : [ 0.497769080234833 ]
																							}
, 																							{
																								"key" : 407,
																								"value" : [ 0.498356164383561 ]
																							}
, 																							{
																								"key" : 408,
																								"value" : [ 0.498943248532289 ]
																							}
, 																							{
																								"key" : 409,
																								"value" : [ 0.499530332681017 ]
																							}
, 																							{
																								"key" : 410,
																								"value" : [ 0.500195694716242 ]
																							}
, 																							{
																								"key" : 411,
																								"value" : [ 0.501174168297456 ]
																							}
, 																							{
																								"key" : 412,
																								"value" : [ 0.502152641878669 ]
																							}
, 																							{
																								"key" : 413,
																								"value" : [ 0.503131115459882 ]
																							}
, 																							{
																								"key" : 414,
																								"value" : [ 0.504109589041095 ]
																							}
, 																							{
																								"key" : 415,
																								"value" : [ 0.505088062622309 ]
																							}
, 																							{
																								"key" : 416,
																								"value" : [ 0.506066536203522 ]
																							}
, 																							{
																								"key" : 417,
																								"value" : [ 0.507045009784735 ]
																							}
, 																							{
																								"key" : 418,
																								"value" : [ 0.508023483365948 ]
																							}
, 																							{
																								"key" : 419,
																								"value" : [ 0.509001956947162 ]
																							}
, 																							{
																								"key" : 420,
																								"value" : [ 0.509980430528375 ]
																							}
, 																							{
																								"key" : 421,
																								"value" : [ 0.510958904109588 ]
																							}
, 																							{
																								"key" : 422,
																								"value" : [ 0.511937377690802 ]
																							}
, 																							{
																								"key" : 423,
																								"value" : [ 0.512915851272015 ]
																							}
, 																							{
																								"key" : 424,
																								"value" : [ 0.513894324853228 ]
																							}
, 																							{
																								"key" : 425,
																								"value" : [ 0.514872798434441 ]
																							}
, 																							{
																								"key" : 426,
																								"value" : [ 0.515851272015655 ]
																							}
, 																							{
																								"key" : 427,
																								"value" : [ 0.516829745596868 ]
																							}
, 																							{
																								"key" : 428,
																								"value" : [ 0.517808219178081 ]
																							}
, 																							{
																								"key" : 429,
																								"value" : [ 0.518786692759295 ]
																							}
, 																							{
																								"key" : 430,
																								"value" : [ 0.519765166340508 ]
																							}
, 																							{
																								"key" : 431,
																								"value" : [ 0.520743639921721 ]
																							}
, 																							{
																								"key" : 432,
																								"value" : [ 0.521722113502934 ]
																							}
, 																							{
																								"key" : 433,
																								"value" : [ 0.522700587084148 ]
																							}
, 																							{
																								"key" : 434,
																								"value" : [ 0.523679060665361 ]
																							}
, 																							{
																								"key" : 435,
																								"value" : [ 0.524657534246574 ]
																							}
, 																							{
																								"key" : 436,
																								"value" : [ 0.525636007827788 ]
																							}
, 																							{
																								"key" : 437,
																								"value" : [ 0.526614481409001 ]
																							}
, 																							{
																								"key" : 438,
																								"value" : [ 0.527592954990214 ]
																							}
, 																							{
																								"key" : 439,
																								"value" : [ 0.528571428571427 ]
																							}
, 																							{
																								"key" : 440,
																								"value" : [ 0.529549902152641 ]
																							}
, 																							{
																								"key" : 441,
																								"value" : [ 0.530528375733854 ]
																							}
, 																							{
																								"key" : 442,
																								"value" : [ 0.531506849315067 ]
																							}
, 																							{
																								"key" : 443,
																								"value" : [ 0.53248532289628 ]
																							}
, 																							{
																								"key" : 444,
																								"value" : [ 0.533463796477494 ]
																							}
, 																							{
																								"key" : 445,
																								"value" : [ 0.534442270058707 ]
																							}
, 																							{
																								"key" : 446,
																								"value" : [ 0.53542074363992 ]
																							}
, 																							{
																								"key" : 447,
																								"value" : [ 0.536399217221134 ]
																							}
, 																							{
																								"key" : 448,
																								"value" : [ 0.537377690802347 ]
																							}
, 																							{
																								"key" : 449,
																								"value" : [ 0.53835616438356 ]
																							}
, 																							{
																								"key" : 450,
																								"value" : [ 0.539334637964773 ]
																							}
, 																							{
																								"key" : 451,
																								"value" : [ 0.540313111545987 ]
																							}
, 																							{
																								"key" : 452,
																								"value" : [ 0.5412915851272 ]
																							}
, 																							{
																								"key" : 453,
																								"value" : [ 0.542270058708413 ]
																							}
, 																							{
																								"key" : 454,
																								"value" : [ 0.543248532289627 ]
																							}
, 																							{
																								"key" : 455,
																								"value" : [ 0.54422700587084 ]
																							}
, 																							{
																								"key" : 456,
																								"value" : [ 0.545205479452053 ]
																							}
, 																							{
																								"key" : 457,
																								"value" : [ 0.546183953033266 ]
																							}
, 																							{
																								"key" : 458,
																								"value" : [ 0.54716242661448 ]
																							}
, 																							{
																								"key" : 459,
																								"value" : [ 0.548140900195693 ]
																							}
, 																							{
																								"key" : 460,
																								"value" : [ 0.549119373776906 ]
																							}
, 																							{
																								"key" : 461,
																								"value" : [ 0.55009784735812 ]
																							}
, 																							{
																								"key" : 462,
																								"value" : [ 0.551076320939333 ]
																							}
, 																							{
																								"key" : 463,
																								"value" : [ 0.552054794520546 ]
																							}
, 																							{
																								"key" : 464,
																								"value" : [ 0.553033268101759 ]
																							}
, 																							{
																								"key" : 465,
																								"value" : [ 0.554011741682973 ]
																							}
, 																							{
																								"key" : 466,
																								"value" : [ 0.554990215264186 ]
																							}
, 																							{
																								"key" : 467,
																								"value" : [ 0.555968688845399 ]
																							}
, 																							{
																								"key" : 468,
																								"value" : [ 0.556947162426612 ]
																							}
, 																							{
																								"key" : 469,
																								"value" : [ 0.557925636007826 ]
																							}
, 																							{
																								"key" : 470,
																								"value" : [ 0.558904109589039 ]
																							}
, 																							{
																								"key" : 471,
																								"value" : [ 0.559882583170252 ]
																							}
, 																							{
																								"key" : 472,
																								"value" : [ 0.560861056751466 ]
																							}
, 																							{
																								"key" : 473,
																								"value" : [ 0.561839530332679 ]
																							}
, 																							{
																								"key" : 474,
																								"value" : [ 0.562818003913892 ]
																							}
, 																							{
																								"key" : 475,
																								"value" : [ 0.563796477495105 ]
																							}
, 																							{
																								"key" : 476,
																								"value" : [ 0.564774951076319 ]
																							}
, 																							{
																								"key" : 477,
																								"value" : [ 0.565753424657532 ]
																							}
, 																							{
																								"key" : 478,
																								"value" : [ 0.566731898238745 ]
																							}
, 																							{
																								"key" : 479,
																								"value" : [ 0.567710371819959 ]
																							}
, 																							{
																								"key" : 480,
																								"value" : [ 0.568688845401172 ]
																							}
, 																							{
																								"key" : 481,
																								"value" : [ 0.569667318982385 ]
																							}
, 																							{
																								"key" : 482,
																								"value" : [ 0.570645792563598 ]
																							}
, 																							{
																								"key" : 483,
																								"value" : [ 0.571624266144812 ]
																							}
, 																							{
																								"key" : 484,
																								"value" : [ 0.572602739726025 ]
																							}
, 																							{
																								"key" : 485,
																								"value" : [ 0.573581213307238 ]
																							}
, 																							{
																								"key" : 486,
																								"value" : [ 0.574559686888451 ]
																							}
, 																							{
																								"key" : 487,
																								"value" : [ 0.575538160469665 ]
																							}
, 																							{
																								"key" : 488,
																								"value" : [ 0.576516634050878 ]
																							}
, 																							{
																								"key" : 489,
																								"value" : [ 0.577495107632091 ]
																							}
, 																							{
																								"key" : 490,
																								"value" : [ 0.578473581213305 ]
																							}
, 																							{
																								"key" : 491,
																								"value" : [ 0.579452054794518 ]
																							}
, 																							{
																								"key" : 492,
																								"value" : [ 0.580430528375731 ]
																							}
, 																							{
																								"key" : 493,
																								"value" : [ 0.581409001956944 ]
																							}
, 																							{
																								"key" : 494,
																								"value" : [ 0.582387475538158 ]
																							}
, 																							{
																								"key" : 495,
																								"value" : [ 0.583365949119371 ]
																							}
, 																							{
																								"key" : 496,
																								"value" : [ 0.584344422700584 ]
																							}
, 																							{
																								"key" : 497,
																								"value" : [ 0.585322896281798 ]
																							}
, 																							{
																								"key" : 498,
																								"value" : [ 0.586301369863011 ]
																							}
, 																							{
																								"key" : 499,
																								"value" : [ 0.587279843444224 ]
																							}
, 																							{
																								"key" : 500,
																								"value" : [ 0.588258317025437 ]
																							}
, 																							{
																								"key" : 501,
																								"value" : [ 0.589236790606651 ]
																							}
, 																							{
																								"key" : 502,
																								"value" : [ 0.590215264187864 ]
																							}
, 																							{
																								"key" : 503,
																								"value" : [ 0.591193737769077 ]
																							}
, 																							{
																								"key" : 504,
																								"value" : [ 0.592172211350291 ]
																							}
, 																							{
																								"key" : 505,
																								"value" : [ 0.593150684931504 ]
																							}
, 																							{
																								"key" : 506,
																								"value" : [ 0.594129158512717 ]
																							}
, 																							{
																								"key" : 507,
																								"value" : [ 0.59510763209393 ]
																							}
, 																							{
																								"key" : 508,
																								"value" : [ 0.596086105675144 ]
																							}
, 																							{
																								"key" : 509,
																								"value" : [ 0.597064579256357 ]
																							}
, 																							{
																								"key" : 510,
																								"value" : [ 0.59804305283757 ]
																							}
, 																							{
																								"key" : 511,
																								"value" : [ 0.599021526418783 ]
																							}
, 																							{
																								"key" : 512,
																								"value" : [ 0.6 ]
																							}
 ]
																					}
,
																					"id" : "obj-38",
																					"maxclass" : "newobj",
																					"numinlets" : 1,
																					"numoutlets" : 4,
																					"outlettype" : [ "", "", "", "" ],
																					"patching_rect" : [ 99.666666666666742, 160.0, 50.5, 22.0 ],
																					"saved_object_attributes" : 																					{
																						"embed" : 1,
																						"precision" : 6
																					}
,
																					"text" : "coll"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"id" : "obj-2",
																					"maxclass" : "newobj",
																					"numinlets" : 1,
																					"numoutlets" : 2,
																					"outlettype" : [ "float", "bang" ],
																					"patching_rect" : [ 61.166666666666742, 253.0, 175.0, 22.0 ],
																					"text" : "buffer~ #0airlevel @samps 512"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"id" : "obj-1",
																					"maxclass" : "newobj",
																					"numinlets" : 3,
																					"numoutlets" : 1,
																					"outlettype" : [ "float" ],
																					"patching_rect" : [ 61.166666666666742, 201.0, 96.0, 22.0 ],
																					"text" : "peek~ #0airlevel"
																				}

																			}
 ],
																		"lines" : [ 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-1", 1 ],
																					"source" : [ "obj-38", 0 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-1", 0 ],
																					"order" : 1,
																					"source" : [ "obj-40", 2 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-38", 0 ],
																					"order" : 0,
																					"source" : [ "obj-40", 2 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-40", 0 ],
																					"source" : [ "obj-48", 0 ]
																				}

																			}
 ]
																	}
,
																	"patching_rect" : [ 189.833332999999982, 232.036352799999975, 73.0, 22.0 ],
																	"text" : "p wavetable"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-47",
																	"maxclass" : "newobj",
																	"numinlets" : 6,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 204.0, 89.509088199999994, 150.0, 22.0 ],
																	"text" : "scale~ 0. 100. 0.002 0.998"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-21",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 124.833333333333314, 184.527264599999967, 98.0, 22.0 ],
																	"text" : "cycle~ #0airlevel"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-348",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 35.0, 232.036352799999975, 108.833333333333314, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-340",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 68.0, 137.018176399999987, 46.0, 22.0 ],
																	"text" : "dbtoa~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-338",
																	"maxclass" : "newobj",
																	"numinlets" : 6,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 68.0, 89.509088199999994, 117.0, 22.0 ],
																	"text" : "scale~ 0. 100. 0. 48."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-334",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patcher" : 																	{
																		"fileversion" : 1,
																		"appversion" : 																		{
																			"major" : 9,
																			"minor" : 1,
																			"revision" : 0,
																			"architecture" : "x64",
																			"modernui" : 1
																		}
,
																		"classnamespace" : "dsp.gen",
																		"rect" : [ 59.0, 104.0, 682.0, 606.0 ],
																		"gridsize" : [ 15.0, 15.0 ],
																		"assistshowspatchername" : 0,
																		"commentary" : "",
																		"showcommentary" : 0,
																		"boxes" : [ 																			{
																				"box" : 																				{
																					"code" : "/*\nWaveshaper :: Gloubi-boulga\nby Laurent de Soras\nhttp://www.musicddk.org/archive.php?classid=4#86\n(see link for cheaper versions)\n\nNotes:\nMultiply input by gain before processing\n\nCode:\nconst double x = input * 0.686306;\nconst double a = 1 + exp (sqrt (fabs (x)) * -0.75);\noutput = (exp (x) - exp (-x * a)) / (exp (x) + exp (-x));\n*/\ngloubiBoulga(xin, drive) {\n\n\tdrive = maximum(drive, 1.);\n\tx = (xin * drive) * 0.686306;\n\ta = 1. + exp(sqrt(abs(x)) * -0.75);\n\ty = (exp(x) - exp(-x * a)) / (exp(x) + exp(-x));\n\n\treturn dcblock(y);\n}\r\n\r\nout1 = gloubiBoulga(in1, in2);\r\n",
																					"fontface" : 0,
																					"fontname" : "<Monospaced>",
																					"fontsize" : 12.0,
																					"id" : "obj-5",
																					"maxclass" : "codebox",
																					"numinlets" : 2,
																					"numoutlets" : 1,
																					"outlettype" : [ "" ],
																					"patching_rect" : [ 53.0, 104.0, 536.0, 412.0 ]
																				}

																			}
, 																			{
																				"box" : 																				{
																					"id" : "obj-1",
																					"maxclass" : "newobj",
																					"numinlets" : 0,
																					"numoutlets" : 1,
																					"outlettype" : [ "" ],
																					"patching_rect" : [ 53.0, 36.0, 28.0, 22.0 ],
																					"text" : "in 1"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"id" : "obj-2",
																					"maxclass" : "newobj",
																					"numinlets" : 0,
																					"numoutlets" : 1,
																					"outlettype" : [ "" ],
																					"patching_rect" : [ 570.0, 46.0, 28.0, 22.0 ],
																					"text" : "in 2"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"id" : "obj-4",
																					"maxclass" : "newobj",
																					"numinlets" : 1,
																					"numoutlets" : 0,
																					"patching_rect" : [ 53.0, 567.0, 35.0, 22.0 ],
																					"text" : "out 1"
																				}

																			}
 ],
																		"lines" : [ 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-5", 0 ],
																					"source" : [ "obj-1", 0 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-5", 1 ],
																					"source" : [ "obj-2", 0 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-4", 0 ],
																					"source" : [ "obj-5", 0 ]
																				}

																			}
 ]
																	}
,
																	"patching_rect" : [ 35.0, 184.527264599999967, 52.0, 22.0 ],
																	"text" : "gen~"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "audio in",
																	"id" : "obj-361",
																	"index" : 1,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 35.0, 34.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "air amount",
																	"id" : "obj-362",
																	"index" : 2,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 203.833333333333314, 34.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "audio out",
																	"id" : "obj-363",
																	"index" : 1,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 35.0, 279.545440999999983, 30.0, 30.0 ]
																}

															}
 ],
														"lines" : [ 															{
																"patchline" : 																{
																	"destination" : [ "obj-348", 1 ],
																	"source" : [ "obj-21", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-348", 0 ],
																	"source" : [ "obj-334", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-340", 0 ],
																	"source" : [ "obj-338", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-334", 1 ],
																	"source" : [ "obj-340", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-363", 0 ],
																	"source" : [ "obj-348", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-334", 0 ],
																	"source" : [ "obj-361", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-338", 0 ],
																	"midpoints" : [ 213.333333333333314, 76.254544100000004, 77.5, 76.254544100000004 ],
																	"order" : 1,
																	"source" : [ "obj-362", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-47", 0 ],
																	"order" : 0,
																	"source" : [ "obj-362", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-21", 1 ],
																	"source" : [ "obj-47", 0 ]
																}

															}
 ],
														"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
													}
,
													"patching_rect" : [ 215.0, 466.0, 53.0, 22.0 ],
													"text" : "p air"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-364",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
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
														"rect" : [ 191.0, 329.0, 403.0, 346.0 ],
														"gridsize" : [ 15.0, 15.0 ],
														"assistshowspatchername" : 0,
														"commentary" : "",
														"showcommentary" : 0,
														"boxes" : [ 															{
																"box" : 																{
																	"id" : "obj-55",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 68.0, 284.545440999999983, 58.0, 20.0 ],
																	"text" : "audio out"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-53",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 237.0, 39.0, 65.0, 20.0 ],
																	"text" : "air amount"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-51",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 68.0, 39.0, 51.0, 20.0 ],
																	"text" : "audio in"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-49",
																	"maxclass" : "newobj",
																	"numinlets" : 0,
																	"numoutlets" : 0,
																	"patcher" : 																	{
																		"fileversion" : 1,
																		"appversion" : 																		{
																			"major" : 9,
																			"minor" : 1,
																			"revision" : 0,
																			"architecture" : "x64",
																			"modernui" : 1
																		}
,
																		"classnamespace" : "box",
																		"rect" : [ 59.0, 104.0, 308.0, 340.0 ],
																		"gridsize" : [ 15.0, 15.0 ],
																		"assistshowspatchername" : 0,
																		"commentary" : "",
																		"showcommentary" : 0,
																		"boxes" : [ 																			{
																				"box" : 																				{
																					"id" : "obj-48",
																					"maxclass" : "newobj",
																					"numinlets" : 1,
																					"numoutlets" : 1,
																					"outlettype" : [ "bang" ],
																					"patching_rect" : [ 33.166666666666742, 72.0, 58.0, 22.0 ],
																					"text" : "loadbang"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"id" : "obj-40",
																					"maxclass" : "newobj",
																					"numinlets" : 2,
																					"numoutlets" : 3,
																					"outlettype" : [ "bang", "bang", "int" ],
																					"patching_rect" : [ 33.166666666666742, 117.0, 47.0, 22.0 ],
																					"text" : "uzi 512"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"coll_data" : 																					{
																						"count" : 512,
																						"data" : [ 																							{
																								"key" : 1,
																								"value" : [ 1.0 ]
																							}
, 																							{
																								"key" : 2,
																								"value" : [ 0.99412915851272 ]
																							}
, 																							{
																								"key" : 3,
																								"value" : [ 0.98825831702544 ]
																							}
, 																							{
																								"key" : 4,
																								"value" : [ 0.98238747553816 ]
																							}
, 																							{
																								"key" : 5,
																								"value" : [ 0.976516634050881 ]
																							}
, 																							{
																								"key" : 6,
																								"value" : [ 0.970645792563601 ]
																							}
, 																							{
																								"key" : 7,
																								"value" : [ 0.964774951076321 ]
																							}
, 																							{
																								"key" : 8,
																								"value" : [ 0.958904109589041 ]
																							}
, 																							{
																								"key" : 9,
																								"value" : [ 0.953033268101761 ]
																							}
, 																							{
																								"key" : 10,
																								"value" : [ 0.947162426614481 ]
																							}
, 																							{
																								"key" : 11,
																								"value" : [ 0.941291585127202 ]
																							}
, 																							{
																								"key" : 12,
																								"value" : [ 0.935420743639922 ]
																							}
, 																							{
																								"key" : 13,
																								"value" : [ 0.929549902152642 ]
																							}
, 																							{
																								"key" : 14,
																								"value" : [ 0.923679060665362 ]
																							}
, 																							{
																								"key" : 15,
																								"value" : [ 0.917808219178082 ]
																							}
, 																							{
																								"key" : 16,
																								"value" : [ 0.911937377690802 ]
																							}
, 																							{
																								"key" : 17,
																								"value" : [ 0.906066536203523 ]
																							}
, 																							{
																								"key" : 18,
																								"value" : [ 0.900195694716243 ]
																							}
, 																							{
																								"key" : 19,
																								"value" : [ 0.894324853228963 ]
																							}
, 																							{
																								"key" : 20,
																								"value" : [ 0.888454011741683 ]
																							}
, 																							{
																								"key" : 21,
																								"value" : [ 0.882583170254403 ]
																							}
, 																							{
																								"key" : 22,
																								"value" : [ 0.876712328767123 ]
																							}
, 																							{
																								"key" : 23,
																								"value" : [ 0.870841487279844 ]
																							}
, 																							{
																								"key" : 24,
																								"value" : [ 0.864970645792564 ]
																							}
, 																							{
																								"key" : 25,
																								"value" : [ 0.859099804305284 ]
																							}
, 																							{
																								"key" : 26,
																								"value" : [ 0.853228962818004 ]
																							}
, 																							{
																								"key" : 27,
																								"value" : [ 0.847358121330724 ]
																							}
, 																							{
																								"key" : 28,
																								"value" : [ 0.841487279843444 ]
																							}
, 																							{
																								"key" : 29,
																								"value" : [ 0.835616438356165 ]
																							}
, 																							{
																								"key" : 30,
																								"value" : [ 0.829745596868885 ]
																							}
, 																							{
																								"key" : 31,
																								"value" : [ 0.823874755381605 ]
																							}
, 																							{
																								"key" : 32,
																								"value" : [ 0.818003913894325 ]
																							}
, 																							{
																								"key" : 33,
																								"value" : [ 0.812133072407045 ]
																							}
, 																							{
																								"key" : 34,
																								"value" : [ 0.806262230919765 ]
																							}
, 																							{
																								"key" : 35,
																								"value" : [ 0.800391389432485 ]
																							}
, 																							{
																								"key" : 36,
																								"value" : [ 0.794520547945206 ]
																							}
, 																							{
																								"key" : 37,
																								"value" : [ 0.788649706457926 ]
																							}
, 																							{
																								"key" : 38,
																								"value" : [ 0.782778864970646 ]
																							}
, 																							{
																								"key" : 39,
																								"value" : [ 0.776908023483366 ]
																							}
, 																							{
																								"key" : 40,
																								"value" : [ 0.771037181996086 ]
																							}
, 																							{
																								"key" : 41,
																								"value" : [ 0.765166340508806 ]
																							}
, 																							{
																								"key" : 42,
																								"value" : [ 0.759295499021527 ]
																							}
, 																							{
																								"key" : 43,
																								"value" : [ 0.753424657534247 ]
																							}
, 																							{
																								"key" : 44,
																								"value" : [ 0.747553816046967 ]
																							}
, 																							{
																								"key" : 45,
																								"value" : [ 0.741682974559687 ]
																							}
, 																							{
																								"key" : 46,
																								"value" : [ 0.735812133072407 ]
																							}
, 																							{
																								"key" : 47,
																								"value" : [ 0.729941291585127 ]
																							}
, 																							{
																								"key" : 48,
																								"value" : [ 0.724070450097848 ]
																							}
, 																							{
																								"key" : 49,
																								"value" : [ 0.718199608610568 ]
																							}
, 																							{
																								"key" : 50,
																								"value" : [ 0.712328767123288 ]
																							}
, 																							{
																								"key" : 51,
																								"value" : [ 0.706457925636008 ]
																							}
, 																							{
																								"key" : 52,
																								"value" : [ 0.700587084148728 ]
																							}
, 																							{
																								"key" : 53,
																								"value" : [ 0.697181996086106 ]
																							}
, 																							{
																								"key" : 54,
																								"value" : [ 0.694050880626223 ]
																							}
, 																							{
																								"key" : 55,
																								"value" : [ 0.690919765166341 ]
																							}
, 																							{
																								"key" : 56,
																								"value" : [ 0.687788649706458 ]
																							}
, 																							{
																								"key" : 57,
																								"value" : [ 0.684657534246575 ]
																							}
, 																							{
																								"key" : 58,
																								"value" : [ 0.681526418786693 ]
																							}
, 																							{
																								"key" : 59,
																								"value" : [ 0.67839530332681 ]
																							}
, 																							{
																								"key" : 60,
																								"value" : [ 0.675264187866928 ]
																							}
, 																							{
																								"key" : 61,
																								"value" : [ 0.672133072407045 ]
																							}
, 																							{
																								"key" : 62,
																								"value" : [ 0.669001956947163 ]
																							}
, 																							{
																								"key" : 63,
																								"value" : [ 0.66587084148728 ]
																							}
, 																							{
																								"key" : 64,
																								"value" : [ 0.662739726027397 ]
																							}
, 																							{
																								"key" : 65,
																								"value" : [ 0.659608610567515 ]
																							}
, 																							{
																								"key" : 66,
																								"value" : [ 0.656477495107632 ]
																							}
, 																							{
																								"key" : 67,
																								"value" : [ 0.65334637964775 ]
																							}
, 																							{
																								"key" : 68,
																								"value" : [ 0.650215264187867 ]
																							}
, 																							{
																								"key" : 69,
																								"value" : [ 0.647084148727984 ]
																							}
, 																							{
																								"key" : 70,
																								"value" : [ 0.643953033268102 ]
																							}
, 																							{
																								"key" : 71,
																								"value" : [ 0.640821917808219 ]
																							}
, 																							{
																								"key" : 72,
																								"value" : [ 0.637690802348337 ]
																							}
, 																							{
																								"key" : 73,
																								"value" : [ 0.634559686888454 ]
																							}
, 																							{
																								"key" : 74,
																								"value" : [ 0.631428571428572 ]
																							}
, 																							{
																								"key" : 75,
																								"value" : [ 0.628297455968689 ]
																							}
, 																							{
																								"key" : 76,
																								"value" : [ 0.625166340508806 ]
																							}
, 																							{
																								"key" : 77,
																								"value" : [ 0.622035225048924 ]
																							}
, 																							{
																								"key" : 78,
																								"value" : [ 0.618904109589041 ]
																							}
, 																							{
																								"key" : 79,
																								"value" : [ 0.615772994129159 ]
																							}
, 																							{
																								"key" : 80,
																								"value" : [ 0.612641878669276 ]
																							}
, 																							{
																								"key" : 81,
																								"value" : [ 0.609510763209394 ]
																							}
, 																							{
																								"key" : 82,
																								"value" : [ 0.606379647749511 ]
																							}
, 																							{
																								"key" : 83,
																								"value" : [ 0.603248532289628 ]
																							}
, 																							{
																								"key" : 84,
																								"value" : [ 0.600117416829746 ]
																							}
, 																							{
																								"key" : 85,
																								"value" : [ 0.596986301369863 ]
																							}
, 																							{
																								"key" : 86,
																								"value" : [ 0.593855185909981 ]
																							}
, 																							{
																								"key" : 87,
																								"value" : [ 0.590724070450098 ]
																							}
, 																							{
																								"key" : 88,
																								"value" : [ 0.587592954990215 ]
																							}
, 																							{
																								"key" : 89,
																								"value" : [ 0.584461839530333 ]
																							}
, 																							{
																								"key" : 90,
																								"value" : [ 0.58133072407045 ]
																							}
, 																							{
																								"key" : 91,
																								"value" : [ 0.578199608610568 ]
																							}
, 																							{
																								"key" : 92,
																								"value" : [ 0.575068493150685 ]
																							}
, 																							{
																								"key" : 93,
																								"value" : [ 0.571937377690802 ]
																							}
, 																							{
																								"key" : 94,
																								"value" : [ 0.56880626223092 ]
																							}
, 																							{
																								"key" : 95,
																								"value" : [ 0.565675146771037 ]
																							}
, 																							{
																								"key" : 96,
																								"value" : [ 0.562544031311154 ]
																							}
, 																							{
																								"key" : 97,
																								"value" : [ 0.559412915851272 ]
																							}
, 																							{
																								"key" : 98,
																								"value" : [ 0.556281800391389 ]
																							}
, 																							{
																								"key" : 99,
																								"value" : [ 0.553150684931507 ]
																							}
, 																							{
																								"key" : 100,
																								"value" : [ 0.550019569471624 ]
																							}
, 																							{
																								"key" : 101,
																								"value" : [ 0.546888454011742 ]
																							}
, 																							{
																								"key" : 102,
																								"value" : [ 0.543757338551859 ]
																							}
, 																							{
																								"key" : 103,
																								"value" : [ 0.540626223091976 ]
																							}
, 																							{
																								"key" : 104,
																								"value" : [ 0.539060665362035 ]
																							}
, 																							{
																								"key" : 105,
																								"value" : [ 0.537886497064579 ]
																							}
, 																							{
																								"key" : 106,
																								"value" : [ 0.536712328767123 ]
																							}
, 																							{
																								"key" : 107,
																								"value" : [ 0.535538160469667 ]
																							}
, 																							{
																								"key" : 108,
																								"value" : [ 0.534363992172211 ]
																							}
, 																							{
																								"key" : 109,
																								"value" : [ 0.533189823874755 ]
																							}
, 																							{
																								"key" : 110,
																								"value" : [ 0.532015655577299 ]
																							}
, 																							{
																								"key" : 111,
																								"value" : [ 0.530841487279843 ]
																							}
, 																							{
																								"key" : 112,
																								"value" : [ 0.529667318982387 ]
																							}
, 																							{
																								"key" : 113,
																								"value" : [ 0.528493150684931 ]
																							}
, 																							{
																								"key" : 114,
																								"value" : [ 0.527318982387475 ]
																							}
, 																							{
																								"key" : 115,
																								"value" : [ 0.526144814090019 ]
																							}
, 																							{
																								"key" : 116,
																								"value" : [ 0.524970645792563 ]
																							}
, 																							{
																								"key" : 117,
																								"value" : [ 0.523796477495107 ]
																							}
, 																							{
																								"key" : 118,
																								"value" : [ 0.522622309197651 ]
																							}
, 																							{
																								"key" : 119,
																								"value" : [ 0.521448140900195 ]
																							}
, 																							{
																								"key" : 120,
																								"value" : [ 0.520273972602739 ]
																							}
, 																							{
																								"key" : 121,
																								"value" : [ 0.519099804305283 ]
																							}
, 																							{
																								"key" : 122,
																								"value" : [ 0.517925636007827 ]
																							}
, 																							{
																								"key" : 123,
																								"value" : [ 0.516751467710372 ]
																							}
, 																							{
																								"key" : 124,
																								"value" : [ 0.515577299412916 ]
																							}
, 																							{
																								"key" : 125,
																								"value" : [ 0.51440313111546 ]
																							}
, 																							{
																								"key" : 126,
																								"value" : [ 0.513228962818004 ]
																							}
, 																							{
																								"key" : 127,
																								"value" : [ 0.512054794520548 ]
																							}
, 																							{
																								"key" : 128,
																								"value" : [ 0.510880626223092 ]
																							}
, 																							{
																								"key" : 129,
																								"value" : [ 0.509706457925636 ]
																							}
, 																							{
																								"key" : 130,
																								"value" : [ 0.50853228962818 ]
																							}
, 																							{
																								"key" : 131,
																								"value" : [ 0.507358121330724 ]
																							}
, 																							{
																								"key" : 132,
																								"value" : [ 0.506183953033268 ]
																							}
, 																							{
																								"key" : 133,
																								"value" : [ 0.505009784735812 ]
																							}
, 																							{
																								"key" : 134,
																								"value" : [ 0.503835616438356 ]
																							}
, 																							{
																								"key" : 135,
																								"value" : [ 0.5026614481409 ]
																							}
, 																							{
																								"key" : 136,
																								"value" : [ 0.501487279843444 ]
																							}
, 																							{
																								"key" : 137,
																								"value" : [ 0.500313111545988 ]
																							}
, 																							{
																								"key" : 138,
																								"value" : [ 0.499138943248532 ]
																							}
, 																							{
																								"key" : 139,
																								"value" : [ 0.497964774951076 ]
																							}
, 																							{
																								"key" : 140,
																								"value" : [ 0.49679060665362 ]
																							}
, 																							{
																								"key" : 141,
																								"value" : [ 0.495616438356164 ]
																							}
, 																							{
																								"key" : 142,
																								"value" : [ 0.494442270058708 ]
																							}
, 																							{
																								"key" : 143,
																								"value" : [ 0.493268101761252 ]
																							}
, 																							{
																								"key" : 144,
																								"value" : [ 0.492093933463796 ]
																							}
, 																							{
																								"key" : 145,
																								"value" : [ 0.49091976516634 ]
																							}
, 																							{
																								"key" : 146,
																								"value" : [ 0.489745596868884 ]
																							}
, 																							{
																								"key" : 147,
																								"value" : [ 0.488571428571428 ]
																							}
, 																							{
																								"key" : 148,
																								"value" : [ 0.487397260273972 ]
																							}
, 																							{
																								"key" : 149,
																								"value" : [ 0.486223091976516 ]
																							}
, 																							{
																								"key" : 150,
																								"value" : [ 0.48504892367906 ]
																							}
, 																							{
																								"key" : 151,
																								"value" : [ 0.483874755381604 ]
																							}
, 																							{
																								"key" : 152,
																								"value" : [ 0.482700587084148 ]
																							}
, 																							{
																								"key" : 153,
																								"value" : [ 0.481526418786692 ]
																							}
, 																							{
																								"key" : 154,
																								"value" : [ 0.480352250489236 ]
																							}
, 																							{
																								"key" : 155,
																								"value" : [ 0.47945205479452 ]
																							}
, 																							{
																								"key" : 156,
																								"value" : [ 0.478669275929549 ]
																							}
, 																							{
																								"key" : 157,
																								"value" : [ 0.477886497064579 ]
																							}
, 																							{
																								"key" : 158,
																								"value" : [ 0.477103718199608 ]
																							}
, 																							{
																								"key" : 159,
																								"value" : [ 0.476320939334638 ]
																							}
, 																							{
																								"key" : 160,
																								"value" : [ 0.475538160469667 ]
																							}
, 																							{
																								"key" : 161,
																								"value" : [ 0.474755381604696 ]
																							}
, 																							{
																								"key" : 162,
																								"value" : [ 0.473972602739726 ]
																							}
, 																							{
																								"key" : 163,
																								"value" : [ 0.473189823874755 ]
																							}
, 																							{
																								"key" : 164,
																								"value" : [ 0.472407045009784 ]
																							}
, 																							{
																								"key" : 165,
																								"value" : [ 0.471624266144814 ]
																							}
, 																							{
																								"key" : 166,
																								"value" : [ 0.470841487279843 ]
																							}
, 																							{
																								"key" : 167,
																								"value" : [ 0.470058708414872 ]
																							}
, 																							{
																								"key" : 168,
																								"value" : [ 0.469275929549902 ]
																							}
, 																							{
																								"key" : 169,
																								"value" : [ 0.468493150684931 ]
																							}
, 																							{
																								"key" : 170,
																								"value" : [ 0.46771037181996 ]
																							}
, 																							{
																								"key" : 171,
																								"value" : [ 0.46692759295499 ]
																							}
, 																							{
																								"key" : 172,
																								"value" : [ 0.466144814090019 ]
																							}
, 																							{
																								"key" : 173,
																								"value" : [ 0.465362035225048 ]
																							}
, 																							{
																								"key" : 174,
																								"value" : [ 0.464579256360078 ]
																							}
, 																							{
																								"key" : 175,
																								"value" : [ 0.463796477495107 ]
																							}
, 																							{
																								"key" : 176,
																								"value" : [ 0.463013698630136 ]
																							}
, 																							{
																								"key" : 177,
																								"value" : [ 0.462230919765166 ]
																							}
, 																							{
																								"key" : 178,
																								"value" : [ 0.461448140900195 ]
																							}
, 																							{
																								"key" : 179,
																								"value" : [ 0.460665362035225 ]
																							}
, 																							{
																								"key" : 180,
																								"value" : [ 0.459882583170254 ]
																							}
, 																							{
																								"key" : 181,
																								"value" : [ 0.459099804305283 ]
																							}
, 																							{
																								"key" : 182,
																								"value" : [ 0.458317025440313 ]
																							}
, 																							{
																								"key" : 183,
																								"value" : [ 0.457534246575342 ]
																							}
, 																							{
																								"key" : 184,
																								"value" : [ 0.456751467710371 ]
																							}
, 																							{
																								"key" : 185,
																								"value" : [ 0.455968688845401 ]
																							}
, 																							{
																								"key" : 186,
																								"value" : [ 0.45518590998043 ]
																							}
, 																							{
																								"key" : 187,
																								"value" : [ 0.454403131115459 ]
																							}
, 																							{
																								"key" : 188,
																								"value" : [ 0.453620352250489 ]
																							}
, 																							{
																								"key" : 189,
																								"value" : [ 0.452837573385518 ]
																							}
, 																							{
																								"key" : 190,
																								"value" : [ 0.452054794520547 ]
																							}
, 																							{
																								"key" : 191,
																								"value" : [ 0.451272015655577 ]
																							}
, 																							{
																								"key" : 192,
																								"value" : [ 0.450489236790606 ]
																							}
, 																							{
																								"key" : 193,
																								"value" : [ 0.449706457925635 ]
																							}
, 																							{
																								"key" : 194,
																								"value" : [ 0.448923679060665 ]
																							}
, 																							{
																								"key" : 195,
																								"value" : [ 0.448140900195694 ]
																							}
, 																							{
																								"key" : 196,
																								"value" : [ 0.447358121330723 ]
																							}
, 																							{
																								"key" : 197,
																								"value" : [ 0.446575342465753 ]
																							}
, 																							{
																								"key" : 198,
																								"value" : [ 0.445792563600782 ]
																							}
, 																							{
																								"key" : 199,
																								"value" : [ 0.445009784735811 ]
																							}
, 																							{
																								"key" : 200,
																								"value" : [ 0.444227005870841 ]
																							}
, 																							{
																								"key" : 201,
																								"value" : [ 0.44344422700587 ]
																							}
, 																							{
																								"key" : 202,
																								"value" : [ 0.4426614481409 ]
																							}
, 																							{
																								"key" : 203,
																								"value" : [ 0.441878669275929 ]
																							}
, 																							{
																								"key" : 204,
																								"value" : [ 0.441095890410958 ]
																							}
, 																							{
																								"key" : 205,
																								"value" : [ 0.440313111545988 ]
																							}
, 																							{
																								"key" : 206,
																								"value" : [ 0.439882583170254 ]
																							}
, 																							{
																								"key" : 207,
																								"value" : [ 0.439686888454012 ]
																							}
, 																							{
																								"key" : 208,
																								"value" : [ 0.439491193737769 ]
																							}
, 																							{
																								"key" : 209,
																								"value" : [ 0.439295499021526 ]
																							}
, 																							{
																								"key" : 210,
																								"value" : [ 0.439099804305284 ]
																							}
, 																							{
																								"key" : 211,
																								"value" : [ 0.438904109589041 ]
																							}
, 																							{
																								"key" : 212,
																								"value" : [ 0.438708414872798 ]
																							}
, 																							{
																								"key" : 213,
																								"value" : [ 0.438512720156556 ]
																							}
, 																							{
																								"key" : 214,
																								"value" : [ 0.438317025440313 ]
																							}
, 																							{
																								"key" : 215,
																								"value" : [ 0.43812133072407 ]
																							}
, 																							{
																								"key" : 216,
																								"value" : [ 0.437925636007828 ]
																							}
, 																							{
																								"key" : 217,
																								"value" : [ 0.437729941291585 ]
																							}
, 																							{
																								"key" : 218,
																								"value" : [ 0.437534246575342 ]
																							}
, 																							{
																								"key" : 219,
																								"value" : [ 0.4373385518591 ]
																							}
, 																							{
																								"key" : 220,
																								"value" : [ 0.437142857142857 ]
																							}
, 																							{
																								"key" : 221,
																								"value" : [ 0.436947162426614 ]
																							}
, 																							{
																								"key" : 222,
																								"value" : [ 0.436751467710372 ]
																							}
, 																							{
																								"key" : 223,
																								"value" : [ 0.436555772994129 ]
																							}
, 																							{
																								"key" : 224,
																								"value" : [ 0.436360078277886 ]
																							}
, 																							{
																								"key" : 225,
																								"value" : [ 0.436164383561644 ]
																							}
, 																							{
																								"key" : 226,
																								"value" : [ 0.435968688845401 ]
																							}
, 																							{
																								"key" : 227,
																								"value" : [ 0.435772994129158 ]
																							}
, 																							{
																								"key" : 228,
																								"value" : [ 0.435577299412916 ]
																							}
, 																							{
																								"key" : 229,
																								"value" : [ 0.435381604696673 ]
																							}
, 																							{
																								"key" : 230,
																								"value" : [ 0.43518590998043 ]
																							}
, 																							{
																								"key" : 231,
																								"value" : [ 0.434990215264188 ]
																							}
, 																							{
																								"key" : 232,
																								"value" : [ 0.434794520547945 ]
																							}
, 																							{
																								"key" : 233,
																								"value" : [ 0.434598825831702 ]
																							}
, 																							{
																								"key" : 234,
																								"value" : [ 0.43440313111546 ]
																							}
, 																							{
																								"key" : 235,
																								"value" : [ 0.434207436399217 ]
																							}
, 																							{
																								"key" : 236,
																								"value" : [ 0.434011741682974 ]
																							}
, 																							{
																								"key" : 237,
																								"value" : [ 0.433816046966732 ]
																							}
, 																							{
																								"key" : 238,
																								"value" : [ 0.433620352250489 ]
																							}
, 																							{
																								"key" : 239,
																								"value" : [ 0.433424657534246 ]
																							}
, 																							{
																								"key" : 240,
																								"value" : [ 0.433228962818004 ]
																							}
, 																							{
																								"key" : 241,
																								"value" : [ 0.433033268101761 ]
																							}
, 																							{
																								"key" : 242,
																								"value" : [ 0.432837573385518 ]
																							}
, 																							{
																								"key" : 243,
																								"value" : [ 0.432641878669276 ]
																							}
, 																							{
																								"key" : 244,
																								"value" : [ 0.432446183953033 ]
																							}
, 																							{
																								"key" : 245,
																								"value" : [ 0.43225048923679 ]
																							}
, 																							{
																								"key" : 246,
																								"value" : [ 0.432054794520548 ]
																							}
, 																							{
																								"key" : 247,
																								"value" : [ 0.431859099804305 ]
																							}
, 																							{
																								"key" : 248,
																								"value" : [ 0.431663405088062 ]
																							}
, 																							{
																								"key" : 249,
																								"value" : [ 0.43146771037182 ]
																							}
, 																							{
																								"key" : 250,
																								"value" : [ 0.431272015655577 ]
																							}
, 																							{
																								"key" : 251,
																								"value" : [ 0.431076320939334 ]
																							}
, 																							{
																								"key" : 252,
																								"value" : [ 0.430880626223092 ]
																							}
, 																							{
																								"key" : 253,
																								"value" : [ 0.430684931506849 ]
																							}
, 																							{
																								"key" : 254,
																								"value" : [ 0.430489236790606 ]
																							}
, 																							{
																								"key" : 255,
																								"value" : [ 0.430293542074364 ]
																							}
, 																							{
																								"key" : 256,
																								"value" : [ 0.430097847358121 ]
																							}
, 																							{
																								"key" : 257,
																								"value" : [ 0.430195694716243 ]
																							}
, 																							{
																								"key" : 258,
																								"value" : [ 0.430587084148728 ]
																							}
, 																							{
																								"key" : 259,
																								"value" : [ 0.430978473581214 ]
																							}
, 																							{
																								"key" : 260,
																								"value" : [ 0.431369863013699 ]
																							}
, 																							{
																								"key" : 261,
																								"value" : [ 0.431761252446184 ]
																							}
, 																							{
																								"key" : 262,
																								"value" : [ 0.43215264187867 ]
																							}
, 																							{
																								"key" : 263,
																								"value" : [ 0.432544031311155 ]
																							}
, 																							{
																								"key" : 264,
																								"value" : [ 0.43293542074364 ]
																							}
, 																							{
																								"key" : 265,
																								"value" : [ 0.433326810176126 ]
																							}
, 																							{
																								"key" : 266,
																								"value" : [ 0.433718199608611 ]
																							}
, 																							{
																								"key" : 267,
																								"value" : [ 0.434109589041096 ]
																							}
, 																							{
																								"key" : 268,
																								"value" : [ 0.434500978473582 ]
																							}
, 																							{
																								"key" : 269,
																								"value" : [ 0.434892367906067 ]
																							}
, 																							{
																								"key" : 270,
																								"value" : [ 0.435283757338552 ]
																							}
, 																							{
																								"key" : 271,
																								"value" : [ 0.435675146771038 ]
																							}
, 																							{
																								"key" : 272,
																								"value" : [ 0.436066536203523 ]
																							}
, 																							{
																								"key" : 273,
																								"value" : [ 0.436457925636008 ]
																							}
, 																							{
																								"key" : 274,
																								"value" : [ 0.436849315068494 ]
																							}
, 																							{
																								"key" : 275,
																								"value" : [ 0.437240704500979 ]
																							}
, 																							{
																								"key" : 276,
																								"value" : [ 0.437632093933464 ]
																							}
, 																							{
																								"key" : 277,
																								"value" : [ 0.43802348336595 ]
																							}
, 																							{
																								"key" : 278,
																								"value" : [ 0.438414872798435 ]
																							}
, 																							{
																								"key" : 279,
																								"value" : [ 0.43880626223092 ]
																							}
, 																							{
																								"key" : 280,
																								"value" : [ 0.439197651663406 ]
																							}
, 																							{
																								"key" : 281,
																								"value" : [ 0.439589041095891 ]
																							}
, 																							{
																								"key" : 282,
																								"value" : [ 0.439980430528376 ]
																							}
, 																							{
																								"key" : 283,
																								"value" : [ 0.440371819960862 ]
																							}
, 																							{
																								"key" : 284,
																								"value" : [ 0.440763209393347 ]
																							}
, 																							{
																								"key" : 285,
																								"value" : [ 0.441154598825832 ]
																							}
, 																							{
																								"key" : 286,
																								"value" : [ 0.441545988258318 ]
																							}
, 																							{
																								"key" : 287,
																								"value" : [ 0.441937377690803 ]
																							}
, 																							{
																								"key" : 288,
																								"value" : [ 0.442328767123288 ]
																							}
, 																							{
																								"key" : 289,
																								"value" : [ 0.442720156555774 ]
																							}
, 																							{
																								"key" : 290,
																								"value" : [ 0.443111545988259 ]
																							}
, 																							{
																								"key" : 291,
																								"value" : [ 0.443502935420744 ]
																							}
, 																							{
																								"key" : 292,
																								"value" : [ 0.44389432485323 ]
																							}
, 																							{
																								"key" : 293,
																								"value" : [ 0.444285714285715 ]
																							}
, 																							{
																								"key" : 294,
																								"value" : [ 0.4446771037182 ]
																							}
, 																							{
																								"key" : 295,
																								"value" : [ 0.445068493150686 ]
																							}
, 																							{
																								"key" : 296,
																								"value" : [ 0.445459882583171 ]
																							}
, 																							{
																								"key" : 297,
																								"value" : [ 0.445851272015656 ]
																							}
, 																							{
																								"key" : 298,
																								"value" : [ 0.446242661448142 ]
																							}
, 																							{
																								"key" : 299,
																								"value" : [ 0.446634050880627 ]
																							}
, 																							{
																								"key" : 300,
																								"value" : [ 0.447025440313112 ]
																							}
, 																							{
																								"key" : 301,
																								"value" : [ 0.447416829745597 ]
																							}
, 																							{
																								"key" : 302,
																								"value" : [ 0.447808219178083 ]
																							}
, 																							{
																								"key" : 303,
																								"value" : [ 0.448199608610568 ]
																							}
, 																							{
																								"key" : 304,
																								"value" : [ 0.448590998043053 ]
																							}
, 																							{
																								"key" : 305,
																								"value" : [ 0.448982387475539 ]
																							}
, 																							{
																								"key" : 306,
																								"value" : [ 0.449373776908024 ]
																							}
, 																							{
																								"key" : 307,
																								"value" : [ 0.449765166340509 ]
																							}
, 																							{
																								"key" : 308,
																								"value" : [ 0.450156555772995 ]
																							}
, 																							{
																								"key" : 309,
																								"value" : [ 0.45054794520548 ]
																							}
, 																							{
																								"key" : 310,
																								"value" : [ 0.450939334637965 ]
																							}
, 																							{
																								"key" : 311,
																								"value" : [ 0.451330724070451 ]
																							}
, 																							{
																								"key" : 312,
																								"value" : [ 0.451722113502936 ]
																							}
, 																							{
																								"key" : 313,
																								"value" : [ 0.452113502935421 ]
																							}
, 																							{
																								"key" : 314,
																								"value" : [ 0.452504892367907 ]
																							}
, 																							{
																								"key" : 315,
																								"value" : [ 0.452896281800392 ]
																							}
, 																							{
																								"key" : 316,
																								"value" : [ 0.453287671232877 ]
																							}
, 																							{
																								"key" : 317,
																								"value" : [ 0.453679060665363 ]
																							}
, 																							{
																								"key" : 318,
																								"value" : [ 0.454070450097848 ]
																							}
, 																							{
																								"key" : 319,
																								"value" : [ 0.454461839530333 ]
																							}
, 																							{
																								"key" : 320,
																								"value" : [ 0.454853228962819 ]
																							}
, 																							{
																								"key" : 321,
																								"value" : [ 0.455244618395304 ]
																							}
, 																							{
																								"key" : 322,
																								"value" : [ 0.455636007827789 ]
																							}
, 																							{
																								"key" : 323,
																								"value" : [ 0.456027397260275 ]
																							}
, 																							{
																								"key" : 324,
																								"value" : [ 0.45641878669276 ]
																							}
, 																							{
																								"key" : 325,
																								"value" : [ 0.456810176125245 ]
																							}
, 																							{
																								"key" : 326,
																								"value" : [ 0.457201565557731 ]
																							}
, 																							{
																								"key" : 327,
																								"value" : [ 0.457592954990216 ]
																							}
, 																							{
																								"key" : 328,
																								"value" : [ 0.457984344422701 ]
																							}
, 																							{
																								"key" : 329,
																								"value" : [ 0.458375733855187 ]
																							}
, 																							{
																								"key" : 330,
																								"value" : [ 0.458767123287672 ]
																							}
, 																							{
																								"key" : 331,
																								"value" : [ 0.459158512720157 ]
																							}
, 																							{
																								"key" : 332,
																								"value" : [ 0.459549902152643 ]
																							}
, 																							{
																								"key" : 333,
																								"value" : [ 0.459941291585128 ]
																							}
, 																							{
																								"key" : 334,
																								"value" : [ 0.460332681017613 ]
																							}
, 																							{
																								"key" : 335,
																								"value" : [ 0.460724070450098 ]
																							}
, 																							{
																								"key" : 336,
																								"value" : [ 0.461115459882584 ]
																							}
, 																							{
																								"key" : 337,
																								"value" : [ 0.461506849315069 ]
																							}
, 																							{
																								"key" : 338,
																								"value" : [ 0.461898238747554 ]
																							}
, 																							{
																								"key" : 339,
																								"value" : [ 0.46228962818004 ]
																							}
, 																							{
																								"key" : 340,
																								"value" : [ 0.462681017612525 ]
																							}
, 																							{
																								"key" : 341,
																								"value" : [ 0.46307240704501 ]
																							}
, 																							{
																								"key" : 342,
																								"value" : [ 0.463463796477496 ]
																							}
, 																							{
																								"key" : 343,
																								"value" : [ 0.463855185909981 ]
																							}
, 																							{
																								"key" : 344,
																								"value" : [ 0.464246575342466 ]
																							}
, 																							{
																								"key" : 345,
																								"value" : [ 0.464637964774952 ]
																							}
, 																							{
																								"key" : 346,
																								"value" : [ 0.465029354207437 ]
																							}
, 																							{
																								"key" : 347,
																								"value" : [ 0.465420743639922 ]
																							}
, 																							{
																								"key" : 348,
																								"value" : [ 0.465812133072408 ]
																							}
, 																							{
																								"key" : 349,
																								"value" : [ 0.466203522504893 ]
																							}
, 																							{
																								"key" : 350,
																								"value" : [ 0.466594911937378 ]
																							}
, 																							{
																								"key" : 351,
																								"value" : [ 0.466986301369863 ]
																							}
, 																							{
																								"key" : 352,
																								"value" : [ 0.467377690802349 ]
																							}
, 																							{
																								"key" : 353,
																								"value" : [ 0.467769080234834 ]
																							}
, 																							{
																								"key" : 354,
																								"value" : [ 0.468160469667319 ]
																							}
, 																							{
																								"key" : 355,
																								"value" : [ 0.468551859099805 ]
																							}
, 																							{
																								"key" : 356,
																								"value" : [ 0.46894324853229 ]
																							}
, 																							{
																								"key" : 357,
																								"value" : [ 0.469334637964775 ]
																							}
, 																							{
																								"key" : 358,
																								"value" : [ 0.469726027397261 ]
																							}
, 																							{
																								"key" : 359,
																								"value" : [ 0.470176125244619 ]
																							}
, 																							{
																								"key" : 360,
																								"value" : [ 0.470763209393347 ]
																							}
, 																							{
																								"key" : 361,
																								"value" : [ 0.471350293542075 ]
																							}
, 																							{
																								"key" : 362,
																								"value" : [ 0.471937377690803 ]
																							}
, 																							{
																								"key" : 363,
																								"value" : [ 0.472524461839531 ]
																							}
, 																							{
																								"key" : 364,
																								"value" : [ 0.473111545988259 ]
																							}
, 																							{
																								"key" : 365,
																								"value" : [ 0.473698630136987 ]
																							}
, 																							{
																								"key" : 366,
																								"value" : [ 0.474285714285715 ]
																							}
, 																							{
																								"key" : 367,
																								"value" : [ 0.474872798434443 ]
																							}
, 																							{
																								"key" : 368,
																								"value" : [ 0.475459882583171 ]
																							}
, 																							{
																								"key" : 369,
																								"value" : [ 0.476046966731899 ]
																							}
, 																							{
																								"key" : 370,
																								"value" : [ 0.476634050880627 ]
																							}
, 																							{
																								"key" : 371,
																								"value" : [ 0.477221135029355 ]
																							}
, 																							{
																								"key" : 372,
																								"value" : [ 0.477808219178083 ]
																							}
, 																							{
																								"key" : 373,
																								"value" : [ 0.478395303326811 ]
																							}
, 																							{
																								"key" : 374,
																								"value" : [ 0.478982387475539 ]
																							}
, 																							{
																								"key" : 375,
																								"value" : [ 0.479569471624266 ]
																							}
, 																							{
																								"key" : 376,
																								"value" : [ 0.480156555772994 ]
																							}
, 																							{
																								"key" : 377,
																								"value" : [ 0.480743639921722 ]
																							}
, 																							{
																								"key" : 378,
																								"value" : [ 0.48133072407045 ]
																							}
, 																							{
																								"key" : 379,
																								"value" : [ 0.481917808219178 ]
																							}
, 																							{
																								"key" : 380,
																								"value" : [ 0.482504892367906 ]
																							}
, 																							{
																								"key" : 381,
																								"value" : [ 0.483091976516634 ]
																							}
, 																							{
																								"key" : 382,
																								"value" : [ 0.483679060665362 ]
																							}
, 																							{
																								"key" : 383,
																								"value" : [ 0.48426614481409 ]
																							}
, 																							{
																								"key" : 384,
																								"value" : [ 0.484853228962818 ]
																							}
, 																							{
																								"key" : 385,
																								"value" : [ 0.485440313111546 ]
																							}
, 																							{
																								"key" : 386,
																								"value" : [ 0.486027397260274 ]
																							}
, 																							{
																								"key" : 387,
																								"value" : [ 0.486614481409002 ]
																							}
, 																							{
																								"key" : 388,
																								"value" : [ 0.48720156555773 ]
																							}
, 																							{
																								"key" : 389,
																								"value" : [ 0.487788649706458 ]
																							}
, 																							{
																								"key" : 390,
																								"value" : [ 0.488375733855186 ]
																							}
, 																							{
																								"key" : 391,
																								"value" : [ 0.488962818003914 ]
																							}
, 																							{
																								"key" : 392,
																								"value" : [ 0.489549902152642 ]
																							}
, 																							{
																								"key" : 393,
																								"value" : [ 0.49013698630137 ]
																							}
, 																							{
																								"key" : 394,
																								"value" : [ 0.490724070450098 ]
																							}
, 																							{
																								"key" : 395,
																								"value" : [ 0.491311154598826 ]
																							}
, 																							{
																								"key" : 396,
																								"value" : [ 0.491898238747554 ]
																							}
, 																							{
																								"key" : 397,
																								"value" : [ 0.492485322896282 ]
																							}
, 																							{
																								"key" : 398,
																								"value" : [ 0.49307240704501 ]
																							}
, 																							{
																								"key" : 399,
																								"value" : [ 0.493659491193738 ]
																							}
, 																							{
																								"key" : 400,
																								"value" : [ 0.494246575342466 ]
																							}
, 																							{
																								"key" : 401,
																								"value" : [ 0.494833659491194 ]
																							}
, 																							{
																								"key" : 402,
																								"value" : [ 0.495420743639922 ]
																							}
, 																							{
																								"key" : 403,
																								"value" : [ 0.49600782778865 ]
																							}
, 																							{
																								"key" : 404,
																								"value" : [ 0.496594911937378 ]
																							}
, 																							{
																								"key" : 405,
																								"value" : [ 0.497181996086105 ]
																							}
, 																							{
																								"key" : 406,
																								"value" : [ 0.497769080234833 ]
																							}
, 																							{
																								"key" : 407,
																								"value" : [ 0.498356164383561 ]
																							}
, 																							{
																								"key" : 408,
																								"value" : [ 0.498943248532289 ]
																							}
, 																							{
																								"key" : 409,
																								"value" : [ 0.499530332681017 ]
																							}
, 																							{
																								"key" : 410,
																								"value" : [ 0.500195694716242 ]
																							}
, 																							{
																								"key" : 411,
																								"value" : [ 0.501174168297456 ]
																							}
, 																							{
																								"key" : 412,
																								"value" : [ 0.502152641878669 ]
																							}
, 																							{
																								"key" : 413,
																								"value" : [ 0.503131115459882 ]
																							}
, 																							{
																								"key" : 414,
																								"value" : [ 0.504109589041095 ]
																							}
, 																							{
																								"key" : 415,
																								"value" : [ 0.505088062622309 ]
																							}
, 																							{
																								"key" : 416,
																								"value" : [ 0.506066536203522 ]
																							}
, 																							{
																								"key" : 417,
																								"value" : [ 0.507045009784735 ]
																							}
, 																							{
																								"key" : 418,
																								"value" : [ 0.508023483365948 ]
																							}
, 																							{
																								"key" : 419,
																								"value" : [ 0.509001956947162 ]
																							}
, 																							{
																								"key" : 420,
																								"value" : [ 0.509980430528375 ]
																							}
, 																							{
																								"key" : 421,
																								"value" : [ 0.510958904109588 ]
																							}
, 																							{
																								"key" : 422,
																								"value" : [ 0.511937377690802 ]
																							}
, 																							{
																								"key" : 423,
																								"value" : [ 0.512915851272015 ]
																							}
, 																							{
																								"key" : 424,
																								"value" : [ 0.513894324853228 ]
																							}
, 																							{
																								"key" : 425,
																								"value" : [ 0.514872798434441 ]
																							}
, 																							{
																								"key" : 426,
																								"value" : [ 0.515851272015655 ]
																							}
, 																							{
																								"key" : 427,
																								"value" : [ 0.516829745596868 ]
																							}
, 																							{
																								"key" : 428,
																								"value" : [ 0.517808219178081 ]
																							}
, 																							{
																								"key" : 429,
																								"value" : [ 0.518786692759295 ]
																							}
, 																							{
																								"key" : 430,
																								"value" : [ 0.519765166340508 ]
																							}
, 																							{
																								"key" : 431,
																								"value" : [ 0.520743639921721 ]
																							}
, 																							{
																								"key" : 432,
																								"value" : [ 0.521722113502934 ]
																							}
, 																							{
																								"key" : 433,
																								"value" : [ 0.522700587084148 ]
																							}
, 																							{
																								"key" : 434,
																								"value" : [ 0.523679060665361 ]
																							}
, 																							{
																								"key" : 435,
																								"value" : [ 0.524657534246574 ]
																							}
, 																							{
																								"key" : 436,
																								"value" : [ 0.525636007827788 ]
																							}
, 																							{
																								"key" : 437,
																								"value" : [ 0.526614481409001 ]
																							}
, 																							{
																								"key" : 438,
																								"value" : [ 0.527592954990214 ]
																							}
, 																							{
																								"key" : 439,
																								"value" : [ 0.528571428571427 ]
																							}
, 																							{
																								"key" : 440,
																								"value" : [ 0.529549902152641 ]
																							}
, 																							{
																								"key" : 441,
																								"value" : [ 0.530528375733854 ]
																							}
, 																							{
																								"key" : 442,
																								"value" : [ 0.531506849315067 ]
																							}
, 																							{
																								"key" : 443,
																								"value" : [ 0.53248532289628 ]
																							}
, 																							{
																								"key" : 444,
																								"value" : [ 0.533463796477494 ]
																							}
, 																							{
																								"key" : 445,
																								"value" : [ 0.534442270058707 ]
																							}
, 																							{
																								"key" : 446,
																								"value" : [ 0.53542074363992 ]
																							}
, 																							{
																								"key" : 447,
																								"value" : [ 0.536399217221134 ]
																							}
, 																							{
																								"key" : 448,
																								"value" : [ 0.537377690802347 ]
																							}
, 																							{
																								"key" : 449,
																								"value" : [ 0.53835616438356 ]
																							}
, 																							{
																								"key" : 450,
																								"value" : [ 0.539334637964773 ]
																							}
, 																							{
																								"key" : 451,
																								"value" : [ 0.540313111545987 ]
																							}
, 																							{
																								"key" : 452,
																								"value" : [ 0.5412915851272 ]
																							}
, 																							{
																								"key" : 453,
																								"value" : [ 0.542270058708413 ]
																							}
, 																							{
																								"key" : 454,
																								"value" : [ 0.543248532289627 ]
																							}
, 																							{
																								"key" : 455,
																								"value" : [ 0.54422700587084 ]
																							}
, 																							{
																								"key" : 456,
																								"value" : [ 0.545205479452053 ]
																							}
, 																							{
																								"key" : 457,
																								"value" : [ 0.546183953033266 ]
																							}
, 																							{
																								"key" : 458,
																								"value" : [ 0.54716242661448 ]
																							}
, 																							{
																								"key" : 459,
																								"value" : [ 0.548140900195693 ]
																							}
, 																							{
																								"key" : 460,
																								"value" : [ 0.549119373776906 ]
																							}
, 																							{
																								"key" : 461,
																								"value" : [ 0.55009784735812 ]
																							}
, 																							{
																								"key" : 462,
																								"value" : [ 0.551076320939333 ]
																							}
, 																							{
																								"key" : 463,
																								"value" : [ 0.552054794520546 ]
																							}
, 																							{
																								"key" : 464,
																								"value" : [ 0.553033268101759 ]
																							}
, 																							{
																								"key" : 465,
																								"value" : [ 0.554011741682973 ]
																							}
, 																							{
																								"key" : 466,
																								"value" : [ 0.554990215264186 ]
																							}
, 																							{
																								"key" : 467,
																								"value" : [ 0.555968688845399 ]
																							}
, 																							{
																								"key" : 468,
																								"value" : [ 0.556947162426612 ]
																							}
, 																							{
																								"key" : 469,
																								"value" : [ 0.557925636007826 ]
																							}
, 																							{
																								"key" : 470,
																								"value" : [ 0.558904109589039 ]
																							}
, 																							{
																								"key" : 471,
																								"value" : [ 0.559882583170252 ]
																							}
, 																							{
																								"key" : 472,
																								"value" : [ 0.560861056751466 ]
																							}
, 																							{
																								"key" : 473,
																								"value" : [ 0.561839530332679 ]
																							}
, 																							{
																								"key" : 474,
																								"value" : [ 0.562818003913892 ]
																							}
, 																							{
																								"key" : 475,
																								"value" : [ 0.563796477495105 ]
																							}
, 																							{
																								"key" : 476,
																								"value" : [ 0.564774951076319 ]
																							}
, 																							{
																								"key" : 477,
																								"value" : [ 0.565753424657532 ]
																							}
, 																							{
																								"key" : 478,
																								"value" : [ 0.566731898238745 ]
																							}
, 																							{
																								"key" : 479,
																								"value" : [ 0.567710371819959 ]
																							}
, 																							{
																								"key" : 480,
																								"value" : [ 0.568688845401172 ]
																							}
, 																							{
																								"key" : 481,
																								"value" : [ 0.569667318982385 ]
																							}
, 																							{
																								"key" : 482,
																								"value" : [ 0.570645792563598 ]
																							}
, 																							{
																								"key" : 483,
																								"value" : [ 0.571624266144812 ]
																							}
, 																							{
																								"key" : 484,
																								"value" : [ 0.572602739726025 ]
																							}
, 																							{
																								"key" : 485,
																								"value" : [ 0.573581213307238 ]
																							}
, 																							{
																								"key" : 486,
																								"value" : [ 0.574559686888451 ]
																							}
, 																							{
																								"key" : 487,
																								"value" : [ 0.575538160469665 ]
																							}
, 																							{
																								"key" : 488,
																								"value" : [ 0.576516634050878 ]
																							}
, 																							{
																								"key" : 489,
																								"value" : [ 0.577495107632091 ]
																							}
, 																							{
																								"key" : 490,
																								"value" : [ 0.578473581213305 ]
																							}
, 																							{
																								"key" : 491,
																								"value" : [ 0.579452054794518 ]
																							}
, 																							{
																								"key" : 492,
																								"value" : [ 0.580430528375731 ]
																							}
, 																							{
																								"key" : 493,
																								"value" : [ 0.581409001956944 ]
																							}
, 																							{
																								"key" : 494,
																								"value" : [ 0.582387475538158 ]
																							}
, 																							{
																								"key" : 495,
																								"value" : [ 0.583365949119371 ]
																							}
, 																							{
																								"key" : 496,
																								"value" : [ 0.584344422700584 ]
																							}
, 																							{
																								"key" : 497,
																								"value" : [ 0.585322896281798 ]
																							}
, 																							{
																								"key" : 498,
																								"value" : [ 0.586301369863011 ]
																							}
, 																							{
																								"key" : 499,
																								"value" : [ 0.587279843444224 ]
																							}
, 																							{
																								"key" : 500,
																								"value" : [ 0.588258317025437 ]
																							}
, 																							{
																								"key" : 501,
																								"value" : [ 0.589236790606651 ]
																							}
, 																							{
																								"key" : 502,
																								"value" : [ 0.590215264187864 ]
																							}
, 																							{
																								"key" : 503,
																								"value" : [ 0.591193737769077 ]
																							}
, 																							{
																								"key" : 504,
																								"value" : [ 0.592172211350291 ]
																							}
, 																							{
																								"key" : 505,
																								"value" : [ 0.593150684931504 ]
																							}
, 																							{
																								"key" : 506,
																								"value" : [ 0.594129158512717 ]
																							}
, 																							{
																								"key" : 507,
																								"value" : [ 0.59510763209393 ]
																							}
, 																							{
																								"key" : 508,
																								"value" : [ 0.596086105675144 ]
																							}
, 																							{
																								"key" : 509,
																								"value" : [ 0.597064579256357 ]
																							}
, 																							{
																								"key" : 510,
																								"value" : [ 0.59804305283757 ]
																							}
, 																							{
																								"key" : 511,
																								"value" : [ 0.599021526418783 ]
																							}
, 																							{
																								"key" : 512,
																								"value" : [ 0.6 ]
																							}
 ]
																					}
,
																					"id" : "obj-38",
																					"maxclass" : "newobj",
																					"numinlets" : 1,
																					"numoutlets" : 4,
																					"outlettype" : [ "", "", "", "" ],
																					"patching_rect" : [ 99.666666666666742, 160.0, 50.5, 22.0 ],
																					"saved_object_attributes" : 																					{
																						"embed" : 1,
																						"precision" : 6
																					}
,
																					"text" : "coll"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"id" : "obj-2",
																					"maxclass" : "newobj",
																					"numinlets" : 1,
																					"numoutlets" : 2,
																					"outlettype" : [ "float", "bang" ],
																					"patching_rect" : [ 61.166666666666742, 253.0, 175.0, 22.0 ],
																					"text" : "buffer~ #0airlevel @samps 512"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"id" : "obj-1",
																					"maxclass" : "newobj",
																					"numinlets" : 3,
																					"numoutlets" : 1,
																					"outlettype" : [ "float" ],
																					"patching_rect" : [ 61.166666666666742, 201.0, 96.0, 22.0 ],
																					"text" : "peek~ #0airlevel"
																				}

																			}
 ],
																		"lines" : [ 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-1", 1 ],
																					"source" : [ "obj-38", 0 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-1", 0 ],
																					"order" : 1,
																					"source" : [ "obj-40", 2 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-38", 0 ],
																					"order" : 0,
																					"source" : [ "obj-40", 2 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-40", 0 ],
																					"source" : [ "obj-48", 0 ]
																				}

																			}
 ]
																	}
,
																	"patching_rect" : [ 189.833332999999982, 232.036352799999975, 73.0, 22.0 ],
																	"text" : "p wavetable"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-47",
																	"maxclass" : "newobj",
																	"numinlets" : 6,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 204.0, 89.509088199999994, 150.0, 22.0 ],
																	"text" : "scale~ 0. 100. 0.002 0.998"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-21",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 124.833333333333314, 184.527264599999967, 98.0, 22.0 ],
																	"text" : "cycle~ #0airlevel"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-348",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 35.0, 232.036352799999975, 108.833333333333314, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-340",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 68.0, 137.018176399999987, 46.0, 22.0 ],
																	"text" : "dbtoa~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-338",
																	"maxclass" : "newobj",
																	"numinlets" : 6,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 68.0, 89.509088199999994, 117.0, 22.0 ],
																	"text" : "scale~ 0. 100. 0. 48."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-334",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patcher" : 																	{
																		"fileversion" : 1,
																		"appversion" : 																		{
																			"major" : 9,
																			"minor" : 1,
																			"revision" : 0,
																			"architecture" : "x64",
																			"modernui" : 1
																		}
,
																		"classnamespace" : "dsp.gen",
																		"rect" : [ 59.0, 104.0, 682.0, 606.0 ],
																		"gridsize" : [ 15.0, 15.0 ],
																		"assistshowspatchername" : 0,
																		"commentary" : "",
																		"showcommentary" : 0,
																		"boxes" : [ 																			{
																				"box" : 																				{
																					"code" : "/*\nWaveshaper :: Gloubi-boulga\nby Laurent de Soras\nhttp://www.musicddk.org/archive.php?classid=4#86\n(see link for cheaper versions)\n\nNotes:\nMultiply input by gain before processing\n\nCode:\nconst double x = input * 0.686306;\nconst double a = 1 + exp (sqrt (fabs (x)) * -0.75);\noutput = (exp (x) - exp (-x * a)) / (exp (x) + exp (-x));\n*/\ngloubiBoulga(xin, drive) {\n\n\tdrive = maximum(drive, 1.);\n\tx = (xin * drive) * 0.686306;\n\ta = 1. + exp(sqrt(abs(x)) * -0.75);\n\ty = (exp(x) - exp(-x * a)) / (exp(x) + exp(-x));\n\n\treturn dcblock(y);\n}\r\n\r\nout1 = gloubiBoulga(in1, in2);\r\n",
																					"fontface" : 0,
																					"fontname" : "<Monospaced>",
																					"fontsize" : 12.0,
																					"id" : "obj-5",
																					"maxclass" : "codebox",
																					"numinlets" : 2,
																					"numoutlets" : 1,
																					"outlettype" : [ "" ],
																					"patching_rect" : [ 53.0, 104.0, 536.0, 412.0 ]
																				}

																			}
, 																			{
																				"box" : 																				{
																					"id" : "obj-1",
																					"maxclass" : "newobj",
																					"numinlets" : 0,
																					"numoutlets" : 1,
																					"outlettype" : [ "" ],
																					"patching_rect" : [ 53.0, 36.0, 28.0, 22.0 ],
																					"text" : "in 1"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"id" : "obj-2",
																					"maxclass" : "newobj",
																					"numinlets" : 0,
																					"numoutlets" : 1,
																					"outlettype" : [ "" ],
																					"patching_rect" : [ 570.0, 46.0, 28.0, 22.0 ],
																					"text" : "in 2"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"id" : "obj-4",
																					"maxclass" : "newobj",
																					"numinlets" : 1,
																					"numoutlets" : 0,
																					"patching_rect" : [ 53.0, 567.0, 35.0, 22.0 ],
																					"text" : "out 1"
																				}

																			}
 ],
																		"lines" : [ 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-5", 0 ],
																					"source" : [ "obj-1", 0 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-5", 1 ],
																					"source" : [ "obj-2", 0 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-4", 0 ],
																					"source" : [ "obj-5", 0 ]
																				}

																			}
 ]
																	}
,
																	"patching_rect" : [ 35.0, 184.527264599999967, 52.0, 22.0 ],
																	"text" : "gen~"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "audio in",
																	"id" : "obj-361",
																	"index" : 1,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 35.0, 34.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "air amount",
																	"id" : "obj-362",
																	"index" : 2,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 203.833333333333314, 34.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "audio out",
																	"id" : "obj-363",
																	"index" : 1,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 35.0, 279.545440999999983, 30.0, 30.0 ]
																}

															}
 ],
														"lines" : [ 															{
																"patchline" : 																{
																	"destination" : [ "obj-348", 1 ],
																	"source" : [ "obj-21", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-348", 0 ],
																	"source" : [ "obj-334", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-340", 0 ],
																	"source" : [ "obj-338", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-334", 1 ],
																	"source" : [ "obj-340", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-363", 0 ],
																	"source" : [ "obj-348", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-334", 0 ],
																	"source" : [ "obj-361", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-338", 0 ],
																	"midpoints" : [ 213.333333333333314, 76.254544100000004, 77.5, 76.254544100000004 ],
																	"order" : 1,
																	"source" : [ "obj-362", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-47", 0 ],
																	"order" : 0,
																	"source" : [ "obj-362", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-21", 1 ],
																	"source" : [ "obj-47", 0 ]
																}

															}
 ],
														"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
													}
,
													"patching_rect" : [ 150.0, 466.0, 53.0, 22.0 ],
													"text" : "p air"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-23",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "multichannelsignal" ],
													"patching_rect" : [ 150.0, 369.0, 66.0, 22.0 ],
													"text" : "mc.*~ 0.15"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-70",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 204.0, 127.0, 139.0, 22.0 ],
													"text" : "random @range -0.8 0.8"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-69",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 354.0, 127.0, 126.0, 22.0 ],
													"text" : "random @range -1. 1."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-68",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 491.0, 127.0, 126.0, 22.0 ],
													"text" : "random @range -1. 1."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-43",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 491.0, 175.0, 85.0, 22.0 ],
													"text" : "prepend curve"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-52",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 354.0, 175.0, 83.0, 22.0 ],
													"text" : "prepend ramp"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-53",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 204.0, 175.0, 89.0, 22.0 ],
													"text" : "prepend intone"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-20",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 46.0, 223.0, 79.0, 22.0 ],
													"text" : "prepend time"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-217",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 46.0, 127.0, 142.0, 22.0 ],
													"text" : "random @range 40. 100."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-231",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 46.0, 175.0, 32.0, 22.0 ],
													"text" : "mtof"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-17",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "signal" ],
													"patching_rect" : [ 150.0, 562.0, 284.0, 22.0 ],
													"text" : "dk.lpg~ @duration 1090 @vcaness 76 @offset 23.6"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-11",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "signal" ],
													"patching_rect" : [ 150.0, 417.0, 84.0, 22.0 ],
													"text" : "mc.unpack~ 2"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-10",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "multichannelsignal" ],
													"patching_rect" : [ 150.0, 320.0, 92.0, 22.0 ],
													"text" : "mc.mixdown~ 2"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-9",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "signal" ],
													"patching_rect" : [ 215.0, 514.0, 284.0, 22.0 ],
													"text" : "dk.lpg~ @duration 1090 @vcaness 76 @offset 23.6"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-8",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 5,
													"outlettype" : [ "signal", "multichannelsignal", "multichannelsignal", "multichannelsignal", "" ],
													"patching_rect" : [ 46.0, 272.0, 434.0, 22.0 ],
													"text" : "dk.justfriends~ @chans 6 @ramptime 0 @parameterfilter formant @upsample 0"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-30",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 798.0, 23.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-31",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 150.0, 611.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-32",
													"index" : 2,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 215.0, 611.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-23", 0 ],
													"source" : [ "obj-10", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-26", 0 ],
													"source" : [ "obj-11", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-364", 0 ],
													"source" : [ "obj-11", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-31", 0 ],
													"source" : [ "obj-17", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-8", 0 ],
													"source" : [ "obj-20", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-231", 0 ],
													"source" : [ "obj-217", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-11", 0 ],
													"source" : [ "obj-23", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-20", 0 ],
													"source" : [ "obj-231", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-9", 0 ],
													"source" : [ "obj-26", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-26", 1 ],
													"midpoints" : [ 658.5, 453.365325927734432, 258.5, 453.365325927734432 ],
													"order" : 0,
													"source" : [ "obj-27", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-364", 1 ],
													"midpoints" : [ 658.5, 453.346221923828182, 193.5, 453.346221923828182 ],
													"order" : 1,
													"source" : [ "obj-27", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-217", 0 ],
													"order" : 4,
													"source" : [ "obj-29", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-27", 0 ],
													"midpoints" : [ 55.5, 113.208333333333329, 658.5, 113.208333333333329 ],
													"order" : 0,
													"source" : [ "obj-29", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-68", 0 ],
													"midpoints" : [ 55.5, 113.208333333333329, 500.5, 113.208333333333329 ],
													"order" : 1,
													"source" : [ "obj-29", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-69", 0 ],
													"midpoints" : [ 55.5, 113.208333333333329, 363.5, 113.208333333333329 ],
													"order" : 2,
													"source" : [ "obj-29", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-70", 0 ],
													"midpoints" : [ 55.5, 113.208333333333329, 213.5, 113.208333333333329 ],
													"order" : 3,
													"source" : [ "obj-29", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-17", 1 ],
													"midpoints" : [ 807.5, 548.980499267578239, 424.5, 548.980499267578239 ],
													"order" : 1,
													"source" : [ "obj-30", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-29", 0 ],
													"midpoints" : [ 807.5, 65.291666666666671, 55.5, 65.291666666666671 ],
													"order" : 2,
													"source" : [ "obj-30", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-9", 1 ],
													"midpoints" : [ 807.5, 496.873514811197936, 489.5, 496.873514811197936 ],
													"order" : 0,
													"source" : [ "obj-30", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-17", 0 ],
													"source" : [ "obj-364", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-8", 0 ],
													"midpoints" : [ 500.5, 258.458333333333314, 55.5, 258.458333333333314 ],
													"source" : [ "obj-43", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-8", 0 ],
													"midpoints" : [ 363.5, 258.458333333333314, 55.5, 258.458333333333314 ],
													"source" : [ "obj-52", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-8", 0 ],
													"midpoints" : [ 213.5, 258.458333333333314, 55.5, 258.458333333333314 ],
													"source" : [ "obj-53", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-43", 0 ],
													"source" : [ "obj-68", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-52", 0 ],
													"source" : [ "obj-69", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-53", 0 ],
													"source" : [ "obj-70", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-10", 0 ],
													"source" : [ "obj-8", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-32", 0 ],
													"source" : [ "obj-9", 0 ]
												}

											}
 ],
										"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
									}
,
									"patching_rect" : [ 658.0, 414.0, 94.0, 22.0 ],
									"text" : "p synthBounces"
								}

							}
, 							{
								"box" : 								{
									"contdata" : 1,
									"id" : "obj-104",
									"maxclass" : "multislider",
									"numinlets" : 1,
									"numoutlets" : 2,
									"orientation" : 0,
									"outlettype" : [ "", "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 56.0, 213.0, 373.0, 81.0 ],
									"setminmax" : [ 0.0, 1.0 ],
									"thickness" : 5
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"bubbleside" : 2,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-30",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 209.0, 162.0, 68.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "create CV"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"bubbleside" : 2,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-42",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 641.0, 162.0, 115.0, 40.0 ],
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
									"id" : "obj-33",
									"linecount" : 3,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 10.0, 66.0, 482.0, 47.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "Depending on the type of gestures you want to capture, you can use either the threshold-based \"onset\" or use changes in direction, for more immediate and drastic gestures."
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-23",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 50.0, 399.0, 37.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "bang"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-5",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 531.0, 471.0, 82.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "direction raw"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-4",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 405.0, 471.0, 93.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "direction onset"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-21",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 322.0, 471.0, 34.0, 21.0 ],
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
									"id" : "obj-11",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 517.0, 369.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-8",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 401.0, 369.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "button",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 56.0, 369.0, 24.0, 24.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-16",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 286.0, 369.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-7",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 5,
									"outlettype" : [ "bang", "signal", "signal", "signal", "signal" ],
									"patching_rect" : [ 56.0, 321.0, 479.5, 22.0 ],
									"text" : "dk.cvonset~"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-28",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 199.0, 471.0, 45.0, 21.0 ],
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
									"id" : "obj-34",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 171.0, 369.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-19",
									"items" : [ "threshold", ",", "direction" ],
									"maxclass" : "umenu",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "int", "", "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 658.0, 215.0, 81.0, 22.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"textcolor" : [ 0.85, 0.85, 0.85, 1.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-18",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"patching_rect" : [ 658.0, 272.0, 29.5, 22.0 ],
									"text" : "+ 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-9",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 658.0, 369.0, 123.0, 22.0 ],
									"text" : "selector~ 2 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-10",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 567.0, 272.0, 63.0, 22.0 ],
									"text" : "lockout $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-15",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 567.0, 202.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_exponent" : 3.0,
											"parameter_initial" : [ 35 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[31]",
											"parameter_mmax" : 1000.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "lockout",
											"parameter_type" : 0,
											"parameter_unitstyle" : 2
										}

									}
,
									"varname" : "live.dial[2]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-22",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 480.0, 272.0, 77.0, 22.0 ],
									"text" : "sensitivity $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-13",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 480.0, 202.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 75 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[32]",
											"parameter_mmax" : 100.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "sensitivity",
											"parameter_type" : 0,
											"parameter_unitstyle" : 5
										}

									}
,
									"varname" : "live.dial[1]"
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpname.js",
									"id" : "obj-47",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.cvonset~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 259.54400634765625, 57.599853515625 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-29",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 688.0, 137.0, 20.0, 20.0 ],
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
									"id" : "obj-45",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 233.0, 137.0, 20.0, 20.0 ],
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
									"destination" : [ "obj-7", 0 ],
									"midpoints" : [ 576.5, 307.5, 65.5, 307.5 ],
									"source" : [ "obj-10", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 0 ],
									"source" : [ "obj-104", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-22", 0 ],
									"source" : [ "obj-13", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-35", 1 ],
									"source" : [ "obj-131", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-35", 0 ],
									"source" : [ "obj-131", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-10", 0 ],
									"source" : [ "obj-15", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-9", 0 ],
									"source" : [ "obj-18", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-18", 0 ],
									"source" : [ "obj-19", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 0 ],
									"midpoints" : [ 489.5, 307.5, 65.5, 307.5 ],
									"source" : [ "obj-22", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-35", 1 ],
									"source" : [ "obj-436", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-35", 0 ],
									"source" : [ "obj-436", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-35", 1 ],
									"order" : 0,
									"source" : [ "obj-52", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-35", 0 ],
									"order" : 1,
									"source" : [ "obj-52", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-11", 0 ],
									"source" : [ "obj-7", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-16", 0 ],
									"source" : [ "obj-7", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-3", 0 ],
									"source" : [ "obj-7", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-34", 0 ],
									"order" : 1,
									"source" : [ "obj-7", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-8", 0 ],
									"order" : 1,
									"source" : [ "obj-7", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-9", 2 ],
									"midpoints" : [ 410.875, 351.72332763671875, 771.5, 351.72332763671875 ],
									"order" : 0,
									"source" : [ "obj-7", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-9", 1 ],
									"midpoints" : [ 180.625, 361.9085693359375, 719.5, 361.9085693359375 ],
									"order" : 0,
									"source" : [ "obj-7", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-131", 0 ],
									"midpoints" : [ 667.5, 402.5, 842.5, 402.5 ],
									"order" : 0,
									"source" : [ "obj-9", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-436", 0 ],
									"order" : 2,
									"source" : [ "obj-9", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-52", 0 ],
									"midpoints" : [ 667.5, 402.5, 782.5, 402.5 ],
									"order" : 1,
									"source" : [ "obj-9", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 44.0, 170.0, 140.0, 22.0 ],
					"text" : "p \"threshold vs direction\""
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
						"rect" : [ 83.0, 113.0, 1085.0, 622.0 ],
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
									"id" : "obj-56",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 450.0, 175.5, 65.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "create CV"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-100",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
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
										"rect" : [ 187.0, 195.0, 879.0, 529.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-18",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 4,
													"outlettype" : [ "", "signal", "", "signal" ],
													"patching_rect" : [ 133.0, 87.0, 103.0, 22.0 ],
													"text" : "dk.probability~ 50"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-1",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 350.0, 272.0, 86.0, 22.0 ],
													"text" : "loadmess stop"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-69",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 586.0, 359.0, 109.0, 33.0 ],
													"text" : "add some random sample cutting"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-67",
													"linecount" : 4,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 626.0, 29.0, 234.0, 60.0 ],
													"text" : "Trigger random vocal sample \"scratches\" with addition vinyl noise/crackles with an additional low probability of \"cutting\" the vocal samples."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-64",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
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
														"rect" : [ 262.0, 171.0, 800.0, 631.0 ],
														"gridsize" : [ 15.0, 15.0 ],
														"assistshowspatchername" : 0,
														"commentary" : "",
														"showcommentary" : 0,
														"boxes" : [ 															{
																"box" : 																{
																	"id" : "obj-6",
																	"linecount" : 5,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 545.0, 36.0, 208.0, 74.0 ],
																	"text" : "Create a variety of vinyl-like noises, crackles, and pops along with envelope-dependent filtering to add more variety and realistic to vocal sample \"scratching\"."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-4",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 66.0, 559.0, 74.0, 20.0 ],
																	"text" : "noise output"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-2",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 368.0, 41.0, 109.0, 20.0 ],
																	"text" : "incoming envelope"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-61",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 484.0, 468.0, 39.0, 22.0 ],
																	"text" : "mtof~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-50",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 484.0, 383.0, 35.0, 22.0 ],
																	"text" : "abs~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-49",
																	"maxclass" : "newobj",
																	"numinlets" : 6,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 484.0, 426.0, 104.0, 22.0 ],
																	"text" : "scale~ 0 1 70 132"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-47",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 33.0, 511.0, 470.0, 22.0 ],
																	"text" : "onepole~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-45",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 2,
																	"outlettype" : [ "bang", "" ],
																	"patching_rect" : [ 84.0, 169.0, 34.0, 22.0 ],
																	"text" : "sel 1"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-42",
																	"linecount" : 2,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 297.0, 546.0, 277.0, 33.0 ],
																	"text" : "lapping and popping sounds inspired by this video:\nhttps://www.youtube.com/watch?v=wt5Srn2C0A4"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-86",
																	"maxclass" : "newobj",
																	"numinlets" : 3,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 304.0, 383.0, 91.0, 22.0 ],
																	"text" : "clip~ -0.95 0.95"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-57",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 33.0, 468.0, 40.0, 22.0 ],
																	"text" : "*~ 0.8"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-16",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 304.0, 426.0, 40.0, 22.0 ],
																	"text" : "*~ 0.1"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-156",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 2,
																	"outlettype" : [ "signal", "signal" ],
																	"patching_rect" : [ 304.0, 340.0, 68.0, 22.0 ],
																	"text" : "cross~ 375"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-124",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 150.0, 383.0, 29.5, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-123",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 150.0, 340.0, 29.5, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-115",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 84.0, 297.0, 46.0, 22.0 ],
																	"text" : "+ 1500"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-114",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 84.0, 254.0, 37.0, 22.0 ],
																	"text" : "* 500"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-113",
																	"maxclass" : "newobj",
																	"numinlets" : 4,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 33.0, 340.0, 96.0, 22.0 ],
																	"text" : "reson~ 1 2000 1"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-28",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 84.0, 211.0, 66.0, 22.0 ],
																	"text" : "random 30"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-29",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 84.0, 126.0, 32.0, 22.0 ],
																	"text" : "> 95"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-101",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 84.0, 83.0, 73.0, 22.0 ],
																	"text" : "random 100"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-31",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "bang" ],
																	"patching_rect" : [ 84.0, 40.0, 113.0, 22.0 ],
																	"text" : "metro 10 @active 1"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-104",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 2,
																	"outlettype" : [ "signal", "bang" ],
																	"patching_rect" : [ 150.0, 297.0, 34.0, 22.0 ],
																	"text" : "line~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-105",
																	"maxclass" : "message",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 150.0, 254.0, 45.0, 22.0 ],
																	"text" : "1, 0 $1"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-106",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 33.0, 426.0, 136.0, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-110",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 33.0, 297.0, 44.0, 22.0 ],
																	"text" : "noise~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-69",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 2,
																	"outlettype" : [ "signal", "signal" ],
																	"patching_rect" : [ 262.0, 297.0, 61.0, 22.0 ],
																	"text" : "cross~ 25"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-68",
																	"maxclass" : "newobj",
																	"numinlets" : 3,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 262.0, 254.0, 78.0, 22.0 ],
																	"text" : "clip~ -0.9 0.9"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-67",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 2,
																	"outlettype" : [ "signal", "signal" ],
																	"patching_rect" : [ 220.0, 211.0, 61.0, 22.0 ],
																	"text" : "cross~ 25"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-66",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 220.0, 169.0, 44.0, 22.0 ],
																	"text" : "*~ 100"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-35",
																	"maxclass" : "newobj",
																	"numinlets" : 4,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 220.0, 126.0, 86.0, 22.0 ],
																	"text" : "reson~ 1. 30 5"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-64",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 220.0, 83.0, 44.0, 22.0 ],
																	"text" : "noise~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-107",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 381.0, 468.0, 63.5, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-109",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 426.0, 426.0, 44.0, 22.0 ],
																	"text" : "noise~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-111",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 381.0, 426.0, 38.0, 22.0 ],
																	"text" : "pink~"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "incoming envelope",
																	"id" : "obj-62",
																	"index" : 1,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 484.0, 36.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "noise output",
																	"id" : "obj-63",
																	"index" : 1,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 33.0, 554.0, 30.0, 30.0 ]
																}

															}
 ],
														"lines" : [ 															{
																"patchline" : 																{
																	"destination" : [ "obj-29", 0 ],
																	"source" : [ "obj-101", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-123", 1 ],
																	"order" : 0,
																	"source" : [ "obj-104", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-123", 0 ],
																	"order" : 1,
																	"source" : [ "obj-104", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-104", 0 ],
																	"source" : [ "obj-105", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-57", 0 ],
																	"source" : [ "obj-106", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-47", 0 ],
																	"midpoints" : [ 390.5, 500.083333333333371, 42.5, 500.083333333333371 ],
																	"source" : [ "obj-107", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-107", 1 ],
																	"source" : [ "obj-109", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-113", 0 ],
																	"source" : [ "obj-110", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-107", 0 ],
																	"source" : [ "obj-111", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-106", 0 ],
																	"source" : [ "obj-113", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-115", 0 ],
																	"source" : [ "obj-114", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-113", 2 ],
																	"source" : [ "obj-115", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-124", 1 ],
																	"order" : 0,
																	"source" : [ "obj-123", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-124", 0 ],
																	"order" : 1,
																	"source" : [ "obj-123", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-106", 1 ],
																	"source" : [ "obj-124", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-86", 0 ],
																	"source" : [ "obj-156", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-47", 0 ],
																	"midpoints" : [ 313.5, 500.666666666666629, 42.5, 500.666666666666629 ],
																	"source" : [ "obj-16", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-105", 0 ],
																	"midpoints" : [ 93.5, 243.083333333333371, 159.5, 243.083333333333371 ],
																	"order" : 0,
																	"source" : [ "obj-28", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-114", 0 ],
																	"order" : 1,
																	"source" : [ "obj-28", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-45", 0 ],
																	"source" : [ "obj-29", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-101", 0 ],
																	"source" : [ "obj-31", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-66", 0 ],
																	"source" : [ "obj-35", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-28", 0 ],
																	"source" : [ "obj-45", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-63", 0 ],
																	"source" : [ "obj-47", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-61", 0 ],
																	"source" : [ "obj-49", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-49", 0 ],
																	"source" : [ "obj-50", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-47", 0 ],
																	"source" : [ "obj-57", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-47", 1 ],
																	"source" : [ "obj-61", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-50", 0 ],
																	"source" : [ "obj-62", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-35", 0 ],
																	"source" : [ "obj-64", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-67", 0 ],
																	"source" : [ "obj-66", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-68", 0 ],
																	"source" : [ "obj-67", 1 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-69", 0 ],
																	"source" : [ "obj-68", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-156", 0 ],
																	"source" : [ "obj-69", 1 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-16", 0 ],
																	"source" : [ "obj-86", 0 ]
																}

															}
 ],
														"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
													}
,
													"patching_rect" : [ 146.0, 272.0, 83.0, 22.0 ],
													"text" : "p recordNoise"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-27",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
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
														"rect" : [ 59.0, 106.0, 446.0, 553.0 ],
														"gridsize" : [ 15.0, 15.0 ],
														"assistshowspatchername" : 0,
														"commentary" : "",
														"showcommentary" : 0,
														"boxes" : [ 															{
																"box" : 																{
																	"id" : "obj-7",
																	"linecount" : 3,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 255.0, 34.0, 132.0, 47.0 ],
																	"text" : "Compression and saturation to \"smash\" the drum sound."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-5",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 67.0, 468.0, 58.0, 20.0 ],
																	"text" : "audio out"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-1",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 70.0, 39.0, 51.0, 20.0 ],
																	"text" : "audio in"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-16",
																	"linecount" : 2,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 100.0, 410.0, 193.0, 33.0 ],
																	"text" : "genexpr function by stkr based on 'TapTubeWarmth' by Tom Szilagyi"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-105",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 35.0, 421.0, 30.0, 22.0 ],
																	"text" : "*~ 2"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-25",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 35.0, 337.0, 40.0, 22.0 ],
																	"text" : "*~ 1.1"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-6",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 139.0, 84.0, 37.0, 22.0 ],
																	"text" : "abs~"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-129",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 68.0, 210.0, 55.0, 22.0 ],
																	"text" : "sig~ -0.5"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-131",
																	"maxclass" : "newobj",
																	"numinlets" : 3,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 139.0, 210.0, 76.0, 22.0 ],
																	"text" : "clip~ 1 1000"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-132",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 68.0, 253.0, 90.609619000000009, 22.0 ],
																	"text" : "pow~ 1"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-17",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 139.0, 168.0, 72.0, 22.0 ],
																	"text" : "/~ 0.177828"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-18",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 35.0, 295.0, 51.5, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-19",
																	"maxclass" : "newobj",
																	"numinlets" : 3,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 139.0, 126.0, 100.0, 22.0 ],
																	"text" : "slide~ 1323 2205"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-140",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 212.0, 337.0, 54.0, 22.0 ],
																	"text" : "sig~ -10"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-139",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 271.0, 337.0, 47.0, 22.0 ],
																	"text" : "sig~ -2"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-137",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 94.0, 337.0, 43.0, 22.0 ],
																	"text" : "sig~ 3"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-99",
																	"maxclass" : "newobj",
																	"numinlets" : 5,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patcher" : 																	{
																		"fileversion" : 1,
																		"appversion" : 																		{
																			"major" : 9,
																			"minor" : 1,
																			"revision" : 0,
																			"architecture" : "x64",
																			"modernui" : 1
																		}
,
																		"classnamespace" : "dsp.gen",
																		"rect" : [ 841.0, 87.0, 707.0, 960.0 ],
																		"gridsize" : [ 15.0, 15.0 ],
																		"assistshowspatchername" : 0,
																		"commentary" : "",
																		"showcommentary" : 0,
																		"boxes" : [ 																			{
																				"box" : 																				{
																					"fontname" : "Arial",
																					"fontsize" : 12.0,
																					"id" : "obj-7",
																					"maxclass" : "newobj",
																					"numinlets" : 0,
																					"numoutlets" : 1,
																					"outlettype" : [ "" ],
																					"patching_rect" : [ 660.59997599999997, 44.0, 30.599997999999999, 22.0 ],
																					"text" : "in 5"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"fontname" : "Arial",
																					"fontsize" : 12.0,
																					"id" : "obj-6",
																					"maxclass" : "newobj",
																					"numinlets" : 0,
																					"numoutlets" : 1,
																					"outlettype" : [ "" ],
																					"patching_rect" : [ 19.400002000000001, 76.0, 30.599997999999999, 22.0 ],
																					"text" : "in 3"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"fontname" : "Arial",
																					"fontsize" : 12.0,
																					"id" : "obj-5",
																					"maxclass" : "newobj",
																					"numinlets" : 0,
																					"numoutlets" : 1,
																					"outlettype" : [ "" ],
																					"patching_rect" : [ 660.59997599999997, 14.0, 30.599997999999999, 22.0 ],
																					"text" : "in 4"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"fontname" : "Arial",
																					"fontsize" : 12.0,
																					"id" : "obj-1",
																					"maxclass" : "newobj",
																					"numinlets" : 0,
																					"numoutlets" : 1,
																					"outlettype" : [ "" ],
																					"patching_rect" : [ 19.400002000000001, 14.0, 30.599997999999999, 22.0 ],
																					"text" : "in 1"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"fontname" : "Arial",
																					"fontsize" : 12.0,
																					"id" : "obj-2",
																					"maxclass" : "newobj",
																					"numinlets" : 0,
																					"numoutlets" : 1,
																					"outlettype" : [ "" ],
																					"patching_rect" : [ 19.400002000000001, 44.0, 30.599997999999999, 22.0 ],
																					"text" : "in 2"
																				}

																			}
, 																			{
																				"box" : 																				{
																					"code" : "/*\n'tape/tube warmth' GenExpr function by stkr, Feb. 2012.\n-------\nbased on 'TapTubeWarmth' LADSPA plugin by Tom Szilagyi, 2004,\nhttp://tap-plugins.sourceforge.net/ladspa/tubewarmth.html\nTom Szilagyi's original text follows the code...\r\n-------\r\n*/\n\t// utility functions:\r\nM(x) {\r\n\tEPS = 0.000000001;\r\n\txgeps = x > EPS;\r\n\txleps = x < -EPS;\r\n\tglps = clip((xgeps + xleps), 0, 1);\r\n\treturn glps ? x : 0.;\r\n}\r\nD(x) {\r\n\tEPS = 0.000000001;\r\n\txgeps = x > EPS;\r\n\txleps = x < -EPS;\r\n\tgeps = xgeps ? sqrt(x) : 0.;\r\n\treturn xleps ? sqrt(-x) : geps;\r\n}\r\n\t// effect:\n// feedbacks:\r\n\tHistory med(0), prevmed(0), prevout(0);\r\n// controls:\r\n\tingain = dbtoa(clip(in2, -48., 48.));\r\n\toutgain = dbtoa(clip(in5, -24., 12.));\n\tdrive = clip(in3, 0.1, 10.);\n\tblend = clip(in4, -10., 10.);\n// variables:\n\trdrive = 12. / drive;\r\n\trdrive2 = rdrive * rdrive;\n\trbdr = rdrive / (10.5 - blend) * 780. / 33.;\r\n\trbdr2 = rbdr * rbdr;\n\tkpa = D(2. * rdrive2 - 1.) + 1.;\n\tkpb = (2. - kpa) / 2.;\n\tap = (rdrive2 - kpa + 1.) / 2.;\n\tkc = kpa / D(2. * D(2. * rdrive2 - 1.) - 2. * rdrive2);\n\tkc2 = kc * kc;\r\n// coefficients:\n\tsrct = (0.1 * samplerate) / (0.1 * samplerate + 1.);\n\tsq = kc2 + 1.;\n\tknb = -1. * rbdr / D(sq);\n\tkna = 2. * kc * rbdr / D(sq);\n\tan = rbdr2 / sq;\n\timr = 2. * knb + D(2. * kna + 4. * an - 1.);\n\tpwrq = 2. / (imr + 1.);\n// perform:\r\n\txin = in1 * ingain;\n\tifmed = xin >= 0.;\r\n\tmed1 = (D(ap + xin * (kpa - xin)) + kpb) * pwrq;\n\tmed2 = (D(an - xin * (kna + xin)) + knb) * pwrq * -1.;\r\n\tmed = ifmed ? med1 : med2;\n\ty = maximum((srct * (med - prevmed + prevout)), -1.);\n// update:\r\n\tprevmed = M(med);\n\tprevout = M(y);\n// output:\r\n\tout1 = dcblock(y * outgain);\n/*\r\n-------\nUsage tips\n\tTube preamps and reel-to-reel tape recorders have been around for a long time.\r\nUntil the end of the seventies, the sound of almost every great recording bears\r\nthe watermarks of these intrinsically nonlinear devices. In the eighties\r\neverything went digital, and the \"harmful\", \"non-perfect\" nonlinearities were\r\ngreatly eliminated from the recording and mix-down process. However, it became\r\nclearly obvious shortly afterwards, that without these nonlinear artifacts\r\nrecordings often sound dull, boring, colourless and thin, just like a piece of\r\nplastic. As a result, efforts have been made to bring the sound of analog\r\nequipment back to the studio -- with the power of Ddk. This plugin offers the\r\nsound of these analog devices, but without the high-frequency roll-off of tube\r\namps and the hiss of reel-to-reel tape machines. With this plugin applied and\r\nproperly adjusted, many types of source materials will sound subtly richer, warmer,\r\nfatter, and closer.\n\tThe Drive slider adjusts the amount of the effect. Values between 2 and 5 are\r\na good starting point for a variety of source materials. Since audio tracks can\r\nvary quite a bit in average and peak levels, experiment with this setting and use\r\nyour ears to get the sound you want. (It's quite easy if you know how real tube\r\namps sound like...) If the drive level is set too high, the signal will most\r\nlikely sound distorted. If it's too low, you may not hear the effect working.\n\tThe Tape--Tube Blend slider controls the colour of the TubeWarmth sound. When\r\nset all the way to the right (+10 or default position), the plugin emulates the\r\nsound of triode tube distortion. The result is asymmetrical, producing mostly\r\nsecond harmonics and some third. When set all the way to the left (-10), the\r\nplugin emulates the sound of analog tape. The result is symmetrical and produces\r\nmostly third harmonics and some second. With high drive settings, moving the blend\r\ncontrol to the left increases the apparent loudness of low-level signals dramatically.\r\nThis is because the zero-attack, zero-release compression effect is increased under\r\nthese conditions. Use the blend control to set the sound of the plugin anywhere\r\nbetween Tape and Tube sound.\n\tIn multitrack production work, using TAP TubeWarmth on selected individual\r\ntracks before the mixdown is generally a smart idea. Applying the plugin to electric\r\nguitars and bass is essential. A smaller amount applied to cymbals can make their\r\nsound substantially richer. Also, don't miss a try on your keyboards and vocals.\r\nStart with Tape--Tube Blend set to +10 for tube emulation, which is the default.\r\nThis generally has a more musical effect than tape emulation, but of course this\r\nwill depend on the source material, taste, and the dictates of your project.\n\tTo warm up a stereo mix during mastering, a Drive setting of 2 or 1 or even\r\nlower may be most appropriate, but this depends on the overall level. Look for an\r\nincrease in the apparent loudness or fattening of the low end, and that warm tube\r\nsound. Too much effect and you'll hear the low end get too loose and/or the top\r\nend get too sizzly.\n\tTAP TubeWarmth does not limit high frequency response. Some tube circuits,\r\nespecially preamps with high gain, will start to roll off before 20 kHz. This is\r\ndue to the plate-to-grid Miller capacitance. The plugin purposefully does not do\r\nthis. If you want to limit highs (which can, in itself, make things sound a little\r\nwarmer) use an equalizer plugin. You could do this before but will probably want\r\nto do it after processing with TubeWarmth.\n-------\r\nNotes\n\tThe Drive setting and the signal level are independent but related. Essentially\r\nthe same results can be obtained by processing a low-level signal with a high drive\r\nsetting as by processing a high-level signal with a low drive setting. The net\r\neffect on the signal will be the same in either case, with the only difference\r\nbeing the level of the resultant signal.\n-------\n*/",
																					"fontface" : 0,
																					"fontname" : "<Monospaced>",
																					"fontsize" : 12.0,
																					"id" : "obj-3",
																					"maxclass" : "codebox",
																					"numinlets" : 5,
																					"numoutlets" : 1,
																					"outlettype" : [ "" ],
																					"patching_rect" : [ 50.0, 14.0, 610.59997599999997, 919.0 ]
																				}

																			}
, 																			{
																				"box" : 																				{
																					"fontname" : "Arial",
																					"fontsize" : 12.0,
																					"id" : "obj-4",
																					"maxclass" : "newobj",
																					"numinlets" : 1,
																					"numoutlets" : 0,
																					"patching_rect" : [ 12.260002, 913.0, 37.739998, 22.0 ],
																					"text" : "out 1"
																				}

																			}
 ],
																		"lines" : [ 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-3", 0 ],
																					"source" : [ "obj-1", 0 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-3", 1 ],
																					"source" : [ "obj-2", 0 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-4", 0 ],
																					"source" : [ "obj-3", 0 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-3", 3 ],
																					"source" : [ "obj-5", 0 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-3", 2 ],
																					"source" : [ "obj-6", 0 ]
																				}

																			}
, 																			{
																				"patchline" : 																				{
																					"destination" : [ "obj-3", 4 ],
																					"source" : [ "obj-7", 0 ]
																				}

																			}
 ],
																		"bgcolor" : [ 0.9, 0.9, 0.9, 1.0 ],
																		"editing_bgcolor" : [ 0.9, 0.9, 0.9, 1.0 ]
																	}
,
																	"patching_rect" : [ 35.0, 379.0, 254.75, 22.0 ],
																	"text" : "gen~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-3",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 153.0, 337.0, 41.0, 22.0 ],
																	"text" : "sig~ 2"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "audio in",
																	"id" : "obj-24",
																	"index" : 1,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 35.0, 34.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "audio out",
																	"id" : "obj-26",
																	"index" : 1,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 35.0, 463.0, 30.0, 30.0 ]
																}

															}
 ],
														"lines" : [ 															{
																"patchline" : 																{
																	"destination" : [ "obj-26", 0 ],
																	"source" : [ "obj-105", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-132", 0 ],
																	"source" : [ "obj-129", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-132", 1 ],
																	"source" : [ "obj-131", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-18", 1 ],
																	"source" : [ "obj-132", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-99", 1 ],
																	"source" : [ "obj-137", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-99", 4 ],
																	"source" : [ "obj-139", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-99", 3 ],
																	"source" : [ "obj-140", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-131", 0 ],
																	"source" : [ "obj-17", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-25", 0 ],
																	"source" : [ "obj-18", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-17", 0 ],
																	"source" : [ "obj-19", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-18", 0 ],
																	"order" : 1,
																	"source" : [ "obj-24", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-6", 0 ],
																	"midpoints" : [ 44.5, 73.549999999999997, 148.5, 73.549999999999997 ],
																	"order" : 0,
																	"source" : [ "obj-24", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-99", 0 ],
																	"source" : [ "obj-25", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-99", 2 ],
																	"source" : [ "obj-3", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-19", 0 ],
																	"source" : [ "obj-6", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-105", 0 ],
																	"source" : [ "obj-99", 0 ]
																}

															}
 ],
														"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
													}
,
													"patching_rect" : [ 42.0, 364.0, 116.0, 22.0 ],
													"text" : "p compressSaturate"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-21",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "", "bang" ],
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
														"rect" : [ 59.0, 106.0, 459.0, 436.0 ],
														"gridsize" : [ 15.0, 15.0 ],
														"assistshowspatchername" : 0,
														"commentary" : "",
														"showcommentary" : 0,
														"boxes" : [ 															{
																"box" : 																{
																	"id" : "obj-11",
																	"linecount" : 3,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 245.0, 34.0, 176.0, 47.0 ],
																	"text" : "Create a random duration and direction curve for \"scratch\" sample playback."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-9",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 264.0, 356.0, 91.0, 20.0 ],
																	"text" : "play back noise"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-22",
																	"linecount" : 2,
																	"maxclass" : "message",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 39.0, 296.0, 127.0, 35.0 ],
																	"text" : "-0.25, $2 $1 -0.75 $2 200 0. 0. 80. 0.5"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-6",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 75.0, 356.0, 113.0, 20.0 ],
																	"text" : "messages for curve"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-3",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 75.0, 39.0, 55.0, 20.0 ],
																	"text" : "trigger in"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-1",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 2,
																	"outlettype" : [ "bang", "bang" ],
																	"patching_rect" : [ 39.0, 84.0, 42.0, 22.0 ],
																	"text" : "edge~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-58",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "float" ],
																	"patching_rect" : [ 161.0, 211.0, 36.0, 22.0 ],
																	"text" : "t -0.5"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-56",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "float" ],
																	"patching_rect" : [ 124.0, 211.0, 32.0, 22.0 ],
																	"text" : "t 0.5"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-53",
																	"maxclass" : "newobj",
																	"numinlets" : 3,
																	"numoutlets" : 3,
																	"outlettype" : [ "bang", "bang", "" ],
																	"patching_rect" : [ 124.0, 169.0, 93.0, 22.0 ],
																	"text" : "sel 0 1"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-47",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 124.0, 127.0, 44.0, 22.0 ],
																	"text" : "decide"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-44",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 39.0, 253.0, 104.0, 22.0 ],
																	"text" : "join 2"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-5",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 39.0, 211.0, 39.0, 22.0 ],
																	"text" : "+ 100"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-7",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 39.0, 169.0, 73.0, 22.0 ],
																	"text" : "random 200"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "trigger in",
																	"id" : "obj-13",
																	"index" : 1,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 39.0, 34.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "messages for curve",
																	"id" : "obj-14",
																	"index" : 1,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 39.0, 351.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "play back noise",
																	"id" : "obj-20",
																	"index" : 2,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 229.0, 351.0, 30.0, 30.0 ]
																}

															}
 ],
														"lines" : [ 															{
																"patchline" : 																{
																	"destination" : [ "obj-20", 0 ],
																	"midpoints" : [ 48.5, 115.14285714285711, 238.5, 115.14285714285711 ],
																	"order" : 0,
																	"source" : [ "obj-1", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-47", 0 ],
																	"midpoints" : [ 48.5, 115.928571428571416, 133.5, 115.928571428571416 ],
																	"order" : 1,
																	"source" : [ "obj-1", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-7", 0 ],
																	"order" : 2,
																	"source" : [ "obj-1", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-1", 0 ],
																	"source" : [ "obj-13", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-14", 0 ],
																	"source" : [ "obj-22", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-22", 0 ],
																	"source" : [ "obj-44", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-53", 0 ],
																	"source" : [ "obj-47", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-44", 0 ],
																	"source" : [ "obj-5", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-56", 0 ],
																	"source" : [ "obj-53", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-58", 0 ],
																	"source" : [ "obj-53", 1 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-44", 1 ],
																	"source" : [ "obj-56", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-44", 1 ],
																	"midpoints" : [ 170.5, 242.785714285714221, 133.5, 242.785714285714221 ],
																	"source" : [ "obj-58", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-5", 0 ],
																	"source" : [ "obj-7", 0 ]
																}

															}
 ],
														"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
													}
,
													"patching_rect" : [ 161.0, 133.0, 145.0, 22.0 ],
													"text" : "p randomValuesForCurve"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-9",
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 170.0, 34.0, 72.0, 20.0 ],
													"text" : "trigger input"
												}

											}
, 											{
												"box" : 												{
													"comment" : "trigger input",
													"id" : "obj-175",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 133.0, 29.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-144",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "stop", "int" ],
													"patching_rect" : [ 233.0, 272.0, 48.0, 22.0 ],
													"text" : "t stop 0"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-135",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "float" ],
													"patching_rect" : [ 287.0, 272.0, 39.0, 22.0 ],
													"text" : "t 0.01"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-102",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 146.0, 318.0, 135.0, 22.0 ],
													"text" : "*~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-84",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 42.0, 87.0, 68.0, 22.0 ],
													"text" : "onepole~ 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-85",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 42.0, 41.0, 50.0, 22.0 ],
													"text" : "rand~ 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-78",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 42.0, 225.0, 138.0, 22.0 ],
													"text" : "+~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-79",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 42.0, 179.0, 40.0, 22.0 ],
													"text" : "*~ 0.5"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-83",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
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
														"rect" : [ 186.0, 87.0, 1036.0, 893.0 ],
														"gridsize" : [ 15.0, 15.0 ],
														"assistshowspatchername" : 0,
														"commentary" : "",
														"showcommentary" : 0,
														"boxes" : [ 															{
																"box" : 																{
																	"id" : "obj-41",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 146.0, 115.0, 70.0, 22.0 ],
																	"text" : "loadmess 1"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-11",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 851.0, 381.0, 149.0, 22.0 ],
																	"text" : "random @range 0. 8.0003"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-9",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 469.0, 290.0, 122.0, 22.0 ],
																	"text" : "random @range 0. 1."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-1",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 193.0, 290.0, 122.0, 22.0 ],
																	"text" : "random @range 0. 1."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-28",
																	"linecount" : 2,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 265.0, 730.0, 151.0, 33.0 ],
																	"text" : "scale wow/flutter by playback speed in general"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-7",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 237.0, 692.0, 37.0, 22.0 ],
																	"text" : "abs~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-29",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 193.0, 735.0, 62.5, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-31",
																	"linecount" : 2,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 77.0, 25.0, 60.0, 33.0 ],
																	"text" : "incoming lfo"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "incoming lfo",
																	"id" : "obj-3",
																	"index" : 1,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 43.0, 26.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-177",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 43.0, 782.0, 169.0, 22.0 ],
																	"text" : "+~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-13",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 3,
																	"outlettype" : [ "", "int", "int" ],
																	"patching_rect" : [ 146.0, 159.0, 50.0, 22.0 ],
																	"text" : "change"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-94",
																	"linecount" : 2,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 533.0, 704.0, 438.0, 33.0 ],
																	"text" : "Some wow/flutter/dropout ideas inspired by Tape Delay patch by Dani Dogenigt:\nhttps://www.youtube.com/watch?v=e9aNNQlxCK4"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-27",
																	"linecount" : 2,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 705.0, 270.0, 40.0, 33.0 ],
																	"text" : "block first"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-26",
																	"linecount" : 2,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 510.0, 463.0, 106.0, 33.0 ],
																	"text" : "change lfo depth between 4-16s"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-24",
																	"linecount" : 3,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 772.0, 502.0, 53.0, 47.0 ],
																	"text" : "random burst timing"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-20",
																	"linecount" : 2,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 887.0, 198.0, 93.0, 33.0 ],
																	"text" : "speed burst between 4-34s"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-18",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 608.0, 205.0, 37.0, 20.0 ],
																	"text" : "reset"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-17",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 107.0, 249.0, 37.0, 20.0 ],
																	"text" : "reset"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-15",
																	"linecount" : 3,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 366.0, 377.0, 89.0, 47.0 ],
																	"text" : "use line~ to create random curve"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-14",
																	"linecount" : 3,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 214.0, 463.0, 80.0, 47.0 ],
																	"text" : "random lfo speed every 2-14s"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-10",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 887.0, 414.0, 107.0, 20.0 ],
																	"text" : "speed burst depth"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-8",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 719.0, 649.0, 147.0, 20.0 ],
																	"text" : "add random speed bursts"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-6",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 493.0, 604.0, 123.0, 20.0 ],
																	"text" : "wow/flutter combined"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-4",
																	"linecount" : 3,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 762.0, 41.0, 189.0, 47.0 ],
																	"text" : "Create wow/flutter effect with random timings and speed, along with random short speed bursts."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-2",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 77.0, 834.0, 81.0, 20.0 ],
																	"text" : "modulated lfo"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-342",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 366.0, 337.0, 41.0, 22.0 ],
																	"text" : "+ 100"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-341",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 366.0, 290.0, 75.0, 22.0 ],
																	"text" : "random 150"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-339",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 3,
																	"outlettype" : [ "int", "int", "int" ],
																	"patching_rect" : [ 647.0, 159.0, 66.0, 22.0 ],
																	"text" : "t i i i"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-304",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 647.0, 248.0, 24.0, 22.0 ],
																	"text" : "t 0"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-305",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 2,
																	"outlettype" : [ "bang", "" ],
																	"patching_rect" : [ 647.0, 204.0, 36.0, 22.0 ],
																	"text" : "sel 0"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-234",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 694.0, 204.0, 29.5, 22.0 ],
																	"text" : "+ 1"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-233",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 732.0, 290.0, 24.0, 22.0 ],
																	"text" : "t 1"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-230",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 2,
																	"outlettype" : [ "", "" ],
																	"patching_rect" : [ 694.0, 248.0, 57.0, 22.0 ],
																	"text" : "gate 2"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-226",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 146.0, 290.0, 24.0, 22.0 ],
																	"text" : "t 0"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-220",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 2,
																	"outlettype" : [ "bang", "" ],
																	"patching_rect" : [ 146.0, 248.0, 36.0, 22.0 ],
																	"text" : "sel 0"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-178",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 193.0, 648.0, 519.5, 22.0 ],
																	"text" : "+~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-166",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 779.0, 290.0, 48.0, 22.0 ],
																	"text" : "+ 4000"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-165",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 779.0, 248.0, 88.0, 22.0 ],
																	"text" : "random 30000"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-162",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 694.0, 603.0, 176.0, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-155",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 694.0, 470.0, 97.5, 22.0 ],
																	"text" : "pack i i"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-153",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 3,
																	"outlettype" : [ "bang", "bang", "bang" ],
																	"patching_rect" : [ 694.0, 337.0, 176.0, 22.0 ],
																	"text" : "t b b b"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-152",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 772.5, 426.0, 34.0, 22.0 ],
																	"text" : "+ 30"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-149",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 2,
																	"outlettype" : [ "signal", "bang" ],
																	"patching_rect" : [ 694.0, 559.0, 36.0, 22.0 ],
																	"text" : "line~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-148",
																	"maxclass" : "message",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 694.0, 515.0, 74.0, 22.0 ],
																	"text" : "0, 1 $1 0 $2"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-145",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 694.0, 426.0, 34.0, 22.0 ],
																	"text" : "+ 10"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-144",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 772.5, 381.0, 68.0, 22.0 ],
																	"text" : "random 50"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-143",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 694.0, 381.0, 68.0, 22.0 ],
																	"text" : "random 60"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-137",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "float" ],
																	"patching_rect" : [ 253.0, 426.0, 51.0, 22.0 ],
																	"text" : "+ 2000."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-138",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "float" ],
																	"patching_rect" : [ 253.0, 381.0, 55.0, 22.0 ],
																	"text" : "* 12000."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-136",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "float" ],
																	"patching_rect" : [ 529.0, 426.0, 51.0, 22.0 ],
																	"text" : "+ 4000."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-135",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "float" ],
																	"patching_rect" : [ 529.0, 381.0, 55.0, 22.0 ],
																	"text" : "* 12000."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-132",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "bang" ],
																	"patching_rect" : [ 779.0, 204.0, 78.0, 22.0 ],
																	"text" : "metro 10000"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-125",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "float" ],
																	"patching_rect" : [ 193.0, 381.0, 35.0, 22.0 ],
																	"text" : "* 0.8"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-108",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 193.0, 603.0, 294.5, 22.0 ],
																	"text" : "*~"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-102",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "signal" ],
																	"patching_rect" : [ 193.0, 426.0, 45.0, 22.0 ],
																	"text" : "cycle~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-97",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "bang" ],
																	"patching_rect" : [ 193.0, 248.0, 78.0, 22.0 ],
																	"text" : "metro 10000"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-88",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "float" ],
																	"patching_rect" : [ 469.0, 470.0, 29.5, 22.0 ],
																	"text" : "f"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-87",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "bang" ],
																	"patching_rect" : [ 343.0, 248.0, 65.0, 22.0 ],
																	"text" : "metro 200"
																}

															}
, 															{
																"box" : 																{
																	"fontname" : "Arial",
																	"fontsize" : 12.0,
																	"id" : "obj-80",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 2,
																	"outlettype" : [ "signal", "bang" ],
																	"patching_rect" : [ 469.0, 559.0, 36.0, 22.0 ],
																	"text" : "line~"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-73",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "bang" ],
																	"patching_rect" : [ 469.0, 248.0, 78.0, 22.0 ],
																	"text" : "metro 10000"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-65",
																	"maxclass" : "message",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 469.0, 515.0, 47.0, 22.0 ],
																	"text" : "$1 500"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "modulated lfo",
																	"id" : "obj-362",
																	"index" : 1,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 43.0, 829.0, 30.0, 30.0 ]
																}

															}
 ],
														"lines" : [ 															{
																"patchline" : 																{
																	"color" : [ 0.0, 1.0, 0.0, 1.0 ],
																	"destination" : [ "obj-125", 0 ],
																	"order" : 1,
																	"source" : [ "obj-1", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 1.0, 1.0 ],
																	"destination" : [ "obj-138", 0 ],
																	"midpoints" : [ 202.5, 369.892882999999983, 262.5, 369.892882999999983 ],
																	"order" : 0,
																	"source" : [ "obj-1", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-108", 0 ],
																	"source" : [ "obj-102", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-178", 0 ],
																	"source" : [ "obj-108", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.501961, 0.0, 1.0, 1.0 ],
																	"destination" : [ "obj-162", 1 ],
																	"source" : [ "obj-11", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 1.0, 0.0, 1.0 ],
																	"destination" : [ "obj-102", 0 ],
																	"source" : [ "obj-125", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-220", 0 ],
																	"order" : 4,
																	"source" : [ "obj-13", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-339", 0 ],
																	"midpoints" : [ 155.5, 191.785735999999986, 636.833312999999976, 191.785735999999986, 636.833312999999976, 148.785735999999986, 656.5, 148.785735999999986 ],
																	"order" : 0,
																	"source" : [ "obj-13", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-73", 0 ],
																	"midpoints" : [ 155.5, 216.976211999999975, 478.5, 216.976211999999975 ],
																	"order" : 1,
																	"source" : [ "obj-13", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-87", 0 ],
																	"midpoints" : [ 155.5, 216.642882999999983, 352.5, 216.642882999999983 ],
																	"order" : 2,
																	"source" : [ "obj-13", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-97", 0 ],
																	"midpoints" : [ 155.5, 216.642882999999983, 202.5, 216.642882999999983 ],
																	"order" : 3,
																	"source" : [ "obj-13", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-165", 0 ],
																	"order" : 0,
																	"source" : [ "obj-132", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-230", 1 ],
																	"midpoints" : [ 788.5, 236.82144199999999, 741.5, 236.82144199999999 ],
																	"order" : 1,
																	"source" : [ "obj-132", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 1.0, 1.0 ],
																	"destination" : [ "obj-136", 0 ],
																	"source" : [ "obj-135", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 1.0, 1.0 ],
																	"destination" : [ "obj-73", 1 ],
																	"midpoints" : [ 538.5, 457.928588999999988, 598.25, 457.928588999999988, 598.25, 237.500014999999991, 537.5, 237.500014999999991 ],
																	"source" : [ "obj-136", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 1.0, 1.0 ],
																	"destination" : [ "obj-97", 1 ],
																	"midpoints" : [ 262.5, 457.928588999999988, 319.75, 457.928588999999988, 319.75, 237.500014999999991, 261.5, 237.500014999999991 ],
																	"source" : [ "obj-137", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 1.0, 1.0 ],
																	"destination" : [ "obj-137", 0 ],
																	"source" : [ "obj-138", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 0.0, 1.0 ],
																	"destination" : [ "obj-145", 0 ],
																	"source" : [ "obj-143", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 0.0, 1.0 ],
																	"destination" : [ "obj-152", 0 ],
																	"source" : [ "obj-144", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 0.0, 1.0 ],
																	"destination" : [ "obj-155", 0 ],
																	"source" : [ "obj-145", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 0.0, 1.0 ],
																	"destination" : [ "obj-149", 0 ],
																	"source" : [ "obj-148", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-162", 0 ],
																	"source" : [ "obj-149", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 0.0, 1.0 ],
																	"destination" : [ "obj-155", 1 ],
																	"source" : [ "obj-152", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-11", 0 ],
																	"source" : [ "obj-153", 2 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-143", 0 ],
																	"source" : [ "obj-153", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-144", 0 ],
																	"source" : [ "obj-153", 1 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 0.0, 1.0 ],
																	"destination" : [ "obj-148", 0 ],
																	"source" : [ "obj-155", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-178", 1 ],
																	"source" : [ "obj-162", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 1.0, 1.0 ],
																	"destination" : [ "obj-166", 0 ],
																	"source" : [ "obj-165", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 1.0, 1.0 ],
																	"destination" : [ "obj-132", 1 ],
																	"midpoints" : [ 788.5, 322.500030999999979, 879.5, 322.500030999999979, 879.5, 193.142882999999983, 847.5, 193.142882999999983 ],
																	"source" : [ "obj-166", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-362", 0 ],
																	"source" : [ "obj-177", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-29", 0 ],
																	"source" : [ "obj-178", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-226", 0 ],
																	"source" : [ "obj-220", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.501961, 1.0 ],
																	"destination" : [ "obj-102", 1 ],
																	"midpoints" : [ 155.5, 412.714294999999993, 228.5, 412.714294999999993 ],
																	"order" : 1,
																	"source" : [ "obj-226", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.501961, 1.0 ],
																	"destination" : [ "obj-102", 0 ],
																	"midpoints" : [ 155.5, 418.714294999999993, 202.5, 418.714294999999993 ],
																	"order" : 2,
																	"source" : [ "obj-226", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.501961, 1.0 ],
																	"destination" : [ "obj-80", 0 ],
																	"midpoints" : [ 155.5, 547.464355999999952, 478.5, 547.464355999999952 ],
																	"order" : 0,
																	"source" : [ "obj-226", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-153", 0 ],
																	"source" : [ "obj-230", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.501961, 0.25098, 0.0, 1.0 ],
																	"destination" : [ "obj-233", 0 ],
																	"source" : [ "obj-230", 1 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.501961, 0.25098, 0.0, 1.0 ],
																	"destination" : [ "obj-230", 0 ],
																	"midpoints" : [ 741.5, 322.500030999999979, 682.75, 322.500030999999979, 682.75, 237.500014999999991, 703.5, 237.500014999999991 ],
																	"source" : [ "obj-233", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.501961, 0.25098, 0.0, 1.0 ],
																	"destination" : [ "obj-230", 0 ],
																	"source" : [ "obj-234", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-177", 1 ],
																	"source" : [ "obj-29", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 1.0, 1.0, 0.0, 1.0 ],
																	"destination" : [ "obj-177", 0 ],
																	"order" : 1,
																	"source" : [ "obj-3", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 1.0, 1.0, 0.0, 1.0 ],
																	"destination" : [ "obj-7", 0 ],
																	"midpoints" : [ 52.5, 677.69482400000004, 246.5, 677.69482400000004 ],
																	"order" : 0,
																	"source" : [ "obj-3", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.501961, 1.0 ],
																	"destination" : [ "obj-149", 0 ],
																	"midpoints" : [ 656.5, 547.464355999999952, 703.5, 547.464355999999952 ],
																	"source" : [ "obj-304", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-304", 0 ],
																	"source" : [ "obj-305", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 1.0, 1.0 ],
																	"destination" : [ "obj-132", 0 ],
																	"midpoints" : [ 680.0, 192.464309999999983, 788.5, 192.464309999999983 ],
																	"source" : [ "obj-339", 1 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.501961, 0.25098, 0.0, 1.0 ],
																	"destination" : [ "obj-234", 0 ],
																	"source" : [ "obj-339", 2 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.501961, 1.0 ],
																	"destination" : [ "obj-305", 0 ],
																	"source" : [ "obj-339", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 1.0, 1.0 ],
																	"destination" : [ "obj-342", 0 ],
																	"source" : [ "obj-341", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 1.0, 1.0 ],
																	"destination" : [ "obj-87", 1 ],
																	"midpoints" : [ 375.5, 369.214324999999974, 453.0, 369.214324999999974, 453.0, 237.500014999999991, 398.5, 237.500014999999991 ],
																	"source" : [ "obj-342", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-13", 0 ],
																	"source" : [ "obj-41", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 0.0, 1.0 ],
																	"destination" : [ "obj-80", 0 ],
																	"source" : [ "obj-65", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-29", 1 ],
																	"source" : [ "obj-7", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-9", 0 ],
																	"source" : [ "obj-73", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-108", 1 ],
																	"source" : [ "obj-80", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-341", 0 ],
																	"midpoints" : [ 352.5, 280.0, 375.5, 280.0 ],
																	"order" : 1,
																	"source" : [ "obj-87", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-88", 0 ],
																	"midpoints" : [ 352.5, 452.107177999999976, 478.5, 452.107177999999976 ],
																	"order" : 0,
																	"source" : [ "obj-87", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 0.0, 1.0 ],
																	"destination" : [ "obj-65", 0 ],
																	"source" : [ "obj-88", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 1.0, 1.0 ],
																	"destination" : [ "obj-135", 0 ],
																	"midpoints" : [ 478.5, 369.892882999999983, 538.5, 369.892882999999983 ],
																	"order" : 0,
																	"source" : [ "obj-9", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.501961, 0.0, 1.0 ],
																	"destination" : [ "obj-88", 0 ],
																	"order" : 1,
																	"source" : [ "obj-9", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"destination" : [ "obj-1", 0 ],
																	"source" : [ "obj-97", 0 ]
																}

															}
 ],
														"styles" : [ 															{
																"name" : "AudioStatus_Menu",
																"default" : 																{
																	"bgfillcolor" : 																	{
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
, 															{
																"name" : "Audiomix",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "DP.M4L",
																"default" : 																{
																	"bgcolor" : [ 0.4, 0.4, 0.4, 1.0 ],
																	"color" : [ 0.960784, 0.827451, 0.156863, 1.0 ],
																	"selectioncolor" : [ 0.960784, 0.827451, 0.156863, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "DP.M4L-New",
																"default" : 																{
																	"bgcolor" : [ 1.0, 1.0, 1.0, 0.15 ],
																	"color" : [ 0.960784, 0.827451, 0.156863, 1.0 ],
																	"textcolor_inverse" : [ 1.0, 1.0, 1.0, 0.15 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "DP.M4L.Test1",
																"default" : 																{
																	"bgcolor" : [ 1.0, 1.0, 1.0, 0.15 ],
																	"color" : [ 0.345098, 0.513725, 0.572549, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Daan_small10",
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Default M4L",
																"default" : 																{
																	"fontname" : [ "Arial Bold" ],
																	"fontsize" : [ 11.0 ],
																	"patchlinecolor" : [ 0.290196, 0.309804, 0.301961, 0.85 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Default M4L Poletti",
																"default" : 																{
																	"fontname" : [ "Arial Bold" ],
																	"fontsize" : [ 10.0 ],
																	"patchlinecolor" : [ 0.290196, 0.309804, 0.301961, 0.85 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Default M4L-1",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}
,
																	"fontface" : [ 1 ],
																	"fontname" : [ "Arial" ],
																	"fontsize" : [ 11.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Default Max7 Poletti",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Luca",
																"default" : 																{
																	"accentcolor" : [ 0.32549, 0.345098, 0.372549, 1.0 ],
																	"bgcolor" : [ 0.904179, 0.895477, 0.842975, 0.56 ],
																	"bgfillcolor" : 																	{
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
, 															{
																"name" : "M4L 10 Bold",
																"default" : 																{
																	"fontface" : [ 1 ],
																	"fontsize" : [ 10.0 ],
																	"patchlinecolor" : [ 0.0, 0.0, 0.0, 0.25 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "M4L10",
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Matt",
																"default" : 																{
																	"fontface" : [ 1 ],
																	"fontsize" : [ 10.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular",
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-1",
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-1-1",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-1-1-1",
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-1-1-1-1",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-1-1-2",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-1-2",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-1-3",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-1-4",
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-2",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-2-1",
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-2-2",
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-3",
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-1-4",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-2",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-3",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-4",
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-4-1",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-4-2",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-5",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.376471, 0.384314, 0.4, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max 12 Regular-6",
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Max For Live",
																"default" : 																{
																	"patchlinecolor" : [ 0.239216, 0.254902, 0.278431, 0.631373 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "PAt_style0",
																"default" : 																{
																	"accentcolor" : [ 0.65098, 0.666667, 0.662745, 1.0 ],
																	"bgcolor" : [ 0.901961, 0.901961, 0.901961, 1.0 ],
																	"bgfillcolor" : 																	{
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
, 															{
																"name" : "WTF",
																"default" : 																{
																	"accentcolor" : [ 0.50764, 0.065317, 0.112129, 1.0 ],
																	"bgcolor" : [ 0.163647, 0.174699, 0.17409, 1.0 ],
																	"bgfillcolor" : 																	{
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
, 															{
																"name" : "Yrtsy1",
																"default" : 																{
																	"accentcolor" : [ 0.514471, 0.520931, 0.124564, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "Yrtsy1.1",
																"default" : 																{
																	"bgfillcolor" : 																	{
																		"angle" : 270.0,
																		"autogradient" : 0.0,
																		"color" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"color1" : [ 0.514471, 0.520931, 0.124564, 1.0 ],
																		"color2" : [ 0.290196, 0.309804, 0.301961, 1.0 ],
																		"proportion" : 0.39,
																		"type" : "gradient"
																	}

																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classic",
																"default" : 																{
																	"accentcolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ],
																	"bgcolor" : [ 0.83978, 0.839941, 0.839753, 1.0 ],
																	"bgfillcolor" : 																	{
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
, 															{
																"name" : "classicButton",
																"default" : 																{
																	"color" : [ 1.0, 0.890196, 0.090196, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicDial",
																"default" : 																{
																	"color" : [ 1.0, 0.890196, 0.090196, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicGain~",
																"default" : 																{
																	"color" : [ 0.380392, 0.380392, 0.380392, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicGswitch",
																"default" : 																{
																	"accentcolor" : [ 1.0, 1.0, 1.0, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicGswitch2",
																"default" : 																{
																	"accentcolor" : [ 1.0, 1.0, 1.0, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicKslider",
																"default" : 																{
																	"bgcolor" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"color" : [ 1.0, 1.0, 1.0, 1.0 ],
																	"elementcolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ],
																	"selectioncolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicLed",
																"default" : 																{
																	"color" : [ 1.0, 0.0, 0.0, 1.0 ],
																	"elementcolor" : [ 0.6, 0.0, 0.0, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicMatrixctrl",
																"default" : 																{
																	"color" : [ 1.0, 0.0, 0.0, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicMeter~",
																"default" : 																{
																	"bgcolor" : [ 0.380392, 0.380392, 0.380392, 1.0 ],
																	"elementcolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicNodes",
																"default" : 																{
																	"color" : [ 0.839216, 0.839216, 0.839216, 1.0 ],
																	"elementcolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ],
																	"fontsize" : [ 9.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicNslider",
																"default" : 																{
																	"color" : [ 0.0, 0.0, 0.0, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicNumber",
																"default" : 																{
																	"selectioncolor" : [ 1.0, 0.890196, 0.0, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicPictslider",
																"default" : 																{
																	"elementcolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicPreset",
																"default" : 																{
																	"color" : [ 1.0, 0.890196, 0.090196, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicScope~",
																"default" : 																{
																	"bgcolor" : [ 0.498039, 0.498039, 0.498039, 1.0 ],
																	"color" : [ 0.462745, 0.933333, 0.0, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicTab",
																"default" : 																{
																	"color" : [ 0.498039, 0.498039, 0.498039, 1.0 ],
																	"elementcolor" : [ 0.839216, 0.839216, 0.839216, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicTextbutton",
																"default" : 																{
																	"accentcolor" : [ 0.0, 0.0, 0.0, 1.0 ],
																	"color" : [ 1.0, 1.0, 1.0, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicToggle",
																"default" : 																{
																	"color" : [ 0.380392, 0.380392, 0.380392, 1.0 ],
																	"elementcolor" : [ 0.376471, 0.384314, 0.4, 0.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicUmenu",
																"default" : 																{
																	"color" : [ 1.0, 1.0, 1.0, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "classicWaveform~",
																"default" : 																{
																	"color" : [ 0.380392, 0.380392, 0.380392, 1.0 ],
																	"selectioncolor" : [ 0.498039, 0.498039, 0.498039, 0.5 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "dark-night-patch",
																"default" : 																{
																	"accentcolor" : [ 0.952941, 0.564706, 0.098039, 1.0 ],
																	"bgfillcolor" : 																	{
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
, 															{
																"name" : "jpatcher001",
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "jpatcher002",
																"default" : 																{
																	"bgfillcolor" : 																	{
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
, 															{
																"name" : "jpink",
																"default" : 																{
																	"accentcolor" : [ 0.619608, 0.0, 0.360784, 1.0 ],
																	"bgcolor" : [ 0.862745, 0.870588, 0.878431, 1.0 ],
																	"bgfillcolor" : 																	{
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
, 															{
																"name" : "ksliderWhite",
																"default" : 																{
																	"color" : [ 1.0, 1.0, 1.0, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "lightbutton",
																"default" : 																{
																	"bgcolor" : [ 0.309495, 0.299387, 0.299789, 1.0 ],
																	"elementcolor" : [ 0.654902, 0.572549, 0.376471, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "max6box",
																"default" : 																{
																	"accentcolor" : [ 0.8, 0.839216, 0.709804, 1.0 ],
																	"bgcolor" : [ 1.0, 1.0, 1.0, 0.5 ],
																	"textcolor_inverse" : [ 0.0, 0.0, 0.0, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "max6inlet",
																"default" : 																{
																	"color" : [ 0.423529, 0.372549, 0.27451, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "max6message",
																"default" : 																{
																	"bgfillcolor" : 																	{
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
, 															{
																"name" : "max6outlet",
																"default" : 																{
																	"color" : [ 0.0, 0.454902, 0.498039, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "newobjBlue-1",
																"default" : 																{
																	"accentcolor" : [ 0.317647, 0.654902, 0.976471, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "newobjBrown-1",
																"default" : 																{
																	"accentcolor" : [ 0.654902, 0.572549, 0.376471, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "newobjCyan-1",
																"default" : 																{
																	"accentcolor" : [ 0.029546, 0.773327, 0.821113, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "newobjGreen-1",
																"default" : 																{
																	"accentcolor" : [ 0.0, 0.533333, 0.168627, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "newobjMagenta-1",
																"default" : 																{
																	"accentcolor" : [ 0.840663, 0.060168, 0.769195, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "newobjRed-1",
																"default" : 																{
																	"accentcolor" : [ 0.784314, 0.145098, 0.023529, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "newobjYellow-1",
																"default" : 																{
																	"accentcolor" : [ 0.82517, 0.78181, 0.059545, 1.0 ],
																	"fontsize" : [ 12.059008 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "newobjYellow-2",
																"default" : 																{
																	"accentcolor" : [ 0.82517, 0.78181, 0.059545, 1.0 ],
																	"fontsize" : [ 12.059008 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "numberGold-1",
																"default" : 																{
																	"accentcolor" : [ 0.764706, 0.592157, 0.101961, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "purple",
																"default" : 																{
																	"bgcolor" : [ 0.304029, 0.250694, 0.285628, 1.0 ],
																	"textcolor_inverse" : [ 0.701961, 0.415686, 0.886275, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "receives",
																"default" : 																{
																	"accentcolor" : [ 0.870588, 0.415686, 0.062745, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "rsliderGold",
																"default" : 																{
																	"bgcolor" : [ 0.764706, 0.592157, 0.101961, 1.0 ],
																	"color" : [ 0.646639, 0.821777, 0.854593, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "sends",
																"default" : 																{
																	"accentcolor" : [ 0.0, 0.533333, 0.168627, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "sliderGold-1",
																"default" : 																{
																	"accentcolor" : [ 0.764706, 0.592157, 0.101961, 1.0 ],
																	"color" : [ 0.907107, 0.934609, 0.842715, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "stb001",
																"default" : 																{
																	"fontface" : [ 1 ],
																	"fontname" : [ "Arial Bold" ],
																	"fontsize" : [ 10.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "tap",
																"default" : 																{
																	"fontname" : [ "Lato Light" ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "tastefulltoggle",
																"default" : 																{
																	"bgcolor" : [ 0.185512, 0.263736, 0.260626, 1.0 ],
																	"color" : [ 0.941176, 0.690196, 0.196078, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "tastefultoggle",
																"default" : 																{
																	"bgcolor" : [ 0.287863, 0.333333, 0.329398, 1.0 ],
																	"color" : [ 0.941176, 0.690196, 0.196078, 1.0 ],
																	"elementcolor" : [ 0.654902, 0.572549, 0.376471, 1.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "test",
																"default" : 																{
																	"fontface" : [ 1 ],
																	"fontsize" : [ 10.0 ]
																}
,
																"parentstyle" : "",
																"multi" : 0
															}
, 															{
																"name" : "whitey",
																"default" : 																{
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
,
													"patching_rect" : [ 42.0, 133.0, 104.0, 22.0 ],
													"text" : "p tapeWowFlutter"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-12",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 328.0, 179.0, 189.0, 22.0 ],
													"text" : "random @range 0. 37168.707483"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-23",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "bang" ],
													"patching_rect" : [ 161.0, 179.0, 91.0, 22.0 ],
													"text" : "curve~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-30",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "signal" ],
													"patching_rect" : [ 42.0, 318.0, 90.0, 22.0 ],
													"text" : "groove~ vocals"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-143",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 4,
													"outlettype" : [ "", "signal", "", "signal" ],
													"patching_rect" : [ 494.0, 142.0, 103.0, 22.0 ],
													"text" : "dk.probability~ 10"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-112",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "bang" ],
													"patching_rect" : [ 522.0, 233.0, 42.0, 22.0 ],
													"text" : "edge~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "signal" ],
													"patching_rect" : [ 522.0, 187.0, 324.0, 22.0 ],
													"text" : "dk.triggerbounce~ @duration 600 @bounces 4 @curve -70"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-98",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 522.0, 272.0, 142.0, 22.0 ],
													"text" : "random @range 50. 100."
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-96",
													"maxclass" : "message",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 522.0, 318.0, 156.0, 22.0 ],
													"text" : "1, 0 2 0.75 0 $1 0. 1 2 -0.75"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-97",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 2,
													"outlettype" : [ "signal", "bang" ],
													"patching_rect" : [ 522.0, 364.0, 55.0, 22.0 ],
													"text" : "curve~ 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-95",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 42.0, 410.0, 499.0, 22.0 ],
													"text" : "*~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-65",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "float", "bang" ],
													"patching_rect" : [ 174.0, 364.0, 251.0, 22.0 ],
													"text" : "buffer~ vocals Ferreira-PercussiveVocals.wav"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-43",
													"local" : 1,
													"maxclass" : "ezdac~",
													"numinlets" : 2,
													"numoutlets" : 0,
													"patching_rect" : [ 42.0, 456.0, 45.0, 45.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-30", 0 ],
													"midpoints" : [ 359.5, 305.5, 51.5, 305.5 ],
													"source" : [ "obj-1", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-27", 0 ],
													"midpoints" : [ 155.5, 351.454545454545439, 51.5, 351.454545454545439 ],
													"source" : [ "obj-102", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-98", 0 ],
													"source" : [ "obj-112", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-30", 0 ],
													"midpoints" : [ 337.5, 305.045454545454447, 51.5, 305.045454545454447 ],
													"source" : [ "obj-12", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-102", 1 ],
													"midpoints" : [ 296.5, 311.5, 271.5, 311.5 ],
													"source" : [ "obj-135", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-2", 0 ],
													"source" : [ "obj-143", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-102", 1 ],
													"source" : [ "obj-144", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-30", 0 ],
													"midpoints" : [ 242.5, 305.318181818181756, 51.5, 305.318181818181756 ],
													"source" : [ "obj-144", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-18", 0 ],
													"source" : [ "obj-175", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-143", 0 ],
													"midpoints" : [ 170.5, 119.061681574041046, 503.5, 119.061681574041046 ],
													"order" : 0,
													"source" : [ "obj-18", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-21", 0 ],
													"order" : 1,
													"source" : [ "obj-18", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-112", 0 ],
													"source" : [ "obj-2", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 0 ],
													"midpoints" : [ 296.5, 167.0, 337.5, 167.0 ],
													"order" : 0,
													"source" : [ "obj-21", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-135", 0 ],
													"order" : 1,
													"source" : [ "obj-21", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-23", 0 ],
													"source" : [ "obj-21", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-144", 0 ],
													"source" : [ "obj-23", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-78", 1 ],
													"source" : [ "obj-23", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-95", 0 ],
													"source" : [ "obj-27", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-27", 0 ],
													"source" : [ "obj-30", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-102", 0 ],
													"source" : [ "obj-64", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-30", 0 ],
													"order" : 1,
													"source" : [ "obj-78", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-64", 0 ],
													"midpoints" : [ 51.5, 259.0, 155.5, 259.0 ],
													"order" : 0,
													"source" : [ "obj-78", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-78", 0 ],
													"source" : [ "obj-79", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-79", 0 ],
													"source" : [ "obj-83", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-83", 0 ],
													"source" : [ "obj-84", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-84", 0 ],
													"source" : [ "obj-85", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-43", 1 ],
													"order" : 0,
													"source" : [ "obj-95", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-43", 0 ],
													"order" : 1,
													"source" : [ "obj-95", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-97", 0 ],
													"source" : [ "obj-96", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-95", 1 ],
													"source" : [ "obj-97", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-96", 0 ],
													"source" : [ "obj-98", 0 ]
												}

											}
 ],
										"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
									}
,
									"patching_rect" : [ 111.0, 310.0, 57.0, 22.0 ],
									"text" : "p scratch"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-108",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 121.0, 417.0, 45.0, 21.0 ],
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
									"id" : "obj-102",
									"maxclass" : "newobj",
									"numinlets" : 2,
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
										"rect" : [ 59.0, 106.0, 448.0, 434.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-72",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 229.0, 317.142857142857224, 115.0, 22.0 ],
													"text" : "random @range 3 5"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-71",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 104.0, 317.142857142857224, 115.0, 22.0 ],
													"text" : "random @range 1 3"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-70",
													"maxclass" : "newobj",
													"numinlets" : 3,
													"numoutlets" : 3,
													"outlettype" : [ "bang", "bang", "" ],
													"patching_rect" : [ 104.0, 272.285714285714334, 269.0, 22.0 ],
													"text" : "sel -1 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-83",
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
														"rect" : [ 226.0, 146.0, 448.0, 240.0 ],
														"gridsize" : [ 15.0, 15.0 ],
														"assistshowspatchername" : 0,
														"commentary" : "",
														"showcommentary" : 0,
														"boxes" : [ 															{
																"box" : 																{
																	"id" : "obj-2",
																	"linecount" : 3,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 218.0, 33.0, 190.0, 47.0 ],
																	"text" : "Ensures that snapshot~ takes the last sample of the vector to avoid timing issues."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-79",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "" ],
																	"patching_rect" : [ 103.0, 122.714614868164062, 85.0, 22.0 ],
																	"text" : "prepend offset"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-80",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 103.0, 77.857307434082031, 29.5, 22.0 ],
																	"text" : "- 1"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-81",
																	"maxclass" : "newobj",
																	"numinlets" : 2,
																	"numoutlets" : 2,
																	"outlettype" : [ "", "int" ],
																	"patching_rect" : [ 35.0, 33.0, 87.0, 22.0 ],
																	"text" : "adstatus sigvs"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "",
																	"id" : "obj-3",
																	"index" : 1,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 103.0, 167.571914672851562, 30.0, 30.0 ]
																}

															}
 ],
														"lines" : [ 															{
																"patchline" : 																{
																	"destination" : [ "obj-3", 0 ],
																	"source" : [ "obj-79", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-79", 0 ],
																	"source" : [ "obj-80", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-80", 0 ],
																	"source" : [ "obj-81", 1 ]
																}

															}
 ],
														"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
													}
,
													"patching_rect" : [ 149.0, 182.571428571428584, 48.0, 22.0 ],
													"text" : "p offset"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-63",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "bang", "bang" ],
													"patching_rect" : [ 50.0, 137.714285714285722, 42.0, 22.0 ],
													"text" : "edge~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-62",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "float" ],
													"patching_rect" : [ 104.0, 227.428571428571445, 64.0, 22.0 ],
													"text" : "snapshot~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-43",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 104.0, 142.0, 166.0, 22.0 ],
													"text" : "sah~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-105",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 104.0, 92.857142857142861, 129.0, 22.0 ],
													"text" : "gen~ @expr in1 * 2 - 1"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-99",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 50.0, 40.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-100",
													"index" : 2,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 104.0, 40.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-101",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 104.0, 362.000000000000114, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-105", 0 ],
													"source" : [ "obj-100", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-43", 0 ],
													"source" : [ "obj-105", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-62", 0 ],
													"source" : [ "obj-43", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-70", 0 ],
													"source" : [ "obj-62", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-62", 0 ],
													"source" : [ "obj-63", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-71", 0 ],
													"source" : [ "obj-70", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-72", 0 ],
													"source" : [ "obj-70", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-101", 0 ],
													"source" : [ "obj-71", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-101", 0 ],
													"midpoints" : [ 238.5, 350.571428571428669, 113.5, 350.571428571428669 ],
													"source" : [ "obj-72", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-62", 1 ],
													"source" : [ "obj-83", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-43", 1 ],
													"midpoints" : [ 59.5, 126.6171875, 260.5, 126.6171875 ],
													"order" : 0,
													"source" : [ "obj-99", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-63", 0 ],
													"order" : 1,
													"source" : [ "obj-99", 0 ]
												}

											}
 ],
										"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
									}
,
									"patching_rect" : [ 182.0, 310.0, 93.0, 22.0 ],
									"text" : "p kickAndSnare"
								}

							}
, 							{
								"box" : 								{
									"arrows" : 1,
									"id" : "obj-98",
									"justification" : 1,
									"maxclass" : "live.line",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 196.0, 243.0, 39.0, 8.0 ]
								}

							}
, 							{
								"box" : 								{
									"arrows" : 2,
									"id" : "obj-95",
									"justification" : 1,
									"maxclass" : "live.line",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 272.0, 243.0, 39.0, 8.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-97",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 237.0, 237.0, 33.0, 20.0 ],
									"text" : "Hats"
								}

							}
, 							{
								"box" : 								{
									"arrows" : 1,
									"id" : "obj-85",
									"justification" : 1,
									"maxclass" : "live.line",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 71.0, 140.0, 71.0, 8.0 ]
								}

							}
, 							{
								"box" : 								{
									"arrows" : 2,
									"id" : "obj-86",
									"justification" : 1,
									"maxclass" : "live.line",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 365.0, 140.0, 71.0, 8.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-87",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 301.0, 134.0, 62.0, 20.0 ],
									"text" : "Snare",
									"textjustification" : 2
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-88",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 144.0, 134.0, 48.0, 20.0 ],
									"text" : "Kick"
								}

							}
, 							{
								"box" : 								{
									"hidden" : 1,
									"id" : "obj-79",
									"maxclass" : "newobj",
									"numinlets" : 0,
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
										"rect" : [ 59.0, 106.0, 288.0, 227.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-1",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 32.0, 31.0, 169.0, 22.0 ],
													"text" : "loadmess 0006-AmenHat.wav"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-89",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 32.0, 119.0, 80.0, 22.0 ],
													"text" : "prepend read"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-91",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 66.0, 75.0, 169.0, 22.0 ],
													"text" : "loadmess 0005-AmenHat.wav"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-14",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 32.0, 163.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-89", 0 ],
													"source" : [ "obj-1", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-14", 0 ],
													"source" : [ "obj-89", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-89", 0 ],
													"source" : [ "obj-91", 0 ]
												}

											}
 ],
										"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
									}
,
									"patching_rect" : [ 559.0, 310.0, 88.0, 22.0 ],
									"text" : "p loadSamples"
								}

							}
, 							{
								"box" : 								{
									"hidden" : 1,
									"id" : "obj-19",
									"maxclass" : "newobj",
									"numinlets" : 0,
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
										"rect" : [ 59.0, 106.0, 275.0, 300.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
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
, 											{
												"box" : 												{
													"id" : "obj-89",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 62.0, 182.195044099999933, 110.0, 22.0 ],
													"text" : "prepend readfolder"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-91",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 41.0, 41.0, 173.0, 22.0 ],
													"text" : "loadmess 0001-AmenKick.wav"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-93",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 41.0, 88.065014699999978, 77.0, 22.0 ],
													"text" : "absolutepath"
												}

											}
, 											{
												"box" : 												{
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
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-89", 0 ],
													"source" : [ "obj-88", 2 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-14", 0 ],
													"source" : [ "obj-89", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-93", 0 ],
													"source" : [ "obj-91", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-88", 0 ],
													"source" : [ "obj-93", 0 ]
												}

											}
 ],
										"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
									}
,
									"patching_rect" : [ 432.0, 310.0, 88.0, 22.0 ],
									"text" : "p loadSamples"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-30",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 182.0, 549.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"args" : [ "@speed", 75, "@gain", 200 ],
									"bgmode" : 0,
									"border" : 0,
									"clickthrough" : 0,
									"enablehscroll" : 0,
									"enablevscroll" : 0,
									"id" : "obj-32",
									"lockeddragscroll" : 0,
									"lockedsize" : 0,
									"maxclass" : "bpatcher",
									"name" : "dk.sampler~.maxpat",
									"numinlets" : 1,
									"numoutlets" : 2,
									"offset" : [ 0.0, 0.0 ],
									"outlettype" : [ "signal", "signal" ],
									"patching_rect" : [ 182.0, 355.0, 322.0, 169.0 ],
									"viewvisibility" : 1
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-116",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 524.0, 549.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"args" : [ "@gain", 40 ],
									"bgmode" : 0,
									"border" : 0,
									"clickthrough" : 0,
									"enablehscroll" : 0,
									"enablevscroll" : 0,
									"id" : "obj-67",
									"lockeddragscroll" : 0,
									"lockedsize" : 0,
									"maxclass" : "bpatcher",
									"name" : "dk.sampler~.maxpat",
									"numinlets" : 1,
									"numoutlets" : 2,
									"offset" : [ 0.0, 0.0 ],
									"outlettype" : [ "signal", "signal" ],
									"patching_rect" : [ 524.0, 355.0, 322.0, 169.0 ],
									"viewvisibility" : 1
								}

							}
, 							{
								"box" : 								{
									"contdata" : 1,
									"id" : "obj-4",
									"maxclass" : "multislider",
									"numinlets" : 1,
									"numoutlets" : 2,
									"orientation" : 0,
									"outlettype" : [ "", "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 67.0, 155.0, 373.0, 81.0 ],
									"setminmax" : [ 0.0, 1.0 ],
									"thickness" : 5
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-10",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 852.0, 417.0, 93.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "direction onset"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-13",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 869.0, 355.0, 60.0, 60.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-15",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 5,
									"outlettype" : [ "bang", "signal", "signal", "signal", "signal" ],
									"patching_rect" : [ 67.0, 263.0, 479.5, 22.0 ],
									"text" : "dk.cvonset~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-34",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 110.0, 355.0, 60.0, 60.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-2",
									"linecount" : 3,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 10.0, 66.0, 501.0, 47.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "In this example the direction and threshold onsets are being used to trigger hits of a drum groove. Changes in direction will play a hat sound whereas larger movements will play kick and snare sounds based on the direction of movement."
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpname.js",
									"id" : "obj-28",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.cvonset~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 259.54400634765625, 57.599853515625 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-32", 0 ],
									"source" : [ "obj-102", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-100", 0 ],
									"midpoints" : [ 191.625, 297.5, 120.5, 297.5 ],
									"order" : 1,
									"source" : [ "obj-15", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-102", 1 ],
									"midpoints" : [ 537.0, 297.5, 265.5, 297.5 ],
									"source" : [ "obj-15", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-102", 0 ],
									"order" : 0,
									"source" : [ "obj-15", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-13", 0 ],
									"hidden" : 1,
									"midpoints" : [ 421.875, 291.665863037109375, 878.5, 291.665863037109375 ],
									"order" : 0,
									"source" : [ "obj-15", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-34", 0 ],
									"hidden" : 1,
									"midpoints" : [ 191.625, 297.0611572265625, 119.5, 297.0611572265625 ],
									"order" : 2,
									"source" : [ "obj-15", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-67", 0 ],
									"midpoints" : [ 421.875, 341.44000244140625, 533.5, 341.44000244140625 ],
									"order" : 1,
									"source" : [ "obj-15", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-32", 0 ],
									"hidden" : 1,
									"midpoints" : [ 441.5, 343.5, 191.5, 343.5 ],
									"source" : [ "obj-19", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-30", 1 ],
									"midpoints" : [ 494.5, 536.9375, 217.5, 536.9375 ],
									"source" : [ "obj-32", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-30", 0 ],
									"source" : [ "obj-32", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-15", 0 ],
									"source" : [ "obj-4", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-116", 1 ],
									"midpoints" : [ 836.5, 536.9375, 559.5, 536.9375 ],
									"source" : [ "obj-67", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-116", 0 ],
									"source" : [ "obj-67", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-67", 0 ],
									"hidden" : 1,
									"midpoints" : [ 568.5, 343.5, 533.5, 343.5 ],
									"source" : [ "obj-79", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 44.0, 323.0, 116.0, 22.0 ],
					"text" : "p \"musical example\""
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
						"rect" : [ 0.0, 26.0, 1085.0, 622.0 ],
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
					"patching_rect" : [ 44.0, 371.0, 25.0, 22.0 ],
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
						"rect" : [ 0.0, 26.0, 1085.0, 622.0 ],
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
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 680.0, 180.0, 68.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "enable audio"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-218",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 629.0, 177.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"format" : 6,
									"id" : "obj-4",
									"maxclass" : "flonum",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "bang" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 70.0, 249.0, 50.0, 22.0 ]
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-18",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 130.0, 240.0, 106.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "can also take float input"
								}

							}
, 							{
								"box" : 								{
									"contdata" : 1,
									"id" : "obj-104",
									"maxclass" : "multislider",
									"numinlets" : 1,
									"numoutlets" : 2,
									"orientation" : 0,
									"outlettype" : [ "", "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 70.0, 141.0, 373.0, 81.0 ],
									"setminmax" : [ 0.0, 1.0 ],
									"thickness" : 5
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-19",
									"ignoreclick" : 1,
									"maxclass" : "multislider",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 70.0, 298.0, 273.0, 99.0 ],
									"setminmax" : [ 0.0, 1.0 ],
									"setstyle" : 5,
									"slidercolor" : [ 0.131344810128212, 0.999677240848541, 0.023624084889889, 1.0 ]
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-20",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 449.0, 162.0, 65.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "create CV"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-24",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 519.0, 309.0, 95.0, 40.0 ],
									"text" : "adjust parameters"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-17",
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
									"text" : "You can adjust the sensitivity of the \"onset\" detection. This allows for small or large movements to trigger the events."
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-6",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 64.0, 502.0, 37.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "bang"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-7",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 545.0, 574.0, 82.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "direction raw"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-8",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 419.0, 574.0, 93.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "direction onset"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-9",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 336.0, 574.0, 34.0, 21.0 ],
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
									"id" : "obj-11",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 531.0, 472.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-10",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 415.0, 472.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-12",
									"maxclass" : "button",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 70.0, 472.0, 24.0, 24.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-16",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 300.0, 472.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-14",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 5,
									"outlettype" : [ "bang", "signal", "signal", "signal", "signal" ],
									"patching_rect" : [ 70.0, 424.0, 479.5, 22.0 ],
									"text" : "dk.cvonset~"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-15",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 213.0, 574.0, 45.0, 21.0 ],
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
									"id" : "obj-34",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 185.0, 472.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-21",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 464.0, 375.0, 63.0, 22.0 ],
									"text" : "lockout $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-30",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 464.0, 305.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_exponent" : 3.0,
											"parameter_initial" : [ 35 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[2]",
											"parameter_mmax" : 1000.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "lockout",
											"parameter_type" : 0,
											"parameter_unitstyle" : 2
										}

									}
,
									"varname" : "live.dial[2]"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-23",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 379.0, 375.0, 77.0, 22.0 ],
									"text" : "sensitivity $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-27",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 379.0, 305.0, 47.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 75 ],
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
									"varname" : "live.dial[5]"
								}

							}
, 							{
								"box" : 								{
									"border" : 0,
									"filename" : "helpname.js",
									"id" : "obj-47",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.cvonset~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 259.54400634765625, 57.599853515625 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-44",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 565.0, 282.0, 20.0, 20.0 ],
									"rounded" : 60.0,
									"saved_attribute_attributes" : 									{
										"bgcolor" : 										{
											"expression" : "themecolor.lesson_step_circle"
										}

									}
,
									"text" : "3",
									"textcolor" : [ 0.34902, 0.34902, 0.34902, 1.0 ]
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-45",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 519.0, 172.0, 20.0, 20.0 ],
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
									"id" : "obj-2",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 710.0, 154.0, 20.0, 20.0 ],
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
									"destination" : [ "obj-4", 0 ],
									"source" : [ "obj-104", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-10", 0 ],
									"source" : [ "obj-14", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-11", 0 ],
									"source" : [ "obj-14", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-12", 0 ],
									"source" : [ "obj-14", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-16", 0 ],
									"source" : [ "obj-14", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-34", 0 ],
									"source" : [ "obj-14", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-14", 0 ],
									"source" : [ "obj-19", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-14", 0 ],
									"midpoints" : [ 473.5, 412.5, 79.5, 412.5 ],
									"source" : [ "obj-21", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-14", 0 ],
									"midpoints" : [ 388.5, 412.5, 79.5, 412.5 ],
									"source" : [ "obj-23", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-23", 0 ],
									"source" : [ "obj-27", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-21", 0 ],
									"source" : [ "obj-30", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-19", 0 ],
									"source" : [ "obj-4", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 44.0, 117.0, 71.0, 22.0 ],
					"text" : "p sensitivity"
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
						"rect" : [ 0.0, 26.0, 1085.0, 622.0 ],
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
									"id" : "obj-10",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 362.0, 216.0, 68.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "enable audio"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-218",
									"local" : 1,
									"maxclass" : "ezdac~",
									"numinlets" : 2,
									"numoutlets" : 0,
									"patching_rect" : [ 311.0, 214.0, 45.0, 45.0 ]
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 12.0,
									"id" : "obj-9",
									"linecount" : 5,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 646.0, 485.0, 402.0, 74.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "bang: a bang output when a threshold-based \"onset\" is detected\ntrigger: a signal trigger when a threshold-based \"onset\" is detected\ngate: a signal gate based on how long the \"onset\" exceeded the threshold\ndirection onset: a signal trigger based on changes in direction\ndirection raw: raw direction value of input"
								}

							}
, 							{
								"box" : 								{
									"angle" : 270.0,
									"bgcolor" : [ 0.458595350062755, 0.458595237564901, 0.458595266962388, 1.0 ],
									"id" : "obj-54",
									"maxclass" : "panel",
									"mode" : 0,
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 640.0, 477.0, 414.5, 89.0 ],
									"proportion" : 0.5,
									"saved_attribute_attributes" : 									{
										"bgfillcolor" : 										{
											"expression" : "themecolor.theme_accentcolor"
										}

									}

								}

							}
, 							{
								"box" : 								{
									"id" : "obj-58",
									"maxclass" : "toggle",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 56.0, 185.0, 24.0, 24.0 ]
								}

							}
, 							{
								"box" : 								{
									"activelinecolor" : [ 0.131344810128212, 0.999677240848541, 0.023624084889889, 1.0 ],
									"id" : "obj-48",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 84.0, 285.0, 273.0, 99.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-12",
									"maxclass" : "newobj",
									"numinlets" : 1,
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
										"rect" : [ 663.0, 127.0, 416.0, 478.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"assistshowspatchername" : 0,
										"commentary" : "",
										"showcommentary" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-3",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 35.0, 376.0, 121.0, 22.0 ],
													"text" : "gate~ @ramptime 50"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-7",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 249.0, 182.0, 114.0, 22.0 ],
													"text" : "scale~ -1 1 0.1 10 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-8",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 249.0, 133.0, 68.0, 22.0 ],
													"text" : "onepole~ 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-9",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 249.0, 85.0, 86.0, 22.0 ],
													"text" : "rand~ 0.22351"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-6",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 327.0, 88.0, 22.0 ],
													"text" : "scale~ -1 1 0 1"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-5",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 35.0, 424.0, 30.0, 30.0 ]
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-4",
													"maxclass" : "newobj",
													"numinlets" : 6,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 182.0, 104.0, 22.0 ],
													"text" : "scale~ -1 1 1 20 2"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-1",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 133.0, 68.0, 22.0 ],
													"text" : "onepole~ 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 85.0, 73.0, 22.0 ],
													"text" : "rand~ 0.333"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-12",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 279.0, 131.0, 22.0 ],
													"text" : "onepole~"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-10",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "signal" ],
													"patching_rect" : [ 137.0, 230.0, 40.0, 22.0 ],
													"text" : "rand~"
												}

											}
, 											{
												"box" : 												{
													"comment" : "",
													"id" : "obj-28",
													"index" : 1,
													"maxclass" : "inlet",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 35.0, 28.0, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-4", 0 ],
													"source" : [ "obj-1", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 0 ],
													"source" : [ "obj-10", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-6", 0 ],
													"source" : [ "obj-12", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-1", 0 ],
													"source" : [ "obj-2", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 0 ],
													"source" : [ "obj-28", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-5", 0 ],
													"source" : [ "obj-3", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-10", 0 ],
													"source" : [ "obj-4", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 1 ],
													"source" : [ "obj-6", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 1 ],
													"source" : [ "obj-7", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-7", 0 ],
													"source" : [ "obj-8", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-8", 0 ],
													"source" : [ "obj-9", 0 ]
												}

											}
 ]
									}
,
									"patching_rect" : [ 56.0, 237.0, 58.0, 22.0 ],
									"text" : "p fakeCV"
								}

							}
, 							{
								"box" : 								{
									"bubble" : 1,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-50",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 91.0, 177.0, 65.0, 40.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "create CV"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-23",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 50.0, 489.0, 37.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "bang"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-5",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 531.0, 561.0, 82.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "direction raw"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-4",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 405.0, 561.0, 93.0, 21.0 ],
									"saved_attribute_attributes" : 									{
										"textcolor" : 										{
											"expression" : "themecolor.theme_textcolor"
										}

									}
,
									"text" : "direction onset"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-2",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 322.0, 561.0, 34.0, 21.0 ],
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
									"border" : 0,
									"filename" : "helpdetails.js",
									"id" : "obj-105",
									"ignoreclick" : 1,
									"jsarguments" : [ "dk.cvonset~" ],
									"maxclass" : "jsui",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 10.0, 10.0, 535.0, 130.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-11",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 517.0, 459.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-8",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 401.0, 459.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "button",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 56.0, 459.0, 24.0, 24.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-16",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 286.0, 459.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-7",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 5,
									"outlettype" : [ "bang", "signal", "signal", "signal", "signal" ],
									"patching_rect" : [ 56.0, 411.0, 479.5, 22.0 ],
									"text" : "dk.cvonset~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-91",
									"maxclass" : "message",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 373.0, 362.0, 49.0, 22.0 ],
									"text" : "slew $1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-1",
									"maxclass" : "live.dial",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "float" ],
									"parameter_enable" : 1,
									"patching_rect" : [ 373.0, 292.0, 41.0, 48.0 ],
									"saved_attribute_attributes" : 									{
										"valueof" : 										{
											"parameter_initial" : [ 10 ],
											"parameter_initial_enable" : 1,
											"parameter_longname" : "live.dial[7]",
											"parameter_mmax" : 100.0,
											"parameter_modmode" : 0,
											"parameter_shortname" : "slew",
											"parameter_type" : 0,
											"parameter_unitstyle" : 2
										}

									}
,
									"varname" : "live.dial[3]"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 13.0,
									"id" : "obj-28",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 199.0, 561.0, 45.0, 21.0 ],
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
									"id" : "obj-34",
									"maxclass" : "live.scope~",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "bang" ],
									"patching_rect" : [ 171.0, 459.0, 100.0, 100.0 ],
									"range" : [ -0.1, 1.1 ],
									"samples" : 88200.0
								}

							}
, 							{
								"box" : 								{
									"background" : 1,
									"bgcolor" : [ 0.9, 0.65, 0.05, 1.0 ],
									"fontface" : 1,
									"hint" : "",
									"id" : "obj-6",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 162.0, 187.0, 20.0, 20.0 ],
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
									"id" : "obj-13",
									"ignoreclick" : 1,
									"legacytextcolor" : 1,
									"maxclass" : "textbutton",
									"numinlets" : 1,
									"numoutlets" : 3,
									"outlettype" : [ "", "", "int" ],
									"parameter_enable" : 0,
									"patching_rect" : [ 392.0, 190.0, 20.0, 20.0 ],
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
									"destination" : [ "obj-91", 0 ],
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-48", 0 ],
									"order" : 0,
									"source" : [ "obj-12", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 0 ],
									"order" : 1,
									"source" : [ "obj-12", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-12", 0 ],
									"source" : [ "obj-58", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-11", 0 ],
									"source" : [ "obj-7", 4 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-16", 0 ],
									"source" : [ "obj-7", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-3", 0 ],
									"source" : [ "obj-7", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-34", 0 ],
									"source" : [ "obj-7", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-8", 0 ],
									"source" : [ "obj-7", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 0 ],
									"midpoints" : [ 382.5, 397.5, 65.5, 397.5 ],
									"source" : [ "obj-91", 0 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 44.0, 78.0, 47.0, 22.0 ],
					"text" : "p basic"
				}

			}
 ],
		"lines" : [  ],
		"parameters" : 		{
			"obj-2::obj-13" : [ "live.dial[32]", "sensitivity", 0 ],
			"obj-2::obj-15" : [ "live.dial[31]", "lockout", 0 ],
			"obj-37::obj-1" : [ "live.dial[7]", "slew", 0 ],
			"obj-38::obj-27" : [ "live.dial[17]", "sensitivity", 0 ],
			"obj-38::obj-30" : [ "live.dial[2]", "lockout", 0 ],
			"obj-3::obj-32::obj-104" : [ "live.drop[1]", "live.drop", 0 ],
			"obj-3::obj-32::obj-11" : [ "loop[1]", "loop", 0 ],
			"obj-3::obj-32::obj-126" : [ "lengthabsolute[1]", "lengthabsolute", 0 ],
			"obj-3::obj-32::obj-128" : [ "startabsolute[1]", "startabsolute", 0 ],
			"obj-3::obj-32::obj-138" : [ "voices[1]", "voices", 0 ],
			"obj-3::obj-32::obj-140" : [ "steal[1]", "steal", 0 ],
			"obj-3::obj-32::obj-167" : [ "gain[1]", "gain", 0 ],
			"obj-3::obj-32::obj-173" : [ "absoluteview[1]", "absoluteview", 0 ],
			"obj-3::obj-32::obj-193" : [ "pitch[1]", "pitch", 0 ],
			"obj-3::obj-32::obj-197" : [ "timestretch[1]", "timestretch", 0 ],
			"obj-3::obj-32::obj-2" : [ "out[1]", "out", 0 ],
			"obj-3::obj-32::obj-216" : [ "tabopen[1]", "tabopen", 1 ],
			"obj-3::obj-32::obj-255" : [ "speed[1]", "speed", 0 ],
			"obj-3::obj-32::obj-38" : [ "in[1]", "in", 0 ],
			"obj-3::obj-32::obj-46" : [ "incurve[1]", "incurve", 0 ],
			"obj-3::obj-32::obj-52" : [ "algorithm[1]", "algorithm", 0 ],
			"obj-3::obj-32::obj-55" : [ "start[1]", "start", 0 ],
			"obj-3::obj-32::obj-58" : [ "length[1]", "length", 0 ],
			"obj-3::obj-32::obj-67" : [ "outcurve[1]", "outcurve", 0 ],
			"obj-3::obj-67::obj-104" : [ "live.drop[4]", "live.drop", 0 ],
			"obj-3::obj-67::obj-11" : [ "loop", "loop", 0 ],
			"obj-3::obj-67::obj-126" : [ "lengthabsolute", "lengthabsolute", 0 ],
			"obj-3::obj-67::obj-128" : [ "startabsolute", "startabsolute", 0 ],
			"obj-3::obj-67::obj-138" : [ "voices", "voices", 0 ],
			"obj-3::obj-67::obj-140" : [ "steal", "steal", 0 ],
			"obj-3::obj-67::obj-167" : [ "gain", "gain", 0 ],
			"obj-3::obj-67::obj-173" : [ "absoluteview", "absoluteview", 0 ],
			"obj-3::obj-67::obj-193" : [ "pitch", "pitch", 0 ],
			"obj-3::obj-67::obj-197" : [ "timestretch", "timestretch", 0 ],
			"obj-3::obj-67::obj-2" : [ "out", "out", 0 ],
			"obj-3::obj-67::obj-216" : [ "tabopen", "tabopen", 1 ],
			"obj-3::obj-67::obj-255" : [ "speed", "speed", 0 ],
			"obj-3::obj-67::obj-38" : [ "in", "in", 0 ],
			"obj-3::obj-67::obj-46" : [ "incurve", "incurve", 0 ],
			"obj-3::obj-67::obj-52" : [ "algorithm", "algorithm", 0 ],
			"obj-3::obj-67::obj-55" : [ "start", "start", 0 ],
			"obj-3::obj-67::obj-58" : [ "length", "length", 0 ],
			"obj-3::obj-67::obj-67" : [ "outcurve", "outcurve", 0 ],
			"obj-5::obj-50" : [ "live.dial[25]", "release", 0 ],
			"obj-5::obj-51" : [ "live.dial[26]", "attack", 0 ],
			"obj-5::obj-52" : [ "live.dial[14]", "scale", 0 ],
			"obj-5::obj-55" : [ "live.dial[29]", "offset", 0 ],
			"obj-6::obj-1" : [ "live.dial[1]", "hold", 0 ],
			"obj-6::obj-71" : [ "live.dial[28]", "attack", 0 ],
			"obj-6::obj-72" : [ "live.dial[18]", "release", 0 ],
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
				"obj-3::obj-32::obj-104" : 				{
					"parameter_longname" : "live.drop[1]"
				}
,
				"obj-3::obj-32::obj-11" : 				{
					"parameter_longname" : "loop[1]"
				}
,
				"obj-3::obj-32::obj-126" : 				{
					"parameter_longname" : "lengthabsolute[1]"
				}
,
				"obj-3::obj-32::obj-128" : 				{
					"parameter_longname" : "startabsolute[1]"
				}
,
				"obj-3::obj-32::obj-138" : 				{
					"parameter_longname" : "voices[1]"
				}
,
				"obj-3::obj-32::obj-140" : 				{
					"parameter_longname" : "steal[1]"
				}
,
				"obj-3::obj-32::obj-167" : 				{
					"parameter_longname" : "gain[1]"
				}
,
				"obj-3::obj-32::obj-173" : 				{
					"parameter_longname" : "absoluteview[1]"
				}
,
				"obj-3::obj-32::obj-193" : 				{
					"parameter_longname" : "pitch[1]"
				}
,
				"obj-3::obj-32::obj-197" : 				{
					"parameter_longname" : "timestretch[1]"
				}
,
				"obj-3::obj-32::obj-2" : 				{
					"parameter_longname" : "out[1]"
				}
,
				"obj-3::obj-32::obj-216" : 				{
					"parameter_longname" : "tabopen[1]"
				}
,
				"obj-3::obj-32::obj-255" : 				{
					"parameter_longname" : "speed[1]"
				}
,
				"obj-3::obj-32::obj-38" : 				{
					"parameter_longname" : "in[1]"
				}
,
				"obj-3::obj-32::obj-46" : 				{
					"parameter_longname" : "incurve[1]"
				}
,
				"obj-3::obj-32::obj-52" : 				{
					"parameter_longname" : "algorithm[1]"
				}
,
				"obj-3::obj-32::obj-55" : 				{
					"parameter_longname" : "start[1]"
				}
,
				"obj-3::obj-32::obj-58" : 				{
					"parameter_longname" : "length[1]"
				}
,
				"obj-3::obj-32::obj-67" : 				{
					"parameter_longname" : "outcurve[1]"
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
