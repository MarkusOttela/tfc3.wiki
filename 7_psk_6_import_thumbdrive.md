# Importing the Pre-Shared Keys

`Read time: 10 minutes`

## Thumb drive PSK import OPSEC

As was said earlier, the PSK exchange involves three USB thumb drives. Of these, the two relevant to PSK import are:

| Thumb drive name   | Purchased by | Used for                                                   |
|--------------------|--------------|------------------------------------------------------------|
| Unsafe thumb drive | Contact      | Delivery of contact's PSK to user (but **NOT** PSK import) |
| Import thumb drive | User         | Hardware-implant-free PSK import device                    |


### Protect the Source Computer

The PSK will be imported to Destination Computer, not Source Computer. Below we will discuss the serious risks associated with plugging the import step thumb drives into the wrong computer (Source Computer).

The data diode only protects the Source Computer from attacks that originate from the Networked Computer. It does **NOT** protect the Source Computer in any other way. If you plug the **unsafe thumb drive** you received from your contact into your Source Computer, any malware on that thumb drive can spread to your Source Computer and infect it.

The malware could then lie dormant for days, weeks, or months and one day send your encryption keys to your Networked Computer (assumed compromised) through the data diode link.
<span style="color: red; font-size: 13px; font-weight: bold;">This will DESTROY your endpoint security!</span>

This is why full attention and extreme care are needed for this step:

- It's not that it's difficult to plug in a thumb drive.
- It's that **it's very difficult to NEVER make a mistake in which computer you plug it into**.
- Do **NOT** underestimate this. **Even as the project author, I've failed here**.

To prevent this, you should **keep all unused USB ports of the Source Computer covered with tape**. Remove the tape **ONLY** when you're creating a PSK. This ensures you only plug in USB devices with conscious intent after a bit of effort to remove the tape, as opposed to just plugging something in when you're distracted or spaced out.

>[!Important]
>If you make the mistake of plugging your contact's PSK thumb drive into the Source Computer:
>1. **IMMEDIATELY** unplug the data diode USB cable from the Source Computer.
>2. Power all three computers down.
>3. Wipe the Source and Networked Computers' disks and start over.
>
>If you can't take the risk that a copy of the malware survives the wipe (some nation-state-authored malware gets copied to, e.g., an [HDD controller's firmware](https://www.kaspersky.com/blog/equation-hdd-malware/7623/) or [UEFI SPI flash](https://www.welivesecurity.com/2018/09/27/lojax-first-uefi-rootkit-found-wild-courtesy-sednit-group/)), you may need to buy a new Source Computer and, assuming the infection hasn't spread beyond the Networked Computer, a new Networked Computer too!


### **Copy the key before import**
The **unsafe thumb drive** you received from your contact might contain malware, a hidden cellular transmitter, or a USB-killer feature that destroys the computer it's connected to.

* **NEVER** plug the **unsafe** thumb drive directly into the Destination Computer.
* **ALWAYS** use an inexpensive intermediary computer to move the PSK file to the **import thumb drive first**.

Copying the PSK file to a second thumb drive only removes the covert transmitter / USB-killer risk. It does **NOT** remove the risk that malware jumps from the contact's thumb drive to the second. **NEVER** execute any files on the thumb drive.

### **Destroy the thumb drives after use**
Always assume the PSK transmission media received from your contact steals sensitive data from the Destination Computer. Never give the media back to the contact. **It is the responsibility of the contact to know they cannot have their device back**. As the Receiver Program's warning instructs, destroy the transmission media to ensure no data escapes the Destination Computer.

The Receiver Program attempts to overwrite the PSK file on the removable device with the program `shred` after the keys have been imported. However, flash drives use what's called [wear leveling](https://en.wikipedia.org/wiki/Wear_leveling), which means that when `shred` tells the drive to overwrite the data, those overwrite instructions are interpreted as instructions to write data to the disk. To wear the flash memory evenly, the thumb drive's controller finds a less-used place where it writes the overwriting data. This means an adversary can very probably recover the PSK from the drive despite overwriting.

The only way to be sure this cannot happen is to physically destroy the memory chips on the circuit board inside the thumb drives. Smashing an aluminum case with a hammer a couple of times won't help. Instead, you should always remove the circuit board from the thumb drive's casing and destroy the chips themselves with a drill, angle grinder, or hammer, [The Guardian style](https://media.ccc.de/v/camp2015-6799-how_to_destroy_a_laptop_with_top_secrets#t=1627).

### Closing OPSEC notes

Because of the massive risk and possible added cost, it's a **VERY** good idea to slow down here and reserve enough time (15-20 minutes) to do this step methodically.


## 1. Alice preps her endpoint for PSK import

To prepare for importing Bob's PSK file, Alice
  1. Ensures all unused USB ports of her Source Computer are covered with tape.
  2. Marks the **unsafe thumb drive** she received from Bob as "unsafe" with a permanent marker.
  3. Unseals the **import thumb drive** from its packaging and writes "import" on it with the permanent marker.


## 2. Alice copies the PSK to the import thumb drive

Alice launches the [Tails](https://tails.net/) operating system from yet another thumb drive on her dedicated **Key Copy Computer** that she bought from a random yard sale and from which she removed the hard drive and all exfiltration channels, just like she did with her Destination Computer.

She then copies the PSK file from the **unsafe thumb drive** (orange in the image below) to her **import thumb drive** (green in the image below).

![6_psk_key_copy.png](images/7_psk/thumb%20drives/6_psk_key_copy.png)

>[!Tip]
>To ensure the data gets copied, make sure to remove the USB drive safely with the file manager's **eject drive** button.
>
>Alternatively, you can run the command `sync` in the terminal and wait for it to complete. The command [ensures data is written from cache to the drive itself](https://www.geeksforgeeks.org/linux-unix/sync-command-in-linux-with-examples/).

Next, Alice puts the **unsafe thumb drive** away so she can't accidentally connect the wrong drive to her Destination Computer.


## 3. Alice begins the PSK import

Next, Alice inserts her **import thumb drive** into the Destination Computer and presses the <kbd>Start&nbsp;Contact&nbsp;PSK&nbsp;Import</kbd> button in Bob's chat in her Transmitter Program.

![7_alice_clicks_start_contact_psk_import.png](images/7_psk/thumb%20drives/7_alice_clicks_start_contact_psk_import.png)

This opens the **Select Contact's PSK File** dialogue in her Receiver Program.


## 4. Alice selects the PSK file

Alice navigates to the PSK file in the **Select Contact's PSK File** dialogue and presses the <kbd>Open</kbd> button.

![8_alice_selects_psk_file_on_destination_computer.png](images/7_psk/thumb%20drives/8_alice_selects_psk_file_on_destination_computer.png)


## 5. Alice enters the PSK protection password

Alice then enters the PSK password she received from Bob into the Password input popover displayed by her Receiver Program and presses the <kbd>OK</kbd> button.

![9_alice_enters_psk_password.png](images/7_psk/thumb%20drives/9_alice_enters_psk_password.png)

If the password was correctly entered, the Receiver Program displays the confirmation code to Alice.


## 6. Alice types the confirmation code into her Transmitter Program

Alice types the confirmation code displayed by the Receiver Program into her Transmitter Program. This lets the Transmitter Program know she has successfully imported Bob's keys.

![10_alice_types_psk_import_confirmation_code.png](images/7_psk/thumb%20drives/10_alice_types_psk_import_confirmation_code.png)


## 7. Transmitter Program reminds Alice to destroy the PSK thumb drive

Once Alice has read the reminder, she can close the reminder by pressing the <kbd>Close</kbd> button.

![11_alice_closes_psk_destroy_reminder.png](images/7_psk/thumb%20drives/11_alice_closes_psk_destroy_reminder.png)


## 8. Alice sets the PSK exchange trust level

Similar to public keys, PSKs also have a key trust level with three adjustment levels:

      -1 = Possibly compromised
       3 = Dead drop
      10 = Face-to-face meeting

Since Alice met Bob face-to-face, she sets the slider to 10, presses the <kbd>Save</kbd> button, and authenticates if necessary.

![12_alice_sets_psk_trust_level.png](images/7_psk/thumb%20drives/12_alice_sets_psk_trust_level.png)


## 9. Alice destroys the PSK thumb drives and the passwords

Finally, Alice puts on safety goggles and hearing protection and destroys **BOTH** thumb drives by
  1. Breaking the plastic casing of the thumb drive with a hammer against her basement concrete floor.
  2. Putting the circuit board into an oven bag to contain fragments.
  3. Smashing the thumb drive's chips with the hammer until the chips are completely fragmented.

Alice must also destroy any written copies of the passwords she
  1. Chose or generated to protect the PSK she gave to Bob.
  2. Received from Bob.

To destroy the papers containing the passwords, she has two options:

1. **Blender:** Alice pulps the key material in a blender with an adequate amount of water until it's a "white liquid". After that, she strains the produced pulp through a sieve or coffee filter to prevent clogging sewage pipes.
2. **Burning:** Alice throws the key material into a fireplace and later, once the ashes have cooled, she inspects them for unburned pieces of paper.

Once the thumb drives and the passwords have been verifiably destroyed, the key exchange is complete.
