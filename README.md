# JPT Inventory

Mobile-first equipment accountability for JPT Productions. No build step; no inventory data in this public repository.

## Deploy (free)
In GitHub repository **Settings → Pages**, choose **Deploy from a branch**, **main**, **/(root)**, then Save. Wait for the deployment to finish.
Open the resulting HTTPS site on your iPhone (Safari → Share → Add to Home Screen). First visit online so the service worker can cache the app and the pinned scanning/code dependencies.

## Workflow
1. Equipment → Add: enter name, category, and quantity; each asset receives a unique JPT identifier.
2. Select equipment → Labels: print the universal 29 × 25 mm QR asset sticker on Brother DK-2211 29 mm continuous film. Register & print opens the system AirPrint dialog immediately. Connect an AirPrint-compatible label printer to the same Wi-Fi network. Verify custom label dimensions and cut length with a physical test; browser/printer drivers may not honor CSS paper sizes. No image import is required.
3. Events → New: enter the name and date.
4. Scan → Load-out: use the rear camera, Bluetooth HID scanner paired as a keyboard (Enter suffix), or manual code entry. Select the event first.
5. Scan → Return: select good/damaged and enter a note before scanning. Outstanding gear remains on the event manifest; close an event or reopen to record late returns.
6. Export event CSV or a full JSON backup.

Local data is browser-specific. Do not clear Safari website data without exporting a backup. No cloud data is sent in local mode.

## Shared team cloud setup (free tier)
1. Create a free Supabase project; keep its database password private.
2. SQL Editor: run `supabase.sql` once. It creates the shared workspace, membership policies and realtime publication.
3. Authentication → Users: create individual confirmed accounts for yourself and each crew member. Disable public sign-up. In SQL Editor, run the membership INSERT at the bottom of the SQL file with your real account emails. Do not share account passwords.
4. Copy the project URL and publishable/anon key from project settings. Never use a secret or service-role key.
5. In JPT Inventory Settings enter the URL, public key, and your own credentials. After signing in, copy the team setup link from Settings and send it to each authorized crew member. Each person opens it and signs in with their own account. The link contains only public configuration, not the password or authorization. Only assigned database members can access inventory. They can add the site to their iPhone home screen.
6. Team members see the same inventory and events, including who loaded and returned equipment. Online changes trigger realtime refresh with five-second polling fallback. Offline edits queue locally. Independent changes are merged by unique record ID; conflicting edits are not silently overwritten. Export local data before resolving any conflict.
7. To migrate local inventory, export JSON in local mode, sign into the team account, and import once. Import replaces the team inventory, so coordinate with crew. Export regular backups.

Cloud setup and real iPhone/scanner/printing compatibility require verification. Local storage is not encrypted by the application; protect your device. CDN dependencies are pinned and cached best-effort, and may need one successful online load. The universal 29 × 25 mm layout is intended for a single label per page.

## Source
- index.html: responsive app, scan flows, label printing, local storage and Supabase integration
- sw.js / manifest.webmanifest / icon.svg: offline app shell and installation
- supabase.sql: secure owner-scoped table policies

No paid subscription required for local mode; provider free-tier conditions apply to cloud hosting.
