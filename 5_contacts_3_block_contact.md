## Blocking Contacts

`Read time: < 6 minutes`

Blocking a contact means they cannot send messages to you and that you cannot send messages to them.

>[!Warning]
>TFC is an Onion Service based messaging system, which means **fully** blocking a contact is not as straightforward as simply pressing block. Read on.

## Block that reveals blocking to the contact

This is a basic form of blocking that just prevents the contact from talking to you until they're unblocked.

In our example, Bob becomes a nuisance and Alice wants to block them. To block Bob, Alice
1. Clicks the profile `ForBob` under Conversations,
2. Right-clicks the conversation titled `Bob`, and
3. Clicks the <kbd>Block&nbsp;Contact</kbd> button.

![0_block_from_context_menu.png](images/5_contacts/3_block_contact/0_block_from_context_menu.png)

Alternatively, the contact can be blocked from the **Contact Details**:

1. Click the contact's name in the conversation's header.
2. Enable the Block contact toggle so it says `Contact is blocked`
3. Click the <kbd>Save</kbd> button.

![1_block_from_contact_settings.png](images/5_contacts/3_block_contact/1_block_from_contact_settings.png)

When your contact is blocked, then can not message you, and you can not message them:

![2_blocked_contact.png](images/5_contacts/3_block_contact/2_blocked_contact.png)

>[!Note]
>TFC does not wait for the contact to receive your pending messages or files before applying the block. It will remove any data you've queued for them immediately.
>
>However, because your Relay Program fetches messages your contacts have addressed to you, any messages they've created for you will get delivered to you once you unblock them, provided they do not block or remove you in between.

>[!Warning]
>**Blocking contacts this way reveals that you've blocked them.**
>
>This happens because when you block someone, you (again) stop fetching messages from them. But your contact can still use, e.g., Tor Browser to check if you're online by connecting to your profile:
>![3_tor_browser_reveals_server_is_online.png](images/5_contacts/3_block_contact/3_tor_browser_reveals_server_is_online.png)
>
>If the contact notices their messages to you aren't being fetched but their Tor Browser can connect to your TFC profile and retrieve the hex-string from the "front page", it reveals you've blocked them. Next, we'll show how to fix this.


## Block that doesn't reveal blocking to the contact

Suppose Alice wants to block Bob in a way where he can't distinguish between Alice blocking him, Alice not having her endpoint powered on, and Alice no longer using TFC.

Unless Bob shares groups with Alice, all Alice needs to do is take the profile `ForBob` offline. To do that, she first right-clicks the profile and then clicks the <kbd>Take&nbsp;Profile&nbsp;Offline</kbd> button.

![4_take_profile_offline.png](images/5_contacts/3_block_contact/4_take_profile_offline.png)

To make the setting permanent, she needs to open **Profile Settings** by right-clicking the profile and clicking the <kbd>Profile&nbsp;Settings</kbd> button. In the Profile Settings, she then
1. Turns off the `Bring Onion Service online upon login` setting,
2. Disables all `Enabled` toggles to ensure scheduling rules don't bring the Onion Service online automatically, and
3. Presses the <kbd>Save</kbd> button.

![5_turn_off_scheduling.png](images/5_contacts/3_block_contact/5_turn_off_scheduling.png)

With the profile `ForBob` now offline, Bob can no longer connect to Alice's profile with Tor Browser to check if Alice is using TFC because the server Bob used is no longer online:

![6_tor_browser_shows_service_offline.png](images/5_contacts/3_block_contact/6_tor_browser_shows_service_offline.png)

>[!Warning]
>If Bob is a member of other profiles Alice is part of, Alice will need to turn those profiles off as well. As there is no practical reason to have a second per-contact profile for Bob (unless Alice and Bob have had per-topic chats), it is likely that if Bob exists on other profiles, those profiles are used for an identity shared with multiple users and often groups. If Alice also had Bob in the profile `Knitting Club`, Alice must [migrate](11_profile_migration_1_migrate_contacts.md) all her contacts into a new Bob-free profile and then also bring the profile for the knitting club offline. Note that `Knitting Club` being offline doesn't affect other users, as it's just a name Alice gave one of her identities.
>
>**Groups complicate matters even further!**<br/>
>If Alice and Bob are part of the same group, migration isn't enough. E.g., the Relay Programs of Charlie and David (who are also part of the group chat) will leak to group member Bob the address of the new profile Alice migrates them to. This is because the Relay Programs of Charlie and David don't know about the beef between Alice and Bob, and Alice's new profile will appear to them as a new contact in the group that Bob hasn't added yet. Revealing who each member has in the group is a necessary trade-off to make group chats usable.
>
>Thus, undetectable blocking and hiding online status require Alice to exit the group and to ask other group members to remove her from their side too. Once that's done, the group won't leak to Bob the TFC address of profiles that Alice creates after group exit.
>
>There's nothing we as developers can do to make this easier right now. This is how trustless peer-to-peer group chats work. In the future, the Tor Project [might add](https://onionservices.torproject.org/dev/implementations) a feature called `Stealth/hidden auth mode`, which will allow controlling who can connect to a profile's Onion Service server.