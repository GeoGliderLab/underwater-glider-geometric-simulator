# Lesson 2. How does it move forward?

Code for this lesson: [lesson02_move_forward.m](lesson02_move_forward.m)

Drop a sheet of paper. It does not fall straight down. When it is tilted, it slides to one side, because the air pushes on it at an angle.

The glider uses its wings in the same way. If it leans while it sinks, the water pushes the wings at an angle and the glider slides sideways. To lean, it has a half-kilogram mass inside that is not in the center. That side is heavier, so it goes down a little.

## The problem comes when it turns around

If the glider rises with the same tilt, the water now comes from the other side and pushes the wings in the opposite direction. The glider goes back along the same path.

The solution is to lean to the other side. The mass gives half a turn each time that the glider changes direction:

![On the left, the glider sinks leaning to one side. On the right, it rises leaning to the other side. It moves to the right in both cases](images/lesson02_leaning.png)

The blue block is the water in the syringe, the orange dot is the mass, and the black line is the wing. In both cases the glider moves to the right.

## Changing one thing at a time

We simulate 80 seconds of sinking and rising three times. In the first one the mass never turns. In the second one it does. The third one is like the second, but the wings do not push:

![Distance traveled in the three simulations. Only the glider that turns its mass moves away from the start](images/lesson02_distance.png)

```text
Distance traveled (m) after          16 s    36 s    56 s    76 s
only the syringe                    0.28    0.02    0.18   -0.08 
syringe and turning mass            0.28    0.65    0.97    1.34 
the same, wings that do not push   -0.01    0.00    0.00    0.00 
```

The first 16 seconds are the same with and without the turning mass. The difference appears when the glider rises. And without the push of the wings nothing moves forward, even if it leans.

## Lean more or less

The arm that carries the mass can also get longer:

```text
Moving the mass away from the center:
   0 mm: leans 4 degrees and travels 0.83 m
  20 mm: leans 7 degrees and travels 1.21 m
  40 mm: leans 9 degrees and travels 1.55 m
```

With 0 mm it still leans, because the arm is already 40 mm long.

These distances are small. In 80 seconds the glider goes up and down 14 meters and moves forward 1.4. Do not take them as the performance of a real vehicle: we have not measured the wings and the resistance of this hull, and the simulator uses [provisional values](../docs/PARAMETERS.md).

## Try it yourself

1. What happens if the mass gives only a quarter turn? Add this line before step 1:

   ```matlab
   c.waypoints(1,:) = c.waypoints(1,:)/2;
   ```

   <details><summary>Answer</summary>

   After 76 seconds the glider has traveled 0.65 m instead of 1.34. When it sinks it moves forward as before. When it rises, it leans towards the tip of a wing, so the water meets the wing edge-on and hardly pushes it.
   </details>

2. What if the wings push twice as hard? Add `m.hydro.lift = 2*m.hydro.lift;` before step 1.
   <details><summary>Answer</summary>

   It travels 1.48 m in 76 seconds instead of 1.34, only a little more. The path of the glider was already close to the direction in which the wings point, and the wings can't turn it further than that. To go farther, it has to lean more.
   </details>

You have reached the end. The [front page](../README.md) shows how to run the complete demonstration in three dimensions, and [the technical note](../docs/equations/glider_equations.pdf) has all the equations.
