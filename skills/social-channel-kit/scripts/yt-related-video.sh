#!/usr/bin/env bash
# Link a Short to a related video (long video, Short or live) in YouTube Studio, save, then read the field back.
# Needs advanced features; the target must be public or unlisted. A second run replaces the old link.
# Usage: yt-related-video.sh <edgectl session on the channel> <short_id> <target_video_id>
set -euo pipefail
[ $# -eq 3 ] || { sed -n 2,4p "$0"; exit 2; }
s=$1 v=$2 target=$3
y() { edgectl -s "$s" "$@"; }
title=$(curl -fsS "https://www.youtube.com/oembed?url=https://youtu.be/$target&format=json" | python3 -c 'import json,sys;print(json.load(sys.stdin)["title"])')
key=$(python3 -c 'import json,sys;print(json.dumps(sys.argv[1]))' "$title")
load() { y open "https://studio.youtube.com/video/$v/edit" >/dev/null; y wait '!!document.querySelector("#linked-video-editor-link")' --stable 3 --timeout 40 >/dev/null; }
linked() { y eval "document.querySelector('#linked-video-editor-link').innerText.replace(/\s+/g,' ').includes($key.replace(/\s+/g,' ').slice(0,40))"; }
load
[ "$(linked)" = true ] && { echo "already linked $v to $target"; exit 0; }
y eval '(()=>{document.querySelector("#linked-video-editor-link").click();return 1})()' >/dev/null
row="[...document.querySelectorAll('ytcp-video-pick-dialog ytcp-entity-card')].find(x=>x.innerText.replace(/\s+/g,' ').includes($key.replace(/\s+/g,' ')))"
y wait "!!($row)" --stable 2 --timeout 30 >/dev/null
y eval "(()=>{($row).click();return 1})()" >/dev/null
y wait '(()=>{const b=document.querySelector("ytcp-button#save");return b&&b.getAttribute("aria-disabled")!="true"&&!b.hasAttribute("disabled")})()' --timeout 20 >/dev/null
y eval '(()=>{document.querySelector("ytcp-button#save").click();return 1})()' >/dev/null
y wait '(()=>{const b=document.querySelector("ytcp-button#save");return b.getAttribute("aria-disabled")=="true"||b.hasAttribute("disabled")})()' --stable 3 --timeout 40 >/dev/null
load
[ "$(linked)" = true ] && echo "linked $v to $target" || { echo "saved but the field does not show $target"; exit 1; }
