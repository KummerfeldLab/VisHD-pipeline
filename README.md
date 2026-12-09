# VisHD_pipeline
Python code to run permutation tests of significance of identified regions of senescence.
Houses the pipeline-related code spun off from the VisHD repo.
This pipeline is being merged with CosMX-specific code into the UMNPMSEAC project.
Until UMNPMSEAC is fully realized, the near-term requirements of investigators necessitate code changes that will be made here.

I am also rewriting the piepline around Snakemake instead of submitit.

You can try it yourself using the command snakemake --profile profiles/slurm, but the snakemake conversion is a work-in-progress
