# Jevil

A newer Minecraft rat that people rent out. There isn't much public info on it, so this
is just notes for now. I haven't taken a sample apart.

I keep what has a source apart from what I'm guessing.

## What has a source

- jarscanner tracks Jevil as its own family. MalwareBazaar has samples tagged
  `jevil, maas, rat`.
- One sample came bundled with a real "Claude Setup" installer.
- It spreads through Minecraft mods, like SilentNet and WeedHack.

## What I'm guessing

- A small loader that downloads the rest later
- It steals Minecraft logins and browser data

I don't know its server, how it stays on a PC, or whether it shares anything with
SilentNet or WeedHack.

## Files

- [`notes/known-facts.md`](notes/known-facts.md): the longer version, with open questions
- [`notes/indicators.md`](notes/indicators.md): indicators and ideas for catching it
- [`rules/jevil_starter.yar`](rules/jevil_starter.yar): a first YARA rule

## Sources

- https://jarscanner.org/docs/changelog
- https://jarscanner.org/docs/verdicts
- https://bazaar.abuse.ch/browse/tag/jevil
- https://bazaar.abuse.ch/sample/f89f12b79f9b76d6b825b02b78494615b7de4c3b3052d870d133e76f21b126de/

Changes are in [CHANGELOG.md](CHANGELOG.md).
