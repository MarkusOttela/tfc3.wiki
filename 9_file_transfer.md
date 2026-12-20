# File transfer

`Read time: <2 minutes`


TFC allows sending files from the Source Computer to the Destination Computers of contacts.

>[!Caution]
>If you're using a hardware-isolated system, **NEVER** move files from the Networked Computer to the Source Computer for transfer. **Doing so can DESTROY YOUR ENDPOINT SECURITY!** Use TFC in the Qubes or Local Testing configuration instead, as the file is already exposed to the attacker on the Networked Computer.

>[!Warning]
>The file transfer feature of TFC's hardware-isolated configuration is intended only to deliver data that is moved in from a trusted device, such as
> * An [image scanner](https://en.wikipedia.org/wiki/Image_scanner),
> * A digital camera, or
> * A pre-existing trusted filesystem / air-gapped LAN in the Source Computer's waterfall security domain.

## How to send a file

In our example, Bob wants to send a file to Alice.

To send a file, Bob first informs Alice that he wants to send her a file. Unless Alice enables file reception from Bob, her Receiver Program will reject the file:

![1_disabled_file_reception_warning.jpg](images/9_file_transfer/1_disabled_file_reception_warning.jpg)

Alice enables file reception for Bob from the **Contact Settings** view that opens when she clicks Bob's name in the conversation. Once she's toggled File reception on, she presses the <kbd>Save</kbd> button.

![2_file_reception_toggle.jpg](images/9_file_transfer/2_file_reception_toggle.jpg)

Once Alice has confirmed to Bob that she's enabled file reception, Bob clicks the attachment button <kbd>🔗</kbd> in the message input row.

![0_file_send_button.jpg](images/9_file_transfer/0_file_send_button.jpg)
<sup>The image is from Alice's endpoint, but Bob presses the exact same button to send the file.</sup>

The received file appears in Alice's Receiver Program. She can double-click the filename to open the directory the file is in.

![3_completed_file_transfer.jpg](images/9_file_transfer/3_completed_file_transfer.jpg)


>[!Tip]
>In TFC's Qubes-isolated configuration, you can right-click the file in the Receiver Program and click the <kbd>Open in disposable VM</kbd> button. This helps protect your Destination VM.
