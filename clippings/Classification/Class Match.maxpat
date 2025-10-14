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
		"rect" : [ 59.0, 106.0, 884.0, 527.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "561 x 452, containing 12 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-3",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 293.0, 73.0, 63.0, 22.0 ],
					"text" : "lockout $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-2",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 293.0, 11.0, 47.0, 48.0 ],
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
					"patching_rect" : [ 206.0, 11.0, 47.0, 48.0 ],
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
					"id" : "obj-4",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 206.0, 73.0, 77.0, 22.0 ],
					"text" : "sensitivity $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-6",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 19.0, 206.0, 73.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-1",
					"maxclass" : "newobj",
					"numinlets" : 6,
					"numoutlets" : 6,
					"outlettype" : [ "", "", "", "", "", "" ],
					"patching_rect" : [ 105.0, 467.0, 158.0, 22.0 ],
					"text" : "route one two three four five"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-13",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 348.0, 118.0, 33.0, 22.0 ],
					"text" : "read"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-12",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 4,
					"outlettype" : [ "list", "", "signal", "signal" ],
					"patching_rect" : [ 125.0, 118.0, 204.999999999999886, 22.0 ],
					"text" : "dk.mfcc~"
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-64",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.plotter.maxpat",
					"numinlets" : 1,
					"numoutlets" : 2,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 431.0, 204.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-35",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "float", "", "" ],
					"patching_rect" : [ 186.0, 162.0, 264.0, 22.0 ],
					"text" : "dk.classmatch"
				}

			}
, 			{
				"box" : 				{
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-7",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "bpatcher",
					"name" : "dk.classifierdisplay.maxpat",
					"numinlets" : 1,
					"numoutlets" : 1,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "int" ],
					"patching_rect" : [ 186.0, 206.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-35", 0 ],
					"source" : [ "obj-12", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-35", 0 ],
					"midpoints" : [ 357.5, 150.510411162843411, 195.5, 150.510411162843411 ],
					"source" : [ "obj-13", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-3", 0 ],
					"source" : [ "obj-2", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-12", 0 ],
					"midpoints" : [ 302.5, 106.5, 134.5, 106.5 ],
					"source" : [ "obj-3", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"midpoints" : [ 195.5, 192.7104111628434, 114.5, 192.7104111628434 ],
					"order" : 0,
					"source" : [ "obj-35", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-6", 1 ],
					"midpoints" : [ 195.5, 195.0, 82.5, 195.0 ],
					"order" : 1,
					"source" : [ "obj-35", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-64", 0 ],
					"midpoints" : [ 318.0, 193.410411162843388, 440.5, 193.410411162843388 ],
					"source" : [ "obj-35", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-7", 0 ],
					"hidden" : 1,
					"midpoints" : [ 440.5, 194.610411162843434, 195.5, 194.610411162843434 ],
					"source" : [ "obj-35", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-7", 0 ],
					"order" : 2,
					"source" : [ "obj-35", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-12", 0 ],
					"midpoints" : [ 215.5, 106.5, 134.5, 106.5 ],
					"source" : [ "obj-4", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-7", 0 ],
					"midpoints" : [ 656.5, 449.010411162843354, 174.5, 449.010411162843354, 174.5, 193.010411162843354, 195.5, 193.010411162843354 ],
					"source" : [ "obj-64", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-4", 0 ],
					"source" : [ "obj-9", 0 ]
				}

			}
 ],
		"originid" : "pat-43780",
		"parameters" : 		{
			"obj-2" : [ "live.dial[16]", "lockout", 0 ],
			"obj-7::obj-3" : [ "live.tab[1]", "live.tab", 0 ],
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
			"name" : "SP - Class Match",
			"objects" : "jpatcher, message, route, live.dial",
			"tags" : "audio, m4l",
			"description" : "561 x 452, containing 12 objects",
			"image" : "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bufee+8lOTmZO++8kwEDBnDjjTeSkZFBVVUVy5Yt4/3332fatGlce+213HjjjQCceeaZXH311TzzzDNtanfbbbd1yxqJiPREmtkUOYHLLruMUaNG8cILL/Dpp58yb948pk6dyogRI7jjjjsoLy/nn//8JwMGDODmm28GoG/fvkydOpV9+/bx5ptvMnLkSC699FKys7OZP38+q1at4vnnn2fgwIFcf/31mEwmBgwYQEJCAu+99x4A77zzDgcPHgy179u3j/PPPz80rnnz5rF//37i4+PJzMykuLiYL7/8Eo/HwyuvvEJJSQnnnnsuFosFgHPPPfeoQLR//34KCgq45ZZbyMzM5Mwzz2xzs/X77ruPu+66i9LSUsPrPG/ePGbOnMnKlStZt24d5557LjfccANRUVE89NBDZGZm8sYbb2A2m7njjjtCN0uPiori/vvvZ+zYsfzlL3+hvr6en/3sZ6SlpbF06VJqa2v55S9/ydixY0O1ahUfH09GRsZRteuuNRIR6YkUNkVOwGw2h5Zsly9fzr333su2bds466yzAHjttdf48ssvef/99xkzZkxoWXf37t08+uijvPrqq+Tn55OamhoKfi6Xi4MHD3L//fezZMmSNvtrnbFbu3YtdXV1ofYVK1aQlpbGsGHDGDx4MOnp6axYsSL0em1tLUVFRdTU1LBu3To+/PBDnE4n48ePp1+/fgwbNowPP/zwqOO7++67efHFF/H7/dx8880sXrwYl8sFwN69ezuxksdnMpm48MILWb16Nc8++yxPP/00GzZsYMaMGWRmZtKvXz9efPFF3njjDR5//HGWL18eulH67bffzhlnnMEDDzzAli1bGDZsGKeddhqLFy/mtdde47777qO5ufl7Ty84snZH6g41EhHpqRQ2RU7grbfe4ttvv+W6667jb3/7G9dffz2xsbGkpaUB8MQTT/Dss89y7bXXYrFYGDVqFNAyI9aqrq4Os9nMN998w9tvv820adN45JFHeOihhxg8eHC7xrFp0yYqKiqYOXMmM2fOpKqqii+//PK479++fTulpaXMmDGDmTNnUl9fz5o1a456X11dHS+//DL79u1j8eLF9OnTh3nz5p1MiU5ZTEwMffr0YdeuXaG2HTt2EB8fz8CBAwHIz88H4ODBg/z1r3+lrKwMIBTg+/XrB8CgQYOAluMHaGxspKioiJSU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dd11143qHCMpLCzUyy+/rC1btmjVqlVGx1+3bp02bNiQdo4rAACfBYTNz6mf33ut5k7Nu9JlpEycOFHf//735fP5jI47btw4ZWdnj+ocI7n++utVUlKihx56SG+88YbR8d9880198MEH5zwPEwCAsYgLhK6ws68K/tLcIv23f5shy7LkcTv046c/1H+5YbIWzylSPJHQlt3NeuzlvQpF4vrZd+YpGIrp8Vf2SpIe/O48dfaEFYsnteo/z1AkGtd/vHFAL759WGu+MVs3VE6QJUubdjXpsZdrFYmmX6mcnZ2tNWvWqKqqSvF4XB9++KGefPJJRaNRPf/889qzZ4/mzp2rzMxMbdmyRY8//rgk6Wtf+5ruuusu+f1+1dfX6/HHH9fRo0fTxn7hhRdUXl6u1tZW7d+/Xz09PVq3bp0KCwv1u9/9Ti+99JLeeOMN3Xjjjbr33nt1991364477tDKlSuVm5urI0eO6IknnlB9ff2I4z744IN65plndODAAeXm5sput2vTpk166qmn9KUvfUnf+973lEgk5Ha7tXbtWk2ePHnYujMzM7V69WotWrRIlmVp69atevLJJ9OWLVq6dKl+9rOfKTMzU01NTVq9erWWLl06bL0//vGPFQqF9Pvf/16S9MADD6irq0t/+tOf9Nxzz6mlpUWTJk3SX/7yF73wwgvDjr9+/Xrdfffdevjhh/Xzn/9ca9euTa1/+sQTT6i2tlbPP//8eesexDmbAIDLhc7mGJOTlaHZFeMUicX10YFWXTstX1/9lzK99o8G/b9tJ3T70nL99zuukSQV5WVpnNeV2ndCvlvj/VnatKtJbd0hbalu1j9qmnXfv83QHcvK9ermBr3x3lGt/PIk3bxwaNi47bbbdNNNN2nLli3avn27br31Vq1evVqWZamsrEy33nqr3n77be3du1d33nmnZs6cqTlz5ujBBx9Ua2urXnrpJZWVlWnNmjVDxv7rX/8qSXr99dd19OhRLVu2THa7XZWVlSorK9P1118vSfryl7+sQCCgRYsWac2aNWppadGrr76qq666Sr/5zW/kcrlGHLe5uVmSNGXKFL3++us6fPiwvvWtb2natGnyeDyaMmWKJOngwYPyer0j1r1q1SqtWLFCmzdv1nvvvacVK1bolltuSZt37969ev/995VIJPTHP/5R06dPH7He4uJi5eX9s8tcUlKioqIi2Ww2lZWVqbKyUh999FFaQD97fEmaNGmS6uvr5ff7tXz5cklSRUWFFixYoIMHD15Q3QAAXG5cjT5G/Y//2KHG1qA2/PtyvfXRST312n5JUmlBtm75l1I9+uLHI+57+GRA3b0RHT3VqyNNPfpP/zpRH9d3aNOuJknSNeV+Lbt2gv629XhqH8uydPvtt+u9997Tb3/7W0lSQUGBbrjhhtTXf/jDH7R+/Xrl5+dr2bJlKiws1LXXXitJeu655xQMBuVyuXTvvfcqJydHvb29qfF37NghSdq2bZssy9J3vvMdzZw5U5WVlZKkuXPnym63a+HChfrzn/+spUuXKhwO60c/+pGi0ahOnz6ttWvXavbs2dq5c+ew4w4u1bR+/Xq9+OKL2rJlixYvXqySkpLU83/xi1+ooaFBP/zhD0ese/ny5WpoaNDbb78taeCOQEuWLNGGDRtS47S1tengwYO67rrr9M477+inP/3piPWez7PPPqtnn302bdvZ4998882SBtYM3bx5s2688UY9+eSTWr58uQKBgLZt26af/OQn560bAIDLjbA5BsXiCTW2BpXlsmtyca5efPufh45rDrXrlutKNdx1IsNdOmJZUqE/SxPy3Prr//5KantPMH1x8ezsbBUVFem1115LbautrdXixYtTV0M3NjZKUirU2Ww2FRYWSpKefvrptPHmzZun999/f9h/X11dndrb21VVVaXKykpt2LBBt912m77+9a/L4/Ho/fffV2VlpY4cOZJaBL22tlaSlJ+fP+yYZzpx4oQk6fTp05IGLiIadPz4QMAeqe6qqir5/X75/X6tX78+tf18a3Lm5+dfcL02W/oBhcGaLtTGjRu1YsUKzZ49WzfddJM2b94sm812SXUDAGAaYXMMisUHTqPtD8cVisR1VWFO6rGppV41tweVTErJpORy/POOPwX+LLV0hdLGSiYHguWmXU165M8D91SfVJSrcZ70w9HBYFDxeDytC1hRUaGOjo5UYBluUfJAIKBwOKyVK1cqGo3K5/Np3rx52r9//zn/jdu2bdNtt92mgoICvfLKK1q2bJnuu+8+NTY26tixY+rr69OMGQPnriaTydS91AcPlZ/LSIunJ5PJ1GMj1V1bW6v+/n598MEHeuSRRyRJU6dOPe9V9OeqN5lMph3+z8/PV2tra+rri72rUE1NjZqbm7Vq1SoVFxfrzTffVCQSuaS6AQAwjXM2x7iP9rfq5utKdf3sQi2ZW6Rl107QnsMdkqTOnrAWzhivKaUeff36iZpW5k3tF4rENbk4V3lelz74pEXLrp2gBVeP14Q8t363ZpHuWFaeNk8ikVB1dbWWLl2qr3zlK/rqV7+qRYsWae/eveesb+fOnXK5XLrnnntUWlqq+++/X/fff/+Q5w1epLJgwQJlZWVp+/btKigoUEdHhxoaGrR7927l5uZq69atqXG9Xq/uu+8+VVVV6e6771YoFNLhw4fPOe6FOlfdu3bt0sKFC7V48WJNmTJF69atS50jea7xRqq3u7tblZWVmj9/vr75zW/qqquuuuA6R/LWW29p/vz5ampqSnVRL6VuAABMo7M5xiSTUiLxzwUC1v2pRr9ZfZ2eeWCx4omkPtrXol/+32pJ0otv12vJvCK98chydfdG1NDck9pvx/5WfW/F1bJZlh594WP9nx8s1NM/ul7xRFLVB9tSXc4zPfroo3r44Yf10EMPKZFIqKamRr/61a+USCQUi8VSzxv8OhqNatOmTZo5c6ZWrlypO++8U42NjXr00UeH3OO8paVFx48f1w9+8AO1t7fr3XffVSwW0+7duyUNBKWlS5emwubf/vY3zZw5U3fddZe+/e1v69SpU3rggQfU19c34ridnZ1pdSaTyVSddrs9reO5cePGEet+7LHH9Mtf/lJr165VPB7X3r179etf/3rY79dgV/Jc9b7yyitasGCBnnrqKfX09OjUqVOSBjqw57uF5eD4iUQi7T7nb731lu655x5t3Lgxte1i6gYA4HJh6aMr7Oylj0bizXEqFkuoLxQb8lihP0stXf06ewnGnKwMhSLx1GH5XLdDyWRSvf1Dx0iby+tVLBYbEuzOxeFwyOv1qq2t7ZzPO/vCofNxOp3yeDyjPu6gc9Wdm5s78HqNQr2WZWn8+PFqa2tLC40mXEjdLH0EALhcCJtX2IWGTWA0ETYBAJcL52wCAADAGM7ZvMLuvPPOER+zLEs+n0+ZmZkKhULq6uoyertCu90uv98vh8Ohvr6+1BJHpjidTvl8PtlsNnV3d6u/v9/ofG63Wx6PR4lEQl1dXcaXBfJ4PMrOzlY0GlVnZ+d5z8/8NC72vbJ9+3ZjtQAAcCbC5hiVkZGh6dOnp11hHQwGdfDgwbSLYEaL2+3W1KlT5XA4Utu6urpUX19vJOD6/X6Vl5en1pwsLS1VU1OTmpqaRn0uSSouLlZxcXHq69LSUjU0NKizs3PU57IsSxUVFWn3gS8pKdGhQ4cUDAZHfb7L/V4BAOBicBh9jCorKxuylI/b7VZZWZmR+crLy9OCpiT5fD4j6zRmZGRo0qRJQxY3Ly4uVk5Ozgh7XbqcnJy0oCkNLKw+adKktAXfR0tBQUFa0JQGLkQqLy8fYY9P53K/VwAAuBiEzTHq7LByvu2fhsvlGnGNShPzeTwe2e32YR8zMd9IY9rtdnk8nss2X1ZW1pB7u5ucz8RrCQDAxeJqdAAAABhDZxMAAADGEDYBAABgDGETAAAAxhA2AQAAYAxhEwAAAMYQNgEAAGAMYRMAAADGEDYBAABgDGETAAAAxvx/sabT9tDVO6MAAAAASUVORK5CYII="
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot", "data_knot", "dataknot" ]
	}

}
