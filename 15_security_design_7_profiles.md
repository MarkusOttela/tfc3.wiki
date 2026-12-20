# Profiles

`Read time: <5 minutes`


Profiles allow users to run multiple virtual TFC endpoints in parallel and present themselves online as different personas to different real-life groups without having to run multiple hardware endpoints. Each profile has its own TFC address. This gives the user flexibility and granular control over the visibility of Onion Service servers. There are three ways to use TFC profiles, each with its pros and cons:

## Per-contact profiles

By default, TFC prompts the user to create a separate profile for each added contact.

**+** This provides the **strongest privacy** through **profile unlinkability**: This means that if addresses are brought online at different times, none of the contacts can prove to each other that they're talking to the user.<br>
**+** Controlling the online status of the profile gives **granular control over to whom the user appears online**.<br>
**+** Deleting a profile associated with an individual contact allows blocking that contact completely.<br>
**−** The user cannot join group conversations because all group members must be contacts in the same profile.

```mermaid
flowchart LR
    Alice --> ForBob --> Bob
    Alice --> ForCharlie --> Charlie
    Alice --> ForDavid --> David
    Alice --> ForEric --> Eric
    Alice --> ForFlint --> Flint
```


## Per-peer-network profiles

The user can also create a separate profile for each peer network.

**+** Have **multiple online personas**, one for work, one for friends, one for activism, etc.<br>
**+** Join **groups** (all group members must be contacts in that profile).<br>
**+** **Appear online/offline** to each peer network selectively.<br>
**+** Mix in the per-contact approach and keep untrusted contacts in **per-contact profiles**.<br>
**−** **Limited profile unlinkability:** People in the same profile know whether they are talking to the same person.<br>
**−** The user can't hide their online status from blocked contacts in the profile without **migrating** the other contacts.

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

## Single profile for all contacts

Finally, there's the option to lump all contacts into, e.g., the profile `Default`.

**+** This has the **least amount of hassle** with regard to profiles.<br>
**+** The user can join **groups**.<br>
**−** **No control over who can see when the user is online**, even if they block or delete a contact.<br>
**−** **No profile unlinkability:** Contacts know they are talking to the same person from the identical TFC address.<br>
**−** Getting rid of the profile requires migrating everyone to new profile(s) at the same time.

```mermaid
flowchart LR
    Alice --> Default
    Default --> Bob
    Default --> Charlie
    Default --> David
    Default --> Eric
    Default --> Flint
```

## Why default to an option with no groups?

A core security design principle of TFC is that users should be required to opt out of security features unless there's a significant impact from enabling them. E.g., **traffic masking** (explained later) is not enabled by default, as enabling it for one conversation prevents sending messages to all other conversations. Per-contact profiles aren't a locked mechanism: users can freely add more contacts to a profile and rename the profile from `For Alice` to `Knitting Club` or whatever suits it best in the new context.


## Why the profile's online status leaks

Traditional E2EE messaging apps connect to a (de)centralized server maintained by the messaging app vendor. While these systems allow hiding online status from users' contacts even with single call-sign, the trade-off is that the vendor's server knows when the user is online. TFC aims to prevent the leakge to such centralized authorities, by using peer-to-peer architecture.

The peer-to-peer architecture is achieved with Onion Services. The leak to contacts results from how the Onion Services currently work: They are ultimately web-sites, even if unconventional. If a website is online, people who know its address can visit it.

In the future, Tor Project might implement what is known as `Stealth/hidden auth mode`, which would allow TFC users to revoke contacts' ability to connect to their Onion Service. You can follow Tor Project's [Onion Service implementations list](https://onionservices.torproject.org/dev/implementations/) about the feature's status.

For now, siloing contacts in TFC to individual profiles, and keeping the TFC addresses of said profiles as private as possibe, are the only ways to hide when the profile is online, and thus, when the user's endpoint is running.
