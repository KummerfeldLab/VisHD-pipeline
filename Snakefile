from pathlib import Path

from VisHD import SEAC
from VisHD_pipeline import local
from VisHD_pipeline import permutation_pipeline as pp


configfile: "config.yaml"


ROOT = Path(config["projectroot"])
SAMPLES = config["samples"]
GENE_DICT = getattr(SEAC, config["gene_panel"])
POSITIONS_DIR = Path(config.get("positions_dir", local.bladed_d))
SPACERANGER_DIR = Path(config.get("spaceranger_dir", local.spaceranger_outputs_dir))


rule all:
    input:
        expand(ROOT / "images/{sample}.png", sample=SAMPLES),


rule image:
    input:
        collated=ROOT / "collated/{sample}.parquet",
        positions=POSITIONS_DIR / "{sample}_bladed.parquet",
    output:
        ROOT / "images/{sample}.png",
    resources:
        runtime=20,
    run:
        # make_annotated_image writes <img_outdir>/<sample>.png
        pp.make_annotated_image(
            wildcards.sample,
            GENE_DICT,
            collated_dir=Path(input.collated).parent,
            img_outdir=Path(output[0]).parent,
            positions_dir=POSITIONS_DIR,
            spaceranger_dir=SPACERANGER_DIR,
        )
