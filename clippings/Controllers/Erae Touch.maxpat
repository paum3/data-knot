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
		"rect" : [ 59.0, 106.0, 755.0, 520.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "570 x 442, containing 15 objects",
		"tags" : "audio",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-23",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 183.0, 405.0, 19.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "Z"
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "obj-24",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 168.0, 379.0, 50.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-21",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 127.0, 405.0, 19.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "Y"
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "obj-22",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 112.0, 379.0, 50.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-66",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 71.0, 405.0, 19.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "X"
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "obj-52",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 56.0, 379.0, 50.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-17",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 4,
					"outlettype" : [ "", "", "", "" ],
					"patching_rect" : [ 56.0, 344.0, 187.000000000000114, 22.0 ],
					"text" : "unjoin 3"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-12",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 106.0, 34.0, 51.0, 22.0 ],
					"text" : "initialize"
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-178",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.eraetouch.maxpat",
					"numinlets" : 4,
					"numoutlets" : 5,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "", "", "", "", "" ],
					"patching_rect" : [ 56.0, 71.0, 420.0, 240.0 ],
					"viewvisibility" : 1
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-178", 0 ],
					"midpoints" : [ 115.5, 62.492158367235959, 65.5, 62.492158367235959 ],
					"source" : [ "obj-12", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"source" : [ "obj-17", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-24", 0 ],
					"source" : [ "obj-17", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-52", 0 ],
					"source" : [ "obj-17", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-17", 0 ],
					"source" : [ "obj-178", 0 ]
				}

			}
 ],
		"originid" : "pat-3706",
		"snippetinfo" : 		{
			"name" : "SP - Erae Touch",
			"objects" : "jpatcher, message, unjoin, number, comment",
			"tags" : "audio",
			"description" : "570 x 442, containing 15 objects",
			"image" : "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HADApB7fZLJ169bzft3IwoULXzl69Oj1I0eOfHPr1q3z+z40AADOVlpa2qMbPaJ2F6XP51vo8/mKJe2L1jYBAOitqAVuzpw57ZJ2RWt7AAD0BdfgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE4AAAJhE4AIBJBA4AYBKBAwCYROAAACYROACASQQOAGASgQMAmETgAAAmETgAgEkEDgBgEoEDAJhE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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
