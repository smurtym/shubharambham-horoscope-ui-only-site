# Session log — v0.6.1 (2026-12-31) — relative asset paths

`work-assignment/v0.6.1.txt` reported CSS and JavaScript requests going to the
website root. When a host serves `index.html` at `/horoscope`, relative URLs resolve
from `/` unless the document supplies a directory base. See decision #57.

The home page now sets its base before requesting the stylesheet and scripts. The
birth form uses the same base to open `result.html`, and assets on that page resolve
relative to its own URL. The asset cache version is `0.6.1` on both pages.

## Verification

- Chromium loaded the stylesheet and scripts and rendered a horoscope from
  `/horoscope`, `/horoscope/`, `/horoscope/index.html`, a nested directory URL without
  a trailing slash, `/`, and a local `file://` URL at desktop or mobile widths.
- The HTTP browser tests served repository files through Playwright request
  interception. They verified the actual request paths and found no requests outside
  the relevant site prefix. The live hosting configuration was outside this test.
- `node --check` passed for all site scripts. A headless Swiss Ephemeris calculation
  passed for the Hyderabad sample.

## Git state

`v0.6.1` is based on `v0.6.0` and tracks `origin/v0.6.1`. The branch records the
assignment separately from the fix and handoff.
