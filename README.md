<div align="center">

<!-- Animated Wave Header -->
<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:07080A,35:1F1638,70:4C2A09,100:07080A&height=210&section=header&text=Subtitle%20Animation&fontSize=54&fontColor=F5C518&fontAlignY=38&desc=Karaoke%20%E2%80%A2%20Lyrics%20Sync%20%E2%80%A2%20AGSL%20Shaders%20for%20Krypton%20Player&descSize=18&descAlignY=60&descColor=E5E7EB&animation=fadeIn" alt="Subtitle Animation Header" />

<!-- Animated Karaoke-Style Typing Tagline -->
<a href="https://github.com/RoxyBasicNeedBot/krypton-subtitle-animation">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=700&size=20&duration=2600&pause=900&color=F5C518&center=true&vCenter=true&width=720&lines=Smooth+left-to-right+karaoke+sweeps+for+every+word;Word+Pop+%E2%80%A2+Stage+Glow+%E2%80%A2+Typewriter+%E2%80%A2+Cinema+Clean;Built+with+validated+AGSL+shaders+%26+ASS+templates;Designed+exclusively+for+Krypton+Player" alt="Animated Typing Tagline" />
</a>

<br />

<!-- Status & Metadata Badges -->
<p>
  <img src="https://img.shields.io/badge/Krypton_Player-Module_v1.0.0-F5C518?style=for-the-badge&logo=android&logoColor=07080A&labelColor=12141C" alt="Version" />
  <img src="https://img.shields.io/badge/Category-Subtitles-38BDF8?style=for-the-badge&labelColor=12141C" alt="Category" />
  <img src="https://img.shields.io/badge/Shaders-AGSL_3x-A78BFA?style=for-the-badge&labelColor=12141C" alt="AGSL Shaders" />
  <img src="https://img.shields.io/badge/License-All_Rights_Reserved-EF4444?style=for-the-badge&labelColor=12141C" alt="Proprietary License" />
</p>

<!-- Module Banner Preview -->
<img src="module/images/banner.png" alt="Subtitle Animation Banner" width="100%" />

</div>

---

## ✨ Overview

<table>
  <tr>
    <td width="112" align="center">
      <img src="module/images/icon.png" width="88" height="88" alt="Subtitle Animation Icon" />
    </td>
    <td>
      <strong>Subtitle Animation</strong> is an official-style <strong>Subtitles</strong> module pack crafted for <strong>Krypton Player</strong>. Inspired by modern karaoke & live-lyric displays, it packages <strong>6 animation style presets</strong>, <strong>24 grouped customization controls</strong>, <strong>3 GPU-safe AGSL stage shaders</strong>, and ready-to-use <strong>ASS karaoke timing templates</strong>—all bundled with matching icon, banner, and dark obsidian cinema aesthetics.
    </td>
  </tr>
</table>

---

## 🎬 Animation Presets Included

| Preset | Style ID | Motion Feel | Highlight Behavior |
| :--- | :--- | :--- | :--- |
| **Karaoke Sweep** | `karaoke_wipe` | Smooth left-to-right / center-out color wipe | `\kf` progressive word fill |
| **Word Pop** | `word_pop` | Crisp spring scale bounce on active syllable | `\k` + `114%` scale pop |
| **Smooth Fade** | `fade_line` | Gentle vertical lift & cross-fade | `\fad(180,180)` soft transitions |
| **Stage Glow** | `neon_glow` | Luminous karaoke sweep with outer bloom | `\kf` + `\blur3` warm halo |
| **Live Typewriter** | `typewriter` | Rapid sequential glyph reveal | `\k` + crisp fade-out |
| **Classic Cinema** | `cinema_clean` | Minimal distraction-free theatre motion | Clean subtle outline & shadow |

---

## 🎛️ 24 Grouped Controls

- **Karaoke Animation** — Animation Style, Active Word Highlight (Gold, Cyan, Rose, Green, Violet, White), Sweep Direction, Word Bounce, Stage Glow Intensity, Transition Speed
- **Typography & Layout** — Subtitle Font Style, Text Scale, Alignment, Screen Position, Preview Next Line, Keep Previous Line, Inactive Line Opacity, Bilingual Dual Lines
- **Stage Backdrop & Outline** — Backdrop Shader, Frosted Lyric Pill, Progressive Blur, Outline Thickness, Drop Shadow Depth, Pill Corner Radius
- **Timing & ASS Rules** — Lead-in Offset (`ms`), Honor Embedded ASS Tags (`\kf`, `\k`, `\fad`), Smart SRT Word Sweep, Custom ASS Override Prefix

---

## ⚡ AGSL Stage Shaders

All shaders inside `module/shaders/` pass Krypton Player's `ShaderSecurityGuard` static checks (no directives, no unbounded loops, zero `pow(negative, ...)` or reversed `smoothstep` calls):

| Shader | Role | Preview Support |
| :--- | :--- | :--- |
| `mesh_backdrop.agsl` | Animated Aurora Mesh with drifting gold, violet & cyan stage glow | Live API 33+ Backdrop Preview |
| `karaoke_backdrop.agsl` | Bass-reactive Karaoke Stage Pulse with sweep beam & harmonic wave lines | Live API 33+ Backdrop Preview |
| `subtitle_glass.agsl` | Frosted obsidian liquid-glass lyric pill with warm accent rim refraction | Glass Shader Binding |

---

## 📦 Install in Krypton Player

### Option A — Import from GitHub URL
1. Open **Krypton Player → Hub → Modules → Add from URL**.
2. Paste this repository link:
   ```text
   https://github.com/RoxyBasicNeedBot/krypton-subtitle-animation.git
   ```
3. Review the preview (icon, banner, flairs, options & shader check) and tap **Install**.

### Option B — Import `.zip` File
1. Download [`Krypton-Player-Subtitle-Animation.zip`](./Krypton-Player-Subtitle-Animation.zip) to your device (e.g. `Downloads`).
2. Open **Krypton Player → Hub → Modules → Add from file**.
3. Select `Krypton-Player-Subtitle-Animation.zip` and confirm install.

---

## 🗂️ Repository Layout

```text
krypton-subtitle-animation/
├── Krypton-Player-Subtitle-Animation.zip   # Ready-to-import module package
├── build.ps1                               # Windows ZIP builder
├── build.sh                                # Linux / macOS ZIP builder
├── LICENSE                                 # Proprietary — All Rights Reserved
├── README.md
└── module/
    ├── manifest.json                       # Identity, theme, colors, glass, 24 options & page groups
    ├── images/
    │   ├── icon.png                        # 512×512 RGB PNG module icon
    │   └── banner.png                      # 1600×684 RGB PNG wide banner
    ├── shaders/
    │   ├── mesh_backdrop.agsl              # Aurora Mesh backdrop shader
    │   ├── karaoke_backdrop.agsl           # Karaoke Stage Pulse shader
    │   └── subtitle_glass.agsl             # Frosted pill glass shader
    └── presets/
        ├── karaoke_styles.json             # 6 declarative ASS karaoke presets
        └── sample_karaoke.ass              # Demo karaoke subtitle track (\kf + upcoming dim line)
```

---

## 🛠️ Rebuilding the Package (Owner Only)

```powershell
# Windows (PowerShell)
.\build.ps1
```

```bash
# Linux / macOS
./build.sh
```

> Replace `module/images/icon.png` (`512×512`) or `module/images/banner.png` (`1600×684`) before running the build script to update the packaged artwork.

---

## ℹ️ Current Runtime Status

In **Krypton Player**, this module appears on the dedicated **Subtitles** shelf with its full icon, wide banner, flairs, 24 grouped karaoke options, shader validation, and live animated AGSL backdrop previews inside **Module Detail**. Live playback subtitle animation inside `mpv`/`libass` currently follows `PlayerPreferences` until the player runtime is connected to active `SUBTITLES` modules; the bundled `presets/karaoke_styles.json` and `presets/sample_karaoke.ass` provide ready-to-use ASS templates right away.

---

## 🔒 License & Copyright

**Copyright © 2026 RoxyBasicNeedBot (Krypton Player). All Rights Reserved.**

This repository and everything inside it are **proprietary**. No copying, cloning for redistribution, modifying, re-uploading, extracting assets/shaders/presets, sublicensing, or commercial use is permitted without prior written permission from the copyright holder. Personal, unmodified import into Krypton Player is permitted.

See [`LICENSE`](./LICENSE) for the full legal terms.

<div align="center">

<!-- Animated Footer Wave -->
<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:07080A,50:1F1638,100:07080A&height=110&section=footer" alt="Footer Wave" />

</div>
