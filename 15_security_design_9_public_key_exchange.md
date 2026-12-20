# Public key exchange

`Read time: <15 minutes`


>[!Note]
>This section continues from `step 11` of the **Contact Discovery** section, where the Receiver Program has added the addresses as pending contacts. The URL token derivation and usage to obtain **TFC DATA** happen in the background and are ignored here.

![12_pubkey.png](images/15_security_design/12_pubkey.png)

>[!Note]
>In the explanation below, values from the contact are marked with a single quote `'` in the text, and with lavender-colored values in the illustration.
>
>Due to ML-KEM's encapsulation mechanism, the users cannot both type the public key at the same time. TFC uses two "public keys"
>labeled as follows:
>* **Request Public Key = 0x00 || K<sub>PC</sub> || K<sub>PQ</sub>**
>* **Response Public Key = 0x01 || K<sub>PC</sub> || K<sub>CT</sub>**, where **K<sub>CT</sub>** is the encapsulated ML-KEM secret.

**The key exchange is as follows:**

1. Each Transmitter Program generates an X448 private key **K<sub>SC</sub>** and an ML-KEM private key **K<sub>SQ</sub>**, with corresponding public keys **K<sub>PC</sub>** and **K<sub>PQ</sub>**.

2. The Transmitter Programs of both parties send the **Request Public Key** to each other. The Relay Programs use a deterministic coin-flip algorithm to choose who goes first. This is discussed in more detail below.

3. The Relay Program displays the **Request Public Key** to the peer who goes first. In this case, it's the user we're observing.

4. The user types the public key into the Transmitter Program by hand. This is a rather daunting task, and the typing assists are discussed below in more detail. The Qubes/Local Testing configurations allow copying the key.

5. Once the public key has been entered, the user's Transmitter Program
   1. Generates a post-quantum shared secret `ml_kem_ss` and encapsulates it with the contact's ML-KEM-1024 public key **K<sub>PQ'</sub>** to generate ciphertext **K<sub>CT</sub>**.
   2. Generates the **Response Public Key**.
   3. Derives the `x448_shared_key` from its X448 private key **K<sub>SC</sub>** and the contact's X448 public key **K<sub>PC'</sub>**. The shared key is the 32-byte BLAKE2b hash of the 56-byte X448 shared secret.
   4. Uses the shared keys as source keys to derive the hybrid shared key. The shared secret is bound to the X448 public keys, the ML-KEM public key, and the ciphertext. This binding provides [X-Wing](https://datatracker.ietf.org/doc/draft-connolly-cfrg-xwing-kem/)-style `MAL-BIND-K-PK` and `MAL-BIND-K-CT` security. The public keys and the key types, together with domain separators, are fed into the BLAKE2b-based KDF to derive unidirectional message and header subkeys and fingerprints:

          hybrid_shared_key = blake2b(request_public_key + response_public_key,
                                      key         = ml_kem_ss + x448_shared_key,
                                      person      = DomainSeparator.HYBRID_MLKEM1024_X448,
                                      digest_size = 32)

          tx_header_key  = blake2b(request_public_key,  hybrid_shared_key, person=DomainSeparator.HEADER_KEY,  digest_size=KeyLength.SYMMETRIC_KEY)
          rx_header_key  = blake2b(response_public_key, hybrid_shared_key, person=DomainSeparator.HEADER_KEY,  digest_size=KeyLength.SYMMETRIC_KEY)
          tx_message_key = blake2b(request_public_key,  hybrid_shared_key, person=DomainSeparator.MESSAGE_KEY, digest_size=KeyLength.SYMMETRIC_KEY)
          rx_message_key = blake2b(response_public_key, hybrid_shared_key, person=DomainSeparator.MESSAGE_KEY, digest_size=KeyLength.SYMMETRIC_KEY)
          tx_fingerprint = blake2b(request_public_key,  hybrid_shared_key, person=DomainSeparator.FINGERPRINT, digest_size=CryptoVarLength.FINGERPRINT)
          rx_fingerprint = blake2b(response_public_key, hybrid_shared_key, person=DomainSeparator.FINGERPRINT, digest_size=CryptoVarLength.FINGERPRINT)


6. The Transmitter Program sends the **Response Public Key** to the contact as **TFC DATA**, and the contact can then start typing the key.

7. The user's Transmitter Program sends a Local-Key-encrypted key installation command to the Receiver Program that contains
   * The profile address public key of the user,
   * The address public key of the contact,
   * The nick of the contact,
   * The key exchange type,
   * The header and message keys for both outgoing and incoming messages, and
   * A confirmation code.

8. The Receiver Program installs the keys for the contact and displays the confirmation code to the user.

9. The user types the confirmation code into the Transmitter Program to verify that the keys were correctly installed.

10. The users verify the public key fingerprints over an authenticated channel and mark the verification method using the key verification trust slider.
    This completes the public key exchange.


#### On the contact's end

After the contact has typed the **Response Public Key** into their Transmitter Program, their Transmitter Program will repeat the key installation steps. Instead of encapsulating a shared secret, it decapsulates **K<sub>CT</sub>** with its ML-KEM private key **K<sub>SQ'</sub>**. A Response Public Key naturally won't be sent back to the user. Any messages received from the user (who typed the key first) are cached by the recipient's Receiver Program until they have also completed the steps.


### Typing order randomization

The randomization can be gamified if the user knows the contact's TFC address and they brute-force an address. However, while ML-KEM-768's ciphertext is 96 bytes shorter than the public key, with ML-KEM-1024, both are the same length. This means gamification doesn't give the user any benefits other than being able to decide who goes first.

Randomization significantly improves collective key exchange efficiency. This is because randomizing who goes first minimizes the total wait time until everyone in a social circle has added each other. That way, everyone has roughly 50% of all keys to type at any given time. The randomization is done by hashing the ordered pair of profile address public keys and reducing the digest modulo 2. If the remainder is 0, the user with the numerically larger address public key goes first, and vice versa.


### Public key manual input design

TFC's biggest UX issue is not the effort of setting up the endpoint, but the public key exchanges that, for the hardware-isolated system, cannot be automated. This forces the user to type in the public keys manually. Earlier versions of TFC used first X25519 key exchange and later X448 key exchange. For these, the public key was short enough to not cause a headache. But with the advent of quantum computers, TFC's hybrid public key length bumped all the way to **2,608 characters**. To reduce this typing task from an absolute show-stopper into (merely) an annoying inconvenience, the following features are offered:

  1. **Graphical user interface (GUI):** TFC has (finally) adopted a GUI to make the UX much more bearable.

  2. **Hyperlegible font:** The read and written public keys are expressed in the large-ish `Atkinson Hyperlegible Monospace (regular)` font, which
     is a "highly legible and readable font with clear, highly distinctive letters and numbers", designed by the Braille
     Institute.

  3. **Encoding choice:** The public key can be represented and typed either as Base32 or as Base58. Base58 is 14.6% shorter than Base32
     (2,227 instead of 2,608 characters), but it contains both uppercase and lowercase letters, which can cause cognitive
     overhead when analyzing what the character is and when focusing effort on hitting <kbd>Shift</kbd> with the key.
     Base32 is case-insensitive. Cursory experiments showed Base32 was about 10% (2 minutes) faster to type despite being 17% longer,
     so it's the default option. As YMMV, our recommendation is that users should try both and see which one is faster and offers a preferable typing
     experience.

  4. **Key chunks:** The public key is expressed in groups of 7 characters, and there are four columns of chunks with an arbitrary number of rows.
     Each chunk input cell is identified by a two-letter ID, such as AA, AB, AC... The number of chunks is 373 for Base32 and 319 for Base58.

  5. **Seamless typing:** The caret will jump to the next box automatically, and pressing backspace in an empty box will delete the last character of the
     previous box. The window will scroll automatically to follow the caret.

  6. **Real-time feedback:** Every single character entered into the public key input fields gets exported to the Relay
     Program immediately, so the Relay Program gives real-time feedback on key input. Correct characters will be in
     green. Incorrect characters will be in red, with a curly line below for people with color vision deficiency.

  7. **Integrated checksum:** The checksum is bound to the ordered pair of the key owner's profile TFC address and the intended recipient's TFC address, so a valid public key copied from another contact or profile exchange cannot pass validation accidentally.

  8. **Multi-tasking support:** The user can use TFC to communicate with other contacts, and when they find a moment, they can input more letters into the new contact's public key.

  9. **Interruption support:** The Relay Program will cache the public keys of pending contacts on disk (in Persistence on Tails). The Transmitter Program will store every single character of a partially typed public key immediately. This allows the user to close TFC at any point and continue where they left off when the user has more time.


### Fingerprint verification design

Cryptography alone cannot establish whether a public key belongs to the intended person. This problem is solved with public key fingerprints, which are human-readable checksums of public keys, compared over an authenticated channel. If the fingerprints do not match, the users are very probably under a Man-in-the-Middle attack (MITM). Thus, verifying fingerprints is a **VITAL** part of key exchange.


**Trust levels in other apps**

Most proper secure messaging apps like Signal allow users to mark public key fingerprints as verified, and they display the verification status to the user in the conversation. The issue with this is that users use a plethora of tools to verify fingerprints. A fingerprint hastily verified over SMS most certainly isn't as trustworthy as a fingerprint verified over an E2EE video call. The trust in contacts typically grows over time, and so might the sensitivity of the conversations. This introduces a risk that the conversation becomes too sensitive for the key verification channel used. If the messaging app doesn't offer mechanisms to remember the channel used, the users won't be able to keep track of how much they trust the keys.

Of the daily messaging apps, only [Threema offers more granular control](https://threema.com/en/faq/levels-expl) wrt verification, with three options:
* Level 1: TOFU
* Level 2: SMS over a phone number stored in the phone's OS, or an email activation link
* Level 3: Verified face-to-face via QR code

**Trust-level slider**

Instead of one or three options, TFC uses a 12-step slider to adjust the trust level to match the authenticated out-of-band channel used:

    -1 = Possibly compromised
     0 = TOFU
     1 = Unencrypted text
     2 = Unverified E2EE text
     3 = Unencrypted call
     4 = Unverified E2EE call
     5 = Unencrypted video call
     6 = Verified E2EE text
     7 = Unverified E2EE video call
     8 = Verified E2EE call
     9 = Verified E2EE video call
    10 = Face-to-face meeting

This ensures users never forget how much they trust the fingerprints.

The order is likely debatable. E.g., is a verified E2EE text really more trustworthy than an unencrypted video call? This is hard to say, and it depends on the attacker and their capabilities. The users who disagree with our assessment of the order are free to ignore either
  * The textual description and just go with their own rules for what the numbers mean, or
  * The numeric value and just set the slider to the position that matches the textual description.

**Nagger**

The Transmitter Program shows the numerical score for the fingerprint verification level at all times. This acts as a nagger: if the topic of the conversation feels like it warrants verification level 9 but it's at 6, that creates the needed discomfort to encourage users to re-verify the chat using a more trustworthy channel.


**Fingerprint mismatch**

If the fingerprints do not match, users can set the verification level to `-1` and
  * Create new profiles and exchange the TFC addresses over a different, MITM-free channel,
  * Refrain from using TFC until a key exchange without MITM succeeds, or
  * Arrange a meeting where they exchange PSKs instead.


**Encoding**

TFC's public key fingerprints are two 75-digit Base10 strings that each carry 249.14 bits of entropy. The Base10 fingerprint encoding first appeared in Signal, which made use of the fact that numbers have evolved to sound distinct to make communication of quantities precise. This ensures the fingerprints are easy to communicate regardless of the users' first language.

**Correlation resistance**

In TFC, instead of just using hashes of public keys, fingerprints are domain-separated subkeys. This means they cannot be correlated with public keys without knowing the hybrid shared key.

To understand the security benefit, assume a scenario where the fingerprints users compare are regular hashes of public keys. The users' Networked Computers are hacked, but since the client is running Tails, the attacker doesn't have access to information on the machine that could identify the user. Now, suppose the adversary is also eavesdropping on and transcribing ([1](https://theintercept.com/2015/05/05/nsa-speech-recognition-snowden-searchable-text/), [2](https://theintercept.com/2015/05/11/speech-recognition-nsa-best-kept-secret/), [3](https://theintercept.com/2015/06/08/nsa-transcription-american-phone-calls/), [4](https://theintercept.com/2018/01/19/voice-recognition-technology-nsa/)) calls: they can record the spoken fingerprints and associate them with the person to whom the phone is registered.

As the attacker can observe the public keys the Source Computer outputs to the Relay Program on Tails, they have access to the public keys. The adversary can thus generate an endpoint-to-public-key lookup table, and by hashing the public keys, they can add a fingerprint for each endpoint. To deanonymize the endpoint, all the adversary needs to do is perform a reverse lookup over the transcribed calls.

To prevent this attack, fingerprints in TFC are, again, not hashes but domain-separated subkeys. In other words, keyed hashes of public keys. As the adversary does not know either participant's ML-KEM or X448 private keys, they do not know the hybrid shared key. Without the hybrid shared key, the attacker is unable to derive the fingerprint from the public key and thus correlate endpoints with the real-life identities of callers.
