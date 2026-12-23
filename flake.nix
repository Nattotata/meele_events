{
  description = "Melee Events - a Warcraft III melee event director and build kit";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # JASS syntax checker, used by `just check`.
    pjass = {
      url = "github:lep/pjass";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # The AMAI bots. The release zip ships the compiled REFORGED scripts
    # (Scripts/REFORGED/*.ai, Blizzard.j) plus the game's common.j/blizzard.j
    # that pjass needs as a prelude.
    amai = {
      url = "https://github.com/SMUnlimited/AMAI/releases/download/3.8.1/AMAI.3.8.1.zip";
      flake = false;
    };
  };

  outputs =
    { self, nixpkgs, pjass, amai }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      eachSystem = nixpkgs.lib.genAttrs systems;
      pkgsFor = system: import nixpkgs { inherit system; };

      # pjass's own test suite trips over file permissions on some tarball
      # filesystems (Error 126); the binary itself is fine.
      mkPjass = system: pjass.packages.${system}.default.overrideAttrs (_: { doCheck = false; });

      # Normalise the release layout into one stable tree:
      #   $out/scripts/{common,elf,human,orc,undead}.ai  + Blizzard.j
      #   $out/jass/{common.j,blizzard.j}                (pjass prelude)
      mkAmai =
        pkgs:
        pkgs.runCommand "amai-reforged" { nativeBuildInputs = [ pkgs.gnused ]; } ''
          mkdir -p $out/scripts $out/jass
          for f in common elf human orc undead; do
            cp ${amai}/Scripts/REFORGED/$f.ai $out/scripts/$f.ai
          done
          cp ${amai}/Scripts/REFORGED/Blizzard.j $out/scripts/Blizzard.j
          cp ${amai}/REFORGED/common.j $out/jass/common.j
          cp ${amai}/REFORGED/blizzard.j $out/jass/blizzard.j

          # Classic (TFT) flavour: bots and the pjass prelude for pre-1.31 clients.
          mkdir -p $out/scripts-tft $out/jass-tft
          for f in common elf human orc undead; do
            cp ${amai}/Scripts/TFT/$f.ai $out/scripts-tft/$f.ai
          done
          cp ${amai}/Scripts/TFT/Blizzard.j $out/scripts-tft/Blizzard.j
          cp ${amai}/TFT/common.j $out/jass-tft/common.j
          cp ${amai}/TFT/blizzard.j $out/jass-tft/blizzard.j

          # AMAI ships with taunts on; keep the bots quiet. The declaration
          # alone is not enough: GlobalSettings.txt is inlined as runtime
          # assignments, and one of them sets chatting = true again.
          sed -i -E \
            's/^([[:space:]]*boolean chatting[[:space:]]*=[[:space:]]*)true/\1false/' \
            $out/scripts/common.ai
          sed -i -E \
            's/^([[:space:]]*)set chatting = true/\1set chatting = false/' \
            $out/scripts/common.ai
          grep -q 'boolean chatting[[:space:]]*= false' $out/scripts/common.ai
          test "$(grep -c 'set chatting = true' $out/scripts/common.ai)" = 0

          # ...including to observers. AMAI talks to observers regardless of
          # `chatting` (DisplayToObservers/…Important); gate those too.
          sed -i -E \
            's/^  if IsPlayerObserver/  if chatting and IsPlayerObserver/' \
            $out/scripts/common.ai
          test "$(grep -c 'if chatting and IsPlayerObserver' $out/scripts/common.ai)" = 2

          # Difficulty remap. The AI's *behaviour* uses a tier one above the
          # lobby choice (capped at HARD): Easy plays like the old Normal,
          # Normal like the old Insane, Insane unchanged. Naming and the chat
          # "Difficulty" keep the lobby value, so you still see Easy when you
          # picked Easy. The income is computed from the real difficulty, so
          # only Insane keeps the doubled income estimate.
          sed -i -E \
            's@^(    integer income_per_mine.*)$@\1\n    integer behaviour               = 2@' \
            $out/scripts/common.ai
          sed -i -E \
            's@^(  set income_per_mine = income_per_mine \* Max\(difficulty - 1, 1\))$@\1\n  set behaviour = Min(difficulty + 1, HARD)@' \
            $out/scripts/common.ai
          sed -i -E \
            '/^function GetUnexactPlayerStrength /,/^endfunction/s/\bdifficulty\b/behaviour/' \
            $out/scripts/common.ai
          sed -i -E \
            '/^function SetBuildUnitExAM /,/^endfunction/s/\bdifficulty\b/behaviour/' \
            $out/scripts/common.ai
          sed -i -E \
            's@,woodFactories\), difficulty\),1\)@,woodFactories), behaviour),1)@' \
            $out/scripts/common.ai
          test "$(grep -c 'set behaviour = Min(difficulty + 1, HARD)' $out/scripts/common.ai)" = 1
          test "$(grep -c 'integer behaviour               = 2' $out/scripts/common.ai)" = 1
          test "$(grep -c 'behaviour),1)' $out/scripts/common.ai)" = 1
          test "$(grep -c 'if behaviour == HARD then' $out/scripts/common.ai)" = 1

          # Creep sooner. AMAI forces an attack decision while the hero is still
          # low on experience (hero_xp < random 50..150), so a low-level army
          # either picks a fight or, with no target, sits at base. Dropping that
          # term makes it creep first and only attack once the hero has levels.
          # (AMAI's own stop_creeping_after_level_5 stays: past level 5 creeps
          # give no experience.)
          sed -i -E \
            's@hero_xp < GetRandomInt\(50,150\) or @@' \
            $out/scripts/common.ai
          test "$(grep -c 'hero_xp < GetRandomInt(50,150)' $out/scripts/common.ai)" = 0
          test "$(grep -c 'if hero_xp > GetRandomInt(300,850)' $out/scripts/common.ai)" = 1

          # Camps AMAI declines because of these bonuses are camps it would
          # actually beat; dropping them lets it start creeping earlier.
          sed -i -E \
            's@^([[:space:]]*)set orange_creep_camp_strength_bonus = [0-9]+@\1set orange_creep_camp_strength_bonus = 0@' \
            $out/scripts/common.ai
          sed -i -E \
            's@^([[:space:]]*)set red_creep_camp_strength_bonus = [0-9]+@\1set red_creep_camp_strength_bonus = 0@' \
            $out/scripts/common.ai
          test "$(grep -c 'set orange_creep_camp_strength_bonus = 0' $out/scripts/common.ai)" = 1
          test "$(grep -c 'set red_creep_camp_strength_bonus = 0' $out/scripts/common.ai)" = 1

          # The "not EASY" gates sit on the aggressive paths - the ally raid, the
          # mega attack and the finishing attack - and on hero targeting. Those
          # are behavioural, so they follow the tier shift: Easy must still raid
          # (that is the old Normal). isNewbie is behavioural too. The name and
          # the chat "Difficulty" keep the lobby value.
          sed -i -E \
            's@\bdifficulty != EASY\b@behaviour != EASY@g' \
            $out/scripts/common.ai
          sed -i -E \
            's@local boolean isNewbie = \(difficulty == EASY\)@local boolean isNewbie = (behaviour == EASY)@' \
            $out/scripts/common.ai
          test "$(grep -c 'difficulty != EASY' $out/scripts/common.ai)" = 0
          test "$(grep -c 'behaviour != EASY' $out/scripts/common.ai)" = 6
          test "$(grep -c 'isNewbie = (behaviour == EASY)' $out/scripts/common.ai)" = 1
        '';
    in
    {
      packages = eachSystem (
        system:
        let
          pkgs = pkgsFor system;
        in
        {
          default = mkAmai pkgs;
          amai = mkAmai pkgs;
          pjass = mkPjass system;
        }
      );

      devShells = eachSystem (
        system:
        let
          pkgs = pkgsFor system;
          amaiReforged = mkAmai pkgs;
          pjassPkg = mkPjass system;
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              just
              smpq
              python3
              perl
              pjassPkg
            ];
            shellHook = ''
              export PJASS=${pjassPkg}/bin/pjass
              export AMAI_SCRIPTS=${amaiReforged}/scripts
              export AMAI_JASS=${amaiReforged}/jass
              echo "Melee Events kit:"
              echo "  AMAI_SCRIPTS = $AMAI_SCRIPTS"
              echo "  AMAI_JASS    = $AMAI_JASS"
              echo "  run: just --list"
            '';
          };
        }
      );

      formatter = eachSystem (system: (pkgsFor system).nixfmt-rfc-style);
    };
}
