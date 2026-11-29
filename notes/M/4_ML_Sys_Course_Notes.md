# Machine Learning Systems

This page contains my notes, going through
[Machine Learning Systems](https://mlsyscourse.org/) Course taught at CMU.

Youtube playlist [link](https://youtube.com/playlist?list=PLSH_5v_OOfP8&si=rfIo6U4Mhp3ONSGn)

## Lecture 1: Introduction

### Motivation

A lot of theory/model ingredients existed pre-2000, but did not have enough Compute
and access to Big Data.
Access to Big Data and ability to process Data sets started around 2000 (e.g. Wikipedia
starts ~2000).
Large Compute: Public Cloud and GPU programming started around 2006.

Instead of a set of hand-written rules with solved parameters to take some action,
ML models "learn" parameters that it uses to take an action.

e.g. AlexNet: arrives in 2012 to beat existing image models.
- Theory advances: Deeper layers, Dropout, etc.
- Data: Image Data was available to train.
- Compute: Two large GPUs used to train model for 6 days.

### A new field

Building models is easier with recent ML framework advancements: PyTorch, Tensor Flow, etc.
As new models are built, Compute needs to co-evolve to be more efficient.

ML Systems an intersection of Models/Theory, Data and Compute to solve problems.

Say we need to improve a model's accuracy by X percent, while staying in Y ms latency.
ML Systems approach would be:
- gather more data
- special hardware or HW optimizations to run larger models within latency budget.
- develop models that optimizes on specific hardware

MLSys is an Emerging field. [MLSys conference](https://mlsys.org/). MLsys tracks
have been added to existing Systems/DB conferences.

