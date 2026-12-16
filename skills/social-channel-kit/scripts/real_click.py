"""Click elements with a real mouse click through Playwright over CDP.

Usage: python real_click.py <ws_url> <url_substring> <locator> [<locator> ...]

- ws_url: the "ws" field of the JSON printed by `edgectl cdp -s <session>`.
- url_substring: picks the tab whose URL contains it.
- Each locator is clicked in order, waiting until it is visible.
YouTube Studio ignores synthetic clicks for Done, Save, Publish; this script is how they were clicked on 13/12/2026.
"""
import sys
from playwright.sync_api import sync_playwright

sys.stdout.reconfigure(encoding="utf-8")
if len(sys.argv) < 4:
    sys.exit(__doc__)
ws, url_part, locators = sys.argv[1], sys.argv[2], sys.argv[3:]
with sync_playwright() as p:
    browser = p.chromium.connect_over_cdp(ws)
    page = next((pg for ctx in browser.contexts for pg in ctx.pages if url_part in pg.url), None)
    if page is None:
        sys.exit(f"no tab with '{url_part}' in its URL")
    page.set_viewport_size({"width": 1400, "height": 1000})
    for loc in locators:
        page.locator(loc).first.click(timeout=15000)
        print("clicked:", loc)
