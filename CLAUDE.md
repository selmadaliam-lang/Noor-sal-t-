# CLAUDE.md - Guide IA pour Yaqeen Pro

> Ce fichier fournit le contexte et les directives pour les assistants IA travaillant sur ce dépôt.

## Aperçu du Projet

**Nom:** Yaqeen Pro
**Plateforme:** iOS (iPhone + Apple Watch)
**Langage:** Swift / SwiftUI
**Statut:** Phase 1 - Châssis

Application iOS de suivi de prière utilisant le capteur de proximité pour détecter les Sujuds (prosternations) et compter les Rakaats automatiquement.

---

## Feuille de Route

| Phase | Objectif | État |
|-------|----------|------|
| 1. Châssis | Moteur de détection (proximité, comptage Rakaats, haptique) | 🔄 En cours |
| 2. Moteur | Mentor Audio (AVFoundation, Smart Ducking) | ⏳ À faire |
| 3. Connectivité | Écosystème Apple (WatchConnectivity, ActivityKit) | ⏳ À faire |
| 4. Carrosserie | UI Premium & App Store (design OLED, animations) | ⏳ À faire |

---

## Structure du Projet

```
Yaqeen/
├── Sources/
│   ├── Core/              # Logique métier principale
│   ├── Managers/          # Gestionnaires (Proximité, Audio, etc.)
│   │   └── ProximityManager.swift
│   └── Views/             # Vues SwiftUI
└── Resources/             # Assets, sons, localisations
```

---

## Protocole d'Économat (Règles de Fer)

### Utilisation de l'IA

1. **Mode No-Explore:** Ne pas scanner tout le projet. Travailler uniquement sur le fichier concerné.
2. **Validation avant exécution:** Montrer les commandes avant de les lancer.
3. **IA ciblée:** Réserver l'IA pour les algorithmes complexes (détection de mouvement, audio).

### Économie de Tokens

- Code manuel pour les tâches simples
- IA uniquement pour la logique complexe
- Requêtes courtes et précises

---

## Conventions de Code Swift

### Principes

- **Performance:** Utiliser les notifications système (0% batterie)
- **Haptique:** Retour vibratoire discret pour validation
- **Combine:** Utiliser `@Published` pour la réactivité

### Style

```swift
// Bon: Notifications système efficaces
NotificationCenter.default.addObserver(...)

// Bon: Feedback haptique discret
let generator = UIImpactFeedbackGenerator(style: .medium)
generator.impactOccurred()
```

---

## Fichiers Importants

| Fichier | Rôle |
|---------|------|
| `ProximityManager.swift` | Détection Sujud via capteur proximité |
| `CLAUDE.md` | Guide IA (ce fichier) |

---

## Logique Métier

### Détection des Rakaats

- **1 Rakaat = 2 Sujuds** (à implémenter)
- Capteur de proximité détecte front proche de l'écran
- Vibration haptique à chaque validation
- Anti-faux positifs (différencier Sujud vs passage de main accidentel)

### États du Capteur

```
Éloigné → Proche = Début Sujud
Proche → Éloigné = Fin Sujud → Incrémenter compteur
```

---

## Directives IA

### À Faire

- Lire les fichiers avant modification
- Suivre les patterns existants
- Changements minimaux et ciblés
- Messages de commit clairs
- Mettre à jour CLAUDE.md si changements significatifs

### À Ne Pas Faire

- Ne pas ajouter de fonctionnalités non demandées
- Ne pas refactoriser inutilement
- Ne pas scanner tout le projet (Mode No-Explore)
- Ne pas créer de fichiers superflus

---

## Build & Tests

```bash
# Ouvrir dans Xcode
open Yaqeen.xcodeproj

# Build (Cmd+B dans Xcode)
xcodebuild -scheme Yaqeen -sdk iphonesimulator build

# Tests
xcodebuild test -scheme Yaqeen -sdk iphonesimulator
```

---

## Journal des Modifications

| Date | Changement |
|------|------------|
| 2026-02-06 | Mise à jour pour projet Yaqeen Pro |
| 2026-02-06 | Ajout ProximityManager.swift (Phase 1) |
| 2026-01-30 | CLAUDE.md initial créé |

---

*Mis à jour au fur et à mesure de l'évolution du projet.*
