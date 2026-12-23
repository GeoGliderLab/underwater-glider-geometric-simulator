# How an underwater glider moves, step by step

Two short lessons. Each one starts with a question, answers it with a small MATLAB script that you can run, and ends with something to try on your own.

| | Question | What you will see |
|---|---|---|
| 1 | [How does it sink and rise?](01-sink-and-rise.md) | A third of a liter of water is enough to change direction |
| 2 | [How does it move forward?](02-move-forward.md) | Why it has to lean to the other side each time it turns around |

## How to run them

You need MATLAB, and nothing else. We used R2026a. Open the main folder of the repository in MATLAB and type:

```matlab
setup_glider
lesson01_sink_and_rise
lesson02_move_forward
```

Each lesson takes a few seconds. You can also open the file and run it one block at a time with Ctrl+Enter.

## Words you will meet

| Word | What it means here |
|---|---|
| Hull | The outer body of the glider, a cylinder 30 cm tall |
| Syringe | A cylinder with a piston. It takes water from outside or pushes it out |
| Ballast | The water that the glider carries to become heavier |
| Moving mass | A half-kilogram weight inside the glider that can turn around the center |
| Lift | The push of the water to one side when it hits the wings at an angle |

The pictures are made by the lessons themselves. `make_images` draws them again, and `make_gif` draws the animation of the front page.
