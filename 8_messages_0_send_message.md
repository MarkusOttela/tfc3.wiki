# Send message

`Read time: <5 minutes`


Sending a message in TFC is not that different from sending a message in other messaging applications. The only unusual feature is the conversation log in the Transmitter Program, which only shows outgoing messages.

## Message input box

Typing a long message into the small input box isn't ideal.

![0_narrow_input_box.png](images/8_messages/0_send_message/0_narrow_input_box.png)

For longer messages, you can drag the message box taller by the accent-colored grip...

![1_drag_handle.jpg](images/8_messages/0_send_message/1_drag_handle.jpg)

...until the message input box jumps out of its groove.

![2_wide_input_box.png](images/8_messages/0_send_message/2_wide_input_box.png)


## Received messages

The received messages will appear in the conversation window of the Receiver Program. If a different conversation is active, the Receiver Program will display a notification about the incoming message.

![2_received_message.png](images/8_messages/0_send_message/2_received_message.png)

>[!Tip]
>You can control the notification duration from the Transmitter Program's settings, and you can disable notifications for specific contacts from the Contact Settings.


## Whisper messages

Whisper messages are messages that automatically request the contact not to log that particular message.

>[!Warning]
>This does not protect you from the contact, as they can opt out of the feature from Contact Settings if they wish.
>
>This only protects you and your contact from third party physical attackers, when the particularly sensitive message doesn't end up in your message logs.

To send a whisper message, you can either press <kbd>Alt</kbd>+<kbd>Enter</kbd> or right-click the send button...

![3_whisper_menu_button.png](images/8_messages/0_send_message/3_whisper_menu_button.png)

...and click the <kbd>Whisper</kbd> button.

![4_whisper_message.png](images/8_messages/0_send_message/4_whisper_message.png)

The whisper messages have a dashed line around them.


## Message scheduling

TFC allows you to schedule messages.

>[!Warning]
>The not-yet-sent scheduled messages are stored in a database on Source Computer. The database is encrypted like all other databases, but there are two security considerations:
>
>1. The database size cannot be padded, so it leaks information about the amount of scheduled information to a physical attacker.
>2. The scheduled messages lack forward secrecy: if the endpoint is seized and the password is coerced from the user or broken, the physical attacker can read all not-yet-sent messages.

To schedule a message, write it normally in the message input box and then right-click the <kbd>Send</kbd> button and click the <kbd>Schedule</kbd> button.

![5_schedule_button.png](images/8_messages/0_send_message/5_schedule_button.png)

This opens a popover that allows you to select the date and time for the active OS time zone. Once you've set the date and time, click the <kbd>Schedule</kbd> button.

![6_schedule_datetime.png](images/8_messages/0_send_message/6_schedule_datetime.png)

If there are scheduled messages for a conversation, the Transmitter Program will display a button with a clock icon in the message input bar.

![7_schedule_timer_button.png](images/8_messages/0_send_message/7_schedule_timer_button.png)

Clicking the button will display the view with scheduled messages. Right-clicking a scheduled message shows the context menu from which you can either send the message immediately, reschedule it, or delete it.

![8_scheduled_messages_view.png](images/8_messages/0_send_message/8_scheduled_messages_view.png)

Rescheduling the message will show the date and time picker again.

![9_reschedule.png](images/8_messages/0_send_message/9_reschedule.png)

Once the timer expires, the message is sent automatically. If there are no more scheduled messages, the clock icon will disappear.

![10_sent_scheduled_message.png](images/8_messages/0_send_message/10_sent_scheduled_message.png)
