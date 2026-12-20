# TFC - Operational Security (OPSEC) Manual

<center><h3>Read this before proceeding to use TFC.</h3></center>

This article 
  - Helps you check that the endpoint is ready for safe use,
  - Covers the roles of each device and program, and
  - Explains the most vital security principles around them. 

 When you see a <kbd>?</kbd> button on a screen, it means that functionality has its own OPSEC article, that must be read to avoid non-obvious pitfalls.


---

## First Things First: Double-Check The TCB Isolation

**Hardware Isolated Configuration**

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
    * **Ethernet port** (cover the port with duct tape).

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

If you haven't already done these steps, power down **all three computers**, and do not reboot the devices until you have ensured the endpoint devices have been properly isolated and secured. You can find these instructions also from TFC's Wiki on GitHub, under HW-isolated configuration installation instructions. To guard your privacy and use of TFC, you should access the article Tor Browser. Again, if you haven't done this yet, you should do it **NOW**.

**Qubes' Xen-Isolated Configuration**

In Qubes configuration, power down the Source VM and Destination VM, and ensure from the **Qube Manager** VM settings that both VMs have their Networking Qube set as `(none)`. This ensures the isolation of the VM from the network. You can find these instructions also from TFC's Wiki on GitHub, that you should access via Tor Browser using a disposable Whonix VM instance. If you haven't done this yet, you should do it **NOW**.

When the help articles refer to Source, Networker and Destination Computers, that also applies to Qubes VMs, excluding stated isolation guarantees, and HW configuration specific advice.

---

# Endpoint Security and Isolation OPSEC

## TFC Devices and Programs

TFC consists of three programs, each running on their own computer.

In the **hardware isolated configuration**

- The **Transmitter Program** (the one you're viewing now) runs on **Source Computer**.
- The **Receiver Program** runs on **Destination Computer**.
- The **Relay Program** runs on **Networked Computer** (AKA **Networker**).

In the **Qubes' Xen-isolated configuration**

- The **Transmitter Program** (the one you're viewing now) runs on **Source VM**.
- The **Receiver Program** runs on **Destination VM**.
- The **Relay Program** runs on **Networked VM** (AKA **Networker**).

In the <span style="color: red; font-size: 12px; font-weight: bold;">NOT ENDPOINT SECURE</span> **Local Testing configuration**

- Transmitter, Relay, and Receiver Programs all run on Networker, inside a single window.


## Waterfall Security

Protecting TFC's endpoint security requires you to understand the basics of the system. 

You should think of the Source Computer, Networked Computer, and Destination Computer as three separate 
**security domains**, where data flows 
* From Source Computer to Networker via a **waterfall**,
* From your Networker to contacts' Networker over WiFi/Ethernet, and
* From Networker to Destination Computer via another **waterfall**.

![](images/15_security_design/waterfall_security.png)


> [!Important]
> Memorize this iron-clad rule by heart:<br/>
>
> **NEVER connect peripherals of lower security domain to a higher security domain.**

Each security domain can use peripherals such as external monitors, keyboards, mice, printers and scanners, but they must be permanently dedicated for each domain to prevent data exfiltration. Thumb drives used to exchange PSKs make an exception to this rule in that they are first connected to the user's Source Computer domain, and later to contact's Destination Computer domain. But not even the PSK transmission media violate the iron-clad rule from above.  

If a peripheral such as mouse or display is accidentally (or intentionally) connected to a lower security domain, it can still be used in that or a lower domain, but again, **NEVER** again in a higher security domain. The replacement peripheral for the domain must come either from a higher domain, or it must be brand new and from sealed packaging.


## Office setup

Naturally, the layout above illustrating waterfall security is not how you'd actually want to place the hardware on an office desk. Below is an example of how TFC setup should be done.


![](images/15_security_design/office_setup.jpg)

In this example the user runs 
- Relay Program on daily driver laptop with external monitor, mouse and keyboard. The laptop communicates to internet through the WiFi router. These are all highlighted in red. 
- Transmitter Program on the Source Computer (in blue) that sits on the table to make typing easy while resting palms on the table. 
- The Receiver Program on the Destination Computer (in yellow), that is elevated above Source Computer to make the chat experience more familiar. Keyboard and message input box below, conversation above has been the default messaging app layout for over 25 years now.

The optional per-domain peripherals are placed on separate, marked shelves. The order of the shelves still follows waterfall security order, but you might prefer to organize them instead so that shelves match the altitudes of each laptop on desk. How hardware is placed ultimately does not matter, as long as it's logical and intuitive to you, and something you can be consistent about. **Remembering which is which by heart reduces risk of connecting a peripheral to a wrong security domain**.

> [!Tip]
> Note that TFC allows exporting data towards lower security domain through the application. This makes it possible to
> use e.g. an expensive DSLR camera also for less sensitive work: You can import photos from camera to Source Computer,
> and export them downstream to Networker through the [Declassify feature](12_data_transport_1_declassify.md).

Next, we'll focus on the roles and security properties and requirements of the three computers of a TFC endpoint.


### Source Computer 

Source Computer runs the Transmitter Program, which encrypts and sends the user's messages and files to Networked Computer through the data diode.

Malware on Source Computer could use the outgoing data channel to covertly exfiltrate keys and plaintexts, so the computer must remain clean. During TFC installation, Source Computer is as vulnerable to remote compromise as any conventional E2EE messaging endpoint. Once installation is complete and Source Computer is disconnected from the network, the `alternative data diode model` takes effect: the data diode blocks incoming traffic, preventing remote compromise through the communication channel. Malware on Networked Computer cannot climb the waterfall to infect Source Computer.

Because Source Computer is protected against remote compromise, it together with its peripherals sit in the highest security domain. These peripherals can include
  - **Scanners** for importing documents to send,
  - **Cameras** for importing photos to send, and
  - **A printer** (for exporting encrypted PSKs and fingerprints as printouts).
 
An infected Source Computer destroys TFC's endpoint security, thus proper OPSEC procedures to guard it from infection are **VITAL**. To prevent infection:
  - The Source Computer must **NEVER** be connected to the Internet again. Not even to fetch security updates. **The isolation IS the security.**
  - Any peripheral device (camera, scanner, printer, thumb drive) that is used inside Source Computer's domain must be
    * **Air-gapped** (Avoid devices with integrated Wi-Fi/BT), and
    * **Clean**: Brand new and from sealed packaging, bought from a random store by yourself, preferably using self-checkout. 

### Transmitter Program

Transmitter Program is the main controller of the TFC endpoint. It accepts messages, files, and commands from the user, encrypts and signs outgoing data, and forwards the ciphertexts to the Networked Computer.

Because Source Computer is isolated from remote attacks, Transmitter is the only program trusted to generate encryption keys for communication and provide OPSEC advice to the user.

Since blue is the color typically associated with security, TFC's help system will highlight Transmitter Program and Source Computer in blue.


### Networked Computer

Networked Computer has a bidirectional Internet connection and is therefore assumed to be compromised. However, because it cannot access secrets such as the Local Key, its compromise alone does not expose TFC's encryption keys or message plaintexts. This is because
  - The data diode prevents infected Destination Computer from sending data to Networked Computer, and because
  - The data diode prevents Networker from remotely infecting Source Computer, and a clean device won't output secrets to Networker on its own.

Compromising Networker is not much different from compromising an email server routing PGP ciphertexts: Networked Computer is not part of the TCB but part of the ciphertext routing network. 

For this reason, running Relay Program on your everyday Linux computer is acceptable. However, privacy involves more than just confidentiality of content. Networked Computer poses risks to anonymity and metadata privacy: If the device is compromised, personal files, hardware identifiers, public IP addresses, and data collected by sensors such as webcams, microphones, and Wi-Fi interfaces that can be linked to the user may reveal the user's real-life identity to the attacker.

For use cases that require **maximum security and anonymity**, use a laptop that: 
  - Is **dedicated** for TFC,
  - Runs Relay Program on **Tails OS**,
  - Doesn't contain any of your **personal files**.

### Relay Program

Relay Program handles routing of packets between your Transmitter Program and Receiver Program, and it exchanges public keys, group management messages, and encrypted messages and files with contacts.

Because Source Computer cannot receive data automatically, normal TFC use requires manually typing certain random strings received from contacts into the Transmitter Program. These values are:
  - **Group IDs** for group formation, and
  - **Public keys**:
    * TFC addresses from **contact requests**,
    * TFC addresses from **migration requests**,
    * TFC addresses from **shared contacts**, and
    * TFC's **public keys** for message encryption.

These values are safe to type into Transmitter Program because they are not secret. Unlike Receiver Program, Relay Program has no access to sensitive keys or plaintexts that malware could trick the user into transferring.

Because Relay Program and Networked Computer are assumed to be compromised by the attacker, TFC's help system will highlight them in red.

### Destination Computer 

Destination Computer runs Receiver Program, which authenticates, decrypts, and displays messages and files received through the data diode.

Because the data diode allows incoming traffic, a sophisticated attacker may exploit vulnerabilities in the serial interface's software stack to infect Destination Computer. TFC's design therefore assumes Destination Computer is compromised. Because malware could manipulate generated keys or their entropy, Destination Computer is not trusted to generate encryption keys for communication.

Because Destination Computer can receive data but cannot send it back through the data diode, it occupies the lowest waterfall security domain. This does not mean Networked Computer is more trustworthy. It means the `classical data diode model` ensures malware can't climb up the waterfall to exfiltrate sensitive keys or plaintexts. Peripherals connected to this domain must therefore never be connected to any other domain. These peripherals include:
  - **A printer** used to export selected documents to less secure systems, or to be scanned into Source Computer to be forwarded to other TFC contacts.
  - **Headphones** used to listen to received audio or audiovisual attachments.
  - **A scanner** used to import physical documents into an exfiltration-secure environment.

Since these peripherals can emit sound or light, they must be disconnected when not in use to minimize opportunities for covert exfiltration.

Destination Computer's **security domain** can encompass multiple isolated computers to work with received files (e.g. in a newsroom), with data shared over a wired LAN. Each computer must follow the same isolation requirements as Destination Computer.

### Receiver Program

Receiver Program displays TFC's main conversation window, which shows messages and files from contacts. It also receives encrypted commands from Transmitter, and some unencrypted commands from Relay, such as the WHOIS command, which privately resolves nicks for addresss and group names for group IDs upon request.

TFC's data diode isolation ensures malware on Destination Computer cannot directly exfiltrate encryption keys. It is **the user's responsibility** not to help an attacker steal the sensitive keys despite the isolation.

Always assume Destination Computer and Networked Computer contain malware attempting to trick you into copying TFC's secret keys from Receiver Program into Transmitter Program or any application on Networked Computer. As these are the easiest attack vectors against TFC, it's vital to read about the relevant attacks:

  * [Address-based exfiltration](0_threat_model_3_attacks.md#address-based-key-exfiltration)
  * [Message-based exfiltration](0_threat_model_3_attacks.md#message-based-exfiltration)
  * [Hardware-based exfiltration](0_threat_model_3_attacks.md#malicious-hardware-based-exfiltration)

As the Receiver Program and Destination Computer are assumed to be compromised, but unable to defeat endpoint security on their own, TFC's help system highlights them in a milder danger color, **yellow**.

---


## Summary

The most important takeaway from this article is this:
  1. Completely airgap the Source and Destination Computers before use.
  2. Remove covert exfiltration channels from Destination Computer before use.
  3. Trust Transmitter Program to give you authoritative advice.
  4. **NEVER** violate the waterfall security domain model. 
  5. Type random looking values from contacts to Transmitter Program --
     * **ALWAYS** from Relay Program (infected but does NOT know your secrets), and
     * **NEVER** from Receiver Program (infected AND knows your secrets). Receiver is deceiver.

---

Again, this short OPSEC guide covered only 
- Isolation checks, 
- The roles and trust levels of TFC programs, and 
- How to think about the system to ensure isolation. 

Transmitter Program will remind you about the most important points as you use it.

Also make sure to read the other articles either now, or as you come across the <kbd>?</kbd> buttons.
