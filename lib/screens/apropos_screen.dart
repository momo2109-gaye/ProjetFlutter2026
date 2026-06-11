import 'package:flutter/material.dart';

class AProposScreen extends StatelessWidget {
  const AProposScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('À Propos'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.pink,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Gestion des Commandes',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Atelier de Couture',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            const Divider(),
            _buildInfoRow('Étudiant', 'Mansour GAYE'),          
            _buildInfoRow('ODD', 'ODD 8 - Travail décent et croissance économique'),
            _buildInfoRow('Date de collecte', 'Juin 2026'),
            _buildInfoRow('Source des données', 'Atelier de couture à Thies, Sénégal'),
            const Divider(),
            const SizedBox(height: 20),
            const Text(
              'Cette application permet de gérer les commandes d’un atelier de couture avec suivi des délais de livraison, alerte en cas de retard, et calcul du chiffre d’affaires.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value),
        ],
      ),
    );
  }
}