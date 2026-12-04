# JPS SCHOOL FINANCE

Application Web progressive (PWA) de gestion financière et de recouvrement scolaire, préparée pour les écoles maternelles, primaires et secondaires et la gestion de plusieurs établissements.

## Contenu
- `index.html`, `styles.css`, `app.js` : application Web.
- `manifest.webmanifest`, `sw.js` : installation PWA et cache hors connexion.
- `supabase/schema.sql` : première structure SQL pour préparer la base cloud.
- `docs/` : notes de déploiement et limites de cette version.

## Démarrage rapide
1. Décompresser le ZIP.
2. Importer tous les fichiers dans le dépôt GitHub `-jps-school-finance`.
3. Dans GitHub, ouvrir **Settings → Pages**.
4. Choisir **Deploy from a branch**, branche `main`, dossier `/ (root)`, puis Save.
5. Ouvrir l'URL GitHub Pages après publication. Pour l'installation, utiliser le menu du navigateur **Ajouter à l'écran d'accueil**.

## Fonctionnement local
Les données sont conservées dans le stockage local du navigateur sur l'appareil. L'application dispose d'un cache PWA pour ouvrir son interface hors connexion après le premier chargement. Les données ne se synchronisent pas encore entre appareils.

**Important :** cette version est une première base fonctionnelle locale. Elle ne doit pas être utilisée comme système comptable officiel multi-utilisateurs avant la mise en place de l'authentification, des autorisations, de la synchronisation sécurisée, des sauvegardes serveur et des tests métier.

## Modules disponibles
Établissements, élèves, classes, frais scolaires, paiements, suivi indicatif des débiteurs, dépenses, personnel/agents, journal d'audit local, export JSON, export CSV compatible Excel et impression PDF via le navigateur.

## Configuration cloud
Le fichier `supabase/schema.sql` est un point de départ de schéma SQL. Il ne suffit pas à activer la synchronisation. Il faut créer un projet Supabase, appliquer le SQL, configurer les règles RLS et développer/valider l'authentification et la synchronisation. Ne jamais publier la clé `service_role` dans le navigateur.

## Contacts
Ir Jean-Paul Lugozi  
WhatsApp : +243 814544642 / +243 977694322  
Email : johnjohnlugozi@gmail.com
