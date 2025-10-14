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
					"patching_rect" : [ 42.0, 151.333333333333343, 90.0, 22.0 ],
					"text" : "dk.descriptors~"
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
		"originid" : "pat-30055",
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
			"image" : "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dhcuKW1tbV6/V9XadqdGfV2/Dr9qW6ae6k69VK1tf1rvfh1+Ffn6+vLAAw8QFBR0sbvSZ0mN2kn4e5ler+d///d/ueKKK9Dr9dx2222EhoZ2mn46EyZM4P3330ej0RAaGsqCBQu6texZs2axdu1aZs+ezdtvv80999zT6XWtVsvTTz/N/ffff07rdibp6em888475zSvN7XpjjPV7mLWqK+R8Pcyp9PJtm3bqKurIyYmhgULFmCz2TpNP52Kigp27NiB2+3mRz/6EVOmTPF6uVarlYULF/LNN99QXV3Nl19+yc0338zAgQMBSEpK4plnnuHKK6/EbDb3eD1P5uPjQ3Bw8DnNq9FoCAwMxGKx9EpfTle7i12jvqb/nLT0gs1m49FHHyU5OZnm5mZ27drFypUraWtrY8aMGdx8880EBASQn5/PypUrKSwsZNGiRYSFhREYGEhkZCQFBQU899xzVFRUsGDBAqZPn45Op6OoqIiXX36Z0tJShg0bxtdff83SpUsBeOaZZ3j66ac901955RW2b9/Oe++9B8DNN99Meno6b7/9NkOGDGHo0KHcfPPNGAwGXnnlFVpaWsjKyuIvf/kLANdeey2zZ8/mvvvu86yb1WrFYrGQk5NDamoq7777LmvWrPF82Sxfvpzy8nLKysrOe519fX1ZtGgRI0eOxOVysXPnTv785z/T1NREbGws9913H0lJSRQUFLBu3Tr27NnjmddkMrFs2TKCg4N5+OGHiY6O5t577yU2Npbq6mrWr1/PF198wYQJE5g7dy733nsvAJMmTeL2229n5cqVnWq3ePHiPlmjvkCpLf/NN9/M0KFDWb16Nd988w2zZs1i/PjxDBkyhKVLl1JRUcHf/vY3oqOjWbRoEQARERGMHz+e4uJiPvzwQ9LS0rjppptISkritttu47vvvuPNN98kISGB+fPno9FoiI6Oxt/fn88//xyATz/9lLKyMs/04uJirr32Wk+/Zs2axbFjx7BarcTFxVFQUMDu3btxOBy8++67FBUVMXPmTHQ6HQAzZ8485QN67NgxsrOzuf/++4mLi2PSpEm0tLR4zksvX76cRx55hJKSkvNe51mzZpGens6WLVvYsWMHM2fO5O6770av1/Pss88SFxfHBx98gFarZenSpfj4+ADtu/9PPPEEI0aM4E9/+hONjY384he/ICwsjHXr1lFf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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
