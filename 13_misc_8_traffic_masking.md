# Traffic Masking

`Read time: <2 minutes`

Traffic masking is an optional metadata privacy feature that hides
  * When you talk to a contact,
  * How many messages you send them, and
  * What type of data you are sending them (message or file).

>[!Warning]
>Enabling traffic masking disables certain commands, as well as sending messages to other groups and contacts. This is to prevent you from accidentally revealing that you're using your TFC endpoint to an attacker who has compromised your Networked Computer.

## How to enable traffic masking

To enable traffic masking, click the square-wave icon in the conversation.

![0_traffic_masking_button.png](images/13_misc/8_traffic_masking/0_traffic_masking_button.png)

Next, click the <kbd>Enable</kbd> button.

![1_enable_dialog.png](images/13_misc/8_traffic_masking/1_enable_dialog.png)

## Traffic masking message queueing

As traffic masking causes constant traffic, to avoid overloading the Tor network (or running up your internet bill), TFC slows down message output to roughly one message every 3 seconds.

>[!Caution]
>It is possible to change the delay values from the Transmitter Settings, but chances are **you will stand out from every other TFC user**, which can make your traffic much easier to correlate end to end.

Because of the slowdown, the Transmitter Program won't send messages to the contact immediately. While the message is waiting, a white **X** appears next to the message. Clicking it will cancel the queued message.

![2_queued_message.png](images/13_misc/8_traffic_masking/2_queued_message.png)

When the message has been sent from the Source Computer, the **X** button disappears.

![3_sent_message.png](images/13_misc/8_traffic_masking/3_sent_message.png)

## File transfer

Sending a file during traffic masking splits the file into small chunks sent in place of messages and noise packets. File transmission this way is **very** slow. To prevent you from wasting hours or days, Transmitter Program gives you an estimate of file delivery time. Note that as the inter-packet delay of traffic masking is randomized, the delivery estimate may not be accurate.

![4_file_preview.png](images/13_misc/8_traffic_masking/4_file_preview.png)
