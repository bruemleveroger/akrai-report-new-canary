# Publish Path C benign canary (requires YOUR auth)

## Why this script exists
This machine has no `gh` login and no Packagist token, so the agent cannot
push for you until you authenticate once.

## One-time setup
```powershell
# 1) GitHub
gh auth login

# 2) Packagist account (packagist.org) linked to the same GitHub
#    Create API token: https://packagist.org/profile/
$env:PACKAGIST_USERNAME = "your-packagist-username"
$env:PACKAGIST_TOKEN = "your-packagist-api-token"
```

## Publish
```powershell
cd "C:\Users\Deeb\Desktop\Ghost Project\markscan-xmlrpc-test\pathc-canary"
.\PUBLISH.ps1
```

## Monitor installs
Open: https://webhook.site/#!/129cb2ee-ba08-4b3c-989c-270dc0030350
Any Composer install of `akrai/report_new` will POST a JSON beacon there.
