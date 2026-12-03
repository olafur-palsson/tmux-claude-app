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
| Alt+S | Dev servers for the current project. If none are running: Angular (`bun run start` where `angular.json` is), ASP.NET (`dotnet watch` where the web `.csproj` is: hot reload on save, auto-restart when an edit can't be hot reloaded, or when hot reload gives up as it does with a debugger attached, or when `dotnet watch` crashes). Then shows their output, split top/bottom: `n` cycles split → Angular only → .NET only (remembered for next time), `r` restarts what's shown, `l` opens its log in Neovim, `x` stops both, Esc or Alt+S closes. Starting one project's servers stops any other project's |
| Alt+D | `ndbg` in the current project (Neovim + debugger attached to the running app), full screen (waits first if .NET is still starting). Alt+D inside hides it with Neovim still running, e.g. to restart .NET; Alt+D again brings it back. Quitting Neovim or stopping the dev servers ends it |
| Ctrl+F | Command palette: any action above, plus `efupdate` and `efmigrate <name>` in the current project |

Sidebar icons: spinner working · `●` needs input · `✓` done, not yet seen · `·` idle · `×` Claude exited (Ctrl+W to close).
Project headers show the dev servers, `ng` (Angular) and `net` (ASP.NET): `⠋` building · `✓` running · `✗` build error · `off` stopped or crashed (Alt+S to see why). They stop when the project's last thread closes. While `ndbg` (Alt+D) is attached, a line under the project shows `▸ debugger running` or `● debugger paused` (with a desktop notification if it pauses while hidden).

## Settings (env vars)
- `CT_ROOTS`: where Ctrl+T looks for directories (default `~/projects`).
- `CT_CLAUDE_ARGS`: extra args for every `claude`, e.g. `--model opus`.
- `CT_SIDEBAR_WIDTH`: default 30.

Runs on its own tmux server (`tmux -L claude`), separate from your normal tmux. Thread state lives in `~/.local/state/claude-tmux`. Status comes from Claude Code hooks, loaded only for these threads via `--settings claude-settings.json`; your own Claude settings are not touched.
