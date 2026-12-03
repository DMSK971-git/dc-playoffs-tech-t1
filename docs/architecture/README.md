# D04 · Activ’Action Pilot, architecture publique
Spécification cible, **non déployée**. La démo fonctionne avec des données fictives et sans connexion réelle. La production, à valider séparément, commence par des agrégats autorisés.

1. Sources : SEO (impressions et clics), tests GEO documentés, inscriptions et prescripteurs si les volumes sont mesurables.
2. Ingestion : export CSV agrégé d’abord, validation des colonnes et dates, dédoublonnage par clé agrégée. API en lecture seule et côté serveur seulement après autorisation.
3. Pilot : vue d’ensemble, SEO, GEO, conversion, prescripteurs, journal des actions et export de rapports. Aucune écriture vers les systèmes sources.
4. Production, hors de ce dépôt : comptes nominatifs, rôles bornés, MFA, secrets côté serveur, sauvegarde et procédure d’incident. Contrôler les petits effectifs et réexaminer les accès avant connexion.

**Mesures** : CTR = clics / impressions ; GEO = réponses valides citant l’association / réponses valides, avec vérification distincte de l’exactitude ; conversion = inscrits / comptes créés pour la même cohorte et fenêtre, sinon « non mesuré ». Aucun suivi individuel ni profilage. Démo déterministe ; extensions IA seulement après validation et sur contenus publics sans données de participants.

Voir [l’espace Pilot](../../activaction-pilot/) et [la recette prévue](../../tests/).
