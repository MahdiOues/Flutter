import 'package:flutter/material.dart';
import 'package:projet/projet_e_commerce/model/class_produit_panier.dart';

class PanierProvider with ChangeNotifier {
  
  List<ProduitPanier> _panier = [];
  List<ProduitPanier> get Panier {
    return _panier;
  }
  void ajouterProduit(ProduitPanier produitAjouter) {
    ProduitPanier? produitTrouve = _panier.firstWhere(
      (art) {
        if (art.id == produitAjouter.id) {
          art.quantite += 1;
          return true;
        }
        return false;
      },
      orElse: () {
        print("Ajout new produit :"+ produitAjouter.title);
        final nouveauProduit = ProduitPanier(
          id: produitAjouter.id,
          title: produitAjouter.title,
          description: produitAjouter.description,
          price: produitAjouter.price,
          imageUrl: produitAjouter.imageUrl,
          quantite: 1,
        );
        _panier.add(nouveauProduit);
        return nouveauProduit;
      },
    );
    notifyListeners();
  }
}