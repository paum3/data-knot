{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 8,
			"minor" : 6,
			"revision" : 4,
			"architecture" : "x64",
			"modernui" : 1
		}
,
		"classnamespace" : "box",
		"rect" : [ 297.0, 128.0, 539.0, 436.0 ],
		"bglocked" : 0,
		"openinpresentation" : 0,
		"default_fontsize" : 12.0,
		"default_fontface" : 0,
		"default_fontname" : "Arial",
		"gridonopen" : 1,
		"gridsize" : [ 15.0, 15.0 ],
		"gridsnaponopen" : 1,
		"objectsnaponopen" : 1,
		"statusbarvisible" : 2,
		"toolbarvisible" : 1,
		"lefttoolbarpinned" : 0,
		"toptoolbarpinned" : 0,
		"righttoolbarpinned" : 0,
		"bottomtoolbarpinned" : 0,
		"toolbars_unpinned_last_save" : 0,
		"tallnewobj" : 0,
		"boxanimatetime" : 200,
		"enablehscroll" : 1,
		"enablevscroll" : 1,
		"devicewidth" : 0.0,
		"description" : "",
		"digest" : "",
		"tags" : "",
		"style" : "",
		"subpatcher_template" : "",
		"assistshowspatchername" : 0,
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-33",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 8,
							"minor" : 6,
							"revision" : 4,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "dsp.gen",
						"rect" : [ 59.0, 106.0, 156.0, 191.0 ],
						"bglocked" : 0,
						"openinpresentation" : 0,
						"default_fontsize" : 12.0,
						"default_fontface" : 0,
						"default_fontname" : "Arial",
						"gridonopen" : 1,
						"gridsize" : [ 15.0, 15.0 ],
						"gridsnaponopen" : 1,
						"objectsnaponopen" : 1,
						"statusbarvisible" : 2,
						"toolbarvisible" : 1,
						"lefttoolbarpinned" : 0,
						"toptoolbarpinned" : 0,
						"righttoolbarpinned" : 0,
						"bottomtoolbarpinned" : 0,
						"toolbars_unpinned_last_save" : 0,
						"tallnewobj" : 0,
						"boxanimatetime" : 200,
						"enablehscroll" : 1,
						"enablevscroll" : 1,
						"devicewidth" : 0.0,
						"description" : "",
						"digest" : "",
						"tags" : "",
						"style" : "",
						"subpatcher_template" : "",
						"assistshowspatchername" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-5",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 42.0, 126.0, 35.0, 22.0 ],
									"text" : "out 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-1",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 42.0, 23.0, 28.0, 22.0 ],
									"text" : "in 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 42.0, 74.0, 57.0, 22.0 ],
									"text" : "* sqrt1_2"
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-3", 0 ],
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-5", 0 ],
									"source" : [ "obj-3", 0 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 323.5, 138.0, 36.0, 22.0 ],
					"text" : "gen~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-32",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 8,
							"minor" : 6,
							"revision" : 4,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "dsp.gen",
						"rect" : [ 59.0, 106.0, 156.0, 191.0 ],
						"bglocked" : 0,
						"openinpresentation" : 0,
						"default_fontsize" : 12.0,
						"default_fontface" : 0,
						"default_fontname" : "Arial",
						"gridonopen" : 1,
						"gridsize" : [ 15.0, 15.0 ],
						"gridsnaponopen" : 1,
						"objectsnaponopen" : 1,
						"statusbarvisible" : 2,
						"toolbarvisible" : 1,
						"lefttoolbarpinned" : 0,
						"toptoolbarpinned" : 0,
						"righttoolbarpinned" : 0,
						"bottomtoolbarpinned" : 0,
						"toolbars_unpinned_last_save" : 0,
						"tallnewobj" : 0,
						"boxanimatetime" : 200,
						"enablehscroll" : 1,
						"enablevscroll" : 1,
						"devicewidth" : 0.0,
						"description" : "",
						"digest" : "",
						"tags" : "",
						"style" : "",
						"subpatcher_template" : "",
						"assistshowspatchername" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-5",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 42.0, 126.0, 35.0, 22.0 ],
									"text" : "out 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-1",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 42.0, 23.0, 28.0, 22.0 ],
									"text" : "in 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 42.0, 74.0, 57.0, 22.0 ],
									"text" : "* sqrt1_2"
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-3", 0 ],
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-5", 0 ],
									"source" : [ "obj-3", 0 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 433.0, 331.0, 36.0, 22.0 ],
					"text" : "gen~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-31",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 8,
							"minor" : 6,
							"revision" : 4,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "dsp.gen",
						"rect" : [ 59.0, 106.0, 156.0, 191.0 ],
						"bglocked" : 0,
						"openinpresentation" : 0,
						"default_fontsize" : 12.0,
						"default_fontface" : 0,
						"default_fontname" : "Arial",
						"gridonopen" : 1,
						"gridsize" : [ 15.0, 15.0 ],
						"gridsnaponopen" : 1,
						"objectsnaponopen" : 1,
						"statusbarvisible" : 2,
						"toolbarvisible" : 1,
						"lefttoolbarpinned" : 0,
						"toptoolbarpinned" : 0,
						"righttoolbarpinned" : 0,
						"bottomtoolbarpinned" : 0,
						"toolbars_unpinned_last_save" : 0,
						"tallnewobj" : 0,
						"boxanimatetime" : 200,
						"enablehscroll" : 1,
						"enablevscroll" : 1,
						"devicewidth" : 0.0,
						"description" : "",
						"digest" : "",
						"tags" : "",
						"style" : "",
						"subpatcher_template" : "",
						"assistshowspatchername" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-5",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 42.0, 126.0, 35.0, 22.0 ],
									"text" : "out 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-1",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 42.0, 23.0, 28.0, 22.0 ],
									"text" : "in 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 42.0, 74.0, 57.0, 22.0 ],
									"text" : "* sqrt1_2"
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-3", 0 ],
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-5", 0 ],
									"source" : [ "obj-3", 0 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 335.0, 331.0, 36.0, 22.0 ],
					"text" : "gen~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-29",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 8,
							"minor" : 6,
							"revision" : 4,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "dsp.gen",
						"rect" : [ 59.0, 106.0, 156.0, 191.0 ],
						"bglocked" : 0,
						"openinpresentation" : 0,
						"default_fontsize" : 12.0,
						"default_fontface" : 0,
						"default_fontname" : "Arial",
						"gridonopen" : 1,
						"gridsize" : [ 15.0, 15.0 ],
						"gridsnaponopen" : 1,
						"objectsnaponopen" : 1,
						"statusbarvisible" : 2,
						"toolbarvisible" : 1,
						"lefttoolbarpinned" : 0,
						"toptoolbarpinned" : 0,
						"righttoolbarpinned" : 0,
						"bottomtoolbarpinned" : 0,
						"toolbars_unpinned_last_save" : 0,
						"tallnewobj" : 0,
						"boxanimatetime" : 200,
						"enablehscroll" : 1,
						"enablevscroll" : 1,
						"devicewidth" : 0.0,
						"description" : "",
						"digest" : "",
						"tags" : "",
						"style" : "",
						"subpatcher_template" : "",
						"assistshowspatchername" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-5",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 42.0, 126.0, 35.0, 22.0 ],
									"text" : "out 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-1",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 42.0, 23.0, 28.0, 22.0 ],
									"text" : "in 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 42.0, 74.0, 57.0, 22.0 ],
									"text" : "* sqrt1_2"
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-3", 0 ],
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-5", 0 ],
									"source" : [ "obj-3", 0 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 227.0, 331.0, 36.0, 22.0 ],
					"text" : "gen~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-30",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 48.0, 236.0, 38.0, 20.0 ],
					"text" : "curve"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-28",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 90.0, 235.0, 35.0, 22.0 ],
					"saved_object_attributes" : 					{
						"attr_comment" : ""
					}
,
					"text" : "in~ 4"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-27",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 8,
							"minor" : 6,
							"revision" : 4,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "dsp.gen",
						"rect" : [ 256.0, 207.0, 548.0, 448.0 ],
						"bglocked" : 0,
						"openinpresentation" : 0,
						"default_fontsize" : 12.0,
						"default_fontface" : 0,
						"default_fontname" : "Arial",
						"gridonopen" : 1,
						"gridsize" : [ 15.0, 15.0 ],
						"gridsnaponopen" : 1,
						"objectsnaponopen" : 1,
						"statusbarvisible" : 2,
						"toolbarvisible" : 1,
						"lefttoolbarpinned" : 0,
						"toptoolbarpinned" : 0,
						"righttoolbarpinned" : 0,
						"bottomtoolbarpinned" : 0,
						"toolbars_unpinned_last_save" : 0,
						"tallnewobj" : 0,
						"boxanimatetime" : 200,
						"enablehscroll" : 1,
						"enablevscroll" : 1,
						"devicewidth" : 0.0,
						"description" : "",
						"digest" : "",
						"tags" : "",
						"style" : "",
						"subpatcher_template" : "",
						"assistshowspatchername" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-11",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 35.0, 383.0, 35.0, 22.0 ],
									"text" : "out 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 316.0, 34.0, 22.0, 22.0 ],
									"text" : "10"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-2",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 316.0, 78.0, 71.0, 22.0 ],
									"text" : "pow"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-6",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 35.0, 339.0, 87.0, 22.0 ],
									"text" : "expr in1 * 2 - 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-26",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 316.0, 121.0, 25.0, 22.0 ],
									"text" : "!/ 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-25",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 264.0, 165.0, 123.0, 22.0 ],
									"text" : "switch"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-24",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 35.0, 252.0, 64.0, 22.0 ],
									"text" : "^^"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-21",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 80.0, 121.0, 26.0, 22.0 ],
									"text" : "< 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-20",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 368.0, 34.0, 28.0, 22.0 ],
									"text" : "in 2"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-19",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 423.0, 252.0, 26.0, 22.0 ],
									"text" : "!- 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-18",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 423.0, 209.0, 77.0, 22.0 ],
									"text" : "pow"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-17",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 35.0, 209.0, 26.0, 22.0 ],
									"text" : "> 0"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-16",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 35.0, 296.0, 407.0, 22.0 ],
									"text" : "switch"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-14",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 35.0, 165.0, 35.0, 22.0 ],
									"text" : "delta"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-13",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 229.0, 252.0, 54.0, 22.0 ],
									"text" : "pow"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-10",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 423.0, 165.0, 26.0, 22.0 ],
									"text" : "!- 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-1",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 35.0, 34.0, 28.0, 22.0 ],
									"text" : "in 1"
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-10", 0 ],
									"midpoints" : [ 44.5, 66.9375, 432.5, 66.9375 ],
									"order" : 0,
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-13", 0 ],
									"midpoints" : [ 44.5, 88.5625, 238.5, 88.5625 ],
									"order" : 1,
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-14", 0 ],
									"order" : 2,
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-18", 0 ],
									"source" : [ "obj-10", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-16", 1 ],
									"source" : [ "obj-13", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-17", 0 ],
									"source" : [ "obj-14", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-6", 0 ],
									"source" : [ "obj-16", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-24", 0 ],
									"source" : [ "obj-17", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-19", 0 ],
									"source" : [ "obj-18", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-16", 2 ],
									"source" : [ "obj-19", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-21", 0 ],
									"midpoints" : [ 325.5, 109.9375, 89.5, 109.9375 ],
									"order" : 2,
									"source" : [ "obj-2", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-25", 2 ],
									"midpoints" : [ 325.5, 110.75, 377.5, 110.75 ],
									"order" : 0,
									"source" : [ "obj-2", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-26", 0 ],
									"order" : 1,
									"source" : [ "obj-2", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-2", 1 ],
									"source" : [ "obj-20", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-24", 1 ],
									"order" : 1,
									"source" : [ "obj-21", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-25", 0 ],
									"midpoints" : [ 89.5, 153.5625, 273.5, 153.5625 ],
									"order" : 0,
									"source" : [ "obj-21", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-16", 0 ],
									"source" : [ "obj-24", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-13", 1 ],
									"order" : 1,
									"source" : [ "obj-25", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-18", 1 ],
									"midpoints" : [ 273.5, 197.1875, 490.5, 197.1875 ],
									"order" : 0,
									"source" : [ "obj-25", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-25", 1 ],
									"source" : [ "obj-26", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-2", 0 ],
									"source" : [ "obj-3", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-11", 0 ],
									"source" : [ "obj-6", 0 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 34.0, 283.0, 75.0, 22.0 ],
					"text" : "gen~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-25",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 135.0, 258.0, 35.0, 20.0 ],
					"text" : "to air"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-26",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 135.0, 283.0, 35.0, 22.0 ],
					"saved_object_attributes" : 					{
						"attr_comment" : ""
					}
,
					"text" : "in~ 7"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-17",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 325.0, 20.0, 33.0, 20.0 ],
					"text" : "sync"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-24",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 324.0, 42.0, 35.0, 22.0 ],
					"saved_object_attributes" : 					{
						"attr_comment" : ""
					}
,
					"text" : "in~ 6"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-9",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 271.0, 380.0, 34.0, 20.0 ],
					"text" : "pmw"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-14",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 227.0, 379.0, 42.0, 22.0 ],
					"saved_object_attributes" : 					{
						"attr_comment" : ""
					}
,
					"text" : "out~ 3"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-6",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 477.0, 380.0, 31.0, 20.0 ],
					"text" : "saw"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-7",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 433.0, 379.0, 42.0, 22.0 ],
					"text" : "out~ 4"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-3",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 379.0, 380.0, 31.0, 20.0 ],
					"text" : "sine"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-1",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 335.0, 379.0, 42.0, 22.0 ],
					"saved_object_attributes" : 					{
						"attr_comment" : ""
					}
,
					"text" : "out~ 5"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-5",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 367.5, 188.0, 45.0, 20.0 ],
					"text" : "square"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-4",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 78.0, 380.0, 49.0, 20.0 ],
					"text" : "formant"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-2",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 201.0, 20.0, 81.0, 20.0 ],
					"text" : "wave/formant"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-23",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 227.0, 42.0, 28.0, 22.0 ],
					"text" : "in 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-21",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 227.0, 283.0, 55.0, 22.0 ],
					"text" : "change~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-20",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 323.5, 187.0, 42.0, 22.0 ],
					"text" : "out~ 2"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-19",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 34.0, 379.0, 42.0, 22.0 ],
					"text" : "out~ 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-16",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 190.5, 258.0, 22.0, 20.0 ],
					"text" : "air"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-18",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 184.0, 283.0, 35.0, 22.0 ],
					"saved_object_attributes" : 					{
						"attr_comment" : ""
					}
,
					"text" : "in~ 5"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-13",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 188.0, 139.0, 39.0, 20.0 ],
					"text" : "barrel"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-15",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 151.0, 138.0, 35.0, 22.0 ],
					"text" : "in~ 3"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-12",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 124.0, 20.0, 49.0, 20.0 ],
					"text" : "formant"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-11",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 131.0, 42.0, 35.0, 22.0 ],
					"text" : "in~ 2"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-10",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 25.0, 20.0, 61.0, 20.0 ],
					"text" : "frequency"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-8",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 34.0, 42.0, 35.0, 22.0 ],
					"text" : "in~ 1"
				}

			}
, 			{
				"box" : 				{
					"fontname" : "Arial",
					"fontsize" : 12.0,
					"id" : "obj-22",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 3,
					"outlettype" : [ "signal", "signal", "signal" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 8,
							"minor" : 6,
							"revision" : 4,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "dsp.gen",
						"rect" : [ 227.0, 115.0, 1229.0, 1078.0 ],
						"bglocked" : 0,
						"openinpresentation" : 0,
						"default_fontsize" : 12.0,
						"default_fontface" : 0,
						"default_fontname" : "Arial",
						"gridonopen" : 1,
						"gridsize" : [ 15.0, 15.0 ],
						"gridsnaponopen" : 1,
						"objectsnaponopen" : 1,
						"statusbarvisible" : 2,
						"toolbarvisible" : 1,
						"lefttoolbarpinned" : 0,
						"toptoolbarpinned" : 0,
						"righttoolbarpinned" : 0,
						"bottomtoolbarpinned" : 0,
						"toolbars_unpinned_last_save" : 0,
						"tallnewobj" : 0,
						"boxanimatetime" : 200,
						"enablehscroll" : 1,
						"enablevscroll" : 1,
						"devicewidth" : 0.0,
						"description" : "",
						"digest" : "",
						"tags" : "",
						"style" : "",
						"subpatcher_template" : "",
						"assistshowspatchername" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 12.0,
									"id" : "obj-7",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 766.0, 1025.0, 93.0, 22.0 ],
									"text" : "out 3 saw:audio"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-6",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 766.0, 984.0, 87.0, 22.0 ],
									"text" : "expr in1 * 2 - 1"
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 12.0,
									"id" : "obj-1",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 586.0, 1025.0, 135.0, 22.0 ],
									"text" : "out 2 squinewave:audio"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-15",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 586.0, 947.0, 26.0, 22.0 ],
									"text" : "* pi"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-12",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 586.0, 984.0, 27.0, 22.0 ],
									"text" : "cos"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-2",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 60.0, 361.666666666666686, 27.0, 22.0 ],
									"text" : "* -1"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-5",
									"linecount" : 6,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 627.0, 22.0, 569.0, 87.0 ],
									"text" : "// Rewritten and rewritten re-implementation of the CSound squinewave by Rasmus Ekman\n// https://csound.com/docs/manual/squinewave.html\n// first re-implemented in gen~ by Volker Bohm\n// https://cycling74.com/forums/ann-squinewave-bandlimited-oscil-with-morphing-waveform-and-hardsync\n// This version by graham wakefield 2020\n// Stripped back and adapted to triangle core version by Rodrigo Constanzo 2024"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-82",
									"linecount" : 3,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 449.0, 925.0, 99.0, 47.0 ],
									"text" : "switch between two segments at transition point"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-80",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 220.0, 947.0, 227.0, 22.0 ],
									"text" : "?"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-79",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 220.0, 919.0, 45.0, 22.0 ],
									"text" : "<="
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-78",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 488.0, 891.0, 174.0, 20.0 ],
									"text" : "falling shape"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-77",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 428.0, 891.0, 56.0, 22.0 ],
									"text" : "!- 1"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-76",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 488.0, 863.0, 185.0, 20.0 ],
									"text" : "and clamp for square section of it"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-75",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 428.0, 863.0, 61.0, 22.0 ],
									"text" : "clamp 0 1"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-74",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 324.0, 863.0, 61.0, 22.0 ],
									"text" : "clamp 0 1"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-73",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 488.0, 836.0, 174.0, 20.0 ],
									"text" : "spread phase over ramp width"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-72",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 476.0, 784.0, 178.0, 33.0 ],
									"text" : "shift phasor to commence at transition point for 2nd segment"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-70",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 428.0, 794.0, 46.0, 22.0 ],
									"text" : "-"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-69",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 428.0, 836.0, 32.0, 22.0 ],
									"text" : "/"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-68",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 324.0, 836.0, 32.0, 22.0 ],
									"text" : "/"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-67",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 278.0, 704.0, 26.0, 22.0 ],
									"text" : "!- 1"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-66",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 246.0, 736.0, 51.0, 22.0 ],
									"text" : "clamp"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-65",
									"linecount" : 3,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 459.0, 714.0, 191.0, 47.0 ],
									"text" : "derive the *actual* (limited) midpoint-phase between the two segments"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-63",
									"linecount" : 3,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 498.0, 631.0, 175.0, 47.0 ],
									"text" : "clamp the rising & falling segment widths according to the min frequency-limited width"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-59",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 441.0, 653.0, 51.0, 22.0 ],
									"text" : "clamp"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-58",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 337.0, 653.0, 51.0, 22.0 ],
									"text" : "clamp"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-57",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 369.0, 617.0, 26.0, 22.0 ],
									"text" : "!- 1"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-55",
									"linecount" : 6,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 422.0, 342.0, 365.0, 87.0 ],
									"text" : "very high frequencies would require very fast ramps, which can alias even when cosine-smoothed. to avoid this, we limit the maximum slope of any segment. this implies limiting the duration (pulse width) of any ramp segment. that is, overly-sharp transitions will be stretched back out. as we approach the limit, the waveform will become sinusoidal regardless the skew/squareness"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-52",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 353.0, 398.0, 71.0, 22.0 ],
									"text" : "clamp 0 0.5"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-51",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 353.0, 370.0, 33.0, 22.0 ],
									"text" : "* 0.5"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-50",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 353.0, 342.0, 57.0, 22.0 ],
									"text" : "/ freqlimit"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-49",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 422.0, 264.0, 61.0, 22.0 ],
									"text" : "mix 0.999"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-48",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 353.0, 294.0, 88.0, 22.0 ],
									"text" : "?"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-47",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 464.0, 230.0, 68.0, 22.0 ],
									"text" : "history freq"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-46",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 353.0, 264.0, 30.0, 22.0 ],
									"text" : ">"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-45",
									"linecount" : 7,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 531.0, 230.0, 234.0, 100.0 ],
									"text" : "in reality, frequency may be modulating, so we put a little smoothing here. in particular, aliasing can happen if we underestimate frequency, so we allow it to rise immediately but fall slowly. this will handle even quite sudden changes of frequency, including changes of direction"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-43",
									"linecount" : 3,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 430.0, 170.0, 119.0, 47.0 ],
									"text" : "infer absolute instantaneous frequency from delta"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-42",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 353.0, 192.0, 28.0, 22.0 ],
									"text" : "abs"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-41",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 353.0, 149.0, 76.0, 22.0 ],
									"text" : "* samplerate"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-40",
									"linecount" : 4,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 430.0, 100.0, 151.0, 60.0 ],
									"text" : "wrap this delta, so that we get the same slope value even when input phase wraps from 1->0 (or 0->1) "
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-38",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 391.0, 63.0, 178.0, 33.0 ],
									"text" : "phase change frame-to-frame (ramp slope per frame)"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-36",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 353.0, 106.0, 79.0, 22.0 ],
									"text" : "wrap -0.5 0.5"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-35",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 353.0, 63.0, 35.0, 22.0 ],
									"text" : "delta"
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 12.0,
									"id" : "obj-34",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 220.0, 22.0, 179.0, 22.0 ],
									"text" : "in 1 @comment phasor:unipolar"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-33",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 441.0, 521.0, 26.0, 22.0 ],
									"text" : "!- 1"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-30",
									"linecount" : 4,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 483.0, 521.0, 225.0, 60.0 ],
									"text" : "derive the fractions of a period occupied by the rising & falling segments, \n\nalso taking into account the squareness"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-28",
									"linecount" : 6,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 102.0, 408.0, 115.0, 87.0 ],
									"text" : "convert skew to desired pulsewidth: this marks the boundary between the two halves of the waveform"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-22",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 60.0, 439.000000000000057, 36.0, 22.0 ],
									"text" : "!- 0.5"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-21",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 60.0, 400.333333333333371, 33.0, 22.0 ],
									"text" : "* 0.5"
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 12.0,
									"id" : "obj-20",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 60.0, 324.0, 260.0, 22.0 ],
									"text" : "in 2 @comment skew:bipolar @min -1 @max 1"
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-13",
									"linecount" : 5,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 822.0, 342.0, 369.0, 74.0 ],
									"text" : "This parameter sets the frequency at which the waveform becomes a pure sine, regardless of desired shape. Increasing this parameter will introduce more non-bandlimited aliasing noise; decreasing this parameter sounds a bit like a low pass filter over the oscillator. Samplerate/20 sounds like a reasonable compromise."
								}

							}
, 							{
								"box" : 								{
									"fontsize" : 12.0,
									"id" : "obj-9",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 822.0, 314.0, 333.0, 22.0 ],
									"text" : "param freqlimit samplerate @min 0.00001 @max samplerate"
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 12.0,
									"id" : "obj-4",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 220.0, 1025.0, 111.0, 22.0 ],
									"text" : "out 1 triangle:audio"
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-1", 0 ],
									"source" : [ "obj-12", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-12", 0 ],
									"source" : [ "obj-15", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-21", 0 ],
									"source" : [ "obj-2", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-2", 0 ],
									"source" : [ "obj-20", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-22", 0 ],
									"source" : [ "obj-21", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"color" : [ 0.0, 0.643394768238068, 0.716167688369751, 1.0 ],
									"destination" : [ "obj-33", 0 ],
									"midpoints" : [ 69.5, 504.25, 450.5, 504.25 ],
									"order" : 0,
									"source" : [ "obj-22", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"color" : [ 0.0, 0.643394768238068, 0.716167688369751, 1.0 ],
									"destination" : [ "obj-58", 0 ],
									"midpoints" : [ 69.5, 507.25, 346.5, 507.25 ],
									"order" : 1,
									"source" : [ "obj-22", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"color" : [ 0.0, 0.643394768238068, 0.716167688369751, 1.0 ],
									"destination" : [ "obj-66", 0 ],
									"midpoints" : [ 69.5, 510.25, 255.5, 510.25 ],
									"order" : 2,
									"source" : [ "obj-22", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-59", 0 ],
									"source" : [ "obj-33", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"color" : [ 0.779206395149231, 0.0, 0.0, 1.0 ],
									"destination" : [ "obj-35", 0 ],
									"midpoints" : [ 229.5, 52.0, 362.5, 52.0 ],
									"order" : 1,
									"source" : [ "obj-34", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"color" : [ 0.779206395149231, 0.0, 0.0, 1.0 ],
									"destination" : [ "obj-68", 0 ],
									"midpoints" : [ 229.5, 786.5, 333.5, 786.5 ],
									"order" : 2,
									"source" : [ "obj-34", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"color" : [ 0.779206395149231, 0.0, 0.0, 1.0 ],
									"destination" : [ "obj-70", 0 ],
									"midpoints" : [ 229.5, 785.5, 437.5, 785.5 ],
									"order" : 0,
									"source" : [ "obj-34", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"color" : [ 0.779206395149231, 0.0, 0.0, 1.0 ],
									"destination" : [ "obj-79", 0 ],
									"order" : 3,
									"source" : [ "obj-34", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-36", 0 ],
									"source" : [ "obj-35", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-41", 0 ],
									"source" : [ "obj-36", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-42", 0 ],
									"source" : [ "obj-41", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-46", 0 ],
									"order" : 2,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-48", 1 ],
									"order" : 1,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-49", 0 ],
									"order" : 0,
									"source" : [ "obj-42", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-48", 0 ],
									"source" : [ "obj-46", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-46", 1 ],
									"order" : 1,
									"source" : [ "obj-47", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-49", 1 ],
									"order" : 0,
									"source" : [ "obj-47", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-50", 0 ],
									"source" : [ "obj-48", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-48", 2 ],
									"source" : [ "obj-49", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-51", 0 ],
									"source" : [ "obj-50", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-52", 0 ],
									"source" : [ "obj-51", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-57", 0 ],
									"midpoints" : [ 362.5, 610.0, 378.5, 610.0 ],
									"order" : 1,
									"source" : [ "obj-52", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-58", 1 ],
									"order" : 2,
									"source" : [ "obj-52", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-59", 1 ],
									"midpoints" : [ 362.5, 611.0, 466.5, 611.0 ],
									"order" : 0,
									"source" : [ "obj-52", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-58", 2 ],
									"order" : 1,
									"source" : [ "obj-57", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-59", 2 ],
									"midpoints" : [ 378.5, 646.0, 482.5, 646.0 ],
									"order" : 0,
									"source" : [ "obj-57", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-66", 1 ],
									"midpoints" : [ 346.5, 687.0, 271.5, 687.0 ],
									"order" : 1,
									"source" : [ "obj-58", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-68", 1 ],
									"order" : 0,
									"source" : [ "obj-58", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-67", 0 ],
									"midpoints" : [ 450.5, 696.5, 287.5, 696.5 ],
									"order" : 1,
									"source" : [ "obj-59", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-69", 1 ],
									"order" : 0,
									"source" : [ "obj-59", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 0 ],
									"source" : [ "obj-6", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"color" : [ 0.0, 0.748078107833862, 0.0, 1.0 ],
									"destination" : [ "obj-70", 1 ],
									"midpoints" : [ 255.5, 770.5, 464.5, 770.5 ],
									"order" : 0,
									"source" : [ "obj-66", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"color" : [ 0.0, 0.748078107833862, 0.0, 1.0 ],
									"destination" : [ "obj-79", 1 ],
									"order" : 1,
									"source" : [ "obj-66", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-66", 2 ],
									"source" : [ "obj-67", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-74", 0 ],
									"source" : [ "obj-68", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-75", 0 ],
									"source" : [ "obj-69", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-69", 0 ],
									"source" : [ "obj-70", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-80", 1 ],
									"source" : [ "obj-74", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-6", 0 ],
									"midpoints" : [ 437.5, 888.0, 775.5, 888.0 ],
									"order" : 0,
									"source" : [ "obj-75", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-77", 0 ],
									"order" : 1,
									"source" : [ "obj-75", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-80", 2 ],
									"source" : [ "obj-77", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-80", 0 ],
									"source" : [ "obj-79", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-15", 0 ],
									"midpoints" : [ 229.5, 979.0, 565.5, 979.0, 565.5, 936.0, 595.5, 936.0 ],
									"order" : 0,
									"source" : [ "obj-80", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-4", 0 ],
									"order" : 1,
									"source" : [ "obj-80", 0 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 34.0, 187.0, 136.0, 22.0 ],
					"text" : "gen~ @title squinewave"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-364",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 8,
							"minor" : 6,
							"revision" : 4,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 191.0, 329.0, 563.0, 509.0 ],
						"bglocked" : 0,
						"openinpresentation" : 0,
						"default_fontsize" : 12.0,
						"default_fontface" : 0,
						"default_fontname" : "Arial",
						"gridonopen" : 1,
						"gridsize" : [ 15.0, 15.0 ],
						"gridsnaponopen" : 1,
						"objectsnaponopen" : 1,
						"statusbarvisible" : 2,
						"toolbarvisible" : 1,
						"lefttoolbarpinned" : 0,
						"toptoolbarpinned" : 0,
						"righttoolbarpinned" : 0,
						"bottomtoolbarpinned" : 0,
						"toolbars_unpinned_last_save" : 0,
						"tallnewobj" : 0,
						"boxanimatetime" : 200,
						"enablehscroll" : 1,
						"enablevscroll" : 1,
						"devicewidth" : 0.0,
						"description" : "",
						"digest" : "",
						"tags" : "",
						"style" : "",
						"subpatcher_template" : "",
						"assistshowspatchername" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-4",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patcher" : 									{
										"fileversion" : 1,
										"appversion" : 										{
											"major" : 8,
											"minor" : 6,
											"revision" : 4,
											"architecture" : "x64",
											"modernui" : 1
										}
,
										"classnamespace" : "dsp.gen",
										"rect" : [ 59.0, 106.0, 156.0, 191.0 ],
										"bglocked" : 0,
										"openinpresentation" : 0,
										"default_fontsize" : 12.0,
										"default_fontface" : 0,
										"default_fontname" : "Arial",
										"gridonopen" : 1,
										"gridsize" : [ 15.0, 15.0 ],
										"gridsnaponopen" : 1,
										"objectsnaponopen" : 1,
										"statusbarvisible" : 2,
										"toolbarvisible" : 1,
										"lefttoolbarpinned" : 0,
										"toptoolbarpinned" : 0,
										"righttoolbarpinned" : 0,
										"bottomtoolbarpinned" : 0,
										"toolbars_unpinned_last_save" : 0,
										"tallnewobj" : 0,
										"boxanimatetime" : 200,
										"enablehscroll" : 1,
										"enablevscroll" : 1,
										"devicewidth" : 0.0,
										"description" : "",
										"digest" : "",
										"tags" : "",
										"style" : "",
										"subpatcher_template" : "",
										"assistshowspatchername" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-5",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 42.0, 126.0, 35.0, 22.0 ],
													"text" : "out 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-1",
													"maxclass" : "newobj",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 42.0, 23.0, 28.0, 22.0 ],
													"text" : "in 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-3",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 42.0, 74.0, 57.0, 22.0 ],
													"text" : "* sqrt1_2"
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-3", 0 ],
													"source" : [ "obj-1", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-5", 0 ],
													"source" : [ "obj-3", 0 ]
												}

											}
 ]
									}
,
									"patching_rect" : [ 35.0, 387.0, 36.0, 22.0 ],
									"text" : "gen~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-13",
									"maxclass" : "newobj",
									"numinlets" : 6,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 90.0, 288.0, 104.0, 22.0 ],
									"text" : "scale~ -1 1 1 0.25"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-12",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 35.0, 338.0, 74.0, 22.0 ],
									"text" : "*~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-10",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 200.0, 338.0, 74.0, 22.0 ],
									"text" : "*~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-9",
									"maxclass" : "newobj",
									"numinlets" : 6,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 255.0, 288.0, 104.0, 22.0 ],
									"text" : "scale~ -1 1 0.25 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-55",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 68.0, 438.0, 58.0, 20.0 ],
									"text" : "audio out"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-53",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 415.0, 39.0, 65.0, 20.0 ],
									"text" : "air amount"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-51",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 68.0, 44.0, 51.0, 20.0 ],
									"text" : "audio in"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-49",
									"maxclass" : "newobj",
									"numinlets" : 0,
									"numoutlets" : 0,
									"patcher" : 									{
										"fileversion" : 1,
										"appversion" : 										{
											"major" : 8,
											"minor" : 6,
											"revision" : 4,
											"architecture" : "x64",
											"modernui" : 1
										}
,
										"classnamespace" : "box",
										"rect" : [ 59.0, 104.0, 308.0, 340.0 ],
										"bglocked" : 0,
										"openinpresentation" : 0,
										"default_fontsize" : 12.0,
										"default_fontface" : 0,
										"default_fontname" : "Arial",
										"gridonopen" : 1,
										"gridsize" : [ 15.0, 15.0 ],
										"gridsnaponopen" : 1,
										"objectsnaponopen" : 1,
										"statusbarvisible" : 2,
										"toolbarvisible" : 1,
										"lefttoolbarpinned" : 0,
										"toptoolbarpinned" : 0,
										"righttoolbarpinned" : 0,
										"bottomtoolbarpinned" : 0,
										"toolbars_unpinned_last_save" : 0,
										"tallnewobj" : 0,
										"boxanimatetime" : 200,
										"enablehscroll" : 1,
										"enablevscroll" : 1,
										"devicewidth" : 0.0,
										"description" : "",
										"digest" : "",
										"tags" : "",
										"style" : "",
										"subpatcher_template" : "",
										"assistshowspatchername" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-48",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "bang" ],
													"patching_rect" : [ 33.166666666666742, 72.0, 58.0, 22.0 ],
													"text" : "loadbang"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-40",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 3,
													"outlettype" : [ "bang", "bang", "int" ],
													"patching_rect" : [ 33.166666666666742, 117.0, 47.0, 22.0 ],
													"text" : "uzi 512"
												}

											}
, 											{
												"box" : 												{
													"coll_data" : 													{
														"count" : 512,
														"data" : [ 															{
																"key" : 1,
																"value" : [ 1.0 ]
															}
, 															{
																"key" : 2,
																"value" : [ 0.99412915851272 ]
															}
, 															{
																"key" : 3,
																"value" : [ 0.98825831702544 ]
															}
, 															{
																"key" : 4,
																"value" : [ 0.98238747553816 ]
															}
, 															{
																"key" : 5,
																"value" : [ 0.976516634050881 ]
															}
, 															{
																"key" : 6,
																"value" : [ 0.970645792563601 ]
															}
, 															{
																"key" : 7,
																"value" : [ 0.964774951076321 ]
															}
, 															{
																"key" : 8,
																"value" : [ 0.958904109589041 ]
															}
, 															{
																"key" : 9,
																"value" : [ 0.953033268101761 ]
															}
, 															{
																"key" : 10,
																"value" : [ 0.947162426614481 ]
															}
, 															{
																"key" : 11,
																"value" : [ 0.941291585127202 ]
															}
, 															{
																"key" : 12,
																"value" : [ 0.935420743639922 ]
															}
, 															{
																"key" : 13,
																"value" : [ 0.929549902152642 ]
															}
, 															{
																"key" : 14,
																"value" : [ 0.923679060665362 ]
															}
, 															{
																"key" : 15,
																"value" : [ 0.917808219178082 ]
															}
, 															{
																"key" : 16,
																"value" : [ 0.911937377690802 ]
															}
, 															{
																"key" : 17,
																"value" : [ 0.906066536203523 ]
															}
, 															{
																"key" : 18,
																"value" : [ 0.900195694716243 ]
															}
, 															{
																"key" : 19,
																"value" : [ 0.894324853228963 ]
															}
, 															{
																"key" : 20,
																"value" : [ 0.888454011741683 ]
															}
, 															{
																"key" : 21,
																"value" : [ 0.882583170254403 ]
															}
, 															{
																"key" : 22,
																"value" : [ 0.876712328767123 ]
															}
, 															{
																"key" : 23,
																"value" : [ 0.870841487279844 ]
															}
, 															{
																"key" : 24,
																"value" : [ 0.864970645792564 ]
															}
, 															{
																"key" : 25,
																"value" : [ 0.859099804305284 ]
															}
, 															{
																"key" : 26,
																"value" : [ 0.853228962818004 ]
															}
, 															{
																"key" : 27,
																"value" : [ 0.847358121330724 ]
															}
, 															{
																"key" : 28,
																"value" : [ 0.841487279843444 ]
															}
, 															{
																"key" : 29,
																"value" : [ 0.835616438356165 ]
															}
, 															{
																"key" : 30,
																"value" : [ 0.829745596868885 ]
															}
, 															{
																"key" : 31,
																"value" : [ 0.823874755381605 ]
															}
, 															{
																"key" : 32,
																"value" : [ 0.818003913894325 ]
															}
, 															{
																"key" : 33,
																"value" : [ 0.812133072407045 ]
															}
, 															{
																"key" : 34,
																"value" : [ 0.806262230919765 ]
															}
, 															{
																"key" : 35,
																"value" : [ 0.800391389432485 ]
															}
, 															{
																"key" : 36,
																"value" : [ 0.794520547945206 ]
															}
, 															{
																"key" : 37,
																"value" : [ 0.788649706457926 ]
															}
, 															{
																"key" : 38,
																"value" : [ 0.782778864970646 ]
															}
, 															{
																"key" : 39,
																"value" : [ 0.776908023483366 ]
															}
, 															{
																"key" : 40,
																"value" : [ 0.771037181996086 ]
															}
, 															{
																"key" : 41,
																"value" : [ 0.765166340508806 ]
															}
, 															{
																"key" : 42,
																"value" : [ 0.759295499021527 ]
															}
, 															{
																"key" : 43,
																"value" : [ 0.753424657534247 ]
															}
, 															{
																"key" : 44,
																"value" : [ 0.747553816046967 ]
															}
, 															{
																"key" : 45,
																"value" : [ 0.741682974559687 ]
															}
, 															{
																"key" : 46,
																"value" : [ 0.735812133072407 ]
															}
, 															{
																"key" : 47,
																"value" : [ 0.729941291585127 ]
															}
, 															{
																"key" : 48,
																"value" : [ 0.724070450097848 ]
															}
, 															{
																"key" : 49,
																"value" : [ 0.718199608610568 ]
															}
, 															{
																"key" : 50,
																"value" : [ 0.712328767123288 ]
															}
, 															{
																"key" : 51,
																"value" : [ 0.706457925636008 ]
															}
, 															{
																"key" : 52,
																"value" : [ 0.700587084148728 ]
															}
, 															{
																"key" : 53,
																"value" : [ 0.697181996086106 ]
															}
, 															{
																"key" : 54,
																"value" : [ 0.694050880626223 ]
															}
, 															{
																"key" : 55,
																"value" : [ 0.690919765166341 ]
															}
, 															{
																"key" : 56,
																"value" : [ 0.687788649706458 ]
															}
, 															{
																"key" : 57,
																"value" : [ 0.684657534246575 ]
															}
, 															{
																"key" : 58,
																"value" : [ 0.681526418786693 ]
															}
, 															{
																"key" : 59,
																"value" : [ 0.67839530332681 ]
															}
, 															{
																"key" : 60,
																"value" : [ 0.675264187866928 ]
															}
, 															{
																"key" : 61,
																"value" : [ 0.672133072407045 ]
															}
, 															{
																"key" : 62,
																"value" : [ 0.669001956947163 ]
															}
, 															{
																"key" : 63,
																"value" : [ 0.66587084148728 ]
															}
, 															{
																"key" : 64,
																"value" : [ 0.662739726027397 ]
															}
, 															{
																"key" : 65,
																"value" : [ 0.659608610567515 ]
															}
, 															{
																"key" : 66,
																"value" : [ 0.656477495107632 ]
															}
, 															{
																"key" : 67,
																"value" : [ 0.65334637964775 ]
															}
, 															{
																"key" : 68,
																"value" : [ 0.650215264187867 ]
															}
, 															{
																"key" : 69,
																"value" : [ 0.647084148727984 ]
															}
, 															{
																"key" : 70,
																"value" : [ 0.643953033268102 ]
															}
, 															{
																"key" : 71,
																"value" : [ 0.640821917808219 ]
															}
, 															{
																"key" : 72,
																"value" : [ 0.637690802348337 ]
															}
, 															{
																"key" : 73,
																"value" : [ 0.634559686888454 ]
															}
, 															{
																"key" : 74,
																"value" : [ 0.631428571428572 ]
															}
, 															{
																"key" : 75,
																"value" : [ 0.628297455968689 ]
															}
, 															{
																"key" : 76,
																"value" : [ 0.625166340508806 ]
															}
, 															{
																"key" : 77,
																"value" : [ 0.622035225048924 ]
															}
, 															{
																"key" : 78,
																"value" : [ 0.618904109589041 ]
															}
, 															{
																"key" : 79,
																"value" : [ 0.615772994129159 ]
															}
, 															{
																"key" : 80,
																"value" : [ 0.612641878669276 ]
															}
, 															{
																"key" : 81,
																"value" : [ 0.609510763209394 ]
															}
, 															{
																"key" : 82,
																"value" : [ 0.606379647749511 ]
															}
, 															{
																"key" : 83,
																"value" : [ 0.603248532289628 ]
															}
, 															{
																"key" : 84,
																"value" : [ 0.600117416829746 ]
															}
, 															{
																"key" : 85,
																"value" : [ 0.596986301369863 ]
															}
, 															{
																"key" : 86,
																"value" : [ 0.593855185909981 ]
															}
, 															{
																"key" : 87,
																"value" : [ 0.590724070450098 ]
															}
, 															{
																"key" : 88,
																"value" : [ 0.587592954990215 ]
															}
, 															{
																"key" : 89,
																"value" : [ 0.584461839530333 ]
															}
, 															{
																"key" : 90,
																"value" : [ 0.58133072407045 ]
															}
, 															{
																"key" : 91,
																"value" : [ 0.578199608610568 ]
															}
, 															{
																"key" : 92,
																"value" : [ 0.575068493150685 ]
															}
, 															{
																"key" : 93,
																"value" : [ 0.571937377690802 ]
															}
, 															{
																"key" : 94,
																"value" : [ 0.56880626223092 ]
															}
, 															{
																"key" : 95,
																"value" : [ 0.565675146771037 ]
															}
, 															{
																"key" : 96,
																"value" : [ 0.562544031311154 ]
															}
, 															{
																"key" : 97,
																"value" : [ 0.559412915851272 ]
															}
, 															{
																"key" : 98,
																"value" : [ 0.556281800391389 ]
															}
, 															{
																"key" : 99,
																"value" : [ 0.553150684931507 ]
															}
, 															{
																"key" : 100,
																"value" : [ 0.550019569471624 ]
															}
, 															{
																"key" : 101,
																"value" : [ 0.546888454011742 ]
															}
, 															{
																"key" : 102,
																"value" : [ 0.543757338551859 ]
															}
, 															{
																"key" : 103,
																"value" : [ 0.540626223091976 ]
															}
, 															{
																"key" : 104,
																"value" : [ 0.539060665362035 ]
															}
, 															{
																"key" : 105,
																"value" : [ 0.537886497064579 ]
															}
, 															{
																"key" : 106,
																"value" : [ 0.536712328767123 ]
															}
, 															{
																"key" : 107,
																"value" : [ 0.535538160469667 ]
															}
, 															{
																"key" : 108,
																"value" : [ 0.534363992172211 ]
															}
, 															{
																"key" : 109,
																"value" : [ 0.533189823874755 ]
															}
, 															{
																"key" : 110,
																"value" : [ 0.532015655577299 ]
															}
, 															{
																"key" : 111,
																"value" : [ 0.530841487279843 ]
															}
, 															{
																"key" : 112,
																"value" : [ 0.529667318982387 ]
															}
, 															{
																"key" : 113,
																"value" : [ 0.528493150684931 ]
															}
, 															{
																"key" : 114,
																"value" : [ 0.527318982387475 ]
															}
, 															{
																"key" : 115,
																"value" : [ 0.526144814090019 ]
															}
, 															{
																"key" : 116,
																"value" : [ 0.524970645792563 ]
															}
, 															{
																"key" : 117,
																"value" : [ 0.523796477495107 ]
															}
, 															{
																"key" : 118,
																"value" : [ 0.522622309197651 ]
															}
, 															{
																"key" : 119,
																"value" : [ 0.521448140900195 ]
															}
, 															{
																"key" : 120,
																"value" : [ 0.520273972602739 ]
															}
, 															{
																"key" : 121,
																"value" : [ 0.519099804305283 ]
															}
, 															{
																"key" : 122,
																"value" : [ 0.517925636007827 ]
															}
, 															{
																"key" : 123,
																"value" : [ 0.516751467710372 ]
															}
, 															{
																"key" : 124,
																"value" : [ 0.515577299412916 ]
															}
, 															{
																"key" : 125,
																"value" : [ 0.51440313111546 ]
															}
, 															{
																"key" : 126,
																"value" : [ 0.513228962818004 ]
															}
, 															{
																"key" : 127,
																"value" : [ 0.512054794520548 ]
															}
, 															{
																"key" : 128,
																"value" : [ 0.510880626223092 ]
															}
, 															{
																"key" : 129,
																"value" : [ 0.509706457925636 ]
															}
, 															{
																"key" : 130,
																"value" : [ 0.50853228962818 ]
															}
, 															{
																"key" : 131,
																"value" : [ 0.507358121330724 ]
															}
, 															{
																"key" : 132,
																"value" : [ 0.506183953033268 ]
															}
, 															{
																"key" : 133,
																"value" : [ 0.505009784735812 ]
															}
, 															{
																"key" : 134,
																"value" : [ 0.503835616438356 ]
															}
, 															{
																"key" : 135,
																"value" : [ 0.5026614481409 ]
															}
, 															{
																"key" : 136,
																"value" : [ 0.501487279843444 ]
															}
, 															{
																"key" : 137,
																"value" : [ 0.500313111545988 ]
															}
, 															{
																"key" : 138,
																"value" : [ 0.499138943248532 ]
															}
, 															{
																"key" : 139,
																"value" : [ 0.497964774951076 ]
															}
, 															{
																"key" : 140,
																"value" : [ 0.49679060665362 ]
															}
, 															{
																"key" : 141,
																"value" : [ 0.495616438356164 ]
															}
, 															{
																"key" : 142,
																"value" : [ 0.494442270058708 ]
															}
, 															{
																"key" : 143,
																"value" : [ 0.493268101761252 ]
															}
, 															{
																"key" : 144,
																"value" : [ 0.492093933463796 ]
															}
, 															{
																"key" : 145,
																"value" : [ 0.49091976516634 ]
															}
, 															{
																"key" : 146,
																"value" : [ 0.489745596868884 ]
															}
, 															{
																"key" : 147,
																"value" : [ 0.488571428571428 ]
															}
, 															{
																"key" : 148,
																"value" : [ 0.487397260273972 ]
															}
, 															{
																"key" : 149,
																"value" : [ 0.486223091976516 ]
															}
, 															{
																"key" : 150,
																"value" : [ 0.48504892367906 ]
															}
, 															{
																"key" : 151,
																"value" : [ 0.483874755381604 ]
															}
, 															{
																"key" : 152,
																"value" : [ 0.482700587084148 ]
															}
, 															{
																"key" : 153,
																"value" : [ 0.481526418786692 ]
															}
, 															{
																"key" : 154,
																"value" : [ 0.480352250489236 ]
															}
, 															{
																"key" : 155,
																"value" : [ 0.47945205479452 ]
															}
, 															{
																"key" : 156,
																"value" : [ 0.478669275929549 ]
															}
, 															{
																"key" : 157,
																"value" : [ 0.477886497064579 ]
															}
, 															{
																"key" : 158,
																"value" : [ 0.477103718199608 ]
															}
, 															{
																"key" : 159,
																"value" : [ 0.476320939334638 ]
															}
, 															{
																"key" : 160,
																"value" : [ 0.475538160469667 ]
															}
, 															{
																"key" : 161,
																"value" : [ 0.474755381604696 ]
															}
, 															{
																"key" : 162,
																"value" : [ 0.473972602739726 ]
															}
, 															{
																"key" : 163,
																"value" : [ 0.473189823874755 ]
															}
, 															{
																"key" : 164,
																"value" : [ 0.472407045009784 ]
															}
, 															{
																"key" : 165,
																"value" : [ 0.471624266144814 ]
															}
, 															{
																"key" : 166,
																"value" : [ 0.470841487279843 ]
															}
, 															{
																"key" : 167,
																"value" : [ 0.470058708414872 ]
															}
, 															{
																"key" : 168,
																"value" : [ 0.469275929549902 ]
															}
, 															{
																"key" : 169,
																"value" : [ 0.468493150684931 ]
															}
, 															{
																"key" : 170,
																"value" : [ 0.46771037181996 ]
															}
, 															{
																"key" : 171,
																"value" : [ 0.46692759295499 ]
															}
, 															{
																"key" : 172,
																"value" : [ 0.466144814090019 ]
															}
, 															{
																"key" : 173,
																"value" : [ 0.465362035225048 ]
															}
, 															{
																"key" : 174,
																"value" : [ 0.464579256360078 ]
															}
, 															{
																"key" : 175,
																"value" : [ 0.463796477495107 ]
															}
, 															{
																"key" : 176,
																"value" : [ 0.463013698630136 ]
															}
, 															{
																"key" : 177,
																"value" : [ 0.462230919765166 ]
															}
, 															{
																"key" : 178,
																"value" : [ 0.461448140900195 ]
															}
, 															{
																"key" : 179,
																"value" : [ 0.460665362035225 ]
															}
, 															{
																"key" : 180,
																"value" : [ 0.459882583170254 ]
															}
, 															{
																"key" : 181,
																"value" : [ 0.459099804305283 ]
															}
, 															{
																"key" : 182,
																"value" : [ 0.458317025440313 ]
															}
, 															{
																"key" : 183,
																"value" : [ 0.457534246575342 ]
															}
, 															{
																"key" : 184,
																"value" : [ 0.456751467710371 ]
															}
, 															{
																"key" : 185,
																"value" : [ 0.455968688845401 ]
															}
, 															{
																"key" : 186,
																"value" : [ 0.45518590998043 ]
															}
, 															{
																"key" : 187,
																"value" : [ 0.454403131115459 ]
															}
, 															{
																"key" : 188,
																"value" : [ 0.453620352250489 ]
															}
, 															{
																"key" : 189,
																"value" : [ 0.452837573385518 ]
															}
, 															{
																"key" : 190,
																"value" : [ 0.452054794520547 ]
															}
, 															{
																"key" : 191,
																"value" : [ 0.451272015655577 ]
															}
, 															{
																"key" : 192,
																"value" : [ 0.450489236790606 ]
															}
, 															{
																"key" : 193,
																"value" : [ 0.449706457925635 ]
															}
, 															{
																"key" : 194,
																"value" : [ 0.448923679060665 ]
															}
, 															{
																"key" : 195,
																"value" : [ 0.448140900195694 ]
															}
, 															{
																"key" : 196,
																"value" : [ 0.447358121330723 ]
															}
, 															{
																"key" : 197,
																"value" : [ 0.446575342465753 ]
															}
, 															{
																"key" : 198,
																"value" : [ 0.445792563600782 ]
															}
, 															{
																"key" : 199,
																"value" : [ 0.445009784735811 ]
															}
, 															{
																"key" : 200,
																"value" : [ 0.444227005870841 ]
															}
, 															{
																"key" : 201,
																"value" : [ 0.44344422700587 ]
															}
, 															{
																"key" : 202,
																"value" : [ 0.4426614481409 ]
															}
, 															{
																"key" : 203,
																"value" : [ 0.441878669275929 ]
															}
, 															{
																"key" : 204,
																"value" : [ 0.441095890410958 ]
															}
, 															{
																"key" : 205,
																"value" : [ 0.440313111545988 ]
															}
, 															{
																"key" : 206,
																"value" : [ 0.439882583170254 ]
															}
, 															{
																"key" : 207,
																"value" : [ 0.439686888454012 ]
															}
, 															{
																"key" : 208,
																"value" : [ 0.439491193737769 ]
															}
, 															{
																"key" : 209,
																"value" : [ 0.439295499021526 ]
															}
, 															{
																"key" : 210,
																"value" : [ 0.439099804305284 ]
															}
, 															{
																"key" : 211,
																"value" : [ 0.438904109589041 ]
															}
, 															{
																"key" : 212,
																"value" : [ 0.438708414872798 ]
															}
, 															{
																"key" : 213,
																"value" : [ 0.438512720156556 ]
															}
, 															{
																"key" : 214,
																"value" : [ 0.438317025440313 ]
															}
, 															{
																"key" : 215,
																"value" : [ 0.43812133072407 ]
															}
, 															{
																"key" : 216,
																"value" : [ 0.437925636007828 ]
															}
, 															{
																"key" : 217,
																"value" : [ 0.437729941291585 ]
															}
, 															{
																"key" : 218,
																"value" : [ 0.437534246575342 ]
															}
, 															{
																"key" : 219,
																"value" : [ 0.4373385518591 ]
															}
, 															{
																"key" : 220,
																"value" : [ 0.437142857142857 ]
															}
, 															{
																"key" : 221,
																"value" : [ 0.436947162426614 ]
															}
, 															{
																"key" : 222,
																"value" : [ 0.436751467710372 ]
															}
, 															{
																"key" : 223,
																"value" : [ 0.436555772994129 ]
															}
, 															{
																"key" : 224,
																"value" : [ 0.436360078277886 ]
															}
, 															{
																"key" : 225,
																"value" : [ 0.436164383561644 ]
															}
, 															{
																"key" : 226,
																"value" : [ 0.435968688845401 ]
															}
, 															{
																"key" : 227,
																"value" : [ 0.435772994129158 ]
															}
, 															{
																"key" : 228,
																"value" : [ 0.435577299412916 ]
															}
, 															{
																"key" : 229,
																"value" : [ 0.435381604696673 ]
															}
, 															{
																"key" : 230,
																"value" : [ 0.43518590998043 ]
															}
, 															{
																"key" : 231,
																"value" : [ 0.434990215264188 ]
															}
, 															{
																"key" : 232,
																"value" : [ 0.434794520547945 ]
															}
, 															{
																"key" : 233,
																"value" : [ 0.434598825831702 ]
															}
, 															{
																"key" : 234,
																"value" : [ 0.43440313111546 ]
															}
, 															{
																"key" : 235,
																"value" : [ 0.434207436399217 ]
															}
, 															{
																"key" : 236,
																"value" : [ 0.434011741682974 ]
															}
, 															{
																"key" : 237,
																"value" : [ 0.433816046966732 ]
															}
, 															{
																"key" : 238,
																"value" : [ 0.433620352250489 ]
															}
, 															{
																"key" : 239,
																"value" : [ 0.433424657534246 ]
															}
, 															{
																"key" : 240,
																"value" : [ 0.433228962818004 ]
															}
, 															{
																"key" : 241,
																"value" : [ 0.433033268101761 ]
															}
, 															{
																"key" : 242,
																"value" : [ 0.432837573385518 ]
															}
, 															{
																"key" : 243,
																"value" : [ 0.432641878669276 ]
															}
, 															{
																"key" : 244,
																"value" : [ 0.432446183953033 ]
															}
, 															{
																"key" : 245,
																"value" : [ 0.43225048923679 ]
															}
, 															{
																"key" : 246,
																"value" : [ 0.432054794520548 ]
															}
, 															{
																"key" : 247,
																"value" : [ 0.431859099804305 ]
															}
, 															{
																"key" : 248,
																"value" : [ 0.431663405088062 ]
															}
, 															{
																"key" : 249,
																"value" : [ 0.43146771037182 ]
															}
, 															{
																"key" : 250,
																"value" : [ 0.431272015655577 ]
															}
, 															{
																"key" : 251,
																"value" : [ 0.431076320939334 ]
															}
, 															{
																"key" : 252,
																"value" : [ 0.430880626223092 ]
															}
, 															{
																"key" : 253,
																"value" : [ 0.430684931506849 ]
															}
, 															{
																"key" : 254,
																"value" : [ 0.430489236790606 ]
															}
, 															{
																"key" : 255,
																"value" : [ 0.430293542074364 ]
															}
, 															{
																"key" : 256,
																"value" : [ 0.430097847358121 ]
															}
, 															{
																"key" : 257,
																"value" : [ 0.430195694716243 ]
															}
, 															{
																"key" : 258,
																"value" : [ 0.430587084148728 ]
															}
, 															{
																"key" : 259,
																"value" : [ 0.430978473581214 ]
															}
, 															{
																"key" : 260,
																"value" : [ 0.431369863013699 ]
															}
, 															{
																"key" : 261,
																"value" : [ 0.431761252446184 ]
															}
, 															{
																"key" : 262,
																"value" : [ 0.43215264187867 ]
															}
, 															{
																"key" : 263,
																"value" : [ 0.432544031311155 ]
															}
, 															{
																"key" : 264,
																"value" : [ 0.43293542074364 ]
															}
, 															{
																"key" : 265,
																"value" : [ 0.433326810176126 ]
															}
, 															{
																"key" : 266,
																"value" : [ 0.433718199608611 ]
															}
, 															{
																"key" : 267,
																"value" : [ 0.434109589041096 ]
															}
, 															{
																"key" : 268,
																"value" : [ 0.434500978473582 ]
															}
, 															{
																"key" : 269,
																"value" : [ 0.434892367906067 ]
															}
, 															{
																"key" : 270,
																"value" : [ 0.435283757338552 ]
															}
, 															{
																"key" : 271,
																"value" : [ 0.435675146771038 ]
															}
, 															{
																"key" : 272,
																"value" : [ 0.436066536203523 ]
															}
, 															{
																"key" : 273,
																"value" : [ 0.436457925636008 ]
															}
, 															{
																"key" : 274,
																"value" : [ 0.436849315068494 ]
															}
, 															{
																"key" : 275,
																"value" : [ 0.437240704500979 ]
															}
, 															{
																"key" : 276,
																"value" : [ 0.437632093933464 ]
															}
, 															{
																"key" : 277,
																"value" : [ 0.43802348336595 ]
															}
, 															{
																"key" : 278,
																"value" : [ 0.438414872798435 ]
															}
, 															{
																"key" : 279,
																"value" : [ 0.43880626223092 ]
															}
, 															{
																"key" : 280,
																"value" : [ 0.439197651663406 ]
															}
, 															{
																"key" : 281,
																"value" : [ 0.439589041095891 ]
															}
, 															{
																"key" : 282,
																"value" : [ 0.439980430528376 ]
															}
, 															{
																"key" : 283,
																"value" : [ 0.440371819960862 ]
															}
, 															{
																"key" : 284,
																"value" : [ 0.440763209393347 ]
															}
, 															{
																"key" : 285,
																"value" : [ 0.441154598825832 ]
															}
, 															{
																"key" : 286,
																"value" : [ 0.441545988258318 ]
															}
, 															{
																"key" : 287,
																"value" : [ 0.441937377690803 ]
															}
, 															{
																"key" : 288,
																"value" : [ 0.442328767123288 ]
															}
, 															{
																"key" : 289,
																"value" : [ 0.442720156555774 ]
															}
, 															{
																"key" : 290,
																"value" : [ 0.443111545988259 ]
															}
, 															{
																"key" : 291,
																"value" : [ 0.443502935420744 ]
															}
, 															{
																"key" : 292,
																"value" : [ 0.44389432485323 ]
															}
, 															{
																"key" : 293,
																"value" : [ 0.444285714285715 ]
															}
, 															{
																"key" : 294,
																"value" : [ 0.4446771037182 ]
															}
, 															{
																"key" : 295,
																"value" : [ 0.445068493150686 ]
															}
, 															{
																"key" : 296,
																"value" : [ 0.445459882583171 ]
															}
, 															{
																"key" : 297,
																"value" : [ 0.445851272015656 ]
															}
, 															{
																"key" : 298,
																"value" : [ 0.446242661448142 ]
															}
, 															{
																"key" : 299,
																"value" : [ 0.446634050880627 ]
															}
, 															{
																"key" : 300,
																"value" : [ 0.447025440313112 ]
															}
, 															{
																"key" : 301,
																"value" : [ 0.447416829745597 ]
															}
, 															{
																"key" : 302,
																"value" : [ 0.447808219178083 ]
															}
, 															{
																"key" : 303,
																"value" : [ 0.448199608610568 ]
															}
, 															{
																"key" : 304,
																"value" : [ 0.448590998043053 ]
															}
, 															{
																"key" : 305,
																"value" : [ 0.448982387475539 ]
															}
, 															{
																"key" : 306,
																"value" : [ 0.449373776908024 ]
															}
, 															{
																"key" : 307,
																"value" : [ 0.449765166340509 ]
															}
, 															{
																"key" : 308,
																"value" : [ 0.450156555772995 ]
															}
, 															{
																"key" : 309,
																"value" : [ 0.45054794520548 ]
															}
, 															{
																"key" : 310,
																"value" : [ 0.450939334637965 ]
															}
, 															{
																"key" : 311,
																"value" : [ 0.451330724070451 ]
															}
, 															{
																"key" : 312,
																"value" : [ 0.451722113502936 ]
															}
, 															{
																"key" : 313,
																"value" : [ 0.452113502935421 ]
															}
, 															{
																"key" : 314,
																"value" : [ 0.452504892367907 ]
															}
, 															{
																"key" : 315,
																"value" : [ 0.452896281800392 ]
															}
, 															{
																"key" : 316,
																"value" : [ 0.453287671232877 ]
															}
, 															{
																"key" : 317,
																"value" : [ 0.453679060665363 ]
															}
, 															{
																"key" : 318,
																"value" : [ 0.454070450097848 ]
															}
, 															{
																"key" : 319,
																"value" : [ 0.454461839530333 ]
															}
, 															{
																"key" : 320,
																"value" : [ 0.454853228962819 ]
															}
, 															{
																"key" : 321,
																"value" : [ 0.455244618395304 ]
															}
, 															{
																"key" : 322,
																"value" : [ 0.455636007827789 ]
															}
, 															{
																"key" : 323,
																"value" : [ 0.456027397260275 ]
															}
, 															{
																"key" : 324,
																"value" : [ 0.45641878669276 ]
															}
, 															{
																"key" : 325,
																"value" : [ 0.456810176125245 ]
															}
, 															{
																"key" : 326,
																"value" : [ 0.457201565557731 ]
															}
, 															{
																"key" : 327,
																"value" : [ 0.457592954990216 ]
															}
, 															{
																"key" : 328,
																"value" : [ 0.457984344422701 ]
															}
, 															{
																"key" : 329,
																"value" : [ 0.458375733855187 ]
															}
, 															{
																"key" : 330,
																"value" : [ 0.458767123287672 ]
															}
, 															{
																"key" : 331,
																"value" : [ 0.459158512720157 ]
															}
, 															{
																"key" : 332,
																"value" : [ 0.459549902152643 ]
															}
, 															{
																"key" : 333,
																"value" : [ 0.459941291585128 ]
															}
, 															{
																"key" : 334,
																"value" : [ 0.460332681017613 ]
															}
, 															{
																"key" : 335,
																"value" : [ 0.460724070450098 ]
															}
, 															{
																"key" : 336,
																"value" : [ 0.461115459882584 ]
															}
, 															{
																"key" : 337,
																"value" : [ 0.461506849315069 ]
															}
, 															{
																"key" : 338,
																"value" : [ 0.461898238747554 ]
															}
, 															{
																"key" : 339,
																"value" : [ 0.46228962818004 ]
															}
, 															{
																"key" : 340,
																"value" : [ 0.462681017612525 ]
															}
, 															{
																"key" : 341,
																"value" : [ 0.46307240704501 ]
															}
, 															{
																"key" : 342,
																"value" : [ 0.463463796477496 ]
															}
, 															{
																"key" : 343,
																"value" : [ 0.463855185909981 ]
															}
, 															{
																"key" : 344,
																"value" : [ 0.464246575342466 ]
															}
, 															{
																"key" : 345,
																"value" : [ 0.464637964774952 ]
															}
, 															{
																"key" : 346,
																"value" : [ 0.465029354207437 ]
															}
, 															{
																"key" : 347,
																"value" : [ 0.465420743639922 ]
															}
, 															{
																"key" : 348,
																"value" : [ 0.465812133072408 ]
															}
, 															{
																"key" : 349,
																"value" : [ 0.466203522504893 ]
															}
, 															{
																"key" : 350,
																"value" : [ 0.466594911937378 ]
															}
, 															{
																"key" : 351,
																"value" : [ 0.466986301369863 ]
															}
, 															{
																"key" : 352,
																"value" : [ 0.467377690802349 ]
															}
, 															{
																"key" : 353,
																"value" : [ 0.467769080234834 ]
															}
, 															{
																"key" : 354,
																"value" : [ 0.468160469667319 ]
															}
, 															{
																"key" : 355,
																"value" : [ 0.468551859099805 ]
															}
, 															{
																"key" : 356,
																"value" : [ 0.46894324853229 ]
															}
, 															{
																"key" : 357,
																"value" : [ 0.469334637964775 ]
															}
, 															{
																"key" : 358,
																"value" : [ 0.469726027397261 ]
															}
, 															{
																"key" : 359,
																"value" : [ 0.470176125244619 ]
															}
, 															{
																"key" : 360,
																"value" : [ 0.470763209393347 ]
															}
, 															{
																"key" : 361,
																"value" : [ 0.471350293542075 ]
															}
, 															{
																"key" : 362,
																"value" : [ 0.471937377690803 ]
															}
, 															{
																"key" : 363,
																"value" : [ 0.472524461839531 ]
															}
, 															{
																"key" : 364,
																"value" : [ 0.473111545988259 ]
															}
, 															{
																"key" : 365,
																"value" : [ 0.473698630136987 ]
															}
, 															{
																"key" : 366,
																"value" : [ 0.474285714285715 ]
															}
, 															{
																"key" : 367,
																"value" : [ 0.474872798434443 ]
															}
, 															{
																"key" : 368,
																"value" : [ 0.475459882583171 ]
															}
, 															{
																"key" : 369,
																"value" : [ 0.476046966731899 ]
															}
, 															{
																"key" : 370,
																"value" : [ 0.476634050880627 ]
															}
, 															{
																"key" : 371,
																"value" : [ 0.477221135029355 ]
															}
, 															{
																"key" : 372,
																"value" : [ 0.477808219178083 ]
															}
, 															{
																"key" : 373,
																"value" : [ 0.478395303326811 ]
															}
, 															{
																"key" : 374,
																"value" : [ 0.478982387475539 ]
															}
, 															{
																"key" : 375,
																"value" : [ 0.479569471624266 ]
															}
, 															{
																"key" : 376,
																"value" : [ 0.480156555772994 ]
															}
, 															{
																"key" : 377,
																"value" : [ 0.480743639921722 ]
															}
, 															{
																"key" : 378,
																"value" : [ 0.48133072407045 ]
															}
, 															{
																"key" : 379,
																"value" : [ 0.481917808219178 ]
															}
, 															{
																"key" : 380,
																"value" : [ 0.482504892367906 ]
															}
, 															{
																"key" : 381,
																"value" : [ 0.483091976516634 ]
															}
, 															{
																"key" : 382,
																"value" : [ 0.483679060665362 ]
															}
, 															{
																"key" : 383,
																"value" : [ 0.48426614481409 ]
															}
, 															{
																"key" : 384,
																"value" : [ 0.484853228962818 ]
															}
, 															{
																"key" : 385,
																"value" : [ 0.485440313111546 ]
															}
, 															{
																"key" : 386,
																"value" : [ 0.486027397260274 ]
															}
, 															{
																"key" : 387,
																"value" : [ 0.486614481409002 ]
															}
, 															{
																"key" : 388,
																"value" : [ 0.48720156555773 ]
															}
, 															{
																"key" : 389,
																"value" : [ 0.487788649706458 ]
															}
, 															{
																"key" : 390,
																"value" : [ 0.488375733855186 ]
															}
, 															{
																"key" : 391,
																"value" : [ 0.488962818003914 ]
															}
, 															{
																"key" : 392,
																"value" : [ 0.489549902152642 ]
															}
, 															{
																"key" : 393,
																"value" : [ 0.49013698630137 ]
															}
, 															{
																"key" : 394,
																"value" : [ 0.490724070450098 ]
															}
, 															{
																"key" : 395,
																"value" : [ 0.491311154598826 ]
															}
, 															{
																"key" : 396,
																"value" : [ 0.491898238747554 ]
															}
, 															{
																"key" : 397,
																"value" : [ 0.492485322896282 ]
															}
, 															{
																"key" : 398,
																"value" : [ 0.49307240704501 ]
															}
, 															{
																"key" : 399,
																"value" : [ 0.493659491193738 ]
															}
, 															{
																"key" : 400,
																"value" : [ 0.494246575342466 ]
															}
, 															{
																"key" : 401,
																"value" : [ 0.494833659491194 ]
															}
, 															{
																"key" : 402,
																"value" : [ 0.495420743639922 ]
															}
, 															{
																"key" : 403,
																"value" : [ 0.49600782778865 ]
															}
, 															{
																"key" : 404,
																"value" : [ 0.496594911937378 ]
															}
, 															{
																"key" : 405,
																"value" : [ 0.497181996086105 ]
															}
, 															{
																"key" : 406,
																"value" : [ 0.497769080234833 ]
															}
, 															{
																"key" : 407,
																"value" : [ 0.498356164383561 ]
															}
, 															{
																"key" : 408,
																"value" : [ 0.498943248532289 ]
															}
, 															{
																"key" : 409,
																"value" : [ 0.499530332681017 ]
															}
, 															{
																"key" : 410,
																"value" : [ 0.500195694716242 ]
															}
, 															{
																"key" : 411,
																"value" : [ 0.501174168297456 ]
															}
, 															{
																"key" : 412,
																"value" : [ 0.502152641878669 ]
															}
, 															{
																"key" : 413,
																"value" : [ 0.503131115459882 ]
															}
, 															{
																"key" : 414,
																"value" : [ 0.504109589041095 ]
															}
, 															{
																"key" : 415,
																"value" : [ 0.505088062622309 ]
															}
, 															{
																"key" : 416,
																"value" : [ 0.506066536203522 ]
															}
, 															{
																"key" : 417,
																"value" : [ 0.507045009784735 ]
															}
, 															{
																"key" : 418,
																"value" : [ 0.508023483365948 ]
															}
, 															{
																"key" : 419,
																"value" : [ 0.509001956947162 ]
															}
, 															{
																"key" : 420,
																"value" : [ 0.509980430528375 ]
															}
, 															{
																"key" : 421,
																"value" : [ 0.510958904109588 ]
															}
, 															{
																"key" : 422,
																"value" : [ 0.511937377690802 ]
															}
, 															{
																"key" : 423,
																"value" : [ 0.512915851272015 ]
															}
, 															{
																"key" : 424,
																"value" : [ 0.513894324853228 ]
															}
, 															{
																"key" : 425,
																"value" : [ 0.514872798434441 ]
															}
, 															{
																"key" : 426,
																"value" : [ 0.515851272015655 ]
															}
, 															{
																"key" : 427,
																"value" : [ 0.516829745596868 ]
															}
, 															{
																"key" : 428,
																"value" : [ 0.517808219178081 ]
															}
, 															{
																"key" : 429,
																"value" : [ 0.518786692759295 ]
															}
, 															{
																"key" : 430,
																"value" : [ 0.519765166340508 ]
															}
, 															{
																"key" : 431,
																"value" : [ 0.520743639921721 ]
															}
, 															{
																"key" : 432,
																"value" : [ 0.521722113502934 ]
															}
, 															{
																"key" : 433,
																"value" : [ 0.522700587084148 ]
															}
, 															{
																"key" : 434,
																"value" : [ 0.523679060665361 ]
															}
, 															{
																"key" : 435,
																"value" : [ 0.524657534246574 ]
															}
, 															{
																"key" : 436,
																"value" : [ 0.525636007827788 ]
															}
, 															{
																"key" : 437,
																"value" : [ 0.526614481409001 ]
															}
, 															{
																"key" : 438,
																"value" : [ 0.527592954990214 ]
															}
, 															{
																"key" : 439,
																"value" : [ 0.528571428571427 ]
															}
, 															{
																"key" : 440,
																"value" : [ 0.529549902152641 ]
															}
, 															{
																"key" : 441,
																"value" : [ 0.530528375733854 ]
															}
, 															{
																"key" : 442,
																"value" : [ 0.531506849315067 ]
															}
, 															{
																"key" : 443,
																"value" : [ 0.53248532289628 ]
															}
, 															{
																"key" : 444,
																"value" : [ 0.533463796477494 ]
															}
, 															{
																"key" : 445,
																"value" : [ 0.534442270058707 ]
															}
, 															{
																"key" : 446,
																"value" : [ 0.53542074363992 ]
															}
, 															{
																"key" : 447,
																"value" : [ 0.536399217221134 ]
															}
, 															{
																"key" : 448,
																"value" : [ 0.537377690802347 ]
															}
, 															{
																"key" : 449,
																"value" : [ 0.53835616438356 ]
															}
, 															{
																"key" : 450,
																"value" : [ 0.539334637964773 ]
															}
, 															{
																"key" : 451,
																"value" : [ 0.540313111545987 ]
															}
, 															{
																"key" : 452,
																"value" : [ 0.5412915851272 ]
															}
, 															{
																"key" : 453,
																"value" : [ 0.542270058708413 ]
															}
, 															{
																"key" : 454,
																"value" : [ 0.543248532289627 ]
															}
, 															{
																"key" : 455,
																"value" : [ 0.54422700587084 ]
															}
, 															{
																"key" : 456,
																"value" : [ 0.545205479452053 ]
															}
, 															{
																"key" : 457,
																"value" : [ 0.546183953033266 ]
															}
, 															{
																"key" : 458,
																"value" : [ 0.54716242661448 ]
															}
, 															{
																"key" : 459,
																"value" : [ 0.548140900195693 ]
															}
, 															{
																"key" : 460,
																"value" : [ 0.549119373776906 ]
															}
, 															{
																"key" : 461,
																"value" : [ 0.55009784735812 ]
															}
, 															{
																"key" : 462,
																"value" : [ 0.551076320939333 ]
															}
, 															{
																"key" : 463,
																"value" : [ 0.552054794520546 ]
															}
, 															{
																"key" : 464,
																"value" : [ 0.553033268101759 ]
															}
, 															{
																"key" : 465,
																"value" : [ 0.554011741682973 ]
															}
, 															{
																"key" : 466,
																"value" : [ 0.554990215264186 ]
															}
, 															{
																"key" : 467,
																"value" : [ 0.555968688845399 ]
															}
, 															{
																"key" : 468,
																"value" : [ 0.556947162426612 ]
															}
, 															{
																"key" : 469,
																"value" : [ 0.557925636007826 ]
															}
, 															{
																"key" : 470,
																"value" : [ 0.558904109589039 ]
															}
, 															{
																"key" : 471,
																"value" : [ 0.559882583170252 ]
															}
, 															{
																"key" : 472,
																"value" : [ 0.560861056751466 ]
															}
, 															{
																"key" : 473,
																"value" : [ 0.561839530332679 ]
															}
, 															{
																"key" : 474,
																"value" : [ 0.562818003913892 ]
															}
, 															{
																"key" : 475,
																"value" : [ 0.563796477495105 ]
															}
, 															{
																"key" : 476,
																"value" : [ 0.564774951076319 ]
															}
, 															{
																"key" : 477,
																"value" : [ 0.565753424657532 ]
															}
, 															{
																"key" : 478,
																"value" : [ 0.566731898238745 ]
															}
, 															{
																"key" : 479,
																"value" : [ 0.567710371819959 ]
															}
, 															{
																"key" : 480,
																"value" : [ 0.568688845401172 ]
															}
, 															{
																"key" : 481,
																"value" : [ 0.569667318982385 ]
															}
, 															{
																"key" : 482,
																"value" : [ 0.570645792563598 ]
															}
, 															{
																"key" : 483,
																"value" : [ 0.571624266144812 ]
															}
, 															{
																"key" : 484,
																"value" : [ 0.572602739726025 ]
															}
, 															{
																"key" : 485,
																"value" : [ 0.573581213307238 ]
															}
, 															{
																"key" : 486,
																"value" : [ 0.574559686888451 ]
															}
, 															{
																"key" : 487,
																"value" : [ 0.575538160469665 ]
															}
, 															{
																"key" : 488,
																"value" : [ 0.576516634050878 ]
															}
, 															{
																"key" : 489,
																"value" : [ 0.577495107632091 ]
															}
, 															{
																"key" : 490,
																"value" : [ 0.578473581213305 ]
															}
, 															{
																"key" : 491,
																"value" : [ 0.579452054794518 ]
															}
, 															{
																"key" : 492,
																"value" : [ 0.580430528375731 ]
															}
, 															{
																"key" : 493,
																"value" : [ 0.581409001956944 ]
															}
, 															{
																"key" : 494,
																"value" : [ 0.582387475538158 ]
															}
, 															{
																"key" : 495,
																"value" : [ 0.583365949119371 ]
															}
, 															{
																"key" : 496,
																"value" : [ 0.584344422700584 ]
															}
, 															{
																"key" : 497,
																"value" : [ 0.585322896281798 ]
															}
, 															{
																"key" : 498,
																"value" : [ 0.586301369863011 ]
															}
, 															{
																"key" : 499,
																"value" : [ 0.587279843444224 ]
															}
, 															{
																"key" : 500,
																"value" : [ 0.588258317025437 ]
															}
, 															{
																"key" : 501,
																"value" : [ 0.589236790606651 ]
															}
, 															{
																"key" : 502,
																"value" : [ 0.590215264187864 ]
															}
, 															{
																"key" : 503,
																"value" : [ 0.591193737769077 ]
															}
, 															{
																"key" : 504,
																"value" : [ 0.592172211350291 ]
															}
, 															{
																"key" : 505,
																"value" : [ 0.593150684931504 ]
															}
, 															{
																"key" : 506,
																"value" : [ 0.594129158512717 ]
															}
, 															{
																"key" : 507,
																"value" : [ 0.59510763209393 ]
															}
, 															{
																"key" : 508,
																"value" : [ 0.596086105675144 ]
															}
, 															{
																"key" : 509,
																"value" : [ 0.597064579256357 ]
															}
, 															{
																"key" : 510,
																"value" : [ 0.59804305283757 ]
															}
, 															{
																"key" : 511,
																"value" : [ 0.599021526418783 ]
															}
, 															{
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
													"saved_object_attributes" : 													{
														"embed" : 1,
														"precision" : 6
													}
,
													"text" : "coll"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 2,
													"outlettype" : [ "float", "bang" ],
													"patching_rect" : [ 61.166666666666742, 253.0, 175.0, 22.0 ],
													"text" : "buffer~ #0airlevel @samps 512"
												}

											}
, 											{
												"box" : 												{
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
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-1", 1 ],
													"source" : [ "obj-38", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-1", 0 ],
													"order" : 1,
													"source" : [ "obj-40", 2 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-38", 0 ],
													"order" : 0,
													"source" : [ "obj-40", 2 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-40", 0 ],
													"source" : [ "obj-48", 0 ]
												}

											}
 ]
									}
,
									"patching_rect" : [ 328.0, 239.0, 73.0, 22.0 ],
									"saved_object_attributes" : 									{
										"description" : "",
										"digest" : "",
										"globalpatchername" : "",
										"tags" : ""
									}
,
									"text" : "p wavetable"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-47",
									"maxclass" : "newobj",
									"numinlets" : 6,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 382.0, 91.0, 134.0, 22.0 ],
									"text" : "scale~ -1 1 0.002 0.998"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-21",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 290.0, 190.0, 111.0, 22.0 ],
									"text" : "cycle~ #0airlevel"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-348",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 200.0, 239.0, 108.833333333333314, 22.0 ],
									"text" : "*~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-340",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 233.0, 141.0, 46.0, 22.0 ],
									"text" : "dbtoa~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-338",
									"maxclass" : "newobj",
									"numinlets" : 6,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 233.0, 91.0, 101.0, 22.0 ],
									"text" : "scale~ -1 1 0. 48."
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-334",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patcher" : 									{
										"fileversion" : 1,
										"appversion" : 										{
											"major" : 8,
											"minor" : 6,
											"revision" : 4,
											"architecture" : "x64",
											"modernui" : 1
										}
,
										"classnamespace" : "dsp.gen",
										"rect" : [ 59.0, 104.0, 682.0, 606.0 ],
										"bglocked" : 0,
										"openinpresentation" : 0,
										"default_fontsize" : 12.0,
										"default_fontface" : 0,
										"default_fontname" : "Arial",
										"gridonopen" : 1,
										"gridsize" : [ 15.0, 15.0 ],
										"gridsnaponopen" : 1,
										"objectsnaponopen" : 1,
										"statusbarvisible" : 2,
										"toolbarvisible" : 1,
										"lefttoolbarpinned" : 0,
										"toptoolbarpinned" : 0,
										"righttoolbarpinned" : 0,
										"bottomtoolbarpinned" : 0,
										"toolbars_unpinned_last_save" : 0,
										"tallnewobj" : 0,
										"boxanimatetime" : 200,
										"enablehscroll" : 1,
										"enablevscroll" : 1,
										"devicewidth" : 0.0,
										"description" : "",
										"digest" : "",
										"tags" : "",
										"style" : "",
										"subpatcher_template" : "",
										"assistshowspatchername" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"code" : "/*\nWaveshaper :: Gloubi-boulga\nby Laurent de Soras\nhttp://www.musicdsp.org/archive.php?classid=4#86\n(see link for cheaper versions)\n\nNotes:\nMultiply input by gain before processing\n\nCode:\nconst double x = input * 0.686306;\nconst double a = 1 + exp (sqrt (fabs (x)) * -0.75);\noutput = (exp (x) - exp (-x * a)) / (exp (x) + exp (-x));\n*/\ngloubiBoulga(xin, drive) {\n\n\tdrive = maximum(drive, 1.);\n\tx = (xin * drive) * 0.686306;\n\ta = 1. + exp(sqrt(abs(x)) * -0.75);\n\ty = (exp(x) - exp(-x * a)) / (exp(x) + exp(-x));\n\n\treturn dcblock(y);\n}\r\n\r\nout1 = gloubiBoulga(in1, in2);\r\n",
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
, 											{
												"box" : 												{
													"id" : "obj-1",
													"maxclass" : "newobj",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 53.0, 36.0, 28.0, 22.0 ],
													"text" : "in 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"maxclass" : "newobj",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 570.0, 46.0, 28.0, 22.0 ],
													"text" : "in 2"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-4",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 53.0, 567.0, 35.0, 22.0 ],
													"text" : "out 1"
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
													"destination" : [ "obj-5", 1 ],
													"source" : [ "obj-2", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-4", 0 ],
													"source" : [ "obj-5", 0 ]
												}

											}
 ]
									}
,
									"patching_rect" : [ 200.0, 190.0, 52.0, 22.0 ],
									"text" : "gen~"
								}

							}
, 							{
								"box" : 								{
									"comment" : "audio in",
									"id" : "obj-361",
									"index" : 1,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 35.0, 39.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "air amount",
									"id" : "obj-362",
									"index" : 2,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 382.0, 34.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "audio out",
									"id" : "obj-363",
									"index" : 1,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 35.0, 433.0, 30.0, 30.0 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-4", 0 ],
									"midpoints" : [ 209.5, 372.428571428571388, 44.5, 372.428571428571388 ],
									"source" : [ "obj-10", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-4", 0 ],
									"source" : [ "obj-12", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-12", 1 ],
									"source" : [ "obj-13", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-348", 1 ],
									"source" : [ "obj-21", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-348", 0 ],
									"source" : [ "obj-334", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-340", 0 ],
									"source" : [ "obj-338", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-334", 1 ],
									"source" : [ "obj-340", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-10", 0 ],
									"source" : [ "obj-348", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-12", 0 ],
									"order" : 1,
									"source" : [ "obj-361", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-334", 0 ],
									"midpoints" : [ 44.5, 172.500000000000028, 209.5, 172.500000000000028 ],
									"order" : 0,
									"source" : [ "obj-361", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-13", 0 ],
									"hidden" : 1,
									"order" : 3,
									"source" : [ "obj-362", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-338", 0 ],
									"midpoints" : [ 391.5, 76.714285714285751, 242.5, 76.714285714285751 ],
									"order" : 2,
									"source" : [ "obj-362", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-47", 0 ],
									"order" : 0,
									"source" : [ "obj-362", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-9", 0 ],
									"hidden" : 1,
									"order" : 1,
									"source" : [ "obj-362", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-363", 0 ],
									"source" : [ "obj-4", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-21", 1 ],
									"source" : [ "obj-47", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-10", 1 ],
									"source" : [ "obj-9", 0 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 34.0, 331.0, 169.0, 22.0 ],
					"saved_object_attributes" : 					{
						"description" : "",
						"digest" : "",
						"globalpatchername" : "",
						"tags" : ""
					}
,
					"text" : "p air",
					"varname" : "air"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-308",
					"maxclass" : "newobj",
					"numinlets" : 4,
					"numoutlets" : 2,
					"outlettype" : [ "signal", "signal" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 8,
							"minor" : 6,
							"revision" : 4,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 435.0, 194.0, 823.0, 388.0 ],
						"bglocked" : 0,
						"openinpresentation" : 0,
						"default_fontsize" : 12.0,
						"default_fontface" : 0,
						"default_fontname" : "Arial",
						"gridonopen" : 1,
						"gridsize" : [ 15.0, 15.0 ],
						"gridsnaponopen" : 1,
						"objectsnaponopen" : 1,
						"statusbarvisible" : 2,
						"toolbarvisible" : 1,
						"lefttoolbarpinned" : 0,
						"toptoolbarpinned" : 0,
						"righttoolbarpinned" : 0,
						"bottomtoolbarpinned" : 0,
						"toolbars_unpinned_last_save" : 0,
						"tallnewobj" : 0,
						"boxanimatetime" : 200,
						"enablehscroll" : 1,
						"enablevscroll" : 1,
						"devicewidth" : 0.0,
						"description" : "",
						"digest" : "",
						"tags" : "",
						"style" : "",
						"subpatcher_template" : "",
						"assistshowspatchername" : 0,
						"boxes" : [ 							{
								"box" : 								{
									"id" : "obj-18",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 122.0, 92.093689000000097, 40.0, 22.0 ],
									"text" : "*~ 0.5"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-103",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 663.0, 285.584213500000033, 129.0, 22.0 ],
									"text" : "gen~ @expr in1 * 2 - 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-16",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 663.0, 236.584213500000033, 43.0, 22.0 ],
									"text" : ">~ 0.5"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-13",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 694.0, 333.584213500000033, 82.0, 20.0 ],
									"text" : "square output"
								}

							}
, 							{
								"box" : 								{
									"comment" : "square output",
									"id" : "obj-14",
									"index" : 2,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 663.0, 328.584213500000033, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-12",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 624.0, 140.093689000000097, 43.0, 22.0 ],
									"text" : ">~ 0.5"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-7",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 624.0, 92.093689000000097, 54.0, 22.0 ],
									"text" : "clip~ 0 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-10",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 659.0, 40.093689000000097, 33.0, 20.0 ],
									"text" : "sync"
								}

							}
, 							{
								"box" : 								{
									"comment" : "sync",
									"id" : "obj-1",
									"index" : 4,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 624.0, 35.093689000000097, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-17",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 79.0, 339.081054999999878, 73.0, 20.0 ],
									"text" : "ramp output"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-11",
									"linecount" : 2,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 337.0, 33.590530500000057, 87.0, 33.0 ],
									"text" : "constant wave/formant"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-8",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 228.0, 40.100006000000121, 49.0, 20.0 ],
									"text" : "formant"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-4",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 59.0, 44.0, 61.0, 20.0 ],
									"text" : "frequency"
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-9",
									"index" : 3,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 420.0, 34.590530500000057, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-6",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"patching_rect" : [ 420.0, 188.590530500000057, 29.5, 22.0 ],
									"text" : "+ 1"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-5",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 48.0, 237.087372000000016, 167.0, 22.0 ],
									"text" : "selector~ 2 1 @ramp 20"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-62",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patcher" : 									{
										"fileversion" : 1,
										"appversion" : 										{
											"major" : 8,
											"minor" : 6,
											"revision" : 4,
											"architecture" : "x64",
											"modernui" : 1
										}
,
										"classnamespace" : "dsp.gen",
										"rect" : [ 92.0, 295.0, 387.0, 512.0 ],
										"bglocked" : 0,
										"openinpresentation" : 0,
										"default_fontsize" : 12.0,
										"default_fontface" : 0,
										"default_fontname" : "Arial",
										"gridonopen" : 1,
										"gridsize" : [ 15.0, 15.0 ],
										"gridsnaponopen" : 1,
										"objectsnaponopen" : 1,
										"statusbarvisible" : 2,
										"toolbarvisible" : 1,
										"lefttoolbarpinned" : 0,
										"toptoolbarpinned" : 0,
										"righttoolbarpinned" : 0,
										"bottomtoolbarpinned" : 0,
										"toolbars_unpinned_last_save" : 0,
										"tallnewobj" : 0,
										"boxanimatetime" : 200,
										"enablehscroll" : 1,
										"enablevscroll" : 1,
										"devicewidth" : 0.0,
										"description" : "",
										"digest" : "",
										"tags" : "",
										"style" : "",
										"subpatcher_template" : "",
										"assistshowspatchername" : 0,
										"boxes" : [ 											{
												"box" : 												{
													"id" : "obj-16",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 312.0, 28.0, 42.0, 33.0 ],
													"text" : "reset sync"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-3",
													"maxclass" : "newobj",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 278.0, 33.0, 28.0, 22.0 ],
													"text" : "in 3"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-21",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 256.0, 118.833333333333314, 95.0, 33.0 ],
													"text" : "block reset until ramp is finished"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-17",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 20.0, 438.500000000000114, 53.0, 33.0 ],
													"text" : "ramp output"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-15",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 20.0, 27.5, 53.0, 33.0 ],
													"text" : "ramp duration"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-9",
													"linecount" : 2,
													"maxclass" : "comment",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 195.0, 27.5, 48.0, 33.0 ],
													"text" : "trigger ramp"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-19",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 130.0, 444.000000000000114, 44.0, 22.0 ],
													"text" : "history"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-18",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 161.0, 124.333333333333314, 82.0, 22.0 ],
													"text" : "latch"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-13",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 130.0, 398.333333333333428, 33.0, 22.0 ],
													"text" : "== 0"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-12",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 75.0, 352.666666666666742, 55.0, 22.0 ],
													"text" : "+"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-11",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 111.0, 307.000000000000057, 27.0, 22.0 ],
													"text" : "* -1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-10",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 111.0, 261.333333333333371, 33.0, 22.0 ],
													"text" : "== 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-8",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 75.0, 215.666666666666686, 47.0, 22.0 ],
													"text" : "clip 0 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-7",
													"maxclass" : "newobj",
													"numinlets" : 2,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 75.0, 170.0, 105.0, 22.0 ],
													"text" : "accum @init 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-6",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 75.0, 78.666666666666657, 45.0, 22.0 ],
													"text" : "!/ 1000"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-5",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 75.0, 124.333333333333314, 75.0, 22.0 ],
													"text" : "/ samplerate"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-1",
													"maxclass" : "newobj",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 75.0, 33.0, 28.0, 22.0 ],
													"text" : "in 1"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-2",
													"maxclass" : "newobj",
													"numinlets" : 0,
													"numoutlets" : 1,
													"outlettype" : [ "" ],
													"patching_rect" : [ 161.0, 33.0, 28.0, 22.0 ],
													"text" : "in 2"
												}

											}
, 											{
												"box" : 												{
													"id" : "obj-4",
													"maxclass" : "newobj",
													"numinlets" : 1,
													"numoutlets" : 0,
													"patching_rect" : [ 75.0, 444.000000000000114, 35.0, 22.0 ],
													"text" : "out 1"
												}

											}
 ],
										"lines" : [ 											{
												"patchline" : 												{
													"destination" : [ "obj-6", 0 ],
													"source" : [ "obj-1", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-11", 0 ],
													"source" : [ "obj-10", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 1 ],
													"source" : [ "obj-11", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-13", 0 ],
													"order" : 0,
													"source" : [ "obj-12", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-4", 0 ],
													"order" : 1,
													"source" : [ "obj-12", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-19", 0 ],
													"source" : [ "obj-13", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-7", 1 ],
													"source" : [ "obj-18", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-18", 1 ],
													"midpoints" : [ 139.5, 476.000000000000114, 252.5, 476.000000000000114, 252.5, 113.333333333333314, 233.5, 113.333333333333314 ],
													"source" : [ "obj-19", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-18", 0 ],
													"source" : [ "obj-2", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-7", 1 ],
													"source" : [ "obj-3", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-7", 0 ],
													"source" : [ "obj-5", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-5", 0 ],
													"source" : [ "obj-6", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-8", 0 ],
													"source" : [ "obj-7", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-10", 0 ],
													"order" : 0,
													"source" : [ "obj-8", 0 ]
												}

											}
, 											{
												"patchline" : 												{
													"destination" : [ "obj-12", 0 ],
													"order" : 1,
													"source" : [ "obj-8", 0 ]
												}

											}
 ]
									}
,
									"patching_rect" : [ 48.0, 285.584213499999976, 595.0, 22.0 ],
									"text" : "gen~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-296",
									"maxclass" : "newobj",
									"numinlets" : 6,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 196.0, 140.093689000000097, 138.0, 22.0 ],
									"text" : "scale~ 1 -1 0.01 10 3.35"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-77",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 122.0, 188.590530500000057, 62.833333333333371, 22.0 ],
									"text" : "*~ 1."
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-15",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 122.0, 140.093689000000097, 56.0, 22.0 ],
									"text" : "!/~ 1000."
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 336.0, 188.590530500000057, 52.0, 22.0 ],
									"text" : "phasor~"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-2",
									"maxclass" : "newobj",
									"numinlets" : 1,
									"numoutlets" : 2,
									"outlettype" : [ "signal", "int" ],
									"patching_rect" : [ 336.0, 236.590530500000057, 51.0, 22.0 ],
									"text" : "what~ 0"
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-305",
									"index" : 1,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 122.0, 35.100006000000121, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-306",
									"index" : 2,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "signal" ],
									"patching_rect" : [ 196.0, 35.100006000000121, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-307",
									"index" : 1,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 48.0, 334.081054999999935, 30.0, 30.0 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 0 ],
									"source" : [ "obj-1", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-14", 0 ],
									"source" : [ "obj-103", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-3", 1 ],
									"midpoints" : [ 633.5, 174.842109750000077, 378.5, 174.842109750000077 ],
									"order" : 1,
									"source" : [ "obj-12", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-62", 2 ],
									"order" : 0,
									"source" : [ "obj-12", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-77", 0 ],
									"source" : [ "obj-15", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-103", 0 ],
									"source" : [ "obj-16", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-15", 0 ],
									"order" : 1,
									"source" : [ "obj-18", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-3", 0 ],
									"midpoints" : [ 131.5, 126.345268250000089, 345.5, 126.345268250000089 ],
									"order" : 0,
									"source" : [ "obj-18", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-62", 1 ],
									"source" : [ "obj-2", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-5", 2 ],
									"order" : 0,
									"source" : [ "obj-296", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-77", 1 ],
									"order" : 1,
									"source" : [ "obj-296", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-16", 0 ],
									"midpoints" : [ 345.5, 221.087372000000045, 672.5, 221.087372000000045 ],
									"order" : 0,
									"source" : [ "obj-3", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-2", 0 ],
									"order" : 1,
									"source" : [ "obj-3", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-18", 0 ],
									"source" : [ "obj-305", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-296", 0 ],
									"source" : [ "obj-306", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-62", 0 ],
									"source" : [ "obj-5", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-5", 0 ],
									"midpoints" : [ 429.5, 227.338951250000036, 57.5, 227.338951250000036 ],
									"source" : [ "obj-6", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-307", 0 ],
									"source" : [ "obj-62", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-12", 0 ],
									"source" : [ "obj-7", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-5", 1 ],
									"source" : [ "obj-77", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-6", 0 ],
									"source" : [ "obj-9", 0 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 34.0, 90.0, 308.5, 22.0 ],
					"saved_object_attributes" : 					{
						"description" : "",
						"digest" : "",
						"globalpatchername" : "",
						"tags" : ""
					}
,
					"text" : "p phasor"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-308", 1 ],
					"source" : [ "obj-11", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 1 ],
					"source" : [ "obj-15", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-364", 1 ],
					"source" : [ "obj-18", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-29", 0 ],
					"source" : [ "obj-21", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-27", 0 ],
					"source" : [ "obj-22", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-31", 0 ],
					"midpoints" : [ 102.0, 227.5, 344.5, 227.5 ],
					"source" : [ "obj-22", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-32", 0 ],
					"midpoints" : [ 160.5, 216.5, 442.5, 216.5 ],
					"source" : [ "obj-22", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-308", 2 ],
					"source" : [ "obj-23", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-308", 3 ],
					"source" : [ "obj-24", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-364", 0 ],
					"midpoints" : [ 144.5, 317.5, 43.5, 317.5 ],
					"source" : [ "obj-26", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-364", 0 ],
					"source" : [ "obj-27", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-27", 1 ],
					"source" : [ "obj-28", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-14", 0 ],
					"source" : [ "obj-29", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-21", 0 ],
					"midpoints" : [ 43.5, 123.000000000000114, 236.5, 123.000000000000114 ],
					"order" : 0,
					"source" : [ "obj-308", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"order" : 1,
					"source" : [ "obj-308", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-33", 0 ],
					"source" : [ "obj-308", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"source" : [ "obj-31", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-7", 0 ],
					"source" : [ "obj-32", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-20", 0 ],
					"source" : [ "obj-33", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 0 ],
					"source" : [ "obj-364", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-308", 0 ],
					"source" : [ "obj-8", 0 ]
				}

			}
 ],
		"autosave" : 0
	}

}
