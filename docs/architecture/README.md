# D04 · Activ’Action Pilot, architecture publique
Spécification cible, **non déployée**. La démo fonctionne avec des données fictives et sans connexion réelle. La production, à valider séparément, commence par des agrégats autorisés.

1. Sources : SEO (impressions et clics), tests GEO documentés, inscriptions et prescripteurs si les volumes sont mesurables.
2. Ingestion : export CSV agrégé d’abord, validation des colonnes et dates, dédoublonnage par clé agrégée. API en lecture seule et côté serveur seulement après autorisation.
3. Pilot : vue d’ensemble, SEO, GEO, conversion, prescripteurs, journal des actions et export de rapports. Aucune écriture vers les systèmes sources.
4. Production, hors de ce dépôt : comptes nominatifs, rôles bornés, MFA, secrets côté serveur, sauvegarde et procédure d’incident. Contrôler les petits effectifs et réexaminer les accès avant connexion.

**Mesures** : CTR = clics / impressions ; GEO = réponses valides citant l’association / réponses valides, avec vérification distincte de l’exactitude ; conversion = inscrits / comptes créés pour la même cohorte et fenêtre, sinon « non mesuré ». Aucun suivi individuel ni profilage. Démo déterministe ; extensions IA seulement après validation et sur contenus publics sans données de participants.

Voir [l’espace Pilot](../../activaction-pilot/) et [la recette prévue](../../tests/).


1. Les mots à connaître
Visite : une personne qui ouvre la page Co-Explo.
Demande de session : une personne qui envoie le formulaire pour recevoir les
prochaines sessions. Ce n’est pas une place réservée : l’équipe la rappelle ensuite.
Réunion d’information : un temps pour découvrir le programme avant de s’engager.
Début du programme : la personne est venue au premier jour de Co-Explo.
Canal : le chemin par lequel la personne est arrivée sur la page (par exemple une
recherche Google, le site d’un partenaire ou la newsletter).
Citation par une IA : un assistant IA (ChatGPT, Gemini, Perplexity, Copilot) mentionne
Activ’Action quand on lui pose une question sur la recherche d’emploi, sans lui donner
le nom de l’association.


2. Les cinq écrans
Le menu est à gauche sur ordinateur, en haut sur téléphone.
Vue d’ensemble
À quoi ça sert : voir l’essentiel en une minute.
Ce qu’on y voit :
Page 1 of 4
Quatre chiffres sur les 30 derniers jours : visites de la page Co-Explo, demandes de
session, inscrits aux réunions d’information, questions où une IA cite Activ’Action.
Une pastille verte avec la variation par rapport au mois précédent.
Une courbe des visites sur six mois.
Trois constats rédigés dans « À retenir ».
Comment lire : un chiffre qui monte est une bonne nouvelle, un chiffre qui baisse mérite
un coup d’œil à l’écran correspondant. Exemple : si les visites montent mais pas les
demandes, allez voir l’écran Inscriptions.
Inscriptions
À quoi ça sert : comprendre où les gens s’arrêtent entre la visite de la page et le début du
programme.
Ce qu’on y voit : cinq étapes, du plus large au plus étroit.
1. Visites de la page
2. Clic sur « réunion d’information » ou « demander une session »
3. Formulaire envoyé
4. Rappelés par l’équipe
5. Début du programme
Pour chaque étape, le nombre de personnes et le pourcentage de l’étape précédente. Une
pastille Plus forte chute signale l’endroit où l’on perd le plus de monde.
Comment lire : il est normal de perdre du monde à chaque étape. Ce qui compte, c’est une
étape qui perd beaucoup plus que les autres. Dans la maquette, c’est le passage du clic à
l’envoi du formulaire : c’est la première piste pour simplifier l’inscription.
À savoir : « formulaire envoyé » et « début du programme » sont comptés séparément, car
une demande ne garantit pas une place.
D’où viennent les gens
À quoi ça sert : savoir quels canaux amènent des personnes, et lesquels amènent les plus
intéressées.
Ce qu’on y voit : pour chaque canal, le nombre de visites, le nombre de demandes de
session, la part de demandes (demandes divisées par visites) et une barre qui représente
cette part.
Comment lire : ne regardez pas seulement le canal qui amène le plus de visites. Un canal
avec peu de visites mais une forte part de demandes, comme les sites partenaires dans la
maquette, vaut la peine d’être développé : chaque visiteur y est plus susceptible de
Page 2 of 4
s’inscrire.
Visibilité sur le web et les IA
À quoi ça sert : vérifier que les assistants IA parlent bien d’Activ’Action, et disent des
choses exactes.
Ce qu’on y voit : une liste de questions posées chaque mois à des IA, sans nommer
l’association (par exemple celle d’un prescripteur qui cherche un programme collectif).
Pour chaque question, deux colonnes : avant la refonte de la page, et 30 jours après.
Quatre états possibles :
Citée, infos exactes : tout est bon.
Citée, infos à corriger : l’IA nous mentionne, mais le public, la durée ou le lien est faux.
À traiter en priorité.
Non citée : l’IA ne mentionne pas Activ’Action pour cette question.
Pas encore testé : la question n’a pas été posée ce mois-ci.
Comment lire : être citée ne suffit pas. Un lien faux ou une durée inventée peut faire
perdre des inscrits. Si un état « infos à corriger » apparaît, on vérifie la page Co-Explo et la
FAQ.
Rapports et accès
À quoi ça sert : garder une trace mensuelle et savoir qui voit quoi.
Ce qu’on y voit : un résumé du mois en quelques phrases, deux boutons (rapport en PDF,
envoi automatique par e-mail) et un tableau des profils.
Qui voit quoi (proposition) :
Direction : tous les écrans et l’export des rapports.
Équipe communication : tous les écrans.
Équipes locales : seulement les inscriptions de leur ville.
Les écrans montrent des totaux, jamais les noms des participants.

3. Questions fréquentes
Pourquoi y a-t-il beaucoup moins de demandes que de visites ? C’est normal : la plupart
des visiteurs découvrent la page sans s’inscrire. Ce qui compte, c’est l’évolution d’un mois
à l’autre.
Un chiffre a baissé. Dois-je m’inquiéter ? Une baisse d’un mois peut avoir des causes
ordinaires (vacances, période creuse). Regardez la courbe sur six mois avant de conclure.
Que faire quand l’état est « Citée, infos à corriger » ? Vérifiez que la page Co-Explo
affiche clairement le public, la durée et les villes, puis refaites le test le mois suivant.
Pilot affiche-t-il des données personnelles ? Non. Seulement des totaux
