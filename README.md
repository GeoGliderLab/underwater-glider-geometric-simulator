# Underwater Glider Geometric Simulator

An underwater glider has no propeller. How does it move forward?

![Two gliders sink and rise at the same time. The one on the left goes back along its own path. The one on the right moves forward in a zigzag](tutorials/images/two_gliders.gif)

*Both gliders fill and empty a syringe of water (blue) at the same time. The one on the right also turns a mass that it carries inside (orange) each time it changes direction, and it is the only one that gets somewhere. They are drawn 2.5 times larger than they are.*

This is a simulator of that glider for MATLAB, by Johnny Garcia and Julio. It calculates how the water, the weight and the moving parts inside push on each other. It does not need Simulink or any toolbox.

## Try it in two minutes

1. [Download the repository](https://github.com/GeoGliderLab/underwater-glider-geometric-simulator/archive/refs/heads/main.zip) and unzip it, or clone it.
2. Open its folder in MATLAB. We used R2026a.
3. Type:

```matlab
setup_glider
lesson02_move_forward
```

You will see the two gliders above compared with a third one, whose wings do not push.

## Learn how it works

Two short [tutorials](tutorials/README.md), each with a script that you can run and change:

1. [How does it sink and rise?](tutorials/01-sink-and-rise.md)
2. [How does it move forward?](tutorials/02-move-forward.md)

## See it in three dimensions

![The glider in 3D with its internal parts, and its path in the water](results/glider_preview.gif)

The simulation of this picture is already saved in the repository. To play it:

```matlab
s = load('results/demo.mat');
animate_glider(s.log, s.m)
```

There is also a [video](results/glider_demo.mp4). To calculate it again, type `run_glider_demo`. It takes a few seconds and replaces the files in `results/`.

## Try your own movement

The syringe and the mass follow a table of positions, and you can change it:

```matlab
m = glider.model();
c = glider.config();                 % sink, rise, sink, rise: 80 seconds
c.waypoints(2,:) = 0.040;            % move the mass as far from the center as possible
c.q0 = c.waypoints(:,1);             % start from the first position of the table
trip = glider.simulate(m, c);
plot(-squeeze(trip.T(1,4,:)), squeeze(trip.T(3,4,:)))
xlabel('Distance (m)'), ylabel('Height (m)')
```

You can also give forces instead of positions. [run_effort_demo.m](examples/run_effort_demo.m) is a short example, and [this page](docs/MODEL_AND_API.md) describes the functions.

## Can you trust the numbers?

| What we checked | Result |
|---|---|
| If we use a time step half as long, how much does the position change? | 0.013 mm at most |
| Does the energy add up? | The error is 0.00045 J, in a trip where it changes by about 18 J |
| Do two different ways of calculating the forces agree? | Yes, up to the rounding of the computer |

This means that the program solves its equations well. It does not mean that the equations describe a real glider. That needs measurements, and we do not have them:

* The push of the wings, the resistance of the water and the positions of the parts inside are [provisional values](docs/PARAMETERS.md).
* The water is still: there are no currents or waves. The glider is always under water, and the simulation stops if it reaches the surface.
* The motors are ideal and always do what we ask. The forces in the results are what they would need, and we have not checked that a real motor can give them.

[Model, functions and checks](docs/MODEL_AND_API.md) and [the validation notes](docs/VALIDATION.md) have the complete numbers.

## Where things are

| Path | Contents |
|---|---|
| `tutorials/` | The two lessons, their scripts and their pictures |
| `+glider/` | The simulator |
| `examples/` | The 3D animation and the example with forces |
| `docs/` | [Functions and checks](docs/MODEL_AND_API.md), [parameters](docs/PARAMETERS.md), [validation](docs/VALIDATION.md) and [what we corrected in the first model](docs/SOURCE_AUDIT.md) |
| `docs/equations/` | All the equations, in [PDF](docs/equations/glider_equations.pdf) and in [LaTeX that you can edit](docs/equations/README.md) |
| `results/` | The saved simulation, its figures and its video |
| `tests/`, `tools/`, `sources/` | The checks, and the programs that build the document and the pictures |
| `third_party/` | Functions from the book *Modern Robotics* |

## Authors and license

Johnny Garcia and Julio. [AUTHORS.md](AUTHORS.md) says who did what, and [CONTRIBUTING.md](CONTRIBUTING.md) explains how to help.

The code and the documentation are under the [MIT License](LICENSE). The Modern Robotics functions have their own MIT license, explained in [the third-party notices](THIRD_PARTY_NOTICES.md). The original program and PDF that this work started from are not in the repository.
