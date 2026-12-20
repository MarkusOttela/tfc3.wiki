# Local Key Setup

`Read time: <15 minutes`


## What is the Local Key?

The entire TFC endpoint is mainly controlled with commands from the Transmitter Program:
* The Relay Program is assumed to be compromised, so encrypted commands don't help.
* The Receiver Program is part of the TCB, so the commands to it must be encrypted.

Commands sent to the Receiver include actions that are issued either by 
  * the user:       `Change the contact's nick to 'Bob'`, or
  * the system:  `Install these encryption keys for the contact`.

The encryption key that protects these commands is called the Local Key. 

The Local Key is set up as follows:
1. The Transmitter Program generates the Local Key and encrypts it with the Local Key Protection Key.
2. The Transmitter Program sends the ciphertext to the Receiver Program through the Relay Program.
3. The user reads the Protection Key from the Transmitter Program and enters it into the Receiver Program.
4. The Receiver Program decrypts the ciphertext back into the Local Key and installs it.


## OPSEC During Setup

The Protection Key prevents attackers from accessing the Local Key. This is because
  - an attacker on the Networked Computer that sees the ciphertext never sees the Protection Key, and
  - a shoulder surfer or a hidden camera that sees the Protection Key never sees the ciphertext.


> [!CAUTION]
> An attacker who has hacked the Networked Computer can steal the encrypted **Local Key**. 
> During this step, the Transmitter and Receiver Programs will display the Local Key's **Protection Key**.
> If the attacker also obtains the **Protection Key** with, e.g., a hidden camera, **they can access the Local Key, which DESTROYS your endpoint security!** 
>
> This is because the Local Key is the root of trust for the TFC endpoint. An attacker with the Local Key can decrypt `message key` installation commands, and `message keys` transitively allow the attacker to decrypt messages. 

Because
   * TFC's hybrid public keys take a very long time to type (around 20 minutes per contact),
   * TFC's PSKs require travel that consumes money and even more time, and
   * a compromised Local Key compromises the installation of all those hybrid keys and PSKs,

it is a **very good** idea to exercise extreme care and to take all the necessary time and precautions to get this 
critical initial setup step right the first time. That way, you don't have to go through the trouble again.
1. Ensure you are alone and in a safe environment.
2. Keep your phone in another room.
3. Ensure there are no mics or cameras to see or hear Source/Destination displays and keyboards.
4. Cover yourself and the Source/Destination Computers with a [blanket](https://security.stackexchange.com/a/82374) during Protection Key input.

> [!IMPORTANT]
> You can also later replace the old Local Key with a new one if you suspect the initial setup wasn't safe. Just know that **the past key exchanges with contacts aren't safe unless the Local Key that was then active was also safe**. 

## Exchanging the Local Key


### 1. The initial screen

When the Local Key Setup opens, the Transmitter Program will display the setup window.

![0_transmitter_program_initial_screen.jpg](images/2_local_key/0_transmitter_program_initial_screen.jpg)


### 2. Set up the Transmitter Program's Protection Key contrast

To keep the visible Protection Key safe from hidden cameras, move the accent-colored slider enough to make the zeroes used as placeholder values as dim as possible but still readable. When you're done, press the <kbd>Send&nbsp;Local&nbsp;Key</kbd> button. This will send the encrypted **Local Key** to the Receiver Program.

![1_contrast_and_send_local_key_btn.jpg](images/2_local_key/1_contrast_and_send_local_key_btn.jpg)


### 3. Receiver Program's initial screen

Once the Receiver Program receives the encrypted **Local Key**, it will display the **Local Key Setup** screen, and the Transmitter Program will display the **Protection Key** for the **Local Key**. This key is **SECRET**.

> [!Tip]
> If you reached this point and realized you were not alone, you can still ask the person to leave the room and press the <kbd>New&nbsp;Local&nbsp;Key</kbd> button to send a new key. This ensures that person won't have seen the displayed **Protection Key**.

>[!Tip]
> If the Local Key isn't received by the Receiver Program due to packet loss, wait until the auto-resend timer reaches 00:00. The packet is then automatically resent to the Receiver Program.

![2_receiver_program_initial_screen.jpg](images/2_local_key/2_receiver_program_initial_screen.jpg)


### 4. Adjust the Receiver Program's contrast

As with the Transmitter Program's slider, you should adjust the Receiver Program's Protection contrast slider to as low a value as possible while still being able to read the messages. This makes it much harder for hidden cameras to gain access to the screen. Changing the contrast will also affect the digits of the **Secure Numpad** on the left.

![3_receiver_program_contrast.jpg](images/2_local_key/3_receiver_program_contrast.jpg)


### 5. Enter the Protection Key into the Receiver

Read the Protection Key from the Transmitter Program's screen and enter it into the Receiver Program's input fields. When you type the first character, the placeholder numbers disappear (as in the screenshot below).

You **should** use the **Secure Numpad** and mouse to type the letters. This protects you from hardware keyloggers and cameras aimed at your keyboard. Since the numpad randomizes after every entered letter, it also protects against mouse-loggers. It also provides opportunistic [TEMPEST](https://en.wikipedia.org/wiki/Tempest_(codename))-style protection where the keyboard's cables would leak the Protection Key as electrical signals. If keyloggers and emissions are not part of your threat model, you can use the Destination Computer's keyboard instead. 

![4_typing_clears_placeholders.jpg](images/2_local_key/4_typing_clears_placeholders.jpg)


### 6. Typing aids

Typing the Protection Key can be difficult. TFC aids you by splitting the key into three-digit chunks to make remembering them easier. Each chunk has a guide letter/number above the box. The Protection Key also carries an integrated checksum, and you will receive a warning if the final key contains typos (image below). All future key typing efforts will have real-time feedback to detect typos, so bear with this one.

> [!Tip]
> The best strategy for Protection Key input is the rule "**Slow is accurate; accurate is fast.**"<br>Double-checking each box after typing is less painful than rewriting everything from the middle because you missed a box.

> [!Tip]
> When typing, TFC treats the boxes as a continuous string. Pressing backspace in an empty box will move the caret to the previous box and delete the last character from there.

> [!Tip]
> The **Qubes configuration** and **Local Testing configuration** of TFC allow you to copy the **Protection Key** from the Transmitter Program. For Qubes, you will need to press the <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> combination to copy the **Protection Key** from the Source VM into the inter-VM clipboard. The dom0 notification should state that it copied 87 bytes of data to the clipboard. You can then press <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>V</kbd> to paste the **Protection Key** into the Destination VM and then paste it into the Receiver Program with  <kbd>Ctrl</kbd>+<kbd>V</kbd>. 

![5_invalid_protection_key_raises_checksum_error.jpg](images/2_local_key/5_invalid_protection_key_raises_checksum_error.jpg)


### 7. Correctly typed key

Once the key has been typed correctly, the Receiver Program will immediately hide the sensitive Protection Key. It will notify you about the key having been entered correctly, and it will give you the **confirmation code** (in this case, **a2**).

![6_correctly_typed_protection_key.jpg](images/2_local_key/6_correctly_typed_protection_key.jpg)


### 8. Confirmation code input

The **confirmation code** is entered into the Transmitter Program's input box (highlighted with the accent color). When you click the Transmitter Program's **confirmation code** input box, the Transmitter Program will also immediately hide the **Protection Key** from the screen.

> [!Tip]
> If you accidentally press the **confirmation code** input box too early and hide the Protection Key, you can bring it back into view by moving the slider back to the desired low-contrast value.

![7_confirmation_code_input.jpg](images/2_local_key/7_confirmation_code_input.jpg)

### 9. Completed Local Key exchange

Once you've typed the confirmation code, the Transmitter Program will notify you about that with the message "Confirmation Code OK", and shortly afterward, it will:
* close the **Local Key Setup** on the Transmitter Program, and
* send an encrypted command to the Receiver Program that does the same.


![8_confirmation_code_ok.jpg](images/2_local_key/8_confirmation_code_ok.jpg)

> [!Tip]
> The Receiver Program will dismiss the **Local Key Setup** window on any subsequent command, so don't worry if it stays there due to packet loss.


> [!Tip]
> If you're setting up TFC for the first time, you should immediately navigate to the Transmitter Program's settings and disable actions you use frequently and that you do not need to lock down with the master password. TFC aims to maximize its security by default, but chances are you do not need to lock down every action if you lock the operating system, exit TFC, or power the systems down every time you've finished your task with TFC.


## Advanced: bypassing the Networker

> [!Warning]
> This is for advanced users. As there is a risk of damaging the hardware, take your time and triple-check all connections before reconnecting the devices to the computers.

It's possible to also deliver the Local Key by routing the packet directly from the Source Computer to the Destination Computer. This prevents an infected Networker from ever learning the ciphertext, which further improves the Local Key Setup security.

### Adapter types

TFC's data diode is intended to be used with `USB-to-TTL serial cables`. For brevity, these will be referred to below simply as `adapters`. At one end of the adapter is a bulky USB connector body that houses the [UART chip](https://ftdichip.com/products/ft232rl/). At the other end of the cable is either
* a bundle of 1-pin DuPont connectors (in which case we'll call it a `loose-pin adapter`), or
* a single-row 6-pin DuPont connector (in which case we'll call it a `fixed-pin adapter`).

![usb_to_ttl_serial_cable_types.jpg](images/shared/usb_to_ttl_serial_cable_types.jpg)
 <sup>[Left image by Simon Monk](https://learn.adafruit.com/assets/3118), licensed under [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/).</sup>

Whether the adapter is loose-pin or fixed-pin determines which of the methods below can be used.

### Adapter juggling method (safer)

>[!Note]
> Requires more effort but works with both loose-pin and fixed-pin adapters.

In the steps below:
* **(Dis)connect the adapter USB** means (un)plug the adapter to/from the computer to power it on or off.
* **(Dis)connect the adapter pins** means (un)plug the adapter to/from the data diode to change which optocoupler it connects to.

Perform the adapter juggling in the following **exact** order:

1. Physically label the adapters and their possible USB cables as, e.g., **SRC**, **NET**, and **DST**. 
2. Disconnect the Source and Networker adapters' USB connectors.
3. Disconnect the Source and Networker adapter pins. 
4. Place the Source adapter's pins in place of the Networker adapter pins on the data diode.
5. Reconnect the Source adapter's USB connector.
6. Perform the Local Key Setup.
7. Disconnect the Source adapter's USB connector.
8. Connect the Source and Networker adapters to their original places.
9. Reconnect the Source and Networker adapters' USB connectors.

![networker_bypass_juggling.jpg](images/shared/networker_bypass_juggling.jpg)

### Tx-Rx bridging method 

>[!Caution]
>In this case the **Local Key ciphertext** bits (that we want to keep confidential) are controlling whether the upper optocoupler's LED blinks. Since the power for that LED comes from the Networked Computer's VCC, this method can in theory leak the **Local Key ciphertext** to the Networked Computer!
>
>Exploiting this side channel would require precise power consumption telemetry which as far as we know consumer motherboards do not collect, let alon expose to the host operating system. Still, if you want to be absolutely sure, use the adapter juggling method described above instead. Thus, this method should **ONLY** be used under more relaxed threat models.

>[!Note]
> Easier, but the Networked Computer must use a loose-pin adapter.


1. Disconnect the Networker adapter's **Tx** and **Rx** pins, leaving **VCC** and **GND** pins connected.
2. **Bridge** the **data diode's** Networker-side **Tx** and **Rx** pins using a [header jumper](https://upload.wikimedia.org/wikipedia/commons/4/43/Assorted_Electronic_Jumpers.jpg) or cable.
3. Perform the Local Key Setup.
4. Remove the **header jumper** added in step 2.
5. Reconnect the Networker adapter's **Tx** and **Rx** pins.

![networker_bypass_bridge.jpg](images/shared/networker_bypass_bridge.jpg)
