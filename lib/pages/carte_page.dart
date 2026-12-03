import 'package:flutter/material.dart';
import 'package:taxawu/theme/app_colors.dart';

class CartePage extends StatefulWidget {
  const CartePage({super.key});

  @override
  State<CartePage> createState() => _CartePageState();
}

class _CartePageState extends State<CartePage> {
  final TextEditingController searchController = TextEditingController();

  bool showLayers = false;

  bool showVegetaux = true;
  bool showAnimaux = true;
  bool showMarin = true;

  final List<MapMarkerData> markers = [
    MapMarkerData(x: 0.64, y: 0.24, type: MarkerType.animal),
    MapMarkerData(x: 0.84, y: 0.31, type: MarkerType.animal),
    MapMarkerData(x: 0.27, y: 0.38, type: MarkerType.vegetal),
    MapMarkerData(x: 0.78, y: 0.59, type: MarkerType.animal),
    MapMarkerData(x: 0.18, y: 0.67, type: MarkerType.vegetal),
    MapMarkerData(x: 0.43, y: 0.63, type: MarkerType.marin),
    MapMarkerData(x: 0.33, y: 0.87, type: MarkerType.marin),
    MapMarkerData(x: 0.62, y: 0.92, type: MarkerType.animal),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Color getMarkerColor(MarkerType type) {
    switch (type) {
      case MarkerType.vegetal:
        return const Color(0xFF2E8139);
      case MarkerType.animal:
        return const Color(0xFF806047);
      case MarkerType.marin:
        return const Color(0xFF0784CE);
    }
  }

  String getMarkerEmoji(MarkerType type) {
    switch (type) {
      case MarkerType.vegetal:
        return "🌿";
      case MarkerType.animal:
        return "🐾";
      case MarkerType.marin:
        return "🐟";
    }
  }

  bool isMarkerVisible(MarkerType type) {
    switch (type) {
      case MarkerType.vegetal:
        return showVegetaux;
      case MarkerType.animal:
        return showAnimaux;
      case MarkerType.marin:
        return showMarin;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;

          return Stack(
            children: [
              // FOND DE CARTE
              Positioned.fill(
                child: CustomPaint(
                  painter: MapBackgroundPainter(),
                ),
              ),

              // MARQUEURS
              ...markers.where((marker) {
                return isMarkerVisible(marker.type);
              }).map((marker) {
                return Positioned(
                  left: width * marker.x - 32,
                  top: height * marker.y - 38,
                  child: GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Espèce sélectionnée",
                          ),
                        ),
                      );
                    },
                    child: BiodiversityMarker(
                      color: getMarkerColor(marker.type),
                      emoji: getMarkerEmoji(marker.type),
                    ),
                  ),
                );
              }),

              // BARRE DE RECHERCHE ET CALQUES
              Positioned(
                top: 32,
                left: 20,
                right: 20,
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 88,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(50),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: searchController,
                          decoration: InputDecoration(
                            hintText: "Chercher un lieu...",
                            hintStyle: const TextStyle(
                              color: Colors.grey,
                              fontSize: 18,
                            ),
                            prefixIcon: const Icon(
                              Icons.search,
                              size: 34,
                              color: Colors.grey,
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 27,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 18),

                    // BOUTON CALQUES
                    _circleButton(
                      icon: Icons.layers_outlined,
                      onPressed: () {
                        setState(() {
                          showLayers = !showLayers;
                        });
                      },
                    ),
                  ],
                ),
              ),

              // MENU DES CALQUES
              if (showLayers)
                Positioned(
                  top: 130,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: const Text(
                      "Calques de biodiversité",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.vertFonce,
                      ),
                    ),
                  ),
                ),

              // LEGENDE
              Positioned(
                left: 25,
                bottom: 30,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _legendItem(
                        const Color(0xFF2E8139),
                        "Végétaux",
                        showVegetaux,
                        () {
                          setState(() {
                            showVegetaux = !showVegetaux;
                          });
                        },
                      ),
                      const SizedBox(height: 9),
                      _legendItem(
                        const Color(0xFF806047),
                        "Animaux",
                        showAnimaux,
                        () {
                          setState(() {
                            showAnimaux = !showAnimaux;
                          });
                        },
                      ),
                      const SizedBox(height: 9),
                      _legendItem(
                        const Color(0xFF0784CE),
                        "Marine",
                        showMarin,
                        () {
                          setState(() {
                            showMarin = !showMarin;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // BOUTONS FLOTTANTS A DROITE
              Positioned(
                right: 28,
                bottom: 30,
                child: Column(
                  children: [
                    // POSITION ACTUELLE
                    _circleButton(
                      icon: Icons.my_location,
                      background: const Color(0xFF2E8139),
                      iconColor: Colors.white,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Fonction de géolocalisation à connecter",
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 18),

                    // FILTRES
                    _circleButton(
                      icon: Icons.filter_list,
                      onPressed: _showFilters,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _circleButton({
    required IconData icon,
    required VoidCallback onPressed,
    Color background = Colors.white,
    Color iconColor = const Color(0xFF4D554D),
  }) {
    return Material(
      color: background,
      shape: const CircleBorder(),
      elevation: 3,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          height: 88,
          width: 88,
          child: Icon(
            icon,
            color: iconColor,
            size: 34,
          ),
        ),
      ),
    );
  }

  Widget _legendItem(
    Color color,
    String title,
    bool selected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 18,
            width: 18,
            decoration: BoxDecoration(
              color: selected ? color : Colors.grey.shade300,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 17,
              color: selected ? Colors.black87 : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  void _showFilters() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Filtrer les espèces",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.vertFonce,
                    ),
                  ),
                  const SizedBox(height: 15),
                  SwitchListTile(
                    title: const Text("Végétaux"),
                    value: showVegetaux,
                    onChanged: (value) {
                      setState(() => showVegetaux = value);
                      setModalState(() {});
                    },
                  ),
                  SwitchListTile(
                    title: const Text("Animaux"),
                    value: showAnimaux,
                    onChanged: (value) {
                      setState(() => showAnimaux = value);
                      setModalState(() {});
                    },
                  ),
                  SwitchListTile(
                    title: const Text("Espèces marines"),
                    value: showMarin,
                    onChanged: (value) {
                      setState(() => showMarin = value);
                      setModalState(() {});
                    },
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

// TYPES DE MARQUEURS

enum MarkerType {
  vegetal,
  animal,
  marin,
}

class MapMarkerData {
  final double x;
  final double y;
  final MarkerType type;

  MapMarkerData({
    required this.x,
    required this.y,
    required this.type,
  });
}

// MARQUEUR EN FORME DE GOUTTE

class BiodiversityMarker extends StatelessWidget {
  final Color color;
  final String emoji;

  const BiodiversityMarker({
    super.key,
    required this.color,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      height: 76,
      child: CustomPaint(
        painter: MarkerPainter(color: color),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 13),
          child: Center(
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 27),
            ),
          ),
        ),
      ),
    );
  }
}

class MarkerPainter extends CustomPainter {
  final Color color;

  MarkerPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final outerPath = Path()
      ..moveTo(size.width / 2, size.height)
      ..cubicTo(
        size.width * 0.35,
        size.height * 0.80,
        0,
        size.height * 0.53,
        0,
        size.height * 0.36,
      )
      ..arcToPoint(
        Offset(size.width, size.height * 0.36),
        radius: Radius.circular(size.width / 2),
        clockwise: false,
      )
      ..cubicTo(
        size.width,
        size.height * 0.53,
        size.width * 0.65,
        size.height * 0.80,
        size.width / 2,
        size.height,
      )
      ..close();

    canvas.drawShadow(
      outerPath,
      Colors.black.withOpacity(0.3),
      7,
      true,
    );

    canvas.drawPath(
      outerPath,
      Paint()..color = Colors.white,
    );

    final innerPath = Path()
      ..moveTo(size.width / 2, size.height - 8)
      ..cubicTo(
        size.width * 0.35,
        size.height * 0.76,
        6,
        size.height * 0.52,
        6,
        size.height * 0.36,
      )
      ..arcToPoint(
        Offset(size.width - 6, size.height * 0.36),
        radius: Radius.circular(size.width / 2),
        clockwise: false,
      )
      ..cubicTo(
        size.width - 6,
        size.height * 0.52,
        size.width * 0.65,
        size.height * 0.76,
        size.width / 2,
        size.height - 8,
      )
      ..close();

    canvas.drawPath(
      innerPath,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant MarkerPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

// FOND DE CARTE

class MapBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFD8E5D0),
          Color(0xFFE5EBD9),
          Color(0xFFD0DFCA),
        ],
      ).createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      );

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      backgroundPaint,
    );

    // QUADRILLAGE VERTICAL
    final gridPaint = Paint()
      ..color = const Color(0xFFB6C9B0).withOpacity(0.35)
      ..strokeWidth = 2;

    for (double x = 0; x < size.width; x += 80) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        gridPaint,
      );
    }

    // QUADRILLAGE HORIZONTAL
    for (double y = 0; y < size.height; y += 80) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    // ZONE VERTE
    final greenPaint = Paint()
      ..color = const Color(0xFF8FB58C).withOpacity(0.35);

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.30, size.height * 0.24),
        width: size.width * 0.46,
        height: size.height * 0.18,
      ),
      greenPaint,
    );

    // ZONE BLEUTÉE
    final bluePaint = Paint()
      ..color = const Color(0xFF8FBBC1).withOpacity(0.30);

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.77, size.height * 0.91),
        width: size.width * 0.34,
        height: size.height * 0.24,
      ),
      bluePaint,
    );
  }

  @override
  bool shouldRepaint(covariant MapBackgroundPainter oldDelegate) {
    return false;
  }
}
