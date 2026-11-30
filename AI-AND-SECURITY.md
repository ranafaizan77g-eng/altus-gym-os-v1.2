# Ask Atlas, Logo studio and private setup

## Try the update

This full release builds on the custom-branding edition. Extract it into a new application folder. Keep your existing data directory, environment settings, reader configuration and original encryption key in their private locations. Take a recoverable backup before upgrading a working installation.

For a local preview with fictional data, use Node.js 22.18 or newer. Run these commands in the extracted folder.

~~~sh
npm ci
npm run start:standalone
~~~

Open **http://127.0.0.1:3000** and select **Explore a sample gym**. If you set PORT, open that port instead. Open preview/ask-atlas.mp4 to watch the real app walkthrough with spoken Urdu and Roman Urdu captions. The archive includes the compiled browser interface. The ordinary npm run build and npm start commands also use the standalone edition in this ZIP. After changing frontend source, run **npm run build:standalone**.

## Keep your real gym private

Open **preview/owner-privacy.png** inside the ZIP for a real sign-in and owner-settings preview. Both images show a fictional local workspace.

Choose **owner-only mode** for a dedicated installation where you are the only person who can sign in. It requires your named account, password and a time-based six-digit code from your authenticator. Staff, other gym owners, public signups, sample workspaces and previously issued team-mode sessions lose access on that installation. If receptionists or trainers need their own logins, keep their operational instance in team mode and grant individual roles. Paired attendance readers, scheduled tasks and enabled message integrations can still perform their configured jobs using their own credentials. Disconnect integrations you do not use. Never share your owner password or phone code. The public sample in the feature preview uses fictional records.

### Windows setup for one owner

1. Use a PC you administer. Turn on BitLocker for the volume that will hold member data and the private keys, wait for full encryption and keep its recovery key in a separate safe place. Use a private Windows account and lock the PC when away. Back up your current installation first.
2. Extract the ZIP into a new folder. Install Node.js 22.18 or newer. Open PowerShell in that folder and run **npm ci** once. For a **new** private gym, run the following command. Replace **myownername** with your actual username.

~~~powershell
.\deployment\Start-PrivateAtlas.ps1 -OwnerUsername myownername -NewWorkspace
~~~

3. Enter the gym name, address, currency, timezone and new owner password when prompted. For Pakistan, use **PKR** and **Asia/Karachi**. The password prompt hides what you type. Open the authenticator seed file named by setup privately on this PC. In your phone authenticator choose **Enter a setup key**, type the value, and select **time based**, 6 digits and 30 seconds. Keep this reusable setup key private. The changing code is what you type on the Atlas sign-in screen.
4. Open **http://127.0.0.1:3000** on this PC. Enter your username, password and current phone code. If you have just used that code, wait for the next one. In **Team & settings → Workspace privacy**, check **Private owner sign-in** and **BitLocker verified**. **Sign out my other devices** revokes your other Atlas sessions. Private sessions expire after 12 hours.
5. On later starts run the same command without **-NewWorkspace**. By default the launcher stores the SQLite database at **%LOCALAPPDATA%\AtlasGymPrivate\data\atlas.sqlite**, member photos and backup archives under **data\files**, and server keys under **secrets**. It attempts to verify both the secret and data volumes before startup. New private folders grant filesystem access to your Windows identity and the operating system. Review permissions of pre-existing folders separately. If Windows cannot confirm BitLocker protection the launcher stops. The regular sample launcher can run without disk verification.

For an **existing** standalone gym, stop its old server and point the launcher at its exact data directory. Preserve its original backup key and copy of the data first. Example for a data directory on drive D:

~~~powershell
.\deployment\Start-PrivateAtlas.ps1 -OwnerUsername myownername -DataDirectory 'D:\GymData' -PrivateDirectory 'D:\AtlasPrivate'
~~~

After enrollment the local data directory records the owner requirement. Starting the same data with a missing owner setting or a different username fails. If local volume encryption verification was required, the setting remains required on subsequent starts. An operator with administrative control of an unlocked machine can read application data or change the software. Think of the owner login as control of human access through Atlas, and of disk encryption as protection for a locked or offline drive. Keep exported spreadsheets, downloaded backups and any photos outside Atlas in protected storage too.

### Managed servers and recovery

- A hosted installation needs its own private database and file store. For standalone MySQL, Atlas stores both rows and file objects in MySQL. Configure storage encryption and backups with the provider, restrict database access to the application, and enable MFA on your hosting and database accounts. A host administrator has privileged access. Use your own encrypted PC if retaining physical control matters.
- For an existing standalone owner, set **ATLAS_PRIVATE_OWNER** to the existing owner username and **ATLAS_OWNER_TOTP_SECRET_FILE** to a path readable by the server service account. Run **npm run owner:init** on the trusted host to enroll the owner, then deploy with those settings persisted. On a **new** installation, also set **ATLAS_OWNER_PASSWORD_FILE** to a single-line secret and set **ATLAS_OWNER_GYM_NAME**, **ATLAS_OWNER_GYM_SLUG**, **ATLAS_OWNER_CURRENCY** and **ATLAS_OWNER_TIMEZONE** for setup. Remove the bootstrap password file or secret after verifying sign-in. The private owner CLI is for the Node server. Workers use protected bindings for an existing named owner and a separately enrolled 160-bit base32 authenticator secret.
- Private-mode standalone MySQL requires TLS certificate and hostname verification. Use **ATLAS_DB_CA_FILE** if your provider uses a private CA. **ATLAS_REQUIRE_ENCRYPTED_STORAGE=1** verifies a local Windows BitLocker or Linux dm-crypt volume. It refuses to start with unverified or hosted storage. On managed hosting, **Workspace privacy** reports storage encryption as unverified by Atlas. Verify the provider's configuration separately. For remote access terminate HTTPS at a trusted proxy, configure **ATLAS_PUBLIC_URL** and keep the internal HTTP port reachable only from that proxy.
- Keep separate offline recovery copies of the **backup encryption key**, **authenticator seed** and **drive recovery key**. Losing the phone can be recovered by importing the same seed into a new authenticator. If a phone or seed is compromised, stop the workspace, replace the authenticator seed in its private mount, run **npm run owner:init**, enroll the new seed and restart. This ends prior owner sessions. If your owner password was exposed, set **ATLAS_OWNER_PASSWORD_FILE** to a separate read-protected file containing the new password, run **npm run owner:init -- --reset-password** on the private server, then remove the temporary secret. Preserve the existing backup encryption key.
- Use a separate, empty target and the original backup key for a restore drill. In the extracted folder set **ATLAS_DATA_DIR** to that new target, **BACKUP_KEY_FILE** to the original private key, and run **npm run restore:local -- path/to/file.agbackup**. Check member records, a photo, balances and history, then validate the owner login. On a restored server, reconfigure server secrets, messaging credentials and reader connections separately. A backup is only useful if it can be restored.
- Reader templates may live in the vendor device or its local SDK storage. The Atlas volume check covers the Atlas data directory. Verify the separate reader PC, adapter, template storage and consent arrangements before using biometrics with members.
- Use **Ask Atlas** in built-in mode to keep the helper entirely inside your installation. Enabling Gemini allows a small vocabulary of predefined topic labels to leave the server. The original question, member names, balances, photos, biometric information, authentication codes and keys stay out of the model request. A request still reveals connection metadata to the provider.

References for setup: [Microsoft BitLocker](https://learn.microsoft.com/windows/security/operating-system-security/data-protection/bitlocker/) · [OWASP storage guidance](https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html) · [Time-based authenticator standard](https://www.rfc-editor.org/rfc/rfc6238).

## Ask about the gym

Choose **Ask Atlas** from the top bar. Pick **English** or **Roman Urdu**. You can ask “Who is inside right now?”, “Kitni fees baqi hai?”, “How much did we collect yesterday?” or “How do I use the attendance station?”. For a specific person enter **member** followed by their exact name or full member number. Repeated names require the number.

Answers come from the currently signed-in gym. Trainers get assigned-member figures and their own visible schedules. Front Desk can see dues under its collection permission. Business-wide financial measures require finance permission. Answers involving money use the gym’s configured currency. Dates use its timezone. A follow-up such as “And yesterday?” can repeat the previous attendance or financial measure.

The assistant covers the member directory, eligibility, expiries, registrations, attendance, renewals, outstanding invoices, net collections, expenses, cash drawer, plans, freeze and absence rules, pending approvals, trainer schedules, currency and integration setup. It also explains all twelve navigation sections. Each answer identifies its source section when the role can open it. Unsupported questions ask you to narrow the request. The helper cannot submit operational changes, send messages or run arbitrary searches against the database.

The product keeps the last twelve turns in the open dialog. Closing it or choosing **Clear chat** clears that view. The application does not write questions or answers to the database or request logs. Operators should leave body logging off in reverse proxies, developer tooling and local model diagnostics. Keep passwords, pairing codes and recovery keys out of chat.

## Generate just a gym logo

1. Sign in with the gym’s settings permission. Select **Ask Atlas → Logo studio**, or open **Team & settings → Gym branding → Logo studio**.
2. Describe a mark, such as “A gold mountain badge for a strength gym”. Pick **Athletic**, **Minimal** or **Classic**, then choose **Generate logos**.
3. Choose one of the three designs. It appears in the existing live branding preview. **PNG** downloads the selected 384 × 384 emblem with transparent edges.
4. Select the workspace theme and optional background watermark. Choose **Save branding** to publish it for this gym. **Discard changes** abandons the draft.

The designer builds emblems from six gym motifs, three frames, colours and your gym’s initials. Each request produces three alternatives. This is an emblem designer with a defined visual vocabulary. It does not produce photographs or general illustrations.

## Free hosted API keys

The built-in helper and PNG designer run immediately. Two optional hosted connections are supported. The app never creates a provider account or supplies a shared API key.

**Gemini for an eligible adult staff deployment**

Google lists free text input and output for Gemini 3.1 Flash-Lite within project limits. It requires API users to be 18 or older and restricts clients directed at or likely to be accessed by under-18s. An adult-operated, staff-only system must meet those conditions before enabling it. Google's unpaid services may use submitted content for product improvement and human review. Atlas keeps its member and financial records on its own server. Google lists Pakistan among its supported regions.

1. An eligible operator creates a key for their own project at https://aistudio.google.com/apikey. Keep the project on the Free tier with billing disabled for zero API spend. Check limits in AI Studio. The same model on a billed project can incur charges.
2. In the **server hosting secret manager**, set **GEMINI_API_KEY**. A standalone server can instead mount a private file and set **GEMINI_API_KEY_FILE**. Configure **ATLAS_AI_PROVIDER=gemini**, **ATLAS_AI_GYM_IDS** with the allowed workspace IDs, and **ATLAS_GEMINI_STAFF** with the allowed adult staff usernames. Use comma-separated values for several entries. Only the combination of an approved user and gym enables the cloud feature. Worker installations use protected bindings.
3. Restart or redeploy the Atlas server. Sign in as an approved owner and open **Team & settings → AI connection → Check Gemini connection**. The check requests Google’s model information without a prompt. It confirms key access separately from actual generation. Then open **Ask Atlas** in that workspace and check the provider label. Ask a guide question such as “How do I record a payment?” or generate a gym logo. **Gemini** under a result means the provider returned usable choices. The built-in label identifies a local answer. Live member and finance queries always stay on the Atlas server.
4. If a key was ever pasted in chat or shared, review project usage and disable or delete that key in AI Studio. Enter its replacement only in the server secret manager. To disable the integration, remove the provider setting and restart. To revoke access, revoke the key in AI Studio. Replacing that AI key leaves the gym’s backup encryption key untouched.

**Personal teen prototype with Hack Club AI**

Hack Club offers free API access for eligible teens aged 18 and under. Use this connection for your own private, fictional prototype on your PC. Its rules limit access to teens, prohibit resale and restrict tools that give other people access. Keep it off customer deployments. Sign in at https://ai.hackclub.com/ and create your own key.

1. Run Atlas locally in a private SQLite installation. Create your own named owner account. The public sample deliberately uses the built-in mode. Add fictional records if you want data to test.
2. Under **Devices & hardware**, copy **Workspace ID for reader setup**. This ID identifies the gym. A reader pairing code is a different secret.
3. Create a private file **.atlas-secrets/hackclub.key** with your provider token as its only line. Keep access limited to your Windows user or server service account. Use your platform’s secure secret entry if available.
4. In PowerShell, replace the two example identifiers with the values from your private workspace.

~~~powershell
$env:ATLAS_AI_PROVIDER="hackclub"
$env:ATLAS_AI_GYM_IDS="your-workspace-id"
$env:ATLAS_AI_DEV_USERNAME="your-local-owner-username"
$env:HACKCLUB_API_KEY_FILE=(Resolve-Path ".atlas-secrets/hackclub.key").Path
npm run start:standalone
~~~

Open http://127.0.0.1:3000 in a browser on your PC, or use the port you configured. Atlas enables this provider only on the standalone loopback configuration with local SQLite, no public origin, and the named owner in the permitted gym. Keep this development instance private, including any reverse proxy or tunnel. The provider’s own dashboard shows usage and current account limits. Rules: https://docs.ai.hackclub.com/guide/rules.html

The server calls one fixed text-model endpoint per provider. A cloud request contains only predefined labels such as **instructions**, **attendance**, **gold**, or **peaks** and a public output schema. No original question, original brief, member name, phone number, photo, biometric data, payment detail, chat transcript or gym ID is included in the provider content. The account key is sent only to its corresponding provider in an authentication header. Returned choices are validated. The logo is drawn to a PNG inside Atlas. There is no paid image-generation endpoint or automatic paid-provider fallback. Quota, timeout, invalid credentials or invalid output fall back to the built-in tools.

Official Gemini references — https://ai.google.dev/gemini-api/docs/pricing · https://ai.google.dev/gemini-api/terms · https://ai.google.dev/gemini-api/docs/api-key · https://ai.google.dev/gemini-api/docs/available-regions


## Optional local AI and costs

The built-in helper uses a local vocabulary index, guided help and authorized queries. The built-in logo designer uses vector drawing. Both operate without an AI subscription or API key. An existing PC can run them. Hosting, storage, electricity and third-party messaging have their own costs.

For neural language interpretation and AI-selected logo designs, install Ollama on the **same host and network namespace as the standalone Atlas server**. Install it from https://ollama.com/download and fetch a supported local model. From a terminal on the server:

~~~sh
ollama pull qwen2.5:1.5b
~~~

On Windows, quit any already-running Ollama tray instance. In one PowerShell window start the local service:

~~~powershell
$env:OLLAMA_NO_CLOUD="1"
ollama serve
~~~

In a second PowerShell window in the Atlas folder start the app:

~~~powershell
$env:ATLAS_AI_MODEL="qwen2.5:1.5b"
npm run start:standalone
~~~

On Linux or macOS set the corresponding environment variables on the Ollama and Atlas services. Keep Ollama bound to its default loopback address. A supported tag may also be qwen2.5:0.5b, qwen2.5:3b or qwen2.5:7b. Larger models require more RAM. A container can use local AI only if it shares a private network namespace with the model process. A hosted Manus application cannot use a scanner PC’s localhost model via this option. The built-in tools work independently on supported Atlas deployments. The Worker runtime also supports the optional Gemini binding.

Public sample gyms always use the built-in tools. Real workspaces can use the configured local model. Standard questions are answered directly. When a question needs interpretation, the server can send its text and the allowed output schema to the local model. For a logo, it sends the brief, style and accent. It never gives the model gym record rows, credentials, a database connection or a tool for changing records. A locally interpreted question still runs through the normal permissions and data calculations. The server validates the returned design choices and the browser draws the PNG. If the model is unreachable or returns an invalid response, the UI labels the built-in fallback. If you supplied a novel question the built-in feature cannot resolve, try a suggested question. Model weights are installed separately.

## Keep keys on the server

- Keep the original **BACKUP_KEY** when updating. It protects encrypted backups and stored provider credentials. Preserve the private key and recovery copies separately from the backup archives. Restore an encrypted backup on a separate empty instance to confirm recovery.
- For a **new standalone installation**, run **npm run secrets:init** in the project folder. It creates independent **.atlas-secrets/backup.key** and **.atlas-secrets/cron.key** and prints only an instruction. Re-running preserves existing key files. For **an existing local SQLite install**, point **ATLAS_DATA_DIR** to the existing private directory first so the initializer can preserve its local recovery key. For an already configured hosted install, mount the original key from your secret manager. An initializer cannot recover a lost key.
- In production, use the host’s secret manager or read-only secret mounts. The standalone server supports **BACKUP_KEY_FILE**, **CRON_SECRET_FILE**, **DATABASE_URL_FILE**, **WHATSAPP_TOKEN_FILE**, **WHATSAPP_APP_SECRET_FILE**, and **WHATSAPP_VERIFY_TOKEN_FILE**. Supply one value source per name. A conflicting value and file or unreadable file produces a startup error. Workers use protected platform bindings. Do not include values in frontend code or public deployment settings.
- For local PowerShell, set the file paths in the same terminal before starting Atlas:

~~~powershell
$env:BACKUP_KEY_FILE=(Resolve-Path ".atlas-secrets/backup.key").Path
$env:CRON_SECRET_FILE=(Resolve-Path ".atlas-secrets/cron.key").Path
npm run start:standalone
~~~

Restrict the data and secret directories to the service account. New keys use owner-only permissions on POSIX systems. On Windows use NTFS permissions, including on recovery copies. Mount secrets read-only in production. Keep access to the server terminal restricted. Each receptionist and trainer should use an individual staff account.

- Public registration creates a gym owner with access to their own gym. It never grants platform-wide administration. Existing administrator assignments are preserved. For standalone SQLite or MySQL, a trusted server operator can grant that role to an existing real owner with **npm run admin:grant -- exact_owner_username**. An operator using managed D1 must make an equivalent explicit change through the platform’s administrative database tooling. Keep this role limited.
- Prefer each gym’s encrypted WhatsApp connection in its settings. To use the server-level WhatsApp account, set **WHATSAPP_GYM_ID** to the exact intended real workspace ID. Unbound global credentials are ignored. Sample gyms cannot inherit this account. Existing deployments using global messaging credentials need this new binding before sending.
- In public deployments set **ATLAS_PUBLIC_URL** to the actual HTTPS origin, terminate TLS at your reverse proxy and keep database/model/reader services on their private interfaces. Keep the operating system and dependencies patched. Limit public account and sample-gym creation at the gateway according to your deployment needs. The container runs under the unprivileged Node account. Mount the data volume writable by that account.
- To rotate a messaging token, replace it in that gym’s integration or its server secret mount and restart the affected service. Revoke the previous token at its issuer. Replacing a backup key by itself can make existing backups and integration credentials unreadable. Plan migration and recovery with the original key before changing it.

The private sign-in and device revocation were exercised in a browser against a temporary SQLite instance. The local server refused to open an owner-locked directory with its private settings removed. The storage check refused the test machine’s unverified volume before creating a database. Windows BitLocker and a live managed MySQL installation require verification on your own host.

Additional checks exercise local SQLite, normal signed-in workflows, sample roles and the Gemini, Hack Club and Ollama request/response contracts using test responses. No live provider key was used. A live model requires the optional installation above. A production host, its TLS, storage access, backups and recovery procedures need deployment-specific verification.

Official references https://ollama.com/pricing · https://docs.ollama.com/faq · https://docs.ollama.com/capabilities/structured-outputs · https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_Cheat_Sheet.html
