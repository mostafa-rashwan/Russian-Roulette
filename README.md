# Russian Roulette

A turn-based, text-mode Russian roulette game for DOS, written in 16-bit x86 assembly. You play against the computer with one revolver, one bullet and six chambers. The first side to win two rounds wins the game.

The whole game is one source file. It draws the screen, reads the keyboard and reads the clock through BIOS interrupts.

## Features

- Tutorial screen at startup
- ASCII art revolver with idle, shot and "BOOM!" frames, mirrored when the computer holds it
- Live and dead head drawings for the target
- Dice roll that sets how many shots are taken (2 to 4), with a short animation
- Shots that alternate between the two players after you pick the first target
- Score and round counter
- "YOU WIN" and "GAME OVER" screens, with the option to play again

## Technologies

- 16-bit x86 assembly, real mode, small memory model
- MASM-style syntax, built with Turbo Assembler (TASM) and Turbo Linker (TLINK)
- BIOS interrupts: `INT 10h` (video), `INT 16h` (keyboard), `INT 1Ah` (clock)
- DOS `INT 21h` to exit

## Build and run

You need [DOSBox](https://www.dosbox.com/) and a copy of TASM with TLINK. Neither is included in this repository.

1. Put `RUSSIAN.asm` in the same folder as `TASM.EXE` and `TLINK.EXE`, for example `C:\TASM`.
2. Start DOSBox and mount that folder:

   ```
   mount c c:\tasm
   c:
   ```

3. Assemble, link and run:

   ```
   tasm RUSSIAN.asm
   tlink RUSSIAN.obj
   RUSSIAN.exe
   ```

The pauses follow the BIOS clock, so they last the same time at any CPU speed or DOSBox `cycles` setting.

## How to play

1. The chamber spins once at the start of each round.
2. Press any key to roll the dice. The result, 2 to 4, is the number of shots in this turn.
3. Choose who is shot at first: yourself (`1`) or the computer (`2`).
4. When the computer is the target, press any key to fire. When you are the target, the computer fires by itself after a short delay.
5. After a safe shot, the target switches to the other side.
6. If all the shots are safe, roll the dice again. The round goes on from the current chamber until the bullet is fired.
7. The side that survives wins the round. The first to win two rounds wins the game.

| Key | Action |
| --- | --- |
| Any key | Start the game, roll the dice, fire at the computer, continue |
| `1` | Target yourself first |
| `2` | Target the computer first |
| `Y` / `N` | Play again or exit, after the game ends |

## How it works

- **Chambers:** each round picks a random bullet position and a random starting chamber, both from 1 to 6. Every safe shot moves to the next chamber and wraps from 6 back to 1.
- **Random numbers:** a linear congruential generator, seeded from the BIOS clock and the timer port (`40h`). Each key press is mixed into the seed too. The result is scaled from the high bits of the number, because the low bits of this kind of generator follow a short pattern.
- **Pauses:** the game counts BIOS clock ticks, about 18 per second. Keys pressed during a pause are ignored.
- **Drawing:** every frame is a plain string. The renderer cuts long lines at the screen edge. To mirror the gun, it prints each line backwards and swaps `/` with `\`.

## Project structure

```
Russian-Roulette/
├── RUSSIAN.asm   Game source: artwork, text, and all procedures
├── README.md
└── .gitignore
```

`RUSSIAN.asm` holds the data first, then the code in this order: BIOS helpers, random numbers, frame rendering, message log, tutorial, screen drawing, chamber and dice, gameplay, end screens, and `main`.

## Authors

- Mostafa Rashwan
- Mostafa Safi
