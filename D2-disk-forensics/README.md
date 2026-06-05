# D2 — Disk Image Acquisition & Analysis

![Domain](https://img.shields.io/badge/Domain-DFIR-blue)
![Tools](https://img.shields.io/badge/Tools-dd%20%7C%20sha256sum%20%7C%20foremost%20%7C%20strings-lightgrey)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen)

## 📌 Objective
Perform forensically sound disk image acquisition, verify integrity via hash
verification, and recover deleted files — mirroring real-world DFIR workflow.

## 🛠️ Tools Used
| Tool | Purpose |
|------|---------|
| `dd` | Bit-by-bit forensic image acquisition |
| `sha256sum` | Image integrity verification |
| `foremost` | File carving from disk image |
| `strings` | Deleted text recovery from raw image |
| `mkfs.ext4` | Simulated suspect disk creation |

## 🧪 Lab Setup
- OS: Kali Linux
- Suspect disk: 50MB virtual disk (ext4)
- Forensic image: bit-for-bit copy via dd
- Evidence planted: secret.txt, passwords.txt, todo.txt
- Evidence deleted: secret.txt, todo.txt (simulating suspect activity)

## ⚙️ How It Works
1. Created a virtual suspect disk using `dd` and formatted with ext4
2. Planted evidence files simulating suspect activity
3. Deleted files to simulate evidence destruction
4. Acquired forensic image using `dd` with noerror,sync flags
5. Verified image integrity — SHA256 hashes matched ✅
6. Recovered deleted text using `strings` — all deleted content retrieved ✅

## 🔍 Key Findings
```
Secret meeting at 10pm     ← DELETED — RECOVERED ✅
Delete this file later     ← DELETED — RECOVERED ✅
Password: admin123         ← Present in image ✅
```

## 🔑 Key DFIR Concepts Demonstrated
- Forensic imaging (chain of custody)
- Hash-based evidence verification
- Deleted file recovery
- Raw disk analysis with strings
- Evidence admissibility principles


