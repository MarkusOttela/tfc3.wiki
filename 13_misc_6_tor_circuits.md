# Tor circuits

`Read time: <1 minute`


The Relay Program allows you to view the Tor circuits between you and your contact.

## Default view

The default view merely displays whether the Relay Program has managed to establish Tor circuits for incoming and outgoing messages.

![0_tor_circuits_masked.png](images/13_misc/6_tor_circuits/0_tor_circuits_masked.png)

## Unmasked view

Pressing the `Show` buttons will reveal the Tor nodes through which the traffic is passing.

>[!Caution]
>
>
><span style="color: red;">The IP addresses are **EXTREMELY** sensitive information, as **THEY CAN BE USED TO DEANONYMIZE YOU.**</span>
>
>
>The `Tor Guard Relay` your TFC displays is a long-lived node, and revealing it can weaken your anonymity for [the next 120 days](https://spec.torproject.org/param-spec.html#guard-related-parameters)!
>
>**NEVER show these to your contacts or third parties, and NEVER reveal them while streaming or sharing your desktop!**


![1_tor_circuits_unmasked.png](images/13_misc/6_tor_circuits/1_tor_circuits_unmasked.png)
