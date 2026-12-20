# Threat Model

`Read time: <5 minutes`

## Preface: Threat economics

Like Bruce Schneier [says](https://www.schneier.com/essays/archives/2000/04/the_process_of_secur.html), "**security is a process, not a product**." It's also about economics. Each attacker has a set of capabilities, privileges, and a certain amount of budget, time, and motivation. Given enough of these resources, the security of **any process** will fail. The goal when securing a system is to add layers of protection that make attacks too expensive. Nation-state actors have massive budgets, and no single system can be made secure enough against targeted attacks. But if a system cannot be compromised with automated attacks, the attacker's cost increases linearly, which forces them to pick targets. This is the only way to make mass surveillance infeasibly expensive.

End-to-end encryption has traditionally been considered enough to avoid mass surveillance. However, Edward Snowden [revealed in 2014](https://youtu.be/UIhS9aB-qgU?si=Hax9jVKK5K73w3ZB&t=2982) that the NSA routinely bypasses end-to-end encryption by breaking into the endpoint. Two years later, Christopher Soghoian [expressed](https://media.ccc.de/v/33c3-8136-stopping_law_enforcement_hacking#t=1440) his concern about how zero-day exploit deployment cost in law enforcement use has become negligible compared to the sunk cost of its development. And in 2026, Bruce Schneier [pointed out](https://www.schneier.com/blog/archives/2026/02/llms-are-getting-a-lot-better-and-faster-at-finding-and-exploiting-zero-days.html) that AI is making zero-day exploit development cheaper than ever. Thus, the ability to break end-to-end encryption by breaching endpoints has trickled from the NSA to the FBI, and now to authoritarian nation-states and organized crime. Our concern is that the trend continues and access to zero-day exploits becomes democratized among ever smaller threat actors.

TFC is the first messaging tool designed to be run in a hardware configuration that provides strong endpoint security. Endpoint security has been the primary goal from the very beginning, before a single line of code was written. Consumer hardware is not designed with such security in mind, yet TFC attempts to provide it anyway. It achieves this through three complementary approaches, each trading upfront effort for lasting security gains:

1. It uses a distributed software architecture over three data-diode-connected computers. This design prevents the majority of exfiltration attacks in an automated way. The time and effort spent on building the data diode and typing keys pay off as superior endpoint security. It beats even airgapped PGP, not just in terms of security but also in usability, as it removes the need to constantly import/export ciphertexts with [thumb drives](https://www.theguardian.com/world/2013/sep/05/nsa-how-to-remain-secure-surveillance) or [QR codes](https://www.youtube.com/watch?v=D_xrlAGzQfs).<br/><br/>

2. It exploits the modular nature of computers, which allows airgapping the hardware. This also takes some effort, but in return, the majority of covert exfiltration channels the data diode did not address are removed. Doing so is also cheaper than purchasing a laptop with hardware kill switches. The necessary modifications are listed in the [pre-installation steps](17_installation_1_hw_isolated.md#1-preparation-of-hardware).<br/><br/>

3. It provides a how-to-use guide that doubles as an **OPSEC manual** that covers:
    * **Operational security:** Incorrect use can break TFC's security.
    * **Social engineering:** Some attacks try to trick the user into exporting sensitive keys.
    * **Security limitations:** TFC's design is imperfect, and **there are attacks it cannot protect you from.**<br/><br/>

   The main reason to use TFC is, again, its endpoint security. **Learning how to operate TFC and spot attempts to circumvent the isolation is an integral part of that security and your responsibility. So make sure to read the wiki thoroughly before serious use.**<br/><br/>

   We understand that TFC's tally count of ~80 help articles (~230 pages of text) can seem daunting. But you should think of them as a cheat code that summarizes more than a decade of research and work you won't have to do yourself. The articles describe how to bend Commercial Off-The-Shelf (COTS) hardware into a system that offers isolation-based security. Commercial alternatives can cost hundreds of thousands of dollars, and the price tag doesn't buy you convenience either, as the data diodes alone can come with anywhere from 50 to over 1,000 pages of documentation.


## The threat model articles

TFC's entire selling point is its security, and a large part of that comes from us communicating its limitations transparently and in detail.

The threat model is split into two articles that explain the full threat model TFC is designed against, so that you can make an informed decision on whether a configuration and the processes surrounding it are secure enough for your needs:

1. **[What TFC Protects From](0_threat_model_2_protections.md)** covers what TFC can protect you from automatically as part of its normal workflow, provided you use it correctly.
2. **[Attacks Against TFC](0_threat_model_3_attacks.md)** covers attacks that can exfiltrate keys either because
   1. The user inadvertently helps the attacker, or because
   2. The attacker uses an attack so sophisticated it's outside TFC's threat model.
