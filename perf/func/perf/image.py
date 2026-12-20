"""Write the shared AXI RAM images and the test type used by XSim."""

import sys
from pathlib import Path

build_dir = Path(sys.argv[1])
bin_name = sys.argv[2] if len(sys.argv) > 2 else "perf.bin"
meta_kind = sys.argv[3] if len(sys.argv) > 3 else "perf"

image = (build_dir / bin_name).read_bytes()
if not 0 < len(image) <= 256 * 1024:
    raise SystemExit("Perf ROM image is empty or exceeds the 256 KiB ROM region")
image += bytes((-len(image)) % 4)

words = [
    int.from_bytes(image[offset : offset + 4], "little")
    for offset in range(0, len(image), 4)
]
(build_dir / "inst_ram.coe").write_text(
    "memory_initialization_radix = 16;\nmemory_initialization_vector =\n"
    + ",\n".join(f"{word:08x}" for word in words)
    + ";\n",
    encoding="ascii",
)
(build_dir / "inst_ram.mif").write_text(
    "".join(f"{word:032b}\n" for word in words), encoding="ascii"
)

(build_dir / "test.meta").write_text(f"{meta_kind}\n", encoding="ascii")
