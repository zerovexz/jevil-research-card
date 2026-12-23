# Jevil: indicator notes

> Items marked *inferred* describe class patterns to verify against real samples.

## Sourced indicators

| Type | Value | Notes |
| --- | --- | --- |
| SHA-256 | `f89f12b79f9b76d6b825b02b78494615b7de4c3b3052d870d133e76f21b126de` | MalwareBazaar sample bundled with a legitimate "Claude Setup" app (sourced) |
| MalwareBazaar tags | `jevil, maas, rat` | Sourced |
| Family tracker entry | jarscanner `malware_families` | Sourced |
| Related family names | Adamrat, Agent77, BambooWare, Crybound, FunRat, JRat, Silentnet, Stealex, Synapse, WeedHack | Sourced |

## Inferred indicators (validate before use)

| Type | Value | Basis |
| --- | --- | --- |
| Masquerade | Minecraft mod disguise | *inferred* from family pattern |
| Structure | Loader with runtime-fetched Stage 2 | *inferred* from family pattern |
| Collection goals | Session tokens and browser/credential material | *inferred* from family pattern |

## Detection notes

- **Exact-match IOC:** alert on the reported SHA-256.
- **Installer review:** flag setup programs that drop unexpected JARs or start unexpected
  processes beside a known legitimate installer.
- **Behavioural heuristic:** mod metadata combined with runtime fetching and
  credential/session strings.
- **YARA:** use [`../rules/jevil_starter.yar`](../rules/jevil_starter.yar).
