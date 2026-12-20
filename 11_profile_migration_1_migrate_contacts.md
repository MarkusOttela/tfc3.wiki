# Profile Migration

`Read time: <10 minutes`

Profile migration means moving contacts from one profile to another.

## What is it for?

In TFC, users exchange messages via TFC addresses that are, in reality, Tor v3 Onion Service addresses. Anyone who knows your TFC address can check with e.g. Tor Browser if your TFC profile is online by typing the TFC address and the TLD `.onion` into the address bar.

This includes
  * Any TFC contact you might have blocked or deleted, or
  * Anyone else who has obtained your TFC address somehow, e.g. if it was accidentally revealed while streaming.

**Any third party who knows your TFC address will gain irrevocable access to check if your profile is online**. This is unfortunate, but it is also how Tor Onion Services currently work. This applies to other Tor-based messengers such as Cwtch, Briar, and Ricochet Refresh as well.

Unlike the other Tor-based messengers, TFC's encryption keys are arduous to exchange. Migration retains TFC's end-to-end encryption keys and only changes the TFC address of your profile your contacts use to connect to you.

For now, the only way to regain privacy of your online status is to **migrate** contacts into a new TFC profile and to not disclose the new TFC address to people you do not wish to see your online status.

## Migration OPSEC

>[!Warning]
>**Address migration won't always restore the privacy of your online status**<br/>
>If you are a member of a group with the contact you want to hide your online status from, other group members will automatically reveal your new TFC address to them. This happens because their Relay Program isn't able to distinguish between
>  1. A situation where you are having a dispute with someone, and
>  2. A situation where your new TFC address just hasn't yet been added to the group by the contact you want to block.
>
>The only way to prevent contacts from leaking your TFC address to the blocked contact is to ask everyone to remove either you or that contact from all groups you and that contact belong to.
>
>Alternatively, you can just try to keep the endpoint, and thus the profile, **online all the time**. This hides information about when you come and go. If you decide to go this route, it's vital to use full-disk encryption (FDE) and to lock both TFC and the operating system user account when you're away from the keyboard.

>[!Important]
>Migrating is safe on the side of the migrating person. However, the contacts who update your TFC address to match your new profile may have concerns about the authenticity of the migration request. For all they know, the migration request could also come from an attacker on their Networked Computer who lies to them about you having migrated.
>
>The easiest way to prove it's still you is to continue the previous discussion and to **NOT INITIATE A NEW KEY EXCHANGE AFTER MIGRATION**. By continuing the chat with the old keys, you're proving that it's still you and not an account hijack attempt.
>
>TFC doesn't require you to exchange new keys after migration. If you want to refresh your encryption keys, make sure not to time the key exchange right after the migration, and agree on the new key exchange with your contact beforehand.

## Contact migration

Suppose Bob messes up and reveals the address of his profile for Alice while livestreaming. He needs to migrate Alice to a new profile.

## 1. Bob notifies Alice

While not strictly necessary, it's a good idea not to rely solely on the automated message that will follow later. Bob lets Alice know in his own words.

![0_bob_notifies_alice.png](images/11_profile_migration/change_address/0_bob_notifies_alice.png)

## 2. Bob begins migration

Bob right-clicks the profile, in this case `ForAlice`, and clicks the <kbd>Migrate&nbsp;Profile</kbd> button.

![1_bob_begins_migration.png](images/11_profile_migration/migration/1_bob_begins_migration.png)

## 3. Bob selects the contacts he wants to migrate to a new profile

In the **Select Contacts to Migrate** screen, Bob selects the addresses of the contacts he wants to migrate, presses the <kbd>OK</kbd> button, and authenticates if necessary.

![2_bob_selects_contacts.png](images/11_profile_migration/migration/2_bob_selects_contacts.png)

## 4. Bob selects the new profile

In this case, Bob wants to keep Alice in a separate profile. Bob creates a new profile, `ForAlice2`, and presses the <kbd>OK</kbd> button. If necessary, he authenticates to create the profile.

![4_bob_types_new_profile_name.png](images/11_profile_migration/migration/4_bob_types_new_profile_name.png)

Alice then receives Bob's migration request and [updates Bob's TFC address](11_profile_migration_2_change_address.md).

## 5. Bob completes the migration

Once Alice has updated Bob's TFC address to match his new profile, Bob receives a **migration response** from Alice in his Relay Program. The response will appear under a temporary tab called **Migration Responses**, under his **OLD** profile. The **migration response** only displays a card showing Bob a confirmation code.

Bob then presses the **Complete Migration** button in his Transmitter Program and authenticates if necessary.

![5_bob_receives_migration_response.png](images/11_profile_migration/migration/5_bob_receives_migration_response.png)

## 6. Bob types the first confirmation code into the Transmitter Program

To ensure Bob doesn't migrate Alice to the new profile too soon, his Transmitter Program expects Bob to type the confirmation code from the received migration response.

![6_bob_types_first_confirmation_code.png](images/11_profile_migration/migration/6_bob_types_first_confirmation_code.png)

>[!Note]
>TFC uses three-character confirmation codes for migration requests to ensure very large migrations don't run out of unique per-contact codes.

## 7. Bob types the second confirmation code into the Transmitter Program

Next, Bob's Transmitter Program will update the TFC profile associated with Alice in the Transmitter and Receiver Programs. To ensure the update command makes it across, the Receiver Program also displays a confirmation code that Bob types into his Transmitter Program.

![7_bob_types_second_confirmation_ode.png](images/11_profile_migration/migration/7_bob_types_second_confirmation_ode.png)

## 8. Bob deletes the old profile

Once Alice has been migrated, Bob completes the migration for the rest of the contacts to different profiles or [deletes them](5_contacts_4_remove_contact.md). Once the profile is empty, Bob right-clicks the profile, clicks the <kbd>Delete&nbsp;Profile</kbd> button, and authenticates if necessary.

![8_bob_deletes_the_old_profile.png](images/11_profile_migration/migration/8_bob_deletes_the_old_profile.png)

>[!Note]
>Whether this is strictly necessary depends on whether Bob is getting rid of the profile or just wants to move Alice to some other profile, e.g. for group conversations or to just reduce the number of profiles. Since, in this case, the TFC address for the profile had leaked, he deletes it to plug the leak.

## 9. Bob renames the new profile

Finally, since the `ForAlice2` name is not pretty, Bob right-clicks the new profile and clicks the <kbd>Profile&nbsp;Settings</kbd> button. Then, in the Profile Settings dialogue, he updates the profile name to `ForAlice` and presses the <kbd>Save</kbd> button.

![9_bob_renames_the_new_profile.png](images/11_profile_migration/migration/9_bob_renames_the_new_profile.png)

This completes the migration.