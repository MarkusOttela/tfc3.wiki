# TFC Wiki

Welcome! This wiki teaches you 
* What TFC does and does not protect you from,
* How it's designed,
* How to build the data diode (legacy instructions for now, will be updated later),
* How to install it,
* How to use its features, and
* How to maintain operational security (OPSEC) while using it.

>[!Important]
>**TFC is not for everyone**<br/>
>Tinfoil Chat isn’t intended to be a fun and convenient way to connect with friends and exchange memes and stickers. There are much better options for that.
>
>TFC is a tool designed for users who expect their endpoints to be hacked and for whom the consequences of that happening are so serious it justifies the time and financial investment required to set up TFC, and to learn how to use it securely.

>[!Note]
>**About reading times**<br/>
>Each article carries an estimate for reading time such as `Read time: ~5 minutes`. These values are actual reading times measured during the final completeness check, when each article was read aloud at a deliberate pace. The value is then rounded up to next minute, or to the next five minutes for long articles. 
>
>If you're a fast reader and you have prior background you can very probably finish in half the time. But since we want you to take your time and understand what you read, we want you to know how much time you need to reserve to have a chance to absorb the content of the article. Depending on your familiarity with the subject, you may also want to allow some extra time for supplementary reading.
>
>The sum of all read times across the wiki articles is `nn hours mm minutes`. This does not include time it takes to study tables and images.



## Table of Contents

[FAQ](18_other_1_faq.md)<br>
[Platform support](18_other_2_platform_support.md)<br>

Threat Model<br>
&nbsp;&nbsp;&nbsp;&nbsp;[What TFC Protects From](0_threat_model_2_protections.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Attacks Against TFC](0_threat_model_3_attacks.md)<br>

[Security Design](15_security_design_1_security_design.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[The issue of endpoint security](15_security_design_2_the_issue_of_endpoint_security.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Security overview and roles of TFC computers](15_security_design_3_roles_of_tfc_computers_and_programs.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Cryptographic design](15_security_design_4_cryptographic_design.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Master key derivation and protection of data at rest](15_security_design_5_master_key_and_data_at_rest.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Secure communication between Source and Destination Computer](15_security_design_6_local_key.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Adding contact](15_security_design_8_contact_discovery.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Public key exchange](15_security_design_9_public_key_exchange.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[PSK key exchange protocol](15_security_design_10_psk.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[End-to-end encrypted group conversations](15_security_design_11_group_conversations.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Traffic masking and metadata protection](15_security_design_12_traffic_masking.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[File transmission protocols](15_security_design_15_file_transmissions.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Attacks against TFC](0_threat_model_3_attacks.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Error tolerance](15_security_design_14_data_diode_reliability.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Code quality and secure programming practices](15_security_design_15_code_quality_and_llm_usage.md)<br>


Hardware Data Diode<Br>
&nbsp;&nbsp;&nbsp;&nbsp;[Breadboard version](16_data_diode_building_1_breadboard.md) (Easy)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Perfboard version](16_data_diode_building_2_perfboard.md) (Intermediate)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[PCB version](16_data_diode_building_3_pcb.md) (Advanced)

How to use<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Installation](17_installation_1_hw_isolated.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[NixOS installation](17_installation_5_nixos.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Master password setup](1_master_password_1_create.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Local key setup](2_local_key_1_setup.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Onion Service setup](3_relay_setup.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[X448 key exchange](6_public_key_0_exchange.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Pre-shared keys](7_psk_1_overview.md)<br>

[Update Log](18_other_4_update_log.md)<br>