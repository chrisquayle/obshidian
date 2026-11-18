# Shared helpers for notebook scripts. Sourced, not executed.
NOTEBOOK_DIR="${NOTEBOOK_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
NOTEBOOK_EDITOR="${NOTEBOOK_EDITOR:-code}"

# yaml_escape TEXT -> TEXT escaped for a double-quoted YAML string
yaml_escape() {
  local s="${1//\\/\\\\}"
  printf '%s' "${s//\"/\\\"}"
}

# write_note TEMPLATE PATH TITLE [TAGS] -> render the template into PATH; fails without leaving a file
write_note() {
  local tpl tmp
  [ -f "$1" ] || { echo "Template not found: $1" >&2; return 1; }
  tpl="$(cat "$1"; echo x)"; tpl="${tpl%x}"   # keep trailing newlines
  tpl="${tpl//\{\{date:YYYY-MM-DDTHH:mm\}\}/$(date +%Y-%m-%dT%H:%M)}"
  tpl="${tpl//\{\{title\}\}/$(yaml_escape "$3")}"
  [ $# -ge 4 ] && tpl="${tpl//tags: \[\]/tags: [$4]}"
  tmp="$(mktemp "$2.XXXXXX")"
  printf '%s' "$tpl" > "$tmp" && mv "$tmp" "$2"
}

# open_note PATH -> print path and open it in the editor
open_note() {
  echo "$1"
  "$NOTEBOOK_EDITOR" "$1"
}
