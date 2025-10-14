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
					"patching_rect" : [ 42.0, 151.333333333333343, 60.0, 22.0 ],
					"text" : "dk.sines~"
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
			"image" : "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OvzNzc2XexH6lZaWFq/HVbW2XalRXzegw6/alqmnulIvVWs7kNZ7QIdfRX5+fjzwwAMEBwdf7kXps6RGrST8vUyv1/PXv/6Vq6++Gr1ez/z58wkNDW03vDOTJk3i/fffR6PREBoaypIlS7o07zlz5rBhwwbmzp3L22+/zc9//vN2n2u1Wp588knuv//+bq3b+aSlpfHOO+90a1pvatMV56vd5axRXyPh72VOp5MdO3ZQXV1NdHQ0S5YswWq1thvemfLycnbt2oXb7eaGG25g2rRpXs/XYrGwdOlStm7dit1u54svvuD2229nyJAhACQmJvLUU09xzTXXYDKZeryeZ/P19cVms3VrWo1GQ1BQEGazuVeWpbPaXe4a9TUD56KlF6xWK4899hhJSUk0NjayZ88eXn31VVpaWpg1axa33347gYGB5OXl8eqrr1JQUMCyZcsICwsjKCiIiIgI8vPzefbZZykvL2fJkiXMnDkTnU5HYWEhL774IiUlJYwcOZKvv/6aFStWAPDUU0/x5JNPeoa/9NJL7Ny5k/feew+A22+/nbS0NN5++21GjBhBamoqt99+OwaDgZdeeommpiYyMzP5y1/+AsCNN97I3Llzue+++zzrZrFYMJvNZGdnk5yczLvvvsv69es9PzarVq2irKyM0tLSi15nPz8/li1bxpgxY3C5XOzevZs///nPNDQ0EBMTw3333UdiYiL5+fls3LiRffv2eaY1Go2sXLkSm83GI488QlRUFPfccw8xMTHY7XY2bdrE559/zqRJk1i4cCH33HMPAFOmTGHBggW8+uqr7Wq3fPnyPlmjvkCpLf/tt99Oamoq69atY+vWrcyZM4eJEycyYsQIVqxYQXl5OX//+9+Jiopi2bJlAISHhzNx4kSKior48MMPSUlJ4bbbbiMxMZH58+fz7bff8uabbxIfH8/ixYvRaDRERUUREBDAZ599BsCnn35KaWmpZ3hRURE33nijZ7nmzJnDyZMnsVgsxMbGkp+fz969e3E4HLz77rsUFhYye/ZsdDodALNnzz7nC3ry5EmysrK4//77iY2NZcqUKTQ1NXmuS69atYpHH32U4uLii17nOXPmkJaWxvbt29m1axezZ8/m7rvvRq/X8/TTTxMbG8sHH3yAVqtlxYoV+Pr6Aq27/48//jijR4/m9ddfp66ujl/84heEhYWxceNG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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
