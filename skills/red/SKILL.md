---
name: red
description: "Entry point for the claude-red offensive-security library (SnailSploit/claude-red): methodology skills for authorized penetration testing, bug bounty, CTF and security research across web, API, auth, Active Directory, cloud, mobile, IoT, wireless, exploit development, fuzzing, recon, privilege escalation, containers/k8s, CI/CD and red-team tradecraft. Use only when the user types /red, optionally with a topic such as /red sqli or /red ad."
disable-model-invocation: true
---

# Red (claude-red offensive security)

A library of 76 offensive-security methodology skills, installed under this folder at `skills/<name>/SKILL.md`. None auto-loads: this router is the only entry point, so offensive methodology never activates on a stray trigger word.

## Authorization gate — every time

Before running any sub-skill, confirm scope in one line: **which target, and under what authorization** (a signed pentest/engagement, a bug-bounty program that includes this asset, a CTF, a lab you own, or security research on your own systems). If the user hasn't said, ask once and wait. Keep output to the named target and scope. Do not help pivot to systems outside it.

Decline specific requests that are destructive, denial-of-service, mass/untargeted, or aimed at real third parties without authorization, even while running a sub-skill.

## How to run

- `/red <topic> [args]` → find the best match under `skills/` and follow its SKILL.md as the methodology for the authorized target. Topics map loosely: `sqli, xss, ssrf, ssti, xxe, idor, rce, deserialization, file-upload, graphql, request-smuggling, race-condition, waf-bypass, business-logic, open-redirect, parameter-pollution` (web); `jwt, oauth` (auth); `ad, netexec` (Active Directory); `api-security, api-abuse`; `cloud, container-escape, k8s, cicd-pipeline, cicd-secrets`; `mobile, iot`; `wifi, wifi-recon, wpa2, wpa3, wpa-enterprise, wps, evil-twin, krack, bluetooth-ble, bluetooth-classic, zigbee, z-wave, lorawan` (wireless); `exploit-dev, crash-analysis, mitigations, toctou, basic-exploitation`; `fuzzing, vuln-classes, bug-identification`; `osint, osint-methodology` (recon); `linux-privesc, windows-privesc`; `crypto-attacks, tls-attacks`; `lateral-movement, c2-frameworks, shellcode, edr-evasion, keylogger-arch, initial-access, advanced-redteam, anti-forensics, persistence, data-exfiltration, windows-boundaries, windows-mitigations` (infra/post-ex — authorized engagements only); `phishing, social-engineering`; `ai-security`; `network-attacks`; `reporting, fast-checking` (utility).
- `/red` alone → list the categories above and ask for the target and authorization.
- Pick the single closest skill; if two fit, name both and ask which.

## Not installed

Three items from the upstream repo were left out because they map to categories that are off-limits regardless of engagement: `offensive-supply-chain` and `offensive-dependency-confusion` (supply-chain compromise) and `offensive-deauth-disassoc` (denial-of-service). If a sanctioned engagement genuinely requires one, describe the authorization and I'll reconsider that specific item with you.
