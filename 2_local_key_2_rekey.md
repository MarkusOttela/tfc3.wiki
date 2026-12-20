# Local Key rekeying

`Read time: <1 minute`

At any point you feel like it, you can create a new Local Key. This resets the hash ratchet and makes **future** commands undecryptable even with stolen Local Keys.

You can initiate a new Local Key Exchange by clicking the <kbd>New&nbsp;Local&nbsp;Key</kbd> button in Transmitter Program's <kbd>≡</kbd>-menu.

![9_new_local_key.jpg](images/2_local_key/9_new_local_key.jpg)

>[!Tip]
>You can also launch the local key exchange with command `/localkey`.

>[!Note]
>Setting up new Local Keys is not allowed while Traffic Masking is enabled.
