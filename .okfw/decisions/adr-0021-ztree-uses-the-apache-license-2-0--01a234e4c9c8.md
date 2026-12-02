---
x-okfw-id: "01a234e4-c9c8-75ed-8581-0dad8ee4af5a"
title: "ADR-0021: ztree uses the Apache License 2.0"
type: "ADR"
tags:
  - "adr"
  - "license"
x-okfw-created: "2026-12-01T21:55:38-06:00"
x-okfw-timestamp: "2026-12-01T21:55:38-06:00"
description: "The code of ztree gets the Apache License 2.0 in LICENSE, and the vendored grammars and runtime in third_party keep their MIT licenses."
---

# ADR-0021: ztree uses the Apache License 2.0

**Status:** Accepted
**Date:** 2026-12-01
**Source:** User decision on 2026-12-01. ADR-0018 of lexiscope selects the same license, and lexiscope links `libztree.a` into each binary.

## Context
- The repository had no `LICENSE` file, so a user had no right to copy or change ztree.
- lexiscope uses the Apache License 2.0 and links `libztree.a` into each binary. semscope reads trees through the same C ABI.
- `third_party/` holds the vendored grammars and the reference runtime. Each of them has its own MIT `LICENSE` file. `libztree.a` contains the code of the grammars. The reference runtime goes only into the oracle of the tests.
- The Zig standard library uses the MIT license.

## Decision
- `LICENSE` holds the text of the Apache License 2.0, without changes. Its SHA-256 is `cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30`, the hash of `LICENSE-2.0.txt` from apache.org.
- The license applies to the code of ztree: `src/`, `include/`, `bindings/`, `tools/`, `tests/` and the build files.
- `third_party/` keeps its MIT licenses. Do not change them.
- The Go binding in `bindings/go/` has no separate `LICENSE`. The `LICENSE` at the root of the repository applies to it.

## Consequences
- A user can use, copy, change and distribute ztree under the terms of the Apache License 2.0, with its patent grant.
- The MIT licenses of the grammars fit the Apache License 2.0.
- A binary that contains `libztree.a`, for example a lexiscope release, contains MIT code of the grammars. Each copy of that code needs its copyright notice and its license text. A binary release must give the MIT notices of `third_party/grammars/` with the binary.

## Alternatives considered
- **MIT, as the grammars use.** Rejected: the user selected Apache-2.0, as for lexiscope. Apache-2.0 also has an explicit patent grant.
- **No license.** Rejected: without a license, lexiscope and semscope have no clear terms to distribute `libztree.a`.

## Related
- [ADR-0002](/decisions/adr-0002-zig-0-17-1-the-standard-library-and-vendored-c-grammars--01a1e96b8f06.md)
- [ADR-0007](/decisions/adr-0007-ztree-is-the-tree-sitter-service-of-lexis-and-semscope--01a1ef926073.md)
