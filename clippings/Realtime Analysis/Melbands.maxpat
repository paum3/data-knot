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
					"patching_rect" : [ 31.0, 36.0, 91.0, 22.0 ],
					"text" : "dk.melbandsrt~"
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
