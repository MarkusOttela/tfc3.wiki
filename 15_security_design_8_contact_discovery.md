# Adding new contacts

`Read time: <15 minutes`


This article discusses adding contacts and Relay-to-Relay communication with URL tokens.

![10_contact_discovery.png](images/15_security_design/10_contact_discovery.png)

Before the user's TFC setup can exchange encrypted messages, files, or public keys (**TFC DATA** in the image above), it needs to connect to the recipient.

> [!Note]
> In the steps below:
> * A single quote `'` is used to denote data from the contact.
> * Some UI-related steps are omitted from the graph for brevity.

1. Every time the Relay Program is launched, it generates a per-session ephemeral X448 private key **K<sub>S</sub>** and derives the public key **K<sub>P</sub>** from the private key. These will be used in steps 13-15 below.

2. Alice and Bob navigate to <kbd>+</kbd> → <kbd>Add&nbsp;New&nbsp;Contact</kbd> and authenticate if necessary.

3. In the **Select Profile For New Contact** screen, Alice and Bob create a new pairwise profile called e.g. `ForBob` for the contact, or they use an existing profile such as `Default`, and press <kbd>OK</kbd>.

4. Creating a new profile has the Transmitter Program generate a long-term Ed25519 private key **K<sub>OS</sub>** for the profile, as well as a confirmation code, **cc<sub>1</sub>**.

5. The private key **K<sub>OS</sub>** and profile name `ForBob` are encrypted with the Local Key **K<sub>L</sub>** and exported to the Receiver Program, where, after authentication and decryption, the profile is installed. The installation is opportunistic at this point, and no confirmation code is needed.

6. The private key **K<sub>OS</sub>** is exported in plaintext to the Relay Program, which sets up an Onion Service for the profile using the private key. This per-profile private key is not used to protect messages, so exporting it is safe. In this example, let
    * Bob's TFC address for profile `ForAlice` be `bob23jrwo7i3xtryurt4ab4nmo376as7axju5lzimmecrehhzlga56qd` and
    * Alice's TFC address for profile `ForBob` be `alicew6wvfxqjqknntxrt6rw3ngwt6hqeqrcgldu47miq2xfzfqhqsid`.

    The TFC addresses are actually random, but we use vanity addresses here to make this easier to follow.

7. Alice navigates to her profile tab `U:alice`, and Bob navigates to his profile tab `U:bob23` in the Relay Program. The profile identifier is the first 5 characters of the profile's TFC address. They can press the <kbd>Show</kbd> button and confirm the action to view the profile's TFC address. Pressing the <kbd>Copy</kbd> button allows sharing the **Profile TFC address**.

8. Alice and Bob exchange the TFC addresses over a pre-existing tool such as **Cwtch** or **Signal**. The channel **MUST** be authenticated to ensure they add the correct contact, but it **SHOULD** also be end-to-end encrypted to protect their profiles' online status from third parties.

9. Alice and Bob ensure that the Relay Program's **Contact Requests** tab under the profile they created is active. They then press the <kbd>+</kbd> button and copy-paste the contact's TFC address into the **Add Address Manually** card, which validates the Onion Address checksum and displays the address as eight chunks of 7 Base32 characters. They click the **Manual address** card once to select it. The selected card will have an accent-colored, dashed line around it. This lets the Relay Program know which address is being added to the Transmitter Program.

10. In the **Add Contact Address** screen, Alice and Bob type the value from the Relay Program's **Manual address** card into the Transmitter Program's eight TFC address fields. The Transmitter Program will send address diff datagrams to the Relay Program that provide real-time feedback on whether the typed address is correct. Correct letters are shown in green and incorrect letters in red, with a curly line below each incorrect letter for users with color vision deficiency. The TFC address also carries a checksum, so entering an incorrect address is unlikely to succeed. Alice and Bob select a **nick** for each other and the **key exchange** method, and press <kbd>OK</kbd>.

11. The Transmitter Program will send (and resend) two encrypted commands to the Receiver Program: the install profile command from step 5 and `add pending contact`, which contains the TFC address and nick of the contact. The Transmitter Program expects the user to enter the confirmation code from the Receiver Program.

12. The Transmitter Program will export the installed TFC address of the contact to the Relay Program, which adds the contact under the profile. The profiles and their TFC addresses are exported from the Transmitter Program to the Relay Program every time the TFC endpoint is started.

13. The TFC address is the v3 Onion Service URL without `http://` and `.onion`. (Note that despite the protocol claiming to be HTTP, all connections to `.onion` servers are encrypted using TLS (HTTPS)-equivalent encryption.)

    When Bob's Relay Program receives Alice's TFC address, it connects to Alice via the URL `http://alicew6wvfxqjqknntxrt6rw3ngwt6hqeqrcgldu47miq2xfzfqhqsid.onion`.

    To ensure contacts can request **TFC DATA** intended only for them, the Relay Program's server requires the requester to provide a URL token known only to the two participants. The URL token is agreed upon using X448:

    The Relay Program's server publishes **K<sub>P</sub>** (generated in step 1) under the root domain:

    * `http://alicew6wvfxqjqknntxrt6rw3ngwt6hqeqrcgldu47miq2xfzfqhqsid.onion` for Alice
    * `http://bob23jrwo7i3xtryurt4ab4nmo376as7axju5lzimmecrehhzlga56qd.onion` for Bob

    Since the Onion Address authenticates the Tor Onion Service, **K<sub>P</sub>** obtained from the server can be assumed to be authentic.

14. Once the public key of the contact's Relay Program is obtained, the Relay Programs of Alice and Bob combine their private keys **K<sub>S</sub>** with the contact's public key to derive the same X448 shared key **SSK**:

    **SSK** = BLAKE2b(X448(**K<sub>S</sub>**, **K<sub>P'</sub>**)) = BLAKE2b(X448(**K<sub>S'</sub>**, **K<sub>P</sub>**))

15. The URL token is then generated by binding the TFC addresses of the parties to the 256-bit shared key.

        url_token = blake2b(smaller_key + larger_key,
                            key         = SSK,
                            person      = DomainSeparator.RELAY_URL_TOKEN,
                            digest_size = 32).hex()

16. Bob's Relay Program then uses the URL token **T<sub>URL</sub>** to request **TFC DATA** (public keys, messages, files, group management, etc.) from Alice using the GET method with URLs that are of the form

        http://<TFC address of contact>.onion
          /<URL token>
          /<Endpoint>               # Type of data requested
          /<Acknowledgement token>  # Tells the server the most recently received 
                                    # batch of packets the server can now delete.


### Example of a server-yielded packet group

By knowing the TFC address and the URL token, it's possible to observe the packets from the server with e.g. Tor Browser and a text editor:

![11_tfc_packets.png](images/15_security_design/11_tfc_packets.png)

The variable-length packet adds to traffic analysis resistance by ensuring the length of TFC's server responses isn't divisible by the fixed packet length value. This is, of course, a data point in itself, but outside of masquerading as another Tor-only system, there isn't much that can be done about it.

The last 80 characters contain:
  1. A 256-bit **nonce used as an acknowledgement token**, encoded into 40 characters with Base85. This is used to identify the packet. It allows the contact fetching a packet to notify the server about what it has received, which then allows the server to delete the related batch of packets, and the server can start handing out the next batch.
  2. A 256-bit **checksum**, encoded into 40 characters with Base85. This detects errors during delivery. The checksum length is large, but the padding of the transmission is a much greater overhead, and SHA-256, with hashes of the same size, is also typically used for file integrity checks these days.


### URL token security

Security is provided by the following properties:

* The address of the Onion Service that belongs to Bob is pinned to Alice's Transmitter and Relay Programs: malicious contact Chuck is, therefore, unable to change the URL Alice's Relay Program connects to, so they are unable to change the URL token public key **K<sub>P</sub>**.
* The Onion Service private key **K<sub>OS</sub>** never leaves the user's devices, and deriving the private key from the Onion Address is as hard as [ECDLP](https://en.wikipedia.org/wiki/Discrete_logarithm#Cryptography) for Ed25519. Chuck is, therefore, unable to create an Onion Service with an identical Onion Address.
* Upon connection, the purported path is [validated in constant time](https://github.com/maqp/tfc/blob/2d33fcf3e99031bda47154cff91256484e255257/src/relay/server.py#L48) to prevent side-channel attacks from leaking the URL token. Chuck is, therefore, unable to obtain the path to request packets they are not authorized to receive. Deriving the URL token from the public key is as hard as [CDH](https://en.wikipedia.org/wiki/Computational_Diffie%E2%80%93Hellman_assumption) for Curve448.
* The binding of the URL token to addresses prevents Chuck from obtaining the URL token used between mutual peers Alice and Bob by replaying Bob's URL token public key to Alice and seeing what URL token Alice sends to query ciphertexts from Chuck.

The key exchange used to derive the URL token is not authenticated via any means other than by the v3 Onion Address in the TFC address. The reason for this is that Mallory, who has compromised the Networked Computer, has access to private keys related to the Onion Service anyway. However, while in such a situation the outer layer of encryption and possibly the anonymity Tor provides are lost, the situation is similar to that when the outer layer of Signal's encryption (TLS) is broken: an inner layer of end-to-end encryption still protects the content. The key exchanges related to the inner layer are explained right after the next chapter.


### Contact requests

One aspect not mentioned above is that only one party needs to obtain another user's authentic TFC address. When the Transmitter Program sends details about contact(s) to the Relay Program, the contacts with whom the user has not exchanged keys yet are marked as pending contacts. E.g., when Alice adds Bob as a new contact, her Relay Program will learn that Bob is a pending contact. This, in turn, causes Alice's Relay Program to repeatedly send a contact request to Bob by connecting to

    http://bob23jrwo7i3xtryurt4ab4nmo376as7axju5lzimmecrehhzlga56qd.onion
      /contact_request
      /alicew6wvfxqjqknntxrt6rw3ngwt6hqeqrcgldu47miq2xfzfqhqsid

until Bob's Onion Service comes online and acknowledges that it has received the contact request. Alice's Relay Program will then load Bob's URL token-related public key from his Onion Service and derive the URL token. Finally, Alice's Relay Program starts polling the `<address>.onion/<URL token>/messages` and `<address>.onion/<URL token>/files` paths for incoming TFC data.

If Alice's endpoint obtains the public key faster, it will start querying for messages intended for it with a URL token that Bob doesn't yet acknowledge. Bob's Onion Service will keep returning empty responses until Bob accepts the contact request by adding Alice's TFC address. This causes Bob's Relay Program to connect to Alice's Onion Service and request the URL token-related public key.

Until Bob accepts Alice's contact request, there is no way for Alice to know if Bob has seen or ignored the contact request.


#### Contact request spam mitigation

While TFC by default only shows each contact request once per session, there is no meaningful computational overhead to generating valid Onion Addresses. The abuse potential of the user's server accepting anonymous contact requests is an unfortunate side effect: since contact requests can't require authentication, attackers can spam random contact requests anonymously to a known Onion URL. It is, therefore, recommended that the user keep their TFC profiles secret.

Such a spam attack is not expected to be a major issue, as it is based on the fact that it's noisy, and it would alert the user that someone has ill intentions towards them. If the spam turns out to be a problem, contact requests can optionally be turned off from the Transmitter Program's settings with the **Allow contact requests** setting. Disabling contact requests is not visible to the attacker in any way: the server will still report that it has acknowledged the contact request. Disabling contact requests does not block adding contacts completely, as the built-in mechanism isn't the only way to exchange Onion Addresses.

Alternatively, the user can simply create a new profile, migrate existing contacts there, and then delete the old profile. That way, the attacker no longer knows the Onion Address they'd want to spam contact requests to. If the attack persists across migration, the perpetrator is likely to be an existing shared contact, and the user may need to move contacts to per-contact profiles until the perpetrator gets caught for being the only one who knew the Onion Service address that received spam.
