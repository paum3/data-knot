# Data Knot - Machine Learning tools for low latency real-time performance
Data Knot is a set of machine learning tools that are optimized for low latency and real-time performance. The tools can be used with any type of audio input, including optimizations for [Sensory Percussion](http://sunhou.se) sensors and ordinary drum triggers.

Data Knot includes low latency onset detection, onset-based and real-time descriptor analysis, classification and clustering, regression and prediction, corpus analysis and querying, synthesis and modeling, audio, data, and CV processing, and a slew of other abstractions that are optimized for low latency applications.

Data Knot is built around the [FluCoMa Toolkit](http://flucoma.org) and requires v1.0.9 or higher to be installed for this package to work.  

## SuperCollider
A SuperCollider port of Data Knot is in the [`supercollider`](supercollider/README.md) folder: onset detection,
analysis (onset based and realtime), corpora, the corpus sampler, classification, clustering and regression,
concatenative synthesis, and the synthesis, data, trigger, CV, audio processing and UI abstractions. It is built
on FluCoMa for SuperCollider and reads and writes the same corpus, concat corpus, classifier and regressor `.json`
files as the Max version.

## Discord Server
You can join the Data Knot Discord server to keep up on future updates/news as well as make suggestions, share corpora and musical examples etc...  
[https://discord.gg/Vy2zuKQkqN](https://discord.gg/Vy2zuKQkqN)  

## Requirements
Max 8.6.5 or higher (Mac/Windows).  
FluCoMa v1.0.9 or higher - installed from Package manager or [here](https://github.com/flucoma/flucoma-max/releases/latest)  
All abstractions work in Windows, 64-bit, and M1/Universal Binary 2.  

## Useful Videos
[Intro to Data Knot](https://www.youtube.com/watch?v=iF-BwwEdrk4)  
[What's New in Data Knot v1.0](https://www.youtube.com/watch?v=1alVsrmSuEk)  
[Performance and Musical Examples](https://www.youtube.com/watch?v=rpSPZ40XamM)  

[Onset Detection Tutorial](https://www.youtube.com/watch?v=kjgr-g9pXmQ)  
[Descriptors Tutorial](https://www.youtube.com/watch?v=1KjZwNC49c4) 
[Creating a Corpus](https://www.youtube.com/watch?v=XqORfK4NBUo) 
[Classification Tutorial](https://www.youtube.com/watch?v=Sm7aWdD22pM) 
[Regression Tutorial](https://www.youtube.com/watch?v=RIX-0C5oEls) 
[Sensory Percussion Setup](https://www.youtube.com/watch?v=GcGU62Sj-vc) 