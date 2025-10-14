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
					"patching_rect" : [ 31.0, 79.0, 235.0, 235.0 ],
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-29",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 4,
					"outlettype" : [ "", "", "signal", "signal" ],
					"patching_rect" : [ 31.0, 36.0, 106.0, 22.0 ],
					"text" : "dk.spectralshape~"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-1", 0 ],
					"source" : [ "obj-29", 0 ]
				}

			}
 ],
		"originid" : "pat-4045",
		"parameters" : 		{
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
			"objects" : "jpatcher",
			"tags" : "audio, m4l",
			"description" : "349 x 268, containing 13 objects",
			"image" : "iVBORw0KGgoAAAANSUhEUgAAAP8AAAEqCAYAAADajIbiAAAABHNCSVQICAgIfAhkiAAAErRJREFUeJzt3Wl0XOV9x/HfnVUzksYjTSy0L5YdeTfG2GwmBOpgkjZwQmgSsjZtSAJpTkO2NuTkQBpIAmmzNqE9LWkSmoQlKS0hC4clUBJCbbCNN6zN2oxt5BntGs1Is/SFQbWQZI0WG8j/+3lj+869z33myt+5M1czkrN58+asAJjjeqUnAOCVQfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGOXJdcXzzjtvyuXr16+X2+2etDydTmvnzp1znxnmdGz/8Ic/nOpp4Y/EvM/8fX19s1qO3HFscSrNO/6uri6NjIxMWBaPx9XV1TXfoc3j2OJUyvlp/3RSqZT279+vcDisvLw8JRIJ9fX1KZvl80LzxbHFqZRz/Pfee++pnAcWSGVl5Ss9BbxGcLUfMGrB4n/j+jL99KaLJUmfvnqNPn31moUael7W1Bfp/NUls9rG43b0wG2Xat3S4mnXuWDNGfr5LVvmOz3gFbNg8YfyvaopLZAklUWCWhzOW6ih5+XGD56ldcsis9rGcRzVlhWqMOiddp2CgEdLygvnOz3gFTOvC37vflO93vknSxTwu9U7ODrlOu/bulRXb6nXTf++Q9v2HxtfXhj06rbrNmnNkiLFkyk9tuOIbv3xbp27ukTXv2O1jvUltLI2rMbOft32k91qOTQgv9el69+5RpdsKJMjR488c1hfv3uPRscyqirJ1w3vP1MrasJq6urXD3/drNVLilRfEVJVSb4SybTOKA6otqxAr69apKauft10xw59/gNnakVtWAG/R42d/brhn7crNpCccZ6S5PW4dOu1G3XOqhLF+pO69cfPatv+YyotDkw57tGeEf3qH7bqQEef1i4tVt/gqH7yUKv+8/F2SdKbz63Uh966XIvDeXquo0+3/HCXOl8Yms+XCJjWnM/8m1Ys1ufet067W3v0s9+2q65s8lnw8s3V+ux71urnj7dPCF86/sCxbmmxbv7hLt3zaJvefelSXbiuVAV5Hi2vCStc6NM/3rVHrwvn6esfP0cuR7r2bSt01cV1uvfRNv3XE+268qJabd1UKceRvvup81VZkq/v/GyfRlMZfemaDXri2SOK9if02M4jenzXEZVFAtq8tlRPPHtU2547po9ftUpr64v19bv26rs/368zlxbr6i31Oc3zJaWRoL55z1553I4+9951knTScavPKNBFZ5bpjgea1NjZrxv/8iytqgtrZW1Yt123SW1HBvWte/eq/HVBffY9ayVJDdWLdPM1G3TLh8/WhetK5TjSJRvK1VC9aK5fPmDuZ/6L1peqf2hUX/jXZyRJlSX52nJ2+fjt56ws0dZzKnXngy2644HGSdu7XY48bpdKigL65ZNd2tkUU/Ohfp236vjr8y//aJf2tPYqnkjpm39znmpKC/Wn51drd2uPHnnmsCRpVV2RLj6rTLtbe7SkPKRPfecpPbjteT2264jecckSdfcm1T80qvajQzp4eFCStPdgr268Y4ck6U0bK/SL33dqT2uPVtUV6WjPiIoX+Wc1z7+7fbuOxOIK+j365LuOX+d4bOeRk47704db9dOHWuVxO9p6TqUuXFemgsDxL8W//eKARscy8nlb9Zmr1yjP59adX3ijjvWNqLQ4qCsurNHoWFo+r1sf/drv1NjZP9cvIYybc/zVZxSo6dDA+L+fbYlNiP91L77mryrJn3L7ux45qLNXLNZn3r1Gn33PWu1ojOpvb98uScpms9p3sFeStLft+J81Z+TrjKKAyiJB3X/rpePjDMbHdP/vOiVJu1uPrxvrT+r2+56bcr8nPo3uHxrV5z9wpuorQkqlM3IcRzubYjnPM53J6kgsLkk61peQz+PKady9L963VDqr5q5+VZXkK+B3y3Ec/ezmiRcR178+ohvveEa/fuqQ8nxubT2nUg1Vi7S/vVe/2/3ClPcRyMWc4z8aG9HFG8Lj/65cPDHy/93Xrfv+p11fvXaT3rSxQg9tf37C7cUhv75x9x4d60voLedW6borV+ov3rJMOxqjchxHpZGgDkfjWloRkiQdisY1GB/TI88c1lfu3CVJqi0tVHHIr3giJUmqKS04fhbO8+gTf75Kdz/aNmneY6nM+N+/8tGNej46rA/e8rj2tffp+597gxxn4vonm2cmM/WbbWYatywSlCS5HKmuvFC/3/OCikN+9Q0mdeknf6NsNquCgFfrlhZr38FeDcTHJEmJ0bT++4mOab8mwGzM+TX/tueOqbQ4qPdeulTrl0V02bkT31wS7U/ogSe79NS+bt3w/nXjV8c/9NYG5fncunxztf7p+vO1KN+n3+44ongipXT6/2P68BXL1VC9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"
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
