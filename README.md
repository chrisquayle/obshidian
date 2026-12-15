# Notebook

Quick notes in plain markdown with some sh scripts to make it easy to create `new` or `today` notes from anywhere. The folder is an Obsidian vault, but everything works from a terminal or any editor.

## Layout

| Path | What goes there |
|------|-----------------|
| `general/` (root) | General notes. Kept flat; organise with tags, not folders. |
| `daily/` | Daily notes, `YYYY-MM-DD.md`. |
| `templates/` | `note.md` and `daily.md`, used by the scripts and by Obsidian's Templates / Daily notes plugins. |
| `attachments/` | Images and pasted files (Obsidian saves here). |
| `bin/` | Helper scripts. |
| `canvas/` | Default location for canvas files

## Note conventions

- Filename: `YYYY-MM-DD-short-slug.md` (date created, lowercase slug, max 60 chars).
- Front matter:

  ```yaml
  ---
  title: "Human readable title"
  created: 2026-11-18T18:10
  tags: [work, ideas]
  ---
  ```

- Link notes with Obsidian wikilinks (`[[2026-11-18-some-note]]`) or normal markdown links.
- Inline `#tags` in the body also work with `bin/find`.

## Scripts

Run from the vault root,or add `bin/` to your `PATH`, or add aliases to your command shell settings. E.g:

```sh
# ~./bashrc
alias today="NOTEBOOK_EDITOR=nano ~/Documents/source/obshidian/bin/today"
alias new='NOTEBOOK_EDITOR=nano ~/Documents/source/obshidian/bin/new'
```

| Command | Does |
|---------|------|
| `bin/new "Title" [tag ...]` | Creates a dated note from `templates/note.md` and opens it. If today's note with that title exists, opens it instead. |
| `bin/today` | Creates or opens today's daily note. |
| `bin/find <text>` | Lists notes containing the text (case-insensitive). |
| `bin/find '#tag'` | Lists notes with that tag in front matter or inline. |
| `bin/test` | Runs the script tests against a throwaway vault. |

Environment overrides: `NOTEBOOK_EDITOR` (default `code`), `NOTEBOOK_DIR` (default: this folder).

### Adding a script

Put it in `bin/`, `source "$(dirname "$0")/lib.sh"` for `NOTEBOOK_DIR`, `render` and `open_note`, add a usage line to the table above, and add checks to `bin/test`.
