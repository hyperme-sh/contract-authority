# Contract authority

Standing engineering, deployment, tagging, and AI workflow rules live in [FyberLabs/infra `AGENTS.md`](https://github.com/FyberLabs/infra/blob/main/AGENTS.md). Product design, architecture, and the feature roadmap live in [hyperme-sh/docs](https://github.com/hyperme-sh/docs) (including the [v0+ design paper](https://github.com/hyperme-sh/docs/blob/main/design/v0-plus-design-paper.md) and [roadmap](https://github.com/hyperme-sh/docs/blob/main/planning/roadmap.md)).

## What this repository owns

This repository holds the durable non-financial organization self-use contract authority. The plane authenticates the person and verifies membership, host ownership, and admission. Do not add billing, payments, AIuditor policy or execution, fake certification, or a successful fallback when authority or storage is unavailable.

## Local development and packaging

Run `bash scripts/check-package.sh`. Source, wheel, and rebuilt sdist must execute the same tests without skips. Preserve the one-hour original expiry across retries.

Private CI for this repository uses the `[self-hosted, linux, x64, debrunner]` runner label when the repository is private.

## Azure runtime publication

Publish the approved runtime version tag with the repository-scoped Writer. Verify the digest that the version tag resolves to after publication.