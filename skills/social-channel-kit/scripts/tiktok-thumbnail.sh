#!/usr/bin/env bash
# Replace the cover of a published TikTok post in TikTok Studio and save it.
# TikTok allows one caption or cover edit per post per day, only in the first 7 days; scheduled posts cannot be edited.
# Usage: tiktok-thumbnail.sh <edgectl session> <post_id> <absolute image path, 1080x1920>
set -euo pipefail
[ $# -eq 3 ] || { sed -n 2,4p "$0"; exit 2; }
s=$1 id=$2 img=$3
t() { edgectl -s "$s" "$@"; }
t open "https://www.tiktok.com/tiktokstudio/upload/post/$id?from=creator_center" --wait load >/dev/null
t wait '!!document.querySelector(".cover-container .edit-container")' --stable 4 --timeout 40 >/dev/null
t eval '(()=>{document.querySelector(".cover-container .edit-container").click();return 1})()' >/dev/null
t wait '!!document.querySelector(".cover-editor-header button")' --stable 3 --timeout 30 >/dev/null
# A post with an uploaded cover shows a delete button, which ignores clicks until the editor has settled, so click again on
# every poll until the file input appears; a post without one needs the Upload cover tab.
t wait '(()=>{if(document.querySelector("input[type=file][accept*=\"image/jpeg\"]"))return true;const d=document.querySelector(".ImageUpload__deleteButton")||[...document.querySelectorAll("button,[role=tab],div,span")].filter(x=>x.innerText&&x.innerText.trim()=="Upload cover").pop();if(d)d.click();return false})()' --timeout 30 >/dev/null
t ab upload "input[accept*='image/jpeg']" "$img" >/dev/null
t wait 'document.querySelector("img.ImageUpload__preview")?.naturalWidth==1080' --stable 2 --timeout 30 >/dev/null
t eval '(()=>{[...document.querySelectorAll(".cover-editor-header button")].find(b=>b.innerText.trim()=="Save").click();return 1})()' >/dev/null
t wait '!document.querySelector(".cover-editor-header button")' --stable 3 --timeout 30 >/dev/null
t eval '(()=>{[...document.querySelectorAll("button")].filter(b=>b.offsetParent&&b.innerText.trim()=="Save").pop().click();return 1})()' >/dev/null
t wait 'location.pathname.startsWith("/tiktokstudio/content")' --timeout 40 >/dev/null
echo "saved $id"
