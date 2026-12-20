# Threat Model - Attacks Against TFC

`Read time: <35 minutes`


This is the continuation article for [Threat Model - What TFC Protects From](0_threat_model_2_protections.md). If you did not already read the article, we recommend reading it first, as this article also explains caveats to the security properties listed there.

In this article, we'll go over the attacks that TFC does not protect you automatically from, as well as attacks that TFC categorically can't protect you from. 


---

# Attacks where the user is tricked into exfiltrating keys

These are attacks that an attacker cannot accomplish alone, but that they can accomplish if the user inadvertently ends up helping the attacker because they were tricked. To avoid this, you must understand the attack and follow the precautions discussed in the `Important` boxes.

### Why these attacks are possible 

These exfiltration attacks stem from an inherent limitation of practically all messaging systems: Regardless of the design, a powerful attacker will in principle always be able to deliver sophisticated malware through the same path that incoming ciphertexts take. And if there exist vulnerabilities that can be exploited, the malware can then compromise the software used to decrypt and display messages and the computer running it. This applies to virtually all tools, whether it's Signal, Cwtch, airgapped PGP, or TFC. 

In the case of TFC, even though the Receiver Program does its best to validate incoming data and not give run permissions to any files it stores, a sophisticated attacker could at any point send a packet through the data diode that exploits a vulnerability in the Destination Computer's software stack, and that compromises the Destination Computer. 

Such a compromise can not be solved categorically, because in computability theory, the [security problem](http://people.cs.bris.ac.uk/~ian/history/teaching/algorithms/chapter5.html) (`Given a security scheme for an operating system, test whether it can be broken, just by using normal commands`) is an [undecidable problem](https://en.wikipedia.org/wiki/Undecidable_problem) similar to the [halting problem](https://en.wikipedia.org/wiki/Halting_problem).

Thus, such a compromise could very probably allow the attacker to modify the Receiver Program. The data diode prevents exfiltration of data through the serial interface link at the hardware level, so modifying the Receiver Program can not reverse the gateway direction. But the attacker can instead modify the Receiver Program to try to trick you into typing the sensitive message decryption keys it has access to into 
  * **The Networked Computer:** The endpoint security model of TFC assumes the Networked Computer is compromised by the attacker, so typing the key there obviously compromises the key security.
  * **Transmitter Program:** Depending on where the key is unwittingly typed, the attacker can then gain access to it from either the user's Networked Computer or, if they're a malicious contact, from the attacker's Receiver Program.



### The Achilles' heel

As exfiltration attacks take time and effort, the attacker will want to maximize the efficiency of their attack. Exfiltrating individual messages is very inefficient, and an unlikely target. Much more useful data to exfiltrate is the encryption key used to protect messages, which we call a `Message Key`. 

As TFC's public keys are very tedious to type, the users can not be expected to constantly perform new key exchanges to establish new `Message Keys`. To improve its security, TFC uses hash ratchets that provide forward secrecy, meaning the attacker can't decrypt **past** messages with an exfiltrated `Message Key`. But hash ratchets are deterministic, and exfiltrating one `Message Key` for some contact allows the attacker to derive all future `Message Keys`.

To install `Message Keys` on the Receiver Program, the Transmitter Program delivers them encrypted with another key called the `Local Key`. The `Local Keys` also use only hash ratchets, and are thus also deterministic.

What this means is that compromising a single `Local Key` allows the attacker to decrypt all commands from that point onwards. This includes all initial `Message Keys` for new contacts from that point onwards, which transitively allows reading and editing all messages the user sends and receives. 

From this point onwards, when TFC's articles talk about key exfiltration, the implied key is **always** the `Local Key`.
 
Because the consequences of key exfiltration are so severe, it's VITAL to follow the instructions to not unwittingly export the `Local Key`. These are marked below in the `Important` boxes.


### Address-based key exfiltration

A compromised Receiver Program could display to the user a message from their contact such as

![Hey Alice, add my friend Charlie: iejrqgir72rma7lgsdm5v7fe65brxlecy2ypo2mxcl2tz3dixqkhuiad](images/0_threat_model/address_based_exfiltration.png)

where the displayed TFC address is actually the `Local Key` encoded as an Onion Address. This encoding is trivally done because
  * The Local Key is (again) a 256-bit value, and
  * The TFC addresses represent 256-bit Ed25519 public keys.

Whether or not the address was swapped by malware or whether the message was spoofed by malware plays no role here. Adding this TFC address as a contact via the Transmitter Program will exfiltrate the key to the attacker on the Networked Computer as part of TFC's real-time feedback system and in future startup commands that instruct the Relay Program to connect to the contact's server.

>[!Important]
>TFC addresses you add as contacts must **ALWAYS** originate from the Networked Computer, typically, the Relay Program.
>
>This is because the Networked Computer does not have access to secrets (the `key exchange private keys`, the `Local Key` and `Message Keys`).  
>
>Sharing contacts must not be done with messages, but by using TFC's contact sharing tool, which sends the shared contact as a card to the recipient's Relay Program. **NEVER** trust the Receiver Program alone, as you never know if the TFC address actually represents the `Local Key`. 
>
>**We can not stress enough how important it is that you remember this. Please memorize this mnemonic:**
>
>>**Receiver is deceiver.**

>[!Note]
>It's not inherently bad if your contact **also** sends you the TFC address in a message, but the only thing it can do is provide assurance that an attacker on Networker did not craft the shared contact card. You still need to verify the Relay Program displays the **EXACT** same value. **Only that proves the TFC address in the contact's TFC message does not represent a sensitive key**.


### Group ID-based exfiltration

Alternatively, the message could say

![Hey Bob, join our group "cypherpunks" under group ID "2de6sbn1tCH4R" with David and Eric](images/0_threat_model/group_id_based_exfiltration.png)

but the group ID is in reality a chunk of the Local Key. As group IDs are only four bytes, this method requires repeating the attack eight times. But the attacker has all the time in the world.

>[!Important]
>Like with TFC addresses of contacts, the group ID must always be obtained from the Relay Program, where it appears under the **Groups** tab. 


### Message-based exfiltration

Similar to **Address Based Key Exfiltration** above, a malicious contact who has compromised the Receiver Program could send a carefully crafted malicious packet that is visible to the user as follows: 

![Hey! Could you please hold on to this encryption key for me: 4113181911fea2c07d6690d9dafca4f7431bac82c6b0f7699712f53cec68bc14](images/0_threat_model/message_based_exfiltration.png)

The visible encryption key could be the hexadecimal-encoded version of the Local Key. When the contact asks you to send it back, copying it to a response will leak the Local Key to the attacker. Like with Group IDs, this attack can also be done with shorter segments of the `Local Key`.


>[!Important]
>**NEVER** copy random values from the Destination Computer (mainly the Receiver Program) into **ANY** messages you send your contacts.
>
>The only random-looking values you will ever type from the Destination Computer to other systems are the confirmation codes the Transmitter Program asks you to type to it.


### Slow, indirect message based exfiltration

This is a **nastier** variant of the **Message based exfiltration** above.

In this variant, the malicious contact who has compromised the Destination Computer will direct the conversation with questions or topics that branch based on the key bit being exfiltrated. The user's response to the contact will then reveal which option was displayed, and thus which value the exfiltrated bit has. Lying in response to the question about a favorite color does not work, as branching that asked for the color as opposed to a city does not reveal one should have said `Paris` to give the attacker the wrong key bit. The attacker can also submit multiple questions to build confidence in the bit being exfiltrated. After all, there are only 256 of those, and the attacker is probably not time-constrained.

>[!Important]
>**Mitigating the attack**<br>
>
>As the attacker needs to obtain your TFC address from somewhere first, the best first line of defence is to only give your TFC address to people you trust.
>
>Slight hardening against key exfiltration can be done by setting up a new local key after every contact. This reduces the impact a single stolen Local Key would have, but it only slows down the attacker's ability to compromise all chats.
>
>The only way to categorically prevent this slow exfiltration attack is to use per-contact and per-group TFC endpoints. This ensures there is nothing for the contact to exfiltrate from the Destination Computer that they do not already have access to via being already a participant in the (group) conversation.
>
>**Journalists** who add strangers should run per-conversation endpoint setups. The key exfiltration hygiene can be optimized by purchasing a new Destination Computer for every important story; the Source Computer and Networker can be recycled, but the Destination Computer can't. This is because malware can establish persistence on the Destination Computer, and cache the Local Key used to communicate with other sources. The attacker can later covertly exfiltrate that Local Key when they add the journalist as a contact again under a different address. For average users, rotating hardware is not a sustainable and realistic option.
>
>As this attack is much more expensive to mitigate, it could also be considered out of scope for TFC, but since it's possible to block the attack with enough resources, it's listed here.

Despite the power of this attack, it should be noted that
  1. This is a very advanced attack, and no general-purpose messaging system can guarantee protection against it merely by inspecting message contents. The problem resembles [noninterference](https://algorithm.tamnd.com/noninterference/) in information-flow security, whose verification is undecidable for arbitrary programs. This limitation is closely related to [Rice's theorem](https://en.wikipedia.org/wiki/Rice%27s_theorem).
  2. This article lists much easier attacks that are passive, and thus much less risky for the attacker.


### Malicious hardware-based exfiltration

If users opt to use thumb drives over printouts for PSK transfer, thumb drives from a contact could contain malware that exfiltrates the `Local Key` by
  - Copying it to the thumb drive that the malicious contact later asks back.
  - Utilizing an unaddressed covert channel in the Destination Computer. 
  - Utilizing a [covert cellular modem embedded in the thumb drive](https://www.tomshardware.com/tech-industry/cryptocurrency/store-bought-hardware-crypto-wallets-had-secret-chips-installed-that-enabled-stealing-crypto-recovery-phrases-usd93-million-and-counting-stolen-thanks-to-implanted-esim-and-lte-modules-in-ledger-wallets).

>[!Important]
>If you use PSKs, **ALWAYS** prefer printouts over thumb drives when possible.
>
>If you need to use thumb drives for some reason,
>* **NEVER** plug a contact's PSK thumb drive directly into the Destination Computer.
>* **ALWAYS** use a dedicated fourth computer to copy keys from the contact's thumb drive to a brand new thumb drive that you've bought. 


---


# Attacks TFC doesn't protect from

No messaging system provides perfect security. With enough time, money, and effort, any attacker will eventually succeed. TFC's aim is to make mass surveillance with automated remote exploitation, if not impossible, at least as hard as possible. TFC makes trade-offs like any other tool, mostly from the economic angle. 

Above, we also tried to address targeted attacks the software and hardware alone can't. That being said, there are targeted attacks that TFC either cannot stop, or where the solution is considered economically infeasible. These are covered below, organized from wider attacks towards more targeted attacks.


## Network level attacks

### Networked computer Denial of Service

TFC is naturally unable to operate if the ISP or nation-state turns off access to the Internet or if they're successful in censoring the Tor network. Information regarding Tor's availability can be found e.g. in [Roger Dingledine's 37c3 talk](https://media.ccc.de/v/37c3-12040-tor_censorship_attempts_in_russia_iran_turkmenistan) from 2024.

Likewise, TFC cannot prevent attacks that block your traffic, e.g., at the ISP level, or if your Networker is compromised and bricked at the software, firmware, or hardware level. 

### Traffic confirmation Attacks

To quote Roger Dingledine, the director of the Tor Project:

>"The way we generally explain it is that Tor tries to protect against traffic analysis, where an attacker tries to learn whom to investigate, but Tor can't protect against traffic confirmation (also known as end-to-end correlation), where an attacker tries to confirm a hypothesis by monitoring the right locations in the network and then doing the math." [Source](https://blog.torproject.org/one-cell-enough-break-tors-anonymity)

In other words, global passive adversaries such as the [Five Eyes alliance](https://en.wikipedia.org/wiki/Five_Eyes) can observe traffic around the globe and confirm that some Tor user sends a specific amount of data to the Tor network and another user receives the same amount of data from the Tor network moments later. They can then determine the two users are connected to each other. Since they can observe the traffic at the ISP level, they also know who you are and who you talk to, and where the two of you are located on the planet.


## Setup attacks

### Hardware interdiction

Nation-state actors have been caught [installing malicious implants into hardware ordered online](https://arstechnica.com/tech-policy/2014/05/photos-of-an-nsa-upgrade-factory-show-cisco-router-getting-implant/). If hardware such as computers or optocouplers the user has bought is pre-compromised to the point it actively undermines the security of the user, TFC (or any other piece of software for that matter) is unable to provide security on that hardware.

### Source Computer pre-compromise

If the Source Computer is compromised before or during TFC installation, dormant malware can at any later point exfiltrate private keys and plaintexts from the Source Computer through the data diode's permitted direction to malware on the Networked Computer that then forwards the keys to the attacker in the network. This attack vector is present in all secure messaging tools, outside perhaps nation-state-grade, formally proven, hardwired logic implementations where the application's logic cannot be changed by any attack code.

The risk is real, but whereas practically all other end-to-end encrypted messaging systems have their TCB online **all the time** and thus vulnerable to key exfiltration attacks, in TFC, the window of opportunity to exfiltrate keys from a correctly used Source Computer closes permanently after installation.

While there is in principle no reason why this type of attack couldn't be automated to strike any device at the first opportunity, a scenario where any device would be compromised the moment it attempts to download secure messaging software would be a doomsday scenario of such epic proportions for online privacy worldwide that it would require immediate attention from the entire industry. Such an extraordinary scenario would demand extraordinary proof, and we haven't seen a shred of evidence that indicates this would be the case. 
 
Thus, in practice, this attack is more characteristic of targeted attacks than indiscriminate mass surveillance.


### TLS-MITM attack during installation

As long as the user has a way (face-to-face meeting with the developer or web of trust) to obtain the authentic fingerprint of the PGP key used to sign the installer, TFC's installation is mostly secure against MITM attacks. TFC is installed with a one-liner, the pinned BLAKE2b fingerprint of which authenticates the 4096-bit PGP/RSA signature verification key, which in turn authenticates the installer. 

If the attacker has a sufficiently powerful universal quantum computer that is capable of running Shor's algorithm, the authenticity of the installer cannot be reliably guaranteed with PGP signatures. The installer comes with pinned BLAKE2b hashes of all files downloaded from TFC's GitHub repository. These files include the `requirements*.txt` files that contain the SHA512 hashes for dependencies downloaded over `pip`. However, TFC requires dependencies that are downloaded with the OS package manager, and while the related public signature verification key is pinned to the OS, the exfiltration security of the private signing keys of third parties cannot be guaranteed.

The installer configurations for Transmitter, Receiver, Relay and Local Testing look identical to Eve, up until the point where the TCB configuration automatically cuts all network connections. This happens as soon as all dependencies have been downloaded to minimize the window of opportunity to compromise the system. The idea here is to hide the purpose of the device that would otherwise be revealed by the traffic shape, until it's too late to compromise the TCB. Hopefully this forces the attacker to attempt to compromise all three computers in order to compromise the Source Computer, and hopefully, the attack becomes loud enough it can be detected by a careful user.

While TFC's signatures aren't currently post-quantum, the good news is that PGP is slowly moving towards post-quantum signatures with [RFC 9980](https://datatracker.ietf.org/doc/rfc9980/), and TFC will be able to switch to `ML-DSA-87+Ed448` hybrid signatures hopefully by the end of 2027.


### Destination Computer with an unaddressed side channel

Malware on a compromised Destination Computer can also try to utilize an unaddressed covert channel to exfiltrate private keys from the computer. 

TFC's hardware prep guide does its best to advise you to eliminate obvious channels such as Wi-Fi and Bluetooth and easy non-obvious exfiltration channels such as peripheral LEDs. Unfortunately, some covert channels are next to impossible to remove. E.g. the **GSMem** listed in the table below uses the wires between the CPU and RAM as an antenna. TFC is not secure from malware that is able to utilize such unremovable side channels. 

Below is a list of known covert channels in an order that balances similarity and putting channels easiest to address first, under each subcategory.


| Channel         | Transmission medium                                                              | Research                                                                                                                                                                                              |
|-----------------|----------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Electromagnetic | GPIO/UART/PWM                                                                    | [Funtenna](http://www.funtenna.org/CuiBH2015.pdf)                                                                                                                                                     |
| Electromagnetic | Wires: Ethernet cables if connected to a LAN                                     | [LANTENNA](https://arxiv.org/pdf/2110.00104)                                                                                                                                                          |
| Electromagnetic | Wires: USB cable                                                                 | [USBee](https://arxiv.org/pdf/1608.08397.pdf)                                                                                                                                                         |
| Electromagnetic | Wires: SATA cables                                                               | [SATAn](https://arxiv.org/pdf/2207.07413)                                                                                                                                                             |
| Electromagnetic | PSUs: Keystrokes leaking to the building's power lines                           | [AirKeyLogger](https://doi.org/10.1109/COMPSAC57700.2023.00089)                                                                                                                                       |
| Electromagnetic | CPUs: GPU pixel clock                                                            | [AirHopper](https://ieeexplore.ieee.org/document/6999418)                                                                                                                                             |
| Electromagnetic | CPUs: workload and power consumption                                             | [COVID-bit](https://arxiv.org/pdf/2212.03520)                                                                                                                                                         |
| Electromagnetic | CPUs: Magnetic fields from activity                                              | [MAGNETO](https://arxiv.org/pdf/1802.02317.pdf), [ODINI](https://arxiv.org/pdf/1802.02700.pdf)                                                                                                        |
| Electromagnetic | Motherboard: Memory bus                                                          | [GSMem](https://www.usenix.org/system/files/conference/usenixsecurity15/sec15-paper-guri.pdf), [Air-Fi](https://arxiv.org/pdf/2012.06884.pdf), [RAMBO](https://arxiv.org/pdf/2409.02292)              |
| Electromagnetic | Controlled power consumption                                                     | [PowerHammer](https://arxiv.org/pdf/1804.04014.pdf)                                                                                                                                                   |
| Electromagnetic | TEMPEST/VanEck Phreaking (discussed below)                                       | [TEMPEST](https://en.wikipedia.org/wiki/Tempest_(codename))                                                                                                                                           |
| Thermal         | Artificial workload                                                              | [BitWhisper](https://arxiv.org/pdf/1503.07919.pdf), [HOTSPOT](https://info.computer.org/csdl/proceedings-article/eisic/2019/09108874/1kpIMnuQkdG)                                                     |
|                 |                                                                                  |                                                                                                                                                                                                       |
| Acoustic        | Speakers/headphones (if left connected to Networked Computer)                    | [SPEAKE(a)R](https://arxiv.org/pdf/1611.07350.pdf)                                                                                                                                                    |
| Acoustic        | Smartphone accelerometer (if left nearby)                                        | [(sp)iPhone](https://dl.packetstormsecurity.net/papers/general/traynor-ccs11.pdf)                                                                                                                     |
| Acoustic        | Speakers: Inaudibly high-pitched sounds to microphones                           | [O'Malley, Choo](https://aisel.aisnet.org/cgi/viewcontent.cgi?referer=&httpsredir=1&article=1168&context=amcis2014), [Hanspach, Goetz](http://www.jocm.us/uploadfile/2013/1125/20131125103803901.pdf) |
| Acoustic        | Speakers: Inaudibly high-pitched sounds to speakers                              | [MOSQUITO](https://arxiv.org/pdf/1803.03422.pdf)                                                                                                                                                      |
| Acoustic        | Fans: Case fan pitch changes                                                     | [Fansmitter](https://arxiv.org/pdf/1606.05915.pdf)                                                                                                                                                    |
| Acoustic        | Fans: GPU fan pitch changes                                                      | [GPU-FAN](https://doi.org/10.1007/978-3-031-22295-5_11)                                                                                                                                               |
| Acoustic        | Fans: Vibrations transmitted through a desk or other shared surface              | [AiR-ViBeR](https://arxiv.org/pdf/2004.06195)                                                                                                                                                         |
| Acoustic        | HDDs: sounds                                                                     | [DiskFiltration](https://arxiv.org/pdf/1608.03431.pdf)                                                                                                                                                |
| Acoustic        | Gyroscopes: Inaudibly high-pitched sounds                                        | [GAIROSCOPE](https://arxiv.org/pdf/2208.09764)                                                                                                                                                        |
| Acoustic        | Display: Acoustic emissions                                                      | [PIXHELL](https://arxiv.org/pdf/2409.04930)                                                                                                                                                           |
| Acoustic        | PSU: capacitors and transformers                                                 | [POWER-SUPPLaY](https://arxiv.org/pdf/2005.00395)                                                                                                                                                     |
| Acoustic        | Motherboard: capacitor squeal                                                    | [Genkin, Shamir, Tromer](https://www.cs.tau.ac.il/~tromer/papers/acoustic-20131218.pdf)                                                                                                               |
|                 |                                                                                  |                                                                                                                                                                                                       |
| Optical         | **DVD-drive**: tray position                                                     | [CDitter](https://www.anfractuosity.com/projects/cditter/)                                                                                                                                            |
| Optical         | **Scanner**: Scanning head light                                                 | [Nassi, Shamir, Elovici](https://arxiv.org/pdf/1703.07751.pdf)                                                                                                                                        |
| Optical         | LEDs of **HDDs**                                                                 | [LED-it-GO](https://arxiv.org/pdf/1702.06715.pdf)                                                                                                                                                     |
| Optical         | LEDs of **USB keyboard**                                                         | [Veres-Szentkirályi](https://techblog.vsza.hu/posts/Leaking_data_using_DIY_USB_HID_device.html), [CTRL-ALT-LED](https://www.covertchannels.com/)                                                      |
| Optical         | LEDs of the **Ethernet port**, if the Destination Computer is connected to a LAN | [ETHERLED](https://doi.org/10.1109/CSR54599.2022.9850284)                                                                                                                                             |
| Optical         | LEDs of the **router** if the Destination Computer is connected to a LAN         | [xLED](https://arxiv.org/pdf/1706.01140.pdf)                                                                                                                                                          |
| Optical         | LEDs of the **monitor**                                                          | [Sepetnitsky, Guri, Elovici](https://ieeexplore.ieee.org/document/6975588)                                                                                                                            |
| Optical         | **Monitor**: Invisibly fast blinking                                             | [VisiSploit](https://arxiv.org/pdf/1607.03946.pdf)                                                                                                                                                    |
| Optical         | **Monitor**: Invisibly slow changes in brightness                                | [BRIGHTNESS](https://arxiv.org/pdf/2002.01078)                                                                                                                                                        |

| Channel         | Eavesdropping equipment                                               |
|-----------------|-----------------------------------------------------------------------|
| Electromagnetic | Nearby smartphone or specialized electromagnetic receiver             |
| Thermal         | Nearby temperature sensor or thermal camera                           |
| Acoustic        | Nearby microphone, gyroscope, repurposed speaker, or laser microphone |
| Optical         | Camera with line of sight to the transmitting component               |

>[!Note]
>By the Destination Computer being connected to a LAN, we mean, e.g., if a team of journalists uses a wired LAN to link multiple computers to the Destination Computer's waterfall security domain, so that they can review a bulk of received documents.



## TEMPEST/EMSEC attacks

All wires that have electrical current flowing through them act as antennas that produce unintended electromagnetic radiation. Depending on the equipment and circumstances, these signals can sometimes be captured from distances of hundreds of meters using specialized antennas and receivers. The captured signals can be cleaned, and after heavy post-processing to improve the signal-to-noise ratio, the original signal can be reconstructed. The reconstruction can be, e.g.,
  - The contents of an HDMI display, 
  - What the user typed with their keyboard, or 
  - How they moved their mouse or used their touch screen.
 
This leak problem has been known since 1943, when [engineers at the Bell Laboratory discovered such a leak in the 131-B2 mixer of an encrypted military teleprinter](https://www.interelectronix.com/history-codename-tempest.html) called [SIGTOT](https://en.wikipedia.org/wiki/SIGTOT). The US government issued formal requirements for emissions security, and the problem was given the codename "[TEMPEST](https://en.wikipedia.org/wiki/Tempest_(codename))". This attack was independently rediscovered in the context of computer monitor leakage by [Wim van Eck](https://en.wikipedia.org/wiki/Wim_van_Eck) in 1985, and in that context the eavesdropping is colloquially also known as [Van Eck Phreaking](https://en.wikipedia.org/wiki/Van_Eck_phreaking). The same year, the BBC produced [a story](https://www.youtube.com/watch?v=mcV6izFG3vQ) that demonstrates the leak.


### TEMPEST attack against Local Keys

The attacker can use TEMPEST-style monitoring of spurious emanations to obtain
  - The encrypted Local Key from the data diode cables (even if the Networker is bypassed), and the 
  - The Protection Key from the cables of the keyboard.

TFC does what it can by
  - Providing an **on-screen numpad** on the Receiver Program to eliminate the need to use a keyboard for Protection Key input.
  - **Randomizing** the numpad after every input to hide mouse or touchpad leaking the cursor movement location and jump signals. 
  - Allowing you to **adjust the contrast** of the displayed Protection Key and the numpad button labels.

Finally, it should be noted that the attack is not easy to pull off, since the Local Key is 
  - Sent only once, provided there are no complications, and
  - Sent at the beginning of the TFC use, when the user may be a less interesting target and when the attacker's capturing equipment might not yet be properly attuned.

Thus, the attacker has a very narrow window of opportunity to capture all necessary signals.


### TEMPEST attack against the conversation

Similar to the above, TEMPEST-style monitoring of display emissions may allow an attacker to reconstruct TFC conversations from across the street. TFC allows adjusting the conversation's text contrast, but this is only a best-effort mitigation and does nothing to protect against a keyboard used to type the messages.

Rotating several keyboards is unlikely to provide reliable long-term protection. Research has demonstrated that electromagnetic emissions can be distinguished even between keyboards of the same model. Signal processing techniques can also help identify compromising emissions in noisy environments, although separating them is challenging.

Whether an external keyboard with a shielded cable provides better security remains an open question. These mechanisms obviously fail against any serious EMSEC attack, but in the absence of validated secure COTS hardware, the number of options runs low.

TFC tries to mitigate the problem to the extent it can by offering a basic **on-screen keyboard** with 
  - Toggles to randomize layout and to disable the button click animations, and with 
  - Keyboard glyph size adjustment, 
  - BW color adjustment slider to blend the cursor into the keyboard, and
  - Contrast slider for the keyboard's labels and edges. 
  

### Close proximity surveillance and house intrusion

TFC does not prevent someone in close proximity to the user from installing [keyloggers](https://en.wikipedia.org/wiki/Hardware_keylogger) or spy cameras in the space TFC is operated in nor from physically observing the screen and the keyboard of the user.

TFC encrypts persistent user data to prevent impersonation and simple forms of physical data exfiltration, but a weak password or keyloggers remotely installed on the Destination Computer can still compromise persistent data if the system is later physically compromised. Use of [full-disk-encryption (FDE)](https://en.wikipedia.org/wiki/Disk_encryption#Full_disk_encryption) is highly recommended, but protection against [bootkits](https://en.wikipedia.org/wiki/Rootkit#bootkit) and [evil maid attacks](https://en.wikipedia.org/wiki/Rootkit#bootkit) are out of scope for TFC.


### Malicious file delivery

File reception in TFC is disabled by default for all contacts, and it must be manually enabled. Receiver Program does its best to show the user what kind of file is being received, but this information is a gentlemen's agreement and can trivially be spoofed by the sender. GNU/Linux offers robust security and requires the user to add the execution permission to received binaries and to execute them manually. However, zero days might still cause problems: Malware sent by malicious contacts can, again, cause data loss or make the Receiver Program show arbitrary messages.

TFC compresses incoming files by default. The `Maximum decompressed file size` sets the maximum size to which a sent file can grow, and thus protects the endpoint from zip bombs.

The [classify feature](12_data_transport_0_classify.md) does not allow the attacker to upload files to the Destination Computer on their own, but that does **NOT** guarantee files uploaded by the user do not carry malware with them.


## Untrustworthy contacts


### Betrayal by a contact and/or society

Finally, TFC cannot solve human problems. Your contacts can, despite all of the security the system provides,
  - Take photos of the conversation,
  - Change the Receiver Program settings to 
    * Ignore requests to not log **Whisper** messages,
    * Ignore requests to remotely **delete** messages,
    * Ignore requests to delete **self-destructing messages**, and they can
  - Disclose what you say and (if they know you IRL) who you are to whoever they wish.

If you're a dissident breaking unjust laws and your contact sells you out, the government won't necessarily care about your messages having fancy cryptographic deniability for their authorship. Probable cause, the whim of a politically motivated judge, or [just using an encrypted messaging app](https://digitallibrary.un.org/nanna/record/4053554/files/A_HRC_WGAD_2024_6-EN.pdf) is likely to be all it takes.


## Closing notes

TFC is, again, not perfect. Nothing is. Computers validated at NATO's Level A are not available to ordinary users. High-assurance data diodes could add 2×[150,000 EUR](https://hcss.nl/wp-content/uploads/2021/01/HSD-Rapport-Data-Diodes.pdf#page=20) to the cost of each TFC endpoint. A formally proven TFC codebase would require a large team of specialists and years, if not decades, of work. Hardware implementations would still suffer from supply-chain and interdiction risks. Even approaching perfection is not achievable at anything resembling a reasonable price.

But perfection is not the benchmark. Even as it stands, TFC's endpoint security architecture goes beyond that of other open-source messaging tools, including air-gapped PGP. The level of communication security it provides for approximately 60–1,500 USD\* per user is, as far as we know, unmatched.

\* Depending on how many entry-level business laptops the user needs to accompany the roughly 60 USD data diode setup. As a reference, a Lenovo V14 costs approximately 480 USD.
