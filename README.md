# A deterministic, auditable engine for cross-theory claim comparison

**The verification and evaluation release of the Consilience engine (paper v1).**

A language model reads papers and fills in typed claim fields; a deterministic rule-based judge compares
the claims across theories; the judge's verdicts were then cross-checked independently. This repository is
the public record: the locked numbers, the rendered tables, the paper, the preregistration, the receipts
and the commitment hashes. **The method — the judge and its ports, the extraction machinery, the prompt and
dictionary, the probe and calibration sets — is withheld and available to reviewers and collaborators on
request. See [METHOD_ACCESS.md](METHOD_ACCESS.md).**

## At a glance

- **What it is:** the locked results, tables and paper behind the Consilience paper v1, with receipts and hashes.
- **Why it matters:** comparing theories from different fields is done by hand today, by experts, over months, and the output cannot be re-run or audited. This engine makes each comparison a checkable object with a receipt.
- **Who it is for:** researchers in AI-for-science evaluation, neurosymbolic verification and theory comparison.
- **Tested on:** the COGITATE adversarial collaboration's preregistered predictions and a second published key, with permutation nulls. Both results are below, including the one that came out below chance.
- **Read:** the paper on [Zenodo](https://doi.org/10.5281/zenodo.23672883) and the preregistration on [OSF](https://doi.org/10.17605/OSF.IO/5N24M).

Part of [The Consilience](https://theconsilience.io), a verification layer for AI-for-science. All public repos: [github.com/Anuja-Khatri](https://github.com/Anuja-Khatri).

**All headline numbers below render from one numbers-locked registry snapshot**
(`paper/NUMBERS_LOCK.json`, sha `e9c877812c8c6897…`, 2026-10, instrument v2 / corpus v1) — the same number
appears in the paper and in every rendered table (numbers lock).

## Headline results

**Verification (the judge is a transparent, checkable function of typed fields):**
- Independent logic-program verdict equivalence **1.0**; independent SMT congruence **1.0**; machine-checked proof coverage **0.9842**; **0** integrity-constraint violations.
- Statement-level contracts (OSF-preregistered, DOI 10.17605/OSF.IO/5N24M) with a re-extraction noise-floor control: the **negation headline** — explicit negation flips polarity only **0.1765** of the time (the extraction front-end under-propagates negation; the judge is correct given the fields). Obfuscation control: fork-recovery gap **0.072** with **12** de-obfuscation leaks (surface obfuscation does not blind the model to theory identity). Two-vendor reliability panel (gpt-4.1 × gemini-3.1-pro-preview): entity κ **0.525** / axis κ **0.503** / polarity PABAK **0.811**.

**Discovery (reported with chance rates and honest negatives):**
- Cross-field re-adjudication (A2): of pairs with a recorded prior tier, **0.8571** downgrade or withdraw under re-typing — a strict audit, not a headline win.
- Held-out key recovery: COGITATE **2 of 3** predictions (revised) but **not significant** against a 1000-key permutation null (p = **0.075**); eLife synergistic-workspace **0 exact / 6 partial of 14** validated rows — below chance (empirical p = **0.981**, n = 1000).
- Unification index (F2): rank stability τ **0.7165** (weight-sensitive, reported).

## What is here

- `paper/` — Paper 1 (`P1.md`), the arXiv build, and `NUMBERS_LOCK.json` (the locked snapshot every number draws from).
- `results/registry.json` + `results/registry.schema.json` — the locked metric store (247 metrics) and its schema.
- `docs/tables/` — the per-task tables rendered from the locked registry.
- `docs/` — the preregistration pointer, corrections log, falsifiability audit, prediction register, and the release scope (`RELEASE.md`).
- `runs/` — per-run manifests and hashes (local paths scrubbed).
- `results/engine_fingerprint.json` — the frozen-engine commitment hash.

The method (the judge, the ports, the extraction machinery, the prompt, the dictionary, the probe and calibration sets) is **not** in this repository; see [METHOD_ACCESS.md](METHOD_ACCESS.md).

## Verifying the results without the code

The locked registry guarantees identical metric → identical number across the paper and every table. The
commitment hashes (in [METHOD_ACCESS.md](METHOD_ACCESS.md) and `results/engine_fingerprint.json`) let a
reviewer confirm later that the withheld method matches what produced these numbers. The preregistration
(DOI 10.17605/OSF.IO/5N24M) was fixed before the runs. **Code and data for full replay are available to
reviewers and collaborators on request.**

## Public release scope

This mirror excludes the held-out answer keys and key text, the obfuscation maps, review/annotation
packets, all corpus input PDFs, and secrets and local caches. Headline numbers inject only from the locked
registry snapshot. See [docs/RELEASE.md](docs/RELEASE.md).

## Limitations (headline)

Small corpus (95 claims, 6 theories); single-pass extraction noise floor (stability **0.25**); near
single-class polarity (92 asserts / 3 denies); reference labels are judge-after-audit, not ground truth;
held-out keys control the prompt, not training data (the obfuscation control is the measured response);
open-weight panel leg deferred (no key). Deeper arms are paper v2.

## License

Copyright (c) 2026 Anuja Khatri, all rights reserved ([LICENSE](LICENSE)). Earlier
versions were released under their stated licences; those releases are unchanged. For
permission, contact anuja@theconsilience.io. The method is withheld; see
[METHOD_ACCESS.md](METHOD_ACCESS.md).

## Citation

Khatri, A. (2026). *A deterministic, auditable engine for cross-theory claim comparison: cross-field
discovery with built-in verification* (paper v1). Public results and locked registry:
https://github.com/Anuja-Khatri/consilience-verification · Preregistration: DOI 10.17605/OSF.IO/5N24M.

Method details are available to reviewers and collaborators on request.
