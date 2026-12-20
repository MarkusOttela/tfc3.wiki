# Delete message

`Read time: 2 minutes`


TFC allows you to remotely delete sent messages from your own and your contacts' Receiver Programs.

>[!Warning]
>This does not protect you from the contact, as they can opt out of the feature from the Contact Settings if they wish.
>
>This only protects you and your contact from third-party physical attackers, as the particularly sensitive message is removed from the message logs. Because this is the intended purpose, no placeholder message such as "This message was removed" is retained.
>
>If your contact is sending harmful messages and deleting them moments later, you can (again) disable the remote deletion feature for them from the Contact Settings.

You can delete a message in TFC by right-clicking it in the Transmitter Program's list of sent messages and clicking the <kbd>Delete&nbsp;Message</kbd> button.

![0_context_menu.png](images/8_messages/3_delete_message/0_context_menu.png)

This sends the contact another message that requests the deletion of the original message.

![1_deletion.png](images/8_messages/3_delete_message/1_deletion.png)

>[!Warning]
>This feature is best-effort and offered as is. There is no guarantee that the packet that requests deletion will not be dropped between the recipient's Networked Computer and Destination Computer, resulting in the message never being deleted. As the Transmitter Program will also need to delete the message, no button that re-requests the deletion can be retained.
>
>The only way to make packet drops unlikely is to [improve the data diode reliability](15_security_design_14_data_diode_reliability.md).
>
>If your data diode has poor reliability, strongly consider not enabling message logging until the hardware issue is mitigated.
