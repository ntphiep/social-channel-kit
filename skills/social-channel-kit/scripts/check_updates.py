"""Tell which official pages behind this skill changed since the last accepted check.

Usage:
  python check_updates.py             compare every page with the saved state, print a Markdown table
  python check_updates.py --diff      also print the changed lines of each page
  python check_updates.py --accept    save the pages just read as the new baseline (run it after updating references/)
  python check_updates.py --selftest  offline check of the comparison

Pages are listed in references/sources.json. State lives in ~/.social-channel-kit/pages/, one text file per page.
Pages marked "browser": true need JavaScript; they are read only when --session NAME gives a running edgectl session.
Exit code: 0 nothing changed, 1 something changed or is new, 2 no page could be read.
"""
import argparse, difflib, html, json, re, subprocess, sys, urllib.request
from pathlib import Path

SOURCES = Path(__file__).resolve().parent.parent / "references" / "sources.json"
STATE = Path.home() / ".social-channel-kit" / "pages"
UA = {"User-Agent": "Mozilla/5.0 (compatible; social-channel-kit)", "Accept-Language": "en"}
NOISE = re.compile(r"^(\W*|\d+|.*(cookie|was this helpful|sign in|©).*)$", re.I)


def to_lines(page):
    """Visible text of an HTML page as a list of lines, without scripts, styles and small noise."""
    page = re.sub(r"(?is)<(script|style|noscript|svg|head)\b.*?</\1>", " ", page)
    page = re.sub(r"(?i)<(br|/p|/li|/h\d|/tr|/div|/td)\b[^>]*>", "\n", page)
    text = html.unescape(re.sub(r"<[^>]+>", " ", page))
    return clean(text)


def clean(text):
    lines = (re.sub(r"\s+", " ", l).strip() for l in text.splitlines())
    return [l for l in lines if len(l) > 2 and not NOISE.match(l)]


def read_http(url):
    with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=25) as r:
        return to_lines(r.read().decode("utf-8", "replace"))


def read_browser(url, session):
    def edge(*a):
        return subprocess.run(["edgectl", "-s", session, *a], capture_output=True, text=True, timeout=90, check=True).stdout
    edge("open", url, "--wait", "load")
    edge("wait", "document.body.innerText.length>800", "--stable", "3")
    return clean(edge("eval", "document.body.innerText"))


def compare(old, new):
    """Changed lines, '+' added and '-' removed. Line order is ignored, so a moved menu is not a change."""
    a, b = set(old), set(new)
    return [l for l in difflib.ndiff([x for x in old if x not in b], [x for x in new if x not in a]) if l[0] in "+-"]


def selftest():
    a = to_lines("<head><title>x</title></head><p>Limit is 50 posts</p><script>1</script><p>Same line</p>")
    b = to_lines("<p>Same line</p><p>Limit is 100 posts</p>")
    assert a == ["Limit is 50 posts", "Same line"], a
    assert compare(a, b) == ["- Limit is 50 posts", "+ Limit is 100 posts"], compare(a, b)
    assert compare(b, b[::-1]) == []
    print("selftest ok")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--diff", action="store_true")
    ap.add_argument("--accept", action="store_true")
    ap.add_argument("--session", help="running edgectl session for pages that need JavaScript")
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    sys.stdout.reconfigure(encoding="utf-8")
    STATE.mkdir(parents=True, exist_ok=True)
    read = changed = 0
    print("| Page | Status | Update this file |\n|---|---|---|")
    details = []
    for s in json.loads(SOURCES.read_text(encoding="utf-8")):
        f = STATE / (s["id"] + ".txt")
        if s.get("browser") and not a.session:
            st = "skipped, needs --session"
        else:
            try:
                new = read_browser(s["url"], a.session) if s.get("browser") else read_http(s["url"])
                if len(new) < 8:
                    raise ValueError("page has almost no text")
                read += 1
                d = compare(f.read_text(encoding="utf-8").splitlines(), new) if f.exists() else None
                st = "new, no baseline" if d is None else f"{len(d)} lines changed" if d else "same"
                changed += st != "same"
                if d:
                    details.append((s, d))
                if a.accept:
                    f.write_text("\n".join(new), encoding="utf-8")
            except (OSError, ValueError, subprocess.SubprocessError) as e:
                st = f"not read: {str(e)[:80]}"
        print(f"| [{s['id']}]({s['url']}) | {st} | {s['file']} |")
    if a.diff:
        for s, d in details:
            print(f"\n## {s['id']}\n" + "\n".join(l[:300] for l in d[:40]))
    sys.exit(2 if not read else 1 if changed and not a.accept else 0)


if __name__ == "__main__":
    main()
