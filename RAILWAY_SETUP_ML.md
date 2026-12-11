# Railway Deployment (മലയാളം) — Railway മാത്രം

ഈ project Railway-ൽ deploy ചെയ്യാൻ തയ്യാറാക്കിയതാണ്. Termux/local run നിർദ്ദേശങ്ങൾ ഉൾപ്പെടുത്തിയിട്ടില്ല.

## 1. GitHub
1. ഈ ZIP extract ചെയ്യുക.
2. `DRM-main` folder-ിലെ files ഒരു **Private GitHub repository**-ലേക്ക് upload/push ചെയ്യുക.
3. ഈ repository Railway-ൽ **New Project → Deploy from GitHub Repo** വഴി തിരഞ്ഞെടുക്കുക.
4. Railway Dockerfile ഉപയോഗിച്ച് build ചെയ്യും. Start command `python bot.py` ആണ്.

## 2. Railway Variables
Railway → Service → Variables-ൽ താഴെയുള്ളവ ചേർക്കുക:

ആവശ്യമായവ:
- `API_ID` — Telegram API ID
- `API_HASH` — Telegram API Hash
- `BOT_TOKEN` — BotFather token
- `DATABASE_URI` — MongoDB connection URI

പ്രധാന ഐച്ഛികങ്ങൾ:
- `DATABASE_NAME` — default `AnujithBotDB`
- `LOG_CHANNEL_ID` — default `-1004441596603`
- `DATABASE_CHANNEL_ID` — default `-1004396122384`
- `ALLOWED_GROUP_ID` — default `0`
- `ADMIN_IDS` — അധിക admin IDs, comma-separated
- `OWNER_USERNAME` — default `Allu_Otts_Support`
- `GOFILE_TOKEN`, `GOFILE_FOLDER_ID`, `GOFILE_PROXY`
- `GDRIVE_FOLDER_ID`, `GDRIVE_TOKEN_PATH`
- `JIOHOTSTAR_COOKIES`
- `PORT` — Railway നൽകുന്ന port സ്വയം ഉപയോഗിക്കും; കൈകൊണ്ട് സജ്ജമാക്കേണ്ടതില്ല.

`config.yaml`-ൽ യഥാർത്ഥ secret ഇടരുത്. Railway Variables-ലാണ് നൽകേണ്ടത്.

## 3. Persistent files (ആവശ്യമുള്ളവർക്ക്)
സുരക്ഷയ്ക്കായി ഈ ZIP-ൽ നിന്ന് credentials/cookies നീക്കിയിട്ടുണ്ട്:
`cookies.txt`, `youtube_cookies.txt`, `instagram_com_cookies.txt`,
`credentials.json`, `token.pickle`.

ഈ ഫയലുകൾ ആശ്രയിക്കുന്ന JioHotstar/YouTube/Instagram/Google Drive features ഉപയോഗിക്കണമെങ്കിൽ Railway-ൽ Volume mount ചെയ്ത് ഫയലുകൾ അതിൽ സൂക്ഷിക്കുക; തുടർന്ന് Variables-ൽ absolute path നൽകുക:
- `JIOHOTSTAR_COOKIES=/data/cookies.txt`
- `GDRIVE_TOKEN_PATH=/data/token.pickle` (കോഡിൽ പിന്തുണയുള്ള path)
YouTube/Instagram cookie path-ുകൾക്കായി നിലവിലെ code-ന്റെ default filename lookup ഉപയോഗിക്കുന്നുവെങ്കിൽ, Volume-ന്റെ mount path-ൽ ആ പേരിലുള്ള ഫയലുകൾ ലഭ്യമാക്കണം. Credentials ഇല്ലെങ്കിൽ ആ authentication ആശ്രയിക്കുന്ന downloads പ്രവർത്തിക്കണമെന്നില്ല.

## 4. Deploy പരിശോധിക്കുക
Deploy കഴിഞ്ഞ് Railway → Deployments → View Logs തുറക്കുക. Bot startup വിജയിച്ചിട്ടുണ്ടോ പരിശോധിക്കുക. Service-ന്റെ health endpoint `PORT` ഉപയോഗിച്ച് പ്രവർത്തിക്കുന്നു.

## സുരക്ഷാ മുന്നറിയിപ്പ്
നിങ്ങൾ നൽകിയ ZIP-ൽ Telegram bot token, API hash, MongoDB URI, GoFile token, cookie/session/Google credentials എന്നിവ plain text ആയി ഉണ്ടായിരുന്നു. അവ ഇവിടെ നിന്ന് വീണ്ടും ഉപയോഗിക്കരുത്. **BotFather-ൽ bot token revoke ചെയ്ത് പുതിയത് സൃഷ്ടിക്കുക; MongoDB credentials/password rotate ചെയ്യുക; GoFile token revoke/replace ചെയ്യുക; ബന്ധപ്പെട്ട login sessions/cookies പുതുക്കുക.** പഴയ secrets GitHub-ൽ ഒരിക്കലും commit ചെയ്യരുത്. GitHub repository Private ആക്കുക.

## ശ്രദ്ധിക്കുക
Railway അക്കൗണ്ടിൽ GitHub connect ചെയ്ത് Variables ചേർത്ത് Deploy ചെയ്യേണ്ട ഘട്ടം ഉപയോക്താവിന്റെ അക്കൗണ്ടിൽ പൂർത്തിയാക്കേണ്ടതാണ്; ഈ ZIP മാത്രം കൊണ്ട് live deployment നടന്നതായി അർത്ഥമില്ല.
