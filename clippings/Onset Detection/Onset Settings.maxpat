{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 9,
			"minor" : 0,
			"revision" : 6,
			"architecture" : "x64",
			"modernui" : 1
		}
,
		"classnamespace" : "box",
		"rect" : [ 134.0, 144.0, 1010.0, 837.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "939 x 965, containing 37 objects",
		"tags" : "audio, m4l, gen",
		"boxes" : [ 			{
				"box" : 				{
					"hidden" : 1,
					"id" : "obj-2",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 0,
							"revision" : 6,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 59.0, 106.0, 567.0, 206.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"boxes" : [ 							{
								"box" : 								{
									"hidden" : 1,
									"id" : "obj-11",
									"maxclass" : "newobj",
									"numinlets" : 6,
									"numoutlets" : 6,
									"outlettype" : [ "", "", "", "", "", "" ],
									"patching_rect" : [ 32.0, 74.0, 434.0, 22.0 ],
									"text" : "routepass fastrampup fastrampdown slowrampup slowrampdown minslicelength"
								}

							}
, 							{
								"box" : 								{
									"hidden" : 1,
									"id" : "obj-10",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patcher" : 									{
										"fileversion" : 1,
										"appversion" : 										{
											"major" : 9,
											"minor" : 0,
											"revision" : 6,
											"architecture" : "x64",
											"modernui" : 1
										}
,
										"classnamespace" : "box",
										"rect" : [ 126.0, 223.0, 893.0, 278.0 ],
										"gridsize" : [ 15.0, 15.0 ],
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-18",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 719.0, 170.379740922180019, 132.0, 22.0 ],
													"text" : "prepend minslicelength"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-19",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 768.416666666666742, 119.406581054666901, 92.0, 33.0 ],
													"text" : "slowrampdown @ 44.1k"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-20",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 719.0, 124.906581054666901, 43.0, 22.0 ],
													"text" : "* 1323"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-17",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 567.0, 170.379740922180019, 136.0, 22.0 ],
													"text" : "prepend slowrampdown"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-16",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 413.0, 170.379740922180019, 121.0, 22.0 ],
													"text" : "prepend slowrampup"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-15",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 262.0, 170.379740922180019, 131.0, 22.0 ],
													"text" : "prepend fastrampdown"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-11",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 616.416666666666742, 119.406581054666901, 92.0, 33.0 ],
													"text" : "slowrampdown @ 44.1k"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-12",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 567.0, 124.906581054666901, 43.0, 22.0 ],
													"text" : "* 2205"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-7",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 462.416666666666742, 119.406581054666901, 85.0, 33.0 ],
													"text" : "slowrampup @ 44.1k"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-8",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 413.0, 124.906581054666901, 43.0, 22.0 ],
													"text" : "* 2205"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-1",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 304.0, 119.406581054666901, 89.0, 33.0 ],
													"text" : "fastrampdown @ 44.1k"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-3",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 262.0, 124.906581054666901, 37.0, 22.0 ],
													"text" : "* 383"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-40",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 62.0, 119.406581054666901, 74.0, 33.0 ],
													"text" : "fastrampup @ 44.1k"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-43",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patching_rect" : [ 20.0, 124.906581054666901, 29.5, 22.0 ],
													"text" : "* 3"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-29",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 20.0, 170.379740922180019, 116.0, 22.0 ],
													"text" : "prepend fastrampup"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-10",
													"maxclass" : "newobj",
													"numinlets" : 0,
													"numoutlets" : 2,
													"outlettype" : [ "int", "int" ],
													"patching_rect" : [ 20.0, 33.960261319640608, 99.0, 22.0 ],
													"text" : "dk.adstatussr"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-14",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "int" ],
													"patcher" : 													{
														"fileversion" : 1,
														"appversion" : 														{
															"major" : 9,
															"minor" : 0,
															"revision" : 6,
															"architecture" : "x64",
															"modernui" : 1
														}
,
														"classnamespace" : "box",
														"rect" : [ 59.0, 106.0, 616.0, 323.0 ],
														"gridsize" : [ 15.0, 15.0 ],
														"boxes" : [ 															{
																"box" : 																{
																	"id" : "obj-3",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 3,
																	"outlettype" : [ "", "int", "int" ],
																	"patching_rect" : [ 49.0, 98.333333333333314, 48.0, 22.0 ],
																	"text" : "change"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-6",
																	"linecount" : 3,
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 403.0, 38.0, 150.0, 47.0 ],
																	"text" : "Produce a sample rate multiplier based on the current sample rate."
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-4",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 81.0, 246.333333333333314, 123.0, 20.0 ],
																	"text" : "sample rate multiplier"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-2",
																	"maxclass" : "comment",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 81.0, 43.0, 123.0, 20.0 ],
																	"text" : "incoming sample rate"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-26",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 412.75, 193.666666666666686, 22.0, 22.0 ],
																	"text" : "t 8"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-25",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 291.5, 193.666666666666686, 22.0, 22.0 ],
																	"text" : "t 4"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-24",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 170.25, 193.666666666666686, 22.0, 22.0 ],
																	"text" : "t 2"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-23",
																	"maxclass" : "newobj",
																	"numinlets" : 1,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 49.0, 193.666666666666686, 22.0, 22.0 ],
																	"text" : "t 1"
																}

															}
, 															{
																"box" : 																{
																	"id" : "obj-22",
																	"maxclass" : "newobj",
																	"numinlets" : 13,
																	"numoutlets" : 13,
																	"outlettype" : [ "bang", "bang", "bang", "bang", "bang", "bang", "bang", "bang", "bang", "bang", "bang", "bang", "" ],
																	"patching_rect" : [ 49.0, 146.0, 504.0, 22.0 ],
																	"text" : "sel 32000 44100 48000 64000 88200 96000 128000 176400 192000 256000 352800 384000"
																}

															}
, 															{
																"box" : 																{
																	"comment" : "incoming sample rate",
																	"id" : "obj-30",
																	"index" : 1,
																	"maxclass" : "inlet",
																	"numinlets" : 0,
																	"numoutlets" : 1,
																	"outlettype" : [ "int" ],
																	"patching_rect" : [ 49.0, 38.0, 30.0, 30.0 ]
																}

															}
, 															{
																"box" : 																{
																	"comment" : "sample rate multiplier",
																	"id" : "obj-32",
																	"index" : 1,
																	"maxclass" : "outlet",
																	"numinlets" : 1,
																	"numoutlets" : 0,
																	"patching_rect" : [ 49.0, 241.333333333333314, 30.0, 30.0 ]
																}

															}
 ],
														"lines" : [ 															{
																"patchline" : 																{
																	"destination" : [ "obj-23", 0 ],
																	"midpoints" : [ 139.333333333333314, 180.333333333333314, 58.5, 180.333333333333314 ],
																	"source" : [ "obj-22", 2 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-23", 0 ],
																	"midpoints" : [ 98.916666666666657, 180.333333333333314, 58.5, 180.333333333333314 ],
																	"source" : [ "obj-22", 1 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-23", 0 ],
																	"midpoints" : [ 58.5, 180.333333333333314, 58.5, 180.333333333333314 ],
																	"source" : [ "obj-22", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-24", 0 ],
																	"midpoints" : [ 260.583333333333371, 180.333333333333314, 179.75, 180.333333333333314 ],
																	"source" : [ "obj-22", 5 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-24", 0 ],
																	"midpoints" : [ 220.166666666666657, 180.333333333333314, 179.75, 180.333333333333314 ],
																	"source" : [ "obj-22", 4 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-24", 0 ],
																	"midpoints" : [ 179.75, 180.333333333333314, 179.75, 180.333333333333314 ],
																	"source" : [ "obj-22", 3 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-25", 0 ],
																	"midpoints" : [ 381.833333333333314, 180.333333333333314, 301.0, 180.333333333333314 ],
																	"source" : [ "obj-22", 8 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-25", 0 ],
																	"midpoints" : [ 341.416666666666686, 180.333333333333314, 301.0, 180.333333333333314 ],
																	"source" : [ "obj-22", 7 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-25", 0 ],
																	"midpoints" : [ 301.0, 180.333333333333314, 301.0, 180.333333333333314 ],
																	"source" : [ "obj-22", 6 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-26", 0 ],
																	"midpoints" : [ 503.083333333333314, 180.333333333333314, 422.25, 180.333333333333314 ],
																	"source" : [ "obj-22", 11 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-26", 0 ],
																	"midpoints" : [ 462.666666666666686, 180.333333333333314, 422.25, 180.333333333333314 ],
																	"source" : [ "obj-22", 10 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-26", 0 ],
																	"midpoints" : [ 422.25, 180.333333333333314, 422.25, 180.333333333333314 ],
																	"source" : [ "obj-22", 9 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-32", 0 ],
																	"source" : [ "obj-23", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-32", 0 ],
																	"midpoints" : [ 179.75, 228.0, 58.5, 228.0 ],
																	"source" : [ "obj-24", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-32", 0 ],
																	"midpoints" : [ 301.0, 228.0, 58.5, 228.0 ],
																	"source" : [ "obj-25", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-32", 0 ],
																	"midpoints" : [ 422.25, 228.0, 58.5, 228.0 ],
																	"source" : [ "obj-26", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-22", 0 ],
																	"source" : [ "obj-3", 0 ]
																}

															}
, 															{
																"patchline" : 																{
																	"destination" : [ "obj-3", 0 ],
																	"source" : [ "obj-30", 0 ]
																}

															}
 ]
													}
,
													"patching_rect" : [ 20.0, 79.433421187153783, 128.0, 22.0 ],
													"text" : "p sampeRateMultiplier"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-5",
													"linecount" : 3,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 142.750000000000114, 157.879740922180019, 111.0, 47.0 ],
													"text" : "keep time window even regardless of sample rate of file"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-4",
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 54.0, 228.379734465820377, 103.0, 20.0 ],
													"text" : "to onset detection"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 719.0, 33.960261319640608, 150.0, 33.0 ],
													"text" : "Adjust settings based on current sample rate."
												}

											}
, 											{
												"box" : 												{
													"comment" : "to onset detection",
													"id" : "obj-31",
													"index" : 1,
													"maxclass" : "outlet",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 20.0, 223.379734465820377, 30.0, 30.0 ]
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-14", 0 ],
													"source" : [ "obj-10", 1 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-17", 0 ],
													"source" : [ "obj-12", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 0 ],
													"midpoints" : [ 29.5, 112.670001120910342, 576.5, 112.670001120910342 ],
													"order" : 1,
													"source" : [ "obj-14", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-20", 0 ],
													"midpoints" : [ 29.5, 112.670001120910342, 728.5, 112.670001120910342 ],
													"order" : 0,
													"source" : [ "obj-14", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 0 ],
													"midpoints" : [ 29.5, 112.670001120910342, 271.5, 112.670001120910342 ],
													"order" : 3,
													"source" : [ "obj-14", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-43", 0 ],
													"order" : 4,
													"source" : [ "obj-14", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-8", 0 ],
													"midpoints" : [ 29.5, 112.670001120910342, 422.5, 112.670001120910342 ],
													"order" : 2,
													"source" : [ "obj-14", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-31", 0 ],
													"midpoints" : [ 271.5, 207.379737694000198, 29.5, 207.379737694000198 ],
													"source" : [ "obj-15", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-31", 0 ],
													"midpoints" : [ 422.5, 207.379737694000198, 29.5, 207.379737694000198 ],
													"source" : [ "obj-16", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-31", 0 ],
													"midpoints" : [ 576.5, 207.379737694000198, 29.5, 207.379737694000198 ],
													"source" : [ "obj-17", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-31", 0 ],
													"midpoints" : [ 728.5, 207.379737694000198, 29.5, 207.379737694000198 ],
													"source" : [ "obj-18", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-18", 0 ],
													"source" : [ "obj-20", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-31", 0 ],
													"source" : [ "obj-29", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-15", 0 ],
													"source" : [ "obj-3", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-29", 0 ],
													"source" : [ "obj-43", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-16", 0 ],
													"source" : [ "obj-8", 0 ]
												}

											}
 ],
										"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
									}
,
									"patching_rect" : [ 32.0, 25.0, 105.0, 22.0 ],
									"text" : "p analysisSettings"
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-14",
									"index" : 1,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 32.0, 123.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-17",
									"index" : 2,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 364.0, 123.0, 30.0, 30.0 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-11", 0 ],
									"hidden" : 1,
									"source" : [ "obj-10", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-14", 0 ],
									"source" : [ "obj-11", 3 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-14", 0 ],
									"source" : [ "obj-11", 2 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-14", 0 ],
									"source" : [ "obj-11", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-14", 0 ],
									"source" : [ "obj-11", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-17", 0 ],
									"source" : [ "obj-11", 4 ]
								}

							}
 ],
						"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
					}
,
					"patching_rect" : [ 155.0, 196.0, 98.0, 22.0 ],
					"text" : "p defaultSettings"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-71",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 820.0, 181.0, 57.0, 20.0 ],
					"text" : "envelope",
					"textcolor" : [ 1.0, 1.0, 1.0, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"angle" : 270.0,
					"bgcolor" : [ 0.093628957867622, 0.093628957867622, 0.093628957867622, 1.0 ],
					"id" : "obj-72",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 820.0, 179.0, 56.0, 22.0 ],
					"proportion" : 0.5,
					"rounded" : 0
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.072733715176582, 0.072733715176582, 0.072733715176582, 1.0 ],
					"bgfillcolor_angle" : 270.0,
					"bgfillcolor_autogradient" : 0.0,
					"bgfillcolor_color" : [ 0.072733715176582, 0.072733715176582, 0.072733715176582, 1.0 ],
					"bgfillcolor_color1" : [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1.0 ],
					"bgfillcolor_color2" : [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1.0 ],
					"bgfillcolor_proportion" : 0.5,
					"bgfillcolor_type" : "color",
					"id" : "obj-20",
					"items" : [ "logarithmic", ",", "linear" ],
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 878.0, 179.0, 92.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-18",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "float", "float" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 0,
							"revision" : 6,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 59.0, 106.0, 581.0, 455.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-2",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 227.0, 41.0, 77.0, 22.0 ],
									"text" : "loadmess 50"
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-1",
									"index" : 2,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"patching_rect" : [ 531.0, 33.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-57",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"patching_rect" : [ 200.0, 192.0, 29.5, 22.0 ],
									"text" : "+ 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "bang", "float" ],
									"patching_rect" : [ 200.0, 291.0, 29.5, 22.0 ],
									"text" : "t b f"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-56",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "float" ],
									"patching_rect" : [ 49.0, 340.0, 74.0, 22.0 ],
									"text" : "* 1."
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-11",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "float" ],
									"patching_rect" : [ 155.0, 340.0, 74.0, 22.0 ],
									"text" : "* 1."
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-13",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 200.0, 241.0, 131.0, 22.0 ],
									"text" : "expr pow(0.5\\, ($f1 - 1))"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-90",
									"maxclass" : "newobj",
									"numinlets" : 6,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 400.0, 142.0, 123.0, 22.0 ],
									"text" : "scale 50. 100. 19. 15."
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-91",
									"maxclass" : "newobj",
									"numinlets" : 6,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 274.0, 142.0, 117.0, 22.0 ],
									"text" : "scale 50. 100. 8. 10."
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-89",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 2,
									"outlettype" : [ "float", "float" ],
									"patching_rect" : [ 155.0, 93.0, 264.0, 22.0 ],
									"text" : "split 0. 50."
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-69",
									"maxclass" : "newobj",
									"numinlets" : 6,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 155.0, 142.0, 110.0, 22.0 ],
									"text" : "scale 0. 50. 34. 19."
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-70",
									"maxclass" : "newobj",
									"numinlets" : 6,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 49.0, 142.0, 97.0, 22.0 ],
									"text" : "scale 0. 50. 4. 8."
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-14",
									"index" : 1,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 155.0, 33.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-16",
									"index" : 1,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 49.0, 391.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-17",
									"index" : 2,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 155.0, 391.0, 30.0, 30.0 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-57", 0 ],
									"midpoints" : [ 540.5, 175.78515625, 209.5, 175.78515625 ],
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-17", 0 ],
									"source" : [ "obj-11", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-3", 0 ],
									"source" : [ "obj-13", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-89", 0 ],
									"source" : [ "obj-14", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-89", 0 ],
									"midpoints" : [ 236.5, 77.5, 164.5, 77.5 ],
									"source" : [ "obj-2", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-11", 1 ],
									"order" : 0,
									"source" : [ "obj-3", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-11", 0 ],
									"midpoints" : [ 209.5, 332.155029296875, 164.5, 332.155029296875 ],
									"order" : 0,
									"source" : [ "obj-3", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-56", 1 ],
									"midpoints" : [ 220.0, 332.180908203125, 113.5, 332.180908203125 ],
									"order" : 1,
									"source" : [ "obj-3", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-56", 0 ],
									"midpoints" : [ 209.5, 325.989501953125, 58.5, 325.989501953125 ],
									"order" : 1,
									"source" : [ "obj-3", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-16", 0 ],
									"source" : [ "obj-56", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-13", 0 ],
									"source" : [ "obj-57", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-11", 0 ],
									"source" : [ "obj-69", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-56", 0 ],
									"source" : [ "obj-70", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-69", 0 ],
									"order" : 0,
									"source" : [ "obj-89", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-70", 0 ],
									"midpoints" : [ 164.5, 128.333333333333371, 58.5, 128.333333333333371 ],
									"order" : 1,
									"source" : [ "obj-89", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-90", 0 ],
									"order" : 0,
									"source" : [ "obj-89", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-91", 0 ],
									"midpoints" : [ 409.5, 128.333333333333371, 283.5, 128.333333333333371 ],
									"order" : 1,
									"source" : [ "obj-89", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-11", 0 ],
									"midpoints" : [ 409.5, 332.695037841796875, 164.5, 332.695037841796875 ],
									"source" : [ "obj-90", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-56", 0 ],
									"midpoints" : [ 283.5, 326.304779052734375, 58.5, 326.304779052734375 ],
									"source" : [ "obj-91", 0 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 431.0, 247.0, 79.0, 22.0 ],
					"text" : "p splitScaling"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-106",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 155.0, 314.0, 29.5, 22.0 ],
					"text" : "+ 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-105",
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 155.0, 354.0, 154.0, 22.0 ],
					"text" : "selector~ 2 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-12",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 290.0, 314.0, 46.0, 22.0 ],
					"text" : "dbtoa~"
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.301961, 0.301961, 0.301961, 1.0 ],
					"bgcolor2" : [ 0.301961, 0.301961, 0.301961, 1.0 ],
					"bgfillcolor_angle" : 270.0,
					"bgfillcolor_autogradient" : 0.0,
					"bgfillcolor_color" : [ 0.2, 0.2, 0.2, 0.0 ],
					"bgfillcolor_color1" : [ 0.301961, 0.301961, 0.301961, 1.0 ],
					"bgfillcolor_color2" : [ 0.2, 0.2, 0.2, 1.0 ],
					"bgfillcolor_proportion" : 0.5,
					"bgfillcolor_type" : "color",
					"gradient" : 1,
					"id" : "obj-10",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 665.0, 55.0, 245.0, 22.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.live_lcd_control_fg_alt"
						}

					}
,
					"text" : "https://learn.flucoma.org/reference/ampslice/",
					"textcolor" : [ 0.618934978328545, 0.744701397656435, 0.953750108255376, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-40",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 457.0, 124.0, 106.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "macro parameters"
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-33",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.demosound.maxpat",
					"numinlets" : 1,
					"numoutlets" : 5,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "signal", "signal", "signal", "", "dictionary" ],
					"patching_rect" : [ 45.0, 28.0, 343.0, 90.0 ],
					"varname" : "dk.demosound[1]",
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.555534164108179,
					"id" : "obj-1",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 541.0, 155.0, 47.0, 51.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ -70 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[3]",
							"parameter_mmax" : 0.0,
							"parameter_mmin" : -99.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "floor",
							"parameter_type" : 0,
							"parameter_units" : "dB",
							"parameter_unitstyle" : 9
						}

					}
,
					"varname" : "live.dial[2]"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 13.0,
					"id" : "obj-9",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 236.294117647058783, 786.0, 204.0, 21.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "visualize the threshold and onsets"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.555534164108179,
					"id" : "obj-59",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 486.0, 155.0, 47.0, 51.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_exponent" : 3.0,
							"parameter_initial" : [ 30.000000000000011 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[1]",
							"parameter_mmax" : 1000.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "lockout",
							"parameter_type" : 0,
							"parameter_unitstyle" : 2
						}

					}
,
					"varname" : "live.dial[1]"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.555534164108179,
					"id" : "obj-58",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 431.0, 155.0, 47.0, 51.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 50.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial",
							"parameter_mmax" : 100.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "sensitivity",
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
					"id" : "obj-52",
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 45.0, 476.0, 45.0, 45.0 ]
				}

			}
, 			{
				"box" : 				{
					"activebgcolor" : [ 0.156862745098039, 0.156862745098039, 0.156862745098039, 0.0 ],
					"activelinecolor" : [ 0.172549019607843, 1.0, 0.043137254901961, 0.18 ],
					"bgcolor" : [ 0.156862745098039, 0.156862745098039, 0.156862745098039, 0.0 ],
					"id" : "obj-51",
					"interval" : 10.0,
					"maxclass" : "live.scope~",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 155.0, 476.0, 366.588235294117567, 304.0 ],
					"range" : [ 0.0, 0.5 ],
					"smooth" : 2
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.2, 0.2, 0.2, 0.0 ],
					"id" : "obj-44",
					"maxclass" : "multislider",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 155.0, 476.0, 367.0, 304.0 ],
					"setminmax" : [ -2.0, 50.0 ],
					"slidercolor" : [ 0.986246049404144, 0.007120788097382, 0.027434188872576, 1.0 ],
					"thickness" : 1
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.2, 0.2, 0.2, 0.0 ],
					"id" : "obj-8",
					"maxclass" : "multislider",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 155.0, 476.0, 367.0, 304.0 ],
					"setminmax" : [ -2.0, 50.0 ],
					"slidercolor" : [ 0.171273186802864, 1.0, 0.041959557682276, 1.0 ],
					"thickness" : 1
				}

			}
, 			{
				"box" : 				{
					"activelinecolor" : [ 0.987970530986786, 0.829644381999969, 0.122166700661182, 1.0 ],
					"id" : "obj-39",
					"interval" : 10.0,
					"maxclass" : "live.scope~",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 155.0, 476.0, 366.588235294117567, 304.0 ],
					"range" : [ -2.0, 50.0 ],
					"smooth" : 2
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-34",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "" ],
					"patching_rect" : [ 201.0, 394.0, 108.0, 22.0 ],
					"text" : "getattr offthreshold"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-31",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "" ],
					"patching_rect" : [ 316.0, 394.0, 109.0, 22.0 ],
					"text" : "getattr onthreshold"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-30",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 764.0, 6.0, 105.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "advanced settings"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-27",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 665.0, 39.0, 305.0, 34.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "If you want to tweak further have a look at this article:\n"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-7",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 606.0, 247.0, 79.0, 22.0 ],
					"text" : "prepend floor"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-55",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "float" ],
					"patching_rect" : [ 521.0, 247.0, 77.0, 22.0 ],
					"text" : "mstosamps~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-54",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 579.0, 394.0, 132.0, 22.0 ],
					"text" : "prepend minslicelength"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-45",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "signal" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 0,
							"revision" : 6,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "dsp.gen",
						"rect" : [ 263.0, 149.0, 815.0, 560.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-6",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 719.0, 484.0, 35.0, 22.0 ],
									"text" : "out 2"
								}

							}
, 							{
								"box" : 								{
									"code" : "History state(0); \nHistory debounce(0); \nHistory prevValue(0); \n\nParam onthreshold(10); \nParam offthreshold(5); \nParam minslicelength(4410); \n\nif(state == 0 && in > onthreshold && prevValue < onthreshold && debounce == 0) \n{\n  out1 = 1;   \n  debounce = int(minslicelength); \t\n  state = 1; \n} \nelse \n{\n\tif(debounce > 0) debounce = debounce - 1; \n}\nif(state == 1 && in1 < offthreshold) \n{\n\tstate = 0; \n}\nprevValue = in1; \nout2 = state; ",
									"fontface" : 0,
									"fontname" : "<Monospaced>",
									"fontsize" : 12.0,
									"id" : "obj-5",
									"maxclass" : "codebox",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "", "" ],
									"patching_rect" : [ 40.0, 68.0, 698.0, 393.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-1",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 40.0, 14.0, 28.0, 22.0 ],
									"text" : "in 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-4",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 40.0, 495.0, 35.0, 22.0 ],
									"text" : "out 1"
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-5", 0 ],
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-4", 0 ],
									"source" : [ "obj-5", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-6", 0 ],
									"source" : [ "obj-5", 1 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 155.0, 434.0, 340.0, 22.0 ],
					"text" : "gen~ @onthreshold 19 @offthreshold 8 @minslicelength 1323"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-22",
					"linecount" : 3,
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "" ],
					"patching_rect" : [ 155.0, 247.0, 259.0, 49.0 ],
					"text" : "fluid.ampfeature~ @highpassfreq 2000 @floor -70 @fastrampup 3 @fastrampdown 383 @slowrampup 2205 @slowrampdown 2205"
				}

			}
, 			{
				"box" : 				{
					"attr" : "fastrampup",
					"id" : "obj-23",
					"maxclass" : "attrui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 820.0, 79.0, 150.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"attr" : "fastrampdown",
					"id" : "obj-24",
					"maxclass" : "attrui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 820.0, 104.0, 150.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"attr" : "slowrampup",
					"id" : "obj-25",
					"maxclass" : "attrui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 820.0, 129.0, 150.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"attr" : "slowrampdown",
					"id" : "obj-26",
					"maxclass" : "attrui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 820.0, 153.0, 150.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"attr" : "highpassfreq",
					"id" : "obj-28",
					"maxclass" : "attrui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 665.0, 153.0, 150.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"attr" : "floor",
					"id" : "obj-29",
					"maxclass" : "attrui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 665.0, 129.0, 150.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"attr" : "minslicelength",
					"id" : "obj-32",
					"maxclass" : "attrui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 665.0, 178.0, 150.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"attr" : "onthreshold",
					"id" : "obj-35",
					"maxclass" : "attrui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 665.0, 79.0, 150.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"attr" : "offthreshold",
					"id" : "obj-36",
					"maxclass" : "attrui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 665.0, 104.0, 150.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"angle" : 270.0,
					"bgcolor" : [ 0.458595350062755, 0.458595237564901, 0.458595266962388, 1.0 ],
					"border" : 2,
					"bordercolor" : [ 0.09782765023003, 0.097827613875914, 0.09782762332443, 1.0 ],
					"id" : "obj-37",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 648.0, 28.0, 336.0, 184.0 ],
					"proportion" : 0.5,
					"saved_attribute_attributes" : 					{
						"bgfillcolor" : 						{
							"expression" : "themecolor.theme_accentcolor"
						}
,
						"bordercolor" : 						{
							"expression" : "themecolor.live_contrast_frame"
						}

					}

				}

			}
, 			{
				"box" : 				{
					"angle" : 270.0,
					"bgcolor" : [ 0.458595350062755, 0.458595237564901, 0.458595266962388, 1.0 ],
					"border" : 2,
					"bordercolor" : [ 0.09782765023003, 0.097827613875914, 0.09782762332443, 1.0 ],
					"id" : "obj-38",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 425.0, 146.0, 169.0, 66.0 ],
					"proportion" : 0.5,
					"saved_attribute_attributes" : 					{
						"bgfillcolor" : 						{
							"expression" : "themecolor.theme_accentcolor"
						}
,
						"bordercolor" : 						{
							"expression" : "themecolor.live_contrast_frame"
						}

					}

				}

			}
, 			{
				"box" : 				{
					"fontname" : "Arial",
					"fontsize" : 15.515151341752306,
					"hidden" : 1,
					"id" : "obj-43",
					"linecount" : 2,
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 813.0, 169.0, 165.0, 43.0 ],
					"text" : ";\rmax launchbrowser $1"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-7", 0 ],
					"hidden" : 1,
					"source" : [ "obj-1", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-43", 0 ],
					"hidden" : 1,
					"source" : [ "obj-10", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-39", 0 ],
					"order" : 0,
					"source" : [ "obj-105", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-45", 0 ],
					"order" : 1,
					"source" : [ "obj-105", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-105", 0 ],
					"source" : [ "obj-106", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-105", 2 ],
					"source" : [ "obj-12", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-35", 0 ],
					"hidden" : 1,
					"source" : [ "obj-18", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-36", 0 ],
					"hidden" : 1,
					"source" : [ "obj-18", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"hidden" : 1,
					"source" : [ "obj-2", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-45", 0 ],
					"hidden" : 1,
					"source" : [ "obj-2", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-106", 0 ],
					"hidden" : 1,
					"order" : 1,
					"source" : [ "obj-20", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-18", 1 ],
					"hidden" : 1,
					"order" : 0,
					"source" : [ "obj-20", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-105", 1 ],
					"midpoints" : [ 164.5, 304.5, 232.0, 304.5 ],
					"order" : 1,
					"source" : [ "obj-22", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-12", 0 ],
					"midpoints" : [ 164.5, 304.5, 299.5, 304.5 ],
					"order" : 0,
					"source" : [ "obj-22", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"hidden" : 1,
					"source" : [ "obj-23", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"hidden" : 1,
					"source" : [ "obj-24", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"hidden" : 1,
					"source" : [ "obj-25", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"hidden" : 1,
					"source" : [ "obj-26", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"hidden" : 1,
					"source" : [ "obj-28", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"hidden" : 1,
					"source" : [ "obj-29", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-45", 0 ],
					"midpoints" : [ 370.5, 424.619720500000085, 164.5, 424.619720500000085 ],
					"source" : [ "obj-31", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-8", 0 ],
					"hidden" : 1,
					"source" : [ "obj-31", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-45", 0 ],
					"hidden" : 1,
					"source" : [ "obj-32", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"order" : 0,
					"source" : [ "obj-33", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-52", 0 ],
					"order" : 1,
					"source" : [ "obj-33", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-44", 0 ],
					"hidden" : 1,
					"source" : [ "obj-34", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-45", 0 ],
					"midpoints" : [ 255.0, 424.619720500000085, 164.5, 424.619720500000085 ],
					"source" : [ "obj-34", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-45", 0 ],
					"hidden" : 1,
					"source" : [ "obj-35", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-45", 0 ],
					"hidden" : 1,
					"source" : [ "obj-36", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-51", 0 ],
					"order" : 0,
					"source" : [ "obj-45", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-52", 1 ],
					"order" : 1,
					"source" : [ "obj-45", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-45", 0 ],
					"midpoints" : [ 588.5, 424.619720500000085, 164.5, 424.619720500000085 ],
					"source" : [ "obj-54", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-54", 0 ],
					"source" : [ "obj-55", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-18", 0 ],
					"source" : [ "obj-58", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-55", 0 ],
					"hidden" : 1,
					"source" : [ "obj-59", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"midpoints" : [ 615.5, 279.0, 423.0, 279.0, 423.0, 236.0, 164.5, 236.0 ],
					"source" : [ "obj-7", 0 ]
				}

			}
 ],
		"parameters" : 		{
			"obj-1" : [ "live.dial[3]", "floor", 0 ],
			"obj-33::obj-43" : [ "live.gain~[1]", "live.gain~[1]", 0 ],
			"obj-58" : [ "live.dial", "sensitivity", 0 ],
			"obj-59" : [ "live.dial[1]", "lockout", 0 ],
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
			"name" : "snippet-message001",
			"objects" : "message, panel, attrui, fluid.ampfeature~, gen~, prepend, mstosamps~, comment, getattr, live.scope~, multislider, ezdac~, live.dial, jpatcher, dbtoa~, selector~, +, umenu",
			"tags" : "audio, m4l, gen",
			"description" : "939 x 965, containing 37 objects",
			"image" : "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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
	}

}
