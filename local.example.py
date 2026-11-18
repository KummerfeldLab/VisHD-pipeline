"""Per-machine data paths. Copy to local.py and edit; local.py is not committed."""

from pathlib import Path

# Directory of <sample>_bladed.parquet position files
bladed_d = Path("/path/to/bladed")

# Directory holding one spaceranger output directory per sample
spaceranger_outputs_dir = Path("/path/to/spaceranger_outputs")
