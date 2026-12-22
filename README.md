# Nextcloud Private Cloud & ONLYOFFICE Docker Lab (Debian 12)

Implementasi **Nextcloud Private Cloud** di atas Debian 12 (VirtualBox Bridged Adapter) yang dapat diakses lewat Wi-Fi lokal, terintegrasi dengan **ONLYOFFICE Document Server** berbasis Docker pada VM terpisah.

## Arsitektur

| Layanan | Hostname / VM | OS | IP Address | Port |
| :--- | :--- | :--- | :--- | :--- |
| Nextcloud Server | `Mutiatjkt2` | Debian 12 (VirtualBox) | `192.168.1.75` | `80` |
| ONLYOFFICE Docs | `SALMAtjkt2` | Debian 12 (VirtualBox) + Docker | `192.168.1.79` | `8080 -> 80` |

## Cara Menjalankan

1. **VM ONLYOFFICE (`192.168.1.79`)** — masuk ke folder `docker/`, salin `.env.example` menjadi `.env`, isi `JWT_SECRET`, lalu jalankan:
   `docker compose up -d`

2. **VM Nextcloud (`192.168.1.75`)** — cek `trusted_domains` dan aktifkan akses server lokal bila perlu lewat perintah `occ` Nextcloud.

3. **Pengaturan Nextcloud** — buka **Pengaturan -> Administrasi -> ONLYOFFICE**:
   - **ONLYOFFICE Docs address:** `[http://192.168.1.79:8080/](http://192.168.1.79:8080/)`
   - **Server address for internal requests from ONLYOFFICE Docs:** `[http://192.168.1.75/](http://192.168.1.75/)`
   - **Secret key:** samakan dengan `JWT_SECRET`

## Referensi & Bukti

- Artikel lengkap: *(tempel URL artikel Edusoft Center di sini)*
- Dokumentasi kendala: `docs/troubleshooting.md`
- Tangkapan layar: simpan di folder `screenshots/`