# Install TFC on NixOS

[Standard configuration](#standard-configuration) · [Flake configuration](#flake-configuration) · [Apply and launch](#apply-and-launch)

1. Use a NixOS 26.11 desktop with a Wayland session and an account with `sudo` access. Open a terminal and run `echo "$XDG_SESSION_TYPE"` to check that it prints `wayland`. [NixOS installation guide](https://nixos.org/manual/nixos/stable/#sec-installation)
2. Choose a commit on the `master` branch that contains `install/os_specific/nix_os/tfc.nix`. Copy its full commit ID from the commit page. [TFC repository](https://github.com/maqp/tfc)
3. Pick one role per computer. For dedicated computers, follow the [hardware-isolated setup](17_installation_1_hw_isolated.md) for hardware preparation and network isolation. The examples below fetch TFC directly from GitHub.

| Setup | `programs.tfc.role` | Desktop launcher |
|---|---|---|
| Try all three programs on one computer | `local-test` | **TFC-Local-Test** |
| Source Computer | `transmitter` | **TFC-Transmitter** |
| Networked Computer | `relay` | **TFC-Relay** |
| Destination Computer | `receiver` | **TFC-Receiver** |

## Standard configuration

1. Run `sudoedit /etc/nixos/tfc.nix` and save the following. Replace `TFC_COMMIT_ID` and set your chosen role.

   ```nix
   let
     tfc = builtins.fetchGit {
       url = "https://github.com/maqp/tfc.git";
       ref = "refs/heads/master";
       rev = "TFC_COMMIT_ID";
     };
   in
   {
     imports = [ "${tfc}/install/os_specific/nix_os/tfc.nix" ];

     programs.tfc = {
       enable = true;
       role = "local-test";
     };
   }
   ```

2. Run `sudoedit /etc/nixos/configuration.nix` and add `./tfc.nix` to the existing `imports` list.
3. Follow [Apply and launch](#apply-and-launch).

## Flake configuration

1. Add this input to `flake.nix` and replace `TFC_COMMIT_ID`.

   ```nix
   inputs.tfc = {
     url = "github:maqp/tfc/TFC_COMMIT_ID";
     flake = false;
   };
   ```

2. Add `tfc` to the arguments destructured by `outputs`. Add these entries to your host's existing `modules` list and set your chosen role.

   ```nix
   "${tfc}/install/os_specific/nix_os/tfc.nix"
   {
     programs.tfc = {
       enable = true;
       role = "local-test";
     };
   }
   ```

3. Run `nix flake lock` from the directory containing `flake.nix`, then follow [Apply and launch](#apply-and-launch).

## Apply and launch

1. If your setup uses a serial data diode, add `"dialout"` to the desktop user's `users.users.<username>.extraGroups` in your configuration.
2. Run `sudo nixos-rebuild test` to activate TFC for the current boot. With a flake, run `sudo nixos-rebuild test --flake .#HOST` from the flake directory and replace `HOST` with the name under `nixosConfigurations`. [NixOS manual](https://nixos.org/manual/nixos/stable/#sec-changing-config)
3. If you changed the user's groups, log out and back in. Open the launcher from the desktop menu or run `tfc-local-test`, `tfc-transmitter`, `tfc-relay`, or `tfc-receiver` for the installed role.
4. To keep the installation after reboot, repeat your rebuild command with `switch` in place of `test`.

## Optional configuration

- **Offline Help**. For the Transmitter or Local Testing role, clone the wiki with `git clone https://github.com/maqp/tfc.wiki.git`. Copy the Markdown files, `images/`, and `files/` into a `tfc-wiki` directory beside your configuration file. Add `programs.tfc.wikiSource = ./tfc-wiki;`, add the copied files to Git if using a Git-backed flake, and rebuild. The default installation includes the Legal pages.
- **Built-in UART scan**. Set `security.polkit.enable = true;` and `security.polkit.enablePkexecWrapper = true;`, use a desktop session with a polkit authentication agent, and rebuild.

For development builds from a LAN server, see [Test a NixOS build from the LAN repository](17_installation_6_nix_lan_install.md).
