# Roles of TFC computers and programs

`Read time: <10 minutes`


## Source computer

The Source Computer runs the Transmitter Program, which encrypts and sends the user's messages and files to Networked Computer through the data diode.

Malware on Source Computer could use the outgoing data channel to covertly exfiltrate keys and plaintexts, so the computer must remain clean. During TFC installation, Source Computer is as vulnerable to remote compromise as any conventional E2EE messaging endpoint. Once installation is complete and Source Computer is disconnected from the network, the `alternative data diode model` takes effect: the data diode blocks incoming traffic, preventing remote compromise through the communication channel. Malware on Networked Computer cannot climb the waterfall to infect Source Computer.

Because the Source Computer is protected against remote compromise, it and its peripherals occupy the highest security domain. These peripherals can include
  - **Scanners** for importing documents to send,
  - **Cameras** for importing photos to send, and
  - **A printer** (for exporting encrypted PSKs and fingerprints as printouts).

An infected Source Computer defeats TFC's endpoint security; thus, proper OPSEC procedures to guard it against infection are **VITAL**. To prevent infection:
  - The Source Computer must **NEVER** be connected to the Internet again. Not even to fetch security updates. **The isolation IS the security.**
  - Any peripheral device (camera, scanner, printer, thumb drive) that is used inside Source Computer's domain must be
    - **Air-gapped** (avoid devices with integrated Wi-Fi/BT), and
    - **Clean**: Brand new and from sealed packaging, bought from a random store personally, preferably using self-checkout.

## Transmitter program

Transmitter Program is the main controller of the TFC endpoint. It accepts messages, files, and commands from the user, encrypts and authenticates outgoing data, and forwards the ciphertexts to the Networked Computer.

Because the Source Computer is isolated from remote attacks, Transmitter is the only program trusted to generate encryption keys for communication and provide OPSEC advice to the user.

Since blue is the color typically associated with security, TFC's help system will highlight Transmitter Program and Source Computer in blue.

## Networked computer

Networked Computer has a bidirectional Internet connection and is therefore assumed to be compromised. However, because it cannot access secrets such as the Local Key, its compromise alone does not expose TFC's encryption keys or message plaintexts. This is because
  * The data diode prevents an infected Destination Computer from sending data to Networked Computer, and
  * The data diode prevents Networker from remotely infecting Source Computer, and a clean device won't output secrets to Networker on its own.

Compromising Networker is not much different from compromising an email server routing PGP ciphertexts: Networked Computer is not part of the TCB but part of the ciphertext routing network.

For this reason, running Relay Program on one's everyday Linux computer is acceptable. However, privacy involves more than just confidentiality of content. Networked Computer poses risks to anonymity and metadata privacy: If the device is compromised, personal files, hardware identifiers, public IP addresses, and data collected by sensors such as webcams, microphones, and Wi-Fi interfaces that can be linked to the user may reveal the user's real-life identity to the attacker.

For use cases that require **maximum security and anonymity**, the user should use a laptop that:
  - Is **dedicated** to TFC,
  - Runs Relay Program on [**Tails OS**](https://tails.net/), and
  - Doesn't contain any **personal files**.

## Relay program

Relay Program handles the routing of packets between the user's Transmitter Program and Receiver Program, and it exchanges public keys, group management messages, and encrypted messages and files with contacts.

Because Source Computer cannot receive data automatically, normal TFC use requires manually typing certain random strings received from contacts into the Transmitter Program. These values are:
  * **Group IDs** for group formation, and
  * **Public keys**:
    * TFC addresses from **contact requests**,
    * TFC addresses from **migration requests**,
    * TFC addresses from **shared contacts**, and
    * TFC's **public keys** for message encryption.

These values are safe to type into Transmitter Program because they are not secret. Unlike Receiver Program, Relay Program has no access to sensitive keys or plaintexts that malware could trick the user into transferring.

Because Relay Program and Networked Computer are assumed to be compromised by the attacker, TFC's help system will highlight them in red.

## Destination computer

The Destination Computer runs Receiver Program, which authenticates, decrypts, and displays messages and files received through the data diode.

Because the data diode allows incoming traffic, a sophisticated attacker may exploit vulnerabilities in the serial interface's software stack to infect Destination Computer. TFC's design therefore assumes Destination Computer is compromised. Because malware could manipulate generated keys or their entropy, Destination Computer is not trusted to generate encryption keys for communication.

Because Destination Computer can receive data but cannot send it back through the data diode, it occupies the lowest waterfall security domain. This does not mean Networked Computer is more trustworthy. It means the `classical data diode model` ensures malware can't climb up the waterfall to exfiltrate sensitive keys or plaintexts. Peripherals connected to this domain must therefore never be connected to any other domain. These peripherals include:
  - **A printer** used to export selected documents to less secure systems or to produce printouts to be scanned into Source Computer and forwarded to other TFC contacts.
  - **Headphones** used to listen to received audio or audiovisual attachments.
  - **A scanner** used to import physical documents into an exfiltration-secure environment.

Since these peripherals can emit sound or light, they must be disconnected when not in use to minimize opportunities for covert exfiltration.

Destination Computer's **security domain** can encompass multiple isolated computers for working with received files (e.g., in a newsroom), with data shared over a wired LAN. Each computer must follow the same isolation requirements as Destination Computer.

## Receiver program

Receiver Program displays TFC's main conversation window, which shows messages and files from contacts. It also receives encrypted commands from Transmitter and some unencrypted commands from Relay, such as the WHOIS command, which privately resolves nicks for addresses and group names for group IDs upon request.

TFC's data diode isolation ensures malware on Destination Computer cannot directly exfiltrate encryption keys. It is **the user's responsibility** not to help an attacker steal sensitive keys despite the isolation.

The user must always assume Destination Computer and Networked Computer contain malware that attempts to trick them into copying TFC's secret keys from Receiver Program into Transmitter Program or any application on Networked Computer. Because these are the easiest attack vectors against TFC, it's vital to read about the relevant attacks:

  * [Address-based exfiltration](0_threat_model_3_attacks.md#address-based-key-exfiltration)
  * [Message-based exfiltration](0_threat_model_3_attacks.md#message-based-exfiltration)
  * [Hardware-based exfiltration](0_threat_model_3_attacks.md#malicious-hardware-based-exfiltration)

As the Receiver Program and Destination Computer are assumed to be compromised but unable to defeat endpoint security on their own, TFC's help system highlights them in a milder danger color, **yellow**.


# High-assurance computing parallels

Military and intelligence organizations traditionally protect classified communications using [RED/BLACK architectures](https://en.wikipedia.org/wiki/Red/black_concept), which separate systems handling sensitive plaintext (RED) from those handling encrypted data (BLACK). Communication between RED environments is protected by dedicated inline network encryptors, such as [NSA High Assurance Internet Protocol Encryptors (HAIPE)](https://en.wikipedia.org/wiki/High_Assurance_Internet_Protocol_Encryptor).

TFC follows a similar architectural principle. Its Transmitter and Receiver Programs function as software inline encryptors that protect messages between the sender's keyboard and the recipient's display. Hardware data diodes enforce the separation between the RED-side Source and Destination Computers and the BLACK-side Networked Computer.

This raises an interesting question about whether prior art exists. Despite extensive searches, there doesn't seem to be any public information about a RED-to-BLACK-to-RED messaging system with a split TCB architecture similar to that in TFC. However, given TFC's relatively simple architectural concept, we wouldn't be surprised by another situation akin to that of [Clifford Cocks](https://en.wikipedia.org/wiki/Clifford_Cocks), where a classified design that predates TFC exists within the intelligence community.
