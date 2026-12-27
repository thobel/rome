# Rome

Rome is a small grid strategy game written in Blood. See
`.agents/skills/blood/SKILL.md` for the pinned compiler and examples.
Keep solutions simple and use Rust comparisons when helpful.

# Architecture

Keep the game rules in `Rome.Game/*.blood` and Raylib, rendering, and input
in `Rome/*.blood`. Use sibling `*_tests.blood` files for tests.

- Keep the model independent of graphics and screen coordinates. Translate
  input into actions in the executable and enforce the rules in the model.
- The board owns its tiles in row-major order. Borrow it for rendering.
- Support rectangular boards and validate external positions with `Board.tile`.
- Use `Board.random` with a seeded generator or `Board.new` with fixed tiles
  for deterministic tests. Cover boundaries and invalid actions.
- Release native resources with `defer` and propagate failures.
- Use small functions and descriptive names. Comment on intent and preserve
  existing user changes.

# Validation

Run `blood test game` for the headless rules or `make test` for the workspace.
Finish with `blood check`, `blood lint`, and `make build`. Use `make run` to
verify rendering, resizing, and controls when needed. Report what was checked
and any checks that could not be completed.
