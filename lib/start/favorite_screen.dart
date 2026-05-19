import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'favorite_provider.dart'; 

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    const luxeBrown = Color(0xFF3E1108);
    const luxeSoftRed = Color(0xFFE57373);

    // Read values dynamically from your global FavoriteProvider state
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    final favorites = favoriteProvider.favoriteItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text('The Luxe favorite List'),
      ), 
      body: favorites.isEmpty
          ? _buildEmptyState(scheme)
          : CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = favorites[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 16),
                          elevation: 0,
                          color: isDarkMode ? scheme.surfaceContainerLow : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                                color: isDarkMode
                                    ? scheme.outlineVariant.withOpacity(0.2)
                                    : Colors.transparent),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: CachedNetworkImage(
                                    imageUrl: item.images.isNotEmpty ? item.images.first : '',
                                    width: 80,
                                    height: 80,
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) => Container(
                                      color: scheme.primaryContainer.withOpacity(0.2),
                                      child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                    ),
                                    errorWidget: (context, url, error) => Container(
                                      color: scheme.errorContainer,
                                      child: const Icon(Icons.broken_image),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.title,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                            color: isDarkMode ? scheme.onSurface : Colors.black),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        "USD ${item.price.toStringAsFixed(2)}",
                                        style: TextStyle(

                                            fontSize: 15,
                                            color: scheme.onSurfaceVariant),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        item.inStock ? "Price Drop Alert!" : "Out of Stock",
                                        style: const TextStyle(
                                            color: luxeSoftRed,
                                            fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: isDarkMode ? scheme.primary : luxeBrown,
                                    foregroundColor: isDarkMode ? scheme.onPrimary : Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  ),
                                  child: const Text('Add to Cart', style: TextStyle(fontSize: 12)),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      childCount: favorites.length,
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildEmptyState(ColorScheme scheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite_border, size: 80, color: scheme.primary.withOpacity(0.3)),
          const SizedBox(height: 20),
          const Text("Your heart is empty!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
