# Publish Queue Configuration (Optional)

> Configure this file if you use Google Drive (or another cloud folder) to stage finished PNGs, MP4s, and `CAPTION.txt` files for mobile posting. Leave blank if you publish directly from local folders.

- **Queue Provider**: `{{QUEUE_PROVIDER}}` *(e.g. Google Drive / Dropbox / Local `publish-queue/`)*
- **Root Folder ID / Path**: `{{QUEUE_FOLDER_ID}}`
- **Folder Naming Convention**: `YYYY-MM-DD-<slug>/`
- **Upload Rules (Zero-Noise)**:
  - Upload ONLY final publish-ready assets (`slide-01.png`..`slide-N.png` or `final.mp4`, `CAPTION.txt`, and any lead-magnet PDF/MD).
  - Never upload raw HTML source files, scratch renders, or `.DS_Store`.
