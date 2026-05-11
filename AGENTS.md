# Tetrixed

A Tetris variant game ("tetris but crazy") built with the Godot 4 game engine using GDScript.

## Cursor Cloud specific instructions

### Engine

- Godot 4.6.1 is installed at `/usr/local/bin/godot`.
- The project uses GDScript (not C#/Mono).

### Running the game

- **Headless (CI/testing):** `godot --headless --quit-after 2` — runs the main scene and prints console output without a display.
- **GUI mode:** `godot` — opens the game window (requires `$DISPLAY` to be set, which it is by default in Cloud Agent VMs).
- **Editor:** `godot --editor` — opens the full Godot editor GUI.

### Linting / script validation

- Validate GDScript syntax: `godot --headless --check-only --script <path_to_script.gd>`
- There is no separate linter; Godot's built-in parser is the validation tool.

### Testing

- No automated test framework is configured yet. To verify the project loads and scripts execute correctly, run: `godot --headless --quit-after 2`
- Expected output includes: `Tetrixed - Hello World!` and `Game engine initialized successfully.`

### Project structure

```
project.godot       # Godot project configuration
scenes/main.tscn    # Main scene (Control node with centered label)
scripts/main.gd     # Main script (prints hello, sets label text)
```

### Gotchas

- The `.godot/` directory is auto-generated on first import and is gitignored. If you see import errors, run `godot --headless --import` to regenerate it.
- When running headless, Godot still needs `--quit-after <seconds>` or the process will hang waiting for input events.
