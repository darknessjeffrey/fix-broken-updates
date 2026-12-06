# fix-broken-updates

## The problem
System updates fail with apt/dpkg errors ("dpkg was interrupted", "unmet dependencies", ...), and you don't know the right order of commands to fix them.

## What it does
Runs the standard repair sequence in the right order:
1. Reconfigures interrupted packages (`dpkg --configure -a`)
2. Updates package lists, fixing missing files
3. Fixes broken dependencies (`apt-get install -f`)
4. Removes unneeded packages
5. Clears the package cache

## Requirements
- Debian / Ubuntu (or any apt-based distro)
- `sudo`

## Usage
```bash
chmod +x fix-apt.sh
./fix-apt.sh
```

Then try updating again:
```bash
sudo apt-get update && sudo apt-get upgrade
```

## License
MIT
