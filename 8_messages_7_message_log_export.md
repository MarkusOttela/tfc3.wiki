# Message log export

`Read time: <2 minutes`


Exporting logs means writing them to the Source and Destination Computers' disks in plaintext (without encryption). This allows retaining logs even after removing a contact or uninstalling TFC.

>[!Caution]
>If you export the conversations for backup purposes, **ALWAYS** use [Full Disk Encryption](https://en.wikipedia.org/wiki/Disk_encryption) to prevent physical attackers from being able to access conversations.
>
>Exporting plaintext data to an SSD without full-disk encryption requires [full-drive sanitization](https://www.usenix.org/conference/fast11/reliably-erasing-data-flash-based-solid-state-drives) to remove the data. Also, in rare cases, a [sector containing sensitive data might be retired so that the SSD controller won't let you read from or write to that sector anymore, but a forensics team can still recover the data from there](https://www.cyber.gc.ca/en/guidance/it-media-sanitization-itsp40006).

>[!Caution]
>**GDPR compliance and export OPSEC**<br/>
>To allow companies to remain GDPR-compliant ([Article 20 - Right to data portability](https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng#art_20)), TFC allows exporting log files in plaintext to make it possible to hand them over. Exported data should be printed from the Source/Destination Computer and converted back into a file using OCR. This makes exfiltration of key data from the Destination Computer easier to spot.


## How to export logs

To export message logs for a conversation, you can either type the command `/export` into the message input window or click the <kbd>Export&nbsp;Logs</kbd> button in the Contact Settings.

![0_export_button_location.png](images/8_messages/7_message_log_export/0_export_button_location.png)

The Transmitter Program will ask you to either authenticate or, if authentication is disabled, to confirm the action.

![1_export_confirmation_prompt.png](images/8_messages/7_message_log_export/1_export_confirmation_prompt.png)

The Transmitter Program will then send an `export log file` command to the Receiver Program, and both programs will export the log file and open the export directory in the OS's file manager.

![2_exported_logs.png](images/8_messages/7_message_log_export/2_exported_logs.png)
