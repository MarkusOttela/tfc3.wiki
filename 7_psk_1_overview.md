# PSK Overview

`Read time: 10 minutes`

>[!Warning]
>Pre-Shared Keys (PSKs) are an optional expert feature, and using them requires following instructions to the letter. You and your contact must read the PSK-related articles beforehand to know what you are getting into.


## What are the benefits of PSKs?

### Stronger notion of post-quantum security:

TFC's ML-KEM-1024/X448 hybrid key exchange assumes that the relatively new post-quantum component is safe against classical and quantum attacks. In case it turns out there's a classical attack against ML-KEM-1024, the X448 component will still provide protection until large enough quantum computers can break it with the so-called [Shor's algorithm](https://en.wikipedia.org/wiki/Shor%27s_algorithm). The timeline of quantum computers is unpredictable. [Current estimates](https://globalriskinstitute.org/publication/quantum-threat-timeline-report-2025b/) of when Cryptographically Relevant Quantum Computers (CRQCs) appear range from the 2030s to the 2040s. But there is also [some skepticism](https://spectrum.ieee.org/the-case-against-quantum-computing) about whether there are unsurpassable obstacles in engineering or at a more fundamental level that prevent building CRQCs.

To maximize post-quantum security, TFC provides the option to use [Pre-Shared Keys](https://en.wikipedia.org/wiki/Pre-shared_key) in place of ML-KEM-1024. The best-known generic quantum attack against symmetric keys uses [Grover's algorithm](https://en.wikipedia.org/wiki/Grover%27s_algorithm). Grover's algorithm requires `Θ(√N)` iterations, where `N` is the number of possible keys, meaning TFC's 256-bit PSKs have approximately 128 bits of security against quantum key search.

At `Θ(√N)`, i.e., at the Grover-reduced 128-bit search complexity, assuming 10 billion Grover iterations per second, the attack would take on the order of `10²⁰` years. Thus, the 128-bit security margin against Grover is more than enough.

With the introduction of ML-KEM-1024, PSKs are no longer strictly necessary to obtain post-quantum security in TFC, but

- If you can't take the risk that ML-KEM-1024 has an undiscovered weakness similar to what [RAINBOW had](https://eprint.iacr.org/2022/214.pdf),
- If you know and trust your contact, and you know meeting them is safe, and
- If you and your contact are willing to jump through hoops and obtain additional hardware,

PSKs may be a more secure option for you.

### Less typing

By using PSKs, you are spared from the daunting task of typing the hybrid public keys. Typing a single public key requires about 18-20 minutes of concentrated work. If you intend to meet with the contact anyway to compare the public key fingerprints to maximize trust in the authenticity of the public keys, exchanging PSKs can require less total effort.

The recommended method for exchanging PSKs is to use ciphertext **printouts**, which means you won't get rid of all typing. But the amount of typing is only 5% of that of the hybrid key (125 vs. 2600 symbols), which should save you about 17 minutes of typing effort, and the 1 minute 20 seconds of typing that we measured to remain, is cognitively **much** less taxing.


## What are the downsides of PSKs?

### Fetching The PSK Can Be Dangerous

>[!Warning]
>**Meeting** the contact is not always safe or even possible due to distance and the cost of travel. Exercise caution and **NEVER** use PSKs with strangers.

>[!Warning]
>**Dead drops** may sound safer, especially if they're in a public place, but a malicious or compromised contact can lead to the adversary monitoring the dead drop. History has many examples of spies getting arrested and consequently expelled or even executed for visiting a dead drop. A malicious contact could also be monitoring the spot.


### Using PSKs requires purchasing additional hardware

TFC has two ways to exchange PSKs:

#### 1. **PSK Printouts** (strongly preferred):

This requires both you and your contact to purchase an inkjet/laser printer that is dedicated to the Source Computer to print the encrypted PSKs. This option is strongly preferred as

- There's a smaller attack surface from the side of the contact (more about that below),
- You can reuse the printer as long as you can buy ink for it, and
- You can also print public key fingerprints for verification over a face-to-face meeting.

#### 2. **Thumb drives**:

This requires both you and your contact to purchase

- Two cheap, brand-new thumb drives (or microSD cards or whatever works for you) per key exchange with a contact. The thumb drives will be single-use and destroyed afterwards, so using cheap COTS hardware is ideal.
- A fourth, air-gapped computer dedicated to the purpose of moving the contact's PSK file to your trusted thumb drive.
  This computer can be a potato-tier laptop bought anonymously from a yard sale; if it can boot Tails from a DVD or a thumb drive, it's fine.

As both approaches require both of you to make additional investments, make sure you both agree on the PSK exchange medium beforehand.


### The hardware introduces a different attack surface

Here we'll cover the worse option first:

**Thumb drives (worse option)**

If your contact is malicious, it is possible they give you a thumb drive that contains

1. Malware that [takes over Destination Computer when plugged in](https://thehackernews.com/2026/12/usb2shell-linux-kernel-flaw-lets.html?) and that uses its internal wiring or the thumb drive itself as a covert cellular modem that steals keys from your Destination Computer. An attack similar to this was pulled off in Oct. 2026 when the `Ledger Nano X wallets` [exfiltrated the users' cryptocurrency wallet private keys over a covert cellular modem](https://www.tomshardware.com/tech-industry/cryptocurrency/store-bought-hardware-crypto-wallets-had-secret-chips-installed-that-enabled-stealing-crypto-recovery-phrases-usd93-million-and-counting-stolen-thanks-to-implanted-esim-and-lte-modules-in-ledger-wallets).

2. A USB killer device that destroys the Destination Computer with a high-voltage electric shock.

Because of this, the contact's PSK must be moved to a second thumb drive that you have purchased yourself, using the fourth air-gapped computer described above, which is used exclusively for this purpose. This way, if you encounter such malicious hardware, the cellular modem doesn't have data to exfiltrate, and the USB killer won't fry your Destination Computer.

>[!caution]
>Accidentally connecting the contact's PSK thumb drive to your Source Computer instead of your Destination Computer requires you to assume your Source Computer is now infected. The malware on it might then sneak the encryption keys to the Networked Computer through the data diode without you noticing.<br/><br/>
><span style="color: red; font-weight: bold">AN INFECTED SOURCE COMPUTER DESTROYS YOUR ENDPOINT SECURITY!</span><br/><br/>
>What makes this worse is that it's more of a question of when it happens than if it happens. If you decide to use PSK thumb drives, the very least you should do is cover all USB ports of the Source Computer with tape that you remove only when you're creating a PSK. This ensures you only plug in USB devices with conscious intent after a bit of effort to remove the tape, as opposed to just plugging something in when you're distracted or spaced out.

**PSK printouts (safer option)**

You can significantly reduce the attack surface that can compromise your Destination Computer by using the PSK printouts. However, you and your contact need to make sure the printout is not captured by the adversary through visual collection.

Many printers are also bundled with wireless connectivity these days, making it harder to prevent remote access that could leak what you print. Thus, the printer must be USB-only, with no option for wireless connectivity. If present, the wireless modules (Wi-Fi **and** Bluetooth) must be removed from the printer's main board.

Some printers have been [documented](https://bchtechnologies.com/blogs/questions-and-answers/can-you-use-a-printer-after-removing-the-wi-fi-module-heres-what-you-need-to-know) to stop functioning if the wireless module is removed. Other printers like the [OpenPrinter](https://www.opentools.studio/) will require [desoldering a capacitor from the Raspberry Pi Zero W SoC controller](https://github.com/DesobedienteTecnologico/rpi_disable_wifi_and_bt_by_hardware) to cut the connection to its [PCB-traced, ProAnt Niche antenna](https://magazine.raspberrypi.com/articles/pi-zero-w-wireless-antenna-design). Providing per-printer instructions is out of scope for a project like TFC.

It may be a good idea to look for an older, USB-only printer from a random yard sale or flea market. Just make sure you can still buy ink for it.

What's printed on paper is the same data that would be on the thumb drive: the encrypted PSK. Thus, if the attacker can guess or brute-force your password, they will be able to decrypt the messages sent by the TFC user who printed that PSK. Thus, you must use strong passwords, preferably one generated by the Transmitter Program.

---

## Closing notes

This article only covered the benefits and problems of PSKs and differences between the PSK exchange mediums and issues around the necessary extra hardware. There is a LOT more to discuss. The next articles will cover how to create the PSKs. This is followed by the key exchange meeting OPSEC, and last but CERTAINLY NOT LEAST, the PSK import, where thumb drives are especially EXTREMELY RISKY. **Make sure to read and understand the rest of the PSK-related articles before exchanging pre-shared keys.**