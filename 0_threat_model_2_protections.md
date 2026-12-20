# What TFC Protects You From

`Read time: <40 minutes`

This article covers TFC's configurations and explains which attacks they can automatically protect you from.

>[!Note]
>Proper security also requires understanding TFC's limitations, so make sure to also read the second article on [Attacks against TFC](0_threat_model_3_attacks.md).
>
>To ensure this article doesn't digress into the second article, caveats too long to fit in this article are marked with daggers (†). Multi-dagger items are explained briefly below the table. We will remind you about reading the second article at the end of this one.

## TFC setup configurations

TFC runs in three distinct configurations that offer varying levels of endpoint security and thus varying levels of overall security:
* Hardware-isolated configuration (maximum security)
* Qubes-isolated configuration (high security)
* Local Testing configuration and its data diode simulator variant (security matches metadata-private apps)

![](images/0_threat_model/tfc_configurations.png)

>[!Important]
>The majority of the screenshots of TFC on this wiki are taken from the `Local Testing configuration`, as it's the easiest way to take screenshots that capture the state of all three programs of one endpoint at the same time. This does **not** mean you should run TFC in the `Local Testing configuration`!

## Trust in peer configurations

While the configurations are interoperable in use, the user and their peers **should all** collectively select the configuration they consider secure enough for their needs. **This is because the security will only be as strong as its weakest link.**

TFC intentionally does not disclose the configuration used by the user to contacts for two reasons:
  1. Doing so would reveal to malicious contacts what type of attack works against a user's endpoint.
  2. The user could modify their endpoint to lie about the configuration anyway and create a false sense of security.

This design intentionally offloads the responsibility to the user: They must either check the endpoint configurations of their peers or assess whether they can trust their word and, if not, assume the worst. From a design perspective, removing the less secure options from TFC or removing compatibility between configurations wouldn't help. This is because nothing prevents users from editing the source code to make it run in less secure configurations or without artificial interoperability limitations.


## Hardware-isolated configuration

The **Hardware-isolated configuration** should be selected when the communication must stay secure even if an organized crime unit or nation-state actor tries to remotely hack your devices to steal the keys and/or messages from the endpoint.

Since this is the most secure configuration, there is no security reason related to remote key exfiltration not to use it.

That being said, if purchasing extra laptops and data diode components or having them discovered during a raid by the secret police of the authoritarian nation you reside in could get you in trouble, using another configuration may be safer. In these situations, simply connecting to the Tor network might be risky, so you should reassess whether the traffic of a less secure messaging tool would stand out less.

Furthermore, if this configuration is unnecessarily secure for your given threat model, the other configurations can provide more value by being less tedious to set up and use.


## Qubes-isolated configuration

In the **[Qubes](https://www.qubes-os.org/)-isolated configuration**, each TFC program runs in a dedicated Debian virtual machine (VM) called a qube. The Source and Destination VMs are isolated from the network by the [Xen hypervisor](https://xenproject.org/), and inter-VM data transfers are handled with [qrexec](https://www.qubes-os.org/doc/qrexec/) RPC calls.

The `Qubes-isolated configuration` adds **some** protection against remote key/plaintext exfiltration. It is not (and will never be) as secure as the `Hardware-isolated configuration`:
* If both the Networked VM running the Relay Program and the hypervisor are compromised with a chain of exploits in which one allows a VM escape, the endpoint security of the entire host OS will fail catastrophically.
* If the Networked VM is compromised and the attacker manages to compromise the Destination VM through qrexec's [vchan channel](https://doc.qubes-os.org/en/latest/developer/services/qrexec.html#qrexec-basics-architecture-and-examples), the attacker can then exfiltrate keys and plaintexts [via Xen's shared memory](https://github.com/QubesOS/qubes-issues/issues/6102#issuecomment-704593163) or establish a slow, control-flow-based covert channel, where, e.g., the RPC's `<buffer is full>` status is used to signal whether a bit in some sensitive key is one or zero.
* Furthermore, there are numerous bugs in CPUs that allow VMs to [access sensitive data of another VM via the CPU cache](https://github.com/QubesOS/qubes-issues/issues/6102#issuecomment-704593163).

That being said, architecture-wise, the `Qubes-isolated configuration` is still much, much more secure than, e.g., the `Local Testing configuration` or any other E2EE messaging app on a single networked OS, whether that OS is running as a host or as a Qubes guest VM. An attacker can compromise a networked OS via many paths, and if keys and plaintexts reside in that system, they are trivial to exfiltrate. In contrast, TFC's `Qubes-isolated configuration` has an extremely tiny attack surface, as compromising the Destination VM requires compromising the qrexec framework or TFC's RPC service:
* Xen/qrexec is much easier to secure than an entire OS, and only [124 Xen vulnerabilities](https://www.qubes-os.org/security/xsa/) over the past ~15.7 years have affected Qubes.
* TFC's RPC service merely caches the incoming ciphertexts into files. Furthermore, the stored data is always encoded in Base85, which adds to the protection against accidental execution that's already provided by the guest OS's access control lists.

The `Qubes-isolated configuration` should thus be used when the adversary is assumed to be in possession of some exploits but not in possession of rare Qubes-related exploits.


## Local Testing configuration

The `Local Testing configuration` is an easy way to test a complete TFC system (software and hardware) with just software, on a single Linux OS (Arch/Debian/Fedora). It is mainly intended for users who want to try out the features and study the system before buying TCB-side computers and building the data diode (or before installing Qubes for the related TFC configuration).

>[!Caution]
>**The `Local Testing configuration` does NOT provide meaningful endpoint security.**

If, however, your threat model does not include remote exploitation of your endpoint, the `Local Testing configuration` still offers superior protection against adversaries in the network who would try to observe the content and/or metadata of your communication. The `Local Testing configuration` is thus, under a similar threat model, an alternative to normal end-to-end encrypted (E2EE) apps like
* **Signal** (which does not anonymize the user with Tor by default) and
* **Cwtch** (where TFC provides post-quantum security).


The `Local Testing configuration` provides two types of weak isolation-based security:
  1. The Transmitter, Relay, and Receiver programs still communicate unidirectionally over sockets, meaning
     * The Transmitter Program's processes never read data from the Relay Program's processes, and
     * The Receiver Program's processes never send data back to the Relay Program's processes.

     Thus, low-power attacks from the network towards the Relay Program that aren't able to cross process boundaries are unable to exfiltrate keys.<br/><br/>

  2. The program is isolated from other locally run programs by the Linux window manager.<br/><br/>
     **WARNING:** This assumes you use a distro that uses **[Wayland](https://wiki.debian.org/Wayland)** instead of the **[X11](https://en.wikipedia.org/wiki/X_Window_System)** window system. This is because **X11** [does not protect](https://theinvisiblethings.blogspot.com/2011/04/linux-security-circus-on-gui-isolation.html) keyboard inputs to, e.g., the TFC Transmitter Program from other user-level applications running in the background.<br/><br/>
     As many popular distros, such as LMDE, Linux Mint, Xubuntu, and Lubuntu, still run X11 as of November 2026, it may be a good idea to run `$ echo "$XDG_SESSION_TYPE"` to check which display server protocol you're using.

## Which configuration should I choose?

* If you're going up against major nation-state adversaries, use the `Hardware-isolated configuration`.
* If you're going up against lesser nation-state adversaries or organized crime, you may also get away with using the `Qubes-isolated configuration`.
* If your threat model doesn't care about endpoint security, use the `Local Testing configuration`.<br/>Note that unless you need post-quantum security and metadata resistance, using Signal or Cwtch can provide a better user experience, as you get a more traditional user interface and/or cross-device support.

---

# Attacks TFC protects you from

This section will first cover the protections TFC provides for **content privacy**, followed by protections for **metadata privacy**.

In the comparison tables below,
* **Eve** is an eavesdropper who is monitoring traffic at the ISP level, and
* **Mallory** is a malicious active attacker who has compromised the Networked Computer and who is observing what
  * inputs the Relay Program receives from the network, the Transmitter Program, and local peripherals, and what 
  * the Relay Program displays or sends to the Receiver Program. Also,
* Columns for additional threat actors are added when applicable (e.g., malicious contacts and physical attackers).


## Content-privacy

### Passive collection

[Bulk interception](https://en.wikipedia.org/wiki/Upstream_collection) of the backbone of the Internet is the most common form of mass surveillance. Several nation-states [are known](https://cdt.org/insights/not-a-secret-bulk-interception-practices-of-intelligence-agencies) to collect traffic that transits through their Internet backbone. There are also smaller players like cyber-arms companies and individual hackers who might try to perform this on a smaller scale by [compromising routers](https://www.fbi.gov/contact-us/field-offices/portland/news/press-releases/oregon-fbi-tech-tuesday-building-a-digital-defense-against-the-vpnfilter-malware) or by [spoofing Wi-Fi access points](https://www.abc.net.au/news/2025-11-28/perth-michael-clapis-guilty-airport-data-theft-sex-videos/105442798).

In addition to threat actors, there are also messaging apps such as [Telegram](https://blog.cryptographyengineering.com/2024/08/25/telegram-is-not-really-an-encrypted-messaging-app/) that use what is called `client-server encryption` aka [encryption in transit](https://ssd.eff.org/module/what-should-i-know-about-encryption#encrypting-data-in-transit), where the messages are encrypted during delivery, but where the service provider that built the app has passive access to your messages by default. 

TFC's **always-on end-to-end encryption (E2EE)** protects content from all third parties. No computer routing your messages can read the message content, whether it's your Relay Program, your ISP, Tor nodes, or the Internet backbone routers. TFC's authors cannot access the messages either, both because of the E2EE, and because there is no vendor-controlled message routing infrastructure to begin with: All messages are delivered using random Tor nodes, run by volunteers [across the world](https://tormap.org/#lat=22.837&lng=44.121&zoom=3&day=2026-11-17).

| Configuration | Protects From Eve | Protects From Mallory | Details |
|---------------|-------------------|-----------------------|---------|
| HW-Isolated   | Yes               | n/a                   |         |
| Qubes         | Yes               | n/a                   |         |
| Local Testing | Yes               | n/a                   |         |

>[!Note]
>The `n/a` means `not applicable` (in this case, because Mallory doesn't operate at the Internet backbone level).    


### Quantum adversaries / HNDL attacks

Major nation-state actors are performing so-called [Harvest-Now-Decrypt-Later (HNDL)](https://en.wikipedia.org/wiki/Harvest_now,_decrypt_later) attacks, where they expect the traffic collected from the Internet's backbone to be decryptable one day with more powerful computers, notably, quantum computers. Thus, they are hoarding interesting data into their data centers for future decryption attempts. TFC's E2EE prevents HNDL attacks, as it is always protected with post-quantum algorithms:

* TFC's **always-on E2EE** uses 256-bit XChaCha20-Poly1305, a state-of-the-art symmetric cipher that resists a sufficiently large [quantum computer](https://en.wikipedia.org/wiki/Quantum_Turing_machine) running the applicable [Grover's algorithm](https://en.wikipedia.org/wiki/Grover%27s_algorithm).

* TFC's **Pre-Shared Keys (PSKs)** use the same symmetric cipher, and they thus remain secure against known attacks by cryptographically relevant quantum computers (CRQCs).

* TFC's main key exchange is the **ML-KEM-1024/X448** hybrid key exchange that uses
  * **[ML-KEM-1024](https://en.wikipedia.org/wiki/ML-KEM)** to protect against both classical and quantum attacks, and
  * **[X448](https://en.wikipedia.org/wiki/Curve448)** to protect against classical attacks and possible weaknesses (in the spirit of [the one found in RAINBOW](https://eprint.iacr.org/2022/214.pdf)) in the relatively young **ML-KEM-1024**.

| Configuration | Protects From Eve | Protects From Mallory | Details |
|---------------|-------------------|-----------------------|---------|
| HW-Isolated   | Yes               | n/a                   |         |
| Qubes         | Yes               | n/a                   |         |
| Local Testing | Yes               | n/a                   |         |




### Compromise of server-side logs

Storing plaintext messages on servers is a massive liability, as [data is a toxic asset](https://www.schneier.com/blog/archives/2016/03/data_is_a_toxic.html). There are numerous documented examples of such leaks ([TeleMessage](https://www.wired.com/story/how-the-signal-knock-off-app-telemessage-got-hacked-in-20-minutes/), [Tea](https://techcrunch.com/2025/07/29/tea-apps-data-breach-gets-much-worse-exposing-over-a-million-private-messages/), [HipChat](https://www.independent.co.uk/tech/hipchat-hacked-usernames-passwords-accessed-security-breach-a7701366.html), [Headero](https://www.techradar.com/pro/security/major-data-breach-at-popular-hookup-app-leaks-data-on-millions-of-users-see-if-youre-safe)). Even if the service is end-to-end encrypted, the server can still hoard metadata about users that can also be hacked ([LINE](https://www.lycorp.co.jp/en/news/announcements/007715)), and server-side metadata may also be disclosed in response to legal requests ([WhatsApp](https://therecord.media/fbi-document-shows-what-data-can-be-obtained-from-encrypted-messaging-apps)).

TFC is a [peer-to-peer](https://en.wikipedia.org/wiki/Peer-to-peer) messaging system that uses native software. Excluding packet routing, it runs exclusively on users' devices. The Tor Onion Service (i.e., the server) runs as part of the Relay Program on the user's Networked Computer and only sees encrypted data. Private keys or plaintexts are never uploaded to any third party in the network. There is no vendor-controlled routing infrastructure that could identify TFC traffic and collect its ciphertexts or metadata.

| Configuration | Protects From Eve | Protects From Mallory | Protects from server-side compromise | Details |
|---------------|-------------------|-----------------------|--------------------------------------|---------|
| HW-Isolated   | Yes               | Yes                   | n/a                                  |         |
| Qubes         | Yes               | Limited               | n/a                                  |         |
| Local Testing | Yes               | No                    | n/a                                  |         |


### Man-in-the-middle (MITM) attacks

All E2EE messaging apps (including TFC) are susceptible to [Man-in-the-Middle attacks](https://en.wikipedia.org/wiki/Man-in-the-middle_attack), where the attacker replaces the public keys with their own. During a MITM attack, the E2EE happens between the **user and the attacker**, and not between the **user and their contact**:
    
```mermaid
flowchart TB
    subgraph Normal["No attack"]
        direction LR
        A1[Alice] <-->|E2EE #1| B1[Bob]
    end

    subgraph MITM["MITM attack"]
        direction LR
        A2[Alice] <-->|E2EE #1| M[Attacker]
        M <-->|E2EE #2| B2[Bob]
    end

    Normal ~~~ MITM
```

Messaging systems can block this attack by providing a way to verify that users' devices received the correct public keys. The typical way is to include public key fingerprints that users can compare over a separate, authenticated channel.

In TFC:
* The fingerprints are two 75-digit values that provide `log₂(10⁷⁵) = 249.14` bits of entropy each.
* The fingerprints are `domain-separated, keyed hashes of the shared secret`, meaning an attacker cannot correlate public keys with fingerprints, as long as the user has enough contacts to make it hard to guess which one is being verified.
* The fingerprints can be marked with 12 trust levels that remind you how well the contact is verified.
* Verifying the fingerprints is not forced, but must be considered a mandatory part of the public key exchange. 
* There are no key change warnings because TFC's keys are always exchanged manually. Exchanging new keys drops the verification level back to 0.
* MITM attacks against PSK exchanges done face-to-face are not realistic attacks, but dead drops carry an interception risk.

| Configuration | Protects From Eve | Protects From Mallory | Details |
|---------------|-------------------|-----------------------|---------|
| HW-Isolated   | Yes               | Yes                   |         |
| Qubes         | Yes               | Limited               |         |
| Local Testing | Yes               | No                    |         |




### Existential forgeries

**Existential forgery** refers to an attacker's ability to craft a message that passes the cryptographic message authentication process, allowing the attacker to inject a new message into a conversation or modify an incoming message from another sender.

The **[Poly1305 Message Authentication Code (MAC)](https://cr.yp.to/mac/poly1305-20041101.pdf)** provides a 128-bit tag that provides strong protection against an attacker forging a valid message. Existential forgeries are computationally infeasible in practice, and failed forgery attempts immediately trigger a notification to the user. The MAC algorithm is a universal hash function, and there is a [proof of its security](https://eprint.iacr.org/2014/613.pdf). TFC's hash ratchet means each MAC key is used exactly once.

| Configuration | Protects From Eve | Protects From Mallory | Details |
|---------------|-------------------|-----------------------|---------|
| HW-Isolated   | Yes               | Yes                   |         |
| Qubes         | Yes               | Limited               |         |
| Local Testing | Yes               | No                    |         |




### Replay attacks

A [replay attack](https://en.wikipedia.org/wiki/Replay_attack) is an attack where an attacker resends an encrypted message in an attempt to make the messaging application display the same message again.

The [hash ratchet](https://www.youtube.com/watch?v=9sO2qdTci-s#t=1m34s) mechanism used in TFC provides per-message [forward secrecy](https://en.wikipedia.org/wiki/Forward_secrecy). This means:
1. Each per-contact keyset remembers the ratchet counter value of the most recent packet. The Receiver Program refuses to decrypt a message with a repeated or expired ratchet counter value. The ratchet counter value itself is encrypted with a separate, static header key to prevent modifying the value.
2. The old key that could decrypt the first instance of the ciphertext is overwritten immediately after use with a new decryption key, derived with [BLAKE2b](https://www.blake2.net/blake2.pdf), a [cryptographic hash function](https://en.wikipedia.org/wiki/Cryptographic_hash_function). Thus, the old key that could've decrypted the replayed packet has been replaced by the time the replayed packet arrives.

| Configuration | Protects From Eve | Protects From Mallory | Details |
|---------------|-------------------|-----------------------|---------|
| HW-Isolated   | Yes               | Yes                   |         |
| Qubes         | Yes               | Limited               |         |
| Local Testing | Yes               | No                    |         |




### Remote key exfiltration attacks after setup

All standard messaging apps are trivially vulnerable to powerful attackers hacking the Internet-facing device that runs the messaging app. This attack is typically considered to be out of scope for a messaging app vendor, because there is no strong protection outside writing perfect code for the application. Furthermore, that perfection would have to extend to the entire software stack, which includes tens of millions of lines of code the vendor is not in control of, such as the operating system, its drivers, and shared libraries, as well as all other software the user has installed.

These Computer Network Exploitation (CNE) attacks might sound like a non-issue as they have traditionally been considered targeted surveillance, but it turns out nation-states are rapidly automating them, meaning these attacks will become 
[the](https://www.washingtonpost.com/world/national-security/us-spy-agencies-mounted-231-offensive-cyber-operations-in-2011-documents-show/2013/08/30/d090a6ae-119e-11e3-b4cb-fd7ce041d814_story.html) 
[mass](https://theintercept.com/2014/03/12/nsa-plans-infect-millions-computers-malware/) 
[surveillance](https://theintercept.com/document/2015/06/11/sidtoday-interview-sid-hacker/) 
[of](https://www.wired.com/story/how-spies-will-circumvent-encryption-anyway/) 
[tomorrow](https://citizenlab.ca/research/how-discover-tech-turned-targeted-ads-into-a-pipeline-for-spyware/).

TFC's hardware data diodes ensure that malware that compromises the user's endpoint has no bidirectional access to either of the TCB halves (Source and Destination Computers) that contain the secrets (keys and plaintext messages):
  * The **Source Computer** can't receive malware because the data diode blocks all incoming traffic, and a clean device won't output sensitive keys out on its own.†
  * The **Destination Computer** can get infected, but the malware cannot use the serial gateway to send keys out because the data diode blocks all outbound traffic.†
  * The **Networked Computer** can be bidirectionally accessed by the remote attacker, but it contains no secrets, and only has access to public keys and ciphertexts.

As far as we know, TFC is currently the **only** messaging system that offers this type of protection. The only alternatives are QR-code-scanning-based, air-gapped messaging systems: [Hak5 (2013)](https://www.youtube.com/watch?v=D_xrlAGzQfs), [qryptr (2023)](https://github.com/gappuser/qryptr),  [Monolith (2026)](https://monolith-sec.com), and [AirGap (2026)](https://airgapmessenger.com), and as the [security design explains](15_security_design_2_the_issue_of_endpoint_security.md#tcb-on-an-air-gapped-system), there have already been attacks that cross the airgap.



| Configuration | Protects From Eve | Protects From Mallory | Details                                               |
|---------------|-------------------|-----------------------|-------------------------------------------------------|
| HW-Isolated   | n/a               | Yes                   |                                                       |
| Qubes         | n/a               | Limited††             | qrexec-based VM isolation has a return channel.       |
| Local Testing | n/a               | No                    | App-process level isolation is virtually meaningless. |

†† As discussed [above](#qubes-isolated-configuration), Qubes is not endpoint secure against the most sophisticated attacks.


### Context-aware message manipulation after CNE

**Context-aware message manipulation after CNE** means a remote attacker's ability to fabricate or modify messages on a compromised endpoint in a way that is consistent with the ongoing conversation, misleading participants about what others have actually said.

Unlike existential forgeries, this attack does not require breaking message authentication. Instead, it assumes the attacker can push malware through the ciphertext delivery mechanism to compromise the software responsible for decrypting and displaying messages.

Protection against this attack depends on key and plaintext exfiltration security: If the attacker cannot obtain keys and/or plaintexts, they cannot learn the context of the conversation and thus cannot reliably fabricate contextually convincing messages.


| Configuration | Protects From Eve | Protects From Mallory | Details                                               |
|---------------|-------------------|-----------------------|-------------------------------------------------------|
| HW-Isolated   | n/a               | Yes                   |                                                       |
| Qubes         | n/a               | Limited               | qrexec-based VM isolation has a return channel.       |
| Local Testing | n/a               | No                    | App-process level isolation is virtually meaningless. |




### Exfiltration attacks against a permanently seized endpoint

**Exfiltration Attacks Against a Permanently Seized Endpoint** means an attacker's ability to compromise data on the endpoint after permanently seizing it.

End-to-end encryption protects messages during delivery, but it cannot protect their confidentiality if an attacker obtains the encryption keys needed to decrypt them. TFC's hardware isolation is intended to prevent remote key exfiltration; it does not make the devices invulnerable to physical attacks.

TFC's first line of defence is the Tor Onion Service-based architecture, which makes targeted physical attacks harder, as Tor hides the user's identity, IP address, and geolocation.

If the security Tor provides fails and the endpoint is seized, TFC provides the following protections:
  - **Encrypted databases** that use
    * Strong **XChaCha20-Poly1305** symmetric encryption.
    * **Argon2id** password hashing, with automatically tweaked parameters for maximum memory hardness.††
    * A custom database format that ensures databases (except the log file) are **padded** to a constant size.
  - **Forward secrecy** that prevents decrypting past conversations:
    * A BLAKE2b-based **hash ratchet overwrites used encryption keys** immediately after decryption.
    * TFC message **logging is disabled by default**, meaning the attacker cannot recover the conversations.
    * **Self-destructing messages** are automatically removed from the devices if they are too old, including from the log file.†††
    * TFC also has **whispered messages** that aren't logged at all.††††
  - **Granular access controls**
    * Practically every security-critical action and feature of TFC is initially **password-locked**. You can opt out of them in the settings. 
  - **Screen lock**
    * TFC provides a **screen lock** button and a hotkey for fast screen locks or program exits.
    * TFC also has a **timer** for the screen lock that automatically locks the Transmitter and Receiver Programs after 5 minutes. The timer value can be adjusted freely from `1 second` all the way to `604800 seconds = 7 days`.
  - **Wipe command**
    * If the user has time to react, TFC's wipe command attempts to **shred all user data** from the drives and powers off the systems. Note that wear leveling of SSDs prevents overwriting data reliably. Using an HDD on the Destination Computer may be a safer option despite its tiny acoustic exfiltration channel.

```
††   Argon2id only increases a password's resistance to cracking; it doesn't make an easy password uncrackable.
†††  A contact can disable log file deletion from settings.
†††† A contact can still choose to log whisper messages from settings.
```

As wiping doesn't uninstall TFC, additional protection to conceal TFC's presence **SHOULD** be sought through [Full Disk Encryption (FDE)](https://en.wikipedia.org/wiki/Disk_encryption), typically [LUKS](https://en.wikipedia.org/wiki/Linux_Unified_Key_Setup) that is enabled when the OS is installed. 

Mallory can, in principle, exfiltrate all data from the `Local Testing configuration` and, with the right exploits, from the `Qubes-isolated configuration`. Thus, breaking the FDE of the endpoint might not be even necessary, as the attacker already has the data.

| Configuration | Protects Data on Seized Endpoint | Protects Data on Seized Endpoint + Mallory | Details |
|---------------|----------------------------------|--------------------------------------------|---------|
| HW-Isolated   | Depends                          | Depends                                    |         |
| Qubes         | Depends                          | Limited                                    |         |
| Local Testing | Depends                          | No                                         |         |


#### What you should do
TFC's hardware isolation is primarily intended to prevent **remote** exfiltration, not to make a seized endpoint invulnerable. If physical seizure is part of the threat model:

* Use hardware with good anti-tamper protections. Good options to consider here include laptops such as
  Purism Librem, NitroPad, NovaCustom, or enterprise-grade laptops (ThinkPads, EliteBooks, Latitudes, Toughbooks, etc.).
* Use computers with DDR5, as its RAM decays [up to 120x faster](https://blog.3mdeb.com/2024/2024-12-13-ram-data-decay-research/) when compared to DDR4.
* If using a desktop computer, lock the case to prevent rapid cooling of RAM during a [cold boot attack](https://en.wikipedia.org/wiki/Cold_boot_attack).
* Secure the devices physically with full-disk encryption and a strong password.
* Use a strong TFC master password; Argon2id does not compensate for a weak password.
* Limit message logging
  * Preferably do not enable message logging, and ask your contact to do the same
  * Or enable self-destructing messages and set them to as short a time as possible
  * And/or delete most sensitive messages after sending them
  * And/or use whisper messages for sending the most sensitive messages.


### Shoulder surfing

TFC allows the user to quickly deselect the active conversation by entering a message containing just two spaces, i.e., <kbd>space</kbd>, <kbd>space</kbd>, <kbd>enter</kbd>. The conversation can then be reselected form the GUI when the user wants to continue it. 

TFC's settings allow the user to customize this hotkey to alternatively 
  - Clear the ephemeral chat log,
  - Lock the TFC endpoint, or
  - Exit TFC on all three devices.

Note that during traffic masking the command will take a moment to propagate to the Receiver Program.


<!--
  __  __      _            _       _          _____      _                       
 |  \/  |    | |          | |     | |        |  __ \    (_)                      
 | \  / | ___| |_ __ _  __| | __ _| |_ __ _  | |__) | __ ___   ____ _  ___ _   _ 
 | |\/| |/ _ \ __/ _` |/ _` |/ _` | __/ _` | |  ___/ '__| \ \ / / _` |/ __| | | |
 | |  | |  __/ || (_| | (_| | (_| | || (_| | | |   | |  | |\ V / (_| | (__| |_| |
 |_|  |_|\___|\__\__,_|\__,_|\__,_|\__\__,_| |_|   |_|  |_| \_/ \__,_|\___|\__, |
                                                                            __/ |
                                                                           |___/ -->



## Metadata-privacy

Metadata means all information about communication except the message content itself. This includes who talks to whom, when, how much, who is on their contact list, and what type of information was exchanged. Metadata can be much more revealing than the conversation itself:
  - Knowing that `Bob Smith from London made a 2-minute call to an HIV testing clinic reservation number
    immediately after it opened, on the morning of Monday, June 1, 2026` reveals a lot. 
  - A call recording where `someone makes an appointment for something, somewhere, for the next day at 8 am, under the 
    alias Mr. Berrycloth` says much less.

Below is a dissection of different types of metadata about user activity and who can obtain that information.

The amount of metadata TFC leaks depends on endpoint configuration and, in some situations, whether the `traffic masking` setting is enabled. When it is enabled, the Transmitter Program will output a constant stream of noise messages to the Receiver Program of the selected contact or members of the selected group.


### Correspondent metadata

#### Registration, IP addresses, and real-life identity of the user

TFC has no concept of user registration. The peer-to-peer architecture has every user run a set of Tor Onion Services and Torified `requests` clients through which ciphertexts are exchanged.

**Networked Computer files**: Since the Relay Program reveals nothing about the identity of the user or their contacts, the identity of the user is not revealed even to Mallory. However, as any personal files, browser history, logins to services, etc., on the Networked Computer can reveal the identity of the user, use of a [Tails live USB](https://tails.net/) (that does not store personal files) is highly recommended. Registration details of the Networked Computer's hardware can also deanonymize the user, so the use of commercial off-the-shelf (COTS) hardware paid with cash is highly recommended.

**IP addresses**: Normal operating systems on the Networked Computer do not force all connections via Tor by default. This can trivially reveal the user's IP address to Mallory. Use of Tails OS (which enforces Tor routing) on the Networked Computer is highly recommended. This is because on Tails, a tool called [Onion Grater](https://github.com/Whonix/onion-grater) is used to whitelist applications' rights to request, e.g., the public IP address of the endpoint. If more privacy is needed, the user should consider [wardriving](https://en.wikipedia.org/wiki/Wardriving), i.e., looking for an open Wi-Fi access point that doesn't block Tor.


| Configuration     | Protects From Eve | Protects From Mallory | Details |
|-------------------|-------------------|-----------------------|---------|
| HW-Isolated+Tails | Yes               | Yes                   |         |
| HW-Isolated       | Yes               | Limited               |         |
| Qubes             | Yes               | Limited               |         |
| Local Testing     | Yes               | No                    |         |


#### Social graph and identities of contacts

The **social graph** is the information about who the user talks to, i.e. who is on the user's contact list.

Contact lists of TFC are explicitly hosted locally, on the users' endpoints. The Relay Program needs to have access to the list of TFC addresses of contacts to be able to exchange ciphertexts with them. However, the nicknames and plaintext messages of the conversations are not available to the Relay Program. As all TFC users are anonymous, the Relay Program does not have access to the IP address of the contact or access to the outer Tor nodes selected by the contact for the Tor circuit.

Regardless of the traffic masking setting, Eve learns nothing about the social graph of the user. However, Mallory can see which call signs (Onion Services) the user talks to, as well as what kind of groups the user has formed from them, and when the user talks to the group. Mallory will not be able to learn whether an **incoming** message from a contact is a private message or a group message unless she has also compromised the Networked Computer of the sender. However, as long as Mallory is unable to determine the real-life identities of users, their deanonymized social graph remains hidden.

| Configuration     | Protects From Eve | Protects From Mallory | Details |
|-------------------|-------------------|-----------------------|---------|
| HW-Isolated+Tails | Yes               | Yes††                 |         |
| HW-Isolated       | Yes               | Yes††                 |         |
| Qubes             | Yes               | Limited               |         |
| Local Testing     | Yes               | No                    |         |

†† The contacts' endpoint security setup and OPSEC processes determine Mallory's ability to deanonymize contacts.

#### Profile unlinkability
By default, TFC uses pairwise addresses between contacts. This means your contacts can't prove from the profiles that they're talking to the same person (you). Note that group chats require you to share the TFC address of the profile with each group member, meaning group members can determine they're talking to the same address, and, if anyone knows your identity, link that address to you. Eve cannot link your TFC addresses, but Mallory can.

| Configuration     | Protects from Malicious Contacts | Protects From Eve | Protects From Mallory | Details |
|-------------------|----------------------------------|-------------------|-----------------------|---------|
| HW-Isolated+Tails | If siloed to 1:1 profile         | Yes               | No                    |         |
| HW-Isolated       | If siloed to 1:1 profile         | Yes               | No                    |         |
| Qubes             | If siloed to 1:1 profile         | Yes               | No                    |         |
| Local Testing     | If siloed to 1:1 profile         | Yes               | No                    |         |

### Content metadata

TFC uses Relay-to-Relay cover traffic by default to conceal the quantity and timing of real messages from observers of network traffic. The optional TCB-to-TCB `traffic masking` feature (abbreviated `TM` in the tables below) masks message quantity, timing, and data type also from Mallory (who has compromised the Networked Computer). It does this by sending cover traffic from the Transmitter Program to the Receiver Program for the selected conversation.


#### Message length

When traffic masking is disabled, Eve can only see Tor traffic, but Mallory can see how many packets the Source Computer outputs to each contact. However, since TFC applies compression and adds padding to the compressed message to round its length up to the next multiple of 255 bytes before encryption, Mallory does not learn the exact length of a message or file.

When traffic masking is enabled, even Mallory will be unable to tell when a message or file transmission starts or stops. The moment the transmission of a message or a file completes, the next packet will again be a noise packet.

| Configuration        | Protects From Eve | Protects From Mallory | Details |
|----------------------|-------------------|-----------------------|---------|
| HW-Isolated+Tails+TM | Yes               | Yes                   |         |
| HW-Isolated+Tails    | Yes               | No                    |         |
| HW-Isolated+TM       | Yes               | Yes                   |         |
| HW-Isolated          | Yes               | No                    |         |
| Qubes+TM             | Yes               | Limited               |         |
| Qubes                | Yes               | No                    |         |
| Local Testing+TM     | Yes               | No                    |         |
| Local Testing        | Yes               | No                    |         |


#### Chat quantity

An attacker who is able to observe the number of messages can infer closeness and/or importance of the contact to the user.

When traffic masking is disabled, Eve only sees that a burst of Tor cells was uploaded to the network. However, Mallory can see when and how many messages the user sends to each contact. It should be noted that Relay-to-Relay cover traffic does not hide large file transfers, and sending multiple files to a single recipient can allow inferring chat quantity in end-to-end correlation attacks.

When traffic masking is enabled, the Source Computer will output a constant stream of noise messages to the Networked Computer. To prevent the user from accidentally revealing interaction with contacts, changing the active recipient of messages is disallowed. That way, TFC hides the quantity and schedule of output messages from both Eve and Mallory. It should be noted, however, that the use of the Networked Computer reveals to Mallory that the user is present. It does not indicate TFC is being currently operated unless the user interacts with TFC's Relay Program (e.g., if the user closes and reopens the application or if they explore groups or the active Tor circuits).

| Configuration        | Protects From Eve | Protects From Mallory | Details |
|----------------------|-------------------|-----------------------|---------|
| HW-Isolated+Tails+TM | Yes               | Yes                   |         |
| HW-Isolated+Tails    | Yes               | No                    |         |
| HW-Isolated+TM       | Yes               | Yes                   |         |
| HW-Isolated          | Yes               | No                    |         |
| Qubes+TM             | Yes               | Limited               |         |
| Qubes                | Yes               | No                    |         |
| Local Testing+TM     | Yes               | No                    |         |
| Local Testing        | Yes               | No                    |         |


#### Chat schedule

An attacker who is able to observe when the users exchange messages can infer time zones from business hours, etc.

If traffic masking is disabled, unless the user sends a file, Eve can't tell when real traffic is being output, but Mallory can.

If traffic masking is enabled, Eve can't tell when even a file is being output, but Mallory can, provided they can defeat the endpoint security (in principle possible for Qubes).

| Configuration        | Protects From Eve | Protects From Mallory | Details |
|----------------------|-------------------|-----------------------|---------|
| HW-Isolated+Tails+TM | Yes               | Yes                   |         |
| HW-Isolated+Tails    | Limited           | No                    |         |
| HW-Isolated+TM       | Yes               | Yes                   |         |
| HW-Isolated          | Limited           | No                    |         |
| Qubes+TM             | Yes               | Limited               |         |
| Qubes                | Limited           | No                    |         |
| Local Testing+TM     | Yes               | No                    |         |
| Local Testing        | Limited           | No                    |         |

#### Type of data transmitted

The type of data here refers to whether the packet contains a message fragment, a file fragment, or placeholder data.

When traffic masking is disabled, sent files appear to Eve as large bursts of Tor cells. Identifying the burst as a file transmission requires a traffic confirmation attack. Mallory, on the other hand, can see when the user outputs files.

When traffic masking is enabled, the Source Computer will output messages and files inside assembly packets, amidst noise packets. As all these packets look identical to Mallory, the type of transferred data is hidden from both Eve and Mallory.

| Configuration        | Protects From Eve | Protects From Mallory | Details |
|----------------------|-------------------|-----------------------|---------|
| HW-Isolated+Tails+TM | Yes               | Yes                   |         |
| HW-Isolated+Tails    | Yes               | No                    |         |
| HW-Isolated+TM       | Yes               | Yes                   |         |
| HW-Isolated          | Yes               | No                    |         |
| Qubes+TM             | Yes               | Limited               |         |
| Qubes                | Yes               | No                    |         |
| Local Testing+TM     | Yes               | No                    |         |
| Local Testing        | Yes               | No                    |         |


#### Desire for content-privacy

If a messaging system leaks information about the desire to hide content by enabling opt-in end-to-end encryption, this type of metadata leaks. 

Since TFC uses always-on end-to-end encryption, this metadata is always hidden. But if the use of TFC is fingerprinted by an attacker, it will leak the intent to hide data even from hackers. However, this may still be the lesser of two evils if the alternative is for the hackers to gain access to the content. 


#### Desire for metadata-privacy

If a messaging app leaks the intent to hide metadata by enabling opt-in measures, it may reveal to attackers when the user is taking extra precautions against them.

TFC's Relay-to-Relay traffic masking hides the intent to protect metadata from Eve. Mallory can always tell if the user enables the TCB-to-TCB traffic masking to hide metadata from them.

| Configuration        | Protects From Eve | Protects From Mallory | Details |
|----------------------|-------------------|-----------------------|---------|
| HW-Isolated+Tails+TM | Yes               | No                    |         |
| HW-Isolated+Tails    | Yes               | No                    |         |
| HW-Isolated          | Yes               | No                    |         |
| Qubes+TM             | Yes               | No                    |         |
| Qubes                | Yes               | No                    |         |
| Local Testing+TM     | Yes               | No                    |         |
| Local Testing        | Yes               | No                    |         |


##### Existence of onion service and the fact that TFC is used

Assuming Eve does not know the full TFC address, she is unable to decrypt the blinded Introduction Points in the Onion Service descriptor to establish a connection to the server.

Since Mallory is assumed to have control over the Networked Computer, she knows both the Onion Service's address and that it represents a TFC endpoint. However, since each TFC user is anonymous and looks alike, it is difficult for her to know which computers she should compromise in the first place. The fact that it's hard to even figure out who is using TFC (and where they are physically located) makes close-proximity attacks very difficult.


## Attacks against TFC

This article covered only the first part of TFC's threat model: attacks it can protect you from. Compromised Relay and Receiver Programs can still trick users into exporting secrets, and some attacks are outside TFC's threat model. Obtaining proper security requires you to understand these limitations too; thus, you need to also read the [second article](0_threat_model_3_attacks.md) on attacks against TFC.