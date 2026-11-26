{
  # keep-sorted start
  bash,
  dotnetCorePackages,
  lib,
  makeSetupHook,
  # keep-sorted end
}:
makeSetupHook {
  name = "jetbrains-dotnet-backend-hook";
  substitutions = {
    shell = lib.getExe bash;
    dotnet = "${dotnetCorePackages.sdk_10_0-source}/share/dotnet";
  };
  meta.teams = [ lib.teams.jetbrains ];
} ./dotnet-backend-hook.sh
