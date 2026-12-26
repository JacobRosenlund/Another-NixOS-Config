{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (retroarch.withCores ( cores: with cores; [
      # Atari
      stella      # Atari 2600
      prosystem   # Atari 7800

      # Nintendo
      mesen       # NES
      bsnes       # SNES
      gambatte    # Game Boy
      mgba        # GBA
      mupen64plus # N64
      melonds     # DS
      dolphin     # GameCube / Wii
    ]))
  ];
}
