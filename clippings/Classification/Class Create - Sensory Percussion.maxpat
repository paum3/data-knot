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
					"id" : "obj-17",
					"maxclass" : "live.tab",
					"num_lines_patching" : 11,
					"num_lines_presentation" : 0,
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 99.0, 18.0, 97.0, 237.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_enum" : [ "center", "edge", "rim shoulder", "rim tip", "rimshot center", "rimshot edge", "cross stick", "damped", "stickshot", "shell", "void" ],
							"parameter_initial" : [ 0.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.tab[5]",
							"parameter_mmax" : 10,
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
					"midpoints" : [ 211.5, 304.75, 21.5, 304.75 ],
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
					"midpoints" : [ 177.0, 344.75, 264.5, 344.75 ],
					"source" : [ "obj-16", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-15", 0 ],
					"hidden" : 1,
					"midpoints" : [ 332.5, 345.25, 21.5, 345.25 ],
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
					"midpoints" : [ 332.5, 342.875, 331.5, 342.875 ],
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
					"midpoints" : [ 365.5, 304.0, 21.5, 304.0 ],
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
					"midpoints" : [ 147.5, 304.0, 21.5, 304.0 ],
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
					"midpoints" : [ 332.166666666666686, 304.25, 21.5, 304.25 ],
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
					"midpoints" : [ 298.5, 304.0, 21.5, 304.0 ],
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
					"midpoints" : [ 256.5, 304.0, 21.5, 304.0 ],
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
		"originid" : "pat-41310",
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
			"image" : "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tGmEhIR4tDfmzJkz7NixA5fLxa9+9SsGDx7c5PcNDg5m+vTp/PTTT5SVlfHNN98wfvx4OnXqBNStNLJw4UL69u1LYGDgFd/n+QICAoiIiLiscxUKBeHh4R7j/q9EY7nzdo6E/5BJTUIIIRoVEhLC448/TnJyMrW1tezatYvXX38du93OyJEjGT9+PGFhYRw/fpzXX3+dEydOMHv2bKKjowkPDyc2Npb8/Hyee+45zpw5w7Rp0xgxYgQqlQqj0chLL73E6dOnueGGG/jxxx+ZO3cuAAsXLuSZZ55xt7/88sts376djz76CIDx48czZMgQPvjgA7p27Ur37t0ZP348Go2Gl19+GavVyuHDh3n77bcBuPXWWxk7diyzZs1y31twcDAGg4EjR46QmprKihUreP/9990F8JNPPklJSQlFRUVXPc96vZ7Zs2fTq1cvnE4nO3fu5K233sJsNpOQkMCsWbNISkoiPz+fVatWsWfPHve5Op2OBQsWEBERwaOPPkq7du2YOXMmCQkJlJWVsXr1ar7++msGDBjAlClTmDlzJgCDBg1i0qRJvP766x65e/DBB30yR6J1kx5SIYQQjRo/fjzdu3fnvffe46effmLMmDH079+frl27MnfuXM6cOcPKlStp164ds2fPBqBt27b079+fgoICPv/8c7p168Ydd9xBUlISEydOZMuWLbz77rt06NCB+++/H4VCQbt27QgNDWXdunUArF27lqKiInd7QUEBt956qzuuMWPGcOrUKYKDg0lMTCQ/P5/du3djsVhYsWIFRqOR0aNHu5e6Gz16dIOi6dSpU+Tk5DBnzhwSExMZNGiQx4L1Tz75JI899ph7JZCracyYMQwZMoTNmzezY8cORo8ezYwZM1Cr1Tz77LMkJiby2WefoVQqmTt3rnvWulqt5qmnnqJnz568+eab1NTU8Mc//pHo6GhWrVpFVVUVDz/8MD179nTnql5wcDAJCQkNcuerORKtm/SQ+pCysjKPHZHE1eV0OgkJCfF2GEL4NKVS6X48/M0333DgwAFyc3OZNGkSAJ988gkmkwmtVsvkyZPdj5CPHTvG888/D0CfPn2IiopyF4dhYWEUFRXx1FNPNRgSVN/zt337do/hO+vXr2f48OGkpKRgs9mIj4/njTfecH8NV1VVcfz4cZKSktixYwc1NTXcdttt3HjjjZw8eZKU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sXLlStXX17d668Kjt9/c3GxqGAUAAOGDQIoO85e//MXsEgAAQARi2icAAACYihbSMBIIBOT1es0uo8dgMBUAAOGBQBomLBaLqqqqVF1dbXYpPUqvXr3MLgEAgB6PQBom3G633G632WUAAAB0OfqQAgAAwFS0kIYJv99Pn0YTWCyWFpP7AwCArkcgDRPB/qMWC43WXSUQCCg+Pp6J8QEAMBmBNIwkJCSYdqemnih4pyYAAGAumuMAAABgKgIpAAAATEUgBQAAgKkIpGiTzUYXYwAA0PkIpAg5//zzlZKSIkm68sordccdd7S63hlnnKHf/va3J9zeo48+qqysrBOuFxUVpalTpzL9EgAAPRSBtAezWq2hW2cahqGLLrpIWVlZMgxDq1at0tKlS0Pr2mw2xcbGHrMNwzBaTFWVkJAgwzAkSXa7XVLrt+c8cll0dLSuuOIKOZ3OjtkxAAAQUbgm20P169dPP/jBD+RyufTWW28pIyNDaWlpuvnmm7V582bl5+dryJAhys/P17nnnqsrrrhC8fHx+uSTT/Txxx9LOhwkf/zjH2vfvn1avHix7r77bqWkpGjTpk165plnJEk//OEP5Xa79cUXX+jpp59Wv379dN111yk7O1t79uzRH//4x1BL7AMPPKD33ntP//znP017XwAAQNejhbSHGjlypBoaGvTEE0+opqZGL774ooqLi/XMM8/o6aeflnS4VdRiseiqq67S0qVLdf/99yspKUkul0sul0s/+tGPVF5erpdfflkDBgxQcnKynnzySW3fvj3UOvrRRx9p3rx5Gj58uDIyMjRlyhTt2rVL99xzjwKBgC688EI9/PDDkqR77rmHMAoAQA9EIO2hPv30U1VUVOi2227T4MGD21yvd+/ecrlcWrNmjYqLi/XEE0+ooaFBhmHojDPOUENDgwKBgHbs2KG1a9fq+9//vsaPHx8aELVp0ybt379f5eXlSkhI0KBBg/T555+rsrJSW7ZsUXZ2dlftMgAACFME0h7q4osv1urVq/U///M/GjNmjBwOh5qampSYmKj4+PjQegcOHFAgENCECROUlpamRx55RKmpqfJ4PHrkkUc0evRojRo1SmPGjFF9fb3uu+8+paSkqG/fvpKk5ubmFv/u3btXY8eOVVJSkoYNG6Zt27aF7paUnJzcaj9VAADQvdGHtIfauXOnZs6cKavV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EAioX79+uv3227Vs2TJNnTq1S99PAOHvlAPpe++9p1tvvVXvvPOODh06pKysLGVlZWnZsmWKiYnRddddp7/97W8qLCzUt7/9bc2dO1crVqxQXFyc+vTpI0lKT0/XhAkTtGzZMq1atUqzZs3S1VdfrWeffbbFay1fvlw333yzzjrrLH300Udas2aN9u3bJ0n629/+ptdee02XXnopgbSLXHrppbriiiuUmJiojRs36rnnnmvxeHp6um677Tb17dtXDodDhYWFevTRR1VcXKw5c+bokksukdVq1d69e/XYY4+pqKiozeVHCpcPJifaf6fTqVtuuUXjxo2TYRhauXKlFi5cqMbGRp133nmaOXOmUlJSFAgE9Nlnn+kPf/iDzjnnHM2ePVuBQEAul0sPPfSQduzY0SH1Hi9M/PCHP9SAAQOUnp6uffv2qaCgQBaLRXa7Xc8++6w2b96sYcOGyeFw6OOPP9Yf//jHFmHpV7/6VYfV+dxzz+mFF17QihUrdPnll+uaa67RnXfeqZKSEv3sZz9TbW2tbDZbqN79+/crMTFRy5cv189//vMWNfl8Ps2dO1c5OTmqrKzUkiVLtGzZsg6psyt05vH1hRdeCG1v4cKFuvjii/X//t//086dO/XGG29o1qxZmjx5cos5hmNjY9W7d28FAgEtXrxYV1xxhX7xi1/ou9/9rpqamkLrrVy5UjNnztRDDz2kQ4cOaejQoVq3bp0kqbi4WDfeeKMaGho0derUDmnFBdB9nPIl++BBZtWqVaH5/F5++WUtWLBAn376qRYuXKjnnntOX331lXbv3i23293qdnbt2qUFCxbotddeU35+fquX3F5//XXNnz9fhYWFOv/887Vw4ULl5eVJkiorK8NmpGxPkJubq5/85Ceqq6vT66+/rjFjxmjOnDkt1rn55puVm5urRYsW6c0339TQoUN11VVXqV+/fpoxY4Y+/fRTPf/888rJydGNN97Y5vKjLV++XGeddZZmzJih4cOHKz4+PvSz/9vf/qbZs2frs88+M33/58yZo2nTpuk///mPPv30U02bNk0XX3yxnE6nbr/9dnm9Xv3pT3/S1q1bdfnllys3N1dxcXHq16+fJKmgoED79+/vsJqDYSI5OVmLFy9WWlpaqOUqIyNDubm5ys/P19atW5Wenq6kpCQZhqGsrCxNmTJFH374ofLz8/Wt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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
	}

}
