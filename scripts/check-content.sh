#!/usr/bin/env bash
# Fails if content/ still contains a local Markdown image reference.
#
# Local images must go through {{ image(src="…", alt="…") }} so the build can
# emit resized WebP variants (see templates/shortcodes/image.html). A plain
# ![](pic.png) ships the original byte-for-byte, which is how this site ended up
# serving multi-megabyte phone screenshots. Remote URLs are fine either way.
set -euo pipefail

cd "$(dirname "$0")/.."

if hits=$(rg -n -P '!\[[^\]]*\]\((?!https?://)' -g '*.md' content/ 2>/dev/null); then
  echo "error: use the image shortcode instead of a Markdown image:" >&2
  echo "$hits" | sed 's/^/  /' >&2
  echo >&2
  echo 'replace ![](pic.png) with {{ image(src="pic.png", alt="describe it") }}' >&2
  exit 1
fi

echo "ok: no unprocessed Markdown images in content/"
