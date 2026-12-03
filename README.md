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

Pour visualiser Co-Explo, télécharger puis ouvrir `co-explo/index.html` dans un navigateur. Aucun site officiel n’a été modifié. Le prototype ne recueille aucune donnée ; ses liens renvoient vers le site de l’association.

## Démonstrations sur GitHub Pages
GitHub Pages remplace Vercel pour les prototypes statiques. Les sites officiels et Joomla ne changent pas. Les entrées .org, Ateliers et .co sont **provisoires** ; les maquettes Co-Explo et Pilot sont disponibles. Pilot n’est connecté à aucun service de production.

| Page | Fichier source | Route du portail |
|---|---|---|
| Portail | `sites/index.html` | `/` |
| Landing .org | `sites/activaction-org/index.html` | `/activaction-org/` |
| Ateliers | `sites/activaction-org/ateliers/index.html` | `/activaction-org/ateliers/` |
| Prototype .co | `sites/activaction-co/index.html` | `/activaction-co/` |
| Co-Explo | `co-explo/index.html` | `/co-explo/` |
| Pilot | `activaction-pilot/index.html` | `/activaction-pilot/` |

Lancer `bash tests/build-pages.sh` pour assembler le portail dans un dossier temporaire, puis ouvrir le `index.html` produit. Pour publier : dans **Settings → Pages**, sélectionner **GitHub Actions**, puis lancer **Démonstrations Tech T1 · GitHub Pages** depuis **Actions** sur `main` avec **publish** activé. Par défaut, le workflow assemble seulement les pages et ne déclenche pas de déploiement. Seuls les fichiers listés dans le script sont destinés à Pages ; les rapports, les présentations et le code de production n’y sont pas copiés.

## Règles du dépôt public
Uniquement documentation partageable et démonstrations fictives. Ne jamais déposer de données de participants, d’exports réels, de clés ou jetons, de fichiers de configuration secrets, de carnet personnel ni de rapport interne détaillé. Le code de production et ses intégrations restent hors de ce dépôt ; tout dépôt de production doit être privé.
