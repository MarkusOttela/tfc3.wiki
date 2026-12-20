# Group Creation

`Read time: <3 minutes`


In the following scenario, four users (**Alice**, **Bob**, **Carol**, and **David**) who all have each other as contacts under a single profile they chose to call `ForBuddies`, join a group conversation created by **Alice**.

## 1. Alice opens group creation

Alice creates a new group by clicking <kbd>Create&nbsp;New&nbsp;Group</kbd> under the <kbd>+</kbd> menu.

![0_alice_opens_group_creation.png](images/10_groups/create_group/0_alice_opens_group_creation.png)


## 2. Alice sets up the group

Alice gives the group a name, in this case, `Buddies`. In TFC the group name is not shared between contacts.

She then selects the contacts she wants to invite to the group by clicking on them. Finally, she presses the <kbd>Create</kbd> button and authenticates if necessary.

![1_alice_sets_up_the_group.png](images/10_groups/create_group/1_alice_sets_up_the_group.png)


## 3. Group members receive group information

The Relay Program of each group member will show the group's members under the Groups tab.

![2_group_information_is_delivered_to_members.png](images/10_groups/create_group/2_group_information_is_delivered_to_members.png)


### How to read the graph

The graph is easy to read when you know what the symbols mean.

| Color        | Connection | Meaning                                      |
|--------------|------------|----------------------------------------------|
| Red          | **A — B**  | Neither has the other as a group member      |
| Orange       | **A → B**  | A has B as a group member but not vice versa |
| Accent color | **A ↔ B**  | Both have the other as a group member        |

The nodes contain the truncated TFC address of each member. Next to each member is an accent-colored <kbd>?</kbd> button.

Pressing that sends a command to the Receiver Program that identifies who that address belongs to:

![3_whois_command.png](images/10_groups/create_group/3_whois_command.png)


## 4. Invited members join the group

Each contact joins the group by clicking <kbd>Join&nbsp;Existing&nbsp;Group</kbd> under the <kbd>+</kbd> menu.

![4_members_join_group.png](images/10_groups/create_group/4_members_join_group.png)


## 5. Contacts set the name, Group ID, and members for their group

Bob, Carol, and David all
1. Give the group a name. They can call it anything they want and optionally agree on a collective name later.
2. Type the **Group ID** from the Relay Program's Groups tab. In this case, the **Group ID** is `2dwHPdtcvFWLq`.
3. Click on the members they're adding to the group.
4. Click the <kbd>Join</kbd> button.
5. Authenticate if necessary.

![5_contacts_setup_their_groups.png](images/10_groups/create_group/5_contacts_setup_their_groups.png)


## 6. Membership graphs and lists update themselves

Once everyone has joined the group, the graph displays only accent-colored two-way arrows.

![6_membership_graph_fills.png](images/10_groups/create_group/6_membership_graph_fills.png)

Clicking the <kbd>Show&nbsp;As&nbsp;List</kbd> button also allows viewing the relations as a set of collapsible items.
This can become easier to read if the group grows large over time.

![7_membership_list_fills.png](images/10_groups/create_group/7_membership_list_fills.png)

The group events appear both in the conversation and in the **Log** under the **Groups** tab of the Relay Program.

![8_group_messages.png](images/10_groups/create_group/8_group_messages.png)


## 7. Group conversation can begin

The group conversation looks very similar to normal conversations, with the exception that messages from other users have their nicknames above them.

![9_group_conversation.png](images/10_groups/create_group/9_group_conversation.png)
