import 'package:flutter/material.dart';
import 'package:taxawu/theme/app_colors.dart';

class NotificationsPopup extends StatefulWidget {
  const NotificationsPopup({super.key});

  @override
  State<NotificationsPopup> createState() => _NotificationsPopupState();
}

class _NotificationsPopupState extends State<NotificationsPopup> {
  final List<NotificationItem> notifications = [
    NotificationItem(
      title: "Nouvelle espèce découverte !",
      message: "Une nouvelle espèce a été ajoutée à ta collection.",
      date: "Il y a 5 min",
      icon: Icons.eco,
      color: const Color(0xFF398A46),
    ),
    NotificationItem(
      title: "Défi hebdomadaire",
      message: "Il te reste 3 espèces marines à identifier.",
      date: "Il y a 2 heures",
      icon: Icons.flag_outlined,
      color: const Color(0xFFE69A35),
    ),
    NotificationItem(
      title: "Nouveau badge obtenu !",
      message: "Félicitations ! Tu as obtenu le badge Botaniste.",
      date: "Hier",
      icon: Icons.workspace_premium_outlined,
      color: const Color(0xFFD9A52E),
    ),
    NotificationItem(
      title: "Quiz terminé",
      message: "Tu as obtenu un score de 9/10.",
      date: "Hier",
      icon: Icons.quiz_outlined,
      color: const Color(0xFF0784CE),
      isRead: true,
    ),
  ];

  int get unreadCount => notifications.where((item) => !item.isRead).length;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.78,
      decoration: const BoxDecoration(
        color: Color(0xFFFAF9F6),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          // POIGNÉE
          const SizedBox(height: 12),
          Container(
            height: 5,
            width: 45,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          // EN-TÊTE
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 22, 18, 15),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    "Notifications",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF202420),
                    ),
                  ),
                ),
                if (unreadCount > 0)
                  TextButton(
                    onPressed: () {
                      setState(() {
                        for (final item in notifications) {
                          item.isRead = true;
                        }
                      });
                    },
                    child: const Text(
                      "Tout lire",
                      style: TextStyle(
                        color: Color(0xFF32813D),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                  color: Colors.grey,
                ),
              ],
            ),
          ),

          // COMPTEUR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Row(
              children: [
                const Icon(
                  Icons.notifications_active_outlined,
                  color: Color(0xFF32813D),
                  size: 19,
                ),
                const SizedBox(width: 8),
                Text(
                  unreadCount == 0
                      ? "Tu es à jour !"
                      : "$unreadCount notifications non lues",
                  style: const TextStyle(
                    color: Color(0xFF858C82),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),
          const Divider(height: 1),

          // LISTE
          Expanded(
            child: notifications.isEmpty
                ? _emptyState()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(18, 15, 18, 25),
                    itemCount: notifications.length,
                    itemBuilder: (context, index) {
                      final item = notifications[index];

                      return _notificationCard(item);
                    },
                  ),
          ),

          // BOUTON VOIR TOUT
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 15),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    // À connecter à une page complète si nécessaire.
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.vertFonce,
                    side: const BorderSide(
                      color: AppColors.vertFonce,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    "Fermer",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _notificationCard(NotificationItem item) {
    return GestureDetector(
      onTap: () {
        setState(() {
          item.isRead = true;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: item.isRead ? Colors.white : const Color(0xFFF0F6ED),
          borderRadius: BorderRadius.circular(18),
          border:
              item.isRead ? null : Border.all(color: const Color(0xFFD8E8D5)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 46,
              width: 46,
              decoration: BoxDecoration(
                color: item.color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                item.icon,
                color: item.color,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF202420),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item.message,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.4,
                      color: Color(0xFF777D75),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.date,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF9A9F96),
                    ),
                  ),
                ],
              ),
            ),
            if (!item.isRead)
              Container(
                height: 9,
                width: 9,
                margin: const EdgeInsets.only(top: 5),
                decoration: const BoxDecoration(
                  color: Color(0xFF32813D),
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _emptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none,
            size: 55,
            color: Color(0xFF9AAB98),
          ),
          SizedBox(height: 12),
          Text(
            "Aucune notification",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
          SizedBox(height: 5),
          Text(
            "Tu es à jour !",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class NotificationItem {
  final String title;
  final String message;
  final String date;
  final IconData icon;
  final Color color;
  bool isRead;

  NotificationItem({
    required this.title,
    required this.message,
    required this.date,
    required this.icon,
    required this.color,
    this.isRead = false,
  });
}
