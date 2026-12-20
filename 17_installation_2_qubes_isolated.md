# Qubes-isolated configuration installation

<!--TODO: Take new screenshots after push and update article-->

## About the Qubes configuration

Running TFC on [Qubes](https://www.qubes-os.org/) allows [Xen hypervisor](https://xenproject.org/)-based isolation for the TCBs. In the `Qubes-isolated configuration`, each TFC program runs on a dedicated Debian virtual machine (VM) called a Qube. The Source and Destination VMs are isolated from the network by the hypervisor, and inter-VM data transfers are handled with [qrexec](https://www.qubes-os.org/doc/qrexec/) RPC calls.

Before installing TFC on Qubes, make sure to review the [Threat Model of the configuration](0_threat_model_2_protections#qubes-isolated-configuration) to be sure it's secure enough for your needs.


## 1. Operating System Setup

If you don't already have Qubes,
1. [Check](https://www.qubes-os.org/hcl/) that your computer is compatible,
2. [Download](https://www.qubes-os.org/downloads/) the latest version of Qubes,
3. [Verify its signature](https://www.qubes-os.org/security/verifying-signatures/), and
4. [Install](https://www.qubes-os.org/doc/installation-guide/) Qubes on your computer.


## 2. Update Qubes OS

Before installing TFC, you should update both [dom0](https://doc.qubes-os.org/en/latest/user/advanced-topics/how-to-install-software-in-dom0.html#how-to-update-dom0) and
[Template VMs](https://doc.qubes-os.org/en/latest/user/how-to-guides/how-to-update.html).

This can be done via `Start Menu` → `⛭-menu` → `Qubes Tools` → `Qubes Update`.

![0_qubes_update_launch.png](images/17_installation/1_qubes_isolated/0_qubes_update_launch.png)

Next, select the Qubes with updates and press <kbd>Update</kbd>.

![1_qubes_update.png](images/17_installation/1_qubes_isolated/1_qubes_update.png)


## 3. Create TFC VMs

Create new VMs via `Start Menu` → `⛭-menu` → `Qubes Tools` → `Create New Qube`.

![2_create_new_qube.png](images/17_installation/1_qubes_isolated/2_create_new_qube.png)

For all three Qubes that you create:

1. From the left-side panel, select `Standalone` as the Qube type.
2. Enter the per-VM hard-coded name specified in the table below into the `Name` field.
3. Set the color of the VM in the `Label` field.
4. Under `Clone from existing`, select the `Template or standalone qube` radio button and, from the drop-down menu, `Debian 13-xfce`.
5. Press the <kbd>Create new qube</kbd> button.

| VM             | Name              | Label  |
|----------------|-------------------|--------|
| Source VM      | `TFC-Source`      | Blue   |
| Networker VM   | `TFC-Networker`   | Red    |
| Destination VM | `TFC-Destination` | Yellow |

![3_tfc_source_creation.png](images/17_installation/1_qubes_isolated/3_tfc_source_creation.png)

> [!Warning]
> The VM names are hard-coded into TFC. Use the **exact same names** for your TFC VMs.

>[!Warning]
>After creating the first standalone VM, the template will default to the previous VM. You'll have to set it manually to `debian-13-xfce` for each VM.

> [!Tip]
> If you're an advanced user, you should increase the amount of RAM and the number of available threads (`VCPUs no.`) for the Source and Destination VMs to allocate more resources for the Argon2 key derivation.


## 4. Open the TFC wiki page anonymously

**4.1.** Open Tor Browser via `Start Menu` → `Apps` → `anon-whonix` → `Tor Browser (AnonDist)`.

![4_open_tor_browser_in_disposable_vm.png](images/17_installation/1_qubes_isolated/4_open_tor_browser_in_disposable_vm.png)

**4.2.** Open [this installation guide](https://github.com/MarkusOttela/tfc3/wiki/17_installation_2_qubes_isolated) in Tor Browser and scroll down to the one-liners below.

![5_navigate_to_one_liners.png](images/17_installation/1_qubes_isolated/5_navigate_to_one_liners.png)


## 5. Run the TFC installer one-liner in the TFC VM terminals

For each TFC VM in `Start Menu` → `Apps`, click `Xfce Terminal`. This launches each VM and opens the terminal.

![6_open_source_vm_terminal.png](images/17_installation/1_qubes_isolated/6_open_source_vm_terminal.png)

>[!Tip]
>**Copy-pasting the one-liner**<br/>
>Qubes has its own [inter-VM clipboard mechanism](https://www.qubes-os.org/doc/copy-paste/). Here's how to use it:
>1. Select the entire one-liner below by triple-clicking the text.
>2. Press <kbd>Ctrl</kbd>+<kbd>C</kbd> to copy it to the Whonix VM's clipboard.
>3. Press <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> to copy the one-liner from the Whonix VM into the inter-VM clipboard.
>4. Click the terminal of the target VM (`TFC-Source`, `TFC-Networker`, or `TFC-Destination`).
>5. Press <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>V</kbd> to paste the one-liner into the target VM's clipboard.
>6. Right-click the terminal and press `Paste` in the context menu to paste it into the terminal.
>7. Press the <kbd>Enter</kbd> key to run the one-liner.

* TFC-Source

      c="qsrc"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && ( stamp=$(date +%Y%m%d_%H%M%S_%N) && for file in "$p" "$i" "$s"; do if [[ -f "$file" || -L "$file" ]]; then mv -T -- "$file" "${file}_${stamp}" || exit 1; fi; done ) && until ( for file in "$p" "$i" "$s"; do torsocks wget -T 10 -t 1 -q -O "$file" "$u/$file" || exit 1; done ); do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

* TFC-Networker

      c="qnet"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && ( stamp=$(date +%Y%m%d_%H%M%S_%N) && for file in "$p" "$i" "$s"; do if [[ -f "$file" || -L "$file" ]]; then mv -T -- "$file" "${file}_${stamp}" || exit 1; fi; done ) && until ( for file in "$p" "$i" "$s"; do torsocks wget -T 10 -t 1 -q -O "$file" "$u/$file" || exit 1; done ); do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

* TFC-Destination

      c="qdst"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && ( stamp=$(date +%Y%m%d_%H%M%S_%N) && for file in "$p" "$i" "$s"; do if [[ -f "$file" || -L "$file" ]]; then mv -T -- "$file" "${file}_${stamp}" || exit 1; fi; done ) && until ( for file in "$p" "$i" "$s"; do torsocks wget -T 10 -t 1 -q -O "$file" "$u/$file" || exit 1; done ); do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

![7_copied_one_liners.png](images/17_installation/1_qubes_isolated/7_copied_one_liners.png)
<sup>NOTE: The one-liners in the screenshot above are for illustration purposes only and are not up to date. Copy the one-liners from the text blocks above the screenshot instead of attempting to type them from the screenshot.</sup>

> [!Warning]
> Double-check that you copied the correct command into each terminal. This saves time in case you made a mistake and need to recreate the VM.

Once you've verified the command, you can press <kbd>Enter</kbd> in each terminal to start the installation for that VM. The rest of the installation is fully automatic, and the installer will notify you when the installation completes. You can then close the installer by focusing the VM and hitting any key, and press e.g. <kbd>Ctrl</kbd> + <kbd>D</kbd> to close the terminal.


## 6. Create dom0 policy files

The installation of TFC on the three VMs takes a few minutes. In the meantime, you should open the dom0 terminal via

`Start Menu` → `⛭-menu` → `Other` → `Xfce Terminal`.

![8_dom0_terminal_location.png](images/17_installation/1_qubes_isolated/8_dom0_terminal_location.png)

In the `dom0` terminal, type the two commands below. These commands set the policies that allow the VMs to talk to one another over qrexec.

    echo "tfc.SourceNetworker * TFC-Source TFC-Networker allow" > /etc/qubes/policy.d/30-tfc-sn.policy
    echo "tfc.NetworkerDestination * TFC-Networker TFC-Destination allow" > /etc/qubes/policy.d/30-tfc-nd.policy

![9_qrexec_policy_files.png](images/17_installation/1_qubes_isolated/9_qrexec_policy_files.png)

>[!Important]
>Triple-check that the commands are typed correctly before pressing <kbd>Enter</kbd>. TFC's programs cannot communicate with each other if you make typos here. If you're a novice Linux user who made a mistake, see this [tutorial on the 'nano' text editor](https://www.youtube.com/watch?v=DLeATFgGM-A) to see how to edit and fix the file.


## 7. Set VM settings and launchers

> [!Warning]
> Do not proceed to this step until installation has completed on the `TFC-Source` and `TFC-Destination` VMs.

**7.1.** Open `Qube Manager` via `Start Menu` → `⛭-menu` → `Qubes Tools` → `Qube Manager`.

![10_qube_manager_location.png](images/17_installation/1_qubes_isolated/10_qube_manager_location.png)

**7.2.** Repeat the following steps for the VMs:

In the `Qube Manager`, right-click the VM name and select `Settings`.

![11_qube_settings_location.png](images/17_installation/1_qubes_isolated/11_qube_settings_location.png)

For the `TFC-Source` and `TFC-Destination` VMs, set the `Net qube` to `(none)` under the `Basic` tab.

![12_disable_net_qube.png](images/17_installation/1_qubes_isolated/12_disable_net_qube.png)

For all Qubes, under the `Applications` tab,
  1. Press the `Refresh applications` button.
  2. Scroll to the bottom of the `All available applications` list.
  3. Select the TFC program in the `All available applications` list (on the left).
  4. Press the `>` button to add TFC to the `Selected` applications list (on the right).
  5. Finally, press `OK` to save changes and close the VM settings.

![13_applications_tab.png](images/17_installation/1_qubes_isolated/13_applications_tab.png)

>[!Caution]
>Double-check at this point that both the `TFC-Source` and `TFC-Destination` VMs have the `Net qube` set to `(none)`. This ensures the VMs that contain secret keys are properly isolated from the internet.
>
>You can also try running `ping 8.8.8.8` in the terminal. You should receive `ping: connect: Network is unreachable`.
>If you instead see messages such as `64 bytes from (8.8.8.8)…`, that means your VM is still connected to the internet, and you need to fix the settings.


## 8. Launch TFC

You can now launch TFC from the dedicated launcher under each TFC VM in the Qubes' `Applications` menu.

![14_launcher_in_menu.png](images/17_installation/1_qubes_isolated/14_launcher_in_menu.png)

You can also launch TFC by entering

* `tfc-transmitter` into the `TFC-Source` VM's terminal
* `tfc-receiver`    into the `TFC-Destination` VM's terminal
* `tfc-relay`       into the `TFC-Networker` VM's terminal

![15_launcher_in_terminal.png](images/17_installation/1_qubes_isolated/15_launcher_in_terminal.png)

When launched, TFC programs attempt to automatically adjust their window sizes and locations to fill the workspace.

![16_qubes_running.png](images/17_installation/1_qubes_isolated/16_qubes_running.png)


>[!Warning]
>During use, you can save time and effort by using Qubes' [inter-VM clipboard](https://www.qubes-os.org/doc/copy-paste/) feature to copy values (that you'd normally need to type by hand) across VMs in a reasonably secure way.
>
>To stay safe, pay attention to the message about the amount of data copied to the clipboard. It should say
>
>* `87 bytes` for the local key decryption key,
>* `56 bytes` for TFC addresses, or
>* `2608 bytes (2.5KiB)` for TFC's hybrid public keys.
>
>This is very important because if malware were to try to jump over the isolation, it is very likely that the clipboard
>would contain a different amount of data to fit some malicious payload.
>
>![17_qubes_clipboard_content.png](images/17_installation/1_qubes_isolated/17_qubes_clipboard_content.png)
