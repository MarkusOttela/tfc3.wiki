# Pre-shared keys

`Read time: <15 minutes`


TFC's ML-KEM-1024/X448 hybrid key exchange assumes that the relatively new post-quantum component is safe against classical and quantum attacks. If it turns out there's a classical attack against ML-KEM-1024, the X448 component will still provide protection until sufficiently large quantum computers can break it with the so-called Shor's algorithm. The timeline of quantum computers is unpredictable. Current estimates of when Cryptographically Relevant Quantum Computers (CRQCs) might appear range from the 2030s to the 2040s. But there is also some skepticism about whether there are insurmountable obstacles in engineering or at a more fundamental level that prevent building CRQCs.

To maximize post-quantum security, TFC provides the option to use Pre-Shared Keys (PSKs) in place of the hybrid key exchange. The best-known generic quantum attack against symmetric keys uses Grover's algorithm. Grover requires `Θ(√N)` iterations, where `N` is the number of possible keys, meaning TFC's 256-bit PSKs have approximately 128 bits of security against quantum key search.

At `Θ(√N)`, i.e., at the Grover-reduced 128-bit search complexity, assuming 10 billion Grover iterations per second, the attack would take on the order of **10<sup>20</sup>** years. Thus, the 128-bit security margin against Grover is more than enough. Since the user's password is the weak link, guarding the PSK transmission media throughout their existence is vital.

While PSKs are not practical in all cases (especially if the contact lives across the world), the people who would use TFC are assumed to be close to one another and to have at least occasional face-to-face meetings during which PSKs can be exchanged. PSKs have an effectively indefinite lifetime, so even an expensive trip to perform the key exchange might be worth it. The last thing to consider is key authenticity: the highest assurance against MITM attacks is obtained in physical meetings, and exchanging the media containing the pre-shared keys takes less time than holding fingerprint printouts to the light.

TFC allows exchanging encrypted PSKs in two ways: printouts and thumb drives. Of these, printouts are the recommended option, although they require users to purchase a USB-only inkjet/laser printer that's dedicated to the Source Computer.


## PSK exchange

>[!Note]
>This section continues from `step 11` of the **Contact Discovery** section, where the Receiver Program has added the addresses as pending contacts. The URL token derivation and usage to obtain **TFC DATA** happen in the background and are ignored here.

PSK Exchange with PSK printouts
![13_psk_printouts.png](images/15_security_design/13_psk_printouts.png)

PSK Exchange with thumb drives
![14_psk_thumb_drives.png](images/15_security_design/14_psk_thumb_drives.png)

>[!NOTE]
>In the explanation below, a single quote `'` is used to denote data from the contact.

The PSK exchange is as follows:

1. The Transmitter Program shows the users the PSK overview article to ensure they know what they're getting into: PSKs are an opt-in key exchange method that requires additional hardware and where the use of thumb drives as PSK transmission media requires placing additional trust in their contacts. To continue, the users must press <kbd>Proceed</kbd>.

2. The users enter and confirm a password **Pwd** that protects the PSK during delivery. The Transmitter Program can also generate one for the users. The generated password is a passphrase with ten words from the EFF Diceware word list (word space of **6<sup>5</sup> = 7776** words), and the total entropy is **log<sub>2</sub>(7776<sup>10</sup>) ≈ 129.24 bits**.

3. The users select the PSK export mechanism (**Printable PDF** or **Removable media**). Printouts are the default. For thumb drives, the user must insert a brand-new thumb drive into the Source Computer, format it if necessary, and then set the PSK file destination to match the thumb drive. Finally, the user presses <kbd>Generate&nbsp;PSK</kbd>.

4. The Transmitter Program generates a root key **K<sub>R</sub>** and derives from it message key **K<sub>M</sub>** and header key **K<sub>H</sub>**. It also generates two zero-placeholder keys for the incoming direction, and salt **S**. The placeholder keys are omitted from the rendering to reduce overhead.

5. The Transmitter Program derives a key encryption key **K<sub>KE</sub>** from **Pwd** and salt **S** with Argon2id. The defaults are 512 MiB of memory, a time cost of 25, and 2 lanes. Transmitter Settings offers the memory presets that fit in available RAM on the Source Computer when the dialog opens. The contact's Destination Computer also needs enough available RAM for the chosen preset.

6. The Transmitter Program encrypts the plaintext **K<sub>R</sub>** with **K<sub>KE</sub>** to produce **CT<sub>PSK</sub>**. It also includes salt **S** and key derivation properties in the same packet.

7. The Transmitter Program exports **CT<sub>PSK</sub>** to the PSK transmission media:
    1. **For thumb drives**, **CT<sub>PSK</sub>** is written into the file `alice.psk - Give to bob23`, where `alice` is the first five characters of the user's TFC address and `bob23` is the first five characters of the recipient's TFC address.
    2. **For printouts**, a 7-byte BLAKE2b checksum is appended to the full PSK payload. The integrity-checked data is encoded with Base32 and opened as a PDF in the Source Computer's default PDF viewer, from which the user can print the PSK.

8. The Transmitter Program uses the local key **K<sub>L</sub>** to encrypt the user's profile address public key, the contact's address public key, the outgoing keys **K<sub>H</sub>** and **K<sub>M</sub>**, the two incoming placeholder zero-keys (header then message), the contact's nick, the key exchange type, and the new confirmation code **cc<sub>1</sub>**, to create the ciphertext **CT<sub>Tx</sub>**. This happens only after the keyfile has been written or the printable PDF has been opened successfully.

9. The Transmitter Program outputs **CT<sub>Tx</sub>** to the Receiver Program via the Networked Computer.

10. The Receiver Program decrypts **CT<sub>Tx</sub>** using **K<sub>L</sub>**, adds the pending contact under the existing profile, and installs the keys **K<sub>M</sub>** and **K<sub>H</sub>** used to decrypt messages the user sends to the contact. The incoming keys are set to zero until the contact's PSK is imported. The Receiver Program then displays **cc<sub>1</sub>**.

11. The user types the confirmation code **cc<sub>1</sub>** from the Receiver Program into the Transmitter Program to confirm that delivery of **CT<sub>Tx</sub>** succeeded. If **cc<sub>1</sub>** is correct, the Transmitter Program stores the outgoing keys and sends an encrypted command to clear the confirmation code from the Receiver Program.

12. The users exchange PSK printouts or thumb drives in a physical meeting.

13. The users make an encrypted call over some other tool (or use an existing TFC conversation) to verify that the contact had no trouble during the return trip. If that is the case, they exchange the passwords **Pwd** and **Pwd'** over the encrypted line.

14. If the PSK was received on a thumb drive, it is moved to a second, user-controlled thumb drive using a separate air-gapped computer running a live OS. The reason is discussed below.

15. The Transmitter Program will display the OPSEC help article wrt importing PSKs and the warnings discussed below.

16. The users initiate contact key import from the Transmitter Program with the command `/psk` or by pressing the `Start Contact PSK Import` button. The Transmitter Program sends an encrypted command to the Receiver Program that starts the import. The command contains the user's profile address public key, the contact's address public key, an identifier derived from the outgoing message root key, and a new confirmation code **cc<sub>2</sub>**.

17. The users either type the PSK from their printout into the Receiver Program or insert the (second) thumb drive containing the PSK into the Destination Computer and select the file from the thumb drive.

18. The users enter **Pwd'** (the password from the contact) into the Receiver Program using the Destination Computer's keyboard.

19. The Receiver Program derives **K<sub>KE'</sub>** from **Pwd'** and the imported salt and key derivation parameters using Argon2id after checking the declared costs and available RAM.

20. The Receiver Program authenticates and decrypts **CT<sub>PSK'</sub>** using **K<sub>KE'</sub>** to obtain **K<sub>R'</sub>**, and derives **K<sub>M'</sub>** and **K<sub>H'</sub>** from **K<sub>R'</sub>**. These two keys are stored to its key database.

21. The Receiver Program displays **cc<sub>2</sub>** to the user after the keys have been stored.

22. The user types **cc<sub>2</sub>** into the Transmitter Program. If the code and outgoing keyset match the pending request, the Transmitter Program marks the import as complete and sends an encrypted command to clear the confirmation code from the Receiver Program.

23. The Transmitter Program displays the warning about physically destroying the PSK transmission media to the user. The user needs to press <kbd>Close</kbd> to close the warning.

24. The Transmitter Program prompts the user to set the PSK trust level immediately. The trust levels are

         1 = Non-safe medium (Courier, mail, etc.)
         3 = Dead drop
        10 = Face-to-face meeting

    The user then presses <kbd>Save</kbd> and authenticates the PSK trust level change with the Transmitter Program's master password.

25. The PSK import is now complete, but the users still need to physically destroy the PSK transmission media:
    * **For printouts**, the easiest way to destroy the paper completely is to either
        1. Shred it into a pulp (white, misty water) in a blender with an adequate amount of water and then drain the pulp through a coffee filter, or
        2. Burn the printout in an oven or a fireplace and inspect the ashes once they've cooled.
    * **For thumb drives**, once the keyfile is imported from a thumb drive, TFC attempts to overwrite it with the tool [shred](https://linux.die.net/man/1/shred). This is a best-effort attempt. To guarantee that the data is destroyed, the user **MUST** destroy the thumb drive by hammering/drilling/angle grinding the memory chips, [The Guardian style](https://media.ccc.de/v/camp2015-6799-how_to_destroy_a_laptop_with_top_secrets#t=1627).


## PSK export format

The same 71-byte payload is used for removable media and printed PSKs. The printout adds a 7-byte BLAKE2b checksum over the entire payload before Base32 encoding. The 78 bytes produce 125 Base32 characters without padding, displayed in 25 groups of five.

| Field                  | Bytes | Value                                            |
|------------------------|------:|--------------------------------------------------|
| Argon2 salt            |    16 | Random salt                                      |
| Time cost              |     4 | Big-endian Argon2 pass count from 1 through 2^32 |
| Memory preset          |     1 | Zero-based index into the list below             |
| Parallelism            |     2 | Big-endian lane count from 1 through 1024        |
| Encrypted PSK root key |    48 | 32-byte root key and 16-byte authentication tag  |

The nonce is fixed as the password and random salt always yield a random one-time PSK key encryption key, even if the user reuses the PSK protecting password. Since nonces are only used when a stream cipher encrypts multiple plaintexts with the same key, encrypting only single plaintext key lifetime of the key makes fixed a nonce safe. 

The memory presets, in byte-index order, are 128 MiB, 256 MiB, 512 MiB, 768 MiB, 1024 MiB, 1536 MiB, 2 GiB, 3 GiB, 4 GiB, 6 GiB, 8 GiB, 12 GiB, 16 GiB, 24 GiB, 32 GiB, 48 GiB, 64 GiB, 96 GiB, 128 GiB, 192 GiB, 256 GiB, 512 GiB, 768 GiB, 1024 GiB, 2 TiB, and 4 TiB minus 1 KiB.


## Using thumb drives for PSK exchange can be dangerous

>[!Caution]
>If the user connects the contact's PSK transmission media to their Source Computer instead of their Destination Computer, all security of the user's TFC endpoint must be assumed to have been lost permanently. This is because the Source Computer might now have been infected, and it might export private keys to the Networked Computer at some future point in time.

>[!Caution]
>If the PSK is exchanged with an untrustworthy contact and the thumb drive they give to the user contains malware and a [covert cellular modem](https://www.tomshardware.com/tech-industry/cryptocurrency/store-bought-hardware-crypto-wallets-had-secret-chips-installed-that-enabled-stealing-crypto-recovery-phrases-usd93-million-and-counting-stolen-thanks-to-implanted-esim-and-lte-modules-in-ledger-wallets), all security is, again, lost.
>
>To prevent the leak via covert transmitters, the user **SHOULD**, again, use a dedicated buffer computer (e.g., a netbook) running a live distro like Tails to copy the PSK file to a thumb drive the user has bought themselves. Note that this doesn't prevent malware from spreading to the next thumb drive and infecting the Destination Computer. Such an infection could cause data loss, or it could utilize an unaddressed side channel to covertly exfiltrate sensitive keys such as the Local Key. The list of such side channels can be found in the threat model article "[Attacks against TFC](0_threat_model_3_attacks.md#destination-computer-with-an-unaddressed-side-channel)".

>[!Caution]
>The user must always assume that the contact's removable media/YubiKey, etc., contained malware that exfiltrated the user's sensitive keys and logs onto the device, even if the fourth device running a live distro is used. Thus, the device(s) must never be returned to the contact and must be destroyed physically. **It is the contact's responsibility to understand that they cannot have their device(s) back.**
