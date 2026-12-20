# Profiles

`Read time: <5 minutes`


Profiles allow you to run multiple virtual TFC endpoints in parallel using same hardware. Each profile has its own TFC address you can give to select contact(s).

Using profiles provides unlinkability, and granular control over which of your contacts can see when you're online.

>[!Warning]
>The TFC address of each profile is a Tor Onion Address. Anyone who knows the address gains an irrevocable access to check when that profile is online, even if you block them on TFC. You must take this into account when choosing which profile to use with the contact.

There are three ways to use TFC profiles, each with their pros and cons:

## 1. Per-contact profiles

By default TFC prompts you to create a separate profile for each added contact.

**Pros**
* This provides the **strongest privacy** as it has **complete profile unlinkability**: This means none of your contacts 
  can prove to each other they're talking to you.  
* Controlling online status of the profile gives **granular control over to whom you appear online**.
* Bringing a profile offline or deleting it allows blocking a contact completely. 

**Cons**
* You can't have group conversations because TFC's group conversations require users to have all members of a group under a single profile.

```mermaid
flowchart LR
    Alice --> ForBob --> Bob
    Alice --> ForCharlie --> Charlie
    Alice --> ForDavid --> David
    Alice --> ForEric --> Eric
    Alice --> ForFlint --> Flint
```

## 2. Per peer-network profiles

You can also create a separate profile for each peer-network.

**Pros**
* You can have have **multiple online personas**: one for work, one for friends, one for activism etc.
* You can join **groups** (all group members must be contacts for that profile).
* You can **appear online/offline** to each peer network selectively.
* You can mix in option 1 approach and keep untrusted contacts in **per-contact profiles**.

**Cons**
* **Limited profile unlinkability:** If two or more people have your profile in their contact list, they know they're talking to the same person (you).
* You can't hide the profile's online status from its blocked contacts, without **migrating** its contacts to another profile and turning that profile off.

```mermaid
flowchart LR
    Alice --> ForBob --> Bob
    Alice --> ForCharlie --> Charlie
    Alice --> KC["Knitting Club"]
    KC --> Charlie
    KC --> David
    KC --> Eric
    Alice --> ForFlint --> Flint
```

## 3. Single profile for all contacts

Finally, there's the option to lump all contacts into e.g. the profile `Default`.

**Pros**
* This has the **least amount of hassle** wrt profiles.
* You can join **groups**.


**Cons**
* **No control over which contacts see when you're online**, even if you block or delete the contact. If you or someone publishes your TFC address online, anyone can monitor your TFC endpoint's online status. 
* **No profile unlinkability:** Contacts know they talk to same person from the identical TFC address.
* Getting rid of the profile will require you to migrate everyone to new profile(s) which can take a long time.

```mermaid
flowchart LR
    Alice --> Default
    Default --> Bob
    Default --> Charlie
    Default --> David
    Default --> Eric
    Default --> Flint
```


## Why default to option with no groups?

A core security design principle of TFC is that the users should be required opt-out of security features, unless there's significant impact from enabling them. E.g., **traffic masking** is not enabled by default, as enabling it for 
one conversation prevents sending messages to all other conversations. 

>[!Tip]
>TFC won't lock you into using per-contact profiles. You can freely add more contacts to any profile, and rename it for its new purpose, e.g. `Knitting Club`. Just know that who you add to the profile won't unlearn its TFC-address on request.
