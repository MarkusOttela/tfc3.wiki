## Local Testing configuration installation

<!--TODO: Update installation screenshots and fix config pics-->

The `Local Testing configuration` is an easy way to simulate a complete TFC system (software and hardware) with just software, on a single Linux OS (Arch/Debian/Fedora). It is mainly intended for users who want to try out the features and study the system before buying TCB-side computers and building the data diode (or before installing 
Qubes and its TFC configuration). If you are only installing TFC to study or test it, you do not have to worry about the warnings below. 

> [!CAUTION]
>**TFC's Local Testing configuration does NOT provide endpoint security!**
>
>If you intend to use Local Testing version of TFC as a replacement for standard messaging apps like Signal or Cwtch, and endpoint security is not a concern for you, make sure to read the [Threat Model of the configuration](0_threat_model_2_protections#local-testing-configuration) first to ensure it's secure enough for your needs.
>
>If you intend to use the Local Testing configuration with users who use the Hardware-isolated version or the Qubes-isolated version, **your lack of endpoint security is the weakest link**. Always notify your contacts about using the Local Testing configuration, so that they know the conversation isn't endpoint secure.


## 1. Operating System Setup

If you intend to use the Local Testing configuration in production, to maximize security:
  * **Select Linux distro that defaults to Wayland** (more info below).
  * **Install the latest version of the OS:** This ensures the OS has the largest amount of bundled security and stability updates.
  * **Enable Full Disk Encryption during installation:** This prevents physical attackers from modifying the OS files by booting another OS on the device.
  * **Update the OS before installing TFC:** This ensures the OS has latest security and stability updates before the adversary knows you're installing TFC. It also prevents situations where TFC's installer gets stuck waiting for the package manager lock to release.

> [!CAUTION]
> The X11 window manager [does not protect](https://theinvisiblethings.blogspot.com/2011/04/linux-security-circus-on-gui-isolation.html) inputs to e.g. TFC Transmitter Program from other user-level applications running in the background. Make sure to run TFC only on operating system that uses the [Wayland compositor](https://en.wikipedia.org/wiki/Wayland_(protocol)).
>
>Examples of OSs that as of November 2026 still use X11 include
>  * Lubuntu 26.04 LTS / 26.10
>  * Xubuntu 26.04 LTS and practically all distros that use Xfce desktop
>  * Ubuntu Kylin 26.04 LTS
>  * Linux Mint 23, 
>  * Linux Mint Debian Edition 7,
>
> If you're unsure about your OS, you can check which one you're running with the following command:<br>
> `echo "$XDG_SESSION_TYPE"`



### 2. Execute the following one-liner in the terminal:

On NixOS, follow the [NixOS installation guide](17_installation_5_nixos) with the `local-test` role.

* Debian/Ubuntu and its derivatives
    
      c="local"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

* Arch Linux and its derivatives

      c="local"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Sy --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget gnupg && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

* Fedora

      c="local"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget gnupg2 -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi


The installer is fully automatic and will notify you when the installation completes. You can then close the installer by hitting any key.

![](https://www.cs.helsinki.fi/u/oottela/wiki/installation/2.png)<br>

### 4. Launch the Local testing configuration
<img src="images/17_installation/local_testing_launcher_options.png" width="20%" align="right">

### Local testing launcher layouts


By right-clicking the local testing launcher, you can select different local testing layouts. 
* Alice, Carol, and Erin open so that the Transmitter and Receiver Programs are on the left side of Relay Program.
* Bob, David, and Frank open so that the Transmitter and Receiver Programs are on the right side of Relay Program.

The (DD) options open the contact's Local Testing configuration with the data diode simulators.

These layouts allow  you to launch separate instances for up to six users using the same operating system. This can be used to simulate conversations between Alice and Bob, as well as testing of TFC group chats.

<br><br><br><br><br><br><br><br><br><br>


#### The default layout

The default layout is `TFC-Local-Test-LR` that has the Transmitter and Receiver Programs on the left side of the Relay Program. The layout of `TFC-Local-Test-RL` is vice versa. These layouts can be used to simulate mirrored hardware setups similar to those in TFC's README rendering.

![](images/17_installation/local_testing_normal.png)<br>


The default local testing layout runs the three main programs that normally run on three separate computers, inside 
Terminator, a tiling terminal emulator. 



#### Data diode simulator layout

The `TFC-Local-Test-DD-LR` and `TFC-Local-Test-DD-RL` layouts run like the default layout, with the exception two 
additional programs called `data diode simulators` are launched. These two programs simulate and visualize data 
transmission through the data diode from the Source Computer to the Networked Computer, and from the Networked Computer 
to the Destination Computer. The tiling terminal emulator places the data diode simulators between Transmitter and Relay 
Program, and between Relay and Receiver Program. It automatically orients the direction of data diode simulator's Tx and 
Rx end depending on whether the user chooses the `LR` or `RL` configuration. Please note that the data diode simulators 
do not provide any of the endpoint security guarantees the hardware data diodes do.

*![](images/17_installation/local_testing_dd_sim.png)<br>*

The rendering below displays the basic differences between the two layouts.

![](images/17_installation/local_testing_config_compare.png)<br>
