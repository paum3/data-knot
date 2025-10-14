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
		"rect" : [ 59.0, 106.0, 733.0, 646.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "656 x 572, containing 22 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-3",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 478.0, 70.0, 63.0, 22.0 ],
					"text" : "lockout $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-6",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 478.0, 8.0, 47.0, 48.0 ],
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
					"id" : "obj-9",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 391.0, 8.0, 47.0, 48.0 ],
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
					"id" : "obj-12",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 391.0, 70.0, 77.0, 22.0 ],
					"text" : "sensitivity $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-1",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 202.0, 274.0, 35.0, 22.0 ],
					"text" : "clear"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-23",
					"maxclass" : "button",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 356.0, 157.0, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-4",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 4,
					"outlettype" : [ "list", "", "signal", "signal" ],
					"patching_rect" : [ 310.0, 115.0, 57.0, 22.0 ],
					"text" : "dk.mfcc~"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 12.0,
					"id" : "obj-32",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 403.0, 527.0, 30.0, 20.0 ],
					"saved_attribute_attributes" : 					{
						"textcolor" : 						{
							"expression" : "themecolor.theme_textcolor"
						}

					}
,
					"text" : "loss"
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "obj-33",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 322.0, 526.0, 77.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-34",
					"maxclass" : "multislider",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 322.0, 355.0, 346.0, 156.0 ],
					"setminmax" : [ 0.0, 0.100000001490116 ],
					"setstyle" : 5
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-30",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 356.0, 229.0, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-26",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 356.0, 273.0, 68.0, 22.0 ],
					"text" : "trainmlp $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-28",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 138.0, 274.0, 53.0, 22.0 ],
					"text" : "class $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-27",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 12.0, 273.0, 49.0, 22.0 ],
					"text" : "train $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-8",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 247.0, 274.0, 32.0, 22.0 ],
					"text" : "print"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-5",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 289.0, 274.0, 34.0, 22.0 ],
					"text" : "write"
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-15",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.classifierdisplay.maxpat",
					"numinlets" : 1,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "int" ],
					"patching_rect" : [ 12.0, 355.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-14",
					"maxclass" : "number",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 255.0, 355.0, 50.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-16",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "int", "float" ],
					"patching_rect" : [ 12.0, 314.0, 330.0, 22.0 ],
					"text" : "dk.classcreate"
				}

			}
, 			{
				"box" : 				{
					"activebgcolor" : [ 0.188235294117647, 0.188235294117647, 0.188235294117647, 1.0 ],
					"activebgoncolor" : [ 1.0, 0.349019607843137, 0.372549019607843, 1.0 ],
					"id" : "obj-44",
					"maxclass" : "live.text",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 12.0, 229.0, 53.0, 22.0 ],
					"saved_attribute_attributes" : 					{
						"activebgcolor" : 						{
							"expression" : ""
						}
,
						"activebgoncolor" : 						{
							"expression" : "themecolor.live_record"
						}
,
						"valueof" : 						{
							"parameter_enum" : [ "val1", "val2" ],
							"parameter_linknames" : 1,
							"parameter_longname" : "learn[4]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_shortname" : "learn",
							"parameter_type" : 2
						}

					}
,
					"text" : "train...",
					"texton" : "train...",
					"varname" : "learn[4]"
				}

			}
, 			{
				"box" : 				{
					"fontsize" : 10.555534164108179,
					"id" : "obj-17",
					"maxclass" : "live.tab",
					"num_lines_patching" : 10,
					"num_lines_presentation" : 0,
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 99.0, 18.0, 97.0, 237.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_enum" : [ "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten" ],
							"parameter_initial" : [ 0.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.tab[5]",
							"parameter_mmax" : 9,
							"parameter_modmode" : 0,
							"parameter_shortname" : "live.tab[2]",
							"parameter_type" : 2,
							"parameter_unitstyle" : 9
						}

					}
,
					"varname" : "live.tab[1]"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-16", 0 ],
					"midpoints" : [ 211.5, 305.25, 21.5, 305.25 ],
					"source" : [ "obj-1", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-4", 0 ],
					"midpoints" : [ 400.5, 103.5, 319.5, 103.5 ],
					"source" : [ "obj-12", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-14", 0 ],
					"midpoints" : [ 177.0, 345.25, 264.5, 345.25 ],
					"source" : [ "obj-16", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-15", 0 ],
					"hidden" : 1,
					"midpoints" : [ 332.5, 345.75, 21.5, 345.75 ],
					"order" : 1,
					"source" : [ "obj-16", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-15", 0 ],
					"source" : [ "obj-16", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-34", 0 ],
					"midpoints" : [ 332.5, 343.375, 331.5, 343.375 ],
					"order" : 0,
					"source" : [ "obj-16", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-28", 0 ],
					"source" : [ "obj-17", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-16", 0 ],
					"midpoints" : [ 365.5, 304.5, 21.5, 304.5 ],
					"source" : [ "obj-26", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-16", 0 ],
					"source" : [ "obj-27", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-16", 0 ],
					"midpoints" : [ 147.5, 304.5, 21.5, 304.5 ],
					"source" : [ "obj-28", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-4", 0 ],
					"midpoints" : [ 487.5, 103.5, 319.5, 103.5 ],
					"source" : [ "obj-3", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-26", 0 ],
					"source" : [ "obj-30", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-33", 0 ],
					"source" : [ "obj-34", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-16", 0 ],
					"midpoints" : [ 332.166666666666686, 304.75, 21.5, 304.75 ],
					"order" : 1,
					"source" : [ "obj-4", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-23", 0 ],
					"order" : 0,
					"source" : [ "obj-4", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-27", 0 ],
					"source" : [ "obj-44", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-16", 0 ],
					"midpoints" : [ 298.5, 304.5, 21.5, 304.5 ],
					"source" : [ "obj-5", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-3", 0 ],
					"source" : [ "obj-6", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-16", 0 ],
					"midpoints" : [ 256.5, 304.5, 21.5, 304.5 ],
					"source" : [ "obj-8", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-12", 0 ],
					"source" : [ "obj-9", 0 ]
				}

			}
 ],
		"originid" : "pat-43168",
		"parameters" : 		{
			"obj-15::obj-3" : [ "live.tab[1]", "live.tab", 0 ],
			"obj-17" : [ "live.tab[5]", "live.tab[2]", 0 ],
			"obj-44" : [ "learn[4]", "learn", 0 ],
			"obj-6" : [ "live.dial[16]", "lockout", 0 ],
			"obj-9" : [ "live.dial[13]", "sensitivity", 0 ],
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
			"name" : "class create",
			"objects" : "live.tab, live.text, jpatcher, number, message, toggle, multislider, comment, button, live.dial",
			"tags" : "audio, m4l",
			"description" : "656 x 572, containing 22 objects",
			"image" : "iVBORw0KGgoAAAANSUhEUgAAAqQAAAJYCAYAAAC0FvTLAAAABHNCSVQICAgIfAhkiAAAIABJREFUeJzs3Xl8lPW5///XbJkl22RlCwFC2PdFdkhUNgv6RUH9KipatSi1WutSa9Va7ff0tC7Vth71qHWten5VcKGuiFJQdmSRLWE1QMi+T2Yy2++PHKbEsIQtM8m8n4+HD809c99zfS5iuPJZDRMmTAgiIiIiIhImxnAHICIiIiLRTQWpiIiIiISVClIRERERCSsVpCIiIiISVipIRURERCSsVJCKiIiISFipIBURERGRsFJBKiIiIiJhpYJURETOObPZfErXT/aaiLQvKkhFROScuuyyy3jggQcAyM3NJT09vdn1lt7Tnj355JNkZWW1+P3Tpk3jpz/96Wl/XrTkVdoG/fopIiLHZDabiYuLo7KyMnQtNjYWv9+P2+0GwGAwYDQacTgc1NTUhN6XkJCAy+XC5/PxzTffsHPnTgwGA5MnT6a6upqSkpIm1wGCwcaTrI1G43HvMRqN+P3+0GcffV9bZzQ27SM6OodH2O12gsEgbrc71H5ongun0xn6cztWfoPBYJO8tpccSttlyszMfDjcQYiISGTJzs7mN7/5DTNmzMDn85Gfn8+8efO46aabmDx5MiUlJcTExPDHP/6RSZMmcckll+D3+8nPz2fBggVcf/31jB07lrVr1zJkyBBGjx7NwIED6d+/PyNHjqRbt24AjB49mt69ezNx4kTWrFnDhRdeyNVXX43b7T7mPZdeeimBQIC9e/dy5513kpqaSl5eXpizdXZMnz6d1atX4/f7ueWWW5g3bx65ubns2rWL8vJy5s6dy/z585k+fTpVVVXExMSQnJxMcXExv/vd76ipqcFisXDHHXdw+eWXM3ToUDZu3MjUqVMZN24cGzduJDc3l1mzZtG/f/8meV2zZk24my9RTkP2IiLSzLBhw3C5XDz55JNUVVXRo0cPJk2axHPPPcfGjRuZOXMmACaTieeff5633nqLqVOnYrVaGTFiBAsXLuTjjz/GarUCjb2tL730EocOHeKZZ57hL3/5S+j6qlWrGDhwIHa7nbFjx4aKo2Pds3z5ciZNmkR8fDz9+/dn3bp14UnQOTR27Fji4+O56667WLduHVdccQXdunVj/PjxPPzww7zyyitkZ2cDkJGRwT333MMHH3zA8uXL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VigmJkYXXnihEhISVF1drZdeekmrV69WYmKi8vPzZVmWFi1apPT0dCUlJWnw4MEqKirSo48+qvLy8lavNWjQIJWXl6u4uFhVVVV68skn1dzcLEmaM2eOZsyYoY0bN2rs2LGn8FbgVERFRSklJSWsr3H0FxO/369zzz1X8+fP13PPPae4uDjNnTtXc+fONXKhTE9sf0/Ys2dP6G+rPS1h6ZNPPlFZWVkPVXY8v9+vNWvWqLa2ttfU1F3CuX+tqanRs88+qx07dmjkyJHy+/16/fXXNWbMGI0bN047d+7U008/rerq6lA9kyZN0i233KLS0lLl5uZq7969WrJkiXbt2tWq7pycHPn9fn3++ecaM2aM7r//fkVERCgQCCg3N1d33XWXVq5cqZkzZ/bo+wmg9+tyIH377bd166236q233lJZWZkyMzOVmZmplStXKjY2Vl//+tf1pz/9SUVFRfrqV7+qRYsWafXq1YqPj9fQoUMlSRkZGZo0aZJWrlyptWvXasGCBZo9e7aeffbZVq+1atUq3XzzzTr77LP1wQcfaN26dTpw4IAk6U9/+pNeffVVzZgxg0DaQ2bMmKGrrrpKycnJ2rx5s55//vlWj2dkZOi2227TsGHD5HQ6VVRUpF/+8pc6fPiwFi5cqEsvvVR2u1379+/XY489puLi4nbbj9ZbvpicbPujoqJ0yy236Nxzz5VlWVqzZo2WLFmi5uZmXXDBBbr22muVlpamQCCgjz/+WI8//rjOO+883XDDDQoEAoqOjtbDDz+snTt3dku9JwoT3/3ud3X66acrIyNDBw4cUGFhoWw2myIjI/Xss89qy5YtGj16tJxOpz788EP95je/aRWWfvKTn3Rbnc8//7xefPFFrV69WldccYXmzJmje+65R6WlpbrjjjtUX1+viIiIUL0HDx5UcnKyVq1apTvvvLNVTV6vV4sWLVJOTo6qq6u1fPlyrVy5slvq7Anh3L+++OKLoedbsmSJpk2bpv/8z//Url279Prrr2vBggWaPn16qzmG4+LilJ2drUAgoGXLlumqq67S/fffr29+85vy+Xyh5dasWaNrr71WDz/8sMrKyjRq1Cht2LBBknT48GHdeOONampq0syZM7ulFxdA/9HlU/YtO5m1a9eG5vN7+eWXtXjxYn300UdasmSJnn/+ee3evVt79+6Vy+Vq83n27Nmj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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
	}

}
