# The issue of endpoint security

`Read time: <20 minutes`


All programs, from secure messaging apps to operating systems, are written by imperfect humans. As writing a [formal proof of correctness for even a cryptographic library is extremely tedious](https://media.ccc.de/v/36c3-10893-high-assurance_crypto_software#t=2326), having such a proof for an entire general-purpose software stack is a practical impossibility. All programs should be assumed to contain bugs. These bugs can sometimes compromise the security of the system passively (through erroneous behavior). More often, they introduce vulnerabilities that attackers can exploit with malicious inputs.

All proper end-to-end encrypted (E2EE) messaging systems store private key(s) exclusively on the user's device (endpoint). The holy grail of attacks against E2EE systems is [data exfiltration](https://en.wikipedia.org/wiki/Data_exfiltration), where sensitive data, namely the private keys or plaintext messages, are stolen from the endpoint. The attack is directed against the target system's [trusted computing base (TCB)](https://en.wikipedia.org/wiki/Trusted_computing_base), which is defined as the set of all parts that are critical to the security of that system. The overwhelming majority of TCBs are connected to networks, and compromising them with sufficiently sophisticated malware that exploits a [zero-day vulnerability](https://en.wikipedia.org/wiki/Zero-day_(computing)) can go undetected.

![1_networked_tcb.png](images/15_security_design/1_networked_tcb.png)

The messaging system's protocol design determines how an attacker can use the exfiltrated keys. Static symmetric keys allow passive decryption of messages, and ephemeral key exchanges typically use long-term identity keys that can be used to conduct invisible man-in-the-middle (MITM) attacks.

A messaging application cannot protect the user's endpoint by itself. Even if it were somehow perfectly written, it is only a small part of the entire software stack: compromising a more trusted part of the operating system, for example, can defeat all the security the messaging tool provides. The only way to ensure sensitive data cannot be stolen from the endpoint is to patch all vulnerabilities in all the programs that the networked TCB consists of. Since this is a practical impossibility, the risk is usually mitigated with personal security products (PSPs). However, nation-state actors have been found to test whether their malware is detected by such utilities:

>The [requirement list](https://wikileaks.org/ciav7p1/cms/page_12353654.html) of the \[CIA's\] Automated Implant Branch (AIB) for Grasshopper puts special attention on [PSP avoidance](https://wikileaks.org/ciav7p1/cms/page_14587218.html), so that any Personal Security Products like 'MS Security Essentials', 'Rising', 'Symantec Endpoint' or 'Kaspersky IS' on target machines do not detect Grasshopper elements.
>
> -[Wikileaks (Vault 7: Projects - Grasshopper)](https://wikileaks.org/vault7/#Grasshopper)

The term automated implant refers to malware designed for automated deployment or operation. Such automation can reduce the effort required for repeated targeted attacks, and it makes scaling the exploitation much more feasible.


>[!Important]
>Below, when we talk about malware **infecting** the endpoint, we are intentionally not limiting the attacker's capabilities. This means we assume the malware contains a chain of zero-day exploits that enables it to install a kernel-mode rootkit. In other words, we assume no software detects or blocks the malware and that the malware has full privileges and can thus execute arbitrary code.
>
>While such malware can always cause denial of service or loss of data, the problem we try to solve is **remote key and plaintext exfiltration**.

Because software has limitations in preventing key exfiltration, hardware-isolation-based systems have been designed to provide more robust security.

## TCB on a smart card

One approach to preventing exfiltration is to generate and store keys and perform cryptographic operations in a [secure cryptoprocessor](https://en.wikipedia.org/wiki/Secure_cryptoprocessor) of a smart card or a [hardware security module (HSM)](https://en.wikipedia.org/wiki/Hardware_security_module). These systems have rigorous security designs that significantly reduce the number of vulnerabilities. For example, the [Hardware Encrypted COMSEC Bundle by Purism](https://puri.sm/posts/hardware-encrypted-comsec-bundle-by-purism/) encrypts messages inside a smart card. The reduced TCB helps prevent modification of cryptographic operations and exfiltration of keys. However, despite the best efforts of companies, it is practically impossible to verify that there are no vulnerabilities, that governments have not [bribed the company to insert backdoors](https://www.reuters.com/article/us-usa-security-rsa-idUSBRE9BJ1C220131220), or that government agencies do not [replace products shipped to customers](https://arstechnica.com/tech-policy/2014/05/photos-of-an-nsa-upgrade-factory-show-cisco-router-getting-implant/). The major issue is that even if the design of the smart card is perfect in every aspect, it does not guarantee the confidentiality of communication:

![2_smartcard.png](images/15_security_design/2_smartcard.png)

Plaintext messages are still written using a keyboard connected to the insecure host computer. Thus, if an attacker has compromised the operating system and planted, e.g., a kernel- or API-based keylogger and screenlogger, plaintext messages can be accessed before encryption and after decryption. Malware can exfiltrate messages in real time or cache them for later exfiltration. Thus, while smart cards and HSMs are excellent when creating digital signatures, for example, they are not the solution for high-security messaging.


## TCB on an air-gapped system

For high-security communication, the general recommendation is to use something like [PGP](http://curtiswallen.com/pgp/) [on](https://www.youtube.com/watch?v=D_xrlAGzQfs) [an](https://www.schneier.com/blog/archives/2013/10/air_gaps.html) [air-gapped](https://web.archive.org/web/20170207004617/https://thetinhat.com/tutorials/misc/security-tools-journalists.html) [system](https://blog.cryptographyengineering.com/2013/03/here-come-encryption-apps.html), which is a significant improvement over smart cards, as the entire TCB, including plaintext I/O, is moved to a computer that cannot be reached from the network directly.

The main issue with this approach, however, is that the window of opportunity for malware to cross the air gap never closes.

A rough outline of the attack is as follows:
  1. The attacker first exploits the networked computer with sophisticated malware.
  2. When an encrypted message is first received from a contact, the malware spreads to the air-gapped computer via the ciphertext transmission media, e.g., a thumb drive.
  3. The next time a message is sent to the contact, the malware covertly exfiltrates the private key and all captured keystrokes (including the password that protects the private key) using the transmission media to the networked computer controlled by the attacker.

![3_airgapped_tcb.png](images/15_security_design/3_airgapped_tcb.png)

The primary tool for air-gapped messaging has always been PGP, which is problematic as it lacks forward secrecy: Once the private RSA key has been exfiltrated, all past and future messages protected by the key can be decrypted passively.

Such attacks have already been demonstrated both in laboratories and in the wild.
* [The Russian Fancy Bear APT group has used the Win32/USBStealer malware to exfiltrate, e.g., PGP keys, at least since 2005.](https://www.welivesecurity.com/2014/11/11/sednit-espionage-group-attacking-air-gapped-networks/)
* [In 2018, Mordechai Guri published a paper demonstrating the exfiltration of private keys from a cryptocurrency wallet.](https://arxiv.org/pdf/1804.08714)
* [In 2019, the GoldenJackal cyberespionage APT group exfiltrated data from air-gapped systems in a South Asian embassy in Belarus.](https://www.welivesecurity.com/en/eset-research/mind-air-gap-goldenjackal-gooses-government-guardrails)



## Split TCB architecture

A simple air gap is clearly not enough. However, by carefully evaluating each step of the previous example in isolation, a way to secure the endpoint becomes apparent:

1. The TCB on the air-gapped computer of the sender remains **clean** (which is not the same as being invulnerable; it simply means "not infected") as long as ciphertexts are only exported, clean (separate, never-before-used) removable media are used every time, and the old media are destroyed immediately after use.

2. If the air-gapped computer of the recipient only receives ciphertexts from the network, an arbitrary number of ciphertexts can be imported to the air-gapped computer. As long as the used removable media are immediately destroyed after the ciphertext has been imported, no malware that propagates to the air-gapped receiver computer can use the removable media as a return channel to exfiltrate keys or plaintexts.

![4_single_unidirectional_usb.png](images/15_security_design/4_single_unidirectional_usb.png)

The problem with this two-computers-per-endpoint approach, however, is that messages can be sent in only one direction. Human communication, however, is inherently bidirectional. The core idea of TFC is the realization that a separate set of computers can be added for replies...

![5_dual_unidirectional_usb.png](images/15_security_design/5_dual_unidirectional_usb.png)

...and that since the networked computers of the return channel can also be assumed to be compromised, a duplicate networked computer is not needed. The solution, therefore, is for each endpoint to have three separate computers: the TCB is split so that one computer only outputs ciphertexts and another only receives them. The third computer acts as a protocol converter that relays ciphertexts between the user's unidirectionally connected computers and the network.


![6_combined_unidirectional_usb.png](images/15_security_design/6_combined_unidirectional_usb.png)

To make the split TCB suitable for real-time instant messaging, removable media must be replaced with a unidirectional data transmission link that relies on asynchronous data transmission over protocols such as UDP or UART. But how is unidirectionality guaranteed? Running only a listener program on the receiver computer does not provide high assurance: malware that propagates to that system can trivially add sender functionality to establish a return channel. The answer is to remove the return channel at the hardware level. However, features such as [auto MDI-X](https://en.wikipedia.org/wiki/Medium-dependent_interface) make it impossible to enforce unidirectional UDP transmission over plain Ethernet. A simpler transmission protocol is required, and for that, UART with TTL- or RS-232-level voltages fits perfectly.


### Data diodes

Unlike bit-banged serial communication over GPIO, UART chips most likely have more than just rule-based limitations on Tx and Rx pin assignment. However, more assurance should be sought. Unidirectionality of communication can be guaranteed with a simple hardware device called a [**data diode**](https://en.wikipedia.org/wiki/Data_diode) that is placed between the sending and receiving interfaces. A data diode is a device that takes advantage of the fundamental laws of physics to define the direction of data flow. Data diodes are not a new invention, e.g., Fred Cohen [wrote](https://all.net/books/tech/dd.html) about them as far back as 1986.

Today, commercial data diodes are typically [EAL](https://en.wikipedia.org/wiki/Evaluation_Assurance_Level)-certified from level 1 all the way to 7+, and the prices [range](https://www.alliedsolutionsglobal.com/en/news/data-diode-cost-pricing-guide-singapore-malaysia-vietnam) from 20,000 USD all the way up to 150,000 USD.

The high security and cost of certified data diodes have motivated hardware hackers to craft their own DIY data diode designs to obtain similar hardware-enforced security:
* Historical TFC data diode designs from 2013 by the project author (me) were inspired by [the paper by Douglas W. Jones and Tom C. Bowersox on RS232 data diodes](https://homepage.divms.uiowa.edu/~jones/voting/diode/evt06paper.pdf). Original TFC data diodes used two **CNY75 optocouplers** powered via a ±5 V dual-rail power supply (batteries and later power supplies).
* In May 2015, Austin Scott wrote a [paper](https://sansorg.egnyte.com/dl/DtVPH6TxwkqK), *Tactical Data Diodes in Industrial Automation and Control Systems*, that used three daisy-chained **[fiber media converters](https://en.wikipedia.org/wiki/Fiber_media_converter)**.
* In June 2016, Arnaud Soullié from Wavestone created a similar project, [DYODE : Do Your Own Diode](https://github.com/wavestone-cdt/dyode), that builds on top of three daisy-chained **fiber media converters**.
* The data diode currently used in TFC is a slight modification of the design by a person using the pseudonym Sancho P, the [design of which he shared online](https://imgur.com/a/5Cv19) in October 2016. This data diode builds on top of the **HCPL-7723 optocoupler**. The PCB layout was designed by a person using the pseudonym cxcorp.
* In August 2017, a Hackaday [project](https://hackaday.io/project/21568-sd-card-data-diode-system) by a person using the pseudonym Int-Mosfet also built on top of Sancho P's design and the **HCPL-7723 optocoupler**.
* In October 2017, Soullié complemented the DYODE project with a mini version built from Raspberry Pi Zero SBCs that use the **HCPL-7723 optocoupler** over the RPi's UART channel for unidirectional communication. The design is remarkably similar to the one designed by Sancho P.
* In their April 2022 [paper](https://www.researchgate.net/publication/359921949_Protecting_Privacy_using_low-cost_Data_Diodes_and_strong_Cryptography), Krause et al. explored the options for cheap data diodes and tested Raspberry Pi GPIO circuits around the **6N136** and **HCPL-7723** optocouplers.

The circuit diagram of TFC's data diode and completed build are shown below:

![data_diode_circuit_diagram.png](images/shared/data_diode_circuit_diagram.png)

![data_diode_pcb.jpg](images/shared/data_diode_pcb.jpg)



TFC's data diode uses two [HCPL-7723](https://www.broadcom.com/products/optocouplers/industrial-plastic/digital-optocouplers/high-speed-cmos/hcpl-7723) optocouplers, each with two transducers that form a unidirectional gateway. On the sender side, depending on whether the output bit is one or zero, the high or low signal from the [FT232R UART](https://ftdichip.com/wp-content/uploads/2020/08/DS_FT232R.pdf) interface's Tx pin turns the LED inside the optocoupler on or off. The state of the LED is detected by the optocoupler's photodiode, and the reproduced signal is then amplified by the optocoupler's [TIA](https://en.wikipedia.org/wiki/Transimpedance_amplifier), and the signal is finally fed into the Rx pin of the receiving UART interface.

The optical gap enforces the intended direction of data transfer using an LED to transmit light and a photodiode to receive it. Although LEDs can exhibit a weak [photovoltaic effect](https://en.wikipedia.org/wiki/Photoelectric_effect) and photodiodes can theoretically emit light under certain electrical conditions, the HCPL-7723 contains no circuitry designed to support reverse communication. No practical reverse communication channel through the HCPL-7723 is known to have been demonstrated.

The hardware configuration that combines the data diodes with a split TCB has impressive security guarantees. It sets a one-time price tag on endpoint security. As long as the Source Computer (transmitter) doesn't output sensitive data (due to a programming error or pre-existing malware), the entire system remains secure against **remote** key and plaintext exfiltration with malware. Malware cannot propagate from the Networked Computer to the Source Computer, and malware that propagates from the Networked Computer to the Destination Computer (receiver) is unable to exfiltrate data back to the Networked Computer through the data diode.

While data diodes have impressive security guarantees, their main issue is that they are not reliable data transfer tools, as the sending side gets no signal about a dropped or malformed packet. The mitigations to this problem are discussed later in this article.


![7_split_tcb.png](images/15_security_design/7_split_tcb.png)

The data diodes in the illustration above are denoted by the standard diode symbol: Data can flow through them in the forward direction (indicated by the triangle-shaped arrowhead), but not in the reverse direction. The puzzled invader represents malware/an attacker unable to achieve its goal, that is, to propagate further and/or access sensitive content.


## Waterfall security and domains

In TFC, the Source Computer, Networked Computer, and Destination Computer form three separate **security domains**, where data flows
* From the Source Computer to the Networker via a **waterfall**,
* From the user's Networker to the contacts' Networkers over Wi-Fi/Ethernet, and
* From the Networker to the Destination Computer via another **waterfall**.
<!--TODO: Add new rendering-->
![waterfall_security.png](images/15_security_design/waterfall_security.png)

Secure use of TFC requires following an iron-clad rule for waterfall security: **Peripherals connected to some security domain must never be (re)connected to a higher security domain.**

Each security domain can use peripherals such as external monitors, keyboards, mice, printers, and scanners, but they must be permanently dedicated to each domain to prevent data exfiltration. Thumb drives used to exchange PSKs are an exception to this rule in that they are first connected to the user's Source Computer domain and later to the contact's Destination Computer domain. But not even PSK transmission media violate the iron-clad rule above.

If a peripheral such as a mouse or display is accidentally (or intentionally) connected to a lower security domain, it can still be used in that or a lower domain, but **NEVER** again in a higher security domain. The replacement peripheral for the domain must either come from a higher domain or be brand new and from sealed packaging.


## Office setup

Naturally, the layout above illustrating waterfall security is not how the user would actually want to place the hardware on an office desk. Below is an example of what a real TFC setup would look like. The peripherals on the external shelf are optional for simply chatting, but confidential attachments require analogue sources and/or loopback, such as the scanner and printer ink heads or the CMOS sensor of a digital camera.

<!--TODO: Add new rendering-->
![office_setup.jpg](images/15_security_design/office_setup.jpg)

In this example, the user runs
- Relay Program on a daily driver laptop with an external monitor, mouse, and keyboard. The laptop communicates with the internet through the Wi-Fi router. These are all highlighted in red.
- Transmitter Program on the Source Computer (in blue) that sits on the table to make typing easy while resting one's palms on the table.
- Receiver Program on the Destination Computer (in yellow), which is elevated above the Source Computer to make the chat experience more familiar. The keyboard and message input box below, with the conversation above, has been the default messaging app layout for over 25 years now.

The optional per-domain peripherals are placed on separate, marked shelves. The order of the shelves still follows the waterfall security order, but the user might prefer to organize them instead so that the shelves match the altitudes of each laptop on the desk. How the hardware is placed ultimately does not matter, as long as it's logical and intuitive to them and something they can be consistent about. **Remembering which is which by heart reduces the risk of connecting a peripheral to the wrong security domain.**

Note that TFC allows exporting data towards a lower security domain through the application. This makes it possible to use, e.g., an expensive DSLR camera for less sensitive work as well: You can import photos from the camera to the Source Computer and export them downstream to the Networker through the [Declassify feature](12_data_transport_1_declassify.md).

In the next article, we'll focus on the roles, security properties, and requirements of the three computers of a TFC endpoint.
