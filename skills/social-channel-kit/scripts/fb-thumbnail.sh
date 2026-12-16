#!/usr/bin/env bash
# Replace the thumbnail of a published page reel and save it.
# Usage: fb-thumbnail.sh <edgectl session switched to the page> <reel_id> <absolute image path>
set -euo pipefail
[ $# -eq 3 ] || { sed -n 2,3p "$0"; exit 2; }
s=$1 r=$2 img=$3
i() { edgectl -s "$s" "$@"; }
i open "https://www.facebook.com/reel/$r" --wait load >/dev/null
i wait '!!document.querySelector("[aria-label=\"More options\"]")' --stable 3 >/dev/null
i eval '(()=>{document.querySelector("[aria-label=\"More options\"]").click();return 1})()' >/dev/null
i wait '[...document.querySelectorAll("[role=menuitem]")].some(m=>m.innerText.trim()=="Edit reel")' >/dev/null || { echo "no Edit reel in the menu: switch to the page first"; exit 1; }
i eval '(()=>{[...document.querySelectorAll("[role=menuitem]")].find(m=>m.innerText.trim()=="Edit reel").click();return 1})()' >/dev/null
i wait '[...document.querySelectorAll("[role=button]")].some(b=>b.innerText.trim()=="Choose a thumbnail")' --stable 3 >/dev/null
i eval '(()=>{[...document.querySelectorAll("[role=button]")].find(b=>b.innerText.trim()=="Choose a thumbnail").click();return 1})()' >/dev/null
i wait '!!document.querySelector("input[type=file][accept=\".png,.jpg,.jpeg\"]")' --stable 2 >/dev/null
i ab upload "input[type=file][accept='.png,.jpg,.jpeg']" "$img" >/dev/null
i wait '[...document.querySelectorAll("[role=dialog]")].pop()?.innerText.startsWith("Edit reel")' --stable 4 --timeout 40 >/dev/null
i eval '(()=>{[...document.querySelectorAll("[role=button]")].filter(x=>x.innerText.trim()=="Save").pop().click();return 1})()' >/dev/null
i wait '[...document.querySelectorAll("[role=alert]")].some(a=>/success/i.test(a.innerText))' --timeout 60 >/dev/null
echo "saved $r"
