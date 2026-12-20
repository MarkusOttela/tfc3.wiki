# Hardware-isolated configuration installation

<!--TODO: Update screenshots for installer with dark theme-->

> [!CAUTION]
>It's highly recommended that you visit this TCB installation guide through Tor Browser. The installers for TFC download data anonymously through Tor, but that doesn't help if you copy commands from this article without being anonymous first.


> [!NOTE]
>You should select the `hardware-isolated configuration` when the communication must stay secure even if an organized crime group or nation-state actor tries to remotely hack your devices to steal the keys and messages from the endpoints. See the full threat model [here](0_threat_model_2_protections#hardware-isolated-configuration).


## 1. Preparation of hardware

Before installing TFC on the Source/Destination Computers, you must make sure both have been stripped of all devices that malware might use to covertly leak data:

Source and Destination Computers must be **permanently** air-gapped and stripped of hardware that could bypass the isolation.

- Internet connection and wireless (**Source/Destination Computers**):
  * If still connected, immediately turn off or disconnect:
    * **Bluetooth**.
  * Also, unless needed to install TFC, disconnect:
    * **Wi-Fi / WAN** and
    * **Ethernet cable**.

  * Then, if not already done, physically remove the following hardware or, if that is not possible, disable it in BIOS/UEFI:
    * **Bluetooth card** and
    * **NFC reader**.

- Remove/disable hardware that could be used as a covert channel to leak sensitive data from the **Destination Computer**:
  * Cover the **device LEDs** of the computer and its peripherals with thick tape.
  * Disconnect devices that produce **sound/vibration**. This includes, but is not limited to:
    * **Headphones** (reconnect only when viewing received media attachments),
    * **Loudspeakers**,
    * **PC speaker** on the motherboard (that beeps during POST),
    * **Scanners** (reconnect only when importing documents for exfiltration-secure use),
    * **Printers** (reconnect a dedicated printer only when exporting data),
    * **Game controllers**,
    * **Non-SSD disks**,
    * **CD/DVD/BD drives**, and
    * **Fans** (which should be connected to the power supply instead of the motherboard when possible for constant RPM).

- Remove or disable hardware that could be used to spy on the endpoint setup:
  * Remove the **microphone** from the Networked and Destination Computers.
  * Remove the **webcam** from the Networked and Destination Computers (or cover it with thick tape).
  * Do NOT operate a **smartphone** (or even a dumbphone) in the same room as TFC.

The **Ethernet port** should be disabled and the port covered with duct tape after installation completes. If the computer has no Ethernet port, a USB-to-Ethernet adapter should be used. **Wi-Fi** or a **WAN modem (3G/LTE/5G)** can be used in a pinch, provided the chip is removed from the motherboard immediately after installation.


## 2. Preparation of the operating systems

For Source and Destination Computers:
  * **Select a Linux distro that defaults to Wayland** (more info below).
  * **Install the latest version of the OS:** This ensures the OS has the largest number of bundled security and stability updates and reduces the time needed to update the OS, which in turn reduces the time the Source Computer is exposed to the network.
  * **Enable Full Disk Encryption during installation:** This prevents physical attackers from accessing data stored on a seized device.
  * **Update the OS before installing TFC:** This ensures the OS has the latest security and stability updates before the adversary knows you're installing TFC. It also prevents situations where TFC's installer gets stuck waiting for the package manager lock to be released.

>[!Important]
>If you intend to use devices such as printers or scanners on the Source Computer, you will need to install the drivers and check that the devices work properly **before** installing TFC. Once TFC's installation completes, the Source Computer must be immediately air-gapped, so it won't be possible to add devices afterwards. In mission-critical environments, it may not be a bad idea to have a spare printer or two with identical hardware to ensure existing drivers continue to work with future devices too. Driver files can be passed through from the Networked Computer to the Destination Computer, so that is less of a problem.


> [!CAUTION]
> The X11 display server [does not protect](https://theinvisiblethings.blogspot.com/2011/04/linux-security-circus-on-gui-isolation.html) inputs to e.g. the TFC Transmitter Program from other user-level applications running in the background. Make sure to run TFC only on an operating system that uses a [Wayland compositor](https://en.wikipedia.org/wiki/Wayland_(protocol)).
>
>Examples of OSs that, as of November 2026, still use X11 include:
>  * Lubuntu 26.04 LTS / 26.10
>  * Xubuntu 26.04 LTS and practically all distros that use the Xfce desktop
>  * Ubuntu Kylin 26.04 LTS
>  * Linux Mint 23
>  * Linux Mint Debian Edition 7
>
> If you're unsure about your display server, you can check which one you're running with the following command:<br>
> `echo "$XDG_SESSION_TYPE"`


## 3. Execute the installer one-liner in the OS terminal

On NixOS, follow the [NixOS installation guide](17_installation_5_nixos) and select the role for each computer.

* **Source/Destination Computer**<br/><br/>

    * Debian/Ubuntu and their derivatives
    
          c="tcb"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

    * Arch Linux and its derivatives

          c="tcb"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Syu --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget gnupg && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

    * Fedora

          c="tcb"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget gnupg2 -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

    * CentOS

          c="tcb"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf install epel-release -y && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget gnupg2 -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

* **Networked Computer**<br/><br/>

    * Debian/Ubuntu and their derivatives
    
          c="relay"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

    * Arch Linux and its derivatives

          c="relay"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Syu --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget gnupg && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

    * Fedora

          c="relay"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget gnupg2 -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

    * CentOS

          c="relay"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf install epel-release -y && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget gnupg2 -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

    * Tails

          c="tails"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

The installer is mostly automatic. Next, we'll cover the manual steps at the end of installation.

---

Once everything has been downloaded from the network, the TCB configuration installer (Source/Destination Computers) will attempt to bring down the network interfaces of the system. TFC will notify you about this and wait for you to hit a key before continuing. You can confirm that the network connection goes down in the desktop environment, where the network adapter disappears (e.g. Ubuntu in the image below).

>[!Caution]
>**To guarantee the system stays offline, permanently disconnect the Ethernet cable at this point.**

![0_disabled_network.jpg](images/17_installation/0_hw_isolated/0_disabled_network.jpg)

----

For TCB and Relay configurations, the installer will prompt you to insert the USB-to-serial/TTL adapter. If you intend to use a data diode that uses separate USB adapters for serial conversion, you should insert it at this point before pressing <kbd>Enter</kbd>. If you instead use a data diode that relies on the built-in serial interface (more common with older hardware), you only need to press <kbd>Enter</kbd> to proceed. If the interface is not plugged in at this point, serial permissions cannot be set for the session, and you must restart your computer before TFC can use the serial port.
Note that in the case of the Tails configuration, the user `amnesia` is already in the `dialout` group, so no restart is required.

![1_serial_interface_prompt.png](images/17_installation/0_hw_isolated/1_serial_interface_prompt.png)

----

When the installer completes, the TCB configuration installer prompts you to select the role for the device.

![2_device_role_selector.png](images/17_installation/0_hw_isolated/2_device_role_selector.png)

>[!Warning]
>Double-check the device you're installing TFC on before making the selection, as this step deletes the `.desktop` shortcut for the program you select not to use in this step.

---

The installer will notify you when the installation completes. You can then close the installer by hitting any key.

![3_finished_installer.png](images/17_installation/0_hw_isolated/3_finished_installer.png)

## 4. Launch the Transmitter / Receiver / Relay Program

TFC is launched from the `TFC-Transmitter`, `TFC-Receiver`, or `TFC-Relay` launcher, which you can find in the OS-specific app search system or under the `Internet`, `Messaging`, or `Security` submenu of the OS's Applications menu.

![4_launcher.png](images/17_installation/0_hw_isolated/4_launcher.png)
