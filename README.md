# Space is key: Reimagined! (PSP Edition) - native PSP port

A native C port of `Space_is_key__PSP_Edition.html`. It draws straight to the PSP screen at 480x272 and streams the two songs from the disc.

## Get the ISO without building anything yourself

1. Make a free GitHub account and a new **empty repository**. Choose **Add file > Upload files**, drag in everything from this folder
   (including the hidden `.github` folder) and commit.
2. Open the repository's **Actions** tab. The *Build the PSP game* workflow starts by itself (or press **Run workflow**). It takes a few minutes.
3. When it finishes, open the run and download the artifacts at the bottom:
   * **SpaceIsKey-ISO** - `SpaceIsKey.iso`, for PPSSPP and for custom-firmware ISO loaders
   * **SpaceIsKey-memory-stick-folder** - unzip it onto the PSP memory stick root, so you get `PSP/GAME/SpaceIsKey/EBOOT.PBP`. Start it from *Game > Memory Stick*.

## Controls (same as the page)
| Button | Action |
|---|---|
| Cross, Circle, Square, Triangle, L, R, D-pad Up | Jump / start / confirm |
| D-pad Left/Right or the analog nub | Choose New Game / Continue |
| Start | Back to the title screen |
| Select | Credits (title screen) / restart the run (in a level) |
| D-pad Down | Mute |

Continue remembers the furthest level you reached in `best.dat` on the memory stick.

## What is in it
Everything from the PSP Edition page: the flashing-lights warning, the title screen with its pop-in text, the intro, all levels with their per-lane text, tunnels, dots and
moving groups, the speed-up at level 11, the sideways levels 16-19, deaths counter, credits, and both songs.
The levels are the exact ones the page generates from the soundtrack (levels 1-100 are stored; after level 100 the game repeats levels 11-100).
There is no level editor or music import, because the PSP Edition page doesn't have them either.

## How it was checked
* Frames from this port were compared with the page running in a browser: title, intro and levels 1, 7, 8, 11, 13 and 16 look the same.
* The page's physics code and the C code were run side by side with the same button presses (96 runs over 16 levels, 2,632 deaths, 58 cleared levels):
  position, height and rotation matched on every tick.
* The ISO was read back with a separate reader and every file matched.
* The C code was compiled with the real PSP SDK (the official prebuilt toolchain release) into `EBOOT.PBP` and `SpaceIsKey.prx`, and the packaging script was run on the result.
* **Not checked:** running it on PPSSPP or a real PSP. If the workflow shows a red cross, open the failed step and send me the message.

## Notes
* The ISO's boot file is not signed. PPSSPP runs it directly. A real PSP needs custom firmware to run it (or use the memory stick folder, the normal way homebrew runs).
* Songs are stored as 22.05 kHz mono (`assets/*.RAW`) to keep the disc small. `tools/convert_audio.sh` rebuilds them from MP3s.
* `tests/` has a desktop self-test (`make && ./host_test shots`) that renders screenshots without a PSP.
* Songs: OST by Waterflame. Original Space Is Key games by Chris Jeffrey.
