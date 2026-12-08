# Copy Folder Weekly Housekeeping Rule

Keep the `copy/` directory clean and free of stale single-post drafts.

- **Cadence**: Once per week (on Monday or on the first `copy/` task of a new week).
- **Action**: Delete top-level `copy/YYYY-MM-DD-*.md` files from the **previous calendar week or older** (>7 days old) once published or queued.
- **Strict Exclusions (Never Delete)**:
  - Evergreen subfolders and their contents (`copy/lead-magnets/`, `copy/course-blueprints/`, `copy/templates/`).
  - Current-week `.md` files (`date >= Monday of the current week`).
  - Any upcoming draft not yet published or uploaded to your publish queue.
- **Transparency**: Always list the deleted filenames after running cleanup.
