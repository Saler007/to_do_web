# Supabase setup

1. Create a Supabase project.
2. In the SQL Editor, run `schema.sql`.
3. In Authentication settings, enable the Email provider. Set the Site URL to the deployed site and URLs to the redirect allow list.add the local and deployed app 
4. Copy the project URL and its **publishable** key into `supabase-config.js`.
5. Deploy the site. Open it, enter your email, and follow the sign-in link.

The browser uses the publishable key with Supabase Auth. Do not put a `service_role` or secret key in this app. Row-level security restricts `todo_data` rows to their owner.

On the first sign-in, the app merges the current browser's local tasks and lists into that account's data. Existing cloud task IDs take precedence if an ID exists in both places. The original localStorage data is retained.
