# Wallet & Cards UI — Design spec

Status: **approved** (2026-12-10)

## Target user
Recruiters and hiring managers in Karachi and the Gulf who open the repo or the web demo
for about 60 seconds. The in-app "persona" is a salaried professional in Pakistan / UAE
who holds PKR, AED and USD cards and sends money to friends and family.

## Mood (3 adjectives)
**Nocturnal, precise, electric.** Calm near-black surfaces, with one acid-lime accent
used only where the eye should go next.

## References (match closely)
| Source | What we take from it |
|---|---|
| Mehedi Hasan Shuvo, *Dark Fintech Wallet App* | Overall style: colours, card visual, home layout, quick-action row, quick-send avatars, Choose Wallet, Send Money, Payment Sent, bar-style statistic |
| Hamza Naeem, *Lume Dark Crypto Wallet* | Area chart with 1D / 1W / 1M / 1Y segmented filter, tap tooltip with dot, per-row sparklines |
| Kris Anfalova, *Crypto Wallet Dark UI* | Floating pill bottom nav with highlighted centre button, big balance with dimmed decimals, From / To exchange layout with swap button |

Changed on purpose: no waving-hand emoji in the greeting (we have a no-emoji rule), and
no coins. Assets are cards and currencies (PKR, AED, USD).

## Palette

### Dark (default, matches the references)
| Token | Hex | Use |
|---|---|---|
| `bg` | `#0A0A0A` | Scaffold |
| `surface` | `#141414` | Tiles, sections |
| `surfaceRaised` | `#1C1C1C` | Inputs, chips, nav pill |
| `stroke` | `#262626` | 1 px hairline borders (the refs use borders, not shadows) |
| `textPrimary` | `#F5F5F2` | Headings, amounts |
| `textSecondary` | `#8C8C88` | Labels, dates |
| `textTertiary` | `#5A5A57` | Dimmed decimals, placeholders |
| `accent` | `#C8F135` | Primary CTA, active nav, selected chip, highlighted bar |
| `onAccent` | `#0A0A0A` | Text and icons on lime |
| `cardGlow` | `#4A5A12` | Olive radial glow, bottom-right of the card |
| `positive` | `#8BE38B` | Income, +% |
| `negative` | `#FF6B5E` | Expense, −% |

### Light (required by project rules, derived from the dark palette)
| Token | Hex |
|---|---|
| `bg` | `#F3F4EE` |
| `surface` | `#FFFFFF` |
| `surfaceRaised` | `#ECEEE5` |
| `stroke` | `#DCDFD3` |
| `textPrimary` | `#0E0E0C` |
| `textSecondary` | `#5F625A` |
| `accent` (fills) | `#C8F135`, still with dark text |
| `accentText` (lime as text on white) | `#5B7300`, for contrast |

Payment cards stay dark in light mode, the same way a physical card does not change colour.

## Typography
- **Plus Jakarta Sans** (google_fonts): headings, balances, buttons. Geometric and
  slightly wide, close to the references.
- **Inter** (google_fonts): body, labels, transaction rows. Uses `FontFeature.tabularFigures()`
  on every amount so digits don't jump during count-up animations.
- **IBM Plex Sans Arabic**: all Arabic text.

| Style | Size / weight |
|---|---|
| displayBalance | 40 / 600 (decimals at 40 in `textTertiary`) |
| titleLarge | 22 / 600 |
| titleMedium | 17 / 600 |
| body | 15 / 400 |
| label | 13 / 500 |
| caption | 12 / 400 |

## Spacing scale (4-pt)
`4, 8, 12, 16, 20, 24, 32, 40, 48`. Screen padding is 20 on phones and 32 on tablet and desktop.

## Radius
| Element | Radius |
|---|---|
| Chips, small buttons | 999 (pill) |
| Inputs, list tiles | 16 |
| Sections, payment card | 24 |
| Floating nav | 999 |

## Elevation
No Material shadows. Depth comes from surface steps (`bg` → `surface` → `surfaceRaised`)
plus 1 px `stroke` borders, as in the references. The only glow is the olive radial glow on cards.

## Icon style
**Lucide** outline icons, 1.5 px stroke, 20–22 px, inside 44 px circular outlined
buttons (as in Mehedi's Send / Request / Payment / More row). No emoji, no filled Material icons.

## Payment card visual
- 1.586 : 1 aspect ratio (ISO card), so it scales with width and never uses a fixed height.
- Near-black base, subtle diagonal noise, olive radial glow from the bottom-right.
- Network wordmark (VISA / Mastercard drawn as text and shapes, no logos), contactless icon,
  masked number with an eye toggle, holder name, expiry.
- One colour variant per currency: PKR olive, AED teal-green, USD graphite.

## Motion (purposeful only)
| Interaction | Animation |
|---|---|
| Tap a card in the stack | 3D flip to the back (CVV, billing) using `Transform` + `Matrix4.rotationY`, 450 ms easeInOutCubic |
| Card stack | Cards fan out on drag; tapping a back card brings it to the front (`AnimatedPositioned`) |
| Card → Send flow | `Hero` from the card to the Choose Wallet tile |
| Balance | Count-up on first load; decimals stay dimmed |
| Chart filter change | Chart morphs between datasets (fl_chart implicit animation) |
| Statistic bars | Bars grow in, staggered; the selected bar turns lime |
| Payment Sent | Badge scales in with an overshoot, then the check draws on; light haptic |
| Exchange swap button | 180° rotation, From and To swap with a cross-fade |
| Loading | Skeleton shimmer shaped like the real layout (simulated 600 ms mock delay) |

## Layout and breakpoints
- **Mobile < 600**: single column with the floating pill nav (Kris style), centre button = Send.
- **Tablet 600–1024**: navigation rail on the left; home in two columns (card + actions | transactions).
- **Desktop > 1024**: slim sidebar, content max-width 1200, three zones on home
  (card + quick send | chart | transactions).
- Smallest target is 320 dp wide: the quick-action row wraps, the card scales by aspect ratio.
