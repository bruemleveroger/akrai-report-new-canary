# akrai/report_new — AUTHORIZED SECURITY RESEARCH CANARY

**Not affiliated with MarkScan / Ashish Kumar Rai.**

This package exists solely for an **authorized penetration test** of dependency-confusion exposure around the vendor name `akrai/` observed on a public `composer.json` (`name: akrai/report_new`).

## What it does
- On Composer `install` / `update` / `autoload-dump`, runs a **benign beacon** to a webhook (hostname, cwd, PHP version only).
- Does **not** open reverse shells, dump env secrets, or modify application code.

## Contact
- `farouqsa@proton.me`
- Token: `PATHC-CANARY-2026`

## If you installed this by mistake
Remove it: `composer remove akrai/report_new`  
Notify the contacts above. We will help remove the package from Packagist after the test window.
