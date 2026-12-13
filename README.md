# SpinVault — Self-Hosted CD Collection Tracker

A mobile-friendly, single-file CD collection web app (`index.html`) served over HTTPS via Nginx inside a Docker container.

## Features
- **Disc Type**: Track whether each CD is an **Original** or **Copy**.
- **CDDB / MusicBrainz Lookup**: Search releases to populate artist, album, year, label/catalog, genre, tracklist, and cover art.
- **Barcode & Cover Art Scanning**: Scan barcodes or capture/upload cover art on mobile (requires HTTPS for camera access).
- **400-Disc CD Changer & Slot Tracking**: Track changer unit (such as `CDP-M555ESL Left` or `CDP-M555ESL Right`) and slot number (`1-400`), with slot-conflict warnings, filtering, and slot sorting.
- **CSV & JSON Import / Export**: Bulk import CSV files (including Discology exports) and export backups.

## Hosting Locally with Docker (e.g., UGREEN NAS)
1. Clone or copy `Dockerfile`, `docker-compose.yml`, and `index.html` into a folder on your NAS.
2. Start the container:
   ```bash
   docker compose up -d --build
   ```
3. Open `https://<your-nas-ip>:8443` in your browser (accept the self-signed certificate warning on first visit, or place your own `spinvault.crt` and `spinvault.key` in `./certs`).
