# HKK Dashboard — Uppgiftsöversikt

Lösenordsskyddad dashboard för granskning av **847 HKK-uppgifter** (Hem- och konsumentkunskap).

## 🔗 Live URL

**https://hktcr.github.io/HKK-KM/**

## 🔐 Lösenord

Lösenordet finns i filen `.password` (inte versionshanterad).

**Nuvarande lösenord:** `KM2026`

## 📁 Arkitektur

```
hkk-dashboard/
├── index.html          ← Krypterad dashboard (StatiCrypt)
├── dashboard_tasks.js  ← Task-metadata (847 uppgifter)
├── tasks_full_data.js  ← Full task-data med frågor/svar
├── deploy.sh           ← Automatiserat uppdateringsskript
├── .password           ← Lösenord (INTE i git)
└── .gitignore          ← Exkluderar känsliga filer
```

## 🔄 Uppdatering

När du ändrar dashboarden eller genererar ny data:

```bash
cd "$(dirname "$0")"  # eller navigera till denna mapp
./deploy.sh
```

**Skriptet gör:**
1. Kopierar senaste `dashboard.html` från `Teachiq-KM/Analys_HKK_KM/`
2. Kopierar senaste `dashboard_tasks.js` och `tasks_full_data.js`
3. Krypterar med StatiCrypt och lösenordet i `.password`
4. Committar och pushar till GitHub
5. GitHub Pages uppdateras automatiskt inom ~1 minut

## 🛠️ Teknisk info

- **Kryptering:** StatiCrypt (AES-256, klient-side dekryptering)
- **Hosting:** GitHub Pages (gratis, statisk hosting)
- **Repo:** https://github.com/hktcr/HKK-KM

## 📊 Datakälla

Dashboarden hämtar data från:
- `Teachiq-KM/Analys_HKK_KM/dashboard.html` — UI och logik
- `Teachiq-KM/Analys_HKK_KM/dashboard_tasks.js` — Task-metadata
- `Teachiq-KM/Analys_HKK_KM/tasks_full_data.js` — Full fråge/svar-data

## 🆕 Att lägga till nya uppgifter

1. Kör `rebuild_dashboard_v2.py` i `Analys_HKK_KM/` för att uppdatera JS-filerna
2. Kör `./deploy.sh` här för att publicera

---

*Senast uppdaterad: 2026-01-16*
