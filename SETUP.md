# Monthly Progress Tracker v3.2 — Cloud Edition

This is the existing v3.2 tracker with five daily checks and the same editable activity structure, upgraded to synchronize through Supabase.

## What it does
- Email/password sign-up and sign-in.
- Same tracker data on PC and phone.
- Cloud storage for activities and monthly records.
- Keeps a local cache so the page can still display existing local data.
- On first login, existing local month data is imported when the cloud does not already contain that month.
- Five first activities remain daily checks; later activities are hours.

## Setup
1. Create a Supabase project.
2. In Supabase SQL Editor, run `schema.sql`.
3. In Supabase Authentication settings, keep Email provider enabled. Hosted Supabase projects require email confirmation by default unless you change that setting.
4. Open Project Settings / API and copy the project URL and the publishable key. Do NOT use a service_role/secret key in the browser.
5. Put those two values in `supabase_config.js`.
6. Upload `index.html` and `supabase_config.js` to a static host such as GitHub Pages.
7. Open the website, create an account, confirm the email if required, and sign in.
8. Open the same website on the phone and sign in with the same account.

## Important
The Supabase project URL and publishable key are intended for the browser. Database protection comes from Row Level Security in `schema.sql`; each authenticated user can access only rows whose `user_id` equals their own Auth user ID. Never expose a service_role/secret key in `supabase_config.js`.
