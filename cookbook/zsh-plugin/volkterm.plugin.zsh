#!/usr/bin/env zsh
# volkterm.plugin.zsh - source from ~/.zshrc. Tab completion for volktermctl, a finished-command status on
# the session's row, and short commands over volktermctl. Outside volkterm only the completion loads.

VOLKTERMCTL=${VOLKTERMCTL:-volktermctl}
(( $+commands[$VOLKTERMCTL] )) || [[ -x $VOLKTERMCTL ]] || return 0

# Completion: the CLI writes its own zsh script; regenerate it when the binary is newer than the cache.
() {
    local dir=${XDG_CACHE_HOME:-$HOME/.cache}/volkterm/completion
    local bin=${commands[$VOLKTERMCTL]:-$VOLKTERMCTL}
    if [[ ! -s $dir/_volktermctl || $bin -nt $dir/_volktermctl ]]; then
        mkdir -p $dir && "$VOLKTERMCTL" --generate-completion-script zsh >| $dir/_volktermctl 2>/dev/null
    fi
    fpath=($dir $fpath)
    # compinit already ran (oh-my-zsh sources plugins after it): register by hand
    if (( $+functions[compdef] )); then
        autoload -Uz _volktermctl && compdef _volktermctl volktermctl
    fi
}

[[ -n $VOLKTERM_SESSION_ID ]] || return 0

# A refused second instance advertises an unusable socket here, so passing it fails instead of reaching the owner.
_volk() {
    if [[ -n $VOLKTERM_SOCKET ]]; then
        "$VOLKTERMCTL" "$@" --socket "$VOLKTERM_SOCKET"
    else
        "$VOLKTERMCTL" "$@"
    fi
}

_volk_status() {
    _volk session status "$@" --target "$VOLKTERM_SESSION_ID" ${VOLKTERM_PANE_ID:+--pane-id} ${VOLKTERM_PANE_ID:+"$VOLKTERM_PANE_ID"} >/dev/null 2>&1
}

# Finished-command status. Agents and full-screen programs report their own state or have none worth a status.
: ${VOLKTERM_LONG_SECONDS:=10}
: ${VOLKTERM_LONG_IGNORE:=claude codex vim nvim vi less more man ssh top htop btop tmux fzf watch tail}

_volk_preexec() {
    _volk_cmd=$1 _volk_start=$EPOCHSECONDS _volk_timer=
    (( ${${=VOLKTERM_LONG_IGNORE}[(Ie)${${(z)1}[1]}]} )) && { _volk_start=; return }
    # active only once it is clearly long, so a quick ls never flickers the row
    { sleep $VOLKTERM_LONG_SECONDS && _volk_status active } &!
    _volk_timer=$!
}

_volk_precmd() {
    local code=$?
    [[ -n $_volk_timer ]] && kill $_volk_timer 2>/dev/null
    [[ -n $_volk_start ]] || return 0
    local took=$(( EPOCHSECONDS - _volk_start ))
    _volk_start= _volk_timer=
    (( took >= VOLKTERM_LONG_SECONDS )) || return 0
    local word=finished
    if (( code )); then
        _volk_status blocked --auto-reset
        word="failed ($code)"
    else
        _volk_status completed --auto-reset
    fi
    _volk notify "${_volk_cmd[1,60]} $word after ${took}s" --unless-focused --target "$VOLKTERM_SESSION_ID" >/dev/null 2>&1
}

zmodload zsh/datetime
autoload -Uz add-zsh-hook
add-zsh-hook preexec _volk_preexec
add-zsh-hook precmd _volk_precmd

# The session id of NAME: this workspace's first, else the only one by that name in the window.
_volk_session_id() {
    _volk tree --json 2>/dev/null | jq -r --arg name "$1" --arg me "$VOLKTERM_SESSION_ID" '
        [.result.tree.workspaces[] | {mine: ([.sessions[].id] | index($me) != null), s: .sessions[]}
         | select(.s.name == $name)] as $hits
        | ([$hits[] | select(.mine)] | first // empty | .s.id)
          // (if ($hits | length) == 1 then $hits[0].s.id else empty end)'
}

# FILE[:LINE] in the editor popup
volk-edit() { _volk edit "$@" }

# Markdown rendered, code with a diff against the last commit
volk-preview() { _volk preview "$@" }

# a sticky note on this tile; with no text, this tile's notes
volk-note() {
    if (( $# )); then
        # through stdin: a "- [ ]" text would need --, which would also swallow the --socket _volk appends
        print -rn -- "$*" | _volk note add - --target "$VOLKTERM_SESSION_ID" >/dev/null
    else
        _volk note list --target "$VOLKTERM_SESSION_ID"
    fi
}

# a yes/no dialog on this session; succeeds on Yes only
volk-confirm() {
    local answer
    answer=$(_volk ask open "${1:-Continue?}" ${2:+--message} ${2:+"$2"} --button yes=Yes --button no=No --default no \
        --target "$VOLKTERM_SESSION_ID") || return 1
    [[ $answer == *'"id":"yes"'* ]]
}

# stdin into NAME's prompt as a quote, nothing sent
volk-toagent() {
    (( $# == 1 )) || { print -u2 "usage: ... | volk-toagent SESSION-NAME"; return 2 }
    local id
    id=$(_volk_session_id "$1")
    [[ -n $id ]] || { print -u2 "volk-toagent: no single session named '$1'"; return 1 }
    _volk session quote --stdin --target "$id" >/dev/null
}

# jump to a session of this window by name
volk-jump() {
    local id
    id=$(_volk tree --json 2>/dev/null \
        | jq -r '.result.tree.workspaces[] | .name as $w | .sessions[] | "\(.id)\t\($w) / \(.name)"' \
        | fzf --with-nth 2.. --delimiter '\t' --query "$*" --select-1 --height 40% --reverse | cut -f1)
    [[ -n $id ]] && _volk session select --target "$id" >/dev/null
}

# a new tile to the right (or below) in this folder, running CMD if given
_volk_split() {
    local side=$1 id
    shift
    id=$(_volk tile split $side --cwd "$PWD" --target "$VOLKTERM_SESSION_ID") || return
    id=${id//[[:space:]]/}
    (( $# )) && _volk session type "$*"$'\n' --target "$id" >/dev/null
}
volk-right() { _volk_split right "$@" }
volk-below() { _volk_split down "$@" }

if [[ -n $VOLKTERM_SHORT_NAMES ]]; then
    e() { volk-edit "$@" }
    pv() { volk-preview "$@" }
    note() { volk-note "$@" }
    confirm() { volk-confirm "$@" }
    toagent() { volk-toagent "$@" }
    vs() { volk-jump "$@" }
    right() { volk-right "$@" }
    below() { volk-below "$@" }
fi
