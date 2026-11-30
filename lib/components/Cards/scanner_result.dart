import 'package:flutter/material.dart';
import 'package:taxawu/models/espece_model.dart';

class EspeceResultSheet extends StatelessWidget {
  final Espece espece;
  final double confiance;
  final VoidCallback onVoirFiche;

  const EspeceResultSheet({
    super.key,
    required this.espece,
    required this.confiance,
    required this.onVoirFiche,
  });

  @override
  Widget build(BuildContext context) {
    const vert = Color(0xFF32843A);
    const orange = Color(0xFFFF8000);
    const gris = Color(0xFF50554F);

    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.4,
      padding: EdgeInsets.fromLTRB(
        40,
        20,
        40,
        MediaQuery.of(context).padding.bottom + 28,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Barre de déplacement
          Center(
            child: Container(
              width: 76,
              height: 5,
              decoration: BoxDecoration(
                color: const Color(0xFFECE8E0),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Badge de confiance
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F4E9),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.workspace_premium_outlined,
                  color: vert,
                  size: 14,
                ),
                const SizedBox(width: 12),
                Text(
                  '${(confiance * 100).toStringAsFixed(0)}% de confiance',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: vert,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Nom de l'espèce
          Text(
            espece.nom,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: Color(0xFF202320),
              height: 1.15,
            ),
          ),

          const SizedBox(height: 2),

          // Nom scientifique
          Text(
            espece.nomScientifique,
            style: const TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: Color(0xFF899087),
              height: 1.3,
            ),
          ),

          const SizedBox(height: 12),

          // Description
          Text(
            espece.description,
            style: const TextStyle(
              fontSize: 10,
              height: 1.6,
              color: gris,
              fontWeight: FontWeight.w400,
            ),
          ),

          const SizedBox(height: 20),

          // Bouton vers la fiche complète
          SizedBox(
            width: double.infinity,
            height: 42,
            child: ElevatedButton(
              onPressed: onVoirFiche,
              style: ElevatedButton.styleFrom(
                backgroundColor: orange,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Voir la fiche complète',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(width: 16),
                  Icon(
                    Icons.chevron_right,
                    size: 16,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
