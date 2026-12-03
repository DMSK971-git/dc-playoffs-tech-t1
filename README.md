# Tech T1 · Activ’Action
DC Playoffs B3 · J1 · Scénario 2 : modernisation ciblée, outils existants conservés, amélioration de Co-Explo et de la visibilité SEO/GEO, puis création d’Activ’Action Pilot.

| Dossier | Contenu |
|---|---|
| [presentation/](presentation/) | Présentation, PDF de secours, plan d’action et guide de réutilisation existants |
| [docs/cartographie/](docs/cartographie/) | D01, synthèse publique des flux |
| [docs/cahier-des-charges/](docs/cahier-des-charges/) | D02 contraintes et D03 budget prévisionnel |
| [docs/architecture/](docs/architecture/) | D04, architecture de la démo et conditions de mise en service |
| [sites/](sites/) | Portail GitHub Pages et entrées des prototypes .org/.co |
| [co-explo/](co-explo/) | Prototype HTML et kit de reprise dans Joomla |
| [activaction-pilot/](activaction-pilot/) | Démo cliquable de Pilot sur données fictives, sans code de production |
| [tests/](tests/) | Plan de recette et cas attendus, pas un relevé de tests exécutés |

## Démonstrations sur GitHub Pages

Le portail assemble les trois pages et les images de `maquettes-activaction.zip` ainsi qu’Activ’Action Pilot. Le ZIP original est inchangé. Le formulaire ne transmet ni ne conserve de données, et les chiffres de Pilot sont fictifs. L’espace .co n’est pas inclus dans le ZIP livré.

| Démo | Route du portail |
|---|---|
| Portail Tech T1 | `/` |
| Accueil et ateliers | `/maquettes/maquette-accueil-activaction.html` |
| Co-Explo | `/maquettes/maquette-co-explo.html` |
| Pré-inscription simulée | `/maquettes/maquette-formulaire-co-explo.html` |
| Activ’Action Pilot | `/activaction-pilot/` |

Lancer `bash tests/build-pages.sh` pour assembler le portail dans un dossier temporaire. Pour publier : **Settings → Pages → GitHub Actions**, puis **Actions → Démonstrations Tech T1 · GitHub Pages → Run workflow** sur `main` avec **publish** activé. Les rapports, présentations et données privées ne font pas partie du site publié.

## Règles du dépôt public
Uniquement documentation partageable et démonstrations fictives. Ne jamais déposer de données de participants, d’exports réels, de clés ou jetons, de fichiers de configuration secrets, de carnet personnel ni de rapport interne détaillé. Le code de production et ses intégrations restent hors de ce dépôt ; tout dépôt de production doit être privé.
