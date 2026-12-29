![PixelBit: a programming language drawn as pixel art](images/banner.png)

**PixelBit is a programming language without text.** You draw wires, NOT gates and
pins in any pixel art editor, and PixelBit runs the image. This one counts from
0 to F, and every part of it is a pixel:

![A program that counts, with the wires that are on in orange](images/counter.gif)

## Download

### [Download PixelBit.exe](https://github.com/2PICZ/PixelBit-app/releases/latest/download/PixelBit.exe)

Or paste this into PowerShell or the command prompt:

```
curl.exe -L -o PixelBit.exe https://github.com/2PICZ/PixelBit-app/releases/latest/download/PixelBit.exe
```

Then start it with `.\PixelBit.exe` or a double click. It is one file for 64-bit
Windows 10 and 11, with nothing to install.

> Windows may warn you about an unknown publisher, because the program is not
> signed. Click **More info** and then **Run anyway**.

![The start screen of PixelBit](images/app-home.png)

New here? Click one of the **Examples** and press **Run**. Then come back and draw
your own.

---

# Tutorial

You need PixelBit and a pixel art editor that saves PNG, for example
[Piskel](https://www.piskelapp.com), [LibreSprite](https://libresprite.github.io),
Aseprite or GIMP. Draw with a hard 1-pixel pencil and without smoothing, because
the colors have to match exactly.

Every finished program is in the [tutorial](tutorial) folder, so you can always
compare.

**[Start a program](#start-a-program) · [The colors](#the-colors) · [Your own colors](#reskin-it-with-your-own-colors) · [1. A light](#1-a-switch-and-a-light) · [2. NOT](#2-a-not-gate) · [3. NAND](#3-two-inputs) · [4. A smiley](#4-a-face-that-changes-its-mood) · [5. Blinking](#5-something-that-moves) · [Mistakes](#when-something-is-wrong)**

## Start a program

A program is just a PNG. There are two ways to start one:

| | |
|---|---|
| **The easy way: New in the app** | PixelBit creates the image with the whole first column filled in. You can draw right away |
| **By hand: any blank PNG** | Start with an empty white image in your editor and draw the first column yourself |

Both give exactly the same program. What matters is the **first column on the left**:

![The first column holds seven colors and the size of the screen](images/column1.png)

- **The top seven pixels are your palette.** Pick a color from there with the color
  picker (eyedropper) and draw with it. No need to type any numbers.
- **They also decide what each color means**, so you can
  [reskin the whole program](#reskin-it-with-your-own-colors).
- **The pixel in the bottom left corner is the size of the output screen.** Its red
  is the **height**, its green is the **width** and its blue is 0. So `(16, 32, 0)`
  is a screen 16 high and 32 wide. Each can be from 1 to 254.

If the image is higher than 8 pixels, leave the rest of the first column empty.

## The colors

These are the seven colors a new image starts with:

![The seven colors and what they mean](images/colors.png)

## Reskin it with your own colors

You do not have to like magenta. These three images are the same program and do
exactly the same thing:

![The same program in three different color schemes](images/reskin.png)

Change a color in the first column, then replace it everywhere else in the image
too. The **order** in the column gives a color its meaning: the third pixel is
always the wire, whatever color it has.

- All seven colors have to be there, and all have to be different.
- The rest of the image has to use exactly the same colors.
- Leave the pixels below the output pins and the bottom left pixel as they are. They
  are numbers, not colors.
- The output pin and empty colors must not look like a position on the screen.
  With 0 red they are always safe.

The night version is in the [tutorial](tutorial) folder, open it and try.

## 1. A switch and a light

Click **New**, set the image to **8 x 6** and the screen to **3 x 3**, and save it.
(Or draw the first column into a blank PNG yourself.) PixelBit always writes height
x width, and counts rows and columns from 1.

![The window for a new program](images/app-new.png)

Open the new PNG in your editor. The first column is filled in already. Draw the
rest of this:

![The first program with every part explained](images/step1-draw.png)

The pixel below the output pin says **what lights up**. Its color is not a color,
but three numbers:

| Red | Green | Blue |
|---|---|---|
| row on the screen | column on the screen | brightness, 0 to 255 |

So `(2, 2, 255)` is the middle of a 3 x 3 screen, as bright as it gets.

Save the image, go back to PixelBit, type `1` into **Input** and press **Run**.
There is no need to open the file again, PixelBit always reads the latest version.

![With input 0 the screen stays dark, with input 1 the light is on](images/step1-run.png)

Wires that are on are shown in orange. You can see that yourself with **Run in dev
mode**.

## 2. A NOT gate

Red and blue side by side are a **NOT gate**. The blue end is on while the red end
is off. This image is **8 x 7**, the screen is 3 x 3 again.

![A NOT gate between the input pin and the output pin](images/step2-draw.png)

Now everything is the other way round:

![With input 0 the light is on, with input 1 it is off](images/step2-run.png)

A gate works in all four directions, and every red pixel needs exactly one blue
pixel next to it.

## 3. Two inputs

Every magenta pixel in column 2 is one input, from top to bottom. This image is
**8 x 8**. Two NOT gates lead into one wire, and that wire is on when at least one
of them is on:

![Two NOT gates leading into one wire](images/step3-draw.png)

Type two digits into **Input**, such as `01`. The light goes off only when both
inputs are on:

![The light is on for 00, 01 and 10, and off for 11](images/step3-run.png)

This is called **NAND**, and it is all you need: every computer can be built from
NAND gates.

## 4. A face that changes its mood

Now everything together. The image is **18 x 9**, the screen is **5 x 5**.

![A program with a power source, a branch and three output pins](images/step4-draw.png)

One output pin can light up many pixels. List them below it, one per pixel:

| Output pin | Pixels below it, from top to bottom |
|---|---|
| Eyes, row 1 | `(2,2,255)` `(2,4,255)` |
| Happy mouth, row 5 | `(4,1,255)` `(5,2,255)` `(5,3,255)` `(5,4,255)` `(4,5,255)` |
| Sad mouth, row 12 | `(5,1,255)` `(4,2,255)` `(4,3,255)` `(4,4,255)` `(5,5,255)` |

![Input 0 shows a sad face, input 1 a happy one](images/step4-run.png)

In PixelBit it looks like this:

![The smiley open in PixelBit](images/app-open.png)

## 5. Something that moves

Time runs in **ticks**, and a signal needs one tick for every NOT gate. Connect a
gate to itself and it can never decide, so it blinks. Three gates in a loop are on
for three ticks and off for three ticks:

![A loop of three NOT gates makes a square blink](images/clock.gif)

This is the example **clock**. Open it from **Examples** and change **Speed** to
make it faster or slower. The example **wave** is made of the same parts:

![A bar that fills and empties](images/wave.gif)

---

# The app

| Button | What it does |
|---|---|
| **Run** | Runs the program with your input and speed |
| **Run in dev mode** | Starts paused and shows which wires are on |
| **Check** | Lists all errors and warnings |
| **Build .pib** | Makes a small compiled program |
| **Info** | Shows the size, pins, wires and NOT gates |
| **Save a copy** | Saves an example or your image under a new name |

## See what happens inside

In dev mode, **Space** plays and pauses, the **right arrow** does one tick and **R**
restarts. Scroll in the image to zoom, drag to move.

![Dev mode with the program on the left and its screen on the right](images/app-dev.png)

## When something is wrong

Click an error and PixelBit shows you the pixel. **Save marked image** saves a
copy with every mistake marked.

![An error in the list and its place in the image](images/app-error.png)

| Error | What to do |
|---|---|
| `ColorError` | A color is slightly off. Pick it from column 1, and turn smoothing off |
| `PinError` | Input pins belong in column 2, output pins in the last column |
| `PairError` | Every red pixel needs exactly one blue pixel beside it |
| `ScreenError` | A light is outside the screen. Check its row and column |
| `PaletteError` | Column 1 is incomplete, or two of its colors are the same. See [Start a program](#start-a-program) |

## Share a program

**Build .pib** turns your image into a tiny file, 52 bytes for the smiley. Others
open it with PixelBit.

![The smiley was built](images/app-build.png)

## Rules worth knowing

- An image has at least 8 x 4 and at most 4096 x 4096 pixels.
- The bottom left pixel is the size of the screen: `(height, width, 0)`.
- Wires connect by their edges. Diagonals do nothing.
- A green **bridge** lets two wires cross without touching.
- Missing input digits count as 0.
- When several lights share one pixel, their brightness adds up.

---

## License

PixelBit is free to use, and what you make with it is yours. All rights to the
program itself are reserved, see [LICENSE.txt](LICENSE.txt). It contains open
source components with [their own licenses](THIRD-PARTY-LICENSES.txt).
