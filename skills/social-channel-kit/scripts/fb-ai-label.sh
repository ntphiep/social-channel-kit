#!/usr/bin/env bash
# Turn on "Add AI label" for a published page reel, save, then read the label back on the reel page.
# Usage: fb-ai-label.sh <edgectl session switched to the page> <reel_id>
set -euo pipefail
[ $# -eq 2 ] || { sed -n 2,3p "$0"; exit 2; }
s=$1 r=$2
i() { edgectl -s "$s" "$@"; }
label() {
  i open "https://www.facebook.com/reel/$r" --wait load >/dev/null
  i wait '!!document.querySelector("[aria-label=\"More options\"]")' --stable 4 >/dev/null
  i eval '/AI content|AI info/i.test(document.body.innerText)'
}
[ "$(label)" = true ] && { echo "already labelled $r"; exit 0; }
i eval '(()=>{document.querySelector("[aria-label=\"More options\"]").click();return 1})()' >/dev/null
i wait '[...document.querySelectorAll("[role=menuitem]")].some(m=>m.innerText.trim()=="Edit reel")' >/dev/null || { echo "no Edit reel in the menu: switch to the page first"; exit 1; }
i eval '(()=>{[...document.querySelectorAll("[role=menuitem]")].find(m=>m.innerText.trim()=="Edit reel").click();return 1})()' >/dev/null
i wait '[...document.querySelectorAll("[role=switch]")].length>0' --stable 4 >/dev/null
i eval '(()=>{const near=x=>{let p=x,t="";while(p&&t.length<5){p=p.parentElement;t=(p?.innerText||"").trim()}return t};const w=[...document.querySelectorAll("[role=switch]")].find(x=>near(x).startsWith("Add AI label"));if(!w)throw new Error("no AI label switch");if(w.getAttribute("aria-checked")!="true")w.click();return 1})()' >/dev/null
sleep 2
i eval '(()=>{[...document.querySelectorAll("[role=button]")].filter(x=>x.innerText.trim()=="Save").pop().click();return 1})()' >/dev/null
# Leaving before the success alert drops the change; it takes about 10 seconds.
i wait '[...document.querySelectorAll("[role=alert]")].some(a=>/success/i.test(a.innerText))' --timeout 60 >/dev/null
[ "$(label)" = true ] && echo "labelled $r" || { echo "saved but no label on the reel page: $r"; exit 1; }
