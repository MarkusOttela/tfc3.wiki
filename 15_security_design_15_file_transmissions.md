# File transmission

`Read time: <3 minutes`

TFC sends files differently depending on whether traffic masking is enabled or disabled.

## File transmission without traffic masking

When traffic masking is not enabled, the Transmitter Program compresses and encrypts the file and outputs the ciphertext to the Networked Computer together with a list of all the TFC addresses that should receive a copy of the file. The Transmitter Program will then send each recipient a `file key delivery message` that contains the 32-byte BLAKE2b digest of the nonce, file ciphertext, and the related tag. The message also contains the file decryption key. This format allows multicasting the file with the Relay Program. The decryption key for each contact is identical, but existential forgeries are computationally infeasible, as any alteration to the plaintext will produce a different ciphertext, the hash of which will not be found in the recipient's `hash : file_decryption_key` dictionary. As the Receiver Program will discard the file key from the dictionary immediately after file decryption, replay attacks with file packets are not possible.

There is another reason to use the same symmetric key for each recipient: Mallory, who has compromised the Networked Computer, can, with high probability, link the encrypted files together. The reason she can do that is that no efficient padding scheme can hide the coarse file size. Thus, all ciphertexts of the same file that the Source Computer outputs within a short timeframe will be of the same size. Multicasting different-looking, roughly equal-length ciphertexts sequentially would not fool Mallory; it would only slow down file transmission and increase the duration for which the file transmission reserves the serial interface.

## File transmission with traffic masking

When traffic masking is enabled, the Transmitter Program compresses and encrypts the file, concatenates the decryption key to the ciphertext to enable sender-based control over partially delivered data, splits the resulting data into assembly packets, and delivers them to the recipient(s). This process is identical to the transmission of long messages, but the content is different, as are the packet headers. Files are usually large, so outputting them can take a very long time. During traffic masking, messages have higher priority than files, so the sender process outputs packets from the message queue first. This makes it possible to send messages while file transmission takes place in the background (i.e., when no message is being transmitted).
