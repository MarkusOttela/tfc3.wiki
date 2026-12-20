# Code quality and security

`Read time: <10 minutes`


## LLM usage and project economics

TFC has undergone heavy refactoring with the latest version that introduced the GUI. As there are limited resources and zero budget, as the developer, I do not have time to maintain the previous version. With the current major version, dozens of security and stability fixes have been included. Backporting all of them won't be possible. TFC's security also needs to account for the looming threat of quantum computers, and fixing that requires switching to a GUI. Implementing a GUI from scratch without LLM assistance would take several years of unpaid labor and can't be pulled off. TFC is a research project that looks into what kinds of features can be offered with its endpoint security model, and as features contribute to the overall value of the project, those need to be factored in as well. Implementing one feature at a time is expensive for users who will need to spend time and even money to rebuild the endpoint after each feature. This is why TFC needs to lump as many features as it can into each release. TFC isn't turning into AI slop, but LLMs will continue to support the development.

Since
* The data diode continues to provide its endpoint security guarantee,
* The Source Computer's key encapsulation and validation of output data are robust (the Transmitter Program won't output keys on its own),
* The Relay and Destination Computers are assumed to be compromised in the design, and since
* The Daybreak Blue program was able to significantly harden the Receiver Program and improve stability across all three programs,

TFC's security hasn't meaningfully weakened. **But the confidence in being able to say "I know exactly how the code works" has unfortunately dropped.** The project is fully transparent about its design, including its use of LLMs. The history of prompts hasn't been documented, so those can't be offered. As TFC's LLM usage will obviously make some people drop it, and since, as the developer, my confidence in the code will influence the users' desire to use it, I want to communicate the work in progress here. These are subjective assessments, and they will change as I work on the next maintenance release and manually review the code. As there are currently almost 85,000 lines of source code and over 120,000 lines of testing code, this task is expected to take a long time, possibly until the end of 2028.

**Fully understanding what the backend code does:**<br>
<input type="range" min="0" max="100" value="70" disabled> (70%)

**Fully understanding what the GUI code does:**<br>
<input type="range" min="0" max="100" value="5" disabled> (5%)

**Confidence in TFC's security:**<br>
<input type="range" min="0" max="100" value="80" disabled> (80%)

**Confidence in TFC's stability:**<br>
<input type="range" min="0" max="100" value="90" disabled> (90%)

**Fully understanding the unit tests:**<br>
<input type="range" min="0" max="100" value="5" disabled> (5%)

**Fully understanding the E2E tests:**<br>
<input type="range" min="0" max="100" value="5" disabled> (5%)

**TFC's code readability score:**<br>
<input type="range" min="0" max="100" value="65" disabled> (65%)

Again, these values will only improve now that TFC is finally feature-complete. If you're not happy with the project's state, I invite you to get in touch wrt funding the project in a way that enables me to review it full-time or to check back here later to see if the confidence sliders exceed your criteria. I will remove this section once trust in the project is back at 100%.

**All users who need the endpoint security TFC provides should still update, given that the current version fixes several security and stability issues.**


## Inspections

The code passes the overwhelming majority of PyCharm's **General** and **Python** inspections. The exceptions are:
  * `IncorrectFormatting`, which disagrees with TFC's coding style of adding whitespace to align operators and to make the code read like a grid where it makes sense.
  * `LongLine`, which complains when the line length exceeds the project's 120-character max width. The width of lines can exceed the goal when it makes the code more readable or beautiful.
  * `Proofreading` (spell checks are helpful, but the word list can't really be exported).
  * `DuplicatedCode`, which is partly related to LLM work. This will be reviewed in detail later.
  * `# type: ignore[attr-defined]`, where three instances suppress type warnings around the C bindings to the Rust implementation of Reed-Solomon, and one instance suppresses a PySide6 typing defect.
  * `pep8-naming`, which complains about TFC using the `from typing import Optional as O` import pattern to mark optional types as `O[int]` as opposed to `Optional[int]` or `int|None`.


## Type annotations

TFC is type-checked with the [mypy static type checker](http://mypy-lang.org/) to improve code quality.

* Running the type checker against the source dir `src` with the `--strict` flag yields no warnings.
* The code in `src/` does not use `Any` as a type at all.
* The code in `tests/` is not type-checked.


## Unit tests

TFC uses GitHub with a unit test coverage report to improve the stability and security of the software. Cryptographic functions and the TFC API are [tested](https://en.wikipedia.org/wiki/Authenticated_encryption) with official test vectors. The links to the official sources of test vectors are listed in the docstrings of related unit tests.

TFC's code has 100% coverage with no skipped tests. The current suite of tests is automatically generated and, as such, is pending manual review. The tests for `src/common/crypto` have already been reviewed. As such, the tests should be taken as a good indicator of stability and not as proof of security.

## E2E tests

TFC uses a full suite of end-to-end tests to check that features work normally. It also uses several security-related E2E tests that verify TFC successfully detects and/or stops replay attacks, MITM attacks, etc.

The current suite of tests is automatically generated and, like the unit tests, is pending manual review. As such, the tests should be taken as a good indicator of stability and not as proof of security.

## LLM-assisted security review

>[!Important]
>This does **NOT** mean TFC has been audited.

TFC's security-critical code has been reviewed once with GPT-6-Sol-high with [Daybreak Blue](https://openai.com/index/expanding-daybreak-as-the-cyber-defense-window-narrows/)-level safeguards lifted. It was able to identify two relatively serious issues and closer to a hundred smaller issues related to security and stability. See [the 3.26.11 update log](18_other_4_update_log.md#changelog-32611) for the full list. The two serious ones were:
1. A physical attacker was able to bypass authentication of protected commands on an unguarded, unlocked endpoint.
2. Malicious contacts were able to drain outgoing messages between pairs of common peers.

These are fixed in the latest release.

No attack against TFC's message confidentiality or communications key security was found. TFC will receive more scans as part of the slow manual review phase that will begin after this release.


<!-- TODO -->
[//]: # (## Code quality metrics)
[//]: # (Code quality is checked with [pylama]&#40;https://github.com/klen/pylama&#41;, which combines, among other things,)
[//]: # (* [pycodestyle]&#40;https://github.com/PyCQA/pycodestyle&#41; PEP8 style guide checker. Style is [a personal preference]&#40;https://www.youtube.com/watch?v=wf-BqAjZb8M#t=2m50s&#41;, and TFC aims for readability instead of following rules.)
[//]: # (* [PyFlakes]&#40;https://github.com/PyCQA/pyflakes&#41; error checker)
[//]: # (* [McCabe]&#40;https://nedbatchelder.com/blog/200803/python_code_complexity_microtool.html&#41; [cyclomatic complexity]&#40;https://en.wikipedia.org/wiki/Cyclomatic_complexity&#41; checker)
[//]: # (* [Pylint]&#40;https://pylint.org/&#41; style and error checker)
[//]: # (* [Radon]&#40;https://github.com/rubik/radon&#41; metrics tool)

[//]: # (Online code quality is further checked with the following tools:)
[//]: # (* [CodeFactor]&#40;https://www.codefactor.io/repository/github/maqp/tfc&#41;)
[//]: # (* [Codacy]&#40;https://app.codacy.com/manual/maqp/tfc/dashboard&#41;)


## Pinned library hashes

TFC's installer `install.sh` contains a list of pinned SHA-512 hashes for TFC source files. These include the pip `requirements*.txt` files that contain pinned SHA-512 hashes for dependencies. Dependencies downloaded over APT are authenticated using repository signing keys and cryptographic hashes. The exfiltration security of third parties' private keys is unfortunately beyond our control, but TFC downloads APT dependencies first to minimize the attackers' reaction time for [MOTS](https://en.wikipedia.org/wiki/Man-on-the-side_attack) or MITM attacks.


## PGP-signed installer and private key security

The TFC installer is signed with PGP using a 4096-bit RSA key. The private key is generated, and the code is signed with a permanently air-gapped system to ensure the exfiltration security of the PGP private key. The BLAKE2b fingerprint of this public key file is the root of trust for the installation. The signature verification key is automatically authenticated with the digest by the one-liner used to install TFC.

Once [RFC 9980](https://datatracker.ietf.org/doc/rfc9980/) gets deployed by default across Linux OSs in ~2027–2028, TFC will switch to ML-DSA-87/Ed448 signatures and a v6 fingerprint for the signature verification key.
