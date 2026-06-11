import 'package:flutter/material.dart';
import '../models/commande.dart';

class CommandeCard extends StatelessWidget {
  final Commande commande;
  final VoidCallback onTap;
  final VoidCallback onToggleLivree;
  final VoidCallback? onDelete;

  const CommandeCard({
    super.key,
    required this.commande,
    required this.onTap,
    required this.onToggleLivree,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: _getStatutColorLight(commande.statutColor),
                child: Text(
                  commande.id.substring(commande.id.length - 2),
                  style: TextStyle(
                    color: commande.statutColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      commande.client,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 6),
                    Text(commande.modele),
                    const SizedBox(height: 4),
                    Text(
                      "Livraison : ${commande.dateLivraisonPrevue.toString().substring(0, 10)}",
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "${commande.prix} FCFA",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: onToggleLivree,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: commande.livree 
                            ? Colors.green 
                            : _getStatutColorLight(commande.statutColor),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        commande.statutText,
                        style: TextStyle(
                          color: commande.livree ? Colors.white : commande.statutColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (onDelete != null) ...[
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: onDelete,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatutColorLight(Color color) {
    return Color.fromARGB(51, color.red, color.green, color.blue);
  }
}