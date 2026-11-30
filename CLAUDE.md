# claude-tmux

A tmux setup built only for running many Claude Code sessions side by side. It should feel like T3 Code: a list of projects, each with its own Claude threads, and fast jumping between them.

## Mental model
- **Project**: a directory on disk. It appears in the list once you start a thread in it, not before.
- **Thread**: one Claude Code conversation running inside a project. A project can have several.
- **Sidebar**: always visible on the left. Shows projects, their threads and each thread's status. Display-only: no clicking, no focusing it.
- **Switcher**: a fuzzy-search popup over all threads, and over directories when you start a thread in a new project.

## Behavior
- **Status**: every thread shows whether it's working, waiting for input, or done. Status comes from Claude Code itself, not from guessing at the screen.
- **Alerts**: the sidebar icon changes, and a desktop notification fires when a thread you're not looking at needs input or finishes.
- **Naming**: a thread is named automatically from its first prompt and can be renamed.
- **Persistence**: after a reboot or tmux crash, projects and threads come back and each thread resumes its previous Claude conversation.
- **Worktrees**: threads share the project's directory for now. Picking between the shared directory and a new git worktree per thread should be easy to add later, so keep room for it.
- **No shell**: only Claude threads live here. Shell work happens in another terminal.
- **Closing**: closing a thread ends its Claude session and removes it. When a project's last thread closes, the project disappears too.
- **Order**: projects are sorted by most recent activity, and threads within a project by most recent interaction. Interaction means sending a prompt, not just viewing a thread, so moving around doesn't reshuffle the list.

## Keys
| Key | Action |
|-----|--------|
| Shift+Left / Shift+Right | Previous / next thread, across all projects, in sidebar order |
| Ctrl+P | Fuzzy switcher |
| Ctrl+N | Jump to the next thread that needs attention |
| Ctrl+T | New thread (opens the directory picker) |
| Alt+N | New thread in the current project, no picker |
| Ctrl+W | Close the current thread |
| Ctrl+R | Rename the current thread |
| Ctrl+Q | Detach (threads keep running) |
| Alt+U | Run `cupr <branch>` in the current project, asking for the branch name |

Ctrl+P, Ctrl+N and Ctrl+R deliberately override Claude Code's own keys for prompt history and history search; Up/Down still work for history.

Both new-thread keys switch to the project's empty thread (no prompt sent yet) if one is already open, instead of opening another.

## Non-goals
- Not a general-purpose tmux config. No editor integration, no Neovim, no plugin zoo.
- Not tied to any other workflow, so keybindings can be bold and short. Don't keep tmux defaults just because they're defaults.

## Principles
- Simple over clever. Few moving parts, easy to read and change.
- Keyboard first. Every common action has a short, memorable key.
- Should work on a fresh machine with minimal dependencies.
- Isolated from the user's normal tmux: separate config and server, so the two never clash.

## Debugging
- `ct log` follows the debug log (`~/.local/state/claude-tmux/debug.log`): every command, hook event, status change and error.
- `ct debug on` / `ct debug off` adds a line-by-line trace of every call.
