# King's Raid — Legacy Guide Archive

An offline web guide for **King's Raid** (Vespa, 2017 – early 2025). It collects old community guides on the late-game meta, character builds and raids, plus images of every hero and artifact.

## How to use
### Web (Offline)
Open `index.html` in any browser. It needs no server or internet connection because all images are stored locally.

### Android APK
You can build an offline Android WebView APK (`kings-raid-guide.apk`) using `build-apk.ps1` (requires Java JDK and Android SDK Build-Tools 34 / Platform 34 at `C:\Android`):
```powershell
powershell -ExecutionPolicy Bypass -File build-apk.ps1
```

## Contents (tabs)
| Tab | What's inside |
|---|---|
| Overview | Game history, the three team-building rules, standard team shapes |
| Meta Tier List | S+ / S / A heroes with portraits and class, plus search and Physical/Magic/Universal filters |
| Builds & Gear | Gear stats by role, rune setups, recommended artifacts, what to upgrade first |
| Transcendence | Perk advice for T1–T5, with templates for damage, tank and healer heroes |
| Team Templates | Magic and Physical teams for 4-hero and 8-hero content |
| Raids & Bosses | Dragon Raids (normal and hard), World Bosses 1–3, Guild Conquest |
| Other Content | Tower/Trials, Chapters, Arena, beginner priorities |
| All Heroes | All 101 heroes with portrait, class, Unique Weapon icon and name; click for UW effect and Unique Treasures |
| Artifacts | All 94 artifacts with icons; click for the max-level effect |
| Resources | Links to r/Kings_Raid, the Fandom wiki, Namu Wiki and kingsraid.shodyra.com |

## Files
```
kings-raid-guide/
├── index.html          # the guide (HTML/CSS/JS, no dependencies)
├── data.js             # scraped hero and artifact data (names, classes, UW/UT, effects)
├── scrape.ps1          # re-runnable scraper that rebuilds data.js and images/
├── build-apk.ps1       # builds & signs the offline Android WebView APK
├── android/            # Android WebView wrapper source (Manifest, MainActivity, res/)
├── images/
│   ├── heroes/         # 101 hero portraits   ({id}.png)
│   ├── uw/             # 101 Unique Weapon icons
│   └── artifacts/      # 94 artifact icons
├── LICENSE             # MIT License
├── .gitignore
└── README.md
```
To download everything again: `powershell -ExecutionPolicy Bypass -File scrape.ps1` (existing files are skipped).

## Sources
- Guide text: summaries of web searches over community guides (r/Kings_Raid, the Fandom wiki, fan blogs and tier lists). The original guides were not read in full.
- Images and hero/artifact data: the fan database https://kingsraid.shodyra.com.

## Caveats
- The tier list is a late-game snapshot. The meta changed many times, and the sources don't always agree.
- Raid and build advice is general guidance taken from summaries of old guides. Check exact numbers against the wiki or Reddit archives.
- All game assets © Vespa. This is a personal, non-commercial fan archive.

## License
The project code, HTML/CSS/JS, and build/scraper scripts are licensed under the [MIT License](LICENSE). Game images and data remain the property of Vespa.
