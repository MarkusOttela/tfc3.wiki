# PSK Exchange

`Read time: <5 minutes`


## Before exchange

### Consider tamper evident seals

Once you have the PSK transmission media, you may want to protect it from quick replacement and/or tampering. This can be done by e.g. enclosing it in a box or sealed letter. Next, you can use glitter nail polish to seal the lid of the box, or add it like an old wax seal. And before you ask, yes, this  [is a thing](https://www.independent.co.uk/tech/glitter-nail-polish-the-new-way-to-protect-your-data-9031509.html). The idea is, that it's **very** difficult to place every glitter particle in the same exact position before the solvent has fully evaporated. This is because moving any single glitter particle will cause viscous entrainment, i.e., the solvent will also move and that in turn moves nearby glitter particles.

Once the polish has fully cured, take a [macro photo](https://en.wikipedia.org/wiki/Macro_photography) of the seal. Store the password in a safe place, and **DO NOT** take it with you to the meeting. The photo is sent to the contact over some pre-existing end-to-end encrypted messaging app after the PSK has been exchanged.

Note that such seals are best-effort, and they do not guarantee that the exchange was safe. Usually the easiest way around the seal is to break and reconstruct some other route such an edge of a a plastic bag with no security seal. The best container is one that is rare and thus hard for an attacker to replace, and one where bypassing the seal would permanently damage the container.

This may sound like its' over-the-top, but all this is especially important if dead drops are used.


## Exchange the encrypted PSKs

There are three ways to deliver the printout or thumb drive, with different levels of trust:
  - **A face-to-face meeting** provides the most trust, provided meeting your contact is safe.
  - **A dead drop** provides less trust and may be monitored. Printouts can be placed inside a dead drop spike.
  - **A courier or mail delivery** provides the least trust and should be avoided. We do **NOT** recommend this option.


### Meeting OPSEC

>[!Warning]
> Again as was stated in [PSK overview](7_psk_1_overview.md#fetching-the-psk-can-be-dangerous), meeting the contact or visiting the dead drop can be dangerous. Never meet strangers. Read the warnings in the overview before arranging a meeting or visiting a dead drop.

During the face-to-face meeting, if you haven't already, you **SHOULD** 
  1. Verify public key fingerprints of a secondary end-to-end encrypted messaging app (we recommend Signal), and marking the fingerprint as verified.
  2. Agree on signals that you communicate after the meeting over the call to indicate how the return trip went. E.g.: `"If the PSK stayed safe during the way home I'll ask when your kid's birthday is. If I had issues I'll ask you that cake recipe."` This allows you to inform your contact even if you're under duress. 


### Dead drop OPSEC

Do **NOT** take your phone with you when you take your PSK to your dead drop:
* Cell towers can triangulate a 4G cellphone [down to 20 meters](https://pmc.ncbi.nlm.nih.gov/articles/PMC10181386/). 
* Cell towers can triangulate a 5G cellphone [down to less than 10 meters](https://www.nature.com/articles/s41598-023-42426-1). 
* If your phone is compromised, it can leak your GPS coordinates [with less than 5 meter error](https://archive.gps.gov/systems/gps/performance/accuracy/).

If your adversary tracks the location before the contact fetches it, they may have days or even weeks to devise a replacement.

Consider carefully if you should take your phone with you when you fetch contact's PSK from their dead drop. Phones contribute to your physical security, and it's unlikely by the time you're close enough your adversary has time to discover and swap the dead drop content. Also, you will probably need something for navigation. 


## After the meeting

First thing to do when you get back from the meeting, is to video call your contact over the secondary end-to-end encrypted app. Both will want to verify that neither of you had trouble during return trip from the meeting. 

To ensure the E2EE video call itself is secure, we recommend you read the related OPSEC advice under [public key fingerprint verification](6_public_key_1_fingerprints.md#checking-the-off-band-channel-against-deepfakes), and that you use the code words described above to signal how the return trip went.

If the call is safe and contact reports that all went well, use Signal to share the macro photo of the glitter nail polish seal(s), and and compare them to the package to verify the package wasn't tampered with. After that's done, you should exchange the PSK protecting passwords in the call and make sure they're typed correctly.
