# État de livraison et prochaines étapes

Cette archive fournit une première application Web installable (PWA) et utilisable localement. Les formulaires et listes de base sont opérationnels, avec export de sauvegarde et export CSV des paiements.

Avant une exploitation réelle dans plusieurs écoles, les éléments suivants restent à développer et tester :
- authentification Supabase et gestion des rôles/permissions par établissement ;
- synchronisation bidirectionnelle et résolution des conflits hors ligne ;
- reçus PDF numérotés, états financiers PDF/Excel complets ;
- rapprochement comptable, échéanciers, remises/exonérations et annulations avec approbation ;
- contrôles de cohérence, audit serveur inviolable et sauvegardes ;
- analyses intelligentes fondées sur des règles vérifiables ;
- application Android native et tests de sécurité/acceptation.

Le calcul des débiteurs dans cette première version est explicitement indicatif et ne doit pas être utilisé comme solde comptable définitif.
