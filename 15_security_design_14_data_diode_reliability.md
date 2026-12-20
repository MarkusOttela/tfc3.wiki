# Data diode reliability (availability)

`Read time: <15 minutes`


## Causes of errors

There exist a number of reasons why data diodes might cause transmission errors. In order of likelihood, starting with the most likely:
* Too high a baud rate (the UART interface or optocoupler might not be able to keep up)
* Poor electrical connections (loose connections, oxidation, defective solder joints)
* UART buffer overruns
* Signal integrity issues (ringing, reflections, slow edges, electrical noise)
* Electromagnetic interference (EMI) from nearby power supplies and other devices
* Damage from overheating during soldering
* USB port power fluctuations if CPU/GPU usage peaks or if the user connects another device
* Timing jitter (variations in signal-transition timing leading to inaccurate bit sampling)
* High humidity
* Aging components (LED/capacitor degradation)
* Condensation after bringing the device in from the cold

## Balancing security and reliability

The 2005 [paper](https://www.acsac.org/2005/papers/Kang.pdf) by Kang et al. discusses why the US Naval Research Laboratory was unable to discover a way to make their Network Pump™ data diodes reliable and free of exfiltration channels at the same time.

For military use, a message not getting through could be as costly as a message being revealed to the enemy. Many secrets are perishable: the D-Day plan wasn't a secret once the offensive began.

TFC's focus is on maximizing security against key exfiltration and thus preventing reverse channels. For e.g. activists, a message not getting through is not nearly as dangerous as the encryption key protecting all messages leaking to an oppressive regime. Providing high availability and reliability is out of scope for a project such as TFC.

That being said, TFC does its best to maximize transmission reliability. The methods are discussed next.


## Confirmation codes

Confirmation codes are used in TFC to ensure commands carrying important data, such as keys, are successfully delivered before the Transmitter Program considers some function completed or before it continues to the next step of said function. The confirmation code is designed to be as short as possible to type but to offer enough choices (256) that the user does not bother attempting to brute-force it.

The two-digit hexadecimal value can be encoded as a single byte, so it does not take up too much space in any packet. The value is displayed in a large, hyperlegible monospace font to distinguish it from other values typed between programs. Typing in the wrong code automatically selects the old code, meaning the incorrect code doesn't have to be deleted before typing the correct value.

If a packet from Transmitter to Receiver is dropped, Transmitter needs to resend the packet to Receiver. The issue here is that an attacker who controls a compromised Receiver Program could order it to drop a packet if the first bit of a key to be exfiltrated is 1. If the user then resends the packet to Receiver, that might leak the key bit. To prevent that, the packets from Transmitter to Receiver that require confirmation codes are resent on a timer. This does not prevent the attacker from delaying packet delivery by a meaningful amount if the key bit is 1, but as the user might be operating the endpoint sporadically, it adds noise to the signal. Fully solving such slow exfiltration channels is out of scope for TFC.

If, due to a loose connection or transmission error, data was not delivered to the Destination Computer, the packet can be resent as many times as needed by pressing the context-dependent <kbd>Resend&nbsp;Packet</kbd> button.


## Baud rate

As was stated above, too high a baud rate is the most likely culprit if the data diode performs poorly.
The supported options are:

| Baud Rate | kB/s   | % Default | Notes                                                                               |
|-----------|--------|----------:|-------------------------------------------------------------------------------------|
| 50        | 0.005  |     0.26% | Smallest possible                                                                   |
| 75        | 0.0075 |     0.39% |                                                                                     |
| 110       | 0.011  |     0.57% |                                                                                     |
| 134       | 0.0134 |     0.70% |                                                                                     |
| 150       | 0.015  |     0.78% |                                                                                     |
| 200       | 0.02   |     1.04% |                                                                                     |
| 300       | 0.03   |     1.56% |                                                                                     |
| 600       | 0.06   |     3.13% |                                                                                     |
| 1,200     | 0.12   |     6.25% | Smallest usable for text                                                            |
| 1,800     | 0.18   |     9.38% |                                                                                     |
| 2,400     | 0.24   |     12.5% |                                                                                     |
| 4,800     | 0.48   |       25% |                                                                                     |
| 9,600     | 0.96   |       50% | Good slower speed if the default is a problem                                       |
| 19,200    | 1.92   |      100% | Default                                                                             |
| 38,400    | 3.84   |      200% |                                                                                     |
| 57,600    | 5.76   |      300% |                                                                                     |
| 115,200   | 11.52  |      600% | Good faster speed to try                                                            |
| 230,400   | 23.04  |    1,200% |                                                                                     |
| 460,800   | 46.08  |    2,400% |                                                                                     |
| 500,000   | 50     |    2,604% |                                                                                     |
| 576,000   | 57.6   |    3,000% |                                                                                     |
| 921,600   | 92.16  |    4,800% |                                                                                     |
| 1,000,000 | 100    |    5,208% |                                                                                     |
| 1,152,000 | 115.2  |    6,000% |                                                                                     |
| 1,500,000 | 150    |    7,813% |                                                                                     |
| 2,000,000 | 200    |   10,417% |                                                                                     |
| 2,500,000 | 250    |   13,021% |                                                                                     |
| 3,000,000 | 300    |   15,625% | Maximum upported by the [FT232RL UART chip](https://ftdichip.com/products/ft232rl/) |


Note: The HCPL-7723 optocoupler is rated at a baud rate of up to 50,000,000, so depending on the circuit quality, you might get away with **much** faster data transmission than the default. TFC's default setting caters to poorly built hardware to ensure reliability.



## Reed-Solomon error correction

Both the Transmitter and Relay Programs add an adjustable Reed-Solomon error-correcting code to all datagrams sent over the serial interface. Increasing the error-correction setting allows reconstruction of a packet even if the error rate is significant.


| Setting value | Byte errors corrected per block | Error rate (approx.) | Overhead | Notes |
| ---: | ---: | ---: | ---: | --- |
| `1` | 1 | 0.4% | 0.8% | Minimum allowed |
| `5` | 5 | 2.0% | 4.1% | Default; modest overhead |
| `8` | 8 | 3.1% | 6.7% | Next step if the default isn't enough |
| `16` | 16 | 6.3% | 14.3% | If more than this is needed, inspect the link |
| `32` | 32 | 12.5% | 33.5% | Heavy overhead, start looking for a replacement link |
| `43` | 43 | 16.9% | 50.9% | Desperate, replace the link ASAP |
| `127` | 127 | 49.8% | 25,400.0% | Maximum, transmits 254 bytes of error correction data for a single byte of the packet. |

In the table above,
* **Error rate** means what percentage of bytes in any 255-byte block of a transmitted packet can have errors before error correction of the entire packet becomes impossible.
* **Overhead** is the number of parity bytes relative to data bytes in a full block: `100 × (2 × setting) / (255 − 2 × setting)`.

TFC's Reed-Solomon implementation is an LLM-ported Rust implementation of the [tomerfiliba-org/reedsolomon](https://github.com/tomerfiliba-org/reedsolomon) pure Python implementation that runs 85x faster than the original. TFC's unit tests demonstrate that the port produces identical output over randomized inputs and configuration values.


## Repetition codes

TFC provides two types of redundancy:

**Temporal redundancy:**<br>The Transmitter and Relay Programs can be configured to send any number of consecutive copies of the packets to try to ensure at least one packet makes it through.

**Spatial redundancy:**<br>An arbitrary number of parallel data diodes can be placed between the three computers. As identical traffic is delivered across all of them at the same baud rate, no strict pairing between the interfaces needs to be done. The user only has to add the relevant serial interfaces (`/dev/ttyUSB0`, `/dev/ttyUSB1`, etc.) into the **Configure Data Diode** settings view.

Below we'll use the following shorthand:
  * **Slice**: A transmission round containing one replica from each parallel data diode channel.
  * **Width**: Number of parallel data diode channels (3 data diodes means slices that have a width of 3).
  * **Depth**: The repetition count across all data diodes.
  * **Partial Volume**: The number of replicas that have arrived so far.
  * **Entire Volume**: The total number of replicas that the Transmitter sends (width × depth).

For every slice, TFC first attempts Reed-Solomon decoding of each replica across its width. If Reed-Solomon can fix errors and decode a single replica, it will be accepted and the rest of the replicas will be discarded. The receiving serial interface readers have timeouts in case the interface is disconnected at either the USB or optocoupler end. Interfaces that fail to deliver their replicas on time are ignored. Packets that are too short as a result of interfaces missing some bytes are also ignored.

If none of the replicas in the slice decode properly and at least three replicas are available, TFC performs unweighted majority voting, i.e. a bit-by-bit comparison where the bit with the most votes is used in the corrected replica. If the votes for a particular bit are evenly split, the resulting bit is selected randomly. The voting produces the most likely packet candidate for a partial volume-level Reed-Solomon decoding attempt.

If the first volume-level Reed-Solomon decoding fails, TFC then attempts to decode individual replicas of the second slice. If that fails, it adds all replicas of the second slice to the pool of all previous replicas and performs new majority voting across the partial volume to produce a candidate that it then tries to decode with Reed-Solomon. This continues across the transmission depth.

If Reed-Solomon decoding of the majority-voted candidate reconstructed from the entire volume fails, TFC rules the packet delivery a failure.

### Future considerations

Fixed data diodes can, in principle, be identified by the serial interface's USB iSerialNumber read with e.g.
`$ udevadm info -q property -n /dev/ttyUSB0 | grep -E 'ID_SERIAL_SHORT='`. This allows confidence-weighted majority voting (CWMV), where statistically more reliable data diodes are given higher voting power.

Reading individual bytes from the interfaces against a high-precision monotonic clock could be used to ensure transmissions that are too short still contribute to the voting on bits that they did receive.


## Manual retransmissions

TFC's security roles mean that data transmission between Source and Networker is more reliable than between Networker and Receiver. This section will explain why that is, starting with the problem.

### Relay to Receiver

The problem with ensuring reliability via manual retransmissions is that the Networked Computer is assumed to be bidirectionally connected to the attacker and that the Destination Computer contains secrets such as the Local Key and pairwise message keys. Thus, a reverse key exfiltration channel across the data diode would be catastrophic.

For example, suppose the user's data diode has an unrecoverable packet-loss ratio of `n = 0.01`. An attacker who has compromised the Relay Program and infected the Destination Computer can instruct the malicious Receiver Program to claim a packet was dropped if a particular secret key bit is 1 and accept it otherwise. If the user requests retransmission through the Transmitter Program, the attacker can infer the value of the key bit with approximately `99%` confidence, assuming equally likely bit values and that the attack succeeds.

By repeating the attack `m` times against the same bit, the probability of `m` consecutive natural packet losses falls to `n^m`. The attacker can therefore choose arbitrarily high confidence for every bit exfiltrated.

#### Message numbers to the rescue?

As the user's Relay and Receiver Programs use their own packet numbering system, it doesn't help if the user tells their contact that "my Relay failed to deliver packet #4325", as it says nothing to the contact.

One tempting way to solve the problem would be to bundle internal message numbers issued by the sender. Then, if message #1234 arrives at the user and, next, message #1236 arrives, the Receiver Program could give the user a notification that says "Please ask the contact to resend their message #1235".

While this could, in principle, work, it would also mean the Receiver Program (that's assumed to be compromised) is now telling the user to type arbitrary values into their Transmitter Program. The design necessitates that the user sends these values to a potentially malicious contact, and it thus opens the Message Based Exfiltration attack vector described in the [threat model](0_threat_model_3_attacks.md#message-based-exfiltration).

While nothing blocks the **Slow, Indirect Message Based Exfiltration**, there is no reason to make the attacker's job easier. Thus, the user describing to the contact that they missed messages after the message that began with "This has been..." is less reliable but, at the same time, safer.

### Source to Networker

Since the Networked Computer has no secrets to be exfiltrated, and since the Source Computer is assumed clean, there is nothing to exfiltrate from Networker, and nothing to perform said exfiltration to begin with. Also, it makes no sense to exfiltrate it towards the Source Computer.

This allows TFC to offer a feature where the Transmitter Program caches outbound packets, and the Relay Program caches packets it receives from the Transmitter. The users can enable the `Require resends` setting, which makes the Relay Program stop forwarding packets until dropped or unrecoverably corrupted ones are manually resent by the user.

### In practice

Enabling `Require resends` orders the Relay Program to halt packet processing until the user manually resends the packets whose IDs match those of the dropped packet(s) from the Transmitter's packet log. The user can:
  * Use the <kbd>Resend</kbd> button next to each packet,
  * Use the typical <kbd>Ctrl</kbd> and/or <kbd>Shift</kbd> modifiers to select several packets and press <kbd>Resend Selected</kbd>, or
  * Press <kbd>Resend&nbsp;Range</kbd> and type the lowest and highest packet numbers to send the (inclusive) range of the packets.

### Future considerations

The discussion above shows that there exists no way to achieve 100% reliable data transmission towards the Receiver Program, and that ensuring data transmission between Source and Networker is easy to do.

These findings are beneficial in that they can steer the design of the data diode. Depending on the desired properties, the data diode could use e.g.
  * 1 or 3 optical repeaters between the Source Computer and Networker, and
  * 5+ optical repeaters between Networker and the Destination Computer.
