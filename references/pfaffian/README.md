# Recovered Pfaffian materials

The handoff for **Evaluate Wick Graph as Pfaffian** identifies the Lang paper
and the three Redstar commits below. The moved working tree also contained a
later numerical prototype. The old cloud attachment list was unavailable.
The additional papers and notes below are related local copies, with no
claim about which of them were uploaded in that session.

| File | Contents |
| --- | --- |
| [arXiv-2411.10395v1.tar](arXiv-2411.10395v1.tar) | Lang, Edwards and Peardon on localized distillation. The Downloads and Contraction-sampling copies matched byte for byte. |
| [0905.2160.tar](0905.2160.tar) | Original distillation paper from the local contraction references. |
| [arXiv-2610.23207v1.tar](arXiv-2610.23207v1.tar) | Wavelet and sampling reference from the same collection. |
| [elemental_reduction.tar.gz](elemental_reduction.tar.gz) | Local notes on conjugation symmetry and reduced meson elemental storage. |
| [arXiv-1011.0024v1.tar](arXiv-1011.0024v1.tar) | QUDA multi-GPU paper from the same work period, retained for reference. |
| [redstar-pfaffian-input.bundle](redstar-pfaffian-input.bundle) | Input histories for the reorganization and new Wick branches. |
| [redstar-pfaffian-full.bundle](redstar-pfaffian-full.bundle) | Complete Redstar history through `ac2bc1b`. |
| [redstar-rge-devel-pfaffian-exact.bundle](redstar-rge-devel-pfaffian-exact.bundle) | Three recovered commits, requiring base `9517a78`. |
| [redstar-10.2.tar.gz](redstar-10.2.tar.gz) | Pre-move distribution from the moved Redstar build, with the version-1 numerical prototype. |

The active [Redstar checkout](../../src/redstar-devel-pfaffian/) contains
`62ee81e` (field expressions and compiler), `2adf3e1` (header and pairing
codec), and `ac2bc1b` (exact elemental sum). All three bundles passed
`git bundle verify` against this checkout. Later local work spans Redstar,
DataLib and Chroma. See the [workspace guide](../../PFAFFIAN.md).

From this directory, verify the copies with `shasum -a 256 -c SHA256SUMS`.
Use `tar tf arXiv-2411.10395v1.tar` to list an archive. The paper archives
are reference materials and are never loaded by either evaluator.

## Shared schedule, 23 December 2026

The [Redstar distribution](2026-12-23/redstar-pfaffian-schedule.tar.gz)
and [DataLib distribution](2026-12-23/datalib-pfaffian-schedule.tar.gz)
include the shared meson schedule from Redstar `05589c4` and DataLib
`e0605a8`. The Redstar archive includes the scheduling and recurrence
guides, two algebra checks and the projected a1 forecast script. Run
`shasum -a 256 -c SHA256SUMS` inside [the dated folder](2026-12-23/).
These archives and the earlier recovered materials are local files.

## Earlier workspace snapshot, 22 December 2026

The [Redstar distribution](current/redstar-10.2.tar.gz) and
[DataLib distribution](current/datalib-0.1.tar.gz) contain the shared
version-2 map implementation. Redstar still needs the matching libraries
built by chromaform.

The [source changes](current/pfaffian-source-changes.tar.gz) collect the
working files for chromaform, Redstar, DataLib and Chroma in their relative
locations. The archive includes a manifest with the base Git object IDs,
file list and SHA-256 digests. It is a set of changed source files for those
checkouts. It omits historical build trees, the large numerical databases
and the other dependencies. Unpack into a fresh directory for inspection
before merging with any newer work.
