from VisHD import SEAC
import permutation_pipeline as pp
import polars as pl

configfile: "config.yaml"
ROOT = config["projectroot"]
SAMPLES = config["samples"]
PPR = config["perms_per_run"]
RUNS = range(config["n_runs"])
GENES = SEAC.newSEAC
COLLATED = f"{ROOT}/collated"
IMAGES = f"{ROOT}/images"
POSITIONS = config["positions"]
SPACERANGER = config["spaceranger"]

rule all:
    input: expand(f"{ROOT}/images/{{sample}}.png", sample=SAMPLES)

rule image:
    input: 
        collated=COLLATED / "{sample}.parquet",
        positions=POSITIONS / "{sample}_bladed.parquet}",
    output: touch(f"{ROOT}/images/{{sample}}.done")
    resources: mem_mb=64000, runtime=20
    run:
       pp.make_annotate_image(wildcards.sample, GENES, COLLATED, IMAGES, POSITIONS, SPACERANGER)
