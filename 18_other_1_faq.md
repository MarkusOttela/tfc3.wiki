### What are the system requirements?

There are no strict system requirements. A 64-bit operating system is required and likely sets the lower bound.
If you can watch a 1080p YouTube video on the machine comfortably, it can probably run TFC.

That being said, the Argon2id key derivation benefits from a large amount of RAM to make master password brute-force attacks
painfully slow. If you use a strong master password, e.g. one TFC can generate for you, you don't need excessive amounts
of free RAM. Pre-shared keys, if you decide to use those, have a minimum requirement of 512 MiB of free RAM.

A non-metered internet connection is almost mandatory due to constant cover traffic between the Relay Programs of users.

For data diode-isolated systems, please refer to the Wiki's [preparation of hardware](17_installation_1_hw_isolated.md#1-preparation-of-hardware) to check that the necessary modifications can be performed on the hardware before purchasing it.


### Why Python?

TFC attempts to be as easy to audit as possible, and readability is one of Python's core values. Python also ensures redistribution of the program is always done as source code (yes, someone might distribute bytecode, but decompilation is very easy, as class/function/variable/constant names are preserved and control flow can be restored). CPython has performed exceptionally well in [Coverity's static code analysis](https://www.prnewswire.com/news-releases/coverity-finds-python-sets-new-level-of-quality-for-open-source-software-221629931.html), undergoes [continuous fuzz testing](https://devguide.python.org/testing/oss-fuzz/) through Google's OSS-Fuzz project, and has a dedicated [Python Security Response Team](https://devguide.python.org/security/psrt/).


### Why data diodes instead of cutting the opposing Tx-Rx pair from serial cables?

Limiting the direction of data flow with just one Tx-Rx pair and a GND wire is certainly possible. It is, however, hard to guarantee the serial chip's behavior, i.e. that it cannot somehow read from the Tx pin or send from the Rx pin. A data diode limits the direction of data flow with the fundamental laws of physics. This approach also eliminates conducted [power analysis attacks](https://en.wikipedia.org/wiki/Power_analysis) against the Source and Destination Computers if they run on batteries, and it protects the split TCB from voltage spikes.


### End-to-end encrypted apps are better because it is easier to get people to use them. Why advocate something this complex?

End-to-end encryption on a networked system might be more usable, and it does increase the security of all users in a relative sense. However, unless the increased security stops the adversary, the benefit is inadequate. Security that stops determined attackers will always involve more rules, layers, and inconvenience.

TFC is, yes, a step back in usability and not a guaranteed solution, but its security architecture provides a level of security no conventional software-only messenger can ever provide. The closest attempts have been QR code scanning-based, air-gapped messaging systems: [Hak5 (2013)](https://www.youtube.com/watch?v=D_xrlAGzQfs), [qryptr (2023)](https://github.com/gappuser/qryptr), [Monolith (2026)](https://monolith-sec.com), and [AirGap (2026)](https://airgapmessenger.com).

The unfortunate truth is that an air gap [does not prevent key exfiltration over the ciphertext exchange channel](15_security_design_2_the_issue_of_endpoint_security.md#tcb-on-an-air-gapped-system) like TFC's [split TCB over data diodes does](15_security_design_2_the_issue_of_endpoint_security.md#split-tcb-architecture).

TFC's usage comes with the overhead of typing long keys. But after the contact has been added, it becomes near-frictionless, as it requires no per-message QR code scanning. This makes TFC by far the most convenient messaging tool under the threat model of attacks against the endpoint.


### What's your business model?

There is no business model. TFC is FOSS+FHD for freedom. Here's the deal:

**We pay**
  * For development out of our own pocket
  * No rent on infrastructure, as there is none (the Tor Project manages the [Directory Authorities](https://community.torproject.org/relay/governance/policies-and-proposals/directory-authority/), etc.)
  * No overhead costs for development, as
    * GitHub hosts the code
    * The CI environments, etc., are free for non-commercial use.

In return, we get the feeling of contributing something actually worthwhile to society.

**You pay**
  * For the required hardware from vendors of your own choosing
  * The electricity bill for keeping the endpoint powered on when you want to be reachable
  * The bill for your broadband connection
  * With your time to learn how to use the system securely by reading the documentation
  * Hopefully, with a [donation to the Tor Project](https://donate.torproject.org/). This benefits everyone, including all TFC users as well as other great projects like [Tor Browser](https://www.torproject.org/download/), [OnionShare](https://onionshare.org/), [Cwtch.im](https://cwtch.im/), [Briar](https://briarproject.org/), and [SecureDrop](https://securedrop.org/).

In return, you get the most secure messaging system out there.


### Why not offer TFC as a product users can buy?

Computers, accessories, and components ordered by a company from manufacturers or subcontractors, or the finished products shipped by the company to customers or retailers, might be subjected to
[interdiction by nation-state actors](https://arstechnica.com/tech-policy/2014/05/photos-of-an-nsa-upgrade-factory-show-cisco-router-getting-implant/).
Additionally, a company selling the products might be
[coerced by the government](https://en.wikipedia.org/wiki/National_security_letter) to add a backdoor under the pretext of national security. Security-wise, it is better to distribute TFC's design to users who can buy inconspicuous, commercial, off-the-shelf hardware of their choosing and build the data diodes themselves. An ideal finished product is well-written software and a guide on how to set up the hardware, install TFC, and use it securely.


### Can a TFC endpoint be used as an endpoint-secure server from which data can be automatically requested?

Unfortunately, no.
* Making a usable `endpoint-secure chat system` is comparable to putting a man on the **Moon**.
* Making an `endpoint-secure server system` is comparable to putting a man on the **Sun**.

Securing chats alone is a big goal, and just because there are limitations doesn't mean there isn't huge value in doing what can be done (protecting communication).

See [this](https://github.com/maqp/tfc/issues/12) issue for a detailed dissection of the problem.


### Which serial settings should I use?

See the security design's section on the data diode's [baud rate](15_security_design_14_data_diode_reliability.md#baud-rate) and [error correction](15_security_design_14_data_diode_reliability.md#reed-solomon-error-correction).
