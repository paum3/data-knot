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
		"rect" : [ 134.0, 178.0, 1352.0, 963.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"description" : "370 x 254, containing 13 objects",
		"tags" : "audio, m4l",
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-5",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 238.0, 95.0, 75.0, 22.0 ],
					"text" : "algorithm $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-8",
					"maxclass" : "live.menu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 238.0, 59.0, 100.0, 15.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_enum" : [ "Spectrum", "MFCC", "Chroma", "Pitch", "Loudness" ],
							"parameter_initial" : [ 0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.menu",
							"parameter_mmax" : 4,
							"parameter_modmode" : 0,
							"parameter_shortname" : "live.menu",
							"parameter_type" : 2
						}

					}
,
					"varname" : "live.menu"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-10",
					"maxclass" : "live.scope~",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 244.0, 182.0, 100.0, 100.0 ],
					"range" : [ -0.1, 1.1 ],
					"samples" : 88200.0
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-13",
					"maxclass" : "live.scope~",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 138.0, 182.0, 100.0, 100.0 ],
					"range" : [ -0.1, 1.1 ],
					"samples" : 88200.0
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-33",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "bang", "signal", "signal" ],
					"patching_rect" : [ 32.0, 142.0, 231.0, 22.0 ],
					"text" : "dk.novelty~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-35",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 155.0, 95.0, 63.0, 22.0 ],
					"text" : "lockout $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-36",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 71.0, 95.0, 77.0, 22.0 ],
					"text" : "sensitivity $1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-38",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 155.0, 27.0, 47.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_exponent" : 3.0,
							"parameter_initial" : [ 30.000000000000011 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[12]",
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
					"id" : "obj-39",
					"maxclass" : "live.dial",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 71.0, 27.0, 47.0, 48.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_initial" : [ 50.0 ],
							"parameter_initial_enable" : 1,
							"parameter_longname" : "live.dial[17]",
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
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-10", 0 ],
					"source" : [ "obj-33", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-13", 0 ],
					"source" : [ "obj-33", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-33", 0 ],
					"midpoints" : [ 164.5, 129.5, 41.5, 129.5 ],
					"source" : [ "obj-35", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-33", 0 ],
					"midpoints" : [ 80.5, 129.5, 41.5, 129.5 ],
					"source" : [ "obj-36", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-35", 0 ],
					"source" : [ "obj-38", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-36", 0 ],
					"source" : [ "obj-39", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-33", 0 ],
					"midpoints" : [ 247.5, 129.5, 41.5, 129.5 ],
					"source" : [ "obj-5", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-5", 0 ],
					"source" : [ "obj-8", 0 ]
				}

			}
 ],
		"originid" : "pat-3805",
		"parameters" : 		{
			"obj-38" : [ "live.dial[12]", "lockout", 0 ],
			"obj-39" : [ "live.dial[17]", "sensitivity", 0 ],
			"obj-8" : [ "live.menu", "live.menu", 0 ],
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
			"name" : "SP - Onset",
			"objects" : "live.dial, message, jpatcher, live.scope~, live.menu",
			"tags" : "audio, m4l",
			"description" : "370 x 254, containing 13 objects",
			"image" : "iVBORw0KGgoAAAANSUhEUgAAAUwAAAETCAYAAABdtj99AAAABHNCSVQICAgIfAhkiAAAIABJREFUeJzt3XlYlXX+//HnWdgO+yrIIuCGCypm7ijm2qj9LJ0aq3FpbCxbnHKZ6qtNo800tphWTlHjaFpqUyOVOVajZmqiqGUuoCACIiKyb4flcA6/PxhOoKA3CALnvB/X1ZXc59yf+3O/73O/zr2d+1aNHDmyGiGEEDelbusOCCFERyGBKYQQCklgCiGEQhKYQgihkASmEEIoJIEphBAKSWAKIYRCEphCCKGQBKYQQigkgSmEEApJYN6AVqtt0vCbvSaE6NgkMBtx3333sWzZMgCioqLw8fG5brjScSzN6tWrCQ0NVfz+iRMn8sQTTzR7epZcS9GxWNzmkFarxcnJiYKCAvMwR0dHjEYj5eXlAKhUKtRqNTqdjuLiYvP7XFxc0Ov1VFVVcejQIc6dO4dKpWLcuHEUFRWRnZ1dbzhAdXXNvUvUanWj46jVaoxGo3nadcfriNTq+t+zdetWy8HBgerqasrLy83zDNfPv5ubm3lZNVTT6urqerXsyHUTHZ8mKCjopbbuREvp1q0bf/rTn5g8eTJVVVUkJSUxe/Zs5s2bx7hx48jOzsbW1pZXX32VUaNGcc8992A0GklKSmLBggXMmTOHYcOGcfToUfr378+QIUPo27cvvXv3ZtCgQXTp0gWAIUOG0KNHDyIjI4mLi2Ps2LE8+OCDlJeXNzjOvffei8lkIiUlhWeeeQYvLy8SExPbuFrNN2nSJI4cOYLRaOSxxx5j9uzZREVFcf78efLy8njooYeYP38+kyZNorCwEFtbWzw8PLh69Sovv/wyxcXF2NjYsHDhQn79618zYMAATpw4wYQJExg+fDgnTpwgKiqKadOm0bt373q1jIuLa+vZF1bMonbJIyIi0Ov1rF69msLCQkJCQhg1ahTvvfceJ06cYMqUKQBoNBqio6PZunUrEyZMwM7OjjvuuIPt27eza9cu7OzsgJqt1fXr13P58mXWrVvH22+/bR5++PBh+vbti4ODA8OGDTOvyA2Nc+DAAUaNGoWzszO9e/fm2LFjbVOgFjZs2DCcnZ1ZtGgRx44d4/7776dLly6MGDGCl156iY0bN9KtWzcAAgICWLJkCV9++SUHDhxgypQpJCcns2jRIkwmE2PHjgV+OQZcuxXbUP2FaCsWFZgHDx4kLy+PZ555hj59+tCzZ0/Ky8sZNWoUjo6OXL16FYCysjKSkpI4efIkzs7OGI1GPv/8cyZMmMC0adNwdna+6bSSkpIoKCjg7rvvJigoiMOHD9+wX507d+bXv/41GRkZZGZmttg8t6WwsDBOnTpFQUEBx44dIzAwkF69epGWlkZmZiaHDx9m48aNAPj4+ODg4EBpaal53KNHj1JQUMCpU6cICgoCfgnKurvxQrQXFhWY48ePJzY2ljVr1jB48GAyMzNRq9Vs376dr7/+GicnJzQajfk4mMlkAiA4OJhu3bqxbNkyMjMzGThwYL12jUYjHh4euLq61hseGxvL5MmTOXPmDEVFRY2OU1BQwM8//8yIESM4cuRIK1bg9kpPT6dfv354eXkxZMgQ4uPjSUtLo0uXLgQGBjJ48GBee+01NBoNp0+fZvPmzcycORNPT08uXrzIkCFD8PLyIjw8nPj4ePLz8wkNDcXNzY2+ffuap9NY/YW43SwqMBMTE5k5cyYLFy7kwIEDnDp1itjYWF566SWefvppTpw4gcFgML/fZDJhMpnIyMjA0dGRNWvW0KlTJw4fPlzv5EJcXBwPPfQQL774Yr0THrGxsQAcOnQIoNFxbGxsiI2Npbq62qICc/fu3ZhMJlatWkVgYCBfffUV586d48iRI7z00kvMmjWLL774AoPBQGVlJfv27SM5OZlZs2axbds2+vfvz6pVq8jPzyc2Npaff/6ZsrIy3njjDfz9/c1faNfWUoi2orK0R1TY2NigVqupqKgwD3NycqKsrMx8proxjo6O6PX6Bs/EOjk5odfrzSuxErVbtOPHjyckJISSkhLeffdd5TPTQTg5OVFSUnLdsPLy8npnzq+lVquxs7OjrKzMPEylUuHo6Nhge02tvxAtzeIuK6q7BVnr2pWvMbXH1xqitI1rx/Hz88PT05P09HT+85//NLmNjqCh2iipl8lkqheWULOV3tz2hGhtFreFKYQQrcXitjBvlU9gL0L7DMPTrxtd/L0Icill25YPOX36NG5ubuTl5cluYROoVCo8PT3x8PBAp9Oh0WgwGo3o9Xry8vKknqJDkcAEVCo1fYZOpc+we7HRuZuHh/gW4uGgYezYsWRlZTFq1CgMBgNpaWmcO3dOdhNvwMnJiZ49e9KlS5cbnqiReoqOxOoD08M3lLvufw57l07mYdXV1Rj0eZgMleBgg0ajAaCgoAA3Nze6detGaGgoiYmJnDp1SraQ6lCr1YSHh9OjRw/zFQWFhYVkZ2dTUlJCVVWV+eerXl5eUk/RoVh1YIaGj2LolIWoNTVlqNTncy5uB+d+3E25vpDgpUvxcukJQGZmJpmZmTg7O9OzZ09CQ0MJCwujU6dO7N+/3/w7dWvm4OBAZGQk7u7uVFdXk5yczLlz5+r9Xv9aUk/RkVhtYIaGRzLsnmdQqdRUV5tIPBLD8e+2YDI2fhkMQHFxMceOHSM5OZlhw4bh7u7O2LFj2bNnj9Wv5P369cPd3Z3i4mJiY2PJz8+/6ThST9GRWNSF60q5+3Rh2NQ/1ISlycD+T//C0d2bbhqWdeXn57N7925yc3NxcnJi5MiR193Fx1o4OTkxfPhwEhISSEpKYvfu3YrCsi6pp+gIrO4TqVKpGPPrpajUWqqrTez/bBXpic27GUZlZSX79++npKQET09PevXq1cK9bf9UKhWLX1jJ7373O/785z+jVquprKxsVltST9HeWV1gdo8Yh849AICUn3aRnnj0ltqrrKzkyJEjVFdX06tXLxwcHFqimx1G94hxGG1rTpi5uLjw+OOPs2DBAlxcXJrVnrXXU7RvVheYfYffB0BVRQlHvt3YIm3m5OSQnp6ORqOhe/fuLdJmR9F3+H2kFDhyMkNrvizojjvuYOXKlQwbNqxZbVpzPUX7ZlWB6eIZgM6tMwAXfv4vxqrm7To2pPaGwLU3GbYGdesZe/A7/u///s98X1AnJyfmzZvHwoULcXd3v1EzDbLGeor2z6oCM6TXEPO/zx7/b4u2nZubi16vR6fTNXt3tKO5tp4lJSVER0fz9ttvmx870a9fP1auXMno0aOb1LY11lO0f1YVmF6da+7+bTSUUZSb0eLt5+XlATXPqbEGjdXzxIkTLFu2jIMHDwI112fOmjWLxYsX4+Xlpbh9a6unaP+sKjB1Lp4AVJbmtUr7tcfwdDpdq7Tf3tyonmVlZWzYsIHVq1eTm5sLQK9evVixYgURERGK2re2eor2z6oCs/YXPUqPXdbeU7PuvTVvpPZ+m9Zy/aCSep45c4bly5ezd+9eqqursbOzY8SIEYrat7Z6ivbPqn7pYzTUBJ/WVtmlKtu3byc/P5/vvvtO0ftrH+B1o5vmWhKl9ayoqODjjz8mLi6OYcOGST1Fh2VVgVlScBW3zr2xdfRApVLd9BnX6enpbNq0SXH7tQ9P0+v1t9TPjqKp9UxKSiIpKUlx+9ZWT9H+WdW+zpWLCQCoNbZ4dm7Z6/tUKpX5hEbtyQpLJ/UU1saqAjPtbJx5K6j34LtbtG1fX19sbW0pLCy0mi2i1qynn5+f1dVTtH9WFZhlJXkUZdXsEgaGRWLv2HKXq4SFhQGQkpLSYm22d61Zz549a26rZ031FO2fVQUmwPHvPgZApbFh1LSnW6TNLl264OPjQ0VFBcnJyS3SZkch9RTWxOoC83LyCXLTTwLgE3IHA0b9+pbac3FxYeDAgUDNBdvWdkZX6imsiVU+NdJO58K9C/6O1t6Z6upq4n/Yxk/7tjW5HVdXV0aPHo2DgwNpaWkcPny4FXrb/kk9b0y2ktuHrl273nIbVhmYAJ5+oUyc9QpqG3sA8i6d5tuPV1JlUHaX79DQUCIiItBqtWRlZbF//36rfhaN1LNxycnJLbKyiuZrqWVgdbvktXIzL/D1h89TVV4EgJOLh+KVGyAkJAStVktqaqpFrdzNJfVUTqfTYWtr29bdEM2gCQoKeqmtO9FWykrySfzxv3h1CuTn7z+mMC9L8bj5+flcvXqV+Pj4m16wbS2kng3Lz8/Hw8MDjUbDH/7wB2bPns2ECRMoLS0lNTX1ltr28/NjwIABXLx4sWU6a6Fql8Gtsqpf+jSksryE/279S5PHKygoMN/CTPxC6tm4wYMHExgYyNKlSxk4cCCjRo3i+++/N7/u6up6XQ08PT3NNy+p5e7ubn5mUlBQEOPGjSM2Nhaj0YharcZkMqHVaqmqqqr3CyyNRlPvPQ4ODpSVlaFSqdDpdJSWlrZyBVqHv78/y5cvx8bGpt5wg8HAypUrychouTuTWX1gQs3txyoqKhrdDVSpVDg4ODR6AbW9vb3VPeGwoXm+1TpaOqPRiKOjI71792b//v3s3r2bkJAQli1bRl5eHh4eHhw4cIAPP/yQ7t27M2vWLPz8/IiPj+edd94hICCAWbNmERAQwMWLF9mwYQOPPvooKpWKtWvX8uabb7JkyRIKCwuxt7dnx44djBs3jueeew5fX1/+/Oc/M3/+fJ5++mn8/f1xd3fn2LFj+Pv74+vryyeffMLu3bvbukxNlpGRwfbt23nggQfqDd++fXuLhiVYUWBOnDiR+++/3/z3rl27iImJ4bHHHmPgwIGUl5fz4Ycfmu8YXqtPnz7Mnz8fR0dH4uPjWbdunTko7O3teeGFF/D19SUmJoZdu3bRt29f5s2bx7Jly8y3J7MkYWFhzJ07Fy8vL3M9DAbDLdXRWhw7dozOnTszY8YMZs6cyc6dO0lIqPl5aUxMDBcvXmT58uXs27ePyZMnc/XqVf71r3+xYMEC+vTpw8iRIzl//jyvvvoqc+fOxc7OjujoaO6++25WrFgBQHV1NQcOHCAlJcW8pQnX3/EpKSmJb7/9luXLl/Pxxx+j1WoZM2ZMhwxMgG+//ZZ+/fqZH5yXkJDAt99+2+LTsZqTPp6ennz//fc8+eSTPPnkk8TExBAZGUn37t15/fXX+f7775k1axb29vbmcTQaDXPnzuXHH3/kb3/7G506dWL8+PHm1/v160dpaSl//vOfmThxIk5OTjzyyCNs2rTJIsMSYPTo0cTFxfHHP/6RkJAQ+vfvf8t1hJqtTxsbG/MK7ujoiEqlMr+u1Wo7/I2Eu3fvzsGDB1m0aBExMTFMnz4dZ2dnTCYTR44c4dKlS2RmZhIcHEyPHj1wc3NjzJgxnD17FpVKRVhYGMeOHaO0tJR169Y1eiOTkydPcubMGfPuN1wfmBcuXCA1NRWDwUBiYiLnz5/Hycmp1WvQmtavX49er0ev17N+/fpWmYbVbGF6e3tjb2/PtGnTOHv2LD/99BO9evXi9OnTJCQkkJqayoQJEwgODubs2bMAdOrUCXd3d3bu3El2djbHjx+nd+/e7NixA4C0tDQCAwNZtGgRp0+fZvbs2Zw8eZIff/yxLWe1VUVHR+Pl5UV4eDg2Njbk5+czcODAW6pjcHAwL7zwAiUlJeYVeMiQIWRnZ/PKK6/g6+vLwoULcXBwYPv27fznP/9pyxI025QpU1Cr1Xz44Yfk5uZSVVVFVVUVarWaYcOGkZ6ejp+fH+fOnSMtLY0rV67w6aefMnPmTGxsbLh48SKDBw8mIyODp556itjYWPLz83F1dcXR0dF8/9DaQyIFBQW4uroSHBxM375923LWb4v8/Hw2b95s/ndrsJotTCcnJ7y8vHBwcODRRx8lKioKFxcXLl++DNTcIbywsNB8SzGo+dWJwWAgOzsbgMzMzHqvZ2Vl8fzzz7NmzRrOnTtHQEAAX331FYGBgbd35m6z0NBQpk6dilqtprS09JbrCDVboW+++SZpaWl0796dP/7xj9jZ2dG7d28iIiLQ6/WsXr2awsLC2zejLWzLli3Y2tryyiuvMGfOHL744gvKysowmUxMnjyZ559/nn379pGZmcknn3xCeHg4b731FgEBAcTHx/Ovf/2L/v378+abbwJw6NAhkpKSMJlMvPXWW0RGRgK/BObVq1eJi4tj+fLljBgxot7VB7XhajQaMRqNFnMZV1xc3HWHg1qS1Wxhvvbaa1RW1twZvLy8nEGDBlFUVETnzjVPPXRwcMDV1ZXi4mLzOEVFRdjY2ODt7U12djZ+fn71XgcoLi7G3t6e+++/ny+//JI//elPGAwGdu7cyZ49e27fDN4m3t7exMXFcfToUZ599lnGjRvXInXU6/Wkp6eTkpKCSqUiPz+fjIwMnJycOHjwIKGhoTzzzDMcPXqUH3744bbOc0vJzMzkL3/5i7k+JpOJkJAQysvLeeGFF7CzszMf101JSWHJkiXodDrz4Z2ioiKWLFmCg4NDvUM+zz33HHZ2duj1ev773/oP94uOjmbr1q0UFRWZh61Zs8b87yeeeML874ULF7bKfFsSq9jCtLe357XXXiMqKgo3Nze6dOlCYWEhCQkJ9O3bl169ejF16lTKy8tJTU0lJCSEu+66i6ysLPLz85kyZQrdu3fnjjvuID4+vl7bKpWKRx99lN27d6PT6Th27BgfffQRQ4YMaaQ3HZe3tzd//etfGT58uHk3MDs7u0XqeCPjx48nNjaWNWvWMHjw4HrHRzuiwsJC8xZdXl4ehw4dorq6+rqTYCaT6bpj4UajscFhN7ryoG5YiltjFVuY5eXlfP7558yYMYOHH36YU6dOsX37dgoKCujTpw+LFy+moqKCjRs3Ul5eTkREBMOHD2fv3r1s2LCB+fPnM3LkSBISEq77Bp8wYQIqlYodO3bg7+/PkiVLuPPOO9myZUsbzW3ryc7OJiYmht/+9rfY2Nhw5swZDhw4gF6vv6U61t0drN1FrDs8MTGR2bNno9FoOHDgQIc8u36j35Nb8jFvS2MVvyVXq9V4eXlRWFiIVqu97gJdOzs7DAZDvRW39uJeqNmKrLu7dCMajQYbG5sOuVIrZW9vT6dOnUhPT69Xs5as47VsbGxQq9WKH0jXUYwePRpbW1sqKyvrXcQu2ier2MKMjIy84YeyoZWw7krf0O5SY+puIVmqIUOGYGtrS3BwcL16tmQdr2UwGJo1XntnY2NDYWEhLi4ubd0VoYBVHMOs/VBe+9Mp0TxST2GtrCIwhRCiJUhgCiGEQhKYQgihkASmEEIoJIEphBAKSWAKIYRCEphCCKGQBKYQQigkgSmEEApJYAohhEISmEIIoZAEphBCKCSBKYQQCklgCiGEQhKYQgihkASmEEIoJIEphBAKSWAKIYRCEphCCKGQRT01sry8nMrKynoP3hI11Go1tra2TXqmtzXUszl1aQ5rqGVT3a7atySLeWpkcXGxxT+t8VaYTCbKy8sxGAw4Ozvf9P3WUs+m1qU5rKWWTXU7at/SLGKXvLy8XD6QChmNxps+6tYa66mkLs1hjbVsqtaqfWuwiMCsrKxs6y50KDerl7XWszXm21pr2VQdpU4WEZhyXKhpblYva61na8y3tdayqTpKnSwiMK2RTqfjqaeewsPDo6270q5IXdqGSqVi2rRpjBo1qq270qokMJtJq9XyySefcOedd6LVapk5cybe3t71hjdmxIgRbN26FZVKhbe3N3Pnzm3StCdPnsy2bduYOnUqmzdv5ve//32919VqNStWrODJJ59s1rxdKyoqio8++qhZ4yqpR1PcqF63uy4tbenSpTz11FMt1t4zzzzDs88+C8CgQYMYPny4efgzzzzTYtMJDAxk48aNLFiwgGXLlvHOO++g0+nqvefuu+9m69atLTbNtiKB2UxGo5HDhw9TVFREQEAAc+fOxcXFpd7wxuTk5BAXF0d1dTV33303o0ePVjxdZ2dn5s2bx/fff09+fj7ffPMN06dPp3v37gCEhoaycuVKhg4dioODwy3PJ4C9vT2enp7NGlelUuHu7o6jo2OL9KWxerVFXVqam5sbTk5OLdZeSkoKCQkJADz22GP07NkTAHd39xadziOPPEJVVRUHDhxg3759BAQEMHPmTACcnJyYO3cuTz31VItOs61YzGVFdbm4uPDcc8/RrVs3KioqOHbsGOvWraOqqooJEyYwffp03NzcSE1NZd26dVy8eJEFCxbg4+ODu7s7fn5+pKWlsWrVKnJycpg7dy7jx49Ho9GQnp7OmjVruHLlCv369WPfvn0sXrwYgJUrV7JixQrz8LVr13LkyBG2bNkCwPTp04mKimLz5s306dOH8PBwpk+fjo2NDWvXrqWyspJz587xj3/8A4Bf/epXTJ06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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "data_knot", "Data Knot" ]
	}

}
