# Railway Deployment (Malayalam)

ഈ ZIP-ൽ ഉള്ള നിലവിലെ `bot.py` ആണ് Railway-ൽ start ചെയ്യുന്നത്. നിലവിലുള്ള bot modules/handlers മാറ്റിയിട്ടില്ല.

## Deploy ചെയ്യുന്നത്

1. ഈ project ഒരു **Private GitHub repository**-ലേക്ക് push ചെയ്യുക.
2. Railway-ൽ New Project → Deploy from GitHub Repo തിരഞ്ഞെടുക്കുക.
3. ഈ repository തിരഞ്ഞെടുക്കുക. Railway `Dockerfile` ഉപയോഗിച്ച് image build ചെയ്യും.
4. Railway service → Variables എന്നിടത്ത് താഴെയുള്ള variables ചേർക്കുക.
5. Deploy/ redeploy ചെയ്യുക. Logs-ൽ `Bot Started Successfully` പരിശോധിക്കുക.

## ആവശ്യമായ Variables

| Variable | എന്തിനാണ് |
|---|---|
| `API_ID` | Telegram API ID |
| `API_HASH` | Telegram API Hash |
| `BOT_TOKEN` | @BotFather bot token |
| `DATABASE_URI` | MongoDB connection URI; users database-ന് ആവശ്യമാണ് |

## നിലവിലെ കോഡ് വായിക്കുന്ന ഐച്ഛിക Variables

| Variable | നിലവിലെ default / ഉപയോഗം |
|---|---|
| `DATABASE_NAME` | `AnujithBotDB` |
| `LOG_CHANNEL_ID` | `-1004441596603` |
| `ALLOWED_GROUP_ID` | `0` |
| `ADMIN_IDS` | അധിക admin ID-കൾ comma-separated ആയി |
| `REFERAL_COUNT` | `20` |
| `REFERAL_PREMEIUM_TIME` | `1month` |
| `PAYMENT_QR` | നിലവിലെ ImgBB URL |
| `PAYMENT_TEXT` | നിലവിലെ payment message |
| `OWNER_USERNAME` | `Allu_Otts_Support` |
| `PORT` | Railway നൽകുന്ന port; നിലവിലെ web health endpoint ഇത് ഉപയോഗിക്കുന്നു |
| `DATABASE_CHANNEL_ID` | `leech.py`-യിലെ fallback `-1004396122384` |
| `JIOHOTSTAR_COOKIES` | JioHotstar cookie file-ന്റെ path |
| `GOFILE_TOKEN` | GoFile token (ഉപയോഗിക്കുന്നുവെങ്കിൽ) |
| `GOFILE_FOLDER_ID` | GoFile folder ID (ഉപയോഗിക്കുന്നുവെങ്കിൽ) |
| `GOFILE_PROXY` | GoFile proxy (ഉപയോഗിക്കുന്നുവെങ്കിൽ) |
| `GOFILE_IMPERSONATE` | `chrome` |
| `GOFILE_BANNER_PATH`, `GOFILE_BANNER_IMAGE`, `GOFILE_BANNER_URL` | GoFile banner-ിനുള്ള നിലവിലെ alternatives |
| `GOFILE_LOG_CHANNEL_ID` | GoFile log channel |
| `GDRIVE_TOKEN_PATH`, `GOOGLE_DRIVE_TOKEN_PATH` | Google Drive token file path alternatives |
| `GDRIVE_BANNER_PATH`, `GDRIVE_BANNER_IMAGE`, `GDRIVE_BANNER_URL` | Google Drive banner-ിനുള്ള alternatives |
| `GDRIVE_LOG_CHANNEL_ID` | Google Drive log channel |
| `GDRIVE_FOLDER_ID`, `GOOGLE_DRIVE_FOLDER_ID` | Google Drive folder ID alternatives |
| `CONFIG_DIR` | GoFile tracking data directory; default `/config` |

## പ്രധാന കുറിപ്പുകൾ

- ഈ project `config.yaml` വായിക്കുന്നില്ല; `bot.py`/modules `os.environ` വഴി environment variables വായിക്കുന്നു. അതിനാൽ screenshot-ലുള്ള YAML format പകർത്തി പുതിയ config loader ചേർത്തിട്ടില്ല.
- `DATABASE_URI`-ൽ MongoDB connection string നൽകണം. MongoDB service/Atlas database സജ്ജമാക്കാതെ database feature പ്രവർത്തിക്കില്ല.
- `cookies.txt`, `youtube_cookies.txt`, `instagram_com_cookies.txt`, `token.pickle`, `credentials.json` എന്നിവ project-ൽ നിലവിലുള്ള ഫയലുകളാണ്. ZIP-ൽ നിന്ന് നീക്കിയിട്ടില്ല; ചില downloader/Google Drive features ഇവയെ ആശ്രയിക്കുന്നു. Private repository മാത്രം ഉപയോഗിക്കുക.
- ഈ ZIP-ൽ secrets/session വിവരങ്ങൾ ഉണ്ടായേക്കാം. ഇവ മുമ്പ് public repository-യിൽ പോയിട്ടുണ്ടെങ്കിൽ bot token revoke/replace ചെയ്യുകയും ബന്ധപ്പെട്ട cookies/sessions പുതുക്കുകയും ചെയ്യുക. Credentials GitHub-ൽ commit ചെയ്യാതെ Railway Variables/secure storage ഉപയോഗിക്കുക.
- Railway container filesystem സ്ഥിരമായ storage ആയി കരുതരുത്. GoFile tracker പോലുള്ള restart കഴിഞ്ഞും നിലനിൽക്കേണ്ട ഡാറ്റയ്ക്ക് Railway Volume അല്ലെങ്കിൽ external storage configure ചെയ്യുക.
- Railway-യിലെ deployment ഈ ZIP-ന്റെ build/start configuration ആണ്; വിജയകരമായ live deployment Railway account-ിൽ GitHub connect ചെയ്ത് Variables നൽകുന്നതിന് ശേഷമേ ഉറപ്പാക്കാനാകൂ.
- Termux-ൽ പഴയപോലെ `python bot.py` ഉപയോഗിച്ച് പ്രവർത്തിപ്പിക്കാം; Railway files ചേർത്തത് നിലവിലെ bot Python modules മാറ്റുന്നില്ല.


## config.yaml Support (പുതിയത്)

- `config.yaml` ഇപ്പോൾ optional ആയി project root-ൽ ചേർത്തിട്ടുണ്ട്.
- `bot.py`-യുടെ തുടക്കത്തിൽ YAML വായിച്ച് നിലവിലെ modules ഉപയോഗിക്കുന്ന Environment Variables-ലേക്ക് ആവശ്യമായ values മാറ്റുന്നു.
- Railway Variables-ൽ നൽകിയ value-കൾക്ക് മുൻഗണനയുണ്ട്; അതിനാൽ Railway Variables `config.yaml`-നെ override ചെയ്യും.
- `config.yaml`-ൽ നിങ്ങളുടെ സ്വന്തം API ID, API Hash, Bot Token, MongoDB URI എന്നിവ പൂരിപ്പിക്കാം. അല്ലെങ്കിൽ Railway Variables മാത്രം ഉപയോഗിക്കാം.
- `config.yaml` ഉപയോഗിക്കുമ്പോൾ `PyYAML` dependency `requirements.txt`-ൽ ചേർത്തിട്ടുണ്ട്.
- ഈ YAML loader നിലവിലെ Python feature handlers മാറ്റുന്നില്ല. Screenshot-ലെ എല്ലാ sample fields-ഉം ഈ bot-ൽ നിലവിൽ ഉപയോഗിക്കുന്നതല്ല; ഇവിടെ ചേർത്തത് code-ൽ പിന്തുണയുള്ള configuration-കൾക്കാണ്.
- `CONFIG_FILE` environment variable ഉപയോഗിച്ച് വേറൊരു YAML file path നൽകാം; default `config.yaml` ആണ്.
