# bb-themes

Custom [bb](https://getbb.app) app themes — single `theme.css` files that override bb's CSS variables.

## Themes

| Theme | Description |
|---|---|
| `meridian` | Protocol Navy ink + Validator Blue accent (Sky Sync in dark), DM Sans / Space Grotesk / Space Mono type system. |
| `meridian-streaks` | Same palette as `meridian`, plus subtle decorative accent-blue blobs on the background so the variant is recognizable at a glance. |

## Install

Each theme is a folder containing a `theme.css`. bb looks for custom themes under
`$(bb theme dir)` (the packaged app uses `~/.bb/theme`).

Clone and run the installer:

```bash
git clone git@github.com:bhushit/bb-themes.git
cd bb-themes
./install.sh
```

Or copy a single theme manually:

```bash
cp -R meridian-streaks "$(bb theme dir)/"
```

Then activate it in **bb → Settings → Appearance** (select the theme), or via the
CLI:

```bash
bb theme set meridian-streaks
bb theme show   # verify: Active = Custom theme 'meridian-streaks'
```

To revert: `bb theme reset`.

## Notes

- The `@import` for web fonts must be the first statement in each `theme.css`.
- Light values live under `:root, .light`; dark-mode overrides under `.dark`.
- Neutral surfaces/borders derive automatically from the two anchors
  (`--canvas`, `--ink`), so each theme mainly sets anchors + accent + text tiers
  + semantic colors.
