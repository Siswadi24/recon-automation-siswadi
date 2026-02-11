# Recon Automation Script

## Deskripsi
Project ini adalah automation recon menggunakan Bash script untuk kebutuhan bug bounty dan penetration testing.  
Script akan melakukan subdomain enumeration, deduplikasi hasil, pengecekan host hidup, serta logging yang rapi dan terpisah.

## Tools yang Digunakan
- subfinder
- httpx
- anew
- tee

## Setup Environment

### Menggunakan pdtm (disarankan)
```bash
go install github.com/projectdiscovery/pdtm/cmd/pdtm@latest
pdtm install subfinder httpx
