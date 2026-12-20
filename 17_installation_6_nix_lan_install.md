# Test a NixOS build from the Dulwich LAN repository

For regular installation, see [Install TFC on NixOS](17_installation_5_nixos.md).

## TL;DR

1. Publish a development release containing `install/os_specific/nix_os/tfc.nix` with the existing TFC LAN release workflow. Copy the full commit ID printed by the publishing command.
2. On a NixOS 26.11 desktop test VM, use the smoke test below with that commit ID. The VM needs access to the Dulwich server and the Nix caches or dependency sources used by its Nixpkgs channel.
3. To test system installation, import the module below, run `sudo nixos-rebuild test`, and launch **TFC-Local-Test** from the desktop menu.

Use the commit ID from the publishing machine. The LAN URL uses plain HTTP. Use a disposable VM and test data for this development workflow.

## Build and smoke-test the LAN release

Set `TFC_REV` to the published commit ID. Change `TFC_LAN_URL` if your Dulwich server uses a different address.

```bash
(
  set -euo pipefail

  TFC_LAN_URL='http://192.168.1.8:5002/maqp/tfc.git'
  TFC_REV='PASTE_FULL_PUBLISHED_COMMIT_ID_HERE'

  if [[ ! "$TFC_REV" =~ ^[0-9a-f]{40}$ ]]; then
    printf 'Set TFC_REV to the full commit ID printed by the LAN publisher.\n' >&2
    exit 1
  fi

  tfc_package="$(nix-build --no-out-link --argstr url "$TFC_LAN_URL" --argstr rev "$TFC_REV" -E '
    { url, rev }:
    let
      pkgs = import <nixpkgs> {};
      source = builtins.fetchGit {
        inherit url rev;
        ref = "master";
      };
    in
    pkgs.callPackage "${source}/install/os_specific/nix_os/package.nix" { role = "local-test"; }
  ')"

  QT_QPA_PLATFORM=offscreen "$tfc_package/bin/tfc-local-test" --launch-test
)
```

The script uses the VM's `<nixpkgs>` channel and opens the three program panes offscreen, then exits without logging in. If the package path is missing, check that the published commit includes the NixOS files.

## Test installation through the NixOS module

On a channel-based NixOS test VM, save this as `/etc/nixos/tfc-lan.nix`. Use the same LAN URL and commit ID as above.

```nix
let
  source = builtins.fetchGit {
    url = "http://192.168.1.8:5002/maqp/tfc.git";
    ref = "master";
    rev = "PASTE_FULL_PUBLISHED_COMMIT_ID_HERE";
  };
in
{
  imports = [ "${source}/install/os_specific/nix_os/tfc.nix" ];

  programs.tfc = {
    enable = true;
    role = "local-test";
  };
}
```

Add `./tfc-lan.nix` to the existing `imports` list in `/etc/nixos/configuration.nix`, then activate it for the current boot.

```bash
sudo nixos-rebuild test
```

Open **TFC-Local-Test** or run `tfc-local-test` from the desktop session. You can also set `role` to `transmitter`, `receiver`, or `relay` to exercise those launchers separately. The `test` action leaves the boot default in place. [NixOS manual](https://nixos.org/manual/nixos/stable/#sec-changing-config)
