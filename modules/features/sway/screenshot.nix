{ pkgs }:

pkgs.writeShellScript "screenshot" ''
  set -euo pipefail
  export PATH=${pkgs.lib.makeBinPath (with pkgs; [ coreutils dunst grim jq ksnip slurp sway wayfreeze wl-clipboard ])}:$PATH

  edit=false
  focused_output=false
  for arg in "$@"; do
    case "$arg" in
      --edit) edit=true ;;
      --focused-output) focused_output=true ;;
      *) echo "screenshot: unknown option: $arg" >&2; exit 2 ;;
    esac
  done

  if $focused_output; then
    output=$(swaymsg -t get_outputs | jq -r '.[] | select(.focused) | .name')
    target=(-o "$output")
  else
    wayfreeze &
    freeze_pid=$!
    trap 'kill $freeze_pid 2>/dev/null || true' EXIT
    sleep 0.1
    region=$(slurp -d) || exit 0
    target=(-g "$region")
  fi

  dir=/tmp/screenshots
  mkdir -p -m 700 "$dir"
  file="$dir/$(date +%Y-%m-%d_%H-%M-%S.%3N).png"

  grim "''${target[@]}" "$file"
  if ! $focused_output; then kill $freeze_pid; fi
  wl-copy --type image/png < "$file"

  if $edit; then
    swaymsg 'for_window [app_id="ksnip"] floating enable'
    ksnip - < "$file"
  else
    dunstify "Screenshot of ''${output:-selection} saved to clipboard"
  fi
''
