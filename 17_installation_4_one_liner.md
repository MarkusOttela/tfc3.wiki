
## About the one-liner

When obtaining software online, there is usually a long and complicated PGP verification process where you need to import keys, verify key fingerprints, download the software and its detached signature, verify the software with the signature, and then install the software if everything was okay.

TFC is installed with OS and configuration specific one-liner, a kind of mini-program, that does all the complex steps above for you. It does everything except one thing: You must compare the signature verification key's BLAKE2b fingerprint `b455270ee1abaefd408cd235bdd82749c9ccfd9100ca84de8dce6bc90b632ddfdaac44169d02d2bd7e97f85ec77ef0984b061ed82c5cb36c4eb7414034b03f1d` used in the one-liner with a copy obtained from a trustworthy source, before executing the one-liner. The fingerprint is the root of trust for the entire project.

If you do not have a way to verify the fingerprint, you should at least write it down for [TOFU](https://en.wikipedia.org/wiki/User:Dotdotike/Trust_Upon_First_Use), meaning you will detect an attack if the key fingerprint changes prematurely. The current signature verification key expires on `April 06, 2028`. Your connection will also be protected by GitHub's TLS (which is [excellent](https://www.ssllabs.com/ssltest/analyze.html?d=github.com&s=192.30.255.112&hideResults=on) but not designed against nation-state actors).

For a complete explanation on what the one-liner does, read below.

## Breakdown of the installer one-liner

The article on [installation](17_installation_1_hw_isolated.md) lists four one-liners for the different installation configurations for TFC.

An example of such one-liner is the local test configuration:

    c='local'; f='b455270ee1abaefd408cd235bdd82749c9ccfd9100ca84de8dce6bc90b632ddfdaac44169d02d2bd7e97f85ec77ef0984b061ed82c5cb36c4eb7414034b03f1d'; p='pubkey.asc'; i='install.sh'; s=$i.asc; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install apt-transport-https -y && sudo apt install tor wget -y && sudo systemctl start tor && cd $HOME && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 https://raw.githubusercontent.com/maqp/tfc/master/{$p,$i,$s} -q; do sleep 1; done && sudo mv -f {$p,$i,$s} /opt/ && cd /opt/ && sudo chmod 644 {$p,$i,$s} && sudo chown root {$p,$i,$s} && if b2sum $p | grep -Eo '^\w+' | cmp -s <(echo $f); then gpg --import $p && gpg --verify $s $i && bash $i $c; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi;

One-liner is meant to be quick to copy-and-paste, but in itself, it is quite unreadable. Here are the one-liners for each OS explained in full:

### Debian / Ubuntu apt-based TFC install one-liner

```bash
# ┌───────────────┐
# │ Set variables │
# └───────────────┘
c="local"                                                                       # Install configuration passed to installer.
f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d5"\
  "6ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"            # Public (signature verification) key's BLAKE2b hash.
u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"  # Download URL prefix.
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
sudo torsocks apt install wget -y &&                                            # Install wget (over Tor) for non-interactive file downloads.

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
  gpg --import "$p" &&                                                          # Import the authenticated public key into the user's GnuPG keyring.
  gpg --verify "$s" "$i" &&                                                     # Verify the installer's detached signature against the imported key.
  bash "$i" "$c"                                                                # Run the installer with configuration specified at the start of the script.
else                                                                            # Handle the case where the downloaded public key hash does not match.
  echo "ERROR: $p has invalid BLAKE2b fingerprint"                              # Print an error and refuse to continue with authentication.
fi                                                                              # End of the verification block.

# ┌────────────┐
# │ One-liners │
# └────────────┘

c="tcb";   f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
c="relay"; f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
c="local"; f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
c="dev";   f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi

# ┌────────────────────┐
# │ One-liners (Qubes) │
# └────────────────────┘

c="qsrc"; f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
c="qnet"; f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
c="qdst"; f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while sudo fuser /var/lib/dpkg/lock >/dev/null 2>&1; do sleep .5; echo -ne "\rAPT is busy"; done && sudo apt update && sudo apt install tor torsocks -y && sudo systemctl start tor && sudo torsocks apt install wget -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
```

### Tails TFC install one-liner

```bash
# ┌───────────────┐
# │ Set variables │
# └───────────────┘
c="tails"                                                                       # Install configuration passed to installer.
f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d5"\
  "6ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"            # Public (signature verification) key's BLAKE2b hash.
u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"  # Download URL prefix.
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
  gpg --import "$p" &&                                                          # Import the authenticated public key into the user's GnuPG keyring.
  gpg --verify "$s" "$i" &&                                                     # Verify the installer's detached signature against the imported key.
  bash "$i" "$c"                                                                # Run the installer with configuration specified at the start of the script.
else                                                                            # Handle the case where the downloaded public key hash does not match.
  echo "ERROR: $p has invalid BLAKE2b fingerprint"                              # Print an error and refuse to continue with authentication.
fi                                                                              # End of the verification block.

# ┌───────────┐
# │ One-liner │
# └───────────┘

c="tails"; f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d5""6ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
```

### Fedora dnf-based TFC install one-liner

```bash

# ┌───────────────┐
# │ Set variables │
# └───────────────┘
c="local"                                                                       # Install configuration passed to installer.
f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d5"\
  "6ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"            # Public (signature verification) key's BLAKE2b hash.
u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"  # Download URL prefix.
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
sudo torsocks dnf install wget -y &&                                            # Install wget (over Tor) for non-interactive file downloads.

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
  gpg --import "$p" &&                                                          # Import the authenticated public key into the user's GnuPG keyring.
  gpg --verify "$s" "$i" &&                                                     # Verify the installer's detached signature against the imported key.
  bash "$i" "$c"                                                                # Run the installer with configuration specified at the start of the script.
else                                                                            # Handle the case where the downloaded public key hash does not match.
  echo "ERROR: $p has invalid BLAKE2b fingerprint"                              # Print an error and refuse to continue with authentication.
fi                                                                              # End of the verification block.

# ┌────────────┐
# │ One-liners │
# └────────────┘

c="tcb";   f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
c="relay"; f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
c="local"; f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
c="dev";   f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x dnf >/dev/null 2>&1 || pgrep -x rpm >/dev/null 2>&1; do sleep .5; echo -ne "\rDNF is busy"; done && sudo dnf makecache && sudo dnf install tor torsocks -y && sudo systemctl start tor && sudo torsocks dnf install wget -y && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
```

### Arch Linux pacman-based TFC install one-liner

```bash

# ┌───────────────┐
# │ Set variables │
# └───────────────┘
c="local"                                                                       # Install configuration passed to installer.
f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d5"\
  "6ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"            # Public (signature verification) key's BLAKE2b hash.
u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"  # Download URL prefix.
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
sudo torsocks pacman -S --noconfirm wget &&                                     # Install wget (over Tor) for non-interactive file downloads.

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
  gpg --import "$p" &&                                                          # Import the authenticated public key into the user's GnuPG keyring.
  gpg --verify "$s" "$i" &&                                                     # Verify the installer's detached signature against the imported key.
  bash "$i" "$c"                                                                # Run the installer with configuration specified at the start of the script.
else                                                                            # Handle the case where the downloaded public key hash does not match.
  echo "ERROR: $p has invalid BLAKE2b fingerprint"                              # Print an error and refuse to continue with authentication.
fi                                                                              # End of the verification block.

# ┌────────────┐
# │ One-liners │
# └────────────┘

c="tcb";   f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Sy --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
c="relay"; f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Sy --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
c="local"; f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Sy --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
c="dev";   f="81cef562a04f7864e1ff8fc3ce834964e1d8b65864e63646617fc8c26fe615d56ed75038bc6f2dbbcd5683cd8be698f3f594d2b92a7284fbf9ad20fd9b896c0e"; u="https://raw.githubusercontent.com/maqp/tfc/refs/heads/development/install/"; p="pubkey.asc"; i="install.sh"; s="${i}.asc"; while pgrep -x pacman >/dev/null 2>&1 || pgrep -x pamac >/dev/null 2>&1; do sleep .5; echo -ne "\rPacman is busy"; done && sudo pacman -Sy --noconfirm && sudo pacman -S --noconfirm tor torsocks && sudo systemctl start tor && sudo torsocks pacman -S --noconfirm wget && cd "$HOME" && echo -e '\nLaunching Torsocks. Please wait...\n' && until torsocks wget -T 10 -q ${u}/{$p,$i,$s}; do sleep 1; done && sudo install -o root -g root -m 644 "$p" "$i" "$s" /opt/ && cd /opt/ && if [[ $(b2sum "$p" | cut -d' ' -f1) == "$f" ]]; then gpg --import "$p" && gpg --verify "$s" "$i" && bash "$i" "$c"; else echo "ERROR: $p has invalid BLAKE2b fingerprint"; fi
```
