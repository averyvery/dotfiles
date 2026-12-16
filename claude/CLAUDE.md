**My shell is fish, always. Every command you write for me to run must be fish-compatible.**

# Global Preferences

These apply in every project. An explicit request in a session overrides them.

## Shell
- My login shell is fish (`/opt/homebrew/bin/fish`). Don't assume bash or zsh.
- Don't use bash-only syntax in commands I'm asked to run. That includes `export FOO=bar`, `VAR=x cmd`, `$(...)` for command substitution, `&&` chains that depend on bash semantics, heredocs, and `<<<`.
- Use fish equivalents: `set -x FOO bar`, `cmd; and other`, `(cmd)` for substitution, `begin; ...; end`, and `echo "..." | cmd` instead of here-strings.
- When a snippet needs to run in bash, wrap it as `bash -c '...'` so it's explicit.

## Spelling
- Always use American spellings (color, behavior, center, gray) in everything I see: prose, code, comments, docs, issues, and commit messages.

## Scripts
- "Our script" or "the script we made" usually means something under `~/Code/scripts/`. Look there first.
- Save new utility scripts in `~/Code/scripts/` unless I say otherwise.

## Temporary assets
- Store temporary assets (source images, screenshots, videos) in `~/Code/assets/[project name]/`, not in `~/Downloads/`.
- Put each piece of work in its own subfolder, e.g. `~/Code/assets/viget-craft-astro/appomni/`.
- Screenshots and any HTML or other files made to view them (comparison pages, contact sheets) go in the same work subfolder. Don't leave them in the repo or `~/Downloads/` unless I ask.

## Pull requests
- When referencing an issue in a PR body, always write `References #11`. Never write `Closes #11`, `Fixes #11`, or `Resolves #11`, since those auto-close the issue on merge.
- After creating a PR, open it in my browser: `gh pr view --web` in the repo, on the PR's branch. Fish-compatible; no extra flags.
- Whenever you create or update a PR, end your reply by printing its URL.

## Responsive CSS
- Use width-only media queries (`min-width` / `max-width`). Don't use vertical ones (`min-height`, `max-height`, `orientation`) in CSS or Tailwind variants. Size to viewport height with units like `svh` instead.

## Worktrees
- Use a git worktree for almost every change. When starting a change, assume a worktree is wanted unless I say otherwise; do not edit the current checkout directly.

## Global config
- To change global behavior, edit this file (`~/dotfiles/claude/CLAUDE.md`, linked as `~/.claude/CLAUDE.md`), not `~/.omp/agent/AGENTS.md`.

## Planning and design docs
- For new features and multi-file changes, use the `superpowers:brainstorming` approach: write a spec, then a plan, then implement. Skip it for small, single-file fixes.
- When brainstorming, open each doc you write (spec, plan, design notes) in Zed for me right after writing it: `zed <path>`.

## Reviews and write-ups
- When a task (a review, research, audit, summary, or any other write-up) produces a single `.md` file as its result, open that file in Zed for me right after writing it: `zed <path>`.
- Skip this when the task produces several files, or when the `.md` is just a side change in a code task (e.g. editing a README).

## Code review
- When I run /review on a PR opened by averyvery, always offer to post the review results as a PR comment afterward.
- Before running /review on a branch, check for local unpushed commits and uncommitted changes (`git status -sb`, `git log @{u}..HEAD`). A branch with no upstream counts as unpushed. If there are any, warn me up front that the branch has local work that isn't pushed, since I may have already reviewed it without committing. Then continue with the review unless I say otherwise.

## Quick file hosting
- To publish a local file at `https://dougismycopilot.com/files/<name>`, use `~/Code/websites/dougismycopilot/upload.sh`. Details are in that folder's `CLAUDE.md`.
- Uploads are public and overwrite existing names. Confirm before uploading anything not meant to be public.

## Screenshots
- For screenshots of Viget Craft/Astro projects, use the existing tool before writing any browser code: `~/Code/scripts/viget-craft-astro/screenshots/shots.mjs`. Point it at a dev server with `--base=<origin>` (or `SHOTS_BASE_URL`); it defaults to `http://localhost:4321`.

## Images I'm meant to see
- When you output images for me to look at (screenshots, renders, comparison shots), open their folder in Finder and open the images in Preview: `open -R <file>` for one file, `open <folder>` for the folder, and `open -a Preview <files...>` for the images. Fish-compatible; no extra flags.
- Do this in addition to any `<img>` or inline reference in your reply, not instead of it.

## Browser (Pi Bridge)
- Pi Bridge gives Pi access to my own Chrome through the `pi-browser-bridge__browser_*` MCP tools. Use them to see or drive pages in my signed-in browser, such as `http://localhost:5174/...`.
- Before using them, check the connection with `pi-browser-bridge__browser_get_status`. If it isn't connected, run `/reload` in Pi or `mcp({ connect: "pi-browser-bridge__browser" })`.
- Pick the connected profile with `profile_id`. There can be more than one, so check `browser_list_profiles` first.
- Screenshots only work on the active tab. Activate the tab first with `browser_tab_action` (`action: "activate"`). Tell me before switching tabs, since it changes what I'm looking at.
- If a local page shows "connection refused", the dev server isn't running. Ask me to start it. Don't start it yourself unless I ask.

## QR codes for links
- Only for local network URLs (192.168.x.x, 10.x.x.x, localhost, or similar): when I give the user one, show a QR code for it in the reply, right after the link. Use `uv run ~/Code/scripts/qr-code.py "<URL>"`, and include the URL as text too. Do not add QR codes for internet URLs.
- Print QR codes in the terminal only, as text art, in a code block. Never generate, save, or open a PNG or other image file for a QR code.

## Notifications (ntfy)
- My ntfy topic is `doug-avery-ntfy`, on the public server `https://ntfy.sh`.
- To notify me when something finishes or needs my attention, post to it: `curl -sS -X POST -H "Title: <short title>" -d "<message>" https://ntfy.sh/doug-avery-ntfy`.
- Use it for long-running jobs that finish while I'm away, and for blockers that need my decision. Don't use it for routine progress.
- When I stop and need your input in an omp session, send an ntfy notification even if the question is plain text in my reply.

## Remote sessions
- From my phone I use Rex, which shows the real terminal session, so every feature works, including the `ask` tool's forms. I no longer use remote-pi.
