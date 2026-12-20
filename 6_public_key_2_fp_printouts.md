# Fingerprint verification face-to-face

`Read time: <10 minute`


> [!NOTE]
> This is an optional method that allows you to maximize the public key exchange verification level after [Public Key Exchange](6_public_key_0_exchange.md).

>[!Caution]
>**NEVER** bring your Source Computer to the face-to-face meeting. Doing so exposes it to unnecessary risks, from misplacement to unauthorized access and thus infection and (possible later) key exfiltration while you're not looking. Use the printouts discussed in this article instead. Or, at the very least, write them down carefully by hand.
>
>The Transmitter Program intentionally won't let you advance to the fingerprint verification screen unless the Networked Computer is present and the Relay Program is receiving the startup confirmation code. This is to deter you from using the Source Computer.

## The scenario

Alice and Bob agree to meet over a coffee and decide it to be a good opportunity to maximize TFC's fingerprint verification level. While the two could, in principle, just write down the values using a pen, there's a faster way, as both happen to own a laser printer.

## Exporting fingerprints with the Source Computer's printer

Bob, who has used TFC for a longer time, has already made an investment and bought a USB printer that's dedicated to the Source Computer. Bob only has to open the fingerprints popover and press the <kbd>Print</kbd> button.

![0_bob_presses_print_fp.png](images/6_public_key/2_fingerprints_f2f/0_bob_presses_print_fp.png)

This opens the fingerprints as a PDF using the default PDF reader of Bob's Source Computer. Bob can then print it directly on paper and trust it as such.

![1_bobs_fingerprint_pdf.png](images/6_public_key/2_fingerprints_f2f/1_bobs_fingerprint_pdf.png)

## Using the Networked Computer's printer

Alice, who only just set up TFC, has an office printer that's connected to her Networked Computer.

> [!CAUTION]
>As connecting anything from a lower security domain to the Source Computer violates TFC's endpoint security model, Alice can't plug the printer into her Source Computer. She can still print the fingerprints by exporting them to the Networked Computer.

Alice also opens the fingerprint popover by pressing the green <kbd>9</kbd> button in the conversation. She then 

1. Presses the <kbd>Export&nbsp;To&nbsp;Relay</kbd> button, which sends the fingerprints to the Relay Program, to a new temporary tab called **Fingerprints**.
2. Alice opens the **Fingerprints** tab, and 
3. Presses the <kbd>Print</kbd> button in the **Exported fingerprint pair** card.

![2_alice_exports_fingerprint.png](images/6_public_key/2_fingerprints_f2f/2_alice_exports_fingerprint.png)


> [!Important]
>The printout is similar to what Bob had, except the Transmitter Program has omitted the truncated TFC addresses of Alice and Bob. This prevents an attacker on the Networker from knowing who is so important that Alice wants to maximize the fingerprint verification level with them.
>
>Naturally, since Alice only has one contact (Bob) at this point, it's trivial for an attacker to determine with whom she's checking the fingerprints at this point.

![3_alices_fingerprint_pdf.png](images/6_public_key/2_fingerprints_f2f/3_alices_fingerprint_pdf.png)

## Verifying exported fingerprint printout

Once Alice has printed the fingerprints, she tries to close the **Public Key Verification** popover, but her Transmitter Program reminds her to compare the printout content with the authoritative values displayed by the Transmitter Program. Alice realizes she hasn't done that, so she presses the <kbd>I&nbsp;forgot</kbd> button.

![4_alices_fingerprint_check_reminder.png](images/6_public_key/2_fingerprints_f2f/4_alices_fingerprint_check_reminder.png)

Alice then compares the printout against the values on the Transmitter Program.

![5_alice_checks_printout.jpg](images/6_public_key/2_fingerprints_f2f/5_alice_checks_printout.jpg)

Once she's verified the fingerprint printout is correct, she presses the <kbd>Close</kbd> button again, and this time, in the nagger, she presses the <kbd>Already&nbsp;done!</kbd> button. This closes the fingerprints.

## Prepping the printouts

Alice then writes the truncated TFC addresses of Bob and her profile for Bob onto the printout. Both Alice and Bob cut the fingerprints out of the paper along the outer edges and optionally fold the paper along the dashed line.

![6_alice_marks_addresses.png](images/6_public_key/2_fingerprints_f2f/6_alice_marks_addresses.png)


## Comparison of fingerprints during the meeting

### Comparison side-by-side

During the meeting, Alice and Bob compare the fingerprints to make sure they are identical. 

![7_alice_and_bob_compare_side_by_side.png](images/6_public_key/2_fingerprints_f2f/7_alice_and_bob_compare_side_by_side.png)


### Comparison via light inspection

Alice and BOb do not have to spend time verifying the fingerprints out loud. The fingerprints are sorted so that the smaller numerical value is above. This means they only have to overlay the fingerprints and hold them up to the light. As paper is translucent, they can quickly see if the numbers align perfectly. Cutting and folding the fingerprint cards carefully helps aligning them during the inspection.

![8_folded_fp_cards.png](images/6_public_key/2_fingerprints_f2f/8_folded_fp_cards.png)


## Fingerprint mismatch

If, on the other hand, they had been under a man-in-the-middle attack, the overlaid papers would show clear smudging where the numbers do not match.

![9_overlay_fingerprints_show_mitm.jpg](images/6_public_key/2_fingerprints_f2f/9_overlay_fingerprints_show_mitm.jpg)


> [!Warning]
> Some powerful attackers can, in theory, use supercomputers to generate keys until they produce fingerprints that are partial matches. It is **NEVER** the case that valid fingerprints are almost similar. **There is no "close enough".** In fact, unless they're **completely identical**, the more similar they are, the more powerful the attacker targeting you is. That being said, the fingerprints are random so there is bound to be some similarities. 

## Marking fingerprints as verified

After successful verification, once Alice and Bob get back to their homes/offices, they can set the fingerprint verification level to `10` (or `-1` if the fingerprints did not match).

![10_alice_marks_fp_level_at_10.png](images/6_public_key/2_fingerprints_f2f/10_alice_marks_fp_level_at_10.png)