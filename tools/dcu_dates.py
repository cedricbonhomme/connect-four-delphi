"""Print the timestamps embedded in Delphi 4 .dcu files.

Each .dcu stores, as DOS date/time values (local time of the compiling PC):
  - at offset 8: the time the unit was compiled;
  - after each source file name (.pas / .DFM): that file's last-modified time.

Usage: python3 tools/dcu_dates.py *.dcu
"""
import re
import struct
import sys


def dos(v):
    t, d = v & 0xFFFF, v >> 16
    return (f"{(d >> 9) + 1980:04d}-{(d >> 5) & 15:02d}-{d & 31:02d} "
            f"{t >> 11:02d}:{(t >> 5) & 63:02d}:{(t & 31) * 2:02d}")


for f in sys.argv[1:]:
    d = open(f, 'rb').read()
    print(f"{f}: compiled {dos(struct.unpack_from('<I', d, 8)[0])}")
    for m in re.finditer(rb'[pr]([\x05-\x20])([A-Za-z0-9_]+\.(?:pas|DFM))', d):
        if len(m.group(2)) == m.group(1)[0]:
            ts = struct.unpack_from('<I', d, m.end())[0]
            print(f"    {m.group(2).decode():<16} saved {dos(ts)}")
