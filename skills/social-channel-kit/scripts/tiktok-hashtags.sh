#!/usr/bin/env bash
# Type TikTok hashtags one by one and pick the matching suggestion, so each becomes a link.
# Pasting the whole caption leaves hashtags as plain text.
# Usage: tiktok-hashtags.sh <edgectl-session> tag1 tag2 ...   (with or without leading '#')
# Precondition: TikTok Studio caption editor has the cursor where the hashtags go
# (paste the full caption, select the hashtag block with eval, press Backspace once).
# Focus emulation only lasts while the debugger stays attached, so it is set here, in the same run.
# The hover step and the per-tag check were added on 17 Dec 2026 after wrong picks; not run on a live post yet.
set -u
if [ $# -lt 2 ]; then sed -n '2,8p' "$0"; exit 2; fi
S="$1"; shift
tt() { edgectl -s "$S" "$@"; }
editor_len() { tt eval "document.querySelector('.public-DraftEditor-content').textContent.length" | tr -dc '0-9'; }
tt send Emulation.setFocusEmulationEnabled '{"enabled":true}' >/dev/null
n=0; total=$#; tags=("$@")
for t in "$@"; do
  t="${t#\#}"; n=$((n+1)); w="#$t"; ok=0
  for attempt in 1 2 3; do
    before=$(editor_len)
    for ((k=0;k<${#w};k++)); do tt ab keyboard type "${w:$k:1}" >/dev/null 2>&1; done
    for try in 1 2 3 4; do
      tt eval "new Promise(r=>setTimeout(()=>r(1),1500))" >/dev/null
      # Enter takes the focused suggestion, so hover the exact one first and wait until it is focused.
      xy=$(tt eval "(()=>{const e=[...document.querySelectorAll('.hashtag-suggestion-item')].find(e=>e.innerText.split('\n')[0].trim()==='#$t');if(!e)return '';e.scrollIntoView({block:'nearest'});const r=e.getBoundingClientRect();return Math.round(r.x+r.width/2)+','+Math.round(r.y+r.height/2)})()" | tr -d '"')
      [[ $xy =~ ^[0-9]+,[0-9]+$ ]] || continue
      tt send Input.dispatchMouseEvent "{\"type\":\"mouseMoved\",\"x\":${xy%,*},\"y\":${xy#*,}}" >/dev/null
      tt eval "new Promise(r=>setTimeout(()=>r(1),400))" >/dev/null
      f=$(tt eval "(document.querySelector('.hashtag-suggestion-item.focused')?.innerText||'').split('\n')[0].trim()" | tr -d '"')
      [ "$f" = "#$t" ] && { tt ab press Enter >/dev/null 2>&1; ok=1; break; }
    done
    [ $ok = 1 ] && break
    # Remove exactly what this attempt added (typing can drop characters).
    tt ab press Escape >/dev/null 2>&1
    added=$(( $(editor_len) - before ))
    for ((k=0;k<added;k++)); do tt ab press Backspace >/dev/null 2>&1; done
  done
  if [ $ok = 0 ]; then
    for ((k=0;k<${#w};k++)); do tt ab keyboard type "${w:$k:1}" >/dev/null 2>&1; done
    tt ab press Escape >/dev/null 2>&1
  fi
  echo "$t picked=$ok"
  [ $n -lt $total ] && tt ab keyboard type " " >/dev/null 2>&1
done
# Enter on a suggestion does not prove a link was made: compare the text of the linked entities with the tags.
linked=$(tt eval "[...document.querySelectorAll('.public-DraftEditor-content .mention')].map(e=>e.textContent.trim().toLowerCase()).join(' ')" | tr -d '"')
miss=0
for t in "${tags[@]}"; do
  w="#${t#\#}"
  case " $linked " in *" ${w,,} "*) ;; *) echo "not linked: $w"; miss=$((miss+1));; esac
done
echo "linked hashtags: $((total-miss)) of $total"
[ "$miss" -eq 0 ]
