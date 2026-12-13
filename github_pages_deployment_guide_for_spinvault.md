# Publishing SpinVault on GitHub Pages

GitHub Pages serves static HTML sites over **HTTPS** for free—which gives your phone camera access for barcode and cover-art scanning and lets you pin SpinVault straight to your home screen.

## Step 1: Verify `index.html` at the Repository Root

1. Open your GitHub repository in a browser and make sure your uploaded file is at the **root** of the repository (not inside a subfolder).

2. Confirm the filename is **`index.html`** (all lowercase). GitHub Pages looks for `index.html` as the default home page.

3. Make sure the file starts directly with `<!DOCTYPE html>` and ends with `</html>` (without extra markdown backtick fences around it).

## Step 2: Turn On GitHub Pages

1. In your repository, click the **Settings** tab near the top.

2. In the left sidebar under **Code and automation**, click **Pages**.

3. Under **Build and deployment → Source**, make sure **Deploy from a branch** is selected.

4. Under **Branch**, choose **`main`** and **`/ (root)`**, then click **Save**.

5. Wait **1–2 minutes** for GitHub to finish building and publishing the site. Refresh the **Pages** settings screen to see the **"Your site is live at..."** message.

## Step 3: Open on Your Phone & Pin to Home Screen

1. Once published, open your live URL:
   `https://<your-username>.github.io/<your-repo-name>/`

2. Open that URL in **Safari** (iPhone) or **Chrome** (Android).

3. Pin it to your home screen for quick one-tap access:

   * **iPhone (Safari):** Tap **Share** → **Add to Home Screen**.

   * **Android (Chrome):** Tap **⋮ (Menu)** → **Add to Home screen** / **Install app**.

## Quick Troubleshooting

* **404 Page Not Found right after saving:** Give GitHub Actions/Pages 1–2 minutes to complete its first build, then hard-refresh.

* **Shows a file list or raw code instead of the app:** Double-check that the file is named `index.html` and sits at `/ (root)` rather than inside a nested folder.

* **Camera doesn't open on phone:** Make sure you are viewing the `https://...github.io/...` URL (not a local file path) and that camera permissions are allowed for your browser.

## Privacy & Who Has Access

* **Published Site (`github.io`):** By default, standard GitHub Pages sites are **publicly accessible on the web** to anyone who has the URL—even if your GitHub repository itself is set to **Private** (on supported GitHub plans). Don't put sensitive or private data inside the `index.html` file itself.

* **Your CD Collection Data:** Your actual CD list, Original/Copy tags, and Left/Right 400-disc changer slot assignments are **not** stored in your GitHub repository or visible to other visitors. They live locally inside each device's browser **`localStorage`**.

* **Backups:** Export **JSON** or **CSV** from **Backup** periodically so you have a copy saved outside your phone browser.