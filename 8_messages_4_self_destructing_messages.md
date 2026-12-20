# Self-destructing messages

`Read time: <2 minutes`

Self-destructing messages allow you to set a time at which the message is deleted.

>[!Important]
>This time is calculated as an offset from the time-zone-independent [Unix time](https://en.wikipedia.org/wiki/Unix_time) at the moment you send the message, **NOT** as an offset from when the message was received. This means an expired message might only flash on the screen.
>
>The delivered `delete on` time is again the Unix time, so it doesn't leak your time zone setting. You and your contacts **SHOULD** use accurate time-zone-specific system clocks to ensure the messages are deleted at the correct moment.

>[!Warning]
>This does not protect you from the contact, as they can opt out of the feature from the Contact Settings if they wish.
>
>This only protects you and your contact from third-party physical attackers, as messages don't pile up in your message logs.


## How to enable self-destructing messages

You can enable the self-destructing message timer from the Contact Settings, which opens when you click the contact's nickname in the conversation.

![0_timer_location.jpg](images/8_messages/4_self_destructing_messages/0_timer_location.jpg)

### The options

You can set the self-destruct timer to:
* 1, 5, 10, 15, or 30 minutes,
* 1, 2, 3, 6, or 12 hours,
* 1, 2, 3, 5, 7, 14, 30, 60, 90, 180, or 365 days.


## Viewing the timer

The self-destruct timer can be viewed by right-clicking the message.

![1_self_destruct_timer.jpg](images/8_messages/4_self_destructing_messages/1_self_destruct_timer.jpg)
