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
		"rect" : [ 59.0, 106.0, 1000.0, 780.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"boxes" : [ 			{
				"box" : 				{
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
					"patching_rect" : [ 0.0, 0.0, 322.0, 169.0 ],
					"viewvisibility" : 1
				}

			}
 ],
		"lines" : [  ],
		"originid" : "pat-12383",
		"parameters" : 		{
			"obj-67::obj-104" : [ "live.drop[4]", "live.drop", 0 ],
			"obj-67::obj-11" : [ "loop", "loop", 0 ],
			"obj-67::obj-126" : [ "lengthabsolute", "lengthabsolute", 0 ],
			"obj-67::obj-128" : [ "startabsolute", "startabsolute", 0 ],
			"obj-67::obj-138" : [ "voices", "voices", 0 ],
			"obj-67::obj-140" : [ "steal", "steal", 0 ],
			"obj-67::obj-167" : [ "gain", "gain", 0 ],
			"obj-67::obj-173" : [ "absoluteview", "absoluteview", 0 ],
			"obj-67::obj-193" : [ "pitch", "pitch", 0 ],
			"obj-67::obj-197" : [ "timestretch", "timestretch", 0 ],
			"obj-67::obj-2" : [ "out", "out", 0 ],
			"obj-67::obj-216" : [ "tabopen", "tabopen", 1 ],
			"obj-67::obj-255" : [ "speed", "speed", 0 ],
			"obj-67::obj-38" : [ "in", "in", 0 ],
			"obj-67::obj-46" : [ "incurve", "incurve", 0 ],
			"obj-67::obj-52" : [ "algorithm", "algorithm", 0 ],
			"obj-67::obj-55" : [ "start", "start", 0 ],
			"obj-67::obj-58" : [ "length", "length", 0 ],
			"obj-67::obj-67" : [ "outcurve", "outcurve", 0 ],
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
		"autosave" : 0
	}

}
