# Classify

`Read time: <3 minutes`


Classify is a feature that allows you to copy data from the Networked Computer to the Destination Computer.

The intended use case is to allow you to move data you've obtained from other sources into an exfiltration-safe environment. It can also be used to import drivers or necessary software to process received files on the Destination Computer.

>[!Caution]
>TFC prevents the Relay Program from sending files to the Destination Computer freely, and the data diode can protect the data from being exfiltrated in the future. But neither of those prevents you from uploading infected files or malware that causes data loss or data exfiltration over an unaddressed covert channel.
>
>If you upload software, **ALWAYS** verify the signature (or hash if a signature isn't available) before running the program.

>[!Warning]
>Note that the Relay Program will **NOT** overwrite the data after upload. This is because you may have other uses for the data, and you just want to prevent losing access to it.
>
>Since SSDs use [wear leveling](https://en.wikipedia.org/wiki/Wear_leveling) to improve device health, it may still be possible to exfiltrate the file from the Networked Computer. To prevent this, store the downloaded document on a [Hard Disk Drive](https://en.wikipedia.org/wiki/Hard_disk_drive). That way, you can securely delete the file using, e.g., the command<br>
>`$ shred -n 3 -z -u /path/to/file.ext`.

>[!Tip]
>**Qubes users**: TFC adds nothing of value with respect to moving files from the Networked VM into the Destination VM. Qubes already provides [integrated tools for moving files between VMs](https://doc.qubes-os.org/en/latest/user/how-to-guides/how-to-copy-and-move-files.html). You should use those instead, as they're much faster, and you can automatically redirect the potentially malicious file into a separate, dedicated offline VM. You can even open the file in yet another, disposable VM. There is no need to store the data on the Destination VM.


## How to use

In this example, Alice imports a file (a cargo manifest) to her Destination Computer.

## 1. Alice starts the import

Alice starts the import by clicking <kbd>Classify</kbd> in the <kbd>≡</kbd> menu and authenticating if necessary.

![0_alice_presses_classify.jpg](images/12_data_transport/0_classify/0_alice_presses_classify.jpg)

## 2. Alice selects the file in the Relay Program

Alice's Relay Program opens a file selection window. She navigates to the desired directory, clicks on the file, and then presses the <kbd>Open</kbd> button.

![1_alice_selects_the_file_on_networker.jpg](images/12_data_transport/0_classify/1_alice_selects_the_file_on_networker.jpg)

## 3. Alice confirms the selection

The Relay Program prompts Alice to confirm the file she wants to upload to the Destination Computer. Alice presses the <kbd>Yes</kbd> button.

![2_relay_asks_for_confirmation.jpg](images/12_data_transport/0_classify/2_relay_asks_for_confirmation.jpg)


## 4. Destination Computer opens the file directory

Once the file has been uploaded to the Destination Computer, the Receiver Program opens the directory in the default file manager.

![3_destination_computer_displays_the_file_dir.jpg](images/12_data_transport/0_classify/3_destination_computer_displays_the_file_dir.jpg)

This completes the file import.
