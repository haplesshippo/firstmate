. bin/fm-composer-lib.sh
CAPS_STYLED=$'styled=1\ncursor=0\nidentity=1\nrows=20'
CAPS_TMUX=$'styled=1\ncursor=1\nidentity=1\nrows=0'
s=$(cat "$1")
for id in "$(printf 'agy\tidle')" "$(printf 'agy\tworking')" "$(printf 'zsh\t')" probe-absent; do
  printf 'herdr-caps identity=%-12q -> %s\n' "$id" "$(fm_composer_classify_screen "$CAPS_STYLED" "$s" '' "$id")"
done
printf 'no identity arg -> %s\n' "$(fm_composer_classify_screen "$CAPS_STYLED" "$s")"
