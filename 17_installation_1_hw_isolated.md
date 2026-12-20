# Hardware-isolated configuration installation

<!--TODO: Update screenshots for installer with dark theme-->

> [!CAUTION]
>It's highly recommended you visit this TCB installation guide through Tor Browser. The installers for TFC download data anonymously through Tor, but that doesn't help if you copy commands from this article without being anonymous first.


> [!NOTE]
>You should select the `hardware-isolated configuration` when the communication must stay secure even if an organized crime group or nation state actor tried to remotely hack your devices to steal the keys and messages from the endpoints.See full threat model [here](0_threat_model_2_protections#hardware-isolated-configuration).


## 1. Preparation of hardware

Before installing TFC on Source/Destination Computer, you must make sure both have been stripped from all devices that malware might use to covertly leak data:

Source and Destination computers must be **permanently** airgapped, and stripped of hardware that could bypass the isolation.

- Internet connection and wireless (**Source/Destination Computer**):
  * If still connected, immediately turn off and disconnect:
    * **Wi-Fi / WAN**,
    * **Ethernet cable**, and
    * **Bluetooth**.

  * Then, if not already, physically remove hardware or if not possible, disable from BIOS/UEFI:
    * **Wi-Fi card**,
    * **WAN modem (3G/LTE/5G)**,
    * **Bluetooth card**,
    * **NFC reader**, and

- Remove/disable hardware that could be used as a covert channel to leak sensitive data from **Destination Computer**:
  * Cover the **device LEDs** of the computer and its peripherals with thick tape.
  * Disconnect devices that produce **sound/vibration**. This includes but is not limited to,
    * **Headphones** (re-connect only when viewing received media attachments),
    * **Loudspeakers**,
    * **PC speaker** on motherboard (that beeps on POST)
    * **Scanners** (re-connect only when importing documents for exfiltration secure use),
    * **Printers** (re-connect a dedicated printer only when exporting data),
    * **Game controllers**,
    * **Non-SSD disks**,
    * **CD/DVD/BR drives**, and
    * **Fans** (that should be connected to power supply instad of motherboard when possible for constant RPM).

- Remove or disable hardware that could be used to spy on the endpoint setup:
  * Remove the **microphone** from Networker and Destination Computer.
  * Remove the **webcam** from Networker and Destination Computer (or cover with thick tape).
  * Do NOT operate a **smartphone** (or even a dumbphone) in the same room with TFC.


The **Ethernet port** should be disabled and the port covered with duct tape after installation completes. If the computer has no Ethernet port, a USB-to-Ethernet adapter should be used. **Wi-Fi** can be used in a pinch provided the chip is removed from motherboard immediately after installation.

## 2. Preparation of the Operating Systems

For Source and Destination computers
  * **Select Linux distro that defaults to Wayland** (more info below).
  * **Install the latest version of the OS:** This ensures the OS has the largest amount of bundled security and stability updates, and reduces the time to update the OS, which in turn reduces the time Source Computer is exposed to network.
  * **Enable Full Disk Encryption during installation:** This prevents physical attackers from modifying the OS files by booting another OS on the device.
  * **Update the OS before installing TFC:** This ensures the OS has latest security and stability updates before the adversary knows you're installing TFC. It also prevents situations where TFC's installer gets stuck waiting for the package manager lock to release. 

>[!Important]
>If you intend to use devices such as printers or scanners on Source Computer, you will need to install the drivers and check that the device works properly **before** installing TFC. Once TFC's installation completes, the Source Computer must be immediately airgapped so it won't be possible to add devices afterwards. In mission criticial environments, it may not be a bad idea to have a spare printer or two of identical hardware to ensure existing drivers continue work with future devices too. Driver files can be passed through from Networked Computer to Destination Computer, so that is less of a problem. 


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


## 3. Execute the installer one-liner in the OS terminal:

On NixOS, follow the [NixOS installation guide](17_installation_5_nixos) and select the role for each computer.

* Source/Destination Computer

    * Debian/Ubuntu and its derivatives
    
          c="tcb"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

    * Arch Linux and its derivatives

          c="tcb"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Sy --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget gnupg && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

    * Fedora / Cent OS

          c="tcb"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget gnupg2 -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi


* Networked Computer

    * Debian/Ubuntu and its derivatives
    
          c="relay"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

    * Arch Linux and its derivatives

          c="relay"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Sy --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget gnupg && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

    * Fedora / CentOS

          c="relay"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget gnupg2 -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

    * Tails

          c="tails"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

The installer is fully automatic. Once everything has been downloaded from the network, the installer will attempt to turn down the network interfaces of the system. TFC will notify you about this and wait for you to hit a key before continuing. You can confirm the network connection goes down from desktop manager where the network adapter disappears. 

**To guarantee the system stays offline, permanently disconnect the Ethernet cable at this point.** 

![](https://www.cs.helsinki.fi/u/oottela/wiki/installation/0.png)<br>
[Indication of disabled network interface](https://www.cs.helsinki.fi/u/oottela/wiki/installation/0.png)

----

For TCB and Relay configurations, the installer will prompt you to insert the USB-to-serial/TTL adapter. If you intend to use a data diode that uses separate USB adapters for serial conversion, you should insert it at this point before pressing <kbd>Enter</kbd>. If instead you use a data diode that relies on the built-in serial interface (more common with older hardware), you only need to press <kbd>Enter</kbd> to proceed. If the interface is not plugged at this point, serial permissions can not be set for the session, and you must restart your computer before TFC can use the serial port. 
Note that in the case of Tails configuration, the user `amnesia` is already in the dialout group, thus no restart is required.

![](https://www.cs.helsinki.fi/u/oottela/wiki/installation/1.png)<br>
[Indication of disabled network interface](https://www.cs.helsinki.fi/u/oottela/wiki/installation/1.png)

---

For TCB configuration, the installer will at the end ask you to assign the role of Source or Destination Computer for the device. The launcher for the other option is deleted. 

The installer will notify you when the installation completes. You can then close the installer by hitting any key.


### 4. Launch Transmitter / Receiver / Relay Program

TFC is launched from the `TFC-Transmitter` and `TFC-Receiver` launcher which you can 
find in the OS specific app search system, or under the `Internet`, `Messaging`, or `Security` submenu of the OS's 
Applications menu.

![](https://www.cs.helsinki.fi/u/oottela/wiki/installation/launchers_tcb.png)<br>
[Transmitter and Receiver Program launchers](https://www.cs.helsinki.fi/u/oottela/wiki/installation/launchers_tcb.png)

You can find the launcher for Relay Program for Networked Computer the same way.

![](https://www.cs.helsinki.fi/u/oottela/wiki/installation/launcher_relay.png)<br>
[Relay Program launcher](https://www.cs.helsinki.fi/u/oottela/wiki/installation/launcher_relay.png)
