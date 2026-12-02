---
x-okfw-id: "01a22e26-3449-7340-a40b-8d43d338da88"
title: "ADR-0020: whac scans the work tree and the git history for secret leaks"
type: "ADR"
tags:
  - "adr"
  - "security"
  - "gates"
x-okfw-created: "2026-11-30T14:29:45-06:00"
x-okfw-timestamp: "2026-11-30T14:29:45-06:00"
description: "zmake leaks runs whac on the work tree and on each commit, and .whac/allowlist.cue holds one reviewed fingerprint for each false positive."
---

# ADR-0020: whac scans the work tree and the git history for secret leaks

**Status:** Accepted
**Date:** 2026-11-30
**Source:** A request on 2026-11-30. ADR-0035 of `sshadowforge` and ADR-0021 of `slsa-provenance-writer` do the same.

## Context
No gate of this repository looked for a key, a token or a password in the files or in the history. whac-a-leak (`whac`) is the secret scanner of infrashift.

On 2026-11-30 the first scan of the work tree and of each commit found 12 findings with 4 fingerprints. A person read each line. None is a secret: they are names in code, paths, test fixtures, documented examples or the defaults of a local test stack.

## Decision
- `zmake leaks` runs `whac scan .` and `whac scan --git .`. The second command reads each commit of the history.
- `zmake check` runs the gate.
- `.whac/allowlist.cue` holds one `whac1:` fingerprint for each reviewed false positive, with its reason. `whac allow add` writes it.
- Rotate a real secret and remove it from the history. Do not allowlist it.

## Consequences
- A secret in a file that git tracks or does not ignore fails the gate.
- `whac` must be on `PATH`.

## Alternatives considered
- **An allowlist by path.** Rejected: it hides each future secret in that file too.
- **The work tree only.** Rejected: a secret that a later commit removes stays in the history.
