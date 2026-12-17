# Long-Duration Aerial Writing on Vertical Boards with a Tethered Quadcopter

Code, CAD, flight data and analysis for a tether-powered quadcopter that wrote visitors' names
on whiteboards for a full day at UNSW Open Day 2026. A standard 3.5-inch quadcopter carries a
whiteboard marker in a 3D-printed mount and is flown from motion-capture feedback by an offboard
model predictive controller with a disturbance observer for the tether pull and a separate
contact controller that presses the pen against the board.

<p align="center">
  <img src="media/whiteboard_timelapse.gif" width="640" alt="Timelapse of the three whiteboards filling with visitors' names over the day">
  <br><em>Open Day, 5 September 2026: 140 names over 72 flights and 4.1 h airborne, without an in-flight failure.</em>
</p>

<p align="center">
  <img src="media/precision_test.gif" width="420" alt="The quadcopter pecking a 3x3 grid of points on the middle board">
  <br><em>Precision and accuracy test: ten fresh approaches to each of nine points on a board.</em>
</p>

> **The flight data is available now in [`data/`](data/). The code, CAD and analysis scripts will be
> released here upon acceptance of the paper.**

## Data

[`data/`](data/) holds the full 100 Hz flight log of the Open Day, the supplementary experiment
flights and the calliper measurements. See [`data/README.md`](data/README.md) for the column
definitions and the index of runs.

## What will be released

| Folder | Contents |
|---|---|
| `src/` | The ROS 2 workspace: motion capture, web kiosk and stroke generation, MPC controller, ExpressLRS link and RViz panel |
| `analysis/` | The scripts that produce the numbers and figures in the paper |
| `cad/` | The 3D-printed TPU pen mount and the motion-capture marker mounts (STL) |

## System

Visitors type a name into a web page. The name is laid out on one of three whiteboards in
single-stroke cursive and sent to the controller, which arms, takes off, draws it with the pen
pressed against the board, and returns home and lands, or goes straight on to the next name if
one is queued.

| Item | Value |
|---|---|
| Frame | GEPRC CineLog35 V2 (3.5 inch), 248.5 g with mount and marker |
| Flight controller | Betaflight, acro mode |
| Radio link | ExpressLRS 2.4 GHz |
| Power | 16 AWG two-wire tether, 4 m, 24 V |
| Pen mount | 3D-printed TPU |
| Localisation | OptiTrack, quadcopter and each board as rigid bodies |
| Boards | Three 1530 x 1720 mm whiteboards in a shallow U |
| Control | 100 Hz acados MPC on a 13-state model, disturbance observer, contact pitch law |
| Computer | One laptop, Ubuntu 22.04, ROS 2 Humble |

## Licence

The code will be released under the Apache 2.0 licence.
