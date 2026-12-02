# Method access

This repository is the **verification and evaluation release** of the engine behind Paper 1. It publishes
**what was checked, why, what was found, the limits, the locked numbers and the receipts** — and withholds
the method (the "how").

## What is withheld from this public release

- the judge and its ports: the deterministic judge, the logic-program re-expression and the SMT theory, and the proof objects (previously under `logic/`);
- the extraction and run machinery: the model wrapper, extraction scripts and task drivers (previously under `pipeline/`), including the vendored engine and the frozen dictionary (`pipeline/engine_copy/`, with `vocab/*.yaml` and the answer-key bridges);
- the extraction prompt and the controlled vocabulary (`results/instrument_v2_prompt.txt`, `docs/instrument_v2.md`);
- the probe set, the alignment bench and the corpora (`probe_set/`, `bench/`, `corpora/`);
- the calibration set and the internal dossiers, per-item typed cards and claim-level outputs (`results/a3_dossiers/`, `a4_dossiers/`, `a4_outcomes/`, the per-item `results/*.json`, and the claim files under `runs/`);
- the annotation codebook and the per-item galleries (`docs/wp1/`, `docs/galleries/`).

## What stays public

- the paper and its arXiv build (`paper/`), the locked numbers (`paper/NUMBERS_LOCK.json`);
- the locked metric registry and its schema (`results/registry.json`, `results/registry.schema.json`) and the rendered tables (`docs/tables/`);
- the preregistration pointer, the corrections log, the falsifiability audit and the prediction register (`docs/`);
- the run manifests and hashes under `runs/` (local paths scrubbed);
- the frozen-engine commitment hash (`results/engine_fingerprint.json`).

## Commitment hash

The removed bundle for this repository is committed to:

```
sha256 = af43b6f3e6e99dfee11a1e7ed21f693e96d8997cd4ba1f6da6dc61a2842869d7
```

SHA-256 over the sorted list of `path␠␠sha256(file)` lines for every file removed in the IP-protection
pass of 2026-12-02. Per-file hashes are held privately in
`consilience-docs/docs/ip-protection/REMOVED_MANIFEST.md`. The frozen-engine combined hash in
`results/engine_fingerprint.json` separately lets a reviewer confirm the withheld engine matches what
produced the published numbers.

## How to trust the results without the code

1. the locked registry: identical metric → identical number in the paper and every table;
2. commitment hashes (this file and the engine fingerprint);
3. the preregistration on OSF (DOI 10.17605/OSF.IO/5N24M), fixed before the runs;
4. **full code and data access for reviewers and collaborators on request.**

## Contact

Anuja Khatri — anuja@theconsilience.io

Method details are available to reviewers and collaborators on request.
