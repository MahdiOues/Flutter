import 'package:flutter/material.dart';

class MonMenu extends StatefulWidget {
  const MonMenu({super.key});

  @override
  State<MonMenu> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MonMenu> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text("Mahdi Oueslati"),
            accountEmail: Text('reachmahdi@gmail.com'),
            currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage(
                "https://tse4.mm.bing.net/th/id/OIP.IhGGA6za2Kl4i03XhrX2egHaEK?rs=1&pid=ImgDetMain&o=7&rm=3",
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text("Acceuil"),
            onTap: () {
              Navigator.pushNamed(context, 'home');
            },
          ),
          ListTile(
            leading: Icon(Icons.list),
            title: Text("Liste Produit"),
            onTap: () {
              Navigator.pushNamed(context, 'listProduit');
            },
          ),
          ListTile(
            leading: Icon(Icons.shopping_cart),
            title: Text("Mon Panier"),
            onTap: () {
              Navigator.pushNamed(context, 'panier');
            },
          ),
          ListTile(
            leading: Icon(Icons.favorite),
            title: Text("Favoris"),
            onTap: () {
              Navigator.pushNamed(context, 'favorites');
            },
          ),
          ListTile(
            leading: Icon(Icons.verified_user),
            title: Text("profile"),
            onTap: () {
              Navigator.pushNamed(context, 'profile');
            },
          ),
        ],
      ),
    );
  }
}
