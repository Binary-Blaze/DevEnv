{ pkgs, lib, config, inputs, ... }:

{
  # https://devenv.sh/basics/
  env.GREET = "devenv";
  env.REPO = "https://github.com/Binary-Blaze/DevEnv";

  # https://devenv.sh/packages/
  packages = [ 
    pkgs.git
    pkgs.avalonia
    pkgs.dotnetCorePackages.dotnet_9.runtime
    pkgs.dotnetCorePackages.nugetPackageHook
    pkgs.dotnetCorePackages.patchNupkgs
    pkgs.dotnetPackages.NUnit3
    pkgs.dotnetPackages.NUnitConsole
    pkgs.dotnetPackages.NewtonsoftJson
    pkgs.dotnetPackages.Nuget
    pkgs.dotnetbuildhelpers
    pkgs.nuget-to-json
    pkgs.nuget-to-nix
    pkgs.vscode-extensions.ms-dotnettools.csdevkit
    pkgs.vscode-extensions.ms-dotnettools.csharp
    pkgs.vscode-extensions.ms-dotnettools.vscode-dotnet-runtime
    pkgs.vscode-extensions.ms-dotnettools.vscodeintellicode-csharp
    pkgs.vscode-extensions.woberg.godot-dotnet-tools
  ];

  # https://devenv.sh/languages/
  # languages.rust.enable = true;
  languages.dotnet = {
    enable = true;
    package = pkgs.dotnet-sdk_9;
  };

  # https://devenv.sh/processes/
  # processes.cargo-watch.exec = "cargo-watch";

  # https://devenv.sh/services/
  # services.postgres.enable = true;

  # https://devenv.sh/scripts/
  scripts.hello.exec = ''
    echo hello from $GREET
  '';

  enterShell = ''
    hello
    git --version
  '';

  # https://devenv.sh/tasks/
  # tasks = {
  #   "myproj:setup".exec = "mytool build";
  #   "devenv:enterShell".after = [ "myproj:setup" ];
  # };

  # https://devenv.sh/tests/
  enterTest = ''
    echo "Running tests"
    git --version | grep --color=auto "${pkgs.git.version}"
  '';

  # https://devenv.sh/git-hooks/
  # git-hooks.hooks.shellcheck.enable = true;

  # See full reference at https://devenv.sh/reference/options/
}
