# Addy the Bratty

A single-file Pac-Man clone starring **Addy**, a sweaty, smelly, bratty girl trying to clear the maze while her **Brother** and **Uncle Ducky** chase her down.

## Play

Just open `index.html` in any modern browser. No build step, no dependencies.

```
# from this directory:
python3 -m http.server 8000
# then visit http://localhost:8000
```

Or simply double-click `index.html`.

## Controls

| Key | Action |
|-----|--------|
| Arrow keys / WASD | Move Addy |
| P | Pause / unpause |
| R | Restart |

## Rules

- Eat every pellet to clear the level.
- Pink **stink clouds** in the corners are power-ups: grab one and the boys turn blue and run away. Chomp them while frightened to send them back to their cage for **200 points**.
- Touching a non-frightened ghost costs Addy a life. Three lives total.

## Characters

- **Addy** — the bratty protagonist. Sweat drops trail behind her and stink lines waft above her head.
- **Brother (blue, backwards cap)** — chases Addy directly.
- **Uncle Ducky (yellow, with a duckbill)** — tries to flank her by aiming a few tiles ahead of her path.

## Files

- `index.html` — the entire game (HTML + CSS + canvas JS).
