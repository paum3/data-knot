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
		"rect" : [ 59.0, 106.0, 640.0, 480.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "349 x 268, containing 13 objects",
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
					"patching_rect" : [ 31.0, 79.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-29",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 31.0, 36.0, 98.0, 22.0 ],
					"text" : "dk.descriptorsrt~"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"source" : [ "obj-29", 0 ]
				}

			}
 ],
		"originid" : "pat-4045",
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
			"name" : "SP - Onset Descriptors",
			"objects" : "jpatcher",
			"tags" : "audio, m4l",
			"description" : "349 x 268, containing 13 objects",
			"image" : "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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
