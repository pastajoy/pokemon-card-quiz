# Online leaderboard setup

The Challenge Mode leaderboard uses Supabase's REST API. It is optional; the
game works without it. Scores are submitted by the browser without sign-in, so
players can manipulate scores. Do not use this setup for prizes or trusted
rankings.

1. Create a Supabase project.
2. In the SQL Editor, run the contents of `supabase-setup.sql`.
3. Copy the Project URL and the project's **publishable** key (or legacy `anon`
   key). Never use a `secret` or `service_role` key in the game.
4. Put the URL in `SB_URL` and the publishable key in `SB_KEY` near the top of
   the `<script>` in `index.html`. Keep the URL without a trailing slash.
5. Commit the updated `index.html` to `main`. GitHub Pages will deploy it.

The table is public-readable and accepts name/score submissions from anyone.
Row Level Security and column grants prevent writing the generated ID or
timestamp, but they cannot prove that a submitted score was earned fairly.
