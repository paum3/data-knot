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
		"rect" : [ 59.0, 106.0, 1066.0, 661.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "989 x 320, containing 43 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-1",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.descriptordisplay.maxpat",
					"numinlets" : 1,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 18.0, 161.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-10",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 307.0, 70.693823374230476, 35.0, 22.0 ],
					"text" : "reset"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-9",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 223.0, 27.693823374230476, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-7",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 223.0, 70.693823374230476, 71.0, 22.0 ],
					"text" : "calibrate $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-95",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 4,
					"outlettype" : [ "", "", "signal", "signal" ],
					"patching_rect" : [ 18.0, 70.693823374230476, 183.0, 22.0 ],
					"text" : "dk.descriptors~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-104",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 18.0, 115.846911687115238, 183.0, 22.0 ],
					"text" : "dk.controllers"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-104", 0 ],
					"midpoints" : [ 316.5, 104.270367530672857, 27.5, 104.270367530672857 ],
					"source" : [ "obj-10", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"source" : [ "obj-104", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-104", 0 ],
					"midpoints" : [ 232.5, 104.270367530672857, 27.5, 104.270367530672857 ],
					"source" : [ "obj-7", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-7", 0 ],
					"source" : [ "obj-9", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-104", 0 ],
					"source" : [ "obj-95", 0 ]
				}

			}
 ],
		"originid" : "pat-29647",
		"parameters" : 		{
			"obj-1::obj-61" : [ "live.numbox[4]", "live.numbox", 0 ],
			"obj-1::obj-64" : [ "live.numbox[5]", "live.numbox", 0 ],
			"obj-1::obj-67" : [ "live.numbox[6]", "live.numbox", 0 ],
			"obj-1::obj-68" : [ "live.numbox[7]", "live.numbox", 0 ],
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
			"name" : "SP - Controllers",
			"objects" : "jpatcher, message, toggle",
			"tags" : "audio, m4l",
			"description" : "989 x 320, containing 43 objects",
			"image" : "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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
