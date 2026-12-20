# Security Design

To provide its security properties, TFC's hardware and software designs differ from currently existing messaging systems. As the design choices may at times appear inconvenient or overly complicated, the security design articles explain the rationale behind them in detail.

### Threat model

The threat model articles are not strictly related to the security design, but as they are security critical information, they are listed here.<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Threat Model - What TFC Protects From](0_threat_model_2_protections.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;[Threat Model - Attacks Against TFC](0_threat_model_3_attacks.md)

### Table of contents

&nbsp;&nbsp;&nbsp;&nbsp;[The issue of endpoint security](15_security_design_2_the_issue_of_endpoint_security.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[TCB on a smartcard](15_security_design_2_the_issue_of_endpoint_security.md#tcb-on-a-smart-card)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[TCB on an airgapped system](15_security_design_2_the_issue_of_endpoint_security.md#tcb-on-an-air-gapped-system)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Split TCB architecture](15_security_design_2_the_issue_of_endpoint_security.md#split-tcb-architecture)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Waterfall security and domains](15_security_design_2_the_issue_of_endpoint_security.md#waterfall-security-and-domains)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Office setup](15_security_design_2_the_issue_of_endpoint_security.md#office-setup)

&nbsp;&nbsp;&nbsp;&nbsp;[Roles of TFC computers and programs](15_security_design_3_roles_of_tfc_computers_and_programs.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Source computer](15_security_design_3_roles_of_tfc_computers_and_programs.md#source-computer)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Transmitter program](15_security_design_3_roles_of_tfc_computers_and_programs.md#transmitter-program)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Networked computer](15_security_design_3_roles_of_tfc_computers_and_programs.md#networked-computer)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Relay program](15_security_design_3_roles_of_tfc_computers_and_programs.md#relay-program)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Destination computer](15_security_design_3_roles_of_tfc_computers_and_programs.md#destination-computer)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Receiver program](15_security_design_3_roles_of_tfc_computers_and_programs.md#receiver-program)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[High assurance computing parallels](15_security_design_3_roles_of_tfc_computers_and_programs.md#high-assurance-computing-parallels)

&nbsp;&nbsp;&nbsp;&nbsp;[Cryptographic design](15_security_design_4_cryptographic_design.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Modern algorithms](15_security_design_4_cryptographic_design.md#modern-algorithms)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Forward secrecy](15_security_design_4_cryptographic_design.md#forward-secrecy)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Endpoint security vs post-compromise security](15_security_design_4_cryptographic_design.md#endpoint-security-vs-post-compromise-security)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Mixing of key entropy vs. initial key entropy](15_security_design_4_cryptographic_design.md#mixing-of-key-entropy-vs-initial-key-entropy)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Deniable authentication](15_security_design_4_cryptographic_design.md#deniable-authentication)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Sender-based control](15_security_design_4_cryptographic_design.md#sender-based-control)

&nbsp;&nbsp;&nbsp;&nbsp;[Master key and data at rest](15_security_design_5_master_key_and_data_at_rest.md)

&nbsp;&nbsp;&nbsp;&nbsp;[Local Keys and Transmitter/Receiver sync](15_security_design_6_local_key.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Protection against visual collection](15_security_design_6_local_key.md#protection-against-visual-collection)

&nbsp;&nbsp;&nbsp;&nbsp;[Profiles](15_security_design_7_profiles.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Per-contact profiles](15_security_design_7_profiles.md#per-contact-profiles)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Per peer-network profiles](15_security_design_7_profiles.md#per-peer-network-profiles)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Single profile for all contacts](15_security_design_7_profiles.md#single-profile-for-all-contacts)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Why default to option with no groups?](15_security_design_7_profiles.md#why-default-to-an-option-with-no-groups)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Why the profile online status leaks](15_security_design_7_profiles.md#why-the-profiles-online-status-leaks)

&nbsp;&nbsp;&nbsp;&nbsp;[Contact discovery](15_security_design_8_contact_discovery.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Contact requests](15_security_design_8_contact_discovery.md#contact-requests)

&nbsp;&nbsp;&nbsp;&nbsp;[Public key exchange](15_security_design_9_public_key_exchange.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Public key manual input design](15_security_design_9_public_key_exchange.md#public-key-manual-input-design)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Fingerprint verification design](15_security_design_9_public_key_exchange.md#fingerprint-verification-design)

&nbsp;&nbsp;&nbsp;&nbsp;[Pre-shared keys](15_security_design_10_psk.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[PSK exchange](15_security_design_10_psk.md#psk-exchange)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Using thumb drives for PSK exchange can be dangerous](15_security_design_10_psk.md#using-thumb-drives-for-psk-exchange-can-be-dangerous)

&nbsp;&nbsp;&nbsp;&nbsp;[End-to-end encrypted group conversations](15_security_design_11_group_conversations.md)

&nbsp;&nbsp;&nbsp;&nbsp;[Traffic masking](15_security_design_12_traffic_masking.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[TCB-to-TCB traffic masking](15_security_design_12_traffic_masking.md#tcb-to-tcb-traffic-masking)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Relay-to-Relay cover traffic](15_security_design_12_traffic_masking.md#relay-to-relay-cover-traffic)

&nbsp;&nbsp;&nbsp;&nbsp;[File transmission](15_security_design_15_file_transmissions.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[File transmission without traffic masking](15_security_design_15_file_transmissions.md#file-transmission-without-traffic-masking)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[File transmission with traffic masking](15_security_design_15_file_transmissions.md#file-transmission-with-traffic-masking)

&nbsp;&nbsp;&nbsp;&nbsp;[Data diode reliability (availability)](15_security_design_14_data_diode_reliability.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Causes of errors](15_security_design_14_data_diode_reliability.md#causes-of-errors)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Balancing security and reliability](15_security_design_14_data_diode_reliability.md#balancing-security-and-reliability)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Confirmation codes](15_security_design_14_data_diode_reliability.md#confirmation-codes)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Baud rate](15_security_design_14_data_diode_reliability.md#baud-rate)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Reed-Solomon error correction](15_security_design_14_data_diode_reliability.md#reed-solomon-error-correction)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Repetition codes](15_security_design_14_data_diode_reliability.md#repetition-codes)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Manual retransmissions](15_security_design_14_data_diode_reliability.md#manual-retransmissions)

&nbsp;&nbsp;&nbsp;&nbsp;[Code quality and security](15_security_design_15_code_quality_and_llm_usage.md)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[LLM usage and project economics](15_security_design_15_code_quality_and_llm_usage.md#llm-usage-and-project-economics)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Inspections](15_security_design_15_code_quality_and_llm_usage.md#inspections)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Type annotations](15_security_design_15_code_quality_and_llm_usage.md#type-annotations)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Unit tests](15_security_design_15_code_quality_and_llm_usage.md#unit-tests)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[E2E tests](15_security_design_15_code_quality_and_llm_usage.md#e2e-tests)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[LLM assisted security review](15_security_design_15_code_quality_and_llm_usage.md#llm-assisted-security-review)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[Pinned library hashes](15_security_design_15_code_quality_and_llm_usage.md#pinned-library-hashes)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;[PGP signed installer and private key security](15_security_design_15_code_quality_and_llm_usage.md#pgp-signed-installer-and-private-key-security)
