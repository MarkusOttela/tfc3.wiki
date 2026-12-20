
## About the one-liner

When obtaining software online, there is usually a long and complicated PGP verification process where you need to import keys, verify key fingerprints, download the software and its detached signature, verify the software with the signature, and then install the software if everything was okay.

TFC is installed with OS and configuration specific one-liner, a kind of mini-program, that does all the complex steps above for you. It does everything except one thing: You must compare the public key file's BLAKE2b digest `a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2` used in the one-liner with a copy obtained from a trustworthy source, before executing the one-liner. The pinned digest is the root of trust for the entire project.

If you do not have a way to verify the digest, you can record it for [trust on first use](https://en.wikipedia.org/wiki/Trust_on_first_use) to detect later changes to the key file. The current installer test signing key expires on January 19, 2027.

These GitHub builds use the TFC installer test signing key. The installer uses a separate test key to verify the offline wiki bundle.

## Breakdown of the installer one-liner

The [hardware-isolated installation guide](17_installation_1_hw_isolated) lists one-liners for the Source, Destination, and Networked Computers.

An example of such one-liner is the local test configuration:

    c="local"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

One-liner is meant to be quick to copy-and-paste, but in itself, it is quite unreadable. Here are the one-liners for each OS explained in full:

### Debian / Ubuntu apt-based TFC install one-liner

```bash
# ┌───────────────┐
# │ Set variables │
# └───────────────┘
c="local"                                                                       # Install configuration passed to installer.
f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c661"\
  "1153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"            # Public (signature verification) key's BLAKE2b hash.
u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"  # Download URL prefix.
p="pubkey.asc"                                                                  # Public (signature verification) key's file name.
i="install.sh"                                                                  # Installer's file name.
s="${i}.asc"                                                                    # Installer's detached signature.

# ┌─────────────────────────────────────────────────────┐
# │ Wait until system package manager is no longer busy │
# └─────────────────────────────────────────────────────┘
while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do                         # Wait until APT's dpkg lock is no longer held by another process.
  sleep .5                                                                      # Pause briefly before checking the lock again.
  echo -ne "\rAPT is busy"                                                      # Rewrite the same status text on the current terminal line.
done &&                                                                         # Continue only after the wait loop has finished successfully.

# ┌──────────────────────────────────┐
# │ Install required system packages │
# └──────────────────────────────────┘
sudo apt update &&                                                              # Refresh the APT package index.
sudo apt install tor torsocks -y &&                                             # Install Tor and torsocks non-interactively.
sudo systemctl start tor &&                                                     # Start the Tor service for anonymous downloads.
sudo torsocks apt install wget gpg gpgv -y &&                                            # Install wget (over Tor) for non-interactive file downloads.

# ┌───────────────────────────────────┐
# │ Download installer files over Tor │
# └───────────────────────────────────┘
cd "$HOME" &&                                                                   # Switch to the user's home directory.
echo -e '\nLaunching Torsocks. Please wait...\n' &&                             # Print a short status message before the Tor-routed download loop.
until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do                                # Keep trying to download the public key, installer, and detached signature through Tor.
  sleep 1                                                                       # Wait one second between download attempts.
done &&                                                                         # Continue only after all requested files have been downloaded.

# ┌───────────────────────────────────────────────────┐
# │ Move files into root-controlled verification path │
# └───────────────────────────────────────────────────┘
sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ &&                     # Copy the files into root-owned /opt. 644 means root=read/write, everyone else=read only.
cd /opt/ &&                                                                     # Switch to /opt so subsequent commands use the installed copies.

# ┌───────────────────────────────────────────────────────┐
# │ Authenticate key, verify installer, and run installer │
# └───────────────────────────────────────────────────────┘
if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then                            # Continue only if the downloaded public key matches the pinned BLAKE2b hash.
  (
    k=$(mktemp) &&                                                              # Make a temporary keyring.
    trap 'rm -f -- "$k"' EXIT &&                                                 # Remove the keyring when verification finishes.
    gpg --no-options --batch --dearmor < "$p" > "$k" &&                          # Load the pinned public key into the keyring.
    gpgv --keyring "$k" "$s" "$i"                                                 # Verify against that keyring.
  ) &&
  bash "$i" "$c"                                                                # Run the installer with configuration specified at the start of the script.
else                                                                            # Handle the case where the downloaded public key hash does not match.
  echo "ERROR: $p has invalid BLAKE2b digest" >&2
  false
fi                                                                              # End of the verification block.

# ┌────────────┐
# │ One-liners │
# └────────────┘

c="tcb";   f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
c="relay"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
c="local"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
c="dev";   f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi

# ┌────────────────────┐
# │ One-liners (Qubes) │
# └────────────────────┘

c="qsrc"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && ( stamp=$(date +%Y%m%d_%H%M%S_%N) && for file in "$p" "$i" "$s"; do if [[ -f "$file" || -L "$file" ]]; then mv -T -- "$file" "${file}_${stamp}" || exit 1; fi; done ) && until ( for file in "$p" "$i" "$s"; do torsocks wget -T 10 -t 1 -q -O "$file" "$u/$file" || exit 1; done ); do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
c="qnet"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && ( stamp=$(date +%Y%m%d_%H%M%S_%N) && for file in "$p" "$i" "$s"; do if [[ -f "$file" || -L "$file" ]]; then mv -T -- "$file" "${file}_${stamp}" || exit 1; fi; done ) && until ( for file in "$p" "$i" "$s"; do torsocks wget -T 10 -t 1 -q -O "$file" "$u/$file" || exit 1; done ); do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
c="qdst"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget gpg gpgv -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && ( stamp=$(date +%Y%m%d_%H%M%S_%N) && for file in "$p" "$i" "$s"; do if [[ -f "$file" || -L "$file" ]]; then mv -T -- "$file" "${file}_${stamp}" || exit 1; fi; done ) && until ( for file in "$p" "$i" "$s"; do torsocks wget -T 10 -t 1 -q -O "$file" "$u/$file" || exit 1; done ); do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
```

### Tails TFC install one-liner

```bash
# ┌───────────────┐
# │ Set variables │
# └───────────────┘
c="tails"                                                                       # Install configuration passed to installer.
# BLAKE2b digest of the signature verification key.
f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"
u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"  # Download URL prefix.
p="pubkey.asc"                                                                  # Public (signature verification) key's file name.
i="install.sh"                                                                  # Installer's file name.
s="${i}.asc"                                                                    # Installer's detached signature.

# ┌──────────────────────────────────┐
# │ Install required system packages │
# └──────────────────────────────────┘
cd "$HOME" &&                                                                   # Switch to the user's home directory.
echo -e '\nLaunching Torsocks. Please wait...\n' &&                             # Print a short status message before the Tor-routed download loop.
until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do                                # Keep trying to download the public key, installer, and detached signature through Tor.
  sleep 1                                                                       # Wait one second between download attempts.
done &&

# ┌───────────────────────────────────────────────────┐
# │ Move files into root-controlled verification path │
# └───────────────────────────────────────────────────┘
sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ &&                     # Copy the files into root-owned /opt. 644 means root=read/write, everyone else=read only.
cd /opt/ &&                                                                     # Switch to /opt so subsequent commands use the installed copies.

# ┌───────────────────────────────────────────────────────┐
# │ Authenticate key, verify installer, and run installer │
# └───────────────────────────────────────────────────────┘
if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then                            # Continue only if the downloaded public key matches the pinned BLAKE2b hash.
  (
    k=$(mktemp -d) &&                                                           # Create an isolated GnuPG home.
    trap 'rm -rf -- "$k"' EXIT &&
    gpg --no-options --batch --homedir "$k" --import "$p" &&                       # Import the key whose digest matched.
    gpg --no-options --batch --homedir "$k" --no-auto-key-import \
      --no-auto-key-retrieve --verify "$s" "$i"                                  # Verify using only the imported key.
  ) &&
  bash "$i" "$c"                                                                # Run the installer with configuration specified at the start of the script.
else                                                                            # Handle the case where the downloaded public key hash does not match.
  echo "ERROR: $p has invalid BLAKE2b digest" >&2
  false
fi                                                                              # End of the verification block.

# ┌───────────┐
# │ One-liner │
# └───────────┘

c="tails"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp -d) && trap 'rm -rf -- "$k"' EXIT && gpg --no-options --batch --homedir "$k" --import "$p" && gpg --no-options --batch --homedir "$k" --no-auto-key-import --no-auto-key-retrieve --verify "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
```

### Fedora dnf-based TFC install one-liner

```bash

# ┌───────────────┐
# │ Set variables │
# └───────────────┘
c="local"                                                                       # Install configuration passed to installer.
f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c661"\
  "1153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"            # Public (signature verification) key's BLAKE2b hash.
u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"  # Download URL prefix.
p="pubkey.asc"                                                                  # Public (signature verification) key's file name.
i="install.sh"                                                                  # Installer's file name.
s="${i}.asc"                                                                    # Installer's detached signature.

# ┌─────────────────────────────────────────────────────┐
# │ Wait until system package manager is no longer busy │
# └─────────────────────────────────────────────────────┘
while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do          # Wait until DNF/RPM is no longer held by another process.
  sleep .5                                                                      # Pause briefly before checking the package manager again.
  echo -ne "\rDNF is busy"                                                      # Rewrite the same status text on the current terminal line.
done &&                                                                         # Continue only after the wait loop has finished successfully.

# ┌──────────────────────────────────┐
# │ Install required system packages │
# └──────────────────────────────────┘
sudo dnf makecache &&                                                           # Refresh DNF repository metadata.
sudo dnf install tor torsocks -y &&                                             # Install Tor and torsocks non-interactively.
sudo systemctl start tor &&                                                     # Start the Tor service for anonymous downloads.
sudo torsocks dnf install wget gnupg2 -y &&                                            # Install wget (over Tor) for non-interactive file downloads.

# ┌───────────────────────────────────┐
# │ Download installer files over Tor │
# └───────────────────────────────────┘
cd "$HOME" &&                                                                   # Switch to the user's home directory.
echo -e '\nLaunching Torsocks. Please wait...\n' &&                             # Print a short status message before the Tor-routed download loop.
until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do                                # Keep trying to download the public key, installer, and detached signature through Tor.
  sleep 1                                                                       # Wait one second between download attempts.
done &&                                                                         # Continue only after all requested files have been downloaded.

# ┌───────────────────────────────────────────────────┐
# │ Move files into root-controlled verification path │
# └───────────────────────────────────────────────────┘
sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ &&                     # Copy the files into root-owned /opt. 644 means root=read/write, everyone else=read only.
cd /opt/ &&                                                                     # Switch to /opt so subsequent commands use the installed copies.

# ┌───────────────────────────────────────────────────────┐
# │ Authenticate key, verify installer, and run installer │
# └───────────────────────────────────────────────────────┘
if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then                            # Continue only if the downloaded public key matches the pinned BLAKE2b hash.
  (
    k=$(mktemp) &&                                                              # Make a temporary keyring.
    trap 'rm -f -- "$k"' EXIT &&                                                 # Remove the keyring when verification finishes.
    gpg --no-options --batch --dearmor < "$p" > "$k" &&                          # Load the pinned public key into the keyring.
    gpgv --keyring "$k" "$s" "$i"                                                 # Verify against that keyring.
  ) &&
  bash "$i" "$c"                                                                # Run the installer with configuration specified at the start of the script.
else                                                                            # Handle the case where the downloaded public key hash does not match.
  echo "ERROR: $p has invalid BLAKE2b digest" >&2
  false
fi                                                                              # End of the verification block.

# ┌────────────┐
# │ One-liners │
# └────────────┘

c="tcb";   f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget gnupg2 -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
c="relay"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget gnupg2 -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
c="local"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget gnupg2 -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
c="dev";   f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget gnupg2 -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
```

### Arch Linux pacman-based TFC install one-liner

```bash

# ┌───────────────┐
# │ Set variables │
# └───────────────┘
c="local"                                                                       # Install configuration passed to installer.
f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c661"\
  "1153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"            # Public (signature verification) key's BLAKE2b hash.
u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"  # Download URL prefix.
p="pubkey.asc"                                                                  # Public (signature verification) key's file name.
i="install.sh"                                                                  # Installer's file name.
s="${i}.asc"                                                                    # Installer's detached signature.

# ┌─────────────────────────────────────────────────────┐
# │ Wait until system package manager is no longer busy │
# └─────────────────────────────────────────────────────┘
while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do     # Wait until pacman is no longer busy managing other packages.
  sleep .5                                                                      # Pause briefly before checking again.
  echo -ne "\rPacman is busy"                                                   # Rewrite the same status text on the current terminal line.
done &&                                                                         # Continue only after the wait loop has finished successfully.

# ┌──────────────────────────────────┐
# │ Install required system packages │
# └──────────────────────────────────┘
sudo pacman -Sy --noconfirm &&                                                  # Refresh the pacman package database.
sudo pacman -S --noconfirm tor torsocks &&                                      # Install Tor and torsocks non-interactively.
sudo systemctl start tor &&                                                     # Start the Tor service for anonymous downloads.
sudo torsocks pacman -S --noconfirm wget gnupg &&                                     # Install wget (over Tor) for non-interactive file downloads.

# ┌───────────────────────────────────┐
# │ Download installer files over Tor │
# └───────────────────────────────────┘
cd "$HOME" &&                                                                   # Switch to the user's home directory.
echo -e '\nLaunching Torsocks. Please wait...\n' &&                             # Print a short status message before the Tor-routed download loop.
until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do                                # Keep trying to download the public key, installer, and detached signature through Tor.
  sleep 1                                                                       # Wait one second between download attempts.
done &&                                                                         # Continue only after all requested files have been downloaded.

# ┌───────────────────────────────────────────────────┐
# │ Move files into root-controlled verification path │
# └───────────────────────────────────────────────────┘
sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ &&                     # Copy the files into root-owned /opt. 644 means root=read/write, everyone else=read only.
cd /opt/ &&                                                                     # Switch to /opt so subsequent commands use the installed copies.

# ┌───────────────────────────────────────────────────────┐
# │ Authenticate key, verify installer, and run installer │
# └───────────────────────────────────────────────────────┘
if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then                            # Continue only if the downloaded public key matches the pinned BLAKE2b hash.
  (
    k=$(mktemp) &&                                                              # Make a temporary keyring.
    trap 'rm -f -- "$k"' EXIT &&                                                 # Remove the keyring when verification finishes.
    gpg --no-options --batch --dearmor < "$p" > "$k" &&                          # Load the pinned public key into the keyring.
    gpgv --keyring "$k" "$s" "$i"                                                 # Verify against that keyring.
  ) &&
  bash "$i" "$c"                                                                # Run the installer with configuration specified at the start of the script.
else                                                                            # Handle the case where the downloaded public key hash does not match.
  echo "ERROR: $p has invalid BLAKE2b digest" >&2
  false
fi                                                                              # End of the verification block.

# ┌────────────┐
# │ One-liners │
# └────────────┘

c="tcb";   f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Sy --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget gnupg && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
c="relay"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Sy --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget gnupg && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
c="local"; f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Sy --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget gnupg && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
c="dev";   f="a8170c9708e0d82d7d68e56100e79a69b2aabaaf741845749a860d4e2293c6611153b5b8f23d5f54331c9deb4e3f0bddcfaed8e767fa1f9d5e561993cf25b9a2"; u="https://raw.githubusercontent.com/MarkusOttela/tfc3/refs/heads/master/install"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Sy --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget gnupg && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then ( k=$(mktemp) && trap 'rm -f -- "$k"' EXIT && gpg --no-options --batch --dearmor < "$p" > "$k" && gpgv --keyring "$k" "$s" "$i" ) && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b digest" >&2; false; fi
```
