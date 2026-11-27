# christmas-wishlist

A vibe-coded Christmas wishlist where friends and family can browse, reserve, and buy gifts, with no login.

## The problem

A shared wishlist has two jobs that pull against each other:

- Guests need to see what's already taken, so nobody buys the same gift twice.
- The person the gifts are for shouldn't see what's been reserved, or the surprise is gone.

On top of that, the people using it are family. Asking an aunt or a grandmother to create an account is enough to make them not use it.

## How it works

- **Frontend:** a single `index.html` (plain HTML, CSS and JavaScript, no build step), hosted on GitHub Pages.
- **Backend:** a small Postgres database on [Supabase](https://supabase.com) that stores only which items are reserved.
- **No accounts.** Each browser gets a random token, saved locally. Reserving an item stores that token, so only the person who reserved a gift can undo it from the same device.
- **Privacy by design.** The table is locked with row level security. The public key can read a view that lists *which* items are taken, never the tokens. All writes go through two database functions, `reserve` and `unreserve`. See [`supabase/schema.sql`](supabase/schema.sql).
- **"I'm Anna" mode.** A switch in the footer hides all reservations on my own devices, with an optional peek.

## Setup

1. Create a Supabase project and run `supabase/schema.sql` in the SQL editor.
2. Put the project URL and the anon (publishable) key at the top of the script in `index.html`. The anon key is meant to be public; the rules in the database decide what it can do.
3. Turn on GitHub Pages: Settings > Pages > Deploy from branch > `main` / root.

## Editing the list

Items live in the `ITEMS` array in `index.html`: brand, name, size or colour, price, an optional old price (the discount badge is calculated from it), the store link, and an optional photo in `photos/`.

Built with Claude.
