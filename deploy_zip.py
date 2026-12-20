#!/usr/bin/env python3
import shutil
from pathlib import Path


HTML_DIR = Path(r"C:\data\discount-prog\web\html")
UPLOADS_DIR = Path(r"C:\uploads")


def main() -> None:
    if not HTML_DIR.is_dir():
        raise NotADirectoryError(f"HTML source directory not found: {HTML_DIR}")

    UPLOADS_DIR.mkdir(parents=True, exist_ok=True)
    archive = UPLOADS_DIR / "html.zip"
    old_archive = UPLOADS_DIR / "html_old.zip"

    if archive.exists():
        old_archive.unlink(missing_ok=True)
        archive.rename(old_archive)

    shutil.make_archive(
        str(archive.with_suffix("")), "zip", root_dir=HTML_DIR.parent, base_dir=HTML_DIR.name
    )
    print(f"Created {archive}")


if __name__ == "__main__":
    main()