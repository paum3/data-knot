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
					"patching_rect" : [ 42.0, 195.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-16",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 174.0, 107.666666666666671, 63.0, 22.0 ],
					"text" : "lockout $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-15",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 174.0, 38.0, 47.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_exponent" : 3.0,
							"parameter_initial" : [ 30.000000000000011 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[16]",
							"parameter_mmax" : 1000.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "lockout",
							"parameter_type" : 0,
							"parameter_unitstyle" : 2
						}

					}
,
					"varname" : "live.dial[3]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-13",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 87.0, 38.0, 47.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 50 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[13]",
							"parameter_mmax" : 100.0,
							"parameter_modmode" : 0,
							"parameter_shortname" : "sensitivity",
							"parameter_type" : 0,
							"parameter_unitstyle" : 5
						}

					}
,
					"varname" : "live.dial[4]"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-30",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 87.0, 107.666666666666671, 77.0, 22.0 ],
					"text" : "sensitivity $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-29",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 4,
					"outlettype" : [ "", "", "signal", "signal" ],
					"patching_rect" : [ 42.0, 151.333333333333343, 106.0, 22.0 ],
					"text" : "dk.spectralshape~"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-30", 0 ],
					"source" : [ "obj-13", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-16", 0 ],
					"source" : [ "obj-15", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-29", 0 ],
					"midpoints" : [ 183.5, 140.5, 51.5, 140.5 ],
					"source" : [ "obj-16", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"source" : [ "obj-29", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-29", 0 ],
					"midpoints" : [ 96.5, 140.5, 51.5, 140.5 ],
					"source" : [ "obj-30", 0 ]
				}

			}
 ],
		"originid" : "pat-30455",
		"parameters" : 		{
			"obj-13" : [ "live.dial[13]", "sensitivity", 0 ],
			"obj-15" : [ "live.dial[16]", "lockout", 0 ],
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
			"objects" : "jpatcher, message, live.dial",
			"tags" : "audio, m4l",
			"description" : "349 x 268, containing 13 objects",
			"image" : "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6AZ1+Nva2i50Fy4q7e3tXr9X1dr2pkYD3aAOv2pbpr7qTb1Ure1gWu9BHX4V+fn5cd999xESEnKhuzJgSY06SPj7mcFg4K9//SuXX345BoOB22+/nbCwsC7TezJ58mTef/99NE0jLCyMhQsX9mrZs2fPZs2aNcyZM4e3336bu+66q8vrOp2Op556invvvfes1u10MjIyeOedd85qXm9q0xunq92FrNFAI+HvZ06nk23btlFfX09MTAwLFy7EarV2md6TyspKMjMzcbvdXHfddUyfPt3r5VosFhYtWsSmTZuoqanhiy++4JZbbmHYsGEAJCUl8fTTT3PFFVdgNpv7vJ4n8/X1xWazndW8mqYRHByMv79/v/Slp9pd6BoNNIPnpKUXrFYrjz76KMnJybS0tLBz505effVV2tvbmTVrFrfccgtBQUEUFhby6quvUlxczJIlSwgPDyc4OJjIyEiKiopYsWIFlZWVLFy4kJkzZ6LX6ykpKeGll17i2LFjjBo1iq+++oqlS5cC8PTTT/PUU095pr/88sts376d9957D4BbbrmFjIwM3n77bUaOHEl6ejq33HILRqORl19+mdbWVnJycvjLX/4CwA9+8APmzJnDPffc41k3i8WCv78/eXl5pKam8u6777J69WrPl83y5cupqKigvLz8nNfZz8+PJUuWMHbsWFwuFzt27ODPf/4zzc3NxMbGcs8995CUlERRURFr165l9+7dnnlNJhPLli3DZrPx8MMPEx0dzd13301sbCw1NTWsW7eOzz//nMmTJzNv3jzuvvtuAKZOncodd9zBq6++2qV2999//4Cs0UCg1Jb/lltuIT09nTfffJNNmzYxe/ZsJk2axMiRI1m6dCmVlZX8/e9/Jzo6miVLlgAQERHBpEmTKC0t5cMPPyQtLY2bb76ZpKQkbr/9dr755hveeOMNEhISWLBgAZqmER0dTWBgIJ999hkAn376KeXl5Z7ppaWl/OAHP/D0a/bs2Rw9ehSLxUJcXBxFRUXs2rULh8PBu+++S0lJCddeey16vR6Aa6+99pQP6NGjR8nNzeXee+8lLi6OqVOn0tra6jkvvXz5ch555BHKysrOeZ1nz55NRkYGW7ZsITMzk2uvvZbFixdjMBh45plniIuL44MPPkCn07F06VJ8fX2Bjt3/xx9/nDFjxvCnP/2JpqYmfvGLXxAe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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
