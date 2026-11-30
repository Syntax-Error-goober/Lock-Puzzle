<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

The four switch inputs `ui[3:0]` form a guess. The circuit compares each switch to the corresponding bit of the fixed pattern `1010` and adds the four match bits. The result controls three outputs: `uo[0]` (COLD) for zero or one match, `uo[1]` (WARM) for two or three matches, and `uo[2]` (UNLOCKED) for four matches. The outputs update when the switches change.

## How to test

Set `ui[3:0]` to each of the following guesses and check that only the expected output is high.

| Guess | Expected output |
| --- | --- |
| `0001` | COLD (`uo[0]`) |
| `1000` | WARM (`uo[1]`) |
| `1010` | UNLOCKED (`uo[2]`) |

## External hardware

For a hands-on demo, use four switches to set the inputs and three LEDs to display the outputs. The project can also be tested entirely in simulation.
