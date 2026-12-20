# Endpoint wipe

`Read time: <2 minutes`


Wipe is an emergency command people in precarious positions can use to quickly wipe their TFC user data and to power down all three computers.

>[!Caution]
>The wipe permanently destroys your TFC user data.
>
>TFC will not uninstall itself. Thus, if the adversary is able to read the contents of the hard drive, they can infer that TFC has been installed. The use of full-disk encryption is highly recommended to block this.
>
>TFC can **not** reliably overwrite data that sits on an SSD. Using mechanical hard disk drives (HDDs) offers better overwriting guarantees at the expense of tiny side channel leak risk, less snappy system performance, and longer load times.
>
>As the command is extremely destructive, disabling the access control password must be carefully weighed against physical threats from those who would invoke the wipe out of malice or "humor".
>
>Wipe is best-effort, in that the Transmitter Program will not wait for you to confirm that the Networked Computer and Destination Computer received the command. Packet drops at the worst moment should be dealt with using FDE, the absence of an internal laptop battery, and pulling the power cord. Alternatively, hold down the power button or, if nothing else, just close the laptop lid to lock the screen.


# How to wipe the system

The wipe is initiated by clicking the <kbd>Wipe&nbsp;TFC&nbsp;Data</kbd> button in the <kbd>≡</kbd> menu and authenticating if necessary.

![0_wipe_location.jpg](images/13_misc/7_wipe/0_wipe_location.jpg)

After authentication, you need to confirm the wipe by pressing the <kbd>Wipe</kbd> button.

![1_wipe_confirmation.jpg](images/13_misc/7_wipe/1_wipe_confirmation.jpg)
