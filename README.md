# Rome

Rome is a two-player, local strategy game written in Blood. It calls Raylib
directly through its C API.

## Play

Use Blood 0.0.30, Make, and Raylib 6.0. From the workspace root, run

```sh
make run
```

On arm64 macOS and Linux, Blood requires Clang 18 or newer. On macOS,
Apple Clang 17 or newer also works.

On macOS, Make looks for Raylib 6.0 in Homebrew. You can also supply the
path directly with `make run RAYLIB=/path/to/libraylib.dylib`. The Makefile stages a copy
under `Rome/lib/`, sets its install name to the local path, and signs the
copy ad hoc. This lets Blood's cached test binaries and `blood run rome.main`
load it. Run `make -B build` after moving the workspace or switching libraries.
The built executable is `./rome-grid`. On Linux the linker and loader need
Raylib 6.0 in their system search paths.

Each game starts with a random 8×8 board. Blue goes first. Click one of your
tiles, then a tile directly above, below, left, or right. Yellow marks the
source and green marks the target for 0.25 seconds before the move resolves.

- **Friendly move** — Transfer all but one unit. A source with zero or one
  unit stays as it is.
- **Attack** — Each starting attacker gives you one pair of six-sided dice
  rolls. The lower roll loses a unit. The defender wins ties. Combat stops
  as soon as either side runs out of units. Attacks require at least two
  units at the source.
- **Capture** — Leave one survivor at the source and send the rest to the
  captured tile. You earn the defender's starting unit count as reinforcements.
- **End turn** — Press **N**. Reinforcements go to your tiles in row order,
  one per tile, repeating as needed. The other player then takes over.
- **Win** — Own every tile. An empty tile still belongs to its owner.
  Press **Enter** on the victory screen to exit.

**Escape** cancels a selection. **Ctrl+Q** or closing the window exits.
Resize the window to scale the grid. Startup writes to
`logs/rome-YYYYMMDD.log` and keeps the latest 31 daily logs.

## Code and tests

The workspace pins Blood 0.0.30. Its skill, examples and API signatures are
in [the local Blood skill](.agents/skills/blood/SKILL.md).

- [Board](Rome.Game/board.blood) owns a flat vector in row-major order.
  `Board.new` takes ownership like a Rust function accepting a `Vec<Tile>`
  by value. `Board.tile` returns an optional tile for external positions.
- [Session](Rome.Game/session.blood) handles selection and reinforcement
  tracking; [Board](Rome.Game/board.blood) enforces and applies state changes.
  Tests supply scripted dice. Board generation uses Blood's seeded generator
  for reproducible layouts.
- [Main](Rome/main.blood) owns input and the window. [Layout](Rome/layout.blood)
  maps between tiles and screen coordinates. [Rendering](Rome/renderer.blood)
  borrows the model and calls [Raylib](Rome/raylib.blood).

```sh
blood test game         # Headless model tests
blood test --engine vm  # Include layout, status and log tests without a window
make test               # Full native suite with Raylib
blood check
blood lint
make build
```
