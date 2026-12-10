# FINVISTA deployment security checklist

Do not deploy with real or classified financial data until the responsible IT/security authority approves it.

- [ ] Replace the default admin account/password.
- [ ] Set a unique `FINVISTA_SECRET` and protect configuration files.
- [ ] Restrict host firewall access to the authorised internal subnet.
- [ ] Confirm the host is not reachable from public or guest networks.
- [ ] Approve Python packages, OCR binaries, AI model files and their provenance.
- [ ] Scan uploaded files and removable media under local policy.
- [ ] Configure encrypted storage and approved backups.
- [ ] Confirm role permissions with test accounts.
- [ ] Test session expiry, account deactivation and password change procedures.
- [ ] Validate extracted totals against original bills.
- [ ] Review audit-log integrity and retention.
- [ ] Complete threat modelling, vulnerability assessment and security sign-off.
- [ ] Use approved TLS/reverse proxy if LAN traffic carries sensitive credentials/data.
- [ ] Document incident response, recovery and patching procedures.
