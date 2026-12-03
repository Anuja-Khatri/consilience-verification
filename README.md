# An engine for cross-theory claim comparison

**The results and evaluation release of the Consilience engine (v1).**

The Consilience is an engine that checks whether theories from different fields share real structure, not just words. It checks claims and finds where theories agree and where they disagree. This repository is the public record: the locked numbers, the rendered tables, the preregistration pointer, the receipts and the commitment hashes. **The method is withheld and available to reviewers and collaborators on request. See [METHOD_ACCESS.md](METHOD_ACCESS.md).**

## At a glance

- **What it is:** the locked results and tables behind the Consilience v1 release, with receipts and hashes.
- **Why it matters:** comparing theories from different fields is done by hand today, by experts, over months, and the output cannot be re-run or audited. This engine makes each comparison a checkable object with a receipt.
- **Who it is for:** researchers in AI-for-science evaluation and theory comparison.
- **Tested on:** the COGITATE adversarial collaboration's preregistered predictions and a second published key, with permutation nulls. Both results are below, including the one that came out below chance.
- **Preregistration:** [OSF](https://doi.org/10.17605/OSF.IO/5N24M).

Part of [The Consilience](https://theconsilience.io), an independent research program on cross-field scientific discovery. All public repos: [github.com/Anuja-Khatri](https://github.com/Anuja-Khatri).

**All headline numbers below render from one numbers-locked registry snapshot**
(`paper/NUMBERS_LOCK.json`, sha `e9c877812c8c6897…`, 2026-10, instrument v2 / corpus v1) - the same number
appears in every rendered table (numbers lock).

## Headline results

**Agreement checks:**
- Independent cross-check agreement **1.0**; a second independent cross-check **1.0**; machine-checked coverage **0.9842**; **0** consistency violations.
- Statement-level contracts (OSF-preregistered, DOI 10.17605/OSF.IO/5N24M) with a re-extraction noise-floor control: the **negation headline** - explicit negation flips polarity only **0.1765** of the time (the extraction step under-propagates negation; the engine is correct given the inputs). Obfuscation control: recovery gap **0.072** with **12** de-obfuscation leaks (surface obfuscation does not blind the model to theory identity). Two-vendor reliability panel (gpt-4.1 × gemini-3.1-pro-preview): entity κ **0.525** / axis κ **0.503** / polarity PABAK **0.811**.

**Discovery (reported with chance rates and honest negatives):**
- Cross-field re-adjudication (A2): of pairs with a recorded prior tier, **0.8571** downgrade or withdraw under re-typing - a strict audit, not a headline win.
- Held-out key recovery: COGITATE **2 of 3** predictions (revised) but **not significant** against a 1000-key permutation null (p = **0.075**); eLife synergistic-workspace **0 exact / 6 partial of 14** validated rows - below chance (empirical p = **0.981**, n = 1000).
- Unification index (F2): rank stability τ **0.7165** (weight-sensitive, reported).

## What is here

- `paper/` - the v1 write-up, its build, and `NUMBERS_LOCK.json` (the locked snapshot every number draws from).
- `results/registry.json` + `results/registry.schema.json` - the locked metric store (247 metrics) and its store definition.
- `docs/tables/` - the per-task tables rendered from the locked registry.
- `docs/` - the preregistration pointer, corrections log, falsifiability audit, prediction register, and the release scope (`RELEASE.md`).
- `runs/` - per-run manifests and hashes (local paths scrubbed).
- `results/engine_fingerprint.json` - the frozen-engine commitment hash.

The method is **not** in this repository; see [METHOD_ACCESS.md](METHOD_ACCESS.md).

## Verifying the results without the code

The locked registry guarantees identical metric → identical number across every table. The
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
single-class polarity (92 asserts / 3 denies); reference labels are the engine's own post-audit labels, not ground truth;
held-out keys control the prompt, not training data (the obfuscation control is the measured response);
open-weight panel leg deferred (no key). Deeper arms are the v2 release.

## License

Copyright (c) 2026 Anuja Khatri, all rights reserved ([LICENSE](LICENSE)). Earlier
versions were released under their stated licences; those releases are unchanged. For
permission, contact anuja@theconsilience.io. The method is withheld; see
[METHOD_ACCESS.md](METHOD_ACCESS.md).

## Method and data

Method, write-up and data for full replay are available to reviewers and collaborators on request:
anuja@theconsilience.io · Preregistration: DOI 10.17605/OSF.IO/5N24M · Public results and locked registry:
https://github.com/Anuja-Khatri/consilience-verification.
