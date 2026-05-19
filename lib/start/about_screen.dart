// ignore_for_file: deprecated_member_use, unused_local_variable

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:midterm/start/theme_logic.dart';
import 'package:cached_network_image/cached_network_image.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = context.watch<ThemeLogic>().dark;
    final scheme = Theme.of(context).colorScheme;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // Custom palette matching your notification screen
    const lightPeach = Colors.deepOrangeAccent;
    const accentBrown = Color(0xFF3E1108);
    const softRed = Color(0xFFE57373);

    return Scaffold(
      
      appBar: AppBar(
        
        title: const Text('About us',
        style: TextStyle(
          fontFamily: 'Serif',
        ),),
        
        // actions: [
        //   IconButton(
        //     onPressed: () => context.read<ThemeLogic>().toggleDark(),
        //     icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
        //   ),
        // ],
      
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Profile / Logo Section
            CachedNetworkImage(
            //  imageUrl: "data:image/png;base64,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", 
              imageUrl: 'data:image/jpeg;base64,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',
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator(),
              ),
              errorWidget: (context, url, error) => const Icon(Icons.error),
              imageBuilder: (context, imageProvider) => Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: isDarkMode 
                          ? Colors.black.withOpacity(0.5) 
                          : Colors.white.withOpacity(0.1),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 75,
                  backgroundColor: isDarkMode ? scheme.primaryContainer :  Colors.black,
                  backgroundImage: imageProvider,
                ),
               ),
            ),
            
            const SizedBox(height: 24),
            
            Text('LUXE CLOTHES',
                style: TextStyle(
                    fontSize: 20,
                    letterSpacing: 2,
                    fontFamily: 'Serif',
                  //  fontWeight: FontWeight.bold,
                    color: isDarkMode ? scheme.primary : Colors.black)),
            
            const SizedBox(height: 6),
            Text('Premium Apparel Collection',
                style: TextStyle(
                    fontSize: 15,
                    color: scheme.onSurface.withOpacity(0.6))),
            const SizedBox(height: 32),

            // Info Cards
            _infoCard(context,
                isDarkMode: isDarkMode,
                icon: Icons.history_edu,
                title: 'Our Story',
                content:
                    'Luxe Clothes began with a simple idea: that premium fashion should be accessible to everyone, everywhere.'),
            const SizedBox(height: 12),
            
            _infoCard(context,
                isDarkMode: isDarkMode,
                icon: Icons.handshake_outlined,
                title: 'Commitment',
                content:
                    'We partner with local artisans and global designers to ensure every piece in our collection meets the highest standards of craftsmanship.'),
            const SizedBox(height: 12),

            _infoCard(context,
                isDarkMode: isDarkMode,
                icon: Icons.contact_support_outlined,
                title: 'Contact Us',
                content:
                    'Have a question about a fit or fabric? Our style experts are available 24/7 at support@luxeclothes.com.'),
            const SizedBox(height: 12),
            
            _infoCard(context,
                isDarkMode: isDarkMode,
                icon: Icons.terminal,
                title: 'Project Info',
                content: 'Developed by Hon Chhenghim, Charp Seavmey, Yon Mouy as a Flutter Midterm Project 2026.'),
            const SizedBox(height: 32),

            // Features Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text('App Features',
                  style: TextStyle(
                      fontSize: 15,
                     // fontWeight: FontWeight.bold,
                      color: isDarkMode ? scheme.primary : Colors.black)),
            ),
            const SizedBox(height: 16),
            
            ...[
              '👗 Virtual Fitting Room',
              '✨ Dynamic Dark/Light Theme',
              '🔍 Smart Fabric Filtering',
              '🛍 Seamless Checkout Flow',
              '📦 Real-time Order Tracking',
              '💎 Exclusive Member Rewards',
            ].map((feature) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle_outline, 
                           size: 18, 
                           color: isDarkMode ? scheme.primary : Colors.black),
                      const SizedBox(width: 12),
                      Text(feature, style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                )),
            const SizedBox(height: 40),
            
            Text('Version 1.2.0',
                style: TextStyle(fontSize: 12, color: scheme.onSurface.withOpacity(0.4))),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(BuildContext context,
      {required bool isDarkMode,
      required IconData icon,
      required String title,
      required String content}) {
    final scheme = Theme.of(context).colorScheme;
    
    // Theme-dependent colors
    final cardBg = isDarkMode ? scheme.surfaceContainerLow : Colors.white;
    final accentColor = isDarkMode ? scheme.primary : Colors.pink;
    final textColor = isDarkMode ? scheme.onSurface : Colors.black;
          return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDarkMode ? scheme.outlineVariant.withOpacity(0.2) : Colors.transparent
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accentColor, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontWeight: FontWeight.bold, 
                        fontSize: 16,
                        color: textColor)),
                const SizedBox(height: 6),
                Text(content,
                    style: TextStyle(
                        color: textColor.withOpacity(0.8),
                        height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}