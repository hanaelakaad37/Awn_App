import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'notification_card.dart';

class NotificationLoadingWidget extends StatelessWidget {
  const NotificationLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return NotificationCard(
            title: 'تم تأكيد تبرعك بنجاح',
            message: 'ساهمت في دعم حالة محتاجة، شكرًا لكونك سببًا في الخير.',
            time: '07-12-2026',
            isRead: false,
            onTap: () {},
          );
        },
      ),
    );
  }
}
