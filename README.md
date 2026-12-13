# Wallet & Cards UI

A dark fintech wallet in Flutter: multi-currency cards (PKR, AED, USD), a
stacked card deck with a 3D flip, card controls and quick transfers. It runs
on phones, tablets and the web, in English and Arabic.

> Work in progress. Home, My Cards and Send money are finished; Statistics
> and Exchange are being built next.

## Screenshots

Screenshots will be added to `docs/screenshots/`.

| Home | My Cards | Card back | Arabic (RTL) |
|---|---|---|---|
| _coming soon_ | _coming soon_ | _coming soon_ | _coming soon_ |

## Features

- **Home:** greeting, primary card with show/hide number, check-balance bar,
  quick actions, quick send to contacts, recent transactions.
- **My Cards:** stacked card deck. Tap a card behind to bring it forward,
  swipe to switch, tap the front card to flip it in 3D and see the CVV.
- **Card controls:** freeze card, online payments and contactless switches
  with optimistic updates and rollback if saving fails.
- **Monthly limit:** spending bar that turns red near the limit.
- **Send money:** choose a card, pick a recipient, enter an amount (quick
  chips, live balance check), confirm in a sheet, then an animated receipt.
  Quick send avatars open the flow with the person already chosen.
- **Adaptive layout:** floating pill nav on phones, navigation rail on
  tablets, sidebar on desktop; two-column layouts on wide screens.
- **Light and dark mode**, **English and Arabic** with full right-to-left
  layout and an Arabic typeface.
- Designed loading skeletons, error states with retry, and empty states.
- Money stored as integer minor units, never as `double`.

## Tech stack

| | |
|---|---|
| Framework | Flutter 3.50, Dart 3.14 |
| State management | Riverpod 3 (`AsyncNotifier`, `select` for small rebuilds) |
| Navigation | go_router (`StatefulShellRoute` keeps each tab's state) |
| Storage | shared_preferences (theme and language) |
| Localisation | ARB files, `flutter gen-l10n` (en, ar) |
| UI | google_fonts (Plus Jakarta Sans, Inter, IBM Plex Sans Arabic), lucide_icons_flutter |
| Lints | very_good_analysis |

## Architecture

Feature-first folders. Each feature has `data` / `domain` / `presentation`;
shared code lives in `core`.

```
lib/
├── core/
│   ├── layout/        breakpoints (mobile < 600, tablet 600–1024, desktop > 1024)
│   ├── money/         Money value type (integer minor units)
│   ├── router/        go_router setup and route names
│   ├── theme/         colours (ThemeExtension), typography, spacing
│   └── widgets/       payment card, skeleton, state messages, ...
├── features/
│   ├── home/          home screen and its sections
│   ├── cards/         card deck, flip card, limit and controls sections
│   ├── send/          send money flow: draft controller, steps, receipt
│   ├── wallet/        domain models, repository interface, mock data, providers
│   ├── settings/      theme and language, saved with shared_preferences
│   └── shell/         adaptive navigation (pill nav, rail, sidebar)
└── l10n/              app_en.arb, app_ar.arb
```

The UI talks to a `WalletRepository` interface. The app ships with
`MockWalletRepository` (in-memory data with a short fake delay), so a real API
could be added without changing any widget.

## How to run

```bash
flutter pub get
flutter gen-l10n
flutter run            # or: flutter run -d chrome
```

Checks:

```bash
flutter analyze
flutter test
```

## Live demo

Play Store / web demo: _coming soon_.

## Design credits

The visual design is based on these Dribbble shots, adapted for
multi-currency cards (no crypto, no emoji):

- Mehedi Hasan Shuvo, *Dark Fintech Wallet App*: overall style, card
  visual, home layout, cards and statistics screens.
- Hamza Naeem, *Lume Dark Crypto Wallet*: chart with time filters.
- Kris Anfalova, *Crypto Wallet Dark UI*: floating pill navigation, balance
  with dimmed decimals, exchange layout.

The full design spec is in [docs/DESIGN.md](docs/DESIGN.md).

## What I learned

Highlights:

- Why money is stored as an `int` of minor units instead of a `double`.
- Optimistic updates with a safe rollback, and the race condition they can
  cause.
- Keeping rebuilds small with Riverpod `select` and Dart records.
- 3D card flip with `Matrix4` perspective, and keyed `AnimatedPositioned`
  to animate a reordered stack.
- Building one layout that works from a 320 dp phone to a desktop browser,
  in both left-to-right and right-to-left.
