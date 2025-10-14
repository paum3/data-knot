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
		"description" : "365 x 155, containing 11 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-3",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 201.0, 79.0, 63.0, 22.0 ],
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
					"patching_rect" : [ 201.0, 17.0, 47.0, 48.0 ],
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
					"id" : "obj-1",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 114.0, 17.0, 47.0, 48.0 ],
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
					"patching_rect" : [ 114.0, 79.0, 77.0, 22.0 ],
					"text" : "sensitivity $1"
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-2",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.classifierdisplay.maxpat",
					"numinlets" : 1,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "int" ],
					"patching_rect" : [ 349.0, 177.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-30",
					"items" : [ "class", ",", "index", ",", "normalized" ],
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 277.0, 43.0, 87.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-27",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 277.0, 79.0, 59.0, 22.0 ],
					"text" : "output $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-25",
					"maxclass" : "newobj",
					"numinlets" : 9,
					"numoutlets" : 9,
					"outlettype" : [ "", "", "", "", "", "", "", "", "" ],
					"patching_rect" : [ 14.0, 177.0, 311.0, 22.0 ],
					"text" : "route 1 2 3 4 5 6 7 8"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-24",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 349.0, 79.0, 33.0, 22.0 ],
					"text" : "read"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-8",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 5,
					"outlettype" : [ "", "", "signal", "signal", "" ],
					"patching_rect" : [ 14.0, 130.0, 198.0, 22.0 ],
					"text" : "dk.classdescriptors~ @output index"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-12", 0 ],
					"source" : [ "obj-1", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-8", 0 ],
					"midpoints" : [ 123.5, 115.5, 23.5, 115.5 ],
					"source" : [ "obj-12", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-8", 0 ],
					"midpoints" : [ 358.5, 115.5, 23.5, 115.5 ],
					"source" : [ "obj-24", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-8", 0 ],
					"midpoints" : [ 286.5, 115.5, 23.5, 115.5 ],
					"source" : [ "obj-27", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-8", 0 ],
					"midpoints" : [ 210.5, 115.5, 23.5, 115.5 ],
					"source" : [ "obj-3", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-27", 0 ],
					"source" : [ "obj-30", 0 ]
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
					"destination" : [ "obj-2", 0 ],
					"midpoints" : [ 202.5, 164.300000000000011, 358.5, 164.300000000000011 ],
					"source" : [ "obj-8", 4 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-25", 0 ],
					"source" : [ "obj-8", 0 ]
				}

			}
 ],
		"originid" : "pat-43442",
		"parameters" : 		{
			"obj-1" : [ "live.dial[13]", "sensitivity", 0 ],
			"obj-2::obj-3" : [ "live.tab[1]", "live.tab", 0 ],
			"obj-6" : [ "live.dial[16]", "lockout", 0 ],
			"parameterbanks" : 			{
				"0" : 				{
					"index" : 0,
					"name" : "",
					"parameters" : [ "-", "-", "-", "-", "-", "-", "-", "-" ]
				}

			}
,
			"parameter_overrides" : 			{
				"obj-2::obj-3" : 				{
					"parameter_invisible" : 0,
					"parameter_modmode" : 0,
					"parameter_range" : [ "center", "edge", "rim shoulder", "rim tip" ],
					"parameter_type" : 2,
					"parameter_unitstyle" : 9
				}

			}
,
			"inherited_shortname" : 1
		}
,
		"snippetinfo" : 		{
			"name" : "SP - Class Match Descriptors",
			"objects" : "jpatcher, message, route, umenu, live.dial",
			"tags" : "audio, m4l",
			"description" : "365 x 155, containing 11 objects",
			"image" : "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Kqr9fTFWq7XyOC1wzSFncnvo0CEWLVrE+vXrsdvtuLm50b9/f6f6b8m5FUKIxkpWDm/mrObKAsjF1bnb2leuXElBQQG///67U9u7uFS+hSwW5xfSbC6czW1FRQWffvop27dvJz4+vtnltmo+l6h/cplWiMZHCqdmrsSQjT6kM66evigUCux2+wW3T09PZ/ny5U737+XlBUBZWdllxdkUXWpuk5OTSU5Odrr/lpxbIYRorOQaQDN35mQSAEqVK34h9bsmkEKhcEx2rprI3JJIboUQouWRwqmZS/tru2MkpHPvUfXad3BwMK6urhQWFrbIUZErmdtWrVq16NwKIURjJYVTM1dekk9RVuXlodDoAbh71t+ciejoaABOnDhRb302JVcytx07dgRabm6FEKKxksKpBdj1+6cAKFRqBo6/u176bNu2LYGBgVRUVJCSklIvfTZFklshhGhZpHBqAU6n7CUvfT8AgRE9iRv4z8vqT6fT0aNHD6ByscfGftfXlSS5FUKIlkUKpxZi/VcvYzEWAxAzYCrdB99cp368vb0ZPHgwrq6upKWlkZqaWo9RNk2SW+d5eHjwxRdfEBcX19ChCCFEnchyBC1ERVkRv326mOumvYBS7U5MwmRahcfy66fPYDEbneojMjKS7t274+LiQlZWluOBti2d5NZ5CoUCHx+fFrMaukajoXXr1hfcJiMjQ24AEKIJkcKpBcnLPM7PHz3KiFuewsVdh1bn6/QHO0BERAQuLi6kpqayY8cObDbbFYy2aZHcni80NJS5c+cSGRlJWloaK1eu5MCBA47XlUol06dPZ8CAAeh0OgwGA8uXL2fjxo307NmTuXPnotfrMRgMrFixgnXr1tXa3lhVVFQwefJkEhISanx98+bNPPfcc1c5KiHE5ZBLdS1M/pnjrHxjLlkp29n607JL2nfXrl1s2bKFbdu2NYsP9vomuf2bi4sLzz77LGFhYXz99dcolUoWLlyIh8ffq6z379+fyZMns3PnTj744AOUSiVz584FYP78+ZSVlbFs2TIMBgP33HMP7u7utbY3Vlarleeee87xwOezVRVNVY/WEUI0DTLi1AKZjCX8tuLSf8s1GAzyeI2LkNxWCgsLo1WrVixZsoRff/2VTZs2MXbsWLRarWObnJwc3n33Xb7//nsiIiJITU0lPj4eqByN0mg0KJVK3njjDXx9fbFYLLW2N2ZVxdNjjz3mGHmSokmIpksKpxbKw8ODioqKWkc3FAoFHh4etc69cHd3x2h0/lJUc1PT+V9uTpuTNm3aAJCUVLm6elZWFu+99161uU05OTn06dOH2267DZVKhd1udywo+s4773Dffffx4IMPYrVa+f3339m/f3+t7Y3d2cUTIEWTEE2YFE7N2HXXXceNN97o+HrNmjWsWrWKO++8kx49emA0Gvnoo4/Om4gcExPDnDlz8PT05PDhw7z55puOIsHd3Z1//etfBAcHs2rVKtasWUOXLl2YNWsWjz/+OCUlJVf1HK+26OhoZs6cib+/vyM3ZrP5snLaHBUVFQGVBVR6ejo6nY7Zs2fz66+/OraZNm0a7du359VXX2X37t1cd911TJs2DYVCgUql4t5778Xf359x48YxbNgw1q9fX2P7unXr2LVrV0OdqtOqiqeqfwshmiaZ49SM+fn5sWHDBubPn8/8+fNZtWoVAwYMoH379ixZsoQNGzYwbdq0anNEVCoVM2fOZPfu3fz73/8mKCiI4cOHO17v2rUrpaWlPPXUU1x33XVotVpuu+02li9f3uyLJoBBgwaxfft2Hn74YSIiIujWrdtl5xQqR6PUajUuLpW/y3h6eqJQKByvu7i4oNfX38rkV1pKSgqlpaVMmjSJ2NhYbrvtNgYOHEhOTo5jG7Vajdls5vDhwwQHBzN27FgA3NzcuOOOO5g/fz5FRUX89ddfAFgslhrbzWbz1T/BOrJarVI0CdHEyYhTMxYQEIC7uzvjx4/nr7/+Ys+ePXTq1ImDBw+SlJREamoqI0aMIDw83PEhFBQUhI+PDz/++CM5OTns2rWLzp078/333wOQlpZGaGgoDzzwAAcPHmT69Ons37+f3bt3N+SpXjVvv/02/v7+xMbGolarKSgooEePHpeV0/DwcP71r39RUlKC2Wzm6NGj9OnTh5ycHF544QWCg4O555578PDwYOXKlfz0008NmQKnFBcXs2TJEu6//36WLl1Kdna2Y0J31aXMVatW0alTJ95//30sFgv79+/Hx8eH8PBwli1bxl133cVbb72F1Wrll19+Yf/+/TW2Hzx4sIHPVgjRkkjh1IxptVr0ej05OTnMnj2bL7/8Ep1O57glvLy8nMLCQry8vBz76HQ6zGazY2QgMzOT2NhYx+tZWVk8+uij+Pj40LZtW0aPHs3SpUsJDQ0lPT396p5gA4mMjGTs2LEolUpKS0svO6dQOSr1n//8h7Fjx9K+fXsefvhhHnvsMTp37kzbtm0dd5L5+PhcvRO9TH/++SdbtmzBz8+P3NxcR/vIkSMd/545cyZ+fn4UFhaeN8n7zz//JCgoiPz8fMeo0p9//lljuxBCXC1SODVjL7/8MiaTCQCj0UivXr0oKioiJCQEqJzM7O3tTXFxsWOfoqIi1Go1AQEB5OTk0KpVq2qvQ+Vogru7OzfeeCPfffcdTzzxBGazmR9//LFRr6lTHwICAti+fTs7duzg/vvvZ9iwYfWS07KyMtLT0zlx4gQKhYKCggIyMjLQarVs3ryZyMhI7rvvPnbs2MGff/55Vc/5ctjt9mpFU03y8vJqfS0rK+uS2oUQ4kqTOU7NlLu7Oy+//DKDBw9Gr9fTtm1bCgsLSUpKokuXLnTq1ImxY8diNBpJTU0lIiKCIUOGkJWVRUFBAddffz3t27enZ8+eHD58uFrfCoWC2bNns3btWjQaDTt37uSTTz6hT58+DXS2V0dAQADPP/88/fr1w9vbG09PT3JycuolpxcyfPhwEhMTefXVV+ndu3ejXrdICCGaOxlxaqaMRiOrV69m0qRJ3HLLLRw4cICVK1diMBiIiYlh4cKFVFRU8OGHH2I0GunevTv9+vVj/fr1fPDBB8yZM4eEhASSkpL47bffqvU9YsQIFAoF33//Pa1bt+bBBx/kmmuu4bPPPmugs706cnJyWLVqFbfeeitqtZpDhw6xadMmysrKLiunZy9fcPbk4ar2o0ePMn36dFQqFZs2bWrWd+MJIURjp0hISLA3dBCi/imVSvz9/SksLMTFxYXS0tJqr7u5uWE2m6t9aCuVSsfXCoUCNzc3pz6kVSoVarW6xXygu7u7ExQURHp6erX81WdOz6VWq1EqlVRUVFz+CdSz5rRwZ2PTlO6kFKKlkBGnZmrAgAG4urpiMpnYsGHDea/X9AF89ge+3W53+gO+pd1i3adPH1xdXQkPD6+W2/rM6blkErQQQjQOUjg1U2q1msLCQnQ6XUOH0uxIbqu72KhI1QR6nU7H2rVrr1JUQghxZcjkcCGEEEIIJ0nhJIQQQgjhJCmchBBCCCGcJIWTEEIIIYSTpHASQgghhHCSFE5CCCGEEE6SwkkIIYQQwklSOAkhhBBCOEkKJyGEEEIIJ0nhJIQQQgjhJCmchBBCCCGcJIWTEEIIIYSTpHASQgghhHCSIiEhwd7QQYi6MxqNmEwmbDZbQ4fS6CiVSlxdXXF3d6/T/i0ht5ebo7M1x3w11fzUZ9xCiOpcGjoAUXfFxcVYrdaGDqPRstlsGI1GzGYzXl5el7RvS8nt5eTobM01X001P/UVtxDifHKprokyGo3N8oPqSrBarRiNRqe3b4m5vdQcna0l5Kup5udy4hZC1EwKpybKZDI1dAhNyqXkq6Xmtq7n3VLy1VTz09DHF6K5kcKpiWpO80iuhkvJV0vNbV3Pu6Xkq6nmp6GPL0RzI4WTaDI0Gg0LFizA19e3oUNptCRHtVMoFIwfP56BAwc2dChCiCZMCifhNBcXF7744guuueYaXFxcmDx5MgEBAdXaa9O/f39WrFiBQqEgICCAmTNnXtKxx4wZw+eff87YsWP5+OOPueOOO6q9rlQqefrpp5k/f36dzu1CBg8ezCeffFKnfZ3JzaW4UO4aMkf1oVevXvTr16/O+5/9njxXaGgoH374IfPmzePxxx/njTfeQKPRVNtm1KhRrFixos7Hb0gajYYvvviCHj16NHQoQjR7UjgJp1mtVrZu3UpRURFt2rRh5syZ6HS6au21yc3NZfv27djtdkaNGsWgQYOcPq6XlxezZs1iw4YNFBQU8MsvvzBx4kTat28PQGRkJM888wx9+/bFw8Pjss/zXO7u7vj5+dVpX4VCgY+PD56envUSS225a+gc1Yc777yTjh071nn/s9+T57rtttuwWCxs2rSJP/74gzZt2jB58mQAtFotM2fOZMGCBWi12jofvyEplUp8fHxQq9UNHYoQzZ4sR9BM6HQ6HnnkEaKioqioqGDnzp28+eabWCwWRowYwcSJE9Hr9aSmpvLmm29y8uRJ5s2bR2BgID4+PrRq1Yq0tDRefPFFcnNzmTlzJsOHD0elUpGens6rr77KmTNn6Nq1K3/88QcLFy4E4JlnnuHpp592tL/22mts27aNzz77DICJEycyePBgPv74Y2JiYoiNjWXixImo1Wpee+01TCYTR44c4b333gNg9OjRjB07lrlz5zrOzcvLC09PT5KTk+nUqROffvopy5cvdxRqixYtIicnh6ysrCueZ41Gw7x58+jevTs2m40dO3bw7rvvUl5eTmhoKHPnziUyMpK0tDRWrlzJ7t27Hfu6ubnx+OOP4+fnx4MPPkjr1q2ZM2cOoaGhFBQUsGrVKn7++Wf69+/PtGnTmDNnDgADBgxgypQpvPnmm9Vyd8899zTKHAGMHz+esWPHotVqSU1N5a233uLEiRPcfffdGI1G3nnnHQDuueceCgsLsVgshISEMH78eMrLy/H19SUqKgqdToeHhwd79uzhtddeQ6VSsWzZMl555RUOHDiARqPhzTff5LXXXuOuu+4CKt+TTzzxBMnJyY54goKCyM3N5dSpUxQUFPD6669TUVEBwKRJkxgxYgR79uyha9euVzw38fHxTJ8+HZvNhoeHB0uWLGHIkCH07t0bhULB1q1beffdd6moqCA4OJj58+cTERGBm5sbaWlpvPzyy5w5c4aYmBhmzpxJaGgoJ0+evOJxCyEqyYhTMzFx4kRiY2P58MMP2bBhA2PGjKFfv37ExMSwcOFCcnNz+eabb2jdujXz5s0DIDg4mH79+pGRkcHq1avp0qULN9xwA5GRkUyePJktW7bwwQcfEB4ezowZM1AoFLRu3Rpvb2/WrFkDwA8//EBWVpajPSMjg9GjRzviGjNmDKdPn8bLy4uwsDDS0tLYtWsXRqORTz/9lPT0dEaOHIlKpQJg5MiR5324nz59mqNHjzJ//nzCwsIYMGBAtYUEFy1axEMPPURmZuYVz/OYMWMYPHgwmzdvZvv27YwcOZLZs2fj4uLCs88+S1hYGF9//TVKpZKFCxc6FiB0cXFh8eLFxMXF8dZbb1FaWsrdd99NYGAgK1eupLi4mPvvv5+4uDhHrqp4eXkRGhp6Xu4aa4569+7NvHnzyMnJYfXq1YSGhvLss8/i5uZGcHBwtdG7kJAQAgMD2bFjB2VlZezZs4ddu3YRHBxMly5dSElJ4ddff2Xw4MHcfvvtKJVKWrdu7VibqOprd3f3au/JM2fOVIvpjz/+oHv37kyePJnY2Fh0Op3jbrPVq1czffp0EhMTr3huoPL7GRkZCUBKSgpDhw5l1KhRbNiwgS1btjBq1CiGDh0KwKxZs4iJiWHFihWsXLmSzp07M2HCBDQaDY8//ji+vr6sXr2awMDAqxK7EEJGnJoNpVLpuCz0yy+/sH//fo4dO8aUKVMA+PzzzykrK8PV1ZWpU6c6Lh2dOHGCl156CaicYxIQEOAoYvR6PVlZWSxevNjx23mVqpGUbdu2UVJS4mhfu3Ytw4YNIzo6GrPZTJs2bVi2bJnj8klxcTGpqalERkayfft2SktLuf766+nRowenTp0iOjqaZ5555rzze+SRRxg/fjxTp05l3rx5TJw4kQULFmAwGDh16lQ9Z7NmCoWCsWPHkpiYyLJly4DKOUeDBg3ihx9+oFWrVixZsoRff/2VTZs2MXbsWMcH/AMPPIBKpeLRRx9l//79REdH06FDB55++mk2b97Mt99+yzfffMOgQYM4cuRIjcc/N3fnagw5gsoRsoqKChYtWoTZbCY7O5uHH36YTp061brPkSNHMBgMpKWlOUaKDAYDL7zwAlB5qbFv374sX7681j7Ofk8WFxdXe+3LL78kNzeXyZMnM2DAAOLj43n++efZvHkzBoPhck+5Tl588UXS0tL48ssvSUtL4/fffwcgKiqKfv368dNPP7Ft2zbWrVtHUlIS7du3x2AwoNfriYqKws/Pj8WLF7N161ZOnjzJE0880SDnIURLI4VTM/Hdd9/RrVs3pk+fzvTp0zl27BgvvPCC4zfRpUuXVts+NjYWqBypqFJSUoJSqeTYsWN8//33jB49moEDB1JSUsJbb73l1OWAvXv3kpeXx+DBgzGbzRQUFLBr1y6uvfbaGrc/dOgQmZmZDBo0iIyMDEpLS9m6det525WUlPDJJ58wePBg1qxZw5w5cxgzZsx5Iy9XkkajISgoiB9++MHRdvjwYfr27Ut4eDgASUlJAGRlZfHee+855pxUFaOtWrUCICIiAqg8f4Dy8nJSU1Px9/c/r3BSKBROxdcYcgTg6+tLWloaZrMZ+Dsn/v7+5217oXM7duyY499Hjx6lT58+ju3P/dsZ69evp02bNhw8eJC4uDhuvfVWNm/e7PT+9e3UqVO4urqi1+vR6/WOYhz+XnupuLiYu+66i6CgIOx2OwqFwjHyC5V5gb9zLIS48uRSXTPh6+vLBx98wIwZM/joo48IDw9n0qRJFBUVUVFRwY033siECROYMWMGr7zyiuMHbk1rvPj4+JCUlMRNN93Eyy+/TEFBQbU5Rxdis9n4/fffSUhIYNCgQfzxxx8XXUdm/fr1xMfHM2DAADZv3uz4wK3St29fvv32W0JCQoDKyy6lpaX1NuHaWeXl5dhsNkfxAxAeHk5BQQH5+flA5QRlqJxz9sADDxAVFQXA22+/ze7du7n99tvx8/NzjNJVFVwuLi60bt2aM2fOYLfbUalUjmKrpoLjXI0lRwBlZWUEBwc7ipq2bdsCOC6fubq6Ora90KT7sy8/hYeHk52d7XgvVfXhzKR9tVrNihUruPnmmwFIS0tj//79DToR3G63Y7VaMZlMlJeXs2nTJiZMmMCECRNYuHAh//nPf1AoFDz44IMUFhby6KOPMmnSJFJTU1EoFGRnZwOemF//AAAgAElEQVR/5/bs96QQ4sqSwqmZGDp0KIsXLyYwMJC9e/diNpuxWCzs2bMHNzc3pkyZQkhICHPnznVMOq5NSEgIDz30EGPGjCE5OZmsrKzzVh+uunTXs2dP3Nzcqr22du1aAgMDCQ4OZu3atef1X1FRgbe3NzExMQCsW7cOLy8voqKiWLdu3XnbnzhxAg8PD+644w78/Py48cYb8fT05M8//7ykHF0um83G/v37SUhIYMiQIQwfPpzevXuTlJRESkoKpaWlTJo0idjYWG677TYGDhzomK+Vl5fHf//7X9RqNQsWLODw4cNUVFQwdepU4uLimD17Nh4eHiQlJVFYWAhUzluLi4urNmfs3NxVaSw5gspRR51Ox2233Ub37t25+eabMRqNHD9+nMLCQuLi4ujatSsTJ04kNDTUsZ/JZKJdu3YEBwcDEBYWxrhx4xgyZAi9evVi3759jgflDh8+nI4dO1ZbmuHs9+TZD7c1m83k5uZy/fXXEx0dTZcuXejbt2+Djjadbd++ffTs2ZO+ffsSGRnJokWLuPbaa1GpVCiVSrKzs0lPT2fEiBGEh4fj6urK0aNHKS8vZ/LkyY65W0KIq0Mu1TUTK1asICoqihdeeAGVSsWxY8f46quvOHPmDNHR0YwdO5bx48eTmZnJa6+95hghOXd0B+DgwYN89913TJkyhZkzZ1JSUsJ///tfbDab45lbVXcozZo1C4PBUO1ZXMePH+fEiROoVCrHfBWr1eoYLTh8+DCurq688sorjBs3jlOnTnHs2DH0ej379u07L56srCzeffddpk+fjqurK+PGjePbb791XOaqYrPZrsgqyWef92uvvcZjjz3GI488gs1m48CBAyxdupTi4mKWLFnC/fffz9KlS8nOzmbZsmUUFhY69j19+jSfffYZM2bM4LvvvmPp0qUsWLCAl156ibKyMj7//HPWr1+PWq1m//79zJo1C6vVSkZGhmMJgXNzV1UsNHSOzrZmzRo6dOjApEmTuOmmm8jOzuaJJ56grKyMVatW0aNHD5YsWUJJSYlj5AQqC4iJEyc6bl4AmDt3Lkqlkr179/K///0Pu93O8uXLmTlzJr169XKMnFYVR1Xvyfz8/GpF+3//+1+eeuopevXqBcD+/ftZtWrVebFfjVW2z/0evPHGGzz22GM8/PDDWK1WkpKSeP3117FYLHz66adMnTqVTz75hLy8PFJSUmjXrh3FxcW88MIL3Hvvvbz44ouOSf8Wi+WKxy9ES6dISEiwN3QQ4tLVNqFVo9GgUqnOmxyrVqvR6XTk5eU5fQw3Nzd0Oh05OTm1buPp6UlpaanTfZ4dj4uLC+Xl5bi7u/Phhx/yyy+/8MEHH9S6j7u7O2+//TaLFi2q0+3Xer3eqe2cmSys0+mwWCyUlZVVa1coFPj5+ZGbm+vUsRQKBf7+/uTl5Z33oe3t7U1FRcV5D2k9O3fnulo5Oltt+XJ1dUWr1TqK9CoXOmeNRoPJZGLx4sWYzWZefvll1Gr1ee9nNzc3NBoNBQUF5x33Qu/JuXPnUlJSwscff3wpp+hQn/k5l1arxW63nxe7SqVCr9fX+n/X39//ou+3usQthKiZFE5NVEPdCVTfrr/+embMmIFKpWL27NkX/QCIiooiNTW1Tr9Z12fh1JhdjRyd7Urk6+mnn8ZsNtd4h+Xl8PHxQaFQnFfMOaux5OdSSeEkRP2RS3WiQSUlJbFq1Sq2bt3q1CjN2XdaiZo1hxytXr36vCUw6kNNI1RCCHEppHBqopRKZbN46nlKSgopKSlX/DhKpfP3QTSX3F6qS8nRufvVd77OXnG9sWhM+bnU4wsh6o/8j2qizr6lW1zcpeSrpea2rufdUvLVVPPT0McXormRwqmJcnd3d6zzIy5MpVJVuz39Ylpibi81R2drCflqqvm5nLiFEDWTS3VNmJeXl2Ndm5Z4aelilEolrq6udfrgaCm5vZwcna255qup5qe+4hZCnE/uqmumhg0bRlFRETqdrsZFKEXdSW4vjeTrwiQ/QjQtcqlOCCGEEMJJUjgJIYQQQjhJCichhBBCCCdJ4SSEEEII4SQpnIQQQgghnCSFkxBCCCGEk6RwaqYUCgUAdrusNlHfJLeXRvJ1YZIfIZoWKZyaIaVSiYtL5dqmVqu1gaNpXiS3l0bydWGSHyGaHimcmqHY2FjKyspwd3cnNze3ocNpViS3l0bydWGSHyGaHimcmpnIyEhatWpFeXk5Wq2Ww4cPN3RIzYbk9tJIvi5M8iNE0yTPqmsm/Pz8iIuLQ6FQkJ+fj4+PD0lJSc3quWENRXJ7aSRfFyb5EaJpk8KpCVKpVHh5eREYGEhwcDAeHh7Y7XYKCwuByh/MKSkpnDhxooEjbXokt5dG8nVhkh8hmp+r9pBfrVZLfHw8/v7+uLq6Yrfbz/sjnFeVr7PzplQqz2sTdXd2HqvufLJarZJf/s6N1WqloqKCsrIyysrKgMpiISAgAI1Gg8FgwGKxNGSoV5VCoXD8qfr/aLFYMJvN1fKj0+mw2WwkJiZSUlLSkCELIS7RFS2cYmJi6NmzJxaLBZPJRGFhIUajEZPJJB8+QjQDCoUCV1dX3N3d8fT0RKlUYrVaycvLw2QyNXR4Da4qP1V/rFYrxcXFHDx4kOLi4oYOTwhRB1fkUl3nzp3p1asXBoOB5ORkx222Go0GnU6Hm5sbarW62m9nom6kAK1fVfm02WyS2ws4e+0hq9WKyWSitLTUkTN3d3fc3d0bMsQGce4ouslkoqCggLy8PLKzs2XJASGagXovnCZNmoTdbufIkSMA+Pv7o9frcXFxoby8nJSUFI4cOSLD00IIIYRocuq1cPrHP/6ByWTizJkz+Pn5ERgYSHJyMj/++GN9HkYIIYQQokHUW+Hk7u6ORqMhJSWFkJAQAD766KP66l4IIYQQosHV2wKYN9xwA6dPn8bDwwNPT09Wr15dX10LIYQQQjQK9VY4Vc1hCgoK4ptvvqmvboUQQgghGo16K5yq7hZRqVQYjcb66lYIIYQQotGot8Kp6jZkWVpACCGEEM2VPORXCCGEEMJJUjgJIYQQQjhJCichhBBCCCdJ4SSEEEII4SQpnIQQQgghnCSFkxBCCCGEkxQJCQlOPQI+Pj6+xvZnBsYx+e3PKKkwOdq0bq6smDOFRRv31k+UQlwF3bt3R6VSnddutVrZs2dPjfskJiZe6bCEEEI0Ipc94nQ4t5Cbrulare2ma7pyOLfwcrsW4qoyGAyX1C6EEKLlueyH/H6XnM6c7h2ICvLnyJkcooMDaOXnyzt7jtZHfEJcNenp6Wg0Gjw8PBxtZWVlpKenN2BUQgghGpPLLpxKzRZe25FElwA9/gEBHC6u4KvjSVjtTl0BFKLRsFgsHD58GL1ej7u7O0ajEYPB4FgVXwghhHC6cPrqq6+uZBxCNElt2rRp6BCEEEJcRXJXnRBCCCGEk+qtcBrcvRUrnrwWgIWTY1k4ObZO/QyKC+aLp4fUV1g1clUr+eGlEcS1972ix3EmDwoF3DgkAj+d2xWN5UJ8Q6IYMePf3P7vDdz7zlFmv7SJ0Xe8Sqe+/7jsvj20PvQccftl9REcGUfbmAHntQ/vFcefb/z7kh4srfVwZ+v/XqJ/l06XFZMQQoiWqd4KJ52nmrbBWgBa+WkI0LvXqR8vjZqIVl71FVaNFEB4Ky883C57itcFncou5fjp4gtuExqoZfHMHnhrXa9oLLWJHXgztz7xAx5evuxZ+yGf//tGfl/xNKWFOQz856OMmrUUlUvdY+s6aDJdBtx4WTEOn/YcIe16nNeelW9gw96DlzQHSalU4u+tw1V9Zb/3QgghmqfL+vSYMrwdNw2NxMNNRUGxqcZtbr0uisnD2vHkB7vZfjin2muj+rZh2qj2BOo92Hoom/98cbDa68G+Hjw2PY5O4Xo83Fw4crKQf721gzP55cyd0Il/XhuBSqng2Kkinnh/N6dySmtt7xLhw/2TY2kX4sWB4wXnxTFrbDQBeneS0gw899FeTmaVcE20P4/P6I6/tzu5hUbeXHmYX7dnoFTAI7d0I6FbMBUmKz9vO8Xb3/7FI7d0I7yVlg6h3hxNLyQlowgFlaMhPy25jr/SDHSN8sVQbOKz31JYuSGVVxb0AeDdhwcwd8lmFAoFj9zSjag2OnIMRj748Sjf/3mSAd2CmTehEwqFAp1GzaNv7+DO8Z2IjfShrMLCH7szefHT/VhtzhcRbTr2YcjUJ/l66TTsVgv9JtxPr5GzOfTn17TpcA2/r3ia+H/cQ4/ht7FjzVsEhHbi2smL8WvdgdLCbHaseYekxFVEdhtK/wn38/GTYwBoFzec+HELWPvJYq4ZfScuajdueuRLtv3wBgMmPUypIZug8C5kpyfxx+fPkpdxlCFTn8JcUcqmr18CYOgtz1BenIfVasEvJAp9QBhmUzk7f37HEb+vTkvPjlEoFAoev/VGQvx8CNB7ExroT/Kp0yxc9gFn8g306NCOB278B1EhwSRnZFbLwQ0D47l91DD8vb04kn6ap5d/QUFxCZ8teoDN+w/zzMdf0ju6Pc/PvoU3V61h1eatTudXCCFE81PnEafenQJ49NZu7E/J5+vfU2scJRqXEMZDU7vyzYbU84qmmAg9z8+5hqz8cl776iB9YgK464bql08WTIqhaztfXvn8IG9+c5i4KF8mD2tHeLCWu27ozKqNqTy3fC8RIV7Mu6FTre1uaiWv3N0HLw81/1uVRJsAT8cxOofreWleb05kFvPaVwcJ8dfw0NTKdakeuTWOXIORx97ZSXp2KU/d3hO1i5K7JnbmhsER/LjlJD8mprNgUgx9YwJp5edBQtdgNu07w/akHIJ9Nfh5V16CCwvSMiiuFe//cJQjJwt54rYexETo+fiXYwC898MRMnLKePTWbvh5u/H614c4nVvGC3deQ7coX7QeLsS288VksbL9rxz6xwbRLcqXZz/ay5frTzBlRBQDugWj81Rz5/hO/PfeeCYPb4eXRk2Iv4aJg8PP+/50HzKNAxu/oCgnnX8seAeTsZSt379B96HTCY7ohiE7jb+2fUdodF8Ahkx5Ao13AH+uWkpRbgajZ79Cq3bdcdN4oQ9s6+jXTaNDHxRO/uljpOz5jfISA3+uWoqrhxeBYZ3x8PJhw5f/xtM7gLHz/odCoUTnF4LGy9/Rh84vBE+fII7t+ZXSolxS9q3j+P711eL39tTQLiQYgNAAP4b3iiP1TDYf/bKea6LbM2PkULQe7rxx9x0E6r356JffCfH/+/Jszw7teGnOdM4UGHjvp7WEBweyaNqN5BUVs2HvQaaPHMKgbl14cc50zBYrP27bWcv/BiGEEC1FnUecBnUPprDExKJ3dwHQJtCTYb1CHK/36RzIdX3a8PEvx3j/hyPn7d8/Nhi73c5D/9uOyWwj12AkLEhbbZs/9mTy/Z8nOZCST0yED2fyy/H1dkOprBzFCfLxYNO+M8x5aTMmiw1VLe0dwrwJ8fdk0bsb2XY4h1M5pbz9YAIAo+NDAXjv+78wmW24qlN4cHIs7q4qXFQKvLWuuKqVPL98L4E+7litNgZ3D2Hj3kzeXJkEQIXZisVqA+Dg8QKeeH83AEvn96l2PivWprDitxRcVAqu69OGAd1a8VNi5RpB2w5l08pfQ6/oAO58eTOb92exelMaW94ax8i+bdh/LB+AR9/aQUZOGfMmdMJFpSTQx4Mft6Sz52geyacKeXBKVwZ2C8ZuhyE9Q3hoSldcVApWb0rjmz9Sq8UTFNGVDV8+T48Rt2GzWflh2XxsVjOBbTvTJeGf5GYcQesTRNy1t+LXugNtOvbhm//MIPXABg5t/pq73thHx97Xk5V6oMb3iMlYQn5mCoFtu3DqyDY6XFM5IrXu0yc5c3wvJmMJ/5j/Fj5B4TXuD5CXcRRjiYGCMyfIP32s1u0AjpzMYOGyDwAY1DWGVn4+xISHEejjzR1LPmH9ngMcO53J/+69E4Cx/a4B4K3v1lBaXoG7q5r5E8bgpfFg6ZffMqRHLO8/NB+zxcqkJ/6NyWy54PGFEEI0f3UunMKCtBw9VeT4et+xvGqFk///zXEKDfQ8b1+A8FZajqQXYjJXFhxbDmaz5WA21/cLdWxTWGLiselxtGutw2K1oVAo2HM0j+Oni/l/Px7hlhFRjB8YTo6hnOeX7+O3HRk1trupKwfWDv7fJbp9yXmOY4T4a1AoFHz97LBq8XXv4MdLn+7nuTt68cqCvpjMVr75I5X9x/KJaKXl+z/THNt+/HPlB/qt10VxMquk1pxVHd9itZOcXnhebjqH6wHYc7QyPpPZxuHUAoJ8PP5vPxsZOWUAfL7uOL06BfDglFgemtqV3UdyeXjZDn7ZdooXPt5HmdFCr2h/BsYFU1xq5ov1x6sdy93TG2//NmQe203vUXM4uvMnbFZz5XHMFeSk/4XNasEvpAOFeacIals5yf10cmWhbLWYyE47iJc+mCyqF04Xmqttt9vJOrEfwFFw6WsqnC5hwneVtOy/RzULS8tQKZWEBwcCcOBE5fdrT/LfeQjxqxx9WrFoYbV+eke3Z93u/Sz/9Q8WT7uJHX8lcyhVFsEUQghxGYXTmbxyru2pd3x99uUvqBxBWbUxlX/P7c3wa1rz246Maq8XlpoIC/x7hKlHBz+G9gohKfXvx1u8cOc1ZOSWMvO5DRxKNfD/Hh2IQgF6rSu7j+Tx1uq/GBQXzB3jonlsWhw7knJqbF/45jYAotro2HcsnzZnFSyGEhOG4gpG3P8zdrsdrYeablG+HDpeQGw7X25+Yj2t/DXcPDSSycPbsWZrOoWlJsKD/740eevIKPKLKgAwW2y15qyVnwYApQIiQrz480BW9ZyUmKrFqVBAuxAde/+v0LNY/56/5Ktz4z9fHCDHYGR031Dm3dCZGaPb88LH+xzb7Pwrl51/5dYSTWVhonb3xN1T77gzTalSE9V9BKkHN+Cm0dFt8BQObfkGY2ll0efXuj2ZKXtAocC3VRSnj+0Cux0X179vBvD0Dqw1BwqFAi/fVhTlZeDXun3leeeewm63VetDqw+ixJBVWzc1stnOz/3p3MqRuvZtQsgxFBEWGOB4zVBSitFkYuA9j2G2WPD18qJ3p/bsP56K1sOdWaOHY7fb6dclmv5dOvHnwaRLikcIIUTzU+c5TlVzeG4ZEUX39n6M7Ft9IcDcQiM/bEln66Fs/jWtG1oPFyJDvJg1tiPurip2JuXirXVl5ugORLTy4sGpXQn21Tj2VyjATa0k7UwJB08UMKxXCJ3D9biqVbQJ8OSN+/sxOj6UHUm5HD9djMVmq7U9KdVAcZmZ26/vSMcwb24b09FxnK2HstF7uTF9VHt8vNx44OZYnrq9Jy4qBY9Nj+OhqV05nVNG4qFsoLJ42ZGUy6DuwfTpHEDvzgE8cHOsY+TsQsYlhNEl0ofZ46LReqjZfjgHo6ny8k9cez+SThooM1qYPS6aDqE65vyjE95aVw6kFNTY1xv39cPb05Xfd2dSZrRgtTo/MdxYaqAoL4M2HXqTeXwv7boPJ7zLQEbNWoq3fxvcPHSMv/s9FAoFO9a8Q+bxvZiMpfQZcxf+baLpO3YBHlo9mcf3Ul5cgFKpIqb/RAJCO9F10GTHccxmIxovP/xC2jva+oydT0BoJ3qOuJ3SwhzyM1MoLy4gNLovfq070Cl+AgFtoh3bW0xGfEPaodH5c6kOnEij1Ghk7rhR9OsSzbx/jHK8tuXQX7i7unLX+NG0DQrk8Vv/yb+mTgLg0amTCNB7M2HRvzlyMoMX7rgVrUfd7hQVQgjRfNS5cPptRwYf/nSUe2/qwseLB6NSKjj7rvCq0ZFnPtyDt6cr827oTJdIH+69sQuuaiXrdp3m41+SufemLnz/0gjMZhuvf30Imx1sdjt2O/xvVRJDeoaw473xLJgUw95jeXQM8+bgiQKW/5zMQ1O68scbY+gbE8iLn+yvtb3UaGHhG9uIbefDN88Nc1wSs1hs/Lo9g+Vrkpnzj2h+/c8oYtv58OT/201+sYkXP9lHbDtf1v13NE/e1oOv1h/nwPF8lqzYz+ncMt5/dCBv3NeP7zafdIyonXtX29mjRD5ebnz+1BBuv74jr355kO1JOeQVVpCSUcTTs3oSF+XHY+/sJC7Kl5XPD2fG6PYsW3WY33ZkYLeD7ay+3//hKCcyi/ni6SF8/9IITueWsfzn5Ev6HmYk7yQmYRKJ375GqSGbfyx4B6vFRF5GMlE9RmA2lvLTu/fRodcorGYTP7+/kJCoHkx/eg29rptF4revkbzrZ07+tYW0Q5sZefsSbln8HWVFuY4lAjJT9uDqoWXaUz+hUFS+3cK7DGTaUz/hGxTB6v/Oxm6zsmfdR9jtdmY88wvXTl5MfmaKI870I1uJ7j2WIVOfrBa/1WavNspU0xwkQ0kp973xPlGtg1n+6L1EhAQBYLZYWL15Gx//+ge3DB/E6mcfpV3rYBb9v89o4+/HTdcm8M73v3DwRBqPvvsxQT567r7h+kvKrxBCiOZHkZCQ4NQwxalTp2psd1MrcXNVUVRqrlMArmolnu4utS5noFIq8NW5kWMw1nhsHy83zuSXO9UOEKB3r7EvF5UCH6+aj9PKT0NuofG8y3DeWlcqTFaMJusFzxHg4McTWfCfLew7lk9RqalaQQWg9XChpPzvD/4gHw9yDOVcbHUBDzcVahdlnfLv6R3ArU/+SFlRLt++MYfCnL/n8SiUKtp27s/oO17l9LHdrH59NlWVsdYnmFJDNnZ79Xx4aH0wm4xYTNXzrnJxRalyIaLrtYye/Qqv3tERT30gpYbs82LS+gRXXqI7Z20mVw8vLKZybNa6T9AO9tVzJt9wXruriws+XlqyCs5/7WLkkStCCNGyXPYqgBVmGxVOXKaqjclsw2SuuWiCylGFmoqZqmPXVBzV1g7U2pfFWvtxMvPKamyvmpN0KarmQp3r7KIJIKug5vjPVV5hpbzi4oVbTUoLc/jq5akMuukxZr24keL8THLSk1C7aQhsG4OL2p3daz9gy+pXqxUyJQVnao6l5PxLilA5kdxqqZ6rmoqmC/VtKr/wQqLOqKloAjBZLHUqmoQQQrQ8lz3iJJwzLiGM7Uk5nMlzriC62vxbd8SvdXv0gW2xmk3knzlOdtrBS56gfSFefq1p06E3SYmr6q3PhiYjTkII0bI4XTjFx8fX+ppSaadthBWdt53CQgUnT6iw2S79dvKrycXFBR8fH1QqFaWlpRQXX/6IxpXm7u6Ot7c3AIWFhRiNNY+QNSZeXl54enpitVopKCjAYmncayFd6ns5MTHxKkYnhBCioV32pTp3dzsjx1WQdaaEk6lG2ka4062Hll++d8NobJzFk1arJSoqCheXv08/Ly+PEydONGBUFxYYGEhoaKhj2YA2bdqQnp5OdnbNl7wag8jISHx9/16pu3Xr1iQnJ1NaWtqAUdWuKb6XhRBCXF2XXTj17m9m145cvl/193pBYyf407t/IBvXNcyDay8mIiKiWtEE4OfnR3FxMbm5ta171HDc3d2rFU1QuR5SaGgoRUVFjXLkyd/fv1rRBJWjfJGRkRw4UPNK4w2tKb6XhRBCXF11Xo6gSli4lbW/5FdrW/tLPmHhdZuwfKVpNBrc3NxqfE2v19fY3tC8vb2rFU1VFAqF49JdY1NbLt3c3NBoNDW+1tCa2ntZCCHE1ef0HKeLGTZsGEVFReh0OtauXVsfXQrRIOS9LIQQojaXPeIkhBBCCNFSSOEkhBBCCOEkKZyEEEIIIZwkhZMQQgghhJOkcBJCCCGEcJIUTkKcw/5/z+VTKuW/hxBCiOrkk0GIc5jNZqCycGqs62QJIYRoGFI4CXGOv/76C71eT0FBAQMGDECr1TZ0SEIIIRqJy37kihDNTXZ2NkajEVdXV3JychgwYABFRUUcOnQIg8HQ0OEJIYRoQFI4CVGDjRs3MnDgQLy8vMjLy0OlUtG7d28UCgUmk8nxXMPS0lJKS0upqKjAapVHswghRHMnhZMQtdi4cSOhoaHExMRgs9koLi52FEdqtZrIyEiUSiUqlQqlUlnteYJVE8xFy2O32x1/rFYrVqsVk8nEmTNnyMrKorS0tKFDFEJcBimchLiA9PR00tPT0ev1REdHo9PpUKvV2Gw2rFYrFouFsrIyrFarFEuiVgqFgrCwMNq3b49CoaC4uJiDBw9SWFjY0KEJIS6RFE5COMFgMLB161bH156ennh5eaHVatHpdLi5uTlGnoBqo0+iZVEoFCgUCpRKpWNEsuoSb1FREVarFaVSSd++fTEajWzdupWKioqGDlsI4SQpnISog6q5TUI4w9XVlYCAAEJDQ/Hx8cFut1NQUIBKpWL48OGsX7+esrKyhg5TCOEEKZyEEOIKM5lMZGRkkJGRAUBAQAA9e/aktLSUnJwcBg8ezE8//dTAUQohnCHrOAkhxFWWk5PDzz//jKurKy4uLpSXl9O+ffuGDksI4QQpnIQQooFs2rQJnU5HaWkprVu3buhwhBBOkMJJCCEaiMlkwmKxAKBSqRo4GiGEM6RwEkKIBlS1jIXciSlE0yCFkxBCCCGEk6RwEkIIIYRwkhROQgghhBBOksJJCCGEEMJJUjgJIYQQQjhJkZCQ4NSTSePj42tsf2ZgHJPf/oySCpOjTevmyoo5U1i0cW/9RHkJgoKCCA0NrfG19PR0srKyrnJE0L179xpvNbZarezZs+eqxyM5ujjJ0cU1lxwlJiZe6bAwmUzk5eVRXl4uD4MWopFQKBR4eHjg5+eHq6ur0/td9ojT4dxCbrqma7W2m67pyuHchnnqd2FhYY0/mOx2e4M9idxgMFxS+5UmObo4ydHFSY6cU/W4lbKyMimahGhE7HY7ZWVlZGRkYDKZLr7D/1GFhYU96cyGtf1mecJQwsSuHegd3ppQX29u7t2NLm3b8NmhE5htNqcDqS8WixUkKwcAABNpSURBVAWr1YpOp3Osi2K320lPT2+wH+YlJSV4e3ujVqsdbWVlZZw4cQKb5AiQHDlDcnRxdcnRqVOnrmhM2dnZl/RDWQhxddntdiwWC15eXk5tf9mX6gBUCgVdAvT4a9zIKavgUI4BawP/ZuXu7o63tzdQ+Zux0Whs0HgUCgV6vR53d3eMRiMGg6HBf/uUHF2c5OjimnqOrvSluuPHjzf490gIcWEKhYLIyEintnVxttOvvvqqzgEJ8f/bu/fgPutCz+OfX+4NbZM0bSE0oZSIFayAgBxF10OPLnpGEZCCo4xHGAfHRUc4M7uLziLrOCxnPA4wMqgc7Y4oUlGcHTgrCCg3lRUtILdCiS2FltNCS2lJ2jSX/pL9o0M8ISn9FijUntfrL3h+3+fS70zSd5/fc4G9VWdn5x7dvmiCvd/u/Jy6qw4AoFDxGac95R3dbZk2pT7/79H1u73unDlz8u1vfzsXX3xx7rvvvgmfNzc355Of/GROOOGEJMmvf/3rXH/99env7x83rqmpKWeffXYWLlyY4eHh3HjjjfnZz372ivu+5JJLMjIykgsvvHDCZ01NTbnyyivHLbvzzjtz7bXXThh7xhln5OSTT05TU1PuuuuuLF68ONu2bRs35tJLL01bW9u4ZX19fTnvvPPGLautrc2ZZ56ZE088McPDw7nlllvy05/+9BX/HABAuTc9nP7n2Ufn9vvX7lY4VSqVfPCDH8znP//5zJ49O42NjZOO+8xnPpNTTjkl1113XSqVSs4666xMmTIlV1111bhxn/3sZ7No0aIsXrw4+++/f84///w899xzufvuuyfd7hlnnJETTjghDz44+eMWDj300Bx++OG54YYbsmXLliTJ2rVrJ4z70Ic+lPPPPz9LlixJb29vzjrrrAwODuZ73/veuHGPPvpompqakiSzZs3Khz/84dx///0TtnfSSSflc5/7XK6++uo0NDTkvPPOy4YNG3LHHXdMepwAwO551eH0n448IOeeelgqlUqmN9fnv33nDznj7w7J+444INWRkdz1wLpc9tNHMzBUzf/4h6PSP7A9l//s0STJhZ85Kpv6BrO9OpruOdPTNXu/DAxWs+RXK/KPn3hH/u6YjlRSye33r81lP30kQ8Pj74bp7u7OV7/61fzyl7/MSSedtNNjbGhoyOWXX55bbrklSXL00Ufnve9974Rweuyxx3LRRRflt7/9bTo6OrJo0aKdXvfwlre8Jeeee256e3t3ut/58+dn27Zt+fGPf5yOjo48/vjjE85yJcknPvGJ3Hzzzfn+97+f9vb23HvvvRkeHp4w7gc/+EGSHcH43e9+N+vWrcsFF1ww6bENDAzk6quvTl1dXU4//fS8/e1vF04A8Dp51eE0dUpd3tE9Iw/0PJ8/Lt+co986M3//7q788Jc9qautyT98+NBsr47mn5c8nAPap2Tzlr/cjtsxszl1dTX58a0rsmjhvDzwxPO5+8F1+S+nHpZFC+flX254PA31NfnM3781y1Ztyv+9Z/W4fa9duzZnnHFG+vv7c9JJJ+30oq5vfetbY/89d+7cHHHEEbnpppsmjLvzzjuTJOecc04++tGPpre3d2zZv9fY2Jivf/3ruf3227N9+/adPqJh/vz5mTJlSq6//vpUKpVs2rQpX/rSl7Jy5cpx4+bMmZP29vbcdtttqa+vz6pVq3L++efvZMaThQsX5ogjjsiXv/zlSUPspptuysknn5yf//znY7eH/+pXv9rp9gCA3fOaLw7/ylVL87X//UAWLZyXW//4TL79fx7Pt65fljseWJsPv/uV71ZZ8UxvXtwylKee3ZIn1/blI8cflIdXvpDb71+bX977TO5bviELj+6YsF5/f3+effbZsf9/KRJ25sADD8xll12Wvr6+LF68eKfjZsyYkWTHNUqHHXbYhM/PO++8NDc35/LLL3/F/dXX12fZsmU5++yzc+GFF6a+vj6nnXbahDHTpk3LrFmzsnjx4lxxxRU58MAD87GPfWyn2/3IRz6S9evX53e/+92kn7/tbW9LbW1tRkZGxuZk5syZr3isAEC51xRO26sj+bcN/ZnSWJtDDpyWR5/cNPbZg3/emFmtTZmsaSbLnEol2b9tSo47bFb+9Rsn5l+/cWLef1RH3rNg/9dyiJk7d26uuuqqNDY25otf/GI2bty407Hf+MY38vGPfzxr1qzJmWeeOe6zI488MqecckpWr16dU045JYcffng6Oztz8sknT9jO1772tZxzzjnp6enJHXfckd/85jf5wAc+MG7M8PBwhoaGsnTp0lxzzTW57rrrcs8990wY95L29vYcd9xx+cUvfrHTB/ktWrQoDz30UE477bSceuqpeeqpp3LWWWftYoYAgFKv6eLw7dUdX5FtG6xmYKiauftPHfvs0M6WrNvYn9HRZHQ0aaz/y/ujZrdNyfrN4x+SNzqa9PUP5/b71+afrtlx0fXBB0zLjOmTX/hdorOzM1deeWVGRkbyhS98IU8//fSk4y655JIsW7Ys1157barVatasWZMFCxaMG9PU1JQNGzZk7ty5mTt3bqZNm5ba2tosWrQoN95447ixF110UXp6enLdddeNrTvZKx82bNgwbnm1Wh33xON/793vfndqa2tz88037/TPO2vWrNx7770ZHR1NtVrNE088MXZHIQDw2r1ud9X98fEN+dDfdOaeR55LbU0lC4/uyB8f35Ak2dQ3mL89qiNv6Zyew+a25q1dLXl01Y6zUwND1Rxy4LS0tzTm3mXrs/Dojvx66b/lmQ1bc8U/viePPrkp9zzy6l4WesEFF6S9vT3f+c530t3dne7u7vT29k54dMHmzZvz6U9/Oj09PZkxY0be8573ZMmSJePG/OEPfxh3dukrX/lKurq6cu65507Y7/DwcM4+++ysWrUqM2fOzPHHHz/pA0Rvv/32fOpTn8pdd92VJDn++OMnvbYq2XHmrLe3d9K7815y66235sQTT8zdd9+dlpaWvP/978+tt9660/EAwO551eE0OpqMjPzlouz/9cMHc+kX/yb/8t/fl+rIaP742Pp8/Qc73ka+5Fcr8/6jDsgN//Sf8+KWoaxa1ze23tLHN+Scj70tNZVK/vnah/PNLxyX7/zX96Y6Mpo/9Tw/dvbplWzfvn3CsmnTpuWYY45JknFxs3bt2ixatGjc2B/96EeZPXt2Lr300gwODua22257TU9K/+EPf5iZM2fmm9/8Zurq6rJ06dL85Cc/mTDummuuySGHHJKLL744SfLQQw/liiuumHSbHR0dWbVq1Svud8mSJWltbR27KP7uu++eEIAAwKtX/K660hdhtkxtyPbtI9k6MDFm9m+bkvWbt+XlN8FNnVKXgaHq2Fd/05rrMzo6mi3bJm5jT5o2bVqGhoYyODj4umxv6tQdX12+9Cynndlvv/1SV1f3ur0Ytbm5OaOjoxMepAlMtKdfufLyu2mBvVN3d3fRuNf9AZgvbtn5W8Cf2zT5X+QvD6S+/onPMnoj9PX17XrQbthVML1k69atr+t+J3tUAQDw2nlXHQBAoeIzTqeffvpOP6tUKmltbU1TU1MGBgayefPmN/2N4E1NTWlpaUmSvPjiixkYGNjFGnuWOdo1c7Rr5mjXdneOfv/737+BRwf8tXvNX9XV1dWNPSn7Jf39/enp6Zn0ou03wuzZs9PV1TX2EMjOzs6sWbMm69fv/ouEXw/maNfM0a6Zo13bG+cI2Le85q/qurq6xv2SSnZcnLyz15HsaU1NTeN+kSc7/gXa1dU19qLcN5o52jVztGvmaNf2tjkC9j2vOZxaW1t3a/me1tLSMukrWCqVytjXCW80c7Rr5mjXzNGu7W1zBOx7ih9HAMDu8zgC+OtQ+jgCd9UBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEwD6jra0tBx988Ktef968eWltbd2j++Cvm3ACYJ9RW1ubhoaGV71+fX19amtr9+g++OtW92YfAADsCbNnz86cOXNSqVSyYsWK9Pb2Zvbs2ens7ExNTU2efPLJvPDCC2ltbc1BBx2UZEcUbdy4cWwblUolXV1d2X///bNt27YsX7583D7mzZuXmTNnZnh4OE888US2bduW+fPnp6WlJevWrcuaNWsyZ86cdHR0ZOvWrVm+fHkqlUoOOuigzJo1K319fVm5cmVqamoyf/78NDY2ZsWKFdm0adMbOleUc8YJgH1OfX19DjrooDz22GNZtWpV5s+fnySZPn16HnnkkfT09KSrqyvJjvhZvXp1enp6Ul9fP247M2bMyNSpU/PAAw9k8+bNaWlpGfussbExSbJ06dI8//zzOeCAA7LffvulpaUlf/rTnzI8PJxKpZLOzs78+c9/zvr161NXV5e2trY0NTXl4YcfzujoaGbPnp329vZUq9U88sgjqanxV/PezBknAPY5ra2t6e3tzeDgYAYHBzM6OprGxsb09vbm8MMPT6VSSX19fRobG1NbW5vNmzcnSfr6+sZtp62tLS+88EKq1WqeeeaZJMnMmTOTJIODg0mSo446KrW1tenr68vWrVuzcePGvPOd78wLL7yQZ599NqtXr86hhx6agYGBbNmyJa2trWlqasq8efOSJKOjo3n++efT2tqaBQsWZO3atW/UNPEqyFoA9jn9/f2ZOnVqamtr09zcnJGRkQwODubggw/O8uXLs2LFiiQ74qempibNzc2pq6vL1KlTJ2xn+vTpqVQqmTVrVjo7O8c+a25uTmtrax566KE8++yzSXac0err68t9992X6dOnp62tLQ0NDbnvvvsyNDSU9vb29Pf3j33tt27dulSr1cyYMSOrV6/OsmXLxs6EsXdyxgmAfcbo6GiSjJ35OfbYYzM0NJSnn346SbJp06YsWLAgAwMDqVQqSZKnnnoqCxYsyPDwcEZGRsZt77nnnktbW1uOPfbYVKvVPPbYY9lvv/2SZOxM1pFHHpmRkZEMDAxkaGgo3d3d6ezszNDQUDZt2pSOjo4cc8wxGRkZydNPP53t27enra0t73rXu1KtVvPEE0+koaEhhx12WKrV6liEsXeqvO997xt9sw8CYF+1cuXKN/sQ/kOrra1NtVodt6yuri7bt2+fMG5kZGQsvF5usnVeaR8vX1ZyHJVKJZVKZUK88cbo7u4uGueMEwD7rJfHSpJJA2iycbta55XWffmykuMYHR3dabix93CNEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEEwBAIeEEAFBIOAEAFBJOAACFhBMAQCHhBABQSDgBABQSTgAAhYQTAEAh4QQAUEg4AQAUEk4AAIWEE8AeVKlU3uxDAHZhd35OhRPAHjRlypQ3+xCAXdidn1PhBLAHtbe3p6bGr1rYW9XU1KS9vb18/B48FoD/8BoaGjJnzpw0Nzf72g72IpVKJc3NzZkzZ04aGhqK16vbg8cEQHbEU0dHx5t9GMDrwBknAIBCwgkAoJBwAgAoJJwAAAoJJwCAQsIJAKCQcAIAKCScAAAKCScAgEL/H3O1ae/Qywd4AAAAAElFTkSuQmCC"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
	}

}
