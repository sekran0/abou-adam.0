ABOU ADAM — Admin Panel setup

FILES
- index.html: existing homepage, unchanged
- catalog.html: existing catalogue plus live loading of admin-added projects
- admin.html: private login and project manager
- supabase-config.js: project URL + publishable key only
- supabase-setup.sql: database, RLS and Storage setup
- vercel.json: /admin -> /admin.html

SETUP (one time)
1. In Supabase, open SQL Editor, create a new query, paste all of supabase-setup.sql and run it.
2. In Supabase > Authentication > Users, choose Add user and create the administrator email/password.
3. In Authentication > Providers > Email, disable public sign-ups (or ensure new user registration is disabled). Only create trusted admin users yourself.
4. Upload all files in this package to the root of the same Vercel project, replacing index.html and catalog.html. Keep all files together in the root.
5. Deploy/redeploy the project.
6. Open https://YOUR-DOMAIN/admin and sign in using the admin email/password you created.

SECURITY
- supabase-config.js contains only the publishable key, intended for browser use.
- NEVER put a Supabase secret/service_role key in frontend files, GitHub, or Vercel public environment variables.
- The secret key previously shared in chat should be rotated/revoked in Supabase.
- RLS policies require authentication for writes; public visitors can only read published project records and images.
- Keep sign-ups disabled and do not create accounts for ordinary visitors.

USAGE
- Add a project, select its category, enter its details and choose an image.
- Save. It will appear in the public catalogue after the catalogue is refreshed.
- Editing a project without selecting a new image keeps its existing image.
