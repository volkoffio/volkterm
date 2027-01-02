<div align="center">

<img src="docs/screenshots/icon.png" width="96" alt="VolkTerm icon">

# VolkTerm

### Many coding agents, one screen

The terminal for Claude Code, Codex and other agents, on macOS, Windows and Linux.

**[Download](https://github.com/volkoffio/volkterm/releases/latest)** · **[Install](#install)** · **[Watch the tour (1:32)](https://youtu.be/zTVRAG1wM5c)** · **[Website](https://volkterm.volkoff.io)** · **[FAQ](docs/faq.md)**

</div>

| The problem | In VolkTerm |
|---|---|
| 🔎 **Which agent is waiting for me?** | Each one is marked working, waiting or done |
| 🪟 **Too many windows and tabs** | Agents side by side as tiles, grouped by project |
| ⏳ **The limit ran out halfway** | Continue the same conversation on another subscription ⭐ |
| 🔄 **A reboot closed everything** | Windows, tiles and agent conversations come back |
| 📱 **I am away from the computer** | Read and answer your agents from an Android phone |
| ✅ **I lose track of the tasks** | A board with a column for each stage ⭐, and sticky notes |
| 📝 **Specs and code are in another app** | File tree, editor and Markdown preview beside the agent |
| 🚀 **The same steps for every release** | A pipeline runs them and waits for your approval |
| 🎛 **Where is that setting?** | Tell the Assistant what you want in your own words |
| 🎨 **All terminals look alike** | A theme, color or live wallpaper for each project |

VolkTerm is free to use; ⭐ needs a [license](docs/faq.md#license). **[Install it](#install)**

[![VolkTerm in 46 seconds: a new workspace, Ask About Selection, tiles, the editor, stage boards, the strip layout, sticky notes, the file tree, the dashboard, a control-API dialog, subscriptions and their limits](docs/screenshots/demo.gif)](https://youtu.be/zTVRAG1wM5c)

## What's new

From the releases of December 2026 and January 2027; the full list is in the
[changelog](https://github.com/volkoffio/volkterm/releases/latest/download/CHANGELOG.md).

- **Remote Control on Android.** Your sessions as chats on the phone, paired by a QR code. [More](#remote-control)
- **Assistant.** Say what you want instead of looking for the button; your own Claude Code or Codex does it.
- **Apps and a catalog.** Small programs in tiles of their own: Board for Jira, Pomodoro, Local Models, Dictation and others.
  Write your own or ask an agent for one.
- **Pipelines.** Longer work in steps, with commands, agents and your approval before anything goes out. Send work back with a
  remark, and the agent does it again.
- **Agents come back after a restart** even when the network is late: VolkTerm keeps the conversation and tries again.
- **Dashboard.** The sessions you choose from every workspace, live on one screen.
- **Editor tiles.** Write letters, specs and code beside the terminals, and send the text to an agent.
- **Theme browser.** Every theme shown as a small terminal; put one on the app, a group, a workspace or a session.
- **Live wallpapers** behind translucent tiles, free for everyone.
- **Linux caught up with Windows**: browser tiles, wallpapers, plugins and web pages.

## Install

Every file is in the [latest release](https://github.com/volkoffio/volkterm/releases/latest).

| | Runs on | Status |
|---|---|---|
| macOS | macOS 14 or later, Apple Silicon and Intel | released |
| Windows | Intel/AMD; ARM64 with Windows 11 | beta |
| Linux | x86_64 and ARM64 | beta |
| Android (Remote Control) | Android 7 or later | released |

### macOS

Homebrew:

```sh
brew tap volkoffio/tap
brew trust volkoffio/tap      # Homebrew loads third-party taps only once trusted
brew install --cask volkterm
```

The cask also puts `volktermctl` on your `PATH`.

Direct download: open the `.dmg` and
drag `volkterm.app` into `/Applications`. Releases are not notarized by Apple yet, so a downloaded copy is blocked on
first launch. Clear the download flag once:

```sh
xattr -dr com.apple.quarantine /Applications/volkterm.app
```

or open it from **System Settings ▸ Privacy & Security ▸ Open Anyway**. Homebrew clears the flag itself. Then put the
CLI on your `PATH` with **Help ▸ Install Command Line Tool…**; the same menu installs the agent status hooks and the
agent skill.

### Windows (beta)

Run `VolkTerm-<version>-windows-x64-setup.exe`, or `-arm64-setup.exe` on an ARM computer with Windows 11. It installs for your user and asks for no administrator rights; the `.zip`
holds the same files unpacked. The installer is not code-signed yet, so SmartScreen may say "Windows protected your PC":
choose **More info**, then **Run anyway**.

### Linux (beta)

Take the `.AppImage` (make it executable and run it), the `.deb`, the `.rpm` or the `.tar.gz`, for x86_64 or ARM64. They need
Vulkan, `libxkbcommon-x11`, fontconfig, freetype and WebKitGTK 4.1 from your distribution.

### Android

`VolkTerm-<version>-android.apk` is the phone side of [Remote Control](#remote-control): allow your browser to install
apps, open the file, then scan the code from Settings ▸ Remote Control ▸ **Pair Phone…** on the computer.

### Updates

VolkTerm checks this repository once a day and shows an arrow in the title bar when a newer release is out. On macOS,
with the Windows installer and with the AppImage, **Update** installs it and offers to restart; a `.deb`, `.rpm` or
unpacked archive you replace yourself.

If VolkTerm is useful to you, a star on this repository helps others find it.

## Screenshots

<details>
<summary>Show the screenshots</summary>

Four agents tiled in one workspace, workspace groups in the sidebar, an agent's question waiting for an answer:

![Tiled agents](docs/screenshots/main.png)

The strip layout with the file tree and a Markdown spec rendered beside the agents:

![Markdown preview](docs/screenshots/preview.png)

An agent's spec with open questions, opened from a ⌘-click on its path, answered in place:

![Editor popup](docs/screenshots/editor-popup.png)

One tile maximized as a reading column:

![Focused tile](docs/screenshots/focus-tile.png)

A stage board: tasks in a workflow's columns, the ones in progress on screen as tiles:

![Stage board](docs/screenshots/board.png)

The strip layout: columns side by side, scrolled sideways, with the strip dock along the foot:

![Strip layout](docs/screenshots/strip.png)

Sticky notes on the tiles, with to-do items:

![Sticky notes](docs/screenshots/notes.png)

An agent told to continue after its rate limit, the subscription's limits at the foot of the sidebar:

![Subscription limits](docs/screenshots/limits.png)

</details>

## Every feature

The shortcuts here are the Mac's. Windows and Linux have most of the same features; they are in beta
and may be a step behind.

<a id="remote-control"></a>
**Remote Control (Android)**

- **Your sessions as chats.** Read what an agent did, answer by text or voice, send a picture, or ask a new question in a
  new tile. The agent's own screen is there too, for its menus and slash commands.
- **Know when you are needed.** Notifications from every paired computer, and the limits of each subscription.
- **A direct connection.** The phone reaches the computer directly at home and through a relay elsewhere, encrypted from end
  to end. You can run a relay of your own.
- **Pairing at the computer.** Scan the QR code from **Pair Phone…**, compare six digits and allow the phone. Several
  computers can stay connected at once, and a phone can be disconnected or revoked at any time.
- **iPhone.** The app exists; publishing it waits for our Apple Developer Program membership.

<details>
<summary><b>Show all the other features</b></summary>

**Tiles and workspaces**

- **Tiled workspaces.** A workspace is one screen and each of its sessions a tile, as in VS Code: split right or down
  from the tile header (⌘D, ⇧⌘D), drag a divider to resize, ⌥⌘ + arrows to move between tiles, and drag a tile by its
  header beside another or onto it to swap. The sidebar lists sessions in screen order.
- **Workspace groups** with colors and icons, a focus filter, and recency switching (Ctrl-Tab).
- **Several windows**, one per screen if you like, restored where they were; a session, workspace or group moves to
  another window, still running.
- **Reading width.** A maximized tile, and a workspace's only tile, are centered as a reading column.
- **Strip layout.** A workspace can lay its sessions out as columns side by side, scrolled sideways, so a new
  session never squeezes the others.
- **Dock a tile to an edge** of its workspace, left, right, top or bottom; the strip or the tiles fill the rest.
- **Stage boards.** A workspace's sessions become tasks in a workflow's columns; only the columns marked as tiles stay
  on screen, and the rest keep running out of the way.
- **Dashboard (⇧⌘G).** The sessions you choose from every workspace, live side by side on one screen, typed into as usual.
  Its row stands at the top of the sidebar while anything is on it: drag sessions onto it, and pick tiles or a strip.
- **Sticky notes** on a session's terminal, with to-do items, six colors and a place that follows the tile.
- **New-workspace wizard (⇧⌘N).** A folder and a number of tiles, some running Claude, Codex or another agent.

**Agents**

- **Agent status** on every row and tile (working, waiting for you, done) for Claude Code, Codex, Pi, OpenCode and
  others, with the model, context use and the agent command it runs as in the tile header.
- **Agent commands** (Settings ▸ Agents): named command lines such as `ANTHROPIC_AUTH_TOKEN=… claude` for each
  subscription, started from the tile menu, with an optional proxy per command.
- **Continue as** another subscription when one runs out, and **auto-continue** after a lost connection, an
  overloaded API or a spent limit.
- **Subscription limits** at the bottom of the sidebar, with notifications at 80% and when a window runs out.
- **Notifications** when an agent finishes or stops on an error, all kept in the bell at the bottom of the sidebar.
- **Ask About Selection (⇧⌘A)** quotes selected text into the agent's prompt; a side agent answers questions about a
  file you are reading.
- **Assistant (⌃⇧A; Ctrl+Alt+A on Windows and Linux).** Say what you want instead of clicking: "copy this workspace", "which sessions have I not used for a day",
  "start claude in ~/dev/app with /review". Runs on your own Claude Code or Codex, only through VolkTerm's commands, and asks
  before running programs, typing into sessions or closing anything. It changes settings and writes board workflows, automations and
  plugins too. `volktermctl mcp` gives the same tools to any MCP client.
- **Agent updates.** VolkTerm ▸ Update Claude Code… and Update Codex… update them the way they were installed and
  restart their sessions, each resuming its conversation.

**Apps and pipelines**

- **Apps.** Small programs in tiles of their own, each with an SQLite database. VolkTerm comes with Board for Jira, the New
  Year Tree, Pomodoro, Languages and others. Write one in JavaScript or TypeScript (`volktermctl app new`), ask an agent for one, turn a web site into one, or install one
  from the [catalog](https://github.com/volkoffio/volkterm-apps) or any GitHub repository. The catalog
  has Local Models (a model from Hugging Face on your own computer, also for Claude Code and Codex), Dictation (speech into a
  terminal, recognized on your computer) and SMM Radar. Before an app is installed you see the commands, folders and sites it asks for, and it gets nothing else.
- **Pipelines.** Longer work in steps: commands, agents and your approval before anything goes out. A run goes on after a restart.

**Files**

- **File tree** beside the tiles, following the focused tile's directory.
- **Preview and edit** any file: Markdown rendered like GitHub, code in the VS Code editor with a diff against the last
  commit. ⌘-click a path an agent prints to open it in an editor popup and answer in place.
- **A tile to write in.** Letters, messages, specs and code beside the terminals (⌥⌘E): drafts are kept as you type with no
  file to name, Markdown has a toolbar and a formatted view, and Send to… hands the text to an agent. `volktermctl editor`.

**Restore**

- **Agents come back after a reboot.** In Live sessions mode each pane's command line is replayed exactly as typed,
  with the agent's conversation resumed. Plain shells come back in their directory with their last screen.
- **Sessions start in turn** after a restore: every pane gets its shell at once and its program when the computer has room,
  so fifty agents coming back do not slow everything down.
- **Checkpoints** of every window, workspace and session, exportable to another computer.

**Deluxe**

- **Browser tiles**: one web account per tile, or a headless Chrome for development that agents
  drive with `volktermctl browser`, and, on the Mac and Windows, Playwright's pages beside the agent
  that opened them.
- **Calendar** (macOS only): an agenda tile and meeting reminders from macOS Calendar.

**Everything else**

- **Plugins** add menu items, title-bar buttons and a sidebar widget from a folder of HTML and a manifest.
- **Proxies** for VolkTerm's own connections and new shells, and per agent command.
- **Interface** in English, Russian, German and Simplified Chinese.
- **Live wallpapers**: a plugin's page behind translucent tiles, for the app, a group, a workspace or a session.
- **Themes**: hundreds bundled, a browser with a preview of each and search by color, iTerm2 and Ghostty theme import, translucency, per-session backgrounds and watermarks.
- **Keymap and hooks**: rebind every action, bind shell lines to chords, run scripts on events.
- **Remote sessions**: attach a live session running on another Mac or a Windows PC over SSH.

</details>

## Scripting VolkTerm

`volktermctl` talks to the running app over a local socket, and every state it sets reads back in `tree`:

```sh
ws=$(volktermctl workspace new demo)                          # capture the new workspace's id
sid=$(volktermctl session new --workspace "$ws" --cwd "$PWD" --no-select)
volktermctl tile split right --target "$sid"                  # a second tile beside it
volktermctl session type $'pwd\n' --target "$sid"             # drive a session you are not looking at
volktermctl session text --target "$sid" --lines 10           # read its terminal back
volktermctl edit docs/spec.md:12                              # hand the user a file to answer in
volktermctl tree --json                                       # dump the whole model as JSON
```

The agent skill (Help ▸ Install Agent Skill…) teaches Claude Code and Codex the same API, so an agent can build its
own layout, show you a report in an overlay or ask you a question in a dialog.

## Documentation

- [Command reference](docs/commands.md): every `volktermctl` command, its arguments and what it reads back.
- [FAQ](docs/faq.md): windows, restarts and Live sessions, updates, agents, the phone app, the license.
- [Troubleshooting](docs/troubleshooting.md): where logs and config live, and the common problems.
- [Cookbook](cookbook/): complete workflows built on `volktermctl`, each a directory with a README and its scripts.
- [Translations](translations/): the app's texts in German, Russian and Chinese. Something reads wrong? Correct the line and open a pull request.

## Issues

Found a bug or want something? [Open an issue](https://github.com/volkoffio/volkterm/issues/new/choose). For a bug,
the VolkTerm version (About, or `volktermctl version`), your system and its version, and the steps that show it help most.
If VolkTerm hangs, crashes or grows in memory, **Help ▸ Report a Problem…** writes a report to attach to an email
to support@volkterm.volkoff.io: VolkTerm's own log, the crash and hang reports the system keeps about it, and its settings
without secrets; nothing from your terminals.

## License

VolkTerm is free to use, with paid features; see [LICENSE](LICENSE). It is based on agterm, under the MIT license in
[LICENSE-MIT](LICENSE-MIT). The documentation and the cookbook are under the MIT license too.

This repository holds the releases, the documentation and the issue tracker; the source is kept separately.

## Credits

- **[agterm](https://github.com/umputun/agterm)** by [Umputun](https://github.com/umputun) and its contributors is the
  base of everything here.
- **[Rook](https://github.com/jokius/rook)** by [@jokius](https://github.com/jokius) and
  **[aohoyd/agterm](https://github.com/aohoyd/agterm)** by [@aohoyd](https://github.com/aohoyd): the file tree, the
  first Markdown preview, and workspace and session colors came from these forks.
- **[Ghostty](https://github.com/ghostty-org/ghostty)** (MIT) provides libghostty, which does the real terminal work.
- **[Monaco Editor](https://github.com/microsoft/monaco-editor)**, **[markdown-it](https://github.com/markdown-it/markdown-it)**
  and **[github-markdown-css](https://github.com/sindresorhus/github-markdown-css)** (MIT) power the file preview.
