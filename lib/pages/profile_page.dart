import 'package:flutter/material.dart';
import 'package:taxawu/theme/app_colors.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool darkMode = false;
  bool notificationsEnabled = true;

  final Color background = const Color(0xFFFAF9F6);
  final Color darkText = const Color(0xFF202420);
  final Color mutedText = const Color(0xFF92988E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileHeader(),
              const SizedBox(height: 35),
              _buildStatistics(),
              const SizedBox(height: 38),
              _buildCollection(),
              const SizedBox(height: 38),
              _buildBadges(),
              const SizedBox(height: 38),
              _buildWeeklyChallenge(),
              const SizedBox(height: 38),
              _buildSettingsMenu(),
              const SizedBox(height: 30),
              _buildLogout(),
              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }

  // =========================
  // PROFIL
  // =========================

  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(25, 35, 25, 25),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFE5F0E3),
            Color(0xFFFAF9F6),
          ],
        ),
      ),
      child: Column(
        children: [
          Container(
            height: 150,
            width: 150,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Color(0xFF83B58A),
                  Color(0xFF32813D),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 20,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                "AD",
                style: TextStyle(
                  fontSize: 55,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Aïda Diallo",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: darkText,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(35),
            ),
            child: const Text(
              "🌿 Exploratrice Niveau 3",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF32813D),
              ),
            ),
          ),
          const SizedBox(height: 25),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "420 XP",
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF92988E),
                ),
              ),
              Text(
                "600 XP",
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF92988E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const LinearProgressIndicator(
              value: 0.70,
              minHeight: 16,
              backgroundColor: Color(0xFFE4E4E1),
              valueColor: AlwaysStoppedAnimation(
                Color(0xFF398A46),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // STATISTIQUES
  // =========================

  Widget _buildStatistics() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: const [
          Expanded(
            child: _StatCard(
              value: "37",
              label: "ESPÈCES",
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: _StatCard(
              value: "12",
              label: "QUIZ",
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: _StatCard(
              value: "8",
              label: "BADGES",
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // COLLECTION
  // =========================

  Widget _buildCollection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            "Ma collection",
            "Voir tout",
            () => _openPage("Ma collection"),
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 130,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _collectionImage(
                  "https://images.unsplash.com/photo-1516426122078-c23e76319801",
                ),
                const SizedBox(width: 15),
                _emptyCollection(),
                const SizedBox(width: 15),
                _emptyCollection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _collectionImage(String image) {
    return Container(
      height: 130,
      width: 130,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: Colors.white,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Image.network(
          image,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _emptyCollection(),
        ),
      ),
    );
  }

  Widget _emptyCollection() {
    return Container(
      height: 130,
      width: 130,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
    );
  }

  // =========================
  // BADGES
  // =========================

  Widget _buildBadges() {
    final badges = [
      {"emoji": "🌿", "name": "Botaniste"},
      {"emoji": "📸", "name": "100 scans"},
      {"emoji": "🏆", "name": "Top 10"},
      {"emoji": "🐢", "name": "Ami marin"},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Badges"),
          const SizedBox(height: 25),
          Row(
            children: badges.map((badge) {
              return Expanded(
                child: Column(
                  children: [
                    Container(
                      height: 85,
                      width: 85,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF1EAD9),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          badge["emoji"]!,
                          style: const TextStyle(fontSize: 37),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      badge["name"]!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: mutedText,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // =========================
  // DÉFI HEBDOMADAIRE
  // =========================

  Widget _buildWeeklyChallenge() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Défi hebdomadaire"),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFF1EAD9),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Text(
                      "🦋",
                      style: TextStyle(fontSize: 30),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        "5 espèces marines à identifier",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF202420),
                        ),
                      ),
                    ),
                    Text(
                      "2/5",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.orange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: const LinearProgressIndicator(
                    value: 0.4,
                    minHeight: 12,
                    backgroundColor: Colors.white,
                    valueColor: AlwaysStoppedAnimation(
                      Color(0xFF398A46),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Continue à explorer pour terminer ton défi !",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // PARAMÈTRES
  // =========================

  Widget _buildSettingsMenu() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Paramètres"),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                _settingsItem(
                  icon: Icons.dark_mode_outlined,
                  title: "Mode sombre",
                  subtitle: "Personnaliser l'apparence",
                  trailing: Switch(
                    value: darkMode,
                    activeColor: AppColors.vertFonce,
                    onChanged: (value) {
                      setState(() {
                        darkMode = value;
                      });

                      _showMessage(
                        "Préférence enregistrée dans cette page",
                      );
                    },
                  ),
                  onTap: () {
                    setState(() {
                      darkMode = !darkMode;
                    });
                  },
                ),
                _settingsDivider(),
                _settingsItem(
                  icon: Icons.notifications_none,
                  title: "Notifications",
                  subtitle: "Gérer tes notifications",
                  trailing: Switch(
                    value: notificationsEnabled,
                    activeColor: AppColors.vertFonce,
                    onChanged: (value) {
                      setState(() {
                        notificationsEnabled = value;
                      });
                    },
                  ),
                  onTap: () {
                    _openPage("Notifications");
                  },
                ),
                _settingsDivider(),
                _settingsItem(
                  icon: Icons.security_outlined,
                  title: "Comptes & confidentialité",
                  subtitle: "Sécurité et données personnelles",
                  onTap: () {
                    _openPage("Comptes & confidentialité");
                  },
                ),
                _settingsDivider(),
                _settingsItem(
                  icon: Icons.history,
                  title: "Historique & favoris",
                  subtitle: "Retrouver tes activités et favoris",
                  onTap: () {
                    _openPage("Historique & favoris");
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _settingsItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 7,
      ),
      leading: Container(
        height: 45,
        width: 45,
        decoration: BoxDecoration(
          color: AppColors.vertFonce.withOpacity(0.09),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(
          icon,
          color: AppColors.vertFonce,
          size: 23,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFF202420),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontSize: 11,
          color: Colors.grey,
        ),
      ),
      trailing: trailing ??
          const Icon(
            Icons.chevron_right,
            color: Colors.grey,
          ),
      onTap: onTap,
    );
  }

  Widget _settingsDivider() {
    return const Divider(
      height: 1,
      indent: 75,
      endIndent: 18,
      color: Color(0xFFF0F0F0),
    );
  }

  // =========================
  // DÉCONNEXION
  // =========================

  Widget _buildLogout() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: _confirmLogout,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.logout,
                color: Colors.red,
              ),
              SizedBox(width: 10),
              Text(
                "Se déconnecter",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =========================
  // COMPOSANTS GÉNÉRAUX
  // =========================

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 27,
        fontWeight: FontWeight.bold,
        color: darkText,
      ),
    );
  }

  Widget _sectionHeader(
    String title,
    String action,
    VoidCallback onTap,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _sectionTitle(title),
        GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              Text(
                action,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF32813D),
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: Color(0xFF32813D),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // =========================
  // ACTIONS
  // =========================

  void _openPage(String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SimpleSettingsPage(title: title),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Déconnexion"),
        content: const Text(
          "Voulez-vous vraiment vous déconnecter ?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Annuler"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Ajouter ici la déconnexion Firebase ou autre.
            },
            child: const Text(
              "Déconnexion",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

// =========================
// CARTE STATISTIQUE
// =========================

class _StatCard extends StatelessWidget {
  final String value;
  final String label;

  const _StatCard({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 115,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 18,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Color(0xFF202420),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF92988E),
            ),
          ),
        ],
      ),
    );
  }
}

// =========================
// PAGE TEMPORAIRE DES PARAMÈTRES
// =========================

class SimpleSettingsPage extends StatelessWidget {
  final String title;

  const SimpleSettingsPage({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F6),
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFFFAF9F6),
        foregroundColor: AppColors.vertFonce,
        elevation: 0,
      ),
      body: Center(
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.vertFonce,
          ),
        ),
      ),
    );
  }
}
