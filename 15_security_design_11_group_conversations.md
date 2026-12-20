# End-to-end encrypted group conversations

`Read time: <5 minutes`


## Group chat design

### The group window
In TFC, a group conversation is nothing but an agreement between multiple users to
* Make their Transmitter Programs multicast messages and files to each member of the group and to
* Create a new window on their Receiver Programs, into which the members are allowed to redirect their private messages.

The redirection is requested by prepending a group message header and the group's 4-byte ID to the packet. Window creation, management, and selection also happen automatically with encrypted commands whenever the user edits the members of the group or selects the group.

### Per-member delivery

When the user selects a group, all message and file packets sent to each member of that group are encrypted with the message key that would be used to encrypt private messages to that member. Regardless of how many packets a message had to be split into, it will be delivered to one group member at a time. The design means some members will receive the message sooner than others. However, having the ability to send the message successfully to as many users as possible takes priority over keeping the conversation synchronized. For example, if the serial interface were to disconnect from the optocoupler for a moment, multiple group members would lose the ability to decrypt a long message, as one or more assembly packets would be dropped for each of them.

Enabling traffic masking changes this behavior. With traffic masking, there's basically an infinite stream of data that gets sent to the members. In this situation, the Transmitter Program will loop over recipients, sending a single packet per recipient.


### Membership graph

TFC automatically updates the group's membership graph and list information on the Relay Programs of all members when the user joins the group, edits the members on their side of the group, or exits the group. Removed members, by design, never get a notification about being removed.


## Security and moderation

### A member leaving a group can still read messages

Suppose there's a group with Alice, Bob, Chuck, and David as members.

If Chuck exits the group, his TFC system will notify the other group members about him exiting the group. Normally, exiting the group means the user who exited has deleted the group window. BUT! Chuck exiting the group does nothing about the fact that the Transmitter Programs of Alice, Bob, and David still send copies of the group messages to Chuck, encrypted with the same keys that their DMs with Chuck would use. If Chuck makes a simple modification to his Receiver Program, he can still view all messages to the group. To prevent this, all three remaining group members must remove Chuck from the group after he has exited.

### There is no kicking of members

There can be no admin to kick members from groups because no TFC user can send an automated message to other group members' Transmitter Programs, as the programs are behind data diodes.

### There is no message moderation

While it could be possible to make, e.g., the group creator able to send message deletion commands that delete messages sent by other users, those messages should be identified by some value that gets sent to contacts. This unfortunately opens up an attack vector for [message-based exfiltration](0_threat_model_3_attacks.md#message-based-exfiltration).

### Moderation is personal

The only way to moderate TFC is for each user to remove annoying group members from their side of the group. If everyone removes the annoyance from the group, it's as good as if an admin had done that.

If Alice removes David from her side of the group,
* Alice won't see David's messages to that group.
* David won't see Alice's messages to that group.
* Other members can still message Alice, and Alice can message them.
* Alice can see other members' replies to David.


### Adding members should be done in co-operation to prevent fragmentation

If users add members to the group without accord, the conversation will become difficult to follow when users can't see replies from other group members.

TFC is not a mass-market messenger. It can handle even large-ish group conversations, but the key exchanges of the hardware-isolated configuration take so long that it becomes very impractical for a new member to perform 50 key exchanges to be able to talk to the group members.

Groups are intended for high-security communication links between
* Small groups of close peers,
* A handful of journalists and their sources,
* Small groups of people in leadership positions,
* Separated offices, and
* Activist/dissident groups who keep in touch.

For inconveniently large groups, our advice is to look into other metadata-resistant messaging systems such as [Cwtch](https://docs.cwtch.im/), [Briar](https://briarproject.org/), and [Quiet](https://tryquiet.org/).
