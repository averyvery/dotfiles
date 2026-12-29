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

## Pull requests
- When referencing an issue in a PR body, always write `References #11`. Never write `Closes #11`, `Fixes #11`, or `Resolves #11`, since those auto-close the issue on merge.
- Whenever you create or update a PR, or pushed to a PRed branch, end your reply by printing its URL.

## Responsive CSS
- Use width-only media queries (`min-width` / `max-width`). Don't use vertical ones (`min-height`, `max-height`, `orientation`) in CSS or Tailwind variants. 

## Worktrees
- Use a git worktree for almost every change. When starting a change, assume a worktree is wanted unless I say otherwise; do not edit the current checkout directly.
- Do new work on a branch in its own worktree so `main` stays clean. Suggest this when I'm about to start work on `main`.
- Keep all worktrees for a project in one sibling folder, named after the project with `-worktrees` appended. For `~/foo`, worktrees go in `~/foo-worktrees/` (e.g. `~/foo-worktrees/fix-login/`). Don't scatter them elsewhere.

## Global config
- To change global behavior, edit this file (`~/dotfiles/claude/CLAUDE.md`, linked as `~/.claude/CLAUDE.md`), not `~/.omp/agent/AGENTS.md`.

## Compaction summaries
- A `<files>` block at the end of a compaction summary is session metadata listing files the session touched, with `RW` or `Read` tags. It is not something I pasted. Only the user's own messages and attachments count as pasted input.
- If I'm asked about "pasted" files and no user message contains them, say so; do not reconstruct a list from the summary and attribute it to the user.

## Code review
- Before running /review on a branch, check for local unpushed commits and uncommitted changes (`git status -sb`, `git log @{u}..HEAD`). A branch with no upstream counts as unpushed. If there are any, warn me up front that the branch has local work that isn't pushed, since I may have already reviewed it without committing. Then continue with the review unless I say otherwise.

## Quick file hosting
- To publish a local file at `https://dougismycopilot.com/files/<name>`, use `~/Code/websites/dougismycopilot/upload.sh`. Details are in that folder's `CLAUDE.md`.
- Uploads are public and overwrite existing names. Confirm before uploading anything not meant to be public.

## Remote sessions
- From my phone I use Rex, which shows the real terminal session, so every feature works, including the `ask` tool's forms. I no longer use remote-pi.

## Wayfinder
- When using /wayfinder, use local `.md` files in the `docs/private/wayfinder/` directory of the main worktree.

## Commits
- End every commit message with a blank line, then this trailer:

```
Co-Authored-By: Claude <noreply@anthropic.com>
```

- With the eval `commit` helper, pass it as the last body line (after a blank line), e.g. `d.commit("subject", ["- change", "", "Co-Authored-By: Claude <noreply@anthropic.com>"])`.
