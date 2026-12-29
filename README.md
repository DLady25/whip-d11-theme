# D11 Theme for WHIP

> **Installing?** Follow [INSTALL.md](INSTALL.md) (English and Português): the whole D11 set, step by step, with the
> patch order, server.cfg and what to check in the console. d11_theme 1.3.0 is made for whip_core **1.6.4**.

The look we run on District 11 (D11), as a [WHIP](https://github.com/WHIPFX/whip_core) theme: dark opaque cards, no
glass, italic Quantico titles, pill chips and buttons, blue only as a detail. It redeclares whip_core's tokens
(`html/css/base.css`, the theme contract in whip_core's `docs/nui-theming.md`) and adds one layer per screen, each
scoped to its WHIP panel. Nothing in whip_core changes, so it survives updates: a renamed class only brings that one
detail back to WHIP's base look.

| Layer | What it dresses |
| --- | --- |
| `theme.css` | The tokens: surfaces, borders, radii, text, colours, slots, fonts. Everything WHIP draws picks them up. |
| `css/menus.css` | Titles, dialogs, text on screen and progress bar, objectives, pause menu, character select, death screen, radial menu. |
| `css/inventory.css` | WHIP's own inventory, tooltip and right-click menu, and the quick-access bar. |
| `css/notify.css` | The top-right notifications (whip_core 1.6's cards: WHIP's disc stays as the clock, the card goes dark with a side edge in the type's colour). |
| `css/creator.css` | The character editor: a column of cards on the left, the chosen piece on a card on the right, 3-per-row photo grid. |

**With [d11_hud](https://github.com/DLady25/whip-d11-hud)** (1.1.0 or newer) there is nothing to edit: the theme takes
d11_hud's layer into its own `css/d11_hud.css` while d11_hud runs (round minimap, rev dial and
status gauges hidden, voice as a circle) and empties it when d11_hud stops. Without d11_hud the theme works on its own.

> Replaces `whip_theme_d12` from the old D11 Starter Kit. Remove that one (and its `whip_d12_hud`) before installing.

## Installation

Put `d11_theme` in your `resources` folder and add, after the `ensure whip_*` lines and **before** `ensure d11_hud`:

```cfg
ensure d11_theme
ensure d11_hud      # optional
```

It sets itself as WHIP's active theme when it starts (`SetActiveTheme`) and stopping it brings WHIP's look back. Only
one theme can be active: if another resource already holds it, the console says which. To use whip_core's
`Config.Theme = 'd11_theme'` instead, add `set d11_theme_runtime 0` to server.cfg.

The server console says `[d11_theme] on` when it is applied.

## Options

- **Keep WHIP's health gauges with d11_hud:** `Status = false` in d11_hud's `config.lua`; its layer then leaves them.
- **The quick-access bar's label** is CSS text: `--d11-hotbar-title` and `--d11-hotbar-keys` at the top of `theme.css`
  (English by default; the Portuguese is in the comment next to them).
- **Colours**: the tokens in `theme.css`. `--ui-accent` is the blue.
- **Use WHIP's classic HUD skin** with d11_hud (`/whip` → Config → HUD skin): the black skin draws its minimap frame in
  the game itself.

## Requirements

- whip_core 1.6 or newer (made for 1.6.4). On older whip_core use d11_theme 1.1.0: whip_core 1.6 rebuilt the
  top-right notifications and `css/notify.css` follows the new ones.
- Optional: d11_hud (its HUD layer), d11_inventory (our inventory renderer; this theme dresses WHIP's own inventory).

## Changelog

- **1.3.0**: for whip_core 1.6.4. A ticked box keeps its dark tick: 1.6.4 draws the tick as a background
  picture (`--ui-tick`) stroked white instead of with borders, and on the D11 look the box itself is light, so the
  white tick was invisible. Nothing else in 1.6.4 moved under this theme.
- **1.2.0**: for whip_core 1.6.3. The top-right notifications follow WHIP's new cards (the 1.1.0 layer pushed them
  to the right and squashed their disc); the theme is sent again once it has started on a player's game, so the
  welcome and loading screens get it too, not only after the character loads.
- **1.1.0**: d11_hud's layer with no manual step.
- **1.0.1**: loads without d11_hud.

## License

MIT (see `LICENSE`).

## Credits

- Fonts in `fonts/`: Quantico (Andrea Herstowski) and Geist (Vercel), both under the SIL Open Font License.
- Built on WHIP by Whippy and the WHIP contributors.
