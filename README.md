# King's Raid — Legacy Guide Archive (Web)

An offline web guide for **King's Raid** (Vespa, 2017 – early 2025). It collects old community guides on the late-game meta, character builds, and raids, plus portraits and icons for every hero and artifact.

## How to Use
- **Offline:** Open `index.html` in any browser. No server or internet connection is required because all images and data are stored locally.
- **GitHub Pages:** Host this folder directly as a static site.

## Contents
| Section | What's inside |
|---|---|
| Overview | Game history, the three team-building rules, standard team shapes |
| Meta Tier List | S+ / S / A heroes with portraits and class, plus search and Physical/Magic/Universal filters |
| Builds & Gear | Gear stats by role, rune setups, recommended artifacts, upgrade priority |
| Transcendence | Perk advice for T1–T5, with templates for damage, tank, and healer heroes |
| Team Templates | Magic and Physical teams for 4-hero and 8-hero content |
| Raids & Bosses | Dragon Raids (normal and hard), World Bosses 1–3, Guild Conquest |
| Other Content | Tower/Trials, Chapters, Arena, beginner priorities |
| All Heroes | All 101 heroes with portrait, class, Unique Weapon icon and name; click for UW effect and Unique Treasures |
| Artifacts | All 94 artifacts with icons; click for max-level effect |
| Data & Guide Sources | Footer popup linking to `kingsraid.shodyra.com`, `r/Kings_Raid`, Fandom Wiki, Namu Wiki, tier lists, and YouTube |

## Files
```
web/
├── index.html      # Single-page guide (HTML/CSS/JS, no external dependencies)
├── data.js         # Scraped hero and artifact data (names, classes, UW/UT, effects)
├── scrape.ps1      # Re-runnable PowerShell scraper that rebuilds data.js and images/
├── images/
│   ├── heroes/     # 101 hero portraits ({id}.png)
│   ├── uw/         # 101 Unique Weapon icons
│   └── artifacts/  # 94 artifact icons
├── LICENSE         # MIT License
├── .gitignore
└── README.md
```

To re-download assets (existing files are skipped):
```powershell
powershell -ExecutionPolicy Bypass -File scrape.ps1
```

## Sources & Caveats
- **Guide text:** Synthesized from search summaries of old community guides (`r/Kings_Raid`, Fandom wiki, fan blogs, and tier lists).
- **Images & item data:** Scraped from [kingsraid.shodyra.com](https://kingsraid.shodyra.com/).
- **Assets:** All game assets © Vespa. This is a personal, non-commercial fan archive.

## License
The web code, HTML/CSS/JS, and scraper script are licensed under the [MIT License](LICENSE). Game images and data remain the property of Vespa.
