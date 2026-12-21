# JPT Inventory

Mobile-first equipment accountability for JPT Productions. No build step; no inventory data in this public repository.

## Deploy (free)
In GitHub repository **Settings → Pages**, choose **Deploy from a branch**, **main**, **/(root)**, then Save. Wait for the deployment to finish.
Open the resulting HTTPS site on your iPhone (Safari → Share → Add to Home Screen). First visit online so the service worker can cache the app and the pinned scanning/code dependencies.

## Workflow
1. Equipment → Add: enter name, category, and quantity; each asset receives a unique JPT identifier.
2. Select equipment → Labels: choose QR or Code 128 and print. Test sample labels before committing to a label size or printer. Print dialog uses 57 × 40 mm labels; print to PDF or AirPrint when supported.
3. Events → New: enter the name and date.
4. Scan → Load-out: use the rear camera, Bluetooth HID scanner paired as a keyboard (Enter suffix), or manual code entry. Select the event first.
5. Scan → Return: select good/damaged and enter a note before scanning. Outstanding gear remains on the event manifest; close an event or reopen to record late returns.
6. Export event CSV or a full JSON backup.

Local data is browser-specific. Do not clear Safari website data without exporting a backup. No cloud data is sent in local mode.

## Optional free Supabase cloud database
1. Create a project on Supabase's free plan; choose a region, keep the database password private.
2. In SQL Editor run the contents of `supabase.sql` once.
3. Under Authentication → Users, create your user with an email and strong password (confirm the user). Disable public sign-ups if you do not need them.
4. Under Project Settings / API Keys copy the **project URL** and **publishable or anon key**. Never use secret/service-role keys. Nothing secret should go into GitHub.
5. In JPT Inventory → Settings enter those values and the email/password. The app uses Supabase Auth and row-level security: each authenticated user owns only their own workspace. Local and cloud workspaces are separate; use Export JSON then Import JSON if migrating.
6. Offline edits queue locally, synchronize when reconnected, and use revision-based optimistic concurrency. If another device changed the same workspace, sync stops rather than silently overwriting. Export a local backup before choosing to reload the cloud copy.

This version supports a single-owner workspace across devices; separate crew accounts do not share the same inventory yet. Do not share account passwords. Cloud setup and actual iPhone/scanner/printing compatibility require testing on your devices. Local storage is not encrypted by this application; protect your phone. CDN dependencies are pinned and cached best-effort, and may need one successful online load. Barcode printing defaults to standard sheet layout.

## Source
- index.html: responsive app, scan flows, label printing, local storage and Supabase integration
- sw.js / manifest.webmanifest / icon.svg: offline app shell and installation
- supabase.sql: secure owner-scoped table policies

No paid subscription required for local mode; provider free-tier conditions apply to cloud hosting.
