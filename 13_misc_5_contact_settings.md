# Contact Settings

Contact Settings allow you to control per-contact settings. You can open the settings panel by clicking the contact's name in the conversation.

![0_contact_settings.jpg](images/13_misc/5_contact_settings/0_contact_settings.jpg)

The options are self-explanatory, but we'll make some notes below.

### Nick

The maximum length is 254 characters.

### Change Address

This is used when a contact migrates you to a new profile.

### New Key Exchange

This provides post-compromise security and allows changing the key (exchange type) for existing contacts.

>[!Warning]
>Key exchanges in TFC's hardware-isolated configuration are tedious, and once started, a new key exchange cannot be interrupted.
>
>Do not start a new key exchange unless there's a reason to suspect the old keys have been compromised by an attacker. TFC's hardware-isolated configuration replaces recovering from key compromises with preventing them in the first place. The Qubes and Local Testing configurations do not offer nearly as good endpoint security, but key exchange is much easier.

### Self-destructing messages

Each message carries a separate timer set by the sender. The deletion time is calculated from the moment of creation, not the moment of reception.

### Export logs

>[!Caution]
>The message log is exported into a plaintext file on the Source and Destination Computers.
