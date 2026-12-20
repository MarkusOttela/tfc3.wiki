# Adding and removing members from groups

`Read time: <5 minutes`


## Removing members

TFC's groups are not centrally managed by a group admin because the isolation prevents any group member from updating the member list on other group members' Transmitter Programs.

Instead, every group member must manage the group on their side. In our example, Bob removes David from his side of the group by
 1. Opening **Group Details** by clicking the group's name.
 2. Clicking David's name in the group member list to unselect him.
 3. Pressing the <kbd>Save</kbd> button.

![0_removing_member.png](images/10_groups/edit_members/0_removing_member.png)

As can be seen below,
* Everyone but David gets a message about Bob removing David from his side of the group.
* The group membership graph updates for everyone but David.
* Bob's messages to the group are not sent to David.
* Bob's Receiver Program still receives group messages from David, but it doesn't display them.

![1_removal_visibility.png](images/10_groups/edit_members/1_removal_visibility.png)

>[!Important]
>**Group member consensus and honor code**<br/>
>Because Bob can still see if Alice or Carol replies to David in the group chat, the conversation can get very confusing, very fast. TFC users must aim to resolve group dynamic conflicts as soon as possible. Members should agree on who should be in the group, and splitting into subgroups may be necessary.
>
>Bob's Relay Program intentionally reveals to Alice and Carol when he removes David, so that the other two can resolve with Bob whether they should all remove David.
>
>**Alice and Carol should be respectful and not ask Bob why he removed David in the same group chat**. Bob may have his reasons, and he might not want David to know.


Once everyone has removed David from the group, the graph updates to show fully connected three-user graph which signifies everyone is again receiving everyone's messages.

![2_everyone_removes_david.png](images/10_groups/edit_members/2_everyone_removes_david.png)

## Adding members

In our example, Alice invites David back to the group by adding him to her side of the group via the **Group Details** she opens by clicking the group's name.

![3_alice_adds_david_back.png](images/10_groups/edit_members/3_alice_adds_david_back.png)

Carol and Bob get a notification that Alice has added David.

![4_others_get_notification.png](images/10_groups/edit_members/4_others_get_notification.png)

Once Bob and Carol have re-added David from the **Group Details**, the graph updates, David's messages again appear on everyone's devices, and everyone is sending David a copy of each of their messages to the group.

![5_everyone_follow_alice.png](images/10_groups/edit_members/5_everyone_follow_alice.png)
