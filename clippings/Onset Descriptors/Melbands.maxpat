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
					"outlettype" : [ "list", "", "signal", "signal" ],
					"patching_rect" : [ 42.0, 151.333333333333343, 84.0, 22.0 ],
					"text" : "dk.melbands~"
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
			"image" : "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u1ujgW5Ih7+5ubm/V2FQaWlp8fi9qta2OzUa6IZ0+FXbM12s7tRL1doOpe0e0uFXkY+PD/fddx+BgYH9vSoDltSolYS/lxkMBv70pz9x5ZVXYjAYWLBgASEhIe2md2XKlCm88847aJpGSEgIS5cu7day586dy8aNG5k3bx5vvPEGP/nJT9q9rtPpePzxx7n33nt7tG3nk56ezptvvtmjeT2pTXecr3b9WaOBRsLfyxwOBzt27KC6upqoqCiWLl2KzWZrN70rZWVl7Nq1C5fLxfXXX8+MGTM8Xq7VamXZsmV8+eWXVFRU8OmnnzJ//nySkpIASEhI4IknnuCqq67CbDZf9Haey9vbm6CgoB7Nq2kaAQEBWCyWXlmXrmrX3zUaaIbOSUsP2Gw2HnnkERITE2lsbGTPnj289NJLtLS0MGfOHObPn4+/vz95eXm89NJLnDhxghUrVhAaGkpAQADh4eHk5+fz1FNPUVZWxtKlS5k9ezZ6vZ6CggKef/55iouLGT16NF988QWrVq0C4IknnuDxxx93T3/hhRfYuXMnb7/9NgDz588nPT2dN954g1GjRpGWlsb8+fMxGo288MILNDU1kZmZyR//+EcAbrjhBubNm8c999zj3jar1YrFYiE7O5uUlBTeeustNmzY4P6yWbNmDaWlpZSUlPR5nX18fFixYgXjxo3D6XSye/duXnnlFRoaGoiOjuaee+4hISGB/Px8Nm3axL59+9zzmkwmVq9eTVBQEA899BCRkZEsX76c6OhoKioq2Lx5M5988glTpkxh0aJFLF++HIBp06axcOFCXnrppXa1W7ly5YCs0UCg1J5//vz5pKWlsX79er788kvmzp3L5MmTGTVqFKtWraKsrIy//OUvREZGsmLFCgDCwsKYPHkyhYWFvPfee6SmpnLrrbeSkJDAggUL+Oabb3jttdeIi4tjyZIlaJpGZGQkfn5+fPzxxwB89NFHlJSUuKcXFhZyww03uNdr7ty5nDp1CqvVSkxMDPn5+ezduxe73c5bb71FQUEB1113HXq9HoDrrruuwwf01KlTZGVlce+99xITE8O0adNoampyn5des2YNDz/8MEVFRX1e57lz55Kens62bdvYtWsX1113HXfffTcGg4Enn3ySmJgY3n33XXQ6HatWrcLb2xto7f4/+uijjB07lj/84Q/U1dXx85//nNDQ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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
