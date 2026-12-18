Archer Word Lab v3.0 Cloud Beta — deployment/test instructions

IMPORTANT: This is a separate test version, not a replacement for the existing offline app.
1. Create a NEW GitHub repository (for example archer-word-lab-beta). Do not upload to the existing offline repo.
2. Upload index.html, sw.js, manifest.json and the two icons to the new repository and enable GitHub Pages for the main branch/root. Open the new URL, verify CLOUD TEST / v3.0 BETA. You may use it locally without cloud.
3. Create a NEW Supabase test project. In SQL Editor, run setup_supabase.sql. In Authentication > Users create one test family email/password account (confirmed). Disable public sign-ups if not needed. Use a dedicated test account, not the child's personal details.
4. Get Project URL and publishable key (legacy anon key also supported). NEVER use a secret/service_role key in the app or repo.
5. On each device: Parent settings > Open parent settings > Cloud sync. Enter the same project URL, public key, email and password. The password is not stored; device login tokens are retained locally. PIN remains local to each device.
6. Test with invented progress only: select a few words on A, return Home, wait for Synced; open B, go Home or Sync now, verify data. Disconnect internet on A, study, reconnect and return Home. Test a simultaneous conflicting edit: the app must stop, show conflict in Cloud sync, allow export of both copies and explicit choice, never silently overwrite. Test on iPad Safari and Chinese mainland network if relevant.
7. Migration later: export old app progress JSON via old Parent settings > Export progress. Save backup separately. Back up beta test data if wanted. Connect beta to intended family test account, confirm synced, then import via beta Parent settings > Restore backup. Confirm replacement. The beta syncs that replacement with optimistic revision checks; the old version stays untouched.
8. Use one device/browser tab at a time for active learning at this beta stage. Real parent/child cloud roles, automatic merge of divergent history, and production cloud testing are not implemented. Sync is triggered on Home/progress/cloud, not during active quizzes; conflicting snapshots require explicit resolution. Network availability is not guaranteed. Keep backups.

The SQL is intended for a dedicated Supabase project and has per-account row level security. Only the public key should be used. No real cloud project was provisioned by the author; test setup is required. The offline vocabulary and audio are bundled.
