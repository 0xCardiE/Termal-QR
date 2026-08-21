# Termal-QR

Public Easy Pair scripts for [Termal](https://github.com/0xCardiE/Termal).

Termal is a tmux-first phone client for coding agents. Easy Pair does **not**
talk to a Termal cloud. You run this once on a Mac or Linux box you already
own: it prints a QR, the phone POSTs only an SSH public key, that key is
appended to `~/.ssh/authorized_keys`, and the script exits.

## Run on the host

Copy this from the Termal app (or paste it yourself):

```bash
curl -fsSL https://raw.githubusercontent.com/0xCardiE/Termal-QR/main/pair.sh | bash
```

Needs `curl` and `python3` from the OS — no pip, no brew. The listener waits
up to 3 minutes. Treat the QR like a temporary access token.

## Files

- `pair.sh` — tiny wrapper the phone copies
- `termal-pair.py` — one-shot HTTP listener + terminal QR (Python stdlib only)

Override the Python download URL if you host a fork:

```bash
TERMAL_PAIR_URL=https://example.com/termal-pair.py bash pair.sh
```
