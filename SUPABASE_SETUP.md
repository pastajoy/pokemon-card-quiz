# Online leaderboard setup

The Challenge Mode leaderboard uses Supabase's REST API. It is optional; the
game works without it. Scores are submitted by the browser without sign-in, so
players can manipulate scores. Do not use this setup for prizes or trusted
rankings.

1. In the Supabase SQL Editor, run the contents of `supabase-setup.sql`.
2. Also run `visitor-counter.sql` to create the shared visit counter shown on
   the home screen.
3. The project's URL and **publishable** key are already configured in
   `SB_URL` and `SB_KEY` near the top of the `<script>` in `index.html`.
   These client values are public by design. Never use a `secret` or
   `service_role` key in the game.
4. If you rotate the publishable key or use another project, update those two
   constants and commit `index.html` to `main`.

The table is public-readable and accepts name/score submissions from anyone.
Row Level Security and column grants prevent writing the generated ID or
timestamp, but they cannot prove that a submitted score was earned fairly.
The home-screen leaderboard button only reads the top scores; finishing a
Challenge Mode run submits that run's score before refreshing the list.
The home-screen visit counter counts browser tab sessions, not unique people:
the same person can count more than once in separate sessions or devices.
Because it is a public counter, automated requests can inflate the total.
