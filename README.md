# Game of Life (Julia)

> **Note:** This `README.md` was written by an LLM. All code in this repository is completely handwritten and is currently **in development**.

A terminal-based implementation of **Conway's Game of Life** written in [Julia](https://julialang.org/).

## Overview

This project simulates Conway's Game of Life directly in your terminal using ANSI escape sequences to refresh the grid in place:

- **Files:**
  - `main.jl` — terminal rendering, game loop, and end-condition prompts.
  - `life.jl` — simulation logic (`sum_around` and `step!`).
  - `bench.jl` — benchmark script for `step!` using `BenchmarkTools`.
- **Grid:** Starts with a random binary grid (`0` for dead, `1` for alive) automatically sized to your terminal via `displaysize(stdout)` (`max(1, rows - 2)` by `max(1, cols ÷ 2)`).
- **Rendering:** Displays live cells as `J` and dead cells as `·`, alongside the current generation count, updating every second.
- **Rules:** Evaluates the Moore neighborhood (bounded by the grid edges) for each cell:
  - A live cell with 2 or 3 live neighbors survives.
  - A dead cell with exactly 3 live neighbors becomes alive.
  - All other cells die or remain dead.
- **End Conditions:** Automatically detects when all cells have died (extinction) or when the grid reaches a static state (still life), and prompts to start a new random game.

## Running the Project

Make sure you have [Julia](https://julialang.org/downloads/) installed, then run:

```bash
julia main.jl
```

## Benchmarking

`bench.jl` benchmarks `step!` on a `10×10` random grid. It requires [BenchmarkTools.jl](https://github.com/JuliaCI/BenchmarkTools.jl):

```bash
julia bench.jl
```

## Wiki & References

- [Conway's Game of Life — Wikipedia](https://en.wikipedia.org/wiki/Conway%27s_Game_of_Life)
- [Cellular automaton — Wikipedia](https://en.wikipedia.org/wiki/Cellular_automaton)
- [LifeWiki — ConwayLife.com](https://conwaylife.com/wiki/Main_Page)
