# Security Policy

## Supported Versions

Only v3.0.0 and newer receive security fixes.

| Version | Supported          |
| ------- | ------------------ |
| 3.0.x and newer | :white_check_mark: |
| < 3.0   | :x:                |

If you're on an older release, please upgrade before reporting a problem.

## Reporting a Vulnerability

Please **don't open a public issue** for security problems. Report them privately through GitHub: go to the repository's **Security** tab and choose **Report a vulnerability**.

Include:

- The NanoCore version and your operating system
- The command and flags you ran
- Steps to reproduce the problem
- What an attacker could do with it

Don't attach firmware dumps, disk images or anything containing personal data.

## What to Expect

NanoCore is a hobby project, so these are goals rather than guarantees:

- A reply within 7 days
- An update at least every 14 days while the report is open

If the report is accepted, we'll work on a fix, release it, and credit you if you'd like. If it's declined, we'll explain why.

## Known Security Considerations

- **USB sync (`--usb`)** starts a USB/IP server on TCP port 3240. It listens on all network interfaces and has no authentication, so other devices on your network may be able to read or change the emulated iPod's disk. Only use it on a network you trust, or block the port with a firewall.
- **Firmware and disk images** run or are parsed by NanoCore. Only use files from sources you trust.
