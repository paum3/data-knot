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
		"description" : "545 x 348, containing 7 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-16",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 203.0, 72.0, 63.0, 22.0 ],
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
					"patching_rect" : [ 203.0, 10.0, 47.0, 48.0 ],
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
					"patching_rect" : [ 116.0, 10.0, 47.0, 48.0 ],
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
					"patching_rect" : [ 116.0, 72.0, 77.0, 22.0 ],
					"text" : "sensitivity $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-56",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 274.0, 32.0, 24.0, 24.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_enum" : [ "off", "on" ],
							"parameter_initial" : [ 1 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "toggle[1]",
							"parameter_mmax" : 1,
							"parameter_modmode" : 0,
							"parameter_shortname" : "toggle",
							"parameter_type" : 2
						}

					}
,
					"varname" : "toggle"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-57",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 274.0, 72.0, 57.0, 22.0 ],
					"text" : "active $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-7",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 74.0, 72.0, 33.0, 22.0 ],
					"text" : "read"
				}

			}
, 			{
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
					"name" : "dk.corpuslist.maxpat",
					"numinlets" : 1,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "" ],
					"patching_rect" : [ 346.0, 156.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-95",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 5,
					"outlettype" : [ "signal", "signal", "", "signal", "signal" ],
					"patching_rect" : [ 36.0, 114.0, 144.0, 22.0 ],
					"text" : "dk.corpussampler~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-99",
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 36.0, 156.0, 45.0, 45.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-102",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.plotter.maxpat",
					"numinlets" : 1,
					"numoutlets" : 2,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 98.0, 156.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-95", 0 ],
					"midpoints" : [ 107.5, 400.941644651373508, 26.166271209716797, 400.941644651373508, 26.166271209716797, 104.110411162843377, 45.5, 104.110411162843377 ],
					"source" : [ "obj-102", 0 ]
				}

			}
, 			{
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
					"destination" : [ "obj-95", 0 ],
					"midpoints" : [ 212.5, 104.0, 45.5, 104.0 ],
					"source" : [ "obj-16", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-95", 0 ],
					"midpoints" : [ 125.5, 104.0, 45.5, 104.0 ],
					"source" : [ "obj-30", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-57", 0 ],
					"source" : [ "obj-56", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-95", 0 ],
					"midpoints" : [ 283.5, 104.0, 45.5, 104.0 ],
					"source" : [ "obj-57", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-95", 0 ],
					"midpoints" : [ 83.5, 104.0, 45.5, 104.0 ],
					"source" : [ "obj-7", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"midpoints" : [ 108.0, 145.526027907108414, 355.5, 145.526027907108414 ],
					"order" : 1,
					"source" : [ "obj-95", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-102", 0 ],
					"order" : 0,
					"source" : [ "obj-95", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-99", 1 ],
					"source" : [ "obj-95", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-99", 0 ],
					"source" : [ "obj-95", 0 ]
				}

			}
 ],
		"originid" : "pat-19747",
		"parameters" : 		{
			"obj-102::obj-77::obj-255" : [ "number[4]", "number[1]", 0 ],
			"obj-13" : [ "live.dial[13]", "sensitivity", 0 ],
			"obj-15" : [ "live.dial[16]", "lockout", 0 ],
			"obj-56" : [ "toggle[1]", "toggle", 0 ],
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
			"name" : "SP - Corpus Sampler",
			"objects" : "jpatcher, ezdac~, message, toggle, live.dial",
			"tags" : "audio, m4l",
			"description" : "545 x 348, containing 7 objects",
			"image" : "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xz/+cavO7XymTZvGm2++2ap9m5Obljhf7oKZo5aofw71r4u2Sk1N5bXXXmPx4sUsWbKEP/7xj9hstgavueqqq3jnnXfafCwhRHiQIqgDqKpKTEwMRqMx2KG0iM/nY+PGjZSXl5OSksL8+fOx2+0NtjelsLCQzZs3o+s6V111FVOnTm32caOioliwYAFr1qyhpKSElStXcv3119OvXz8AMjIyeOSRRxg3bhxWq7XN53k2i8VCXFxcq/ZVFIWYmBgiIiLaJZamchfsHLVE/XOof1201e23347X62XdunV88cUXpKSkMGfOHAAiIyOZP38+d955J5GRkW0+lhAiPITlI/L1jR8/nnnz5uH3+7FarTz11FNcdtlljBkzBkVR2LhxIy+//DI1NTUkJSXx4x//mPT0dMxmMzk5OTz55JOcPn2aIUOGMH/+fFJTUzl+/Hi7x2m32/n5z39OZmYmNTU1bN26lRdeeAGv18vMmTO5/vrrcTgcHDt2jBdeeIHjx4+zePFiEhMTiYmJITk5mZycHJYuXUphYSHz589nxowZaJpGbm4uzz77LKdPn2b48OF88cUX3HvvvQA88sgjPPzww4Htzz33HJs2beLtt98G4Prrr2fatGm88cYbDBkyhGHDhnH99ddjNBp57rnncLvdHDx4kL/85S8AXH311cyePZs77rgjcG5RUVFERERw6NAhBg0axFtvvcWyZcsCRdcDDzxAQUEB+fn57Z7Xs9lsNhYvXsyoUaPw+/1s2bKFl19+merqalJTU7njjjvIyMggJyeH5cuXs3379sC+ZrOZJUuWEBcXx3333UevXr1YtGgRqamplJSUsGLFCj799FMmTpzI3LlzWbRoEQCTJ0/m5ptv5oUXXmiQu7vuuivoOVJVlXnz5jF58mTsdjulpaUsW7aMtWvXomkaP/rRjxg9ejQ1NTV8+eWXbNu2rcE5vPXWWwwZMoSBAwfys5/9jMcee4xDhw4BsHTpUvbt28ff//53Fi5c2OjfXH09evSgsLCQEydOUFJSwvPPPx94zQ033MDMmTPZsWMHw4cPb9ccCCG6r7DvCYqKiiIjIwOAI0eOMH36dK666irWrFnDV199xVVXXcX06dMBWLBgAUOGDOGdd95h+fLlDB48mG9/+9vYbDaWLFlCbGws77//PomJie0e5/XXX8+wYcN47bXXWLNmDbNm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Bz8gLi6Om266iYiICL788ssW5ait/H4/u3fvZtKkSVx22WXMmDGDMWPGcODAAY4cOUJVVRU33HADw4YN4/bbb2fKlCmB8U1FRUX84Q9/wGg0cuedd7J//35qamq45ZZbGDlyJAsXLsRqtXLgwAHKysqA2nFeI0eObDDG6uzc1QlWjoxGIx6Ph/3795OUlMTs2bMD23cUIoOHAAAgAElEQVTt2sUll1zC1KlTmTp1Krfddhsul6vJc4Daa2H48OHk5eUFesma+purz+PxUFhYyDXXXMPAgQMZOnQo48aNk14gIUSbhH0R5Pf7G/Rk/PGPfyQnJ4ef/exnPPHEE+Tm5vL888/j9Xp56623GDVqFG+++SY33HADR44coW/fvlRUVPD444+TlpbG0qVLSU1NBcDr9bZbnO+88w7Z2dk8/vjj/P73v+fkyZO89957rF69mg8++IDZs2fzwgsvkJaWxnPPPRfouTi71wVg7969fPjhh9x88838+c9/ZuDAgbz44ov4/f7AulF1T+EsWLCACRMmNFhP6ujRo2RnZ3P8+PHAkz4+ny+Qx/3792MymXjmmWcwm82cOHGCw4cPU1hYyK5du86JJz8/n5dffpmLL76YiIgIrr32Wj744IPAm2Sds39X7aX+eT/33HOcOXOGn//859xzzz0cOXKEp59+moqKCp566in69OnD008/zcUXX8yLL75IWVlZYN9Tp07x9ttvM2HCBHr37s3TTz9Neno6TzzxBFdccQXvvvsun332Gdu2bWP37t0sWLCAxx9/nIqKiiZzF+wcrVixgoqKCl555RWWLl1KdnY2UNtb86c//YnTp0/zq1/9invuuYfVq1fz+eefNzgHVVUbxFNXBNcvhpv6mzvbH/7wh0Dvz5QpU8jNzWXFihXnvE5mhRZCNJcyadKktk/gEUJKS0ub9brIyEh0XaeqqqrBdk3TcDgcFBUVNbpffHw8hYWF5227bmBpa+K02WxomkZFRUWD7UajEbvd3mRcjTGbzdjtdgoKCpp8TURExDk5aA6j0YjBYKC6uhqLxcJrr73GypUrefXVV5vcx2Kx8NJLL/HAAw+0apqB5uQVmncN2O12vF4vTqezwXZFUYiLi7vg77j+6+Pj4ykqKjrnzTk6OpqamppzFvWsn7uzdXSOmspNXFwcZWVljRb2dU9p1T+P851DU5r6mzvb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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "data_knot", "Data Knot" ]
	}

}
