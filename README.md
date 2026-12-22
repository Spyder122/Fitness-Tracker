# Fitness Tracker

A dark-themed, single-file fitness and nutrition tracker that runs in the
browser, with optional MyFitnessPal-style accounts: sign up, log in, and your
diary syncs across devices. Each account's data is separate — friends can use
the same site without ever seeing each other's entries.

No build step. Accounts and sync are powered by
[Supabase](https://supabase.com) (free tier is plenty); the site itself stays
static and can be hosted free on GitHub Pages.

## Features

- **Accounts** — sign up, log in, log out, forgot-password reset email, and
  sessions that stay logged in (via Supabase Auth)
- **Per-user sync** — diary, water, exercise, weights and goals are saved to
  your account and follow you across phone and laptop
- **Guest mode** — with no Supabase configured (or logged out), everything
  still works and saves in the browser's local storage on that device
- **First-login setup** — new accounts are asked for calorie / protein /
  carbs / fat / water goals and an optional target weight
- **Today dashboard** — calories remaining (goal − food + exercise) and
  protein / carbs / fat progress bars
- **Food diary** — breakfast, lunch, dinner and snacks, with a searchable
  built-in list of Indian and general foods
- **Quick add** — log any food by name and calories
- **Barcode lookup** — type the number under a packaged food's barcode;
  nutrition comes from [Open Food Facts](https://world.openfoodfacts.org)
  and is scaled to the grams you ate
- **Water tracking** — one-tap 250 ml glasses
- **Exercise logging** — running, cycling, weight training and walking,
  estimated by minutes
- **Weight log** — daily weigh-ins with recent history
- **Editable goals** — calories, protein, carbs, fat, water and target weight

## Set up accounts (one time, ~5 minutes)

1. **Create a free Supabase project** at [supabase.com](https://supabase.com)
   (sign up → New project → pick a name and a database password, then wait
   for it to finish provisioning).
2. **Create the table and security rules:** in the Supabase dashboard open
   **SQL Editor → New query**, paste the whole contents of
   [`supabase-setup.sql`](supabase-setup.sql), and click **Run**. This creates
   a `tracker_state` table (one row per user, tracker data as JSONB) with
   Row Level Security policies so each user can only read/write their own row.
3. **Copy your keys into the app:** in Supabase go to
   **Project Settings → API** and copy the **Project URL** and the
   **anon / public** key. Open `index.html`, find the clearly marked
   `SUPABASE CONFIG` block at the top of the script, and replace the two
   placeholders:
   ```js
   const SUPABASE_URL = "https://YOUR-PROJECT.supabase.co";
   const SUPABASE_ANON_KEY = "your-anon-public-key";
   ```
   The anon key is safe to publish in a public repo **only because Row Level
   Security protects the rows** — it identifies the project, it does not grant
   access to anyone's data. **Never** put the `service_role` key in the app;
   that one bypasses security rules.
4. **Enable email auth and redirect URLs:** in Supabase go to
   **Authentication → Providers** and make sure **Email** is enabled. Then in
   **Authentication → URL Configuration**, set the **Site URL** to your
   deployed site (e.g. `https://yourname.github.io/fitness-tracker/`) and add
   the same address under **Redirect URLs** — confirmation and
   password-reset emails link back there. (For local testing, also add
   `http://localhost:8000`.)
   - Optional: under **Authentication → Providers → Email**, you can turn
     "Confirm email" off if you want new accounts to work instantly without
     the confirmation email. Leaving it on is safer for a public site.
5. **Deploy** (below), open the site, and create your account. On first login
   you'll be asked for your daily goals; after that your diary syncs
   automatically (saves are debounced and retried when you're back online).

Until step 3 is done, the app shows a note that accounts need setup and runs
in guest mode exactly as before.

## Run it locally

Open `index.html` in any modern browser, or serve the folder:

```bash
python3 -m http.server 8000
# then visit http://localhost:8000
```

Barcode lookup, accounts and sync need an internet connection; guest-mode
logging works offline.

## Deploy on GitHub Pages (free)

1. Push this repo to GitHub (public repo for free Pages).
2. In the repo, go to **Settings → Pages**, choose the `main` branch as the
   source, and save.
3. Your site appears at `https://yourname.github.io/fitness-tracker/`.
   Use that exact URL in step 4 of the Supabase setup above.
4. A custom domain can be connected later in the same Pages settings.

## Privacy

- **Logged in:** your tracker state is stored in your own row in your
  Supabase project, readable/writable only by your account (Row Level
  Security). A local copy is also cached in your browser for offline use.
- **Guest mode:** entries never leave the device — they are stored only in
  `localStorage`. Clearing the browser's site data deletes them.
- Passwords are handled entirely by Supabase Auth; this app never sees or
  stores them beyond passing them to Supabase over HTTPS at login.

## Notes and roadmap

- Food values are approximate per-serving estimates; check labels for
  packaged food.
- Sync is whole-state, last-write-wins: if you edit on two devices at the
  exact same time while offline, the later save wins. Fine for personal use.
- Meal-photo recognition is not included in this standalone version, since it
  needs an AI vision service. It is the main item on the roadmap, along with
  live camera barcode scanning, weekly charts, and data export/import.

## License

Personal project — all rights reserved unless a license file is added.
