# fkill - kill process
function fkill() {
    local pids

    pids=$(ps -ef | sed 1d | fzf -m | awk '{print $2}') ||
        return

    if [ -n "$pids" ]; then
        printf '%s\n' "$pids" | xargs kill "-${1:-TERM}"
    fi
}

# cfd - cd to selected directory
function cfd() {
    local dir
    dir=$(find "${1:-.}" -path '*/\.*' -prune \
                  -o -type d -print 2> /dev/null | fzf +m) &&
    cd "$dir"
}

# cfda - including hidden directories
function cfda() {
  local dir
  dir=$(find "${1:-.}" -type d 2> /dev/null | fzf +m) && cd "$dir"
}

# estart - starting emacs daemon
function estart() {
  if ! emacsclient -e 0 > /dev/null 2>&1; then
    ({
      cd
      emacs --daemon
      cd -
    } > /dev/null 2>&1 & )
  fi
}

# crontab - disable '-r'
function crontab() {
  [[ $@ =~ -[iel]*r ]] && echo '"r" not allowed' || command crontab "$@" ;
}

function opp() {
    local item_id

    op account get >/dev/null 2>&1 ||
        eval "$(op signin)" ||
        return

    item_id=$(
        op item list --categories LOGIN --format json \
            | jq -r '.[] | "\(.id)\t\(.title)"' \
            | fzf --delimiter=$'\t' --with-nth=2 \
            | cut -f1
    )

    [[ -n $item_id ]] || return

    op item get "$item_id" --reveal
}
