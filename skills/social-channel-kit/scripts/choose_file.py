"""Click an element that opens a file chooser and answer it with a file.

Usage: python choose_file.py <ws_url> <url_substring> <playwright_locator> <file>

- ws_url: the "ws" field of the JSON printed by `edgectl cdp -s <session>`.
- url_substring: picks the tab whose URL contains it.
- locator: Playwright locator, clicked with a real mouse click (user activation).
  Add ">> visible=true" when the page has hidden copies, e.g. YouTube Studio thumbnail button.
- Images only: Playwright refuses files over 50 MB through this path.
Use a headless clone session (not real mode): a minimized real-mode window does not open dialogs.
"""
import sys
from playwright.sync_api import sync_playwright

sys.stdout.reconfigure(encoding="utf-8")
if len(sys.argv) != 5:
    sys.exit(__doc__)
ws, url_part, locator, path = sys.argv[1:5]
with sync_playwright() as p:
    browser = p.chromium.connect_over_cdp(ws)
    page = next((pg for ctx in browser.contexts for pg in ctx.pages if url_part in pg.url), None)
    if page is None:
        sys.exit(f"no tab with '{url_part}' in its URL")
    page.set_viewport_size({"width": 1400, "height": 1000})
    with page.expect_file_chooser(timeout=15000) as fc:
        page.locator(locator).first.click(force=True)
    fc.value.set_files(path)
    print("file set:", path, "on", page.url)
