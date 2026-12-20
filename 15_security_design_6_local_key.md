# Local Keys and Transmitter/Receiver sync

`Read time: <10 minutes`

Messaging applications have practically always consisted of two parts: the message input box and the conversation window. In TFC, the Transmitter Program is essentially the message input box (with visible input history and profile/contact management interfaces), and the Receiver Program is the conversation window.

To decrypt messages from Bob, the Receiver Program of Alice must have a copy of the symmetric message key used by the Transmitter Program of Bob. To make the conversation easy to follow on one screen, messages sent by Bob must also be displayed by his Receiver Program. This means Bob's Receiver Program must also have a copy of the message key. Again, as the Receiver Program is not trusted to generate keys for communication purposes, a way to deliver them from his Source Computer is needed. Furthermore, the Transmitter and Receiver Programs of each user need to share a synchronized state (e.g., settings and active conversation window). To maintain that, instead of entering commands into two computers every time, the Receiver Program should be managed via the Transmitter Program as much as possible through commands. But how should the commands and symmetric message keys be delivered from the Source Computer to the Destination Computer?

Removable media are slow, introduce a recurring cost, and risk data remanence that endangers forward secrecy. A separate direct data-diode-enforced channel from Source to Destination Computer is problematic as serial device-name (e.g., `/dev/ttyUSB0`) mapping is not persistent. Even with USB device serial number and dedicated interfaces, users could still misconfigure data diode wiring: Source Computer might therefore output sensitive data intended for Destination Computer to Networked Computer. In such a case, infected Networked and Destination Computers might fool the user into thinking data was correctly sent: Source Computer cannot tell to which device it is outputting data. Destination Computer, on the other hand, might accept destructive commands from the Networked Computer (that appear to come from the Source Computer over the trusted channel) and, for example, remove log files or, worse, PSKs that might have been exchanged during meetings that required expensive travel.

Commands and message keys need to be encrypted before delivery, and in such a case, users might as well route them via the Networked Computer: This simplifies the hardware layout considerably and reduces cost. The symmetric encryption key for this purpose is called the `local key`, and it needs to be delivered from Source Computer to Destination Computer somehow. The key should not be derived from a password because [users choose, on average, 40-bit passwords](https://www.microsoft.com/en-us/research/publication/a-large-scale-study-of-web-password-habits/) and brute-forcing such a key space would be trivial. Using public key cryptography is a bad idea, as the Destination Computer might have been compromised with a carefully crafted malicious packet it received from the Networked Computer. If the Receiver Program were to generate a key pair determined by the attacker, they could undetectably derive the shared key by combining the Receiver Program's known private key with the Transmitter Program's public key (as it transits through the Networked Computer). Delivering the key via removable media or a trusted serial interface has the same problems as in the cases described above regarding message key or command delivery.

The following image describes how the local key is delivered from the Source Computer to the Destination Computer.

![8_local_key.jpg](images/15_security_design/8_local_key.jpg)

1. The Transmitter Program generates three 256-bit symmetric keys: local key **K<sub>L</sub>**, local header key **K<sub>LH</sub>**, and local key protection key **K<sub>P</sub>**. It also generates a one-byte-long confirmation code **cc**.

2. The Transmitter Program encrypts the plaintext **K<sub>LH</sub> || K<sub>L</sub> || cc** using **K<sub>P</sub>** (**||** denotes concatenation).

3. The Transmitter Program outputs the ciphertext **CT** to the Destination Computer via the Networked Computer. The same local-key packet can also be delivered directly over a data-diode-enforced link that bypasses the Networked Computer.

4. The Transmitter Program displays **K<sub>P</sub>** on the Source Computer's screen. The format used is a base-10 representation with an integrated 4-byte checksum. The key is divided into three-digit chunks to help with typing.

5. The user enters **K<sub>P</sub>** into the Receiver Program using the Receiver Program's on-screen numpad that randomizes the pad after every input, or by using the Destination Computer's keyboard.

6. The Receiver Program decrypts **CT** using **K<sub>P</sub>**. If decryption is successful, the Receiver Program stores **K<sub>L</sub>** and **K<sub>LH</sub>**.

7. Receiver Program confirms key installation by revealing **cc** to the user.

8. The user types **cc** into Transmitter Program to verify that **K<sub>L</sub>** and **K<sub>LH</sub>** have been delivered to Receiver Program.<br>

   If **cc** is correct, Transmitter Program marks the Local Key as ready for use.

On first setup, Transmitter sends two encrypted commands. The first one dismisses the Local Key prompt and will be sent on every subsequent optional Local Key exchange. The second command installs the profile `Default` on Receiver Program. The user can then add the first contact.


## Protection against visual collection

To reduce the likelihood that the Local Key Protection Key is observed by a shoulder surfer or hidden camera, Transmitter and Receiver Programs allow the user to adjust the contrast of the visible Protection Key (and the numpad's buttons). The contrast can also offer basic protection against [TEMPEST](https://en.wikipedia.org/wiki/Tempest_(codename))-style attacks by making digits less distinct in the noisy reconstructed image.

After a contact has been added, a new local key exchange can be performed by selecting `New Local Key` from Transmitter Program's <kbd>☰</kbd> menu.

> [!Warning]
> If the EMSEC attacker's hardware is highly sophisticated, it may not be possible to prevent them from capturing
> * The encrypted **Local Key** from the data diode's USB cable, and
> * The **Protection Key** from the computer's display cable (laptop or not).
>
> See the Threat Model article on attacks against TFC for more information.


## Protection against HW HID loggers

While the Destination Computer's keyboard sits in the lowest waterfall security domain, it cannot be ruled out that the keyboard or its cable could leak the Protection Key as spurious emanations that are captured using a TEMPEST-style attack. Under targeted surveillance, the keyboard or its cable might also contain a [retro-reflector implant](https://en.wikipedia.org/wiki/ANT_catalog#/media/File:NSA_SURLYSPAWN.jpg) that leaks the keystrokes when it is illuminated by a nearby continuous-wave radar. The implant could also simply collect raw key presses and store them onboard.

TFC does what's possible to solve this problem by allowing the user to type the Protection Key using Receiver Program's built-in numpad that randomizes using `random.SystemRandom().shuffle()` after every Protection Key digit input. The randomization also evades mouse loggers and touchscreen loggers that might store cursor movement/jump instructions to reconstruct the typing pattern.

Adjusting the contrast slider also affects the numpad's digits to make visual collection and TEMPEST-style collection of the display harder.

>[!Warning]
>The keypad button presses are intentionally not animated, but jagged motions of the cursor can still reveal when the user has pressed LMB. If the signal-to-noise ratio of the attacker's display signal collection equipment is high enough, these measures won't be enough to thwart the targeted surveillance. These protection measures are opportunistic and mediocre at best.


## Bypassing Networked Computer

> [!Warning]
> This is an advanced technique, as manipulating individual pins might cause short circuits and damage the data diode hardware. The user **MUST**
> * Know what they're doing,
> * Disconnect the data diode from all three computers before changing its circuitry in both methods, and
> * Triple-check all connections before re-plugging the data diode hardware.

It's also possible to deliver the Local Key by routing the packet directly from Source Computer to Destination Computer. This prevents an infected Networker from ever learning the ciphertext, which further improves the Local Key setup security.

![9_local_key_nc_bypass.jpg](images/15_security_design/9_local_key_nc_bypass.jpg)

This can be done with two different methods, depending on whether the USB-to-TTL adapter's pins that connect to the data diode circuit board can be individually manipulated.

### Adapter juggling method

This method uses the optocoupler between Networked Computer and Destination Computer to deliver the Local Key. It is best used if the pins **can't be individually manipulated**.

In the adapter juggling method, the user
1. Removes the Networked Computer's USB-to-TTL adapter from the data diode.
2. Moves the Source Computer's USB-to-TTL adapter to the place of the adapter removed in step 1.
3. Installs the Local Key.
4. Reverses the steps.

### Tx-Rx bridging method

This method uses both optocouplers to deliver the Local Key. It is best used if the pins **can be individually manipulated**.

In the Tx-Rx bridging method, the user
1. Disconnects the Networked Computer's USB-to-TTL adapter's **Tx** and **Rx** wires from the data diode, leaving the **VCC** and **GND** wires connected to power the optocoupler.
2. Bridges the data diode's Tx and Rx pins.
3. Installs the Local Key.
4. Reverses the steps.

The How to Use articles have step-by-step guides to do this.
