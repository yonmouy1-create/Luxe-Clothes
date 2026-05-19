// ignore_for_file: deprecated_member_use, unused_local_variable

import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final List<Map<String, dynamic>> notifications = [
      {
        'title': 'Back in Stock!',
        'body': 'Good news! That silk dress you loved is finally back in stock in your size.',
        'time': '10 mins ago',
        'icon': Icons.check,
      },
      {
        'title': 'Out for Delivery',
        'body': 'Your package is with our courier and will be at your door later today.',
        'time': '1 hour ago',
        'icon': Icons.local_shipping,
      },
      {
        'title': 'Flash Sale Alert! ⚡️',
        'body': '30% off all footwear for the next 4 hours only.',
        'time': '3 hours ago',
        'icon': Icons.bolt,
      },
      {
        'title': 'Luxe Points Earned',
        'body': 'You just earned 500 Luxe Points! You\'re only 100 points away from a discount.',
        'time': '5 hours ago',
        'icon': Icons.stars,
      },
      {
        'title': 'Style Recommendation',
        'body': 'Based on your last purchase, we think you\'ll love our new Summer Linen collection.',
        'time': 'Yesterday',
        'icon': Icons.auto_awesome,
      },
      {
        'title': 'V.I.P. Early Access',
        'body': 'As a Luxe Member, you get first dibs on our holiday sale 24 hours early.',
        'time': '2 days ago',
        'icon': Icons.workspace_premium,
      },
      {
        'title': 'New Promotion!',
        'body': 'Get 20% off on all winter clothes today only.',
        'time': '2 hours ago',
        'icon': Icons.new_label,
      },
      {
        'title': 'Order Shipped',
        'body': 'Your order #12345 has been shipped and is on its way.',
        'time': 'Yesterday',
        'icon': Icons.online_prediction_rounded,
      },
      {
        'title': 'Price Drop',
        'body': 'An item in your favorites just dropped in price.',
        'time': '2 days ago',
        'icon': Icons.price_change,
      }, 
    ];

    const lightPeach = Colors.deepOrangeAccent;


    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        elevation: 0,
        
      ),
      body: notifications.isEmpty
          ? Center(child: Text("No new notifications", style: TextStyle(color: scheme.onSurface)))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: notifications.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = notifications[index];
                
                return Container(
                  decoration: BoxDecoration(
                    color: isDarkMode ? scheme.surfaceContainerLow : Colors.white, 
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    leading: CircleAvatar(
                      backgroundColor: isDarkMode ? scheme.primaryContainer : Colors.pink, 
                      radius: 25,
                      child: Icon(
                        item['icon'] as IconData,
                        color: isDarkMode ? scheme.onPrimaryContainer :Colors.white, 
                        size: 24,
                      ),
                    ),
                    title: Text(
                      item['title']!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: scheme.onSurface, 
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          item['body']!,
                          style: TextStyle(
                            color: scheme.onSurfaceVariant,
                            height: 1.3,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item['time']!,
                          style: TextStyle(
                            fontSize: 11,
                          //  fontWeight: FontWeight.w600,
                            // Soft red for the time text
                            color: isDarkMode ? scheme.secondary : const Color(0xFFE57373),
                          ),
                        ),
                      ],
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}
