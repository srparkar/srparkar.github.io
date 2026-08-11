#!/usr/bin/env bash
set -euo pipefail

# Rerun this script after adding or replacing activity images in _data/activities.yml
# so the Activities page can serve lightweight card thumbnails while keeping
# originals available for the click-to-open modal viewer.
data_file="${1:-_data/activities.yml}"
thumb_dir="${2:-images/activities/thumbs}"
max_width="${ACTIVITY_THUMB_WIDTH:-900}"
quality="${ACTIVITY_THUMB_QUALITY:-78}"

mkdir -p "$thumb_dir"

ruby -ryaml -e '
  activities = YAML.load_file(ARGV[0]) || []
  activities.each do |activity|
    image = activity["image"].to_s
    next if image.empty?
    puts image.sub(%r{^/}, "")
  end
' "$data_file" | sort -u | while IFS= read -r src; do
  [ -f "$src" ] || { printf 'missing %s\n' "$src" >&2; continue; }
  filename="$(basename "$src")"
  dest="$thumb_dir/$filename"

  convert "$src" \
    -auto-orient \
    -strip \
    -resize "${max_width}x${max_width}>" \
    -quality "$quality" \
    "$dest"

  printf 'generated %s\n' "$dest"
done
