# Flight data

Every control step of every flight was logged to CSV by the controller node, at the 100 Hz
control rate. This folder holds the complete log of the Open Day (5 September 2026) and of the
supplementary characterisation experiments (8 September 2026), plus a per-flight summary and the
calliper measurements. The flight logs have not been trimmed or filtered. Visitors' names are not
listed.

The CSV files are gzip-compressed, and the whole-day log is split into three contiguous parts
so that every file stays under GitHub's size limit. Run `./unpack.sh` from this folder to
decompress and reassemble everything in place (the `log.csv` outputs are git-ignored). `pandas`
can also read the `.csv.gz` files directly.

```
data/
├── flight_summary.csv                one row per flight, both days (see below)
├── unpack.sh                         gunzip + reassemble in place
├── open_day_2026-09-05/
│   └── flight_logs/
│       ├── mpc_test_20260905_082946/log.csv.gz       controller session 08:30-08:43: the first
│       │                                              hero word and two test names before opening
│       └── mpc_test_20260905_084347/log.part{1,2,3}.csv.gz
│                                                      the whole-day session 08:45-16:28, one
│                                                      continuous 1,560,680-row log covering all
│                                                      72 flights and the ground time between them
└── experiments_2026-09-08/
    ├── HERO_OVERLAP_CALIPER_NOTES.md                  calliper measurements of the hero overlap
    ├── peck_caliper_measurements.csv                  calliper extent of each of the 27 dot clusters
    ├── peck_targets_20260908_140905.csv               commanded peck points, main run
    ├── peck_targets_20260908_153539.csv               commanded peck points, board 3 resume
    ├── exp_accuracy_peck_boards2-1-3_main_140901/     peck test, boards 2, 1 and part of 3
    ├── exp_accuracy_peck_board3_resume_153529/        peck test, rest of board 3
    ├── exp_speed_FINAL_0.01-0.2_165119/               speed sweep (keeper)
    ├── exp_speed_v1_0.02-0.08_superseded_162754/      earlier speed range (superseded)
    ├── exp_speed_v2_cranked_cut_164541/               0.1 / 0.4 / 0.7 m/s, cut short (superseded)
    ├── exp_size_50-500mm_171011/                      size sweep (keeper)
    ├── exp_hero_BLACK_173657/                         hero word "unsw", pass 1
    ├── exp_hero_GREEN_174052/                         pass 2
    ├── exp_hero_BLUE_174555/                          pass 3
    ├── exp_hero_RED_174958/                           pass 4
    └── exp_hero_x3_singlepen_superseded_173047/       3 chained passes with one pen (superseded)
```

## Per-step log columns (`log.csv`)

| Column | Meaning |
|---|---|
| `step` | control step counter |
| `timestamp` | Unix time (s), wall clock of the control laptop |
| `roll`, `pitch`, `yaw` | normalised rate commands sent to the flight controller, in [-1, 1] |
| `throttle` | normalised throttle command, in [-1, 1] (-1 is motors idle) |
| `x`, `y`, `z` | quadcopter position from motion capture (m, motion-capture frame) |
| `qw`, `qx`, `qy`, `qz` | quadcopter attitude quaternion (scalar first) |
| `x_sp`, `y_sp`, `z_sp` | position reference at this step (m) |
| `dx_hat`, `dy_hat`, `dz_hat` | disturbance-observer estimate (m/s^2) |
| `pen_down` | 1 while a drawing stroke is in contact with the board, else 0 |
| `volts` | tether supply voltage (V) |
| `mah_used` | cumulative charge drawn through the tether (mAh) |

`pen_down` is a draw-mode flag. It is 0 throughout the peck flights, so contact events in the
peck test have to be taken from the position trace.

The peck test was flown in two parts because the first flight was ended by an accidental disarm
during board 3. The remaining five points were flown in the second run, with the interrupted point
repeated in full.

Motion-capture frame: `x`, `y`, `z` in metres, take-off point at (0.5, 0, 0), tether suspended
from (-0.25, 0, 1.7). The three boards are motion-capture rigid bodies 1 (left), 2 (middle) and
3 (right) with face centres at (0.4, 1.4, 1.0), (1.1, 0.0, 1.0) and (0.4, -1.4, 1.0).

## `flight_summary.csv`

One row per flight on both days: `start`, `end` (local time), `duration_s`, `n_items`,
`items` (semicolon-separated labels of what was flown: `name` for a visitor's name, `hero:<Word>`
for a hero word, `resend` for a repeated item, or `exp:...` for the 8 September experiments) and
`mah_used`. Rows of about 8 s with no items are arm-and-abort cycles.
