/*
    Jevil starter rule (archived at rules/jevil_starter.yar)
    Public reporting is limited; tune these strings against real samples before production use.
*/
rule Jevil_MaaS_Minecraft_Starter
{
    meta:
        description = "Starter YARA rule for Jevil-style MaaS Minecraft mod payloads (thin public reporting; tune against samples)"
        author = "zerovexz"
        reference = "Original analysis compiled from public reporting. Validate against your own samples before production use."
        family = "Jevil"
        revision = "2"
    strings:
        $family = "jevil" nocase
        $loader = "fabric" nocase
        $game = "minecraft" nocase
        $sess = "session" nocase
        $cred = "credential" nocase
    condition:
        $family or ($loader and $game) or ($sess and $cred and $game)
}
