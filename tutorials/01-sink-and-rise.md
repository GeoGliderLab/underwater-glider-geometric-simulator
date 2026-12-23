# Lesson 1. How does it sink and rise without a propeller?

Code for this lesson: [lesson01_sink_and_rise.m](lesson01_sink_and_rise.m)

If you push an empty bottle under the water, it wants to come up. If you fill it with sand, it sinks. The bottle has the same size in both cases, so it pushes away the same amount of water. The only thing that changes is its weight.

A glider does the same with a syringe. When it takes water in, it becomes heavier. When it pushes the water out, it becomes lighter.

## A third of a liter

First we compare the weight of our glider with the weight of the water that it pushes away:

```text
The glider without water: 11.930 kg
The water it pushes away: 12.096 kg
What fits in the syringe:  0.332 kg
```

They are almost equal, and that is on purpose. A small amount of water is then enough to go from one side of the balance to the other:

```text
Syringe   0 % full: the glider is 0.166 kg lighter than the water
Syringe  50 % full: the glider weighs the same as the water
Syringe 100 % full: the glider is 0.166 kg heavier than the water
```

In the code, the position of the piston is measured from the full syringe. At 0 it is full and at 0.1 m it is empty.

## Let it go

We leave the glider six meters deep and wait 12 seconds:

![Depth of the glider with the syringe empty, half full and full](images/lesson01_sink_and_rise.png)

```text
Vertical speed after 12 seconds:
  empty      +0.23 m/s
  half full  +0.00 m/s
  full       -0.23 m/s
```

The lines bend at the beginning and then become straight. The glider speeds up until the resistance of the water is as strong as the difference in weight. From there on its speed does not change.

## What does it cost?

Staying in motion costs nothing, because the weight does the work. The price is paid when the syringe has to be emptied, and the deeper it is, the harder the water pushes against the piston:

```text
At 8 m deep the water pushes the piston with 260 N, like the weight of 27 kg
```

## Try it yourself

1. We attach a sensor that weighs 100 grams and takes up almost no space. How full must the syringe be for the glider to float without moving?
   <details><summary>Answer</summary>

   About 20 %. The empty glider was 166 grams lighter than the water and now it is only 66 grams lighter. The syringe holds 332 grams, and 66 is a fifth of that.
   </details>

2. In step 3 of the lesson, change `depth` to 16. What happens to the force?
   <details><summary>Answer</summary>

   It doubles, to 520 N. The pressure of the water grows in proportion to the depth.
   </details>

Next: [how it moves forward](02-move-forward.md)
