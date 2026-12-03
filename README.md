# claude-tmux

tmux for running many Claude Code threads at once, grouped by project, with a status sidebar.

## Requires
tmux ≥ 3.3, fzf, jq, Claude Code. Optional: `notify-send` for desktop notifications.

## Use
```sh
ln -s "$PWD/bin/ct" ~/.local/bin/ct
ct            # start or attach
ct ~/code/x   # start or attach, and open a new thread in ~/code/x
```

| Key | Action |
|-----|--------|
| Shift+←/→ | Previous / next thread |
| Ctrl+P | Find a thread |
| Ctrl+N | Next thread that needs attention |
| Ctrl+T | New thread |
| Alt+N | New thread in current project (reuses an empty one) |
| Ctrl+W | Close thread |
| Ctrl+R | Rename thread |
| Ctrl+Q | Detach |
| Ctrl+U | `cupr <branch>` in the current project (branch name from a prompt) |
| Ctrl+Y | Shell popup in the current project (Esc closes it) |
| Ctrl+G | Git screen in the current project: status, `s` refresh, `a` stage file, `A` stage all, `c` commit, `o` checkout branch, `M` switch to main, `b` cubranch, `p` cupr, `m` g-push, `g` open on GitHub, Esc closes |
| Alt+S | Dev servers for the current project. If none are running: Angular (`bun run start` where `angular.json` is), ASP.NET (`dotnet run` where the web `.csproj` is) and Rider on the `.sln`. Then shows their output, split top/bottom: `n` cycles split → Angular only → .NET only, `r` restarts what's shown, `x` stops both, Esc closes. Starting one project's servers stops any other project's. To debug the backend, use Rider's Attach to Process |
| Ctrl+F | Command palette: any action above, plus `efupdate` and `efmigrate <name>` in the current project |

Sidebar icons: spinner working · `●` needs input · `✓` done, not yet seen · `·` idle · `×` Claude exited (Ctrl+W to close).
Project headers show the dev servers, `ng` (Angular) and `net` (ASP.NET): `⠋` building · `✓` running · `✗` build error · `off` stopped or crashed (Alt+S to see why). They stop when the project's last thread closes.

## Settings (env vars)
- `CT_ROOTS`: where Ctrl+T looks for directories (default `~/projects`).
- `CT_CLAUDE_ARGS`: extra args for every `claude`, e.g. `--model opus`.
- `CT_SIDEBAR_WIDTH`: default 30.

Runs on its own tmux server (`tmux -L claude`), separate from your normal tmux. Thread state lives in `~/.local/state/claude-tmux`. Status comes from Claude Code hooks, loaded only for these threads via `--settings claude-settings.json`; your own Claude settings are not touched.
