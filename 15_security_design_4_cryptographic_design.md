# Cryptographic design

`Read time: <25 minutes`


## Modern algorithms

TFC uses 256-bit [XChaCha20](https://cr.yp.to/chacha/chacha-20080128.pdf)-[Poly1305](https://cr.yp.to/mac/poly1305-20050329.pdf) [end-to-end encryption](https://en.wikipedia.org/wiki/End-to-end_encryption) with [deniable authentication](https://en.wikipedia.org/wiki/Deniable_encryption#Deniable_authentication) to protect all messages and files sent to individual recipients and groups. The symmetric keys are either [pre-shared](https://en.wikipedia.org/wiki/Pre-shared_key) or exchanged using [ML-KEM-1024](https://pq-crystals.org/kyber/index.shtml)-[X448](https://eprint.iacr.org/2015/625.pdf), the base-10 [fingerprints](https://en.wikipedia.org/wiki/Public_key_fingerprint) of which are verified via an out-of-band channel. TFC provides per-message [forward secrecy](https://en.wikipedia.org/wiki/Forward_secrecy) with a [BLAKE2b](https://blake2.net/blake2.pdf)-based [hash ratchet](https://www.youtube.com/watch?v=9sO2qdTci-s#t=1m34s). Except for transmitted files, all variable-length data is padded before encryption to hide plaintext length. All persistent user data is encrypted locally using XChaCha20-Poly1305, the key of which is derived from a password and salt using [Argon2id](https://github.com/P-H-C/phc-winner-argon2/blob/master/argon2-specs.pdf), the parameters of which are automatically tuned according to best practices. Key generation in TFC relies on the Linux kernel's [getrandom()](https://manpages.debian.org/testing/manpages-dev/getrandom.2.en.html), a syscall for its ChaCha20-based [CSPRNG](https://en.wikipedia.org/wiki/Cryptographically_secure_pseudorandom_number_generator).


Each algorithm listed above is state-of-the-art by modern standards. Below is a more detailed dissection of each primitive.

### ML-KEM-1024

ML-KEM (Module-Lattice-Based Key-Encapsulation Mechanism) is a post-quantum key encapsulation mechanism standardized by NIST in 2024 ([FIPS 203](https://csrc.nist.gov/pubs/fips/203/final)). The ML-KEM-1024 parameter set provides NIST's highest post-quantum security category (5 out of 5).

ML-KEM is derived from CRYSTALS-Kyber, which relies on the hardness of the Module Learning With Errors (MLWE) problem. CRYSTALS stands for *Cryptographic Suite for Algebraic Lattices*, while Kyber refers to the fictional crystals from Star Wars.

CRYSTALS-Kyber was designed by Roberto Avanzi, Joppe Bos, Léo Ducas, Eike Kiltz, Tancrède Lepoint, Vadim Lyubashevsky, John M. Schanck, Peter Schwabe, Gregor Seiler, and Damien Stehlé.

For more details, see:
* https://pq-crystals.org/kyber/
* https://csrc.nist.gov/pubs/fips/203/final
* https://www.pqsecurity.com/wp-content/uploads/2020/07/Round-3.pdf

The reasons for using ML-KEM-1024 in TFC include:

* **Availability of robust implementations.** ML-KEM is implemented in OpenSSL, with Python bindings provided by the pyca/cryptography library.

* **Extensive cryptanalysis.** ML-KEM is widely adopted or is being integrated into major cryptographic protocols, including TLS 1.3, SSH, IKEv2/IPsec, S/MIME, and OpenPGP, as well as secure messaging protocols such as Signal and iMessage PQ3. This widespread adoption attracts cryptanalysis, increasing the likelihood that weaknesses will be discovered and publicly investigated. Since nation-state adversaries may discover vulnerabilities independently, early public detection is particularly valuable.

* **Acceptable public key size.** ML-KEM-1024 has a 1568-byte public key and ciphertext, compared to 1230 bytes for NTRUHPS4096821. The approximately 27% larger public key increases manual key-entry time from roughly 14 to 18 minutes. This inconvenience is acceptable given the other benefits.

* **Conservative security margin.** Criticism of Kyber, particularly by Daniel J. Bernstein (djb), has focused on its structured lattice design and the security margins of smaller parameter sets such as ML-KEM-512. TFC uses ML-KEM-1024, which targets NIST security category 5. The estimated classical security levels of ML-KEM-1024 (~254 bits) and NTRUHPS4096821 (~270 bits) both provide substantial security margins.

The ML-KEM implementation used is the [OpenSSL implementation](https://github.com/openssl/openssl/blob/master/crypto/ml_kem/ml_kem.c), accessed through its Python bindings in the [pyca/cryptography](https://github.com/pyca/cryptography) library ([Rust bindings](https://github.com/pyca/cryptography/blob/main/src/rust/cryptography-openssl/src/mlkem.rs), [Python interface](https://github.com/pyca/cryptography/blob/main/src/cryptography/hazmat/primitives/asymmetric/mlkem.py)).

The correctness of the ML-KEM implementation is tested by TFC unit tests. Testing is performed within a limited scope using the official NIST test vectors for [encapsulation and decapsulation](https://raw.githubusercontent.com/usnistgov/ACVP-Server/v1.1.0.43/gen-val/json-files/ML-KEM-encapDecap-FIPS203-tr1/internalProjection.json) and [key generation](https://raw.githubusercontent.com/usnistgov/ACVP-Server/v1.1.0.43/gen-val/json-files/ML-KEM-keyGen-FIPS203/internalProjection.json).

### X448


X448 is the Diffie-Hellman function for Curve448-Goldilocks, a state-of-the-art elliptic curve published by Mike Hamburg in 2014.

For more details, see:
* https://eprint.iacr.org/2015/625.pdf
* https://ed448goldilocks.sourceforge.net/
* https://en.wikipedia.org/wiki/Curve448

The reasons for using X448 in TFC include:

* Curve448 meets the criteria for a [SafeCurve](https://safecurves.cr.yp.to/):

  * Parameters

    - Use of a large prime field (p = 2<sup>448</sup> - 2<sup>224</sup> - 1).

    - The Edwards curve (x<sup>2</sup>+y<sup>2</sup> = 1-39081x<sup>2</sup>y<sup>2</sup>) is complete.

    - The base point (x<sub>1</sub>,y<sub>1</sub>) is on the curve.

  * ECDLP security

    - 222.8-bit security against Pollard's rho method. This is important as the security of the hash ratchet depends on the security of the root key.

        >[!Note]
        >We are aware of the [recent developments](https://www.schneier.com/blog/archives/2026/12/nsa-urging-transition-to-post-quantum-cryptography.html) in LLM-assisted cryptanalysis against ECC. As of December 7, 2026, the most educated guess is Alfred Menezes' [post](https://www.linkedin.com/feed/update/urn:li:activity:7534562438206275584/) about an O(∛n) attack, which would indicate roughly 149-bit classical security for Curve448, which is a more than adequate security margin.

    - Safe against additive and multiplicative transfer.

    - The complex-multiplication field discriminant is 2<sup>447.5</sup>, which is much larger than the required minimum (2<sup>100</sup>).

    - The curve-generation process is fully rigid, i.e., it has been completely explained.

  * ECC security

    - Use of a Montgomery ladder that protects against side-channel attacks by doing constant-time single-scalar multiplication.

    - 221.8-bit security against twist attacks (small-subgroup attack combined with invalid-curve attack).

    - Support for complete single-scalar and multi-scalar multiplication formulas.

* Curves with larger prime fields (M-511 and E-521) do not have robust implementations.

* Curve448 is included in [NIST SP 800-186](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-186.pdf#page=27).

* Its public keys do not require validation as long as the resulting shared secret is not zero:

  \[X448\] is actually two curves, where any patterns of bits
   will be interpreted as a point on one of the curves or on the
   other. \[[Source](https://crypto.stackexchange.com/a/44348)\]

TFC uses the OpenSSL implementation through the [pyca/cryptography Python interface](https://github.com/pyca/cryptography/blob/master/src/cryptography/hazmat/primitives/asymmetric/x448.py) and its [OpenSSL bindings](https://github.com/rust-openssl/rust-openssl/blob/openssl-v0.10.81/openssl/src/pkey.rs).

The correctness of the X448 implementation is tested by TFC unit tests. Testing is performed within a limited scope using the [official test vectors](https://tools.ietf.org/html/rfc7748#section-6.2).


### XChaCha20-Poly1305

ChaCha20 is a stream cipher published by [Daniel J. Bernstein](https://en.wikipedia.org/wiki/Daniel_J._Bernstein) (djb) in 2008. The algorithm is an improved version of Salsa20 (another stream cipher by djb) selected by ECRYPT for the eSTREAM portfolio in 2008. The improvement in question is that ChaCha20 increases the per-round diffusion compared to Salsa20 while maintaining or increasing speed.

For more details, see:
* https://cr.yp.to/chacha.html
* https://cr.yp.to/snuffle.html
* https://cr.yp.to/snuffle/security.pdf
* https://en.wikipedia.org/wiki/Salsa20#ChaCha_variant

Poly1305 is a Wegman-Carter message authentication code (MAC), also designed by djb. Its security depends on the security of the underlying one-time key generation, which in this construction uses ChaCha20. The 128-bit authentication tag makes existential forgery negligible under the intended usage assumptions. TFC authenticates ciphertext before decrypting it, following the [cryptographic doom principle](https://moxie.org/2011/12/13/the-cryptographic-doom-principle.html). [Libsodium](https://doc.libsodium.org/secret-key_cryptography/aead/chacha20-poly1305) does not decrypt the ciphertext, even partially, before verification.

For more details, see:
* https://cr.yp.to/mac.html

The version used in TFC is [XChaCha20-Poly1305-IETF](https://tools.ietf.org/html/draft-irtf-cfrg-xchacha-03) (specified in an Internet-Draft, not standardized as an RFC), a variant of ChaCha20-Poly1305-IETF ([RFC 8439](https://tools.ietf.org/html/rfc8439)). According to [libsodium](https://download.libsodium.org/doc/secret-key_cryptography/aead/chacha20-poly1305#variants), the XChaCha20 (= eXtended-nonce ChaCha20) variant allows encryption of ~2<sup>64</sup> bytes per message, encryption of a practically unlimited number of messages, and safe use of random nonces due to the 192-bit nonce space.

The reasons for using XChaCha20-Poly1305 in TFC include:

* Conservative 256-bit [key size](https://cr.yp.to/snuffle/keysizes.pdf), alongside the approximately 222.8-bit classical security estimate of X448, the high security category of ML-KEM-1024, and TFC's 256-bit BLAKE2b digests.

* Salsa20 has been studied for about 21 years, and ChaCha20 for about 18 years as of 2026 \[[1](https://eprint.iacr.org/2007/472.pdf), [2](https://eprint.iacr.org/2015/698.pdf)\]. The attacks cited in TFC's source documentation target reduced-round variants: Salsa20/8 at about 2<sup>245.84</sup> operations ([2025 paper](https://eprint.iacr.org/2025/289)) and ChaCha20/7.5 at about 2<sup>242.02</sup> operations ([research](https://ieeexplore.ieee.org/document/11569746)). Full-round ChaCha20 uses 20 rounds.

* Security against differential and linear cryptanalysis \[[1](https://www.cryptrec.go.jp/exreport/cryptrec-ex-2601-2016.pdf), [2](https://eprint.iacr.org/2013/328.pdf)\].

* Security against cache-timing attacks on all CPUs (unlike AES on CPUs without AES-NI). [[p. 2]](https://cr.yp.to/antiforgery/cachetiming-20050414.pdf)

* The [increased diffusion](https://cr.yp.to/chacha/chacha-20080128.pdf) over the well-received Salsa20.

* The algorithm is [much faster](https://cr.yp.to/chacha/chacha-20080128.pdf) compared to AES (in cases where the CPU and/or implementation does not support AES-NI).

* [The good name of djb](https://www.eff.org/sv/deeplinks/2015/04/remembering-case-established-code-speech).

* **Random nonces also guard against state rollback.** Although TFC derives new message keys using a hash ratchet, randomly generated 192-bit nonces reduce the risk of nonce reuse after restoring an outdated backup. For databases encrypted repeatedly under the same key, random nonces also avoid the need to maintain and authenticate a persistent nonce counter.

TFC uses the [libsodium XChaCha20-Poly1305 implementation](https://github.com/jedisct1/libsodium/blob/master/src/libsodium/crypto_aead/xchacha20poly1305/sodium/aead_xchacha20poly1305.c), accessed through the [pyca/PyNaCl](https://github.com/pyca/pynacl) [Python bindings](https://github.com/pyca/pynacl/blob/master/src/nacl/bindings/crypto_aead.py).

The correctness of the implementation is tested by TFC unit tests. Testing is performed within a limited scope using the [libsodium](https://github.com/jedisct1/libsodium/blob/master/test/default/aead_xchacha20poly1305.c) and official [IETF test vectors](https://tools.ietf.org/html/draft-irtf-cfrg-xchacha-01#appendix-A.1).


### BLAKE2b

BLAKE2 is the successor of SHA-3 finalist BLAKE\*, designed by Jean-Philippe Aumasson, Samuel Neves, Zooko Wilcox-O'Hearn, and Christian Winnerlein. The hash function is based on the ChaCha stream cipher, designed by djb.

\*BLAKE was designed by Jean-Philippe Aumasson, Luca Henzen, Willi Meier, and Raphael C.-W. Phan.

For more details, see:
* https://blake2.net/
* https://tools.ietf.org/html/rfc7693.html
* https://docs.python.org/3.7/library/hashlib.html#blake2

The reasons for using BLAKE2b in TFC include:

* According to NIST [[p. 13]](https://nvlpubs.nist.gov/nistpubs/ir/2012/NIST.IR.7896.pdf), BLAKE [received](https://blake2.net/#cr) more in-depth cryptanalysis than Keccak (SHA-3):

       Keccak received a significant amount of cryptanalysis,
       although not quite the depth of analysis applied to BLAKE,
       Grøstl, or Skein.

* BLAKE shares design elements with [SHA-2](https://en.wikipedia.org/wiki/SHA-2#Cryptanalysis_and_validation), introduced in 2001, and it has been subject to public cryptanalysis since at least 2008.

* 128-bit preimage/second-preimage resistance against Grover's algorithm running on a quantum Turing machine.

* 85-bit collision resistance against BHT running on a quantum Turing machine.

* The [implementation](https://github.com/python/cpython/tree/3.7/Modules/_blake2) of the algorithm is included in Python 3's `hashlib`.

* Compared to SHA3-256, the algorithm runs faster on CPUs, which means better hash ratchet performance.

      The ARX-based algorithms, BLAKE and Skein, perform extremely well in software. [[p. 13]](https://nvlpubs.nist.gov/nistpubs/ir/2012/NIST.IR.7896.pdf)


The correctness of the BLAKE2b implementation \[[1](https://github.com/python/cpython/tree/3.7/Modules/_blake2), [2](https://github.com/python/cpython/blob/3.7/Lib/hashlib.py)\] is tested by TFC unit tests. Testing is performed with the complete suite of [BLAKE2b known answer tests (KATs)](https://github.com/BLAKE2/BLAKE2/blob/master/testvectors/blake2b-kat.txt).


### Argon2

Argon2 is a password hashing function designed by Alex Biryukov, Daniel Dinu, and Dmitry Khovratovich from the University of Luxembourg. The algorithm is the winner of the 2015 Password Hashing Competition (PHC).

For more details, see:
* https://password-hashing.net/
* https://github.com/P-H-C/phc-winner-argon2/blob/master/argon2-specs.pdf
* https://en.wikipedia.org/wiki/Argon2

The reasons for using Argon2 in TFC include:

* PBKDF2 and bcrypt are not memory-hard; thus, they are weak against massively parallel computing attacks with FPGAs/GPUs/ASICs. [[p. 2]](https://github.com/P-H-C/phc-winner-argon2/blob/master/argon2-specs.pdf)

* scrypt is very complex as it "combines two independent cryptographic primitives (the SHA256 hash function, and the Salsa20/8 core operation), and four generic operations (HMAC, PBKDF2, Block-Mix, and ROMix)." [[p. 10]](https://password-hashing.net/submissions/specs/Catena-v5.pdf) Furthermore, scrypt is "vulnerable to trivial time-memory trade-off (TMTO) attacks that allows compact implementations with the same energy cost." [[p. 2]](https://github.com/P-H-C/phc-winner-argon2/blob/master/argon2-specs.pdf)

* Of all the PHC finalists, only Catena and Argon2i offer complete cache-timing resistance by using data-independent memory access. Catena does not support parallelism. [[p. 49]](https://password-hashing.net/submissions/specs/Catena-v5.pdf) Thus, if it later turns out TFC needs stronger protection from cache-timing attacks, the selection of Argon2 (which always supports parallelism) is ideal, as switching from Argon2id to Argon2i is trivial.

* Algorithms like the [Balloon hash function](https://crypto.stanford.edu/balloon/) that have provable memory hardness do not have robust implementations.

The purpose of Argon2 is to stretch a password into a 256-bit key. Argon2 features a slow, memory-hard hash function that consumes the computational resources of an attacker who attempts a dictionary or a brute-force attack.

The function also takes a salt (a 256-bit random value in this case) that prevents rainbow-table attacks and forces each attack to take place against an individual (physically compromised) TFC endpoint. PSKs use 128-bit salts to reduce the manual typing effort of printouts without reducing security in a meaningful way.

TFC uses Argon2id, the variant recommended by [RFC 9106](https://datatracker.ietf.org/doc/html/rfc9106#name-recommendations). Argon2id uses data-independent memory access for the first half of the first iteration and data-dependent memory access for the rest. This provides a lot of protection against TMTO attacks, which is great because most of the expected attacks are against physically compromised data storage devices where the encrypted data is at rest. Argon2id also adds some security against side-channel attacks that malicious code injected into the Destination Computer might perform. Considering these two attacks, Argon2id is the most secure choice.

The implementation of Argon2 used in TFC is [argon2_cffi](https://github.com/hynek/argon2_cffi), which provides C bindings for the algorithm's [reference C implementation](https://github.com/P-H-C/phc-winner-argon2).

The correctness of the implementation is tested by TFC unit tests. Testing is performed by comparing the output of the `argon2_cffi` library with the output of the Argon2 reference command-line utility under randomized input parameters.


### Kernel CSPRNG

TFC generates its cryptographic keys using the Linux kernel's modern, ChaCha20/BLAKE2-based cryptographically secure pseudorandom number generator (CSPRNG), also known as the Linux-DRBG.

The Linux-DRBG was [formally analyzed in 2024](https://eprint.iacr.org/2024/1421) by Chung et al. The researchers:

* Formally modeled the CSPRNG and proved its robustness against internal state compromise under the assumptions of their security model.
* Established a 128-bit robustness bound, meaning birthday-bound collisions require approximately 2<sup>128</sup> queries.
* Proved this bound is tight within their model: no more efficient attack exists unless the underlying ChaCha20 or BLAKE2s primitives exhibit weaknesses.

The reasons for using the Linux-DRBG in TFC include:

* **Secure initialization.** TFC uses the [`getrandom()`](https://man7.org/linux/man-pages/man2/getrandom.2.html) system call with `flags=0`, which blocks until the kernel's CSPRNG has been initialized (`CRNG_READY`). Note that unless the kernel is configured with `random.trust_cpu=off`, it may trust CPU-provided randomness from RDSEED/RDRAND to initialize the CSPRNG.

* **256-bit entropy pool.** The kernel's input pool has had a 256-bit entropy capacity since Linux 5.18.

* **Backtracking resistance.** The L2 ChaCha20 generator employs fast key erasure, replacing its internal state using the first 32 bytes of generated output on every CSPRNG call. This limits the ability of an attacker who compromises the generator's current state to reconstruct previous outputs.

* **Frequent reseeding.** The reseeding interval has been reduced from 300 seconds to 60 seconds, allowing newly collected entropy to refresh the generator's state more frequently.

The authoritative documentation is the [Linux kernel source code](https://github.com/torvalds/linux/blob/master/drivers/char/random.c).

**Architecture**

The following diagram illustrates the Linux random number generator's structure. It is adapted from the [German BSI's analysis of the Linux RNG](https://www.bsi.bund.de/SharedDocs/Downloads/EN/BSI/Publications/Studies/LinuxRNG/LinuxRNG_EN_V5_4.pdf?__blob=publicationFile&v=2#page=15).

```mermaid
flowchart BT
    scheduler["Scheduler noise"]
    device["Device randomness"]
    hardware["Hardware RNG"]
    timer["Timer variance"]

    pool["Input pool<br/>BLAKE2s state"]
    base["Base ChaCha20"]
    l2["L2 ChaCha20<br/>Fast key erasure"]
    api["get_random_bytes()"]

    junction((" "))

    random["/dev/random"]
    urandom["/dev/urandom"]
    getrandom["getrandom()"]

    scheduler --> pool
    device --> pool
    hardware --> pool
    timer --> pool

    pool --> base --> l2

    l2 --> junction
    l2 --> api

    junction --> random
    junction --> urandom
    junction --> getrandom

    classDef user fill:#3253d5,color:#fff,stroke:#3253d5
    classDef kernel fill:#333,color:#ddd,stroke:#888

    class random,urandom,getrandom user
    class scheduler,device,hardware,timer,pool,base,l2,api kernel

    style junction fill:#888,stroke:#888
```

The entropy pool collects randomness from multiple sources, including hardware RNGs, device activity, scheduler timing, and interrupts. BLAKE2 mixes the collected entropy before it seeds the ChaCha20-based generator.

The additional L2 ChaCha20 layer provides backtracking resistance through fast key erasure.



## Forward secrecy

Forward secrecy is the process of using ephemeral keys to prevent retrospective decryption of intercepted ciphertexts with keys that are compromised at the endpoint at some point. TFC provides per-packet forward secrecy using what is called a hash ratchet.

In a hash ratchet, the message key (denoted by **K<sub>M</sub>**) is passed through a key derivation function (KDF) after every encryption or decryption operation. The [preimage resistance](https://en.wikipedia.org/wiki/Cryptographic_hash_function#Properties) of the hash function used in the KDF prevents deriving previous key(s) from the current key. Since the hash function maintains the entropy of the initial key, no salt or slow hash functions are necessary for the KDF. The KDF used in TFC is the BLAKE2b hash function.

When one or more packets have been dropped, the encryption key determined by the hash ratchet state of the Transmitter Program will have advanced further than the decryption key of the Receiver Program's hash ratchet state would expect. To determine the unknown offset, the Receiver Program needs to know how many times the Transmitter Program had, at that point, passed the initial message key through the KDF. This information is delivered using a value called the hash ratchet counter.

The hash ratchet counter is a 64-bit zero-padded bytestring. The counter space might seem small (when compared to the key space), but even at a fictitious rate of 5 billion packets per second, it would last longer than 100 years.

The counter is delivered alongside the forward-secret assembly packet. It is encrypted with a static key called the header key (denoted by **K<sub>H</sub>**). The header key is domain-separated from the PSK root key or the hybrid shared key using BLAKE2b as a KDF. The static nature of the header key is not a problem because the nonce space is massive (192 bits). The primary function of the ratchet counter encryption is to provide authenticity with the Poly1305 MAC, as a maliciously altered counter value would DoS the Receiver Program as it would try to catch up with a purported ratchet state that claims to be, e.g., a hundred million derivations ahead of the Receiver Program's ratchet state. The secondary function is to provide confidentiality for the number of sent packets the counter value reveals.

The ratchet counter also has a secondary purpose: it serves as a deterministic, non-repeating counter that is mixed together with the previous message key when deriving the next one. This prevents the hash ratchet from getting trapped in a short cycle due to repeated key derivation, although it does not mathematically guarantee that message keys never repeat.

When the Receiver Program receives a packet, it will first decrypt the counter using the header key. If the decrypted counter indicates packets have been dropped, Receiver Program will display a notification about the missed packets. It will then catch up with the purported ratchet state. If decryption of the assembly packet with the derived message key is successful, Receiver Program will store the next unused message key and counter value in the key database. Storing the unused key ensures that not even the most recent message can be retrospectively decrypted.

One thing to consider is that malicious contacts are always able to perform the DoS attack (described above) against the user's Receiver Program. Receiver Program will prompt the user to verify whether they would like to catch up with the ratchet state, but preventing the attack is a hard problem because the contact could send multiple packets that are just below the set warning threshold (4,096 missed packets). Such attacks can, however, be detected by multiple notifications from Receiver Program, e.g., `Warning, 4,095 messages from contact Chuck were missed`, and should be addressed by blocking or removing the contact.


## Endpoint security vs. post-compromise security

Post-compromise security (PCS), also known as future secrecy / backward secrecy / break-in recovery, is a messaging system's ability to recover from endpoint compromise and to switch to using new encryption keys after the attack ends.

This property was popularized in Signal's [Double Ratchet Algorithm](https://en.wikipedia.org/wiki/Double_Ratchet_Algorithm). The property is achieved with a Diffie-Hellman ratchet, where new key entropy gets mixed into the messaging key state after every round trip that completes a new Diffie-Hellman key exchange.

TFC's outermost layer of encryption is provided by the Tor Onion Service connection, where new keys are generated with every fresh connection to the Onion Service. Thus, the Onion Service protocol provides Relay-to-Relay-level PCS. The PCS in question is limited, as the identity key for the Onion Service won't be safe from exfiltration.

That being said, TFC does **NOT** provide TCB-to-TCB post-compromise security because it would require the users to manually type a new public key from Relay Program to Transmitter Program after every received message. Such a protocol would be completely unusable.

TFC does, however, allow users to switch to new keys by performing a new key exchange. This procedure does not mix in entropy from the previous ratchet, as, due to the risk of dropped packets, the user and contact might end up in an inconsistent state by deriving different keys. This would create a lot of hassle, from which TFC could not recover without re-adding the contact.

The lack of TCB-to-TCB post-compromise security means that **if** TFC's private keys are exfiltrated, the adversary on the Networked Computer can decrypt all messages until the users exchange new keys.

On the other hand, if Signal's private keys are stolen at any point, it is highly likely that the endpoint is infected with malware that can exfiltrate all future keys and plaintexts to the adversary without the user's knowledge. The attacker's access ends **if** they end the exfiltration or MITM attack at some point.

But the emphasis in both cases is on the word **if**. TFC is unable to provide PCS due to its hardware isolation architecture, but that same architecture actually one-ups the property by preventing remote exfiltration of the keys in the first place.

It should be emphasized that the weak endpoint security of networked TCBs is not the fault of messaging apps. PCS is by no means a bad thing, and having it in applications that run on networked TCBs is excellent.


## Mixing of key entropy vs. initial key entropy

Post-compromise security in Signal also avoids the issue of using weak keys for extended periods because new entropy is continuously mixed into the kernel's CSPRNG and from there into the message keys through the DH ratchet.

TFC is unable to mix in new entropy and is thus dependent on the security of the initial key. All keys are generated using the `getrandom()` syscall that blocks unless the ChaCha20-based CSPRNG has been properly seeded.

TFC's hybrid key exchange combines shared secrets from X448 (approximately 224-bit classical security) and ML-KEM-1024 (NIST post-quantum security category 5) to initialize the 256-bit message key state. Assuming the hybrid key exchange and key derivation function remain secure, the resulting key state has 256 bits of symmetric security.


## Deniable authentication

Since ciphertexts are authenticated with symmetric Poly1305 MACs (as opposed to digital signatures in, e.g., PGP), messages in TFC do not include cryptographic proofs of a message's authorship. The conversing parties (Alice and Bob) both possess the symmetric keys they use to authenticate and verify messages they send each other. The shared key means Alice can be sure Bob was the sender of the message (because she knows it was not her), but also that Alice cannot show the message to a third party and prove Bob wrote it because Alice could also have created the message and the MAC. This means TFC provides offline-deniability.

It should be noted that courts do not entertain the thought of cryptographic uncertainty [[1](https://www.usenix.org/conference/usenixsecurity23/presentation/yadav), [2](https://eprint.iacr.org/2023/403.pdf), [3](https://eprint.iacr.org/2025/1949.pdf)], but whether they think it's more probable that the messages were authentic rather than forged. Still, offline-deniabiltiy is offered as it's considered best practice.

## Sender-based control

TFC provides sender-based control in the following ways.

1. **Sender-based control over partially transmitted data against everyone:** Long transmissions (messages and files) are encrypted with an inner layer of XChaCha20-Poly1305, the key of which is concatenated to the ciphertext. As long as the packet delivery is canceled before the last 1..2 assembly packets that contain the inner key are delivered to the sender's Relay Program, the recipient is unable to decrypt the long transmission. Unfortunately, the inner layer of encryption makes partial transmissions impossible in cases where, for example, a dissident must quickly upload as much of the data as possible before their door gets busted down. Such situations, however, are likely to be much rarer than those where the user realizes they have been sending a large message or file to the wrong contact.

2. **Sender-based control of messages against third parties.**<br>

   TFC also allows the users to
   * Remotely delete messages they've sent from both their own and their contact's ends,
   * Set a message self-destruct timer, and
   * Send `whisper` messages that won't be logged on the recipient's end.

   However, the recipient can freely control whether their Receiver Program respects these message deletion / no-log requests. These features are not intended to protect the sender from the recipient, but the sender and recipient from third parties. As the recipient could modify their FOSS client to do this anyway, it makes more sense to democratize the capability by providing it through settings. Exposing it as a setting teaches users they can't be sure what the recipient does with the data. It gives more power to the recipient and emphasizes the sender's responsibility to think about what they say; furthermore, the privacy of the sender should never override the harassment protections of the recipient.
