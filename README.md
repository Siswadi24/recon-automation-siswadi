# Recon Automation Script

## 📌 Deskripsi Proyek

Recon Automation Script adalah script Bash untuk mengotomasi proses reconnaissance (recon) pada kegiatan ini saya hanya membuat recon hanya 500 domain pertama dikarenakan terlalu lama dan saya hanya ingin mengetahui flow dari reconnaissance jadi tidak memerlukan host yang banyak.

Script ini melakukan:

1. Subdomain enumeration menggunakan **subfinder**
2. Deduplikasi hasil menggunakan **anew**
3. Filtering host aktif menggunakan **httpx**
4. Logging progress dengan timestamp
5. Logging error terpisah (stderr → errors.log)
6. Menampilkan total subdomain unik dan total live hosts

Tujuan utama project ini adalah memahami bagaimana membangun automation dan memahami reconnaissance.

---

## 🛠 Tools yang Digunakan

| Tool | Fungsi |
|------|--------|
| subfinder | Enumerasi subdomain |
| anew | Menghilangkan duplikasi |
| httpx | Mengecek host yang hidup |
| tee | Logging output |
| Bash | Automation scripting |

---

## 📂 Struktur Direktori


```
RECON-AUTOMATION-SISWADI/
├── gambar/
│   ├── allDomains.png
│   ├── live.png
│   └── progress.png
├── input/
│   └── domains.txt
├── logs/
│   ├── errors.log
│   └── progress.log
├── output/
│   ├── all-subdomains.txt
│   └── live.txt
├── scripts/
│   └── recon-auto.sh
├── README.md
└── resume.cfg

```

---

## 🚀 Cara Penggunaan

1. Clone repository:
   ```bash
   git clone https://github.com/Siswadi24/recon-automation-siswadi.git
   cd recon-automation
   ```

2. Buat file `domains.txt` dengan daftar domain target (satu per baris)

3. Jalankan script:
   ```bash
   chmod +x recon.sh
   ./recon.sh
   ```

4. Hasil akan disimpan di:
   - `all-subdomains.txt` (semua subdomain)
   - `live.txt` (host hidup)
   - `errors.log` (log error)
   - `progress.log` (progress recon)

---

## 📜 Contoh Output

```
[+] └─$ ./scripts/recon-auto.sh
[+] [2026-02-11 22:22:10] Recon started
[+] [2026-02-11 22:22:10] Enumerating subdomains for example.com
[+] [2026-02-11 22:22:45] Enumerating subdomains for iana.org
[+] [2026-02-11 22:23:10] Enumerating subdomains for tesla.com
[+] [2026-02-11 22:23:28] Enumerating subdomains for hackthebox.com
[+] [2026-02-11 22:23:46] Enumerating subdomains for openai.com
[+] [2026-02-11 22:24:20] Total unique subdomains: 1707
[+] [2026-02-11 22:24:20] Checking live hosts with httpx
[+] [2026-02-11 22:25:29] Total live hosts: 3
[+] [2026-02-11 22:25:29] Recon finished
```

---

## 📜 Contoh Output Gambar

### Progress Log
![Progress Log](gambar/progress.png)

### All Subdomains Output
![All Subdomains](gambar/allDomains.png)

### Live Hosts Output
![Live Hosts](gambar/live.png)

