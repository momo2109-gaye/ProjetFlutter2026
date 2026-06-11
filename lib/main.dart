import 'package:flutter/material.dart';
import 'package:projet_couture/theme/app_theme.dart';
import 'package:projet_couture/models/commande.dart';
import 'package:projet_couture/screens/liste_commandes_screen.dart';
import 'package:projet_couture/screens/detail_commande_screen.dart';
import 'package:projet_couture/screens/formulaire_commande_screen.dart';
import 'package:projet_couture/screens/apropos_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion des Commandes - Atelier Couture',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/formulaire') {
          final commande = settings.arguments as Commande?;
          return MaterialPageRoute(
            builder: (context) => FormulaireCommandeScreen(commande: commande),
          );
        }
        if (settings.name == '/detail') {
          final commande = settings.arguments as Commande;
          return MaterialPageRoute(
            builder: (context) => DetailCommandeScreen(commande: commande),
          );
        }
        if (settings.name == '/apropos') {
          return MaterialPageRoute(builder: (context) => const AProposScreen());
        }
        return MaterialPageRoute(builder: (context) => const ListeCommandesScreen());
      },
    );
  }
}