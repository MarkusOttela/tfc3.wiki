# Passthrough

`Read time: <3 minutes`

Where classify and declassify are about the import and export of data to/from the Networked Computer, passthrough is about sending data from the Source Computer to the Destination Computer through the Networked Computer.

The data is encrypted with the Local Key during delivery and Relay Program's log shows the data transmission as a `Passthrough file`.

>[!Tip]
>**Qubes users**: TFC adds nothing of value with respect to moving files from the Source VM into the Destination VM. Qubes already provides [integrated tools for moving files between VMs](https://doc.qubes-os.org/en/latest/user/how-to-guides/how-to-copy-and-move-files.html). You should use those instead as there is no metadata leak about the action on Networked VM. Also, you should use a separate offline VM for working with the files.
>
>This feature exists mainly to allow working on notes produced on the Source Computer also on the Destination Computer. Because in Qubes there's only a single OS, and the files can be open next to each other even if they're in different VMs, this feature is mostly useless for Qubes users.


## How to use

In this example, Alice moves the notes she wrote on Source Computer to be merged with documents she received to her Destination Computer.


### 1. Alice starts the export

Alice starts the passthrough by clicking <kbd>Passthrough</kbd> in the <kbd>≡</kbd> menu.

![0_alice_presses_passthrough.jpg](images/12_data_transport/2_passthrough/0_alice_presses_passthrough.jpg)

### 2. Alice authenticates the action

Alice enters her master password if necessary and clicks the <kbd>Authenticate</kbd> button.

![1_alice_authenticates_passthrough.jpg](images/12_data_transport/2_passthrough/1_alice_authenticates_passthrough.jpg)

### 3. Alice selects the file for passthrough

Alice uses the **Select file for Passthrough** file picker to select the file she wants to export and presses the <kbd>Open</kbd> button.

![2_alice_selects_file_for_passthrough.jpg](images/12_data_transport/2_passthrough/2_alice_selects_file_for_passthrough.jpg)

### 4. Alice confirms the action

Alice reads the passthrough confirmation dialogue and clicks the <kbd>Yes</kbd> button to confirm she wants to export the file.

![3_alice_confirms_selection.jpg](images/12_data_transport/2_passthrough/3_alice_confirms_selection.jpg)

### 5. Destination Computer displays the output directory

Once the file has been received, the Receiver Program opens the directory where the file was stored in the default file manager.

![4_receiver_program_displays_file_in_file_manager.jpg](images/12_data_transport/2_passthrough/4_receiver_program_displays_file_in_file_manager.jpg)

This completes the file passthrough.
