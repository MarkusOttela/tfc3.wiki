# Sharing Contacts

`Read time: <2 minutes`

Sharing a contact's TFC address with your other contacts can help them connect to each other.

>[!Warning]
>Giving your contact's TFC address to someone else allows that person to see when your contact's profile is online, and blocking that access requires a lot of work from your contact.
>
>**NEVER share your contact's address without their consent.**

>[!Important]
>**NEVER share TFC addresses with contacts as normal chat messages.**
>
>**ALWAYS** use TFC's built-in contact sharing functionality as demonstrated below. To understand why, read the section on [Address-based exfiltration](0_threat_model_3_attacks.md#address-based-key-exfiltration) attacks.


## How to share a contact

First, right-click the contact whose address you want to share in the Transmitter Program's contact list and click the <kbd>Share&nbsp;this&nbsp;contact&nbsp;to...</kbd> button.

![0_share_contact_location.png](images/5_contacts/2_share_contact/0_share_contact_location.png)

Next, select the contact or group you want to share the address with. You can use the search field to narrow down the list of contacts. When you're done, click the <kbd>Share</kbd> button.

![1_select_recipients.png](images/5_contacts/2_share_contact/1_select_recipients.png)


## When a contact shares someone's address with you

When your contact shares their contact's TFC address with you, you will see a card under the Contact Requests tab of your profile. The account itself is safe to type since the Relay Program does not have access to secrets. However, the Relay Program will give you the warning we repeat here, as the Relay Program is **NOT** to be trusted to give you trustworthy OPSEC advice:

>[!Caution]
>**WARNING:** This address may not belong to the person your contact claims it belongs to. It could even belong to the contact. Verify the fingerprints over an authenticated channel with the new contact to ensure the address belongs to the correct person.

>[!Tip]
>Just like with contact requests and manually added contacts, you can click the card to get real-time typing feedback when adding the account to the Receiver Program.

![2_new_contact.png](images/5_contacts/2_share_contact/2_new_contact.png)

### Pre-existing contact

If, on the other hand, the shared contact already exists under the profile, you will get a different card:

![3_existing_contact.png](images/5_contacts/2_share_contact/3_existing_contact.png)

You do not need to take any action. If needed, you can click the accent-colored <kbd>?</kbd> buttons to ask the Receiver Program to identify the nicks associated with the accounts.