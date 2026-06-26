# Kondro Volaille — Application mobile (acheteurs)

## Contexte du projet
Application mobile B2B pour les professionnels de la restauration en Côte
d'Ivoire (maquis, restaurants, hôtels). Marketplace multi-vendeurs permettant
de commander en gros de la volaille et des œufs auprès de plusieurs éleveurs
partenaires, avec livraison par notre propre flotte de tricycles. Un seul
compte par établissement. Commandes en gros uniquement, pas de clientèle
particulière (B2C).

## Stack technique imposée — ne jamais en dévier
- Flutter, gestion d'état avec **Riverpod** (flutter_riverpod) — jamais
  Provider, Bloc ou GetX
- **go_router** pour la navigation
- **dio** pour les appels API
- Backend : API NestJS déjà développée et fonctionnelle. Ne jamais proposer
  Firebase ou Supabase comme backend.
- Authentification : téléphone + code PIN uniquement. Jamais de mot de passe
  classique, jamais d'OTP par SMS.

## Architecture imposée (feature-first)
Respecter strictement cette arborescence pour tout nouveau fichier :

```
lib/
├── core/            → router.dart, theme.dart, constants.dart, api_client.dart
├── data/
│   ├── models/
│   └── repositories/
├── features/
│   └── <nom_fonctionnalite>/
│       ├── screens/
│       └── providers/
└── shared/
    └── widgets/
```

Avant de créer un nouvel écran, toujours lire `lib/features/auth/screens/connexion_screen.dart`
et `lib/features/auth/providers/connexion_controller.dart` : ce sont les
fichiers de référence pour le pattern de code attendu (repository → controller
Riverpod → écran ConsumerStatefulWidget).

## Style de design attendu
- Interface sobre et professionnelle, palette neutre (bleu et gris), fond clair
- Typographie via `google_fonts` (Inter ou Plus Jakarta Sans)
- Coins arrondis modérés (8-12px), ombres légères, jamais d'effet criard ou
  promotionnel
- **Priorité absolue à la fluidité** : transitions de page personnalisées et
  douces entre les écrans (jamais de push par défaut sans animation),
  micro-interactions sur les boutons (état pressed visible, indicateur de
  chargement), squelettes de chargement (skeleton) plutôt que spinners bruts
  sur les listes et le catalogue
- Pensé pour un usage professionnel rapide (un gérant de maquis pressé), pas
  une esthétique grand public tape-à-l'œil

## Écrans déjà construits — ne pas recréer, utiliser comme référence
- `lib/features/auth/screens/connexion_screen.dart` (téléphone + PIN)

## Écrans à construire, dans cet ordre de priorité
1. **Inscription acheteur** — nom établissement, téléphone, type
   (maquis/restaurant/hôtel), adresse, PIN + confirmation →
   `POST /auth/acheteur/register`
2. **Accueil** — carte mise en avant "Recommander la dernière commande",
   deux cartes statistiques (prochaine livraison, commandes ce mois), barre
   de navigation basse à 4 onglets : Accueil, Catalogue, Commandes, Profil
3. **Catalogue** — liste de vendeurs en cartes, filtre par type de produit
   (poulet vif, poulet découpé, œufs)
4. **Fiche vendeur** — infos du vendeur + liste de ses produits
5. **Fiche produit** — sélecteur de quantité, avertissement visuel si la
   quantité est sous le seuil minimum
6. **Panier / récapitulatif** — détail prix, frais de livraison, total
7. **Paiement** — Orange Money, MTN MoMo, Wave, paiement à la livraison
8. **Confirmation et suivi de livraison**
9. **Historique des commandes** — avec bouton "Recommander" sur chaque ligne
10. **Profil établissement**

## Règles métier à respecter dans le code, pas seulement à l'écran
- Seuil minimum de commande : 10 poulets, OU 5 plateaux d'œufs, OU
  20 000 FCFA de GMV (une seule condition suffit)
- Aucune fonctionnalité B2C : pas de petit panier, pas de compte particulier

## À ne jamais faire
- Ne pas changer d'outil de state management en cours de route
- Ne pas inventer de nouvelles routes API sans les signaler clairement dans
  ta réponse avant de les utiliser
- Ne pas committer ou faire tourner de commande destructive sans
  confirmation explicite
