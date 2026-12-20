#!/usr/bin/env python3
import argparse
import re
from pathlib import Path
from typing import Iterable, Set
from urllib.parse import unquote, urlsplit


IMAGE_EXTENSIONS = {
    ".png",
    ".jpg",
    ".jpeg",
    ".gif",
    ".webp",
    ".svg",
    ".ico",
    ".bmp",
    ".tif",
    ".tiff",
    ".apng",
    ".avif",
}

EXCLUDED_FILENAMES = {
    "favicon.ico",
}

ATTR_URL_RE = re.compile(
    r"""(?ix)
    \b(?:src|href|poster|data-src|data-original)\s*=\s*
    (?:
        "([^"]+)"
      | '([^']+)'
      | ([^\s"'<>]+)
    )
    """
)
SRCSET_RE = re.compile(r"""(?ix)\bsrcset\s*=\s*(?:"([^"]+)"|'([^']+)'|([^\s"'<>]+))""")
CSS_URL_RE = re.compile(r"""(?ix)url\(\s*(?:"([^"]+)"|'([^']+)'|([^)]+))\s*\)""")


def _iter_html_files(html_dir: Path) -> Iterable[Path]:
    for pattern in ("*.html", "*.htm"):
        yield from html_dir.rglob(pattern)


def _normalize_ref(ref: str, html_file: Path, pics_dir: Path) -> Path | None:
    ref = ref.strip()
    if not ref:
        return None

    lower = ref.lower()
    if lower.startswith(("http://", "https://", "data:", "mailto:", "javascript:", "#")):
        return None

    split = urlsplit(ref)
    ref_path = unquote(split.path).strip().replace("\\", "/")
    if not ref_path:
        return None

    candidate = (html_file.parent / ref_path).resolve()
    try:
        candidate.relative_to(pics_dir)
    except ValueError:
        return None
    return candidate


def _extract_refs(text: str) -> Iterable[str]:
    for match in ATTR_URL_RE.finditer(text):
        yield next(group for group in match.groups() if group is not None)

    for match in SRCSET_RE.finditer(text):
        srcset = next(group for group in match.groups() if group is not None)
        for item in srcset.split(","):
            part = item.strip().split()[0] if item.strip() else ""
            if part:
                yield part

    for match in CSS_URL_RE.finditer(text):
        yield next(group for group in match.groups() if group is not None).strip()


def find_referenced_images(html_dir: Path, pics_dir: Path) -> Set[Path]:
    referenced: Set[Path] = set()
    for html_file in _iter_html_files(html_dir):
        text = html_file.read_text(encoding="utf-8", errors="ignore")
        for ref in _extract_refs(text):
            normalized = _normalize_ref(ref, html_file, pics_dir)
            if normalized is not None and normalized.suffix.lower() in IMAGE_EXTENSIONS:
                referenced.add(normalized)
    return referenced


def find_unused_images(pics_dir: Path, referenced: Set[Path]) -> list[Path]:
    all_images = [
        path.resolve()
        for path in pics_dir.rglob("*")
        if path.is_file() and path.suffix.lower() in IMAGE_EXTENSIONS
    ]
    return sorted(
        path
        for path in all_images
        if path not in referenced and path.name.lower() not in EXCLUDED_FILENAMES
    )


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Find (and optionally delete) unreferenced images in a pics folder."
    )
    parser.add_argument(
        "--html-dir",
        default=r"C:\data\discount-prog\web\html",
        help="Folder containing HTML files (default: %(default)s)",
    )
    parser.add_argument(
        "--pics-dir",
        default=r"C:\data\discount-prog\web\html\pics",
        help="Folder containing images to clean up (default: %(default)s)",
    )
    parser.add_argument(
        "--delete",
        action="store_true",
        help="Actually delete unreferenced images. Without this flag, script only reports.",
    )
    args = parser.parse_args()

    html_dir = Path(args.html_dir).resolve()
    pics_dir = Path(args.pics_dir).resolve()

    if not html_dir.exists() or not html_dir.is_dir():
        raise SystemExit(f"HTML folder does not exist or is not a directory: {html_dir}")
    if not pics_dir.exists() or not pics_dir.is_dir():
        raise SystemExit(f"Pics folder does not exist or is not a directory: {pics_dir}")

    referenced = find_referenced_images(html_dir, pics_dir)
    unused = find_unused_images(pics_dir, referenced)

    print(f"Referenced images: {len(referenced)}")
    print(f"Unused images: {len(unused)}")
    for path in unused:
        print(path)

    if args.delete:
        for path in unused:
            path.unlink()
        print(f"Deleted {len(unused)} file(s).")
    else:
        print("Dry run only. Re-run with --delete to remove these files.")


if __name__ == "__main__":
    main()
