# Jevil: sourced facts and working assumptions

> Public material on Jevil is thin. Sourced facts are marked as such; items that are
> only *inferred* from the wider MaaS pattern are labelled that way. Confirm behaviour
> from your own samples before relying on it.

## Ecosystem context

jarscanner lists Jevil as a distinct MaaS family alongside **Adamrat, Agent77,
BambooWare, Crybound, FunRat, JRat, Silentnet, Stealex, Synapse, and WeedHack**
(sourced). That company tells us what to expect on the detection surface, which overlaps
with the Minecraft MaaS cluster: a mod masquerade, a staged or runtime-fetched payload,
and credential or session collection.

## Delivery pattern

A MalwareBazaar sample tagged `jevil, maas, rat` was **bundled with a legitimate "Claude
Setup" app** (sourced). Wrapping the malicious part in something the user already trusts
lowers suspicion, and is a bundle-inspection point worth watching across the family.

## Working assumptions (*inferred*, not sourced)

- Typical Minecraft MaaS shape: a disguised mod or loader that fetches the next stage at
  runtime.
- Likely collection targets: session tokens, browser data, and stored credentials.
- These are class patterns, not observations from a Jevil sample.

## Detection approach

- Treat the reported SHA-256 in [`indicators.md`](indicators.md) as a precise IOC.
- Look for generic MaaS-Minecraft markers: mod metadata, runtime fetch, and
  credential/session strings.
- Inspect installers that drop unexpected JARs or launch unexpected processes beside a
  legitimate setup application.
- Starter YARA rule: [`../rules/jevil_starter.yar`](../rules/jevil_starter.yar).

## Unresolved questions

- What are the full C2, persistence, and exfiltration behaviours? Public detail is
  missing; confirm from the MalwareBazaar sample or your own detonation.
- Does Jevil share infrastructure (C2, panel) with SilentNet or WeedHack? Currently
  unconfirmed.
