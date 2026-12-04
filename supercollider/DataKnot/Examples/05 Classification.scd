// Data Knot for SuperCollider - 05 Classification (dk.classcreate / dk.classmatch)
//
// Train a classifier on different ways of playing (e.g. center / edge / rim of a snare),
// then classify every new onset. Uses 13 MFCCs + stats (104 values), like Data Knot.

s.boot;

// 1. a classifier and an MFCC analyzer
(
k = DKClassifier(s, \knn);   // \knn or \mlp (neural network)
~label = nil;
a = DKMFCC(s, action: { |values|
	if(~label.notNil) {
		k.addPoint(~label, values);
		"% : % examples".format(~label, k.size).postln;
	} {
		if(k.isTrained) { k.predict(values, { |label| "--> %".format(label).postln }) };
	}
});
)

// 2. train: set a label and hit several times, then the next one...
~label = "center";
~label = "edge";
~label = "rim";
~label = nil;   // stop adding

// 3. train the classifier (for \mlp this can take a while, call again to train more)
k.train({ "trained".postln });

// now hit again: every onset is classified
k.print;

// 4. save / load (same format as Data Knot for Max)
k.write("~/Desktop/my_classes.json");
k = DKClassifier.read(s, "~/Desktop/my_classes.json");

// classifiers trained in Max work too:
k = DKClassifier.read(s, DataKnot.miscPath +/+ "snaretrainingcomplete.json");

a.free; k.free;
