# Jevil — Starter Notes

Original analysis notes on **Jevil**, a newer malware-as-a-service (MaaS) family targeting
Minecraft mods. Public reporting on Jevil is sparse, so this repo records what is known
and a detection approach rather than a deep behavioral teardown.

Written from public reporting; original summary, not a copy of any existing write-up.
Sources credited at the bottom.

## Family snapshot

| Field | Value |
|---|---|
| Type | MaaS RAT / payload family |
| Target | Minecraft mods |
| Notable bundling | One MalwareBazaar sample bundled with a legitimate "Claude Setup" app |
| Tracked alongside | Adamrat, Agent77, BambooWare, Crybound, FunRat, JRat, Silentnet, Stealex, Synapse, WeedHack |

## What is known

- Jevil is tracked as a distinct family by jarscanner and appears under the MalwareBazaar
  tag `jevil, maas, rat`.
- At least one reported sample was **bundled with a legitimate installer** ("Claude
  Setup"), illustrating the bundle-and-ride delivery pattern common to Minecraft MaaS
  families.
- The family sits in the same ecosystem as SilentNet and WeedHack (Minecraft-targeting
  MaaS), so the detection surface overlaps: mod masquerade, runtime payload fetch,
  credential/session collection.

## Repo map

- `notes/known-facts.md` — known facts, ecosystem positioning, detection approach
- `notes/indicators.md` — indicators (including the reported sample hash)
- `rules/jevil_starter.yar` — starter YARA rule

## Sources

- https://jarscanner.org/docs/changelog
- https://jarscanner.org/docs/verdicts
- https://bazaar.abuse.ch/browse/tag/jevil
- https://bazaar.abuse.ch/sample/f89f12b79f9b76d6b825b02b78494615b7de4c3b3052d870d133e76f21b126de/

> Archived starter card; a later commit marks the notes as work in progress.
