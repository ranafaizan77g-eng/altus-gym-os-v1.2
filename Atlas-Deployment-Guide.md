# Atlas Gym OS — Current Hosting

Atlas Gym OS is being published on its managed Manus website URL. There is no separate Cloudflare, Vercel, Netlify or VPS setup required to open the site. Use the published website address returned when deployment completes; do not use a development Preview address as the client link.

The website uses its managed persistent database for gym accounts, workspaces, records and uploaded member pictures. The uploaded archive's local database and private operating files were not copied into the hosted site. Start with **Explore a sample gym** for fictional demo data, or create a new workspace for real use.

The user chose not to configure a backup-encryption key. That is not required for the website to run. Encrypted backup/restore and saving WhatsApp provider credentials stay unavailable until the owner chooses to configure the protected key. Normal gym records, member files, login, and manual review/open-in-WhatsApp workflows do not depend on it.

The platform manages the server lifecycle. Visitors do not need to start the task or wake the computer to open the published address. Compute may cold-start automatically after inactivity; this does not turn the published link into a local preview.

See `DEPLOYMENT.md` for the current deployment and operating limits. The repository's archive contained alternate hosting notes; they are not instructions for this site.
