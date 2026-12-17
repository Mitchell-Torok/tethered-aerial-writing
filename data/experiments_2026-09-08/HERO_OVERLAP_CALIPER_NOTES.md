# Hero overlap experiment ('unsw' x4) — vernier caliper measurements

Recorded 2026-09-08 by the author. Refers to the four coloured-pen passes
`exp_hero_BLACK_173657`, `exp_hero_GREEN_174052`, `exp_hero_BLUE_174555`,
`exp_hero_RED_174958` (middle board, id 2, 0.045 m/s, hero scale 264 mm tall x 914 mm wide).
Only four passes were flown: no fifth pass, as no more marker colours were available.

All values in mm. "Size/range" = extent of the cluster formed by the four coloured passes
(i.e. the spread of the same feature across the black, green, blue and red pens).

Definitions (as used throughout):
- **Contact point** = where the pen first touches the board at the start of the word (pen-down).
- **Final point** = where the pen lifts off the board at the end of the word (pen-up).

## Contact point (pen-down, start of the word)
| Axis   | Range (mm) |
|--------|------------|
| Width  | 26         |
| Height | 11         |

## Final point (pen-up, end of the word)
| Axis   | Range (mm) |
|--------|------------|
| Width  | 12         |
| Height | 32         |

## Maximum displacement between passes over the entire word
| Rank | Location            | Displacement (mm) |
|------|---------------------|-------------------|
| 1    | Entry stroke to 's' | 37                |
| 2    | Top of 'n'          | 32                |
| 3    | Below 'U'           | 26                |

## Rig geometry (for tether-effect analysis)
- Tether suspension point in the mocap frame: (x, y, z) = (-0.25, 0, 1.7) m.
- Cable length from suspension point to quadcopter: 2.5 m.

## Related
- Peck test caliper data: `peck_caliper_measurements.csv`. This is the caliper measurement
  of the **accuracy/precision peck test** (`exp_accuracy_peck_*` flights, 10 pecks at each of 9 points
  on each of 3 boards = 27 dot clusters). Columns: Board (1 left, 2 middle, 3 right), Point ID numbered
  top-left -> right -> down (1..9), cluster Width and Height in mm.
