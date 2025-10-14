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
					"patching_rect" : [ 31.0, 36.0, 60.0, 22.0 ],
					"text" : "dk.sines~"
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
			"image" : "iVBORw0KGgoAAAANSUhEUgAAAP8AAAEqCAYAAADajIbiAAAABHNCSVQICAgIfAhkiAAADw1JREFUeJzt3Xlsm/d9x/HPw1OkKJoSY1USdViWVUWJI9dz7OZwu7Rx2q7DgqFDVthZu/3RP7L8lQ1ptgwY0B1ougMYmm1t0aFYt2Bt07TLuqVDsmZpd6BZaifOUauSdVNy6imkqYuXxGN/ZFbDSIqow/Lxfb/+sfXweX7Pjw/8Jh8+pkjn6NGjZQEwx3W5JwDg8iB+wCjiB4wifsAo4geMIn7AKOIHjCJ+wCjiB4zyVLvirbfeuurygwcPyu12r1heLBZ1+vTpzc9sG21mjs8///ylnhZwWW35mX9mZmZDyy+Hq2GOwE7bcvyTk5PKZrMVyzKZjCYnJ7c69La5GuYI7LSqT/vXUigU1N/fr0gkopqaGuVyOc3MzKhcvnJ+X+hqmCOw06qO/4knnriU87jitLa2Xu4pAJcUV/sBo7Yt/jsONuvrn/mAJOnB4zfpweM3bWqc2/Y36snPHtuuaQFYw5Zf818UrvWqoykkSWqOBlUoljY1zszCol4ZvrBd0wKwhi3Ff+KuLn38zr0K+N1KzS+uus4nPrxPx4916TN/+5J+1P/G8vK6oFd/ev8R3bS3Xpl8QT946af6k394VZGQTwffHZUkPXRvn6Jhv1oba9X+rpAGJmb0u186qeRsXnuaQnr4k+/R9e27lJzL68vfGdDTL0ytOW6xxMU94K02fdp/pHe3Hv7EAb06ckHf+v64OpvrVqxz99F2PXRvn779H+MV4UtvPnAc2NegP/67l/XN58Z04kP79L4DTQoFf3YG0dQQ0C/e1q4fj6b01//Yr5uv360Td3XJ7XL0l799m5oaAvr8E2c0cX5Bj9x3WLU1njXHDdd6dd8v9+rRB27V8bu6VBf0quW6oH7ljj2bPQTAVW3Tz/w/f7BJswuL+v2/eVGS1NpYq2M3tyzf/t4bGvXh97bqsWeG9ZWnBlds73Y58rhdaqwP6Ls/nNTps0kNTc3qlhsbK9Z7ZTipRx57RZJ056EWNTUEdUNnRJ3Ndfrzr7+ql4eSem3kgu442Kz3HWhac9xPn+jT+w80qVyWPnioRQ+d6JPH7eif/mtC3/7B+GYPA3DV2nT87e8K6ezU3PLPrwwnK+K/LlIjSWprrF11+2/8+6hu7t2tT5+4SQ/d26eXBhP6nS+eXLHeuTcyy3+fzyzJ7XLUHA1Kkh483qcHj/ct337LjY169FtnVh33mRem9MhjryiTK+jm66/T+9/TpPn0kh5/bnSzhwC4qm06/vPJrD5wKLL8c+vuyshfODOtJ/9zXJ/7zSO663BM3zt5ruL2hrBff/H4a3pjJqeP3tKm+z92g37jo916cTBRsV5pldfqMwtvXl+478/+e3n9w9fv1tQb6TXHvXj2IEmnBhI6NZBYMS5gyaZf8//oJ2+oqSGoX/vQPh3sjuojt1S+KSYxm9NTP5zU/5yZ1u998oBCAY/2ttTpU7/UoxqfW3cfbddf/dZt2lXr0/df+qkyuYKKxeouyv1kfEZz6UX9+i90q+W6Wt15qEVfePB2vbtt15bGBSzZ9DP/906e01f/9awe+Ph+1fjcej2R1lvfLVv4/+D+6Kun9eRnj+n+j92ggYkZPfCr+/XN50b1lafOqq+rQY//4Qflcbv049GU/v7pId3U1VAxzmpX6eczS3r4Syf1B586pO987i7NpRf1tX8b1tMvTOn5M9OrjgugklPtl3ZMTU2tutzvdcnvc2suvbSpCQT8bnk9rk1v31hfo+RsfsWDxFbH5e29uNZt+U0++aWS8kube0OPJGXzRWXzxU1vP53KXZJxgWsd7+0HjKr6mf+ee+5Z8zaXq6yOzqLCu8qanXUUH3OrVHLWHdPr9aq+vl4ul0vz8/NKp9NVzaW2tlZ1dXUqlUpKpVJaWlr/1N5xnA39Si+f5INr3ZZP+2tqyvrI3Xn97/kFxcdz6uis0YGfC+mZf/Erl1v7AWDXrl3au3dvxcdrTU9PKx6Pv+P+2tvb1dj4szcCxWIxjY6OanZ2ds1tPB6Penp6FAgElpdlMhmdPXtWhUKhmrsJXHO2fNp/5PYlvXgyoS8+OqXv/nNCX/j8lF46ldCR29d+Nna5XOrs7FzxuXqNjY2KRCJrbCVFIpGK8CXJ7Xars7NTLtfad6Wtra0ifEkKBoNqa2t7p7sGXNO2HH/7nqKefabyt/CefeaC2vesfbEtFArJ41n9pGO9+Ffj8XgUCoU2vN077Qu41lX9X33rOXbsmObm5hQOh/Xss89ux5AALiGu9gNGET9gFPEDRhE/YBTxA0YRP2AU8QNGET9gFPEDRhE/YBTxA0YRP2AU8QNGET9gFPEDRhE/YBTxA0YRP2AU8QNGET9g1IY+t39xcVHJZFLZbHbFF16MjIxs68QAVMdxHAUCAUWjUfl8vqq3qzr+xcVFnTt3TqXS5r+XD8D2K5fLymQyyuVyisViVT8AVH3an0wmCR+4gpVKJSWTyarXrzr+bDa7qQkB2Dkb6bTq+N/pSy0BXBk20ilX+wGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiB8wivgBo4gfMIr4AaOIHzCK+AGjiP8q1dnZqUgksuptfr9fvb2927q/ffv2qampac3bw+GwPB7Ptu4TlxbxX6W8Xq/cbveqt7ndbvn9/m3d3/nz55VKpda8vaOjQ4FAYFv3iUuLh+od5vf71dPTI7/fr+HhYaVSKTU1NamlpUXFYlHDw8MqFArq6elRoVBQMBjUyMiIUqmUIpGI2tvbJb0ZeDKZXB7X5XKpo6ND0WhUCwsLy8vD4bA6Ojrk9/s1Pj6uRCKhWCym5uZmpdNpDQwMyOfzqaOjQ5FIRBcuXNDw8LD27Nkjn8+nYDCoiYkJ1dXVKZ1OKxQKqampSR6PRy6XSyMjI9q1a5dqa2vV3d2tVCql8fFxtbe3q7GxUblcTgMDA3K5XOrp6VGxWNTS0pImJiZWHAfsLJ75d1g0GlWxWNRrr70ml8slr9erWCym/v5+JRIJtbW1yXEc1dbWanx8XGNjY8vBd3Z2Kh6P6+zZs/J6vSvGDQQCevnll5XP55eXd3V1KR6Pa3BwUHv37pXjOGptbdXQ0JCmp6fl8XjU0tKifD6vU6dOyXEcBQIBeb1elctlDQ4OamFhQV6vVx6PR263W4FAQIODg4rH4+rq6tLk5KTS6bSGhoY0NjamhoYGhUIhnT59WnNzc+rs7Fy+T2NjY3r99ddXHAfsPI76DkskEiqXy9q/f7/8fr8ikYgcx9GePXsUDodVKBQkSfl8XplMRjMzM6qpqZHf75fb7dbMzIxyuZzm5+crxg2Hw7pw4YIKhYISiYSkN88y/H6/mpubFYvFND8/L6/Xq3g8ru7ubjU3N8vlcqm+vl7T09MqlUoaGhpSNpuVJM3OziqbzWppaaliX3Nzc8rlckomk/L5fCteftTX1yuZTKpQKGh6elqhUKjiPi0sLKw4Dth5xL/DGhoaFI/HdebMGbW1tSmdTqtcLmtoaEgjIyMqFouSpHK5XPFnPp+Xy+VSMBiUx+NZDuqiTCajcDgsScsXAvP5vEqlkiYnJzUwMKBcLiePxyOfz6dTp05pcXFR0WhUmUxmeZu3XkgslUqr3oe6ujq53W7V1dVpcXFRxWJRpVJp+YLfxbk4jqNIJKK5ubmK+7LaccDO4zX/Dsvn8+rt7VWxWNT58+eVyWSUSCR06NAhlUolxePxNbcdHx/X/v37tbS0tCLMRCKh+vp6HTlyRLlcbnn5yMiIbrzxRpVKJaVSKWWzWdXW1i7vb2JiQqlUSr29vWptbVU6ndb4+Lh2795dMf5bwy2VSurr65PjOJqYmFjef3d3t7LZrPr7+xWJRHT48GFlMhmNjo6uexyw85yjR4+W11/tzX9E2B6O48hxnIqA3W63SqVSRWSrWW89j8ez/NJhvf1dPMt4p2Vv19jYqLq6uuWg3zqPt2+/3nirzQtb19XVVdV6PPNfBuVyeUW860VX7XpvD38j+6tmDhevB6z24PP27dcbb7V5YecQPzZkfn5+xcVGXJ244AcYRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhF/IBRxA8YRfyAUcQPGEX8gFHEDxhVdfyO41zKeQDYBhvptOr4A4HApiYDYOdspNOq449Go3K5eJUAXKlcLpei0Wj161e7os/nUywWUzAY5CUAcAVxHEfBYFCxWEw+n6/q7Twb2YnP51Nzc/OGJwfgysN5PGAU8QNGET9gFPEDRhE/YBTxA0YRP2AU8QNGET9g1P8BtfSzBmYyy4EAAAAASUVORK5CYII="
		}
,
		"autosave" : 0,
		"toolbaradditions" : [ "Data Knot" ]
	}

}
