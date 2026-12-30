# zsh plugin

Tab completion for `volktermctl`, a status on the session's row when a long command finishes, and short commands that drive volkterm from the prompt.

## What it does

- **Completion.** Tab completes every `volktermctl` subcommand and flag, in any terminal.
- **Finished-command status.** A command that runs longer than 10 seconds turns the session's row active; when it ends the row turns completed, or blocked on a non-zero exit, and clears once you visit the session. If you are not typing in that session, a notification says which command finished and how long it took. Nothing to prefix: every command line gets it.
- **Commands**, each a thin wrapper over `volktermctl`:

| command | does |
|---|---|
| `volk-edit FILE[:LINE]` | opens the file in the editor popup, at the line |
| `volk-preview FILE` | opens it in the preview panel: Markdown rendered, code with a diff against the last commit |
| `volk-note TEXT` | sticks a note on this tile; with no text, lists this tile's notes |
| `volk-confirm TITLE [MESSAGE]` | a Yes/No dialog on this session; succeeds on Yes only |
| `… \| volk-toagent NAME` | puts the piped text into session NAME's prompt as a `>` quote, sending nothing |
| `volk-jump [QUERY]` | picks a session of this window with fzf and selects it |
| `volk-right [CMD]`, `volk-below [CMD]` | opens a tile beside or below this one in the same folder, running CMD if given |

Set `VOLKTERM_SHORT_NAMES=1` before sourcing for the short names `e`, `pv`, `note`, `confirm`, `toagent`, `vs`, `right` and `below`.

## Requirements

- volkterm 1.5.22 or later, which shipped sticky notes (`note add`).
- zsh.
- `jq` for `volk-toagent` and `volk-jump`; macOS 15 ships one.
- `fzf` for `volk-jump`.
- `volktermctl` on your `PATH`, or set `VOLKTERMCTL` to its full path.

## Setup

```sh
mkdir -p ~/.config/volkterm/zsh
cp volkterm.plugin.zsh ~/.config/volkterm/zsh/
```

Add to `~/.zshrc`, after oh-my-zsh or your own `compinit` if you have either:

```sh
VOLKTERM_SHORT_NAMES=1   # optional
source ~/.config/volkterm/zsh/volkterm.plugin.zsh
```

As an oh-my-zsh custom plugin instead: copy the file to `$ZSH_CUSTOM/plugins/volkterm/volkterm.plugin.zsh` and add `volkterm` to `plugins=(…)`.

Optional settings, set before sourcing:

- `VOLKTERM_LONG_SECONDS`: how long a command runs before it counts as long. Default 10.
- `VOLKTERM_LONG_IGNORE`: first words that never get a status, space-separated. The default lists agents and full-screen programs: `claude codex vim nvim vi less more man ssh top htop btop tmux fzf watch tail`.

## Usage

```sh
make test                                  # past 10 s the row turns active, then completed or blocked
volk-confirm "Deploy?" "to staging" && make deploy
git diff | volk-toagent review             # the diff waits in the review agent's prompt
volk-edit src/cart.js:42
volk-note "[ ] check the retry path"
volk-right npm run dev
```

## How it works

Completion comes from the CLI itself (`volktermctl --generate-completion-script zsh`), cached under `~/.cache/volkterm/completion` and regenerated when the binary is newer than the cache. oh-my-zsh runs `compinit` before it sources plugins, so the plugin also registers the function by hand when `compdef` already exists.

The status uses zsh's `preexec` and `precmd` hooks. `preexec` starts a background timer that marks the row active only once the command has run for `VOLKTERM_LONG_SECONDS`, so a quick `ls` never flickers the row; `precmd` stops the timer and, for a long command, posts the end state with `--auto-reset` and the pane's `$VOLKTERM_PANE_ID`, so a split pane reports for itself. Agents are on the ignore list because their own hooks report a more precise status.

Every call passes `--socket "$VOLKTERM_SOCKET"`: a second volkterm instance that could not take the socket advertises an unusable path there, so a call fails rather than landing in the other instance. A session name in `volk-toagent` resolves to this workspace's session first, then to the only session by that name in the window; two elsewhere is an error rather than a guess.

Outside volkterm (`$VOLKTERM_SESSION_ID` unset) only the completion loads.

## Limits

Nothing destructive: the plugin posts status and notifications for its own session, and `volk-toagent` types into another session's prompt without pressing Return.

- The status reflects the exit code, not progress. A command you stop with Ctrl-C reports blocked.
- Every command line forks one short-lived timer process.
- `volk-jump` and `volk-toagent` see the sessions of the window volkterm reports as frontmost.
- The short names can shadow your own aliases or functions with the same names, which is why they are opt-in.
