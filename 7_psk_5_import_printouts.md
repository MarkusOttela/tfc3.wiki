## Importing PSKs from a printout

`Read time: <5 minutes`

## 1. Alice reads the PSK import instructions

Alice should first thoroughly read these instructions, which (if you're reading the GitHub Wiki) are also displayed to her by her Transmitter Program.

After that she, Alice presses the <kbd>Start&nbsp;Contact&nbsp;PSK&nbsp;Import</kbd> button in the conversation with Bob. If necessary, she then authenticates with her master password.

![5_alice_reads_import_instructions.png](images/7_psk/printouts/5_alice_reads_import_instructions.png)



## 3. Alice types the PSK printout

Next, Alice types the PSK printout into the Receiver Program's fields using the Destination Computer's keyboard.

![7_alice_types_the_printout.png](images/7_psk/printouts/7_alice_types_the_psk_printout.png)


## 4. Alice types the PSK password

Next, Alice types the PSK-protecting password she received from Bob after they got back from the key exchange meeting.
Alice then presses the <kbd>Import</kbd> button.

![8_alice_types_the_psk_password.png](images/7_psk/printouts/8_alice_types_the_psk_password.png)


## 5. Alice types the key import confirmation code

Next, Alice types the confirmation code from her Receiver Program into her Transmitter Program. This step isn't about sending data from the Transmitter Program to the Receiver Program, but about the Transmitter Program confirming that Alice has indeed imported the PSK for Bob. The packet that is being resent is the packet that opens the PSK import form.

![9_alice_types_the_key_import_confirmation_code.png](images/7_psk/printouts/9_alice_types_the_key_import_confirmation_code.png)

>[!Tip]
>If the PSK import command isn't received by the Receiver Program due to a packet drop, wait until the auto-resend timer reaches 00:00. The packet is then automatically resent to the Receiver Program.


## 6. Transmitter Program reminds Alice to destroy the PSK printout

Once Alice has read the reminder, she can close the reminder by pressing the <kbd>Close</kbd> button.

![10_transmitter_shows_destroy_psk_reminder.png](images/7_psk/printouts/10_transmitter_shows_destroy_psk_reminder.png)


## 7. Alice sets the PSK exchange trust level

Similar to public keys, PSKs also have a key trust level with three adjustment levels:

      -1 = Possibly compromised
       3 = Dead drop
      10 = Face-to-face meeting

Since Alice met Bob face-to-face, she sets the slider to 10, presses the <kbd>Save</kbd> button, and authenticates if necessary.

![11_alice_sets_psk_trust_level.png](images/7_psk/printouts/11_alice_sets_psk_trust_level.png)


## 8. Alice destroys the key material

Finally, Alice destroys the key material (the printout and the password if she wrote it down). To do that, she has two options:

1. **Blender:** Alice pulps the key material in a blender with an adequate amount of water until it's a "white liquid". After that, she strains the produced pulp through a sieve or coffee filter to prevent clogging sewage pipes.
2. **Burning:** Alice throws the key material into a fireplace and later, once the ashes have cooled, she inspects them for unburned pieces of paper.

Once the printout has been verifiably destroyed, the key exchange is complete.
