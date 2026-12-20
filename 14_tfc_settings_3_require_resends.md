# Require resends

`Read time: <3 minutes`


This is a mode of operation that ensures perfect reliability of data transmission between the Source Computer and the Networked Computer. The same feature [cannot](https://www.acsac.org/2005/papers/Kang.pdf) be offered between the Networked Computer and the Destination Computer.

When `Require resends` is enabled from the Transmitter Settings, the Transmitter Program will order the Relay Program to keep track of every single packet it receives. If the packet number of a packet it receives jumps over a value, it will refuse to move that packet forward until you have manually resent all packets that weren't received.


## Example

To demonstrate this, we will use the Local Testing version with data diode simulators.


## 1. Alice writes a message

Alice writes a message `Hi Bob!` in her Transmitter Program. Before she sends it, we set the data diode simulator to drop the packet.

![0_alice_writes_message.png](images/14_tfc_settings/require_resends/0_alice_writes_message.png)

Nothing will happen because the packet never makes it to the Relay Program.


## 2. Alice writes a second message

When Alice writes a second message that we do not drop, we can see that
  * Alice's Receiver Program doesn't receive this message despite there being no transmission error,
  * Alice's Relay Program displays a log message `Warning! Missing packets from Transmitter: 1011`, and
  * Alice's Relay Program's diode button is now blinking orange.

When Alice clicks the diode symbols in the Transmitter Program and the Relay Program, she can see that
  * Packet 1011 is `MISSING`, and
  * Packet 1012 is `Blocked by 1011`.

This means that Alice **MUST** manually resend packet `1011` before other received packets are sent onward.

![1_alice_writes_second_message.png](images/14_tfc_settings/require_resends/1_alice_writes_second_message.png)


## 3. Alice resends the packet

To resend the packet Alice finds the packet in the Transmitter Program's packet list and presses its in-ine <kbd>Resend</kbd> button.

![2_alice_observes_received_packets_on_relay_program.png](images/14_tfc_settings/require_resends/2_alice_observes_received_packets_on_relay_program.png)


## 4. Once the missing packet is resent, messages flow normally

As can be seen here, once the missing packet was resent, the errors were corrected, and the messages were delivered onward to the contact and Alice's Receiver Program.

![3_once_missing_packet_is_recent_messages_flow_normally.png](images/14_tfc_settings/require_resends/3_once_missing_packet_is_recent_messages_flow_normally.png)


## Resend aids

The Transmitter Program has three ways to resend packets. The first one is the <kbd>Resend</kbd> button we used above. You can also pick several packets or send a range of packets:

### Resend selected

You can use <kbd>Ctrl</kbd> and <kbd>Shift</kbd> modifiers to select packets:
  * Clicking one packet and then, while holding <kbd>Shift</kbd>, clicking another packet will select all packets between the two, including the clicked packets.
  * Holding <kbd>Ctrl</kbd> allows toggling the selection of individual packets.

Pressing <kbd>Resend&nbsp;Selected</kbd> allows resending all selected packets.

![4_resend_selected.png](images/14_tfc_settings/require_resends/4_resend_selected.png)

### Resend range

Pressing the <kbd>Resend&nbsp;Range</kbd> button allows you to specify the first and last packets of a range of dropped packets. The `Resend Range` popover will tell you which and how many packets will be resent. Press <kbd>OK</kbd> to resend the specified range.

![5_resend_range.png](images/14_tfc_settings/require_resends/5_resend_range.png)
