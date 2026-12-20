# Public Key Exchange

`Read time: <10 minutes`

This article continues from where [Adding a contact](5_contacts_1_add_contact.md) left off. Alice and Bob had added each other's TFC addresses as pending contacts. Next, they need to exchange the public keys that are used to encrypt messages and files Alice and Bob send one another. Numbering will continue from the previous article.

## 11. Bob types the public key over time

After Alice and Bob have added each other's TFC addresses and created the pending contacts, their Relay Programs connect to each other, perform a handshake, and exchange public keys created by their Transmitter Programs. TFC's key exchange requires entering the contact's public key into the user's Transmitter Program. The way the key exchange (now) works requires one user to type the public key first. In this case, it happened to be Bob. And so, Bob types the public key from his Relay Program to his Transmitter Program.

![0_bob_receives_public_key.png](images/6_public_key/0_exchange/0_bob_receives_public_key.png)

> [!TIP]
>**TYPING ASSISTS**<br/>
> Typing the public key is a slow and arduous process. In addition to the hyperlegible font, TFC offers the following aids to help you type the public key. The whole process takes about 20 minutes of focused work if you're a seasoned touch typist.
>
> **Encoding choice**<br/>
> You can switch the key between Base32 and Base58 from the <kbd>⋮</kbd> menu. Base58 is 15% shorter, but Base32 seems to be about 10% faster to type. You should try both and see which one is faster and offers a more preferable typing experience.
>
> **Key chunks**<br/>
> The key chunks help you eat the elephant one bite at a time. 
>
>**Seamless typing**<br/> 
> As with Local Keys and TFC addresses, the caret will jump to the next box automatically, and pressing backspace in an empty box will delete the last character of the previous box. The window will scroll automatically to follow the caret, so it won't slow you down.
>
>**Real-time feedback**<br/>
> Like with TFC addresses, every character is displayed in real time on the Relay Program, which shows correct characters in green and incorrect characters in red, with a curly line below for people with color vision deficiency.
>
> **Feedback sync**<br/>
> The Transmitter Program does not send the entire public key in its real-time feedback messages. If a packet drops, the two programs can get out of sync. If that happens, press the <kbd>Sync</kbd> button in the Key Exchange screen's <kbd>⋮</kbd> menu. This sends the full key, which takes a moment to deliver and process, but it corrects the Relay's content to match the Transmitter's.
>
>**Checksums**<br/>
>The checksum prevents you from entering a public key with typos or one that's intended for a different profile or contact. If the public key contains typos, Transmitter Program will warn about `Checksum error` and the input key will be in orange. If this happens, you can check the Relay Program's feedback: The typos are displayed in red and they have a curly line below them. In the example below the very last character was typed as `a` when it should have been `d`.
>
> **Multi-tasking support**<br/>
> At any time, you can switch to another conversation, and when you have more time (and energy), you can continue where you left off. When you type a character into the public key input boxes, the Relay Program immediately switches to show you the public key you're supposed to type.
>
> **Interruption support:**<br/>
> All characters are immediately saved on disk, so you can close TFC at any point and continue where you left off when you closed the program.
>
>![1_relay_feedback_and_transmitter_checksum.png](images/6_public_key/0_exchange/1_relay_feedback_and_transmitter_checksum.png)
><sup>**Note**: This screenshot is from different tutorial recording session, so the public key is different.</sup>
>
>**Clearing input**<br/>
>In case you copy-paste the wrong public key into the Transmitter Program, you can press the <kbd>Clear&nbsp;Public&nbsp;Key</kbd> button to clear the fields. Be careful with the button in the hardware-isolated configuration, though, as it will naturally erase any progress you've made typing that particular public key.
>
>**Key copying (Qubes and Local Testing only)**<br/>
>In TFC's Qubes and Local Testing configurations, you don't have to type the public key manually. The Relay Program will show you a <kbd>Copy</kbd> button that you can use to copy the key to the clipboard. In Qubes OS, you naturally [need to](https://doc.qubes-os.org/en/latest/user/how-to-guides/how-to-copy-and-paste-text.html#how-to-copy-and-paste-text) press<br/> &nbsp;&nbsp;&nbsp;&nbsp;<kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> and <br/>
> &nbsp;&nbsp;&nbsp;&nbsp;<kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>V</kbd><br/> 
> to move data between VMs before pressing <kbd>Ctrl</kbd>+<kbd>V</kbd> to paste it into the Transmitter Program's public key input fields. Pay attention to the **dom0** notification about the clipboard size. It should say `2608 bytes (2.5KiB)` for a correctly sized public key. An oversized public key could, in theory, impose security risks, so if the value is different, stop, paste it into a disposable VM, and investigate.
>

> [!TIP]
> **Public key resending**<br/>
> If the contact who does not see the message `Contact types public key first` does not receive the public key even after the pending contact appears online, the one who sees the `Contact types public key first` message should press the <kbd>Resend&nbsp;Public&nbsp;Key</kbd> button in the Key Exchange screen's <kbd>⋮</kbd>-menu.

Once the public key is correctly typed, the Transmitter allows Bob to press the <kbd>OK</kbd> button to continue.

![2_correct_public_key.png](images/6_public_key/0_exchange/2_correct_public_key.png)

## 12. Transmitter Program shares encryption keys with Receiver Program

Next, Bob's Transmitter Program will synchronize the encryption keys used to communicate with Alice with the Receiver Program. To ensure data is delivered all the way, the Transmitter Program asks Bob to type the **confirmation code** from the Receiver Program into the Transmitter Program's input field.

![3_bob_types_confirmation_code.png](images/6_public_key/0_exchange/3_bob_types_confirmation_code.png)

Once the confirmation code has been entered, Bob's endpoint is ready, and he waits for Alice to complete typing the public key.

![4_bob_is_done.png](images/6_public_key/0_exchange/4_bob_is_done.png)

## 14. Alice types the public key and completes the key exchange

While Bob works on the public key, Alice's Transmitter Program will tell her that Bob goes first and that it can take time before Bob is ready:

![5_alice_wait_instruction.png](images/6_public_key/0_exchange/5_alice_wait_instruction.png)

Once Bob is done, Alice will receive the public key, and she will repeat the steps above to input the public key from the Relay Program into the Transmitter Program. After the keys have been delivered to her Receiver Program and Alice has typed the confirmation code, the key exchange is technically complete. **However**:

> [!Caution]
> While Alice and Bob can now send each other messages, the communications channel is not safe to use until Alice and Bob have verified the public key fingerprints. These will be discussed in [the next article](6_public_key_1_fingerprints.md).
