#!/usr/bin/env bash
# Replace the thumbnail of a YouTube video in Studio and save it.
# Usage: yt-thumbnail.sh <edgectl session switched to the channel> <video_id> <absolute image path>
# Prints "saved" only after the Save button turned off again; check the public image separately.
set -euo pipefail
[ $# -eq 3 ] || { sed -n 2,4p "$0"; exit 2; }
s=$1 id=$2 img=$3
y() { edgectl -s "$s" "$@"; }
save='[...document.querySelectorAll("ytcp-button#save")][0]'
off="(()=>{const b=$save;return !!b&&(b.hasAttribute(\"disabled\")||b.getAttribute(\"aria-disabled\")===\"true\"||!!b.querySelector(\"button[disabled]\"))})()"
y open "https://studio.youtube.com/video/$id/edit" --wait load >/dev/null
y wait '!!document.querySelector("#file-loader")' --stable 2 >/dev/null
y ab upload "#file-loader" "$img" >/dev/null
y wait "!$off" --stable 2 >/dev/null
if [ "$(y eval '/One-time verification needed/.test(document.body.innerText)')" = true ]; then echo "verification dialog, not saved"; exit 1; fi
y eval "(()=>{const b=$save;(b.querySelector('button')||b).click();return 1})()" >/dev/null
y wait "$off" --stable 2 >/dev/null
echo "saved $id"
