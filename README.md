# Fitness Tracker

A dark-themed, single-file fitness and nutrition tracker that runs in the browser.
No build step, no account, and no server: everything you log is saved in your
browser's local storage on your own device.

## Features

- **Today dashboard** — calories remaining (goal − food + exercise) and protein / carbs / fat progress bars
- **Food diary** — breakfast, lunch, dinner and snacks, with a searchable built-in list of Indian and general foods
- **Quick add** — log any food by name and calories
- **Barcode lookup** — type the number under a packaged food's barcode; nutrition comes from [Open Food Facts](https://world.openfoodfacts.org) and is scaled to the grams you ate
- **Water tracking** — one-tap 250 ml glasses
- **Exercise logging** — running, cycling, weight training and walking, estimated by minutes
- **Weight log** — daily weigh-ins with recent history
- **Editable goals** — calories, protein, carbs, fat, water and target weight

## Run it

Open `index.html` in any modern browser, or serve the folder:

```bash
python3 -m http.server 8000
# then visit http://localhost:8000
```

Barcode lookup needs an internet connection; everything else works offline.

## Privacy

Your entries never leave your device — they are stored only in `localStorage`.
Clearing your browser's site data will delete them, so export or back up
anything you want to keep.

## Notes and roadmap

- Food values are approximate per-serving estimates; check labels for packaged food.
- Meal-photo recognition is not included in this standalone version, since it
  needs an AI vision service. It is the main item on the roadmap, along with
  live camera barcode scanning, weekly charts, and data export/import.

## License

Personal project — all rights reserved unless a license file is added.
