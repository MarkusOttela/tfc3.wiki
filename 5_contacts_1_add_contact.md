# Adding a contact

`Read time: <20 minutes`

In this article, we show how Alice (a new user) adds Bob (an existing TFC user) as a contact.

## OPSEC advice

>[!Warning]
>It goes without saying that if you receive an anonymous contact request in TFC from someone who tells you in the conversation that their name is such and such, there's **no guarantee** they're telling the truth. TFC has no registration or ID verification, and **any address could belong to ANYONE**.
>
>Even if a TFC address begins with some string like `edsnowden`, it does not prove it belongs to Edward Snowden. It **only** proves whoever created that address spent a LOT of brute force computing power to generate a (rather pointless) [vanity address](https://community.torproject.org/onion-services/advanced/vanity-addresses/).

The strongest assurance about which person a TFC address belongs to comes from **where you obtained the address in the first place**. Here are some examples in order from lowest to highest confidence:

| Confidence level | You receive the TFC address from...       | How is the authenticity of the TFC address verified?                            |
|------------------|-------------------------------------------|---------------------------------------------------------------------------------|
| 1 (Worst)        | Anonymous contact request                 | It isn't (could be anyone)                                                      |
| 2                | Existing TFC contact introducing someone  | By the contact (could also be the contact attacking you)                        |
| 3                | Stranger via another app or forum         | Trust On First Use (TOFU)<br/>(It's that same person, but they could be anyone) |
| 4                | Official personal website or social media | Relies on authenticity of the source site/profile                               |
| 5                | Someone you know IRL via E2EE message     | Previously verified end-to-end encryption                                       |
| 6                | Someone you know by voice via E2EE call   | You recognize their voice and hear it from them                                 |
| 7                | Someone you know via E2EE video call      | You recognize their face and they say it to you                                 |
| 8 (Best)         | Someone you know well, face-to-face       | Your contact gives you the correct address personally                           |

So again, while a lot of TFC's security comes from its anonymity and lack of registration, the same anonymity makes it harder to verify to whom a TFC address belongs. **Verifying who is behind the TFC address and how much you should trust them is your responsibility.** We will return to the topic of checking value authenticity in the section on [public key verification](6_public_key_1_fingerprints.md).

In our example case below, Alice obtains Bob's TFC address over an E2EE message.


## 1. Alice announces to Bob she's using TFC

TFC doesn't have any automatic method to discover if Alice and Bob use the platform. In this example, Bob has mentioned to Alice he's reachable over TFC. Alice decides to join him, and after setting up the endpoint, she sends Bob an end-to-end encrypted message about it over an existing channel, in this case, Signal.

<img src="images/5_contacts/1_add_contact/0_alice_announces_use_of_tfc.png" width="60%">

## 2. Bob creates a profile for Alice

Since Bob does not yet have Alice's TFC address, he won't start adding Alice right away. Instead, he creates a profile that he'll share with Alice. Alice can then add Bob as a contact.

First, Bob presses the <kbd>Create Profile</kbd> button in the <kbd>+</kbd>-menu (aka Add-menu) and authenticates if necessary.

![1_bob_selects_create_profile.png](images/5_contacts/1_add_contact/1_bob_selects_create_profile.png)

Bob then enters the profile name for Alice. The profile name can be anything, but it should indicate the context of the profile. In this case, he calls it `ForAlice` to indicate to himself he's only using it to talk to Alice. He then presses the <kbd>OK</kbd> button.

![2_bob_gives_the_profile_a_name.png](images/5_contacts/1_add_contact/2_bob_gives_the_profile_a_name.png)

This creates a new profile (`U:kk3lw` in this case) that appears on all three programs. The `U:` indicates it's a `User address`, i.e., the truncated TFC address belongs to one of Bob's profiles instead of a contact.


## 3. Bob sends the TFC address of his new profile to Alice

Next, in Bob's Relay Program, he 
  1. Selects the profile tab that matches the profile `ForAlice`, in this case `U:kk3lw`;
  2. Presses the <kbd>Copy</kbd> button on the right side of the **Profile TFC address**; and
  3. Pastes the TFC address (in this case `kk3lwhkgyb372aljqazdy4ljorxrazg5n6gvsfxapt4y4rxnmlbq6xyd`) into Signal. 

![3_bob_sends_profile_address_to_alice.png](images/5_contacts/1_add_contact/3_bob_sends_profile_address_to_alice.png)


## 4. Alice creates a profile for Bob

When Alice receives Bob's reply with his TFC address, she first selects <kbd>Add New Contact</kbd> from the <kbd>+</kbd>-menu and authenticates if necessary.

![4_alice_selects_add_new_contact.png](images/5_contacts/1_add_contact/4_alice_selects_add_new_contact.png)

In the **Select Profile For New Contact** screen, the `Create New Profile` radio button is already selected. Alice enters a name for the profile (in this case `ForBob`) and presses the <kbd>OK</kbd> button. 

>[!Note]
>Alice could also reuse an existing profile for Bob if she already has one. There are pros and cons for using per-contact profiles, per-social-circle profiles, and a single TFC address for everyone. Refer to the article on [TFC profiles](4_profiles_1_options.md) for more information.

![5_alice_enters_profile_name.png](images/5_contacts/1_add_contact/5_alice_enters_profile_name.png)


## 5. Alice copies Bob's address to Relay Program

To add Bob's TFC address, Alice
  1. Selects the profile tab on Relay Program that matches the profile `ForBob`.
  2. Ensures that the `Contact Requests` tab is selected.
  3. Presses the <kbd>+</kbd> button.

![6_alice_opens_manual_address_add_card.png](images/5_contacts/1_add_contact/6_alice_opens_manual_address_add_card.png)

This opens an **Add Address Manually** card into which Alice copy-pastes the TFC address she received from Bob over Signal.

A correctly typed / pasted address turns into a card that shows the TFC address as eight chunks of seven characters each.

![7_alice_pastes_bobs_address.png](images/5_contacts/1_add_contact/7_alice_pastes_bobs_address.png)


>[!Note]
>Copy-pasting should not cause typos, but it's still a possibility: e.g., you might only copy-paste a partial TFC address and make typos when entering the missing characters by hand. Relay Program will detect that there's a typo as the built-in checksum of the address is incorrect. In the case above, the last character was typed as `f`, not `d`.


## 6. Alice types the TFC address from Relay Program into Transmitter Program

> [!CAUTION]
> **DANGER!**<br>TFC does **NOT** validate what you type into the Transmitter Program's address input boxes. A TFC address your Receiver Program shows you could actually be a sensitive key displayed by malware. Typing it in this step **DESTROYS your endpoint security.** 
> 
>To block this, **ALWAYS** type TFC addresses from Relay Program.
>
> For an in-depth explanation, see [the section on Address Based Key Exfiltration](0_threat_model_3_attacks.md#address-based-key-exfiltration).

To send a message to a contact, Transmitter Program also needs the recipient's TFC address. Since the data diode prevents Relay Program from sending it to Transmitter automatically, Alice must type the TFC address into Transmitter Program manually.

![8_alice_types_the_address.png](images/5_contacts/1_add_contact/8_alice_types_the_address.png)

To make this easy, Transmitter Program sends every letter typed into the Transmitter Program back to Relay Program in real time. 

Relay Program compares the inputs against the TFC address being added and gives real-time feedback: correct letters appear in green, and incorrect letters are red and have a curly line below them for people with color vision deficiency.

Since Relay Program can display multiple contact requests for a single profile at the same time, Alice must tell Relay Program which TFC address she wants to add by clicking to select the card. The selected card will have an accent-colored dotted line around it.

In the example below, when the card is selected, Relay Program can show Alice she has made a typo in the last character of `box A`.

![9_alice_selects_card.png](images/5_contacts/1_add_contact/9_alice_selects_card.png)

>[!Tip]
>**Type effortlessly**<br/>
>You don't really need to focus on Transmitter Program's input screen. Instead, focus on looking at the Relay Program's character colors (and Source Computer's keyboard if you don't touch-type). Imagine you're typing the key into Relay Program. The gray letter you read from Relay Program and type into Transmitter Program will instantly change color on Relay Program to red or green, depending on whether the character entered with Source Computer's keyboard was correct.
>
>Pressing backspace in an empty box will automatically move the caret to the previous box and delete the last character from it. This means you can treat the address in the guide-boxes as a continuous string. The boxes are there only to reduce cognitive overhead, especially if you need to locate a typo in the middle of what you've typed.

>[!Tip]  
>**Qubes and Local Testing**<br/>
>In TFC's Qubes and Local Testing configurations, you don't have to type the address manually. The card on Relay Program will show you a <kbd>Copy</kbd> button that you can use to copy the key to the clipboard. 
>
>In Qubes OS, you [need to](https://doc.qubes-os.org/en/latest/user/how-to-guides/how-to-copy-and-paste-text.html#how-to-copy-and-paste-text) press 
><kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> 
>and 
><kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>V</kbd> 
>to move data between VMs before pressing 
><kbd>Ctrl</kbd>+<kbd>V</kbd> 
>to paste it into Transmitter Program's Address input fields. Pay attention to the **dom0** notification about the clipboard size. It should say **56 bytes** for a correctly sized TFC address. An oversized TFC address could in theory impose security risks, so if the value is different, stop, paste the content into a disposable VM, and investigate.


### Transmitter-side checksum

The Transmitter Program also checks that the TFC address's checksum is correct. It's thus difficult to install a TFC address that contains typos. If the checksum is invalid, you need to observe the real-time feedback on Relay Program to locate the typo(s). In this case, the last character was typed in as `f` when it should have been `d`.

![10_transmitter_detects_typo.png](images/5_contacts/1_add_contact/10_transmitter_detects_typo.png)


## 7. Alice types the nickname into Transmitter Program

Next, Alice sets the nickname `Bob` for Bob.

![11_alice_enters_nick.png](images/5_contacts/1_add_contact/11_alice_enters_nick.png)

>[!Note]
>The nickname is the local display name for the contact. It is only visible in Alice's Transmitter and Receiver Programs. Even her Relay Program does not see the nickname, let alone Bob. 

> [!TIP]
>If you are not sure to whom the address you're adding belongs, you can leave the nick empty. TFC will then use the first five characters of the contact's address as the display name. You can change the nick from **Contact Settings** by clicking their name in the conversation window once you have established who they are or what they want to be called. This is particularly useful in the case where you receive an anonymous contact request without prior announcement in TFC.

> [!TIP]
>**Trailing comments**<br>
>The nick is a useful place to store context information about the contact (below in parentheses):
>  * Charlie (Alice shared; could also be Alice)
>  * Citizenfour (They decided on the username; keep at TOFU)
>  * Bob (Claims to be Bob Smith; will confirm over a fingerprint check call)
>
> The **maximum length** of a nickname is 254 chars. A name that is too long gets truncated, but hovering the mouse over the nick will show it fully as a tooltip. The trailing comments about identity can be removed safely once you have verified the public key fingerprints over an authenticated channel, as the verification will transitively also verify who you're verifying the fingerprints with.


## 8. Alice and Bob select the key exchange

Finally, Alice and Bob must choose the key exchange method. TFC offers two key exchange mechanisms: MLKEM1024-X448 and PSK. If Alice and Bob have agreed beforehand to exchange PSKs, they should select PSKs from the drop menu. Otherwise, they should leave it at the default. In this case, there was no prior agreement, so both leave the selection at the default value `MLKEM1024-X448` and press the <kbd>OK</kbd> button.

![12_alice_selects_key_exchange.png](images/5_contacts/1_add_contact/12_alice_selects_key_exchange.png)

>[!Note]
>**Key exchanges**<br/><br/>
>**MLKEM1024-X448 (default)**<br/>
>MLKEM1024-X448 is a high-end, post-quantum, hybrid key exchange mechanism that doesn't require you to meet with the contact. As part of the key exchange, you will have to type a very long public key and later verify the public key fingerprints through an out-of-band channel to ensure the key exchange was not under a man-in-the-middle (MITM) attack.
>
>**PSK (expert)**<br/>
>PSK is an opt-in key exchange where both users will use a physical transmission medium (a paper print-out or thumb drive) to deliver the password-protected symmetric encryption keys to the contact. The physical exchange is handled ideally during a face-to-face meeting or, in rare cases, via a dead drop.
>
>>[!Warning]
>>PSKs are, again, an expert option. They're for users who trust each other and who accept the **risks and inconveniences** that PSKs bring in order to have the key exchange provide extremely strong protection against future advances in cryptanalysis. The key exchange articles on PSKs explain why using PSKs is a trade-off of one type of security for another and why **PSKs are not always the more secure option**.
>
>> [!Important]
>> Using PSK requires additional hardware regardless of whether printouts or thumb drives are used. Both users **should** use the same type of PSK medium, and they need to agree on which method to use beforehand. 
>
>
>**Which one should you choose?**<br/>
>Unless you know specifically why you want PSKs and unless you have agreed with the contact to use PSKs beforehand, ALWAYS select MLKEM1024-X448.

## 9. Alice confirms data was delivered to her Receiver Program

Once the key exchange is selected, Transmitter Program will send a pending contact for Bob to her Receiver Program. Since the data diode is not a reliable data transmission path, Alice must confirm data was successfully received by typing the **confirmation code** from her Receiver Program into her Transmitter Program.

![13_alice_types_confirmation_code.png](images/5_contacts/1_add_contact/13_alice_types_confirmation_code.png)

>[!Tip]
>If the pending contact data isn't received by the Receiver Program due to a packet drop, wait until the auto-resend timer reaches 00:00. The packet is then automatically resent to Receiver Program.

## 10. Bob adds Alice to an existing profile

Once Alice has accepted the key exchange and pressed the <kbd>OK</kbd> button, her Transmitter Program will store Bob as a contact, and her Relay Program will send a contact request to Bob. The contact request from Alice will appear on Bob's Relay Program under the tab for the profile that Bob named `ForAlice`, in this case, tab `U:kk3lw`. 

Bob will then add Alice as a contact. Since Bob already created the profile for Alice in step 2, Bob **MUST** select the **Use Existing Profile** radio button, choose the profile `ForAlice` from the drop-menu, and then press the <kbd>OK</kbd> button.

![14_bob_adds_existing_profile.png](images/5_contacts/1_add_contact/14_bob_adds_existing_profile.png)

The rest of the experience is the same: Bob will click the received contact request card, type the TFC address and nick, leave the key exchange at the default value, and press the <kbd>OK</kbd> button. When the Receiver Program gives Bob the confirmation code, he will type it into his Transmitter.

---

## What Next?

As the steps to add a contact depend entirely on the key exchange Alice and Bob selected, future steps are covered in separate articles:
  * [Public Key Exchange](6_public_key_0_exchange.md)
  * [PSK (printouts)](7_psk_2_create_printout.md)
  * [PSK (thumb drives)](7_psk_3_create_thumbdrive.md)

>[!Note]
>We've organized TFC's help in such a way that the contact-related articles are next to each other, and so the next articles will be about sharing, blocking, and removing contacts. 
>
>Thus, you'll probably want to skip ahead to the key-exchange articles linked to above this note.