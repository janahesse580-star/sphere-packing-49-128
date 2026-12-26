"""Check the contents listed in SHA256SUMS.txt using only the standard library."""

from pathlib import Path
import hashlib

if not __debug__:
    raise RuntimeError("assertions are required")
base = Path(__file__).resolve().parents[1]
names = set()
for entry in (base / "SHA256SUMS.txt").read_text(encoding="utf-8").splitlines():
    checksum, path = entry.split("  ", 1)
    target = (base / path).resolve()
    assert target.is_relative_to(base) and target.is_file() and path not in names
    assert hashlib.sha256(target.read_bytes()).hexdigest() == checksum, path
    names.add(path)
assert len(names) > 160
print("PASS", len(names), "file hashes")
