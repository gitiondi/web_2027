from __future__ import annotations

from datetime import datetime
from pathlib import Path
import shutil


SOURCE_DIR = Path(r"c:\data\discount-prog\web\kurs_generator")
TARGET_DIR = Path(r"c:\data\discount-prog\web\html\html-snippets")


def format_ctime(path: Path) -> str:
	return datetime.fromtimestamp(path.stat().st_mtime).strftime("%Y-%m-%d %H:%M:%S")


def should_overwrite(source_file: Path, target_file: Path) -> bool:
	source_ctime = source_file.stat().st_mtime
	source_ctime_text = format_ctime(source_file)

	if not target_file.exists():
		print(f"Target file missing: {target_file.name}")
		print(f"Source last modification date: {source_ctime_text}")
		answer = input("Copy this file to target folder? [y/N]: ").strip().lower()
		return answer in {"y", "yes"}

	target_ctime = target_file.stat().st_mtime
	if source_ctime <= target_ctime:
		return False

	target_ctime_text = format_ctime(target_file)
	print(f"Newer source file detected: {source_file.name}")
	print(f"Source last modification date: {source_ctime_text}")
	print(f"Target last modification date: {target_ctime_text}")
	answer = input("Overwrite target file with source file? [y/N]: ").strip().lower()
	return answer in {"y", "yes"}


def main() -> None:
	if not SOURCE_DIR.exists():
		print(f"Source folder not found: {SOURCE_DIR}")
		return

	if not TARGET_DIR.exists():
		print(f"Target folder not found: {TARGET_DIR}")
		return

	copied_files: list[str] = []
	source_html_files = sorted(SOURCE_DIR.glob("*.html"), key=lambda p: p.name.lower())

	if not source_html_files:
		print("No HTML files found in source folder.")
		return

	for source_file in source_html_files:
		target_file = TARGET_DIR / source_file.name
		if should_overwrite(source_file, target_file):
			shutil.copy2(source_file, target_file)
			copied_files.append(source_file.name)
			print(f"Copied: {source_file.name}")

	print("\nFinished.")
	if copied_files:
		print("Copied files:")
		for file_name in copied_files:
			print(f"- {file_name}")
	else:
		print("No files were copied.")


if __name__ == "__main__":
	main()

