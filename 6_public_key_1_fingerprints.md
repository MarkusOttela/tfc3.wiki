# Public Key Fingerprints

`Read time: <15 minute`


## Man-in-the-Middle (MITM) attacks

TFC's public key is a cryptographic value that can be used to send **end-to-end encrypted** (E2EE) messages between you and your contact. E2EE means only you and your contacts have the private keys that allow decrypting the messages.

TFC's public keys are not secret, and knowing your public key doesn't help the attacker to break messages encrypted with your public key. However, while encrypting with a public key guarantees only the party with the private key can decrypt the message, a public key doesn't in any way prove who owns that private key.

TFC is unable to prevent sophisticated attackers from
  * Replacing TFC addresses you receive from contacts over less secure communication systems, so you might inadvertently add an attacker as a contact,
  * Replacing the public key inside the non-post-quantum Tor network to replace what's delivered, or
  * Hacking your Networked Computer to make your Relay Program display the attacker's public key.

If the attacker succeeds in tricking you into installing their public key, the end-to-end encryption will happen between **you and the attacker** instead of **you and the contact**. If the attacker also replaces your public key with their own and your contact starts using that, the attacker can now act as an intermediary and **read and freely edit** any messages you exchange with your contact.

This is called a **man-in-the-middle (MITM)** attack, and it is a fundamentally **unpreventable** attack for all end-to-end encrypted messaging systems, including TFC. But unpreventable does **NOT** mean the attack cannot be **detected**. This detection is done by comparing what are known as **public key fingerprints**.

TFC is in a particularly advantageous position wrt its ability to detect a MITM attack. This is because, typically, with standard E2EE apps like Signal, if the attacker steals the `private identity keys` and the `internal state of the double-ratchet mechanism`, they can conduct an undetectable MITM attack. TFC's private key exfiltration security prevents that and forces them to use their own keys.

>[!Note]
>(Yes, we know, X448 is a Diffie-Hellman key exchange algorithm, not public key encryption like RSA. The above explanation greatly simplifies key exchanges to get the point it's trying to communicate across.)

## What is a public key fingerprint?

A public key fingerprints are human-readable **checksums** you can read and **compare** with your contact over some other pathway that has nothing to do with TFC. 

The public key fingerprints can be viewed by clicking the colored number button <kbd>#</kbd> opposite the contact nick in the conversation. By default the value is 0.

![0_fingerprint_location.jpg](images/6_public_key/1_fingerprints/0_fingerprint_location.jpg)

This opens the public key fingerprint modal that shows two 75-digit decimal fingerprints. The popover also shows the trust slider that is discussed further below.

![1_fingerprint_modal.jpg](images/6_public_key/1_fingerprints/1_fingerprint_modal.jpg)

>[!Note]
> **Are you fingerprinting users?**<br/>
> No. It's not that kind of a fingerprint. But you'd be forgiven for being confused. In fact, Moxie Marlinspike [wrote in 2016](https://signal.org/blog/safety-number-updates/) about Signal's findings regarding the term:
>>"While “fingerprint” is a well established and well understood term in the world of cryptography, user studies have shown that it’s a metaphor which doesn’t carry well outside of that community. People tend to associate “fingerprints” with sensitive personal information;"
>
> Thus, it may be perhaps worth emphasizing that TFC's public key fingerprints have **nothing** to do with tracking users. In this context, the fingerprint means users can verify the entire public key with a much shorter value, just like a human fingerprint could be used to identify someone without describing their full appearance.

## Off-band channel quality

The fingerprints are (again) not secret, but it’s vital that when you and your contact compare them, the attacker cannot modify the value between when your contact says it and when you hear it. Such an external pathway that doesn't necessarily prevent the attacker from listening in but that prevents the attacker from modifying the content is called an **authenticated off-band channel**.

To keep the MITM attack undetectable, the attacker's goal is to also compromise the off-band channel and **change the fingerprints** to the values the users have with the MITM attacker. Thus, fingerprint verification to detect MITM is as much about the **fingerprint comparison** as it is about **the off-band channel's ability to help users detect tampering**. The best off-band channel is the one that is the hardest to tamper with in real time and where tampering is easiest to detect:
  - An **E2EE chat message** is easy for an attacker to replace.
  - An **E2EE voice call** is harder to fake when you recognize your contact’s voice and they respond naturally during the comparison and any small talk around it.
  - An **E2EE video call** is harder still because the attacker would need to produce a convincing real-time deepfake of your contact’s face, voice, timing, and behavior.
  - The best option is a **face-to-face meeting**: when you are physically together with someone you know well, replacing them with a convincing fake is not a realistic attack.

An unencrypted voice call can, in some instances, be more trustworthy than an unverified E2EE chat. However, in the age of AI deepfakes, voice (and even video) impersonation attacks are becoming easier and easier. An E2EE line, especially one that has been verified, can add a layer of complexity for the attacker.

### Checking the off-band channel against deepfakes

The first thing the users should look for is behavioral cues that signal the contact is being coerced and that they're not acting voluntarily. Previously agreed safe words can be used to signal this, provided the attacker isn't aware of them.

Next, the users should look for signs that the video and audio streams are deepfakes. Users should ask the contact to perform certain gestures at a moment's notice and observe the video feed for rendering artifacts:

  - Hold three fingers or some complex object in front of their face.
  - Rotate their head to extreme angles.
  - Show the daily local newspaper so that the text is visible, and discuss its content.
  - Raise their left or right hand and rotate some uncommon, oddly shaped, locally produced or handmade object in front of the camera.
  - Reveal a code word (only if the line is also end-to-end encrypted).

>[!Warning]
>Unwillingness to participate should not be tolerated. It's cheaper for the attacker to refuse than to attempt. Contacts going through the trouble of setting up TFC should not hesitate to do the fingerprint verification and do it properly when it's time.

>[!Note]
>For in-depth information, see [ENISA's document on remote identity proofing](https://www.enisa.europa.eu/sites/default/files/publications/ENISA%20Report%20-%20Remote%20Identity%20Proofing%20-%20Attacks%20%26%20Countermeasures.pdf).

>[!Note]
>These options were also touched on in the previous help article about adding a TFC address. You should aim to use an authenticated (and preferably end-to-end encrypted) communication tool or a face-to-face meeting to also exchange the **TFC addresses**.

## The Trust Slider

TFC provides a 12-step slider that allows you to remember not just that you have verified the fingerprints but also what method you used to verify them. The slider shows values from -1 to 10 with the following values:

      -1 = Possibly compromised
       0 = Trust-on-First-Use (TOFU; initial value before verification)
       1 = Unencrypted text
       2 = Unverified E2EE text
       3 = Unencrypted call
       4 = Unverified E2EE call
       5 = Unencrypted video call
       6 = Verified E2EE text
       7 = Unverified E2EE video call
       8 = Verified E2EE call
       9 = Verified E2EE video call
      10 = Face-to-face meeting

You should use the strongest authentication method that works for you and your contact and then set the slider value to match the method.

## Verifying the fingerprint

E.g., suppose Alice and Bob, who completed the key exchange in the previous articles, have advanced to this position. They have a pre-existing Signal E2EE conversation they've verified face-to-face earlier. Alice initiates a video call, and after utilizing the methods above to establish they're not under an impersonation attack, they read the fingerprint assigned to them to read. Once the fingerprints match, Alice and Bob move the slider to level `9` for an E2EE video call, press Save, and, if enabled, authenticate to save the verification level.

![2_storing_fingerprint.jpg](images/6_public_key/1_fingerprints/2_storing_fingerprint.jpg)

## The trust slider level should advance as the trust relationship grows

The trust slider value is visible constantly. During a conversation, you should keep an eye on the numeric trust level value and occasionally ask yourself: "Has this conversation become too sensitive for the current authentication level?" If yes, you should re-verify the fingerprint using a more reliable channel and continue the topic only once you have the verification at a matching level. Doing so has the added benefit of creating more fertile soil to deepen the relationship over time.

## Trusted keys do not equal a trustworthy contact

It goes without saying that verifying keys face-to-face with someone and setting the verification level to 10 does not make the contact any more trustworthy. Always consider how well you know them in real life, how trustworthy they are in general, and whether some information they're asking for is safe to share with them.

## Beware of contact-based MITM attacks!<br/>

>[!Caution]
>
>TFC's profiles make it easier than ever to control your online identities and online/offline status. But they also make it trivial for your contacts to spin multiple TFC addresses. If Bob were to ask Chuck to give him Alice's TFC address, Chuck could just<br/>
>1. Spin two additional profiles, one for Alice and one for Bob, and add those as his own contacts,
>2. Send his malicious TFC addresses to Bob as Alice's purported contact card, and
>3. Perform a man-in-the-middle (MITM) attack against the two.<br/>
>
>This is, in principle, no different from Bob asking Chuck for Alice's email or phone number and Chuck giving Bob an identifier he controls himself. Trusting such an identifier blindly just because Bob generally trusts Chuck is asking for trouble.<br/>
>
>The Relay Program will warn Bob about blindly trusting TFC addresses his contacts share with him, but the only way Alice and Bob can detect this is by verifying the public key fingerprints discussed in this article.