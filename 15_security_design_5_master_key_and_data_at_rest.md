# Master key and data at rest

`Read time: <6 minutes`

During the initial launch, Transmitter and Receiver Programs first generate a 256-bit salt and then prompt the user to enter and confirm a master password, which is fed together with the salt into the password-based key derivation function Argon2id to derive the 256-bit master key that will be used to encrypt data at rest.

As the key derivation time is limited by the user's willingness to wait, TFC optimizes security by scaling `parallelism` to match the CPU and by tweaking the `time_cost` and `memory_cost` according to [best practices](https://argon2-cffi.readthedocs.io/en/stable/parameters.html) until key derivation takes between three and four seconds. The three-second minimum is the recommendation for *key derivation for hard-drive encryption* defined in the [Argon2 RFC draft](https://tools.ietf.org/html/draft-irtf-cfrg-argon2-04#section-4).

The implementation first uses as much memory as possible. It then increases `time_cost` until the key derivation takes between three and four seconds. Once a `time_cost` exceeding the three-second limit has been determined, if key derivation then takes over four seconds (a value we consider too long for a decent user experience), `memory_cost` is tweaked by doing a binary search for a value that leads to a key derivation time between three and four seconds.

While this configuration is as good as password-based key derivation gets, it is a truism that no KDF configuration is strong enough if the user has chosen a weak password (i.e., a short one or one that's in the attacker's password dictionary).

The 32-byte BLAKE2b digest of the master key is stored together with the `salt`, `time_cost`, `memory_cost`, and `parallelism` parameters in the database `{tx,rx}_login_data`. The master key will be derived from the password (entered into TFC's login screen) and salt every time Transmitter and Receiver Programs are launched, and it is only accepted if its hash matches the one in the database. Forgetting the password or tampering with or deleting the login data file renders all user data inaccessible. Assuming the password remains unbreakable by the adversary, encrypted databases help against the following threats:


### Wear leveling

All data is encrypted before it touches the storage drive. These drives are increasingly SSDs that don't overwrite data the way magnetic drives do.


### Physical data exfiltration

If the adversary has not remotely exploited the Destination Computer with a keylogger that copies TFC's master password, physical access that merely allows encrypted data to be copied means the attacker is unable to access sensitive data. Similar protection can also be obtained with Full Disk Encryption (FDE) and by ensuring the encrypted disk is not mounted during off-hours. TFC keeps data secure even when the FDE drive is mounted but TFC is not running.


### Physical data tampering

Since databases use authenticated encryption (XChaCha20-Poly1305), unauthorized modifications to encrypted database contents result in a MAC error when the user enters the correct password. If, however, the hash, salt, or key derivation parameters in the login data have been tampered with, the user only gets a warning that the entered password was incorrect. Note that database encryption cannot provide replay/rollback protection.


### Impersonation

In situations where the Source Computer or the Destination Computer is left powered on (something the user should never do), but TFC's master password has not been entered, encryption of data prevents communication with contacts while impersonating the user.


### Database metadata leak

TFC databases are padded so that regardless of content, as long as the user has 300 or fewer contacts that form 300 or fewer groups, each with 300 or fewer members, databases do not leak any metadata about the user's TFC configuration. The user can increase the contact and group database limits from Transmitter Program's settings. If editing the values, each new value must be a multiple of 100 to minimize the number of buckets into which TFC users fall. Different types of data in databases are stored in constant-length formats:

* Logged assembly packets are stored as 256-byte strings

* UNIX timestamps for logged messages are stored as 4-byte strings

* Unicode string variables like group names and nicks are stored as PKCS #7-padded, UTF-32-encoded strings (length of 1024 bytes)

* Integers are stored as (big-endian) unsigned long long integers (length of 8 bytes)

* Floats are stored as binary64 (length of 8 bytes)

* Booleans are stored as single bytes (`\x00` or `\x01`)

* Symmetric keys and public key fingerprints are stored as 32-byte strings

* TFC addresses (= Tor v3 Onion Service addresses) are stored as 56-byte UTF-8-encoded strings to minimize the probability that an incorrect value would ever be loaded from the database to be sent to Relay Program.

Based on the padding formats above:

* Contact and key databases will be padded with dummy contacts with dummy data (until no longer necessary, i.e., when the database has 300 contacts and is full).

* Groups in the group database will be padded with dummy members (until no longer necessary).

* The group database will be padded with dummy groups with dummy members (until no longer necessary).

Unfortunately, the message log database cannot be effectively padded, so it leaks metadata about the total number of sent and received messages. Because of this, logging of messages is disabled by default. If the setting `Mask log file size` is enabled, Transmitter and Receiver Programs of the user will, during traffic masking (explained later), log each output assembly packet to prevent an attacker who correlates what the Source Computer outputs with the log file size from deducing how large a portion of the packets were, e.g., whispered messages.

The same database padding problem also applies to scheduled messages, which are stored as a single ciphertext containing a JSON data structure of the user's profile address, the contact's TFC address, the send timestamp, and the message content itself. The only thing that a physical attacker can infer is the rough amount of queued message content. However, they are unable to distinguish between a single large queued message and multiple smaller messages.
