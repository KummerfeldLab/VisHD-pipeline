from VisHD import SEAC
from VisHD_pipeline import permutation_pipeline as pp
from pathlib import Path
import polars as pl

configfile: "config.yaml"

ROOT = Path(config["projectroot"])
SAMPLES = config["samples"]
PPR = config["perms_per_run"]
RUNS = range(config["n_runs"])
GENES = SEAC.newSEAC
COLLATED = ROOT / "collated"
IMAGES = ROOT / "images"
POSITIONS = Path(config["positions"])
SPACERANGER = Path(config["spaceranger"])

rule all:
    input: expand(f"{IMAGES}/{{sample}}.png", sample=SAMPLES)

rule image:
    input: 
        collated=ROOT / "collated/{sample}.parquet",
        positions=POSITIONS / "{sample}_bladed.parquet",
    output:
        ROOT / "images/{sample}.png",
    resources: mem_mb=64000, runtime=20
    run:
         pp.make_annotated_image(
            wildcards.sample,
            GENE_DICT,
            collated_dir=Path(input.collated).parent,
            img_outdir=Path(output[0]).parent,
            positions_dir=POSITIONS_DIR,
            spaceranger_dir=SPACERANGER_DIR,
        )
