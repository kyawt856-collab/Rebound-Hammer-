# GI Technology Group – Manual Rebound Hammer App (English)

## Package contents
- `index.html` – responsive English application
- `manifest.webmanifest` – PWA metadata
- `sw.js` – offline app-shell cache
- `supabase-schema.sql` – authenticated Supabase table and Row Level Security policies

## Deploy and install
1. Deploy the complete folder to an HTTPS static host (GitHub Pages, Netlify, or another HTTPS host).
2. Open the HTTPS URL once while online so the app shell is cached.
3. Android Chrome: browser menu > Install app / Add to Home screen.
4. iPhone Safari: Share > Add to Home Screen.
5. Reopen the installed app. Test recording and local records work offline.

## Configure Supabase
1. Create a Supabase project.
2. In Supabase Dashboard > SQL Editor, run `supabase-schema.sql`.
3. In Project Settings > API, copy the Project URL and the publishable key (or legacy anon key).
4. In the app > Settings, paste both values and save.
5. Create an account or sign in under Account.
6. Use Sync pending records now while online.

Do not use the `service_role` / secret key in the client app. The app uses Supabase Auth and authenticated Row Level Security. Each account can access only its own records.

## Important setup note
If email confirmation is enabled in Supabase Auth, users must confirm their email before signing in. Configure the Supabase Auth email/redirect settings for your deployed application URL.

## Engineering limitations
The calculator records rebound readings and calculates the arithmetic mean of entered readings only. It does not calculate MPa or apply angle/surface/carbonation correction factors. For ASTM C805/C805M and BS EN 12504-2, rebound number is not a universal direct compressive-strength conversion. Any strength correlation, corrections, acceptance criteria, and report template must be validated against the exact hammer, current governing standard, and project-specific calibration/core data.

## Prototype limitations
- Sync is currently user-triggered, not automatic background sync.
- Cloud records upload to Supabase; this first version does not yet download records to a second device.
- No PDF report, team roles, or admin dashboard yet.
- Local browser storage is not encrypted by this prototype. Use device security and avoid storing sensitive client information until a security review is completed.
