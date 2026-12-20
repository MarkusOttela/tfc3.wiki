# PSK thumb drive generation

`Read time: <10 minutes`

This article continues from where [Adding a contact](5_contacts_1_add_contact.md) left off. Alice and Bob had added each other's TFC addresses as pending contacts. Next, they need to generate Pre-Shared Keys that are used to encrypt messages and files Alice and Bob send one another. Numbering will continue from the previous article.

## Thumb drive roles and OPSEC

Each PSK exchange involves three USB thumb drives per user, and both users must buy **two** thumb drives.

| Thumb drive name   | Purchased by | Used for                                                                                              |
|--------------------|--------------|-------------------------------------------------------------------------------------------------------|
| Export thumb drive | User         | Delivery of user's PSK to contact                                                                     |
| Unsafe thumb drive | Contact      | Delivery of contact's PSK to user (but **NOT** PSK import). This is the contact's Export thumb drive. |
| Import thumb drive | User         | Hardware-implant-free PSK import device                                                               |

The names will be used throughout the PSK documentation, so memorize them first.

>[!Caution]
>Both thumb drives you (and your contact) purchase **MUST** be
> * Brand new
> * Picked from the store shelf by yourself, i.e., someone didn't bring them to you "from the back"
> * Removed from their sealed packaging immediately before their first use
>
>Furthermore, the thumb drives **SHOULD** be
> * Bought from a random store, not necessarily close to you
> * Handled only by yourself, i.e., buy them from a store that has self-checkout
>
>This is for **YOUR** protection. You do **NOT** want your Source Computer to become infected, as
>
><span style="color: red; font-weight: bold">AN INFECTED SOURCE COMPUTER DESTROYS YOUR ENDPOINT SECURITY!</span><br/>
>
>The infection can spread from the thumb drive to your Source Computer. The malware might then lie dormant for days, weeks, or months and one day exfiltrate your sensitive encryption keys to the Networked Computer through the data diode without you noticing.

>[!Important]
>It is unsafe for the contact to return the removable media to you, so do not expect to get your Export thumb drive (your contact's Unsafe thumb drive) back.

>[!Important]
>The thumb drive does not have to be an expensive, security-focused device such as `IronKey`, `datAshur`, or `Aegis Secure Key`. Using such an encrypted flash drive does not hurt, provided you can grab one from the shelf. But a cheap thumb drive picked at random from a random store on a random day is much less likely to contain malware than a secure thumb drive shipped directly to you, as such shipments can get [interdicted](https://arstechnica.com/tech-policy/2014/05/photos-of-an-nsa-upgrade-factory-show-cisco-router-getting-implant/).

## 11. Transmitter Program shows the PSK overview article

When Alice has selected the PSK exchange, the Transmitter Program first asks her to read the PSK Overview article. Once she's done, she presses the <kbd>Proceed</kbd> button to continue.

![0_psk_warning.png](images/7_psk/thumb%20drives/0_psk_warning.png)

>[!Note]
>The PSK warning actually appears before the pending contact is uploaded to the Receiver Program. This is just to ensure the pending contact for PSK doesn't get created unless the user understands the procedure.

## 12. Alice selects the PSK protection password

In the **Create PSK for Bob** screen, Alice enters and confirms the password that will protect the PSK.

She also makes sure the right-side radio button (`Removable media`) is selected.

![1_alice_enters_pwd.png](images/7_psk/thumb%20drives/1_alice_enters_pwd.png)

### Automatically generated passphrase

TFC can also generate a passphrase for Alice. To do that, all she has to do is press the <kbd>Generate</kbd> button next to **Password**. This will replace the password with a 129-bit, ten-word passphrase.

Before proceeding, Alice will need to write down the password. To view the password, she must press the <kbd>Show</kbd> button. This shows a popover that has a contrast slider. She should adjust it just enough to be able to read it while writing it down.

![2_alice_generates_password.png](images/7_psk/thumb%20drives/2_alice_generates_password.png)

## 13. Alice stores the PSK on a thumb drive

In this step, Alice
1. Covers the unused USB ports of her Destination Computer with tape to ensure she can't plug the **export thumb drive** into it.
2. Unseals the **export thumb drive** from its packaging and plugs it into her Source Computer.
3. Clicks the <kbd>Browse</kbd> button and navigates to the thumb drive's mount directory.

![3_alice_sets_psk_save_path.png](images/7_psk/thumb%20drives/3_alice_sets_psk_save_path.png)

>[!Caution]
>If at this point you make the mistake of plugging the new thumb drive into your Destination Computer instead of your Source Computer, you must assume that drive is now infected by your Destination Computer. You must **NOT** plug that thumb drive into the Source Computer to use it as the **export thumb drive**. If you do so, <span style="color: red; font-weight: bold">YOU MIGHT COMPROMISE YOUR ENDPOINT SECURITY!</span><br/>
>Instead, you should mark that thumb drive as the **import thumb drive** and use the other still-sealed thumb drive as the **export thumb drive**.


>[!Important]
>If you make the mistake of **plugging the thumb drive first into the Destination Computer and then into the Source Computer**:
>1. **IMMEDIATELY** unplug the data diode USB cable from the Source Computer.
>2. Power all three computers down.
>3. Wipe the Source and Networked Computers' disks and start over.
>
>If you can't take the risk that a copy of the malware survives the wipe (some nation-state-authored malware gets copied to, e.g., an [HDD controller's firmware](https://www.kaspersky.com/blog/equation-hdd-malware/7623/) or [UEFI SPI flash](https://www.welivesecurity.com/2018/09/27/lojax-first-uefi-rootkit-found-wild-courtesy-sednit-group/)), you may need to buy a new Source Computer and, assuming the infection hasn't spread beyond the Networked Computer, a new Networked Computer too!
>
>Because of the massive risk and possible added cost, it's a **VERY** good idea to slow down here and reserve enough time (15-20 minutes) to do this step methodically.


>[!Tip]
>The easiest way to obtain the path to the thumb drive is typically to open the thumb drive in the file manager. Then right-click the directory background and click `Open in Terminal` or similar. Then, in the terminal, run the command `pwd` (which is short for `print working directory`). This then displays the full path to the directory.


## 14. Alice generates the PSK

Next, Alice clicks the <kbd>Generate&nbsp;PSK</kbd> button to generate and store the PSK file on the thumb drive.

![4_alice_clicks_generate.png](images/7_psk/thumb%20drives/4_alice_clicks_generate.png)


## 15. Alice enters the confirmation code

Once the PSK has been written to the thumb drive, her Transmitter Program will send a copy of the generated keys to her Receiver Program. These keys will be used to decrypt messages she sends to Bob.

The Transmitter Program requires Alice to enter the confirmation code to verify that the keys were successfully delivered to her Receiver Program.

![5_alice_types_confirmation_code.png](images/7_psk/thumb%20drives/5_alice_types_confirmation_code.png)

>[!Tip]
>If the PSK key packet isn't received by the Receiver Program due to a packet drop, wait until the auto-resend timer reaches 00:00. The packet is then automatically resent to the Receiver Program.

This completes the PSK creation process.

>[!Important]
>While Transmitter Program tries to write the PSK file to the thumb drive durably, it's still a good idea to run `$ sync` before removing the thumb drive, or preferably, to to  

## What about Bob?

Bob will perform the exact same steps as Alice did here, so repeating his steps won't be necessary in this article.