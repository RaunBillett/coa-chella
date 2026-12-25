# Putting Chelsea's Coachella on coa-chella.co.za (GitHub Pages + Supabase)

## Stage 1: Supabase (the database)
1. Sign in at supabase.com and click **New project**.
   - Name: `coa-chella`.
   - Set a database password and save it somewhere safe. The website doesn't use it.
   - Region: pick the closest one offered.
   - Click **Create new project** and wait a minute or two while it sets up.
2. In the left menu, open **SQL Editor** and click **New query**.
3. Open `supabase-setup.sql` from this folder in a text editor. Copy all of it, paste it into the query box and click **Run**. You should see "Success. No rows returned".
4. Turn on guest sign-in:
   - Go to **Authentication → Sign In / Providers** (on some accounts it's **Authentication → Settings**).
   - Switch on **Allow anonymous sign-ins** and click **Save**.
   - Guests never see this; it just lets each person edit their own RSVP and keeps spam bots out.

## Stage 2: Connect the site
1. Find your two values:
   - **Project URL:** in Supabase, go to **Project Settings → Data API** (or click **Connect** at the top of the dashboard). It looks like `https://abcdxyz.supabase.co`.
   - **Key:** go to **Project Settings → API Keys** and copy the **Publishable key** (starts `sb_publishable_`). If you only see "anon public", copy that instead.
2. Open `supabase-config.js` in a text editor and paste each value between the quote marks. Save.
   - Only ever use the publishable/anon key. It's meant to be public.
   - **Never** paste the "secret" or "service_role" key into the site.

## Stage 3: GitHub Pages (putting the site online)
1. On github.com, click **+ → New repository**.
   - Name: `coa-chella`.
   - Set it to **Public**. Free GitHub Pages needs a public repository; the site will be public anyway.
   - Click **Create repository**.
2. On the new repository's page, click **uploading an existing file**.
3. Open this folder, select **all the files inside it** (not the folder itself) and drag them onto the page. Click **Commit changes**.
4. Go to **Settings → Pages**.
   - Under "Build and deployment", set Source to **Deploy from a branch**.
   - Set Branch to **main** and the folder to **/ (root)**, then click **Save**.
5. Wait about a minute and refresh. GitHub shows your temporary address, e.g. `https://yourname.github.io/coa-chella/`.
   - Note: the CNAME file you uploaded may make GitHub go straight to the custom domain instead. That's fine, carry on to Stage 4.

## Stage 4: Connect coa-chella.co.za (GoDaddy)
1. Go to GoDaddy → **My Products** → coa-chella.co.za → **DNS**.
2. Delete any existing **A** record with Name `@`, including GoDaddy's "Parked" one. Then add four A records, each with Name `@`:
   - `185.199.108.153`
   - `185.199.109.153`
   - `185.199.110.153`
   - `185.199.111.153`
3. Set the CNAME record with Name `www` to point to **yourgithubusername.github.io**. Delete any other `www` record first.
4. In GitHub, go to **Settings → Pages → Custom domain**. Enter `coa-chella.co.za` and click **Save**.
5. Once the DNS check turns green (usually within an hour, sometimes up to 24), tick **Enforce HTTPS**.

## Stage 5: Test it
Open https://coa-chella.co.za. Send an RSVP, add a song and post a message. Each should appear within a few seconds.

## Day to day
- **RSVPs and dietary notes:** Supabase → **Table Editor**.
  - `rsvps` is the guest list.
  - `rsvp_private` holds the dietary notes.
- **Delete a song or message:** Table Editor → `tracks` or `messages` → tick the row → **Delete**.
- **Change the site:** in GitHub, open the file → pencil icon → edit → **Commit changes**. Or upload the replacement file. The site updates within a minute.
- **Paused project:** if Supabase emails you that the project was paused for inactivity, open the dashboard and click **Restore**. Until then, guests see the WhatsApp fallback buttons.
