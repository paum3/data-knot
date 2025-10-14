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
					"numinlets" : 2,
					"numoutlets" : 4,
					"outlettype" : [ "list", "", "signal", "signal" ],
					"patching_rect" : [ 31.0, 36.0, 57.0, 22.0 ],
					"text" : "dk.mfcc~"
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
