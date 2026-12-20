# Qubes-isolated configuration installation

<!--TODO: Take new screenshots after push and update article-->

## About the Qubes configuration

Running TFC on [Qubes](https://www.qubes-os.org/) allows [Xen hypervisor](https://xenproject.org/) based isolation for the TCBs. In `Qubes-isolated configuration`, each TFC program runs on a dedicated Debian 10 virtual machine (VM) called a Qube. The Source and Destination VMs are isolated from the network by the hypervisor, and inter-VM data transfers are handled with [qrexec](https://www.qubes-os.org/doc/qrexec/) RPC calls.

Before installing TFC on Qubes, makes sure to review the [Threat Model of the configuration](0_threat_model_2_protections#qubes-isolated-configuration)  to be sure it's secure enough for your needs.


## 1. Operating System Setup

If you don't already have Qubes,
1. [Check](https://www.qubes-os.org/hcl/) that your computer is compatible,
2. [Download](https://www.qubes-os.org/downloads/) the lastest version of Qubes, 
3. [Verify its signature](https://www.qubes-os.org/security/verifying-signatures/), and 
4. [Install](https://www.qubes-os.org/doc/installation-guide/) Qubes on your computer.


### 2. Update QubesOS

Before installing TFC, you should then update both [dom0](https://doc.qubes-os.org/en/latest/user/advanced-topics/how-to-install-software-in-dom0.html#how-to-update-dom0)
, and 
[Template VMs](https://doc.qubes-os.org/en/latest/user/how-to-guides/how-to-update.html). 

This can be done via `Start Menu` → `⛭-menu` → `Qubes Tools` → `Qubes Update`.


### 4. Create TFC VMs

Create new VMs via `Start Menu` → `⛭-menu` → `Qubes Tools` → `Create New Qube`.

For all three Qubes that you create:

1. From the left-side panel, select Standalone as the Qube type.
2. Enter the per-VM hard coded name specified below, into the field `Name`.
3. Set the color of the VM into the field `Label`.
4. Under `Clone from existing`, select `Template or standalone qube` radio button, and from the drop menu, `Debian 13-xfce`.

The configurations are:
* Source VM 
  * **Name**: TFC-Source
  * **Label**: blue
* Networker VM
  * **Name**: TFC-Networker
  * **Label**: red
* Destination VM
  * **Name**: TFC-Destination
  * **Label**: yellow

> [!Warning]
> The VM names are hard-coded into TFC. Use the **exact same names** for your TFC VMs.


> [!Tip]
> If you're an advanced user, you should increase the amount of RAM and the number of available threads (`VCPUs no.`) for the Source and Destination VMs to allocate more resources for the Argon2 key derivation.


### 5. Open the TFC wiki page anonymously

**5.1.** Open Tor Browser via `Start Menu` → `Apps` → `anon-whonix` → `Tor Browser (AnonDIst)`.

**5.2.** Open [this installation guide](https://github.com/MarkusOttela/tfc3/wiki/17_installation_2_qubes_isolated) in Tor Browser.


### 6. Run the TFC installer one-liner in the TFC VM terminals

For each TFC VM in `Start Menu` → `Apps`, click `Xfce Terminal`. This launches each VM and opens the terminal.

[Copy and paste](https://www.qubes-os.org/doc/copy-paste/) the correct one-liner (below) from the Tor Browser window into the Terminal of the correct VM. You will need to use 

<kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> to copy the one liner from the Whonix VM into the inter-VM clipboard. You can then click the terminal and then <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>V</kbd> to paste the **Protection Key** to target VM. Finally paste it to the terminal by right-clicking the terminal and selecting <kbd>Paste</kbd>.

* TFC-Source

      c="qsrc"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && ( stamp=$(date +%Y%m%d_%H%M%S_%N) && for file in "$p" "$i" "$s"; do if [[ -f "$file" || -L "$file" ]]; then mv -T -- "$file" "${file}_${stamp}" || exit 1; fi; done ) && until ( for file in "$p" "$i" "$s"; do torsocks wget -T 10 -t 1 -q -O "$file" "$u/$file" || exit 1; done ); do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

* TFC-Networker

      c="qnet"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && ( stamp=$(date +%Y%m%d_%H%M%S_%N) && for file in "$p" "$i" "$s"; do if [[ -f "$file" || -L "$file" ]]; then mv -T -- "$file" "${file}_${stamp}" || exit 1; fi; done ) && until ( for file in "$p" "$i" "$s"; do torsocks wget -T 10 -t 1 -q -O "$file" "$u/$file" || exit 1; done ); do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

* TFC-Destination

      c="qdst"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && ( stamp=$(date +%Y%m%d_%H%M%S_%N) && for file in "$p" "$i" "$s"; do if [[ -f "$file" || -L "$file" ]]; then mv -T -- "$file" "${file}_${stamp}" || exit 1; fi; done ) && until ( for file in "$p" "$i" "$s"; do torsocks wget -T 10 -t 1 -q -O "$file" "$u/$file" || exit 1; done ); do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi


> [!Warning]
> Double-check that you copied the correct command into each terminal. This saves time in case you made a mistake and will need to recreate the VM.

 Once you've verified the command, you can press <kbd>Enter</kbd> in each terminal to start the installation for that VM. The rest of the installation is fully automatic and the installer will notify you when the installation completes. You can then close the installer by focusing the VM and hitting any key.

### 7. Create dom0 policy files

The installation of TFC on the three VMs takes a few minutes. In the meantime, you should open the dom0 terminal via 

`Start Menu` → `⛭-menu` → `Other` → `Xfce Terminal`.

and type these two commands into dom0's terminal. These commands set the policies that allow the VMs to talk to one another over qrexec.

    echo "tfc.SourceNetworker * TFC-Source TFC-Networker allow" > /etc/qubes/policy.d/30-tfc-sn.policy
    echo "tfc.NetworkerDestination * TFC-Networker TFC-Destination allow" > /etc/qubes/policy.d/30-tfc-nd.policy


### 8. Disable network from Source and Destination VM

> [!Warning]
> Do not proceed to this step until installation has completed on `TFC-Source` and `TFC-Destination` VMs.

**8.1** Open `Qube Manager` via `Start Menu` → `⛭-menu` → `Qubes Tools` → `Qube Manager`.

**8.2** Repeat following steps for both `TFC-Source` and `TFC-Destination` VMs:

1. In the `Qube Manager`, right-click the VM name and select `Kill`, and click `Yes` in the confirmation dialogue,
2. Right-click the VM name and select `Settings`,
3. In the `Settings` panel, stay on the `Basic` tab, and click the dropdown menu labeled`Net qube`,
4. Select `(none)` in the drop-down menu, and finally,
5. Click `OK` in the bottom right corner.

> [!Caution]
> Remember to also disable networking for `TFC-Destination` VM!



### 9. Setup TFC Launchers

9.1. In the `Qube Manager`, right-click each TFC VM and select `Qube Settings`

9.2. In the settings panel

1. go to the `Applications` tab,
2. press the `Refresh applications` button,
3. select the TFC application,
4. press the `>` button to add TFC to the `Selected` applications list, and
5. Finally, press `OK` to close the AppVM settings.


### 10. Launch TFC
You can now launch TFC from the dedicated launcher under each TFC VM in the Qubes' `Applications` menu.

You can also launch TFC by entering

* `tfc-transmitter` into the `TFC-Source` VM's terminal
* `tfc-receiver`    into the `TFC-Destination` VM's terminal
* `tfc-relay`       into the `TFC-Networker` VM's terminal


>[!Tip]
> During the use, you can save time and effort by using the Qubes' [inter-VM clipboard](https://www.qubes-os.org/doc/copy-paste/) feature to copy values -- that you'd normally need to type by hand -- across VMs in a reasonably secure way.
>
>To stay safe, pay attention to the message on the amount of data copied to the clipboard. It should say
>
>* `87 bytes` for local key decryption key,
>* `56 bytes` for TFC addresses, or
>* `2608 bytes (2.5KiB)` for TFC's hybrid public keys.
>
>This is very important, because if malware would try to jump over the isolation, it is very likely the clipboard 
>would contain different amount of data to fit some malicious payload.
