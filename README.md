# Jevil Research Card

**Status: work in progress.** Notes are still being collected and revised.

Jevil is a newer Minecraft-targeted malware-as-a-service (MaaS) family. Because public reporting is thin, this repository separates what is actually sourced from what is only a pattern-based guess, and keeps a starter detection rule rather than pretending to a full behavioural teardown.

All content here is an original summary written from public sources, not a copy of an existing write-up. Links are listed at the end.

## Quick facts

- **Family type:** MaaS RAT / payload family.
- **Lure:** Minecraft mods.
- **Delivery example:** one MalwareBazaar sample arrived bundled with a legitimate "Claude Setup" installer.
- **Neighbours in the tracker:** Adamrat, Agent77, BambooWare, Crybound, FunRat, JRat, Silentnet, Stealex, Synapse, WeedHack.

## Confirmed observations

1. jarscanner tracks Jevil as its own family; MalwareBazaar carries samples under the tag `jevil, maas, rat`.
2. A reported sample was shipped alongside a legitimate **"Claude Setup"** application. That is the bundle-and-ride pattern seen across Minecraft MaaS families.
3. Jevil shares an ecosystem with Silentnet and WeedHack, so look for the same surface: a mod masquerade, a payload fetched at runtime, and collection of credentials or session material.

## Inferred (needs sample validation)

- A loader plus runtime-fetched second stage.
- Theft of session tokens and browser or credential data.
- No public detail yet on the C2, persistence, or exfiltration path; confirm against a real sample or detonation.
- Sharing infrastructure with SilentNet or WeedHack is **unconfirmed**.

## What lives where

| File | Contents |
| --- | --- |
| [`notes/known-facts.md`](notes/known-facts.md) | Sourced facts, ecosystem positioning, inferred items, and open questions |
| [`notes/indicators.md`](notes/indicators.md) | Confirmed indicator table plus inferred and detection ideas |
| [`rules/jevil_starter.yar`](rules/jevil_starter.yar) | Starter YARA rule for triage |

## Public sources

- https://jarscanner.org/docs/changelog
- https://jarscanner.org/docs/verdicts
- https://bazaar.abuse.ch/browse/tag/jevil
- https://bazaar.abuse.ch/sample/f89f12b79f9b76d6b825b02b78494615b7de4c3b3052d870d133e76f21b126de/

---

Revision history is kept in [CHANGELOG.md](CHANGELOG.md).
