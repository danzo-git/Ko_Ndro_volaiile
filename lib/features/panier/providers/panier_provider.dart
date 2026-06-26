import 'package:flutter_riverpod/legacy.dart';
import '../../../core/constants.dart';

// ── Modèle article panier ───────────────────────────────────────────────────

class ArticlePanier {
  const ArticlePanier({
    required this.id,
    required this.nom,
    required this.prixUnitaire,
    required this.unite,
    required this.vendeur,
    this.quantite = 1,
  });

  final String id;
  final String nom;
  final int prixUnitaire;
  final String unite;
  final String vendeur;
  final int quantite;

  int get sousTotal => prixUnitaire * quantite;

  ArticlePanier copyWith({int? quantite}) {
    return ArticlePanier(
      id: id,
      nom: nom,
      prixUnitaire: prixUnitaire,
      unite: unite,
      vendeur: vendeur,
      quantite: quantite ?? this.quantite,
    );
  }
}

// ── État du panier ──────────────────────────────────────────────────────────

class PanierState {
  const PanierState({
    this.articles = const [],
    this.fraisLivraison = 1500,
  });

  final List<ArticlePanier> articles;
  final int fraisLivraison;

  int get sousTotal =>
      articles.fold(0, (sum, a) => sum + a.sousTotal);

  int get total => sousTotal + fraisLivraison;

  int get nombreArticles =>
      articles.fold(0, (sum, a) => sum + a.quantite);

  /// Vérifie si le seuil minimum de commande est atteint.
  bool get seuilAtteint {
    final totalPoulets = articles
        .where((a) => a.unite.contains('kg'))
        .fold(0, (sum, a) => sum + a.quantite);
    final totalPlateaux = articles
        .where((a) => a.unite.contains('plt'))
        .fold(0, (sum, a) => sum + a.quantite);
    final totalFcfa = sousTotal.toDouble();

    return totalPoulets >= AppConstants.seuilMinPoulets ||
        totalPlateaux >= AppConstants.seuilMinPlateauxOeufs ||
        totalFcfa >= AppConstants.seuilMinGmvFcfa;
  }

  PanierState copyWith({
    List<ArticlePanier>? articles,
    int? fraisLivraison,
  }) {
    return PanierState(
      articles: articles ?? this.articles,
      fraisLivraison: fraisLivraison ?? this.fraisLivraison,
    );
  }
}

// ── Controller panier ───────────────────────────────────────────────────────

class PanierController extends StateNotifier<PanierState> {
  PanierController()
      : super(PanierState(
          articles: [
            // Données de démo
            const ArticlePanier(
              id: '1',
              nom: 'Poulet vivant',
              prixUnitaire: 1400,
              unite: 'FCFA/kg',
              vendeur: 'Élevage Alpha',
              quantite: 10,
            ),
            const ArticlePanier(
              id: '2',
              nom: 'Poulet découpé',
              prixUnitaire: 2500,
              unite: 'FCFA/kg',
              vendeur: 'Élevage Bombé',
              quantite: 5,
            ),
            const ArticlePanier(
              id: '3',
              nom: "Plateau d'œufs",
              prixUnitaire: 2000,
              unite: 'FCFA/plt',
              vendeur: 'Élevage Riviera',
              quantite: 3,
            ),
          ],
        ));

  void ajouterQuantite(String articleId) {
    state = state.copyWith(
      articles: state.articles.map((a) {
        if (a.id == articleId) return a.copyWith(quantite: a.quantite + 1);
        return a;
      }).toList(),
    );
  }

  void retirerQuantite(String articleId) {
    state = state.copyWith(
      articles: state.articles.map((a) {
        if (a.id == articleId && a.quantite > 1) {
          return a.copyWith(quantite: a.quantite - 1);
        }
        return a;
      }).toList(),
    );
  }

  void supprimerArticle(String articleId) {
    state = state.copyWith(
      articles: state.articles.where((a) => a.id != articleId).toList(),
    );
  }
}

final panierControllerProvider =
    StateNotifierProvider<PanierController, PanierState>((ref) {
  return PanierController();
});
