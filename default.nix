{ callPackage, writeShellApplication, coreutils, gnugrep, steam-run, vulkan-tools }:

let
  driver = callPackage ./driver.nix { };
in
writeShellApplication {
  name = "petafab-directmesh";
  runtimeInputs = [ coreutils gnugrep steam-run vulkan-tools ];
  runtimeEnv.PETAFAB_DIRECTMESH_ICD = "${driver}/share/vulkan/icd.d/radeon_icd.x86_64.json";
  text = builtins.readFile ./launcher.sh;
  derivationArgs.passthru = { inherit driver; };
}
