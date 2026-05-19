// ignore_for_file: deprecated_member_use, avoid_print

import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List products = [];
  List filteredProducts = [];
  bool isLoading = true;
  TextEditingController controller = TextEditingController();

  Color luxePeach = Colors.white;
  Color black = Colors.black;

  @override
  void initState() {
    super.initState();
    fetchProducts();
    controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> fetchProducts() async {
  try {
    final response = await http.get(Uri.parse(
        'https://raw.githubusercontent.com/ghjkdswe/clothing-api-/refs/heads/main/products.json'));

    print('Status code: ${response.statusCode}');
    print('Body length: ${response.body.length}');
    print('Body preview: ${response.body.substring(0, response.body.length.clamp(0, 300))}');

    if (response.statusCode == 200 && response.body.isNotEmpty) {
      final decoded = json.decode(response.body);
      final List data = decoded is List ? decoded : (decoded['products'] ?? []);
      print('Products loaded: ${data.length}');
      if (data.isNotEmpty) print('First product keys: ${data[0].keys.toList()}');
      if (data.isNotEmpty) print('First product: ${data[0]}');
      setState(() {
        products = data;
        filteredProducts = data;
        isLoading = false;
      });
    } else {
      print('Bad response: ${response.statusCode} - ${response.body}');
      setState(() => isLoading = false);
    }
  } catch (e, stack) {
    print('ERROR: $e');
    print('STACK: $stack');
    setState(() => isLoading = false);
  }
}
 void search(String query) {
  setState(() {
    if (query.isEmpty) {
      filteredProducts = products;
      return;
    }

    final queryWords = query.toLowerCase().trim().split(RegExp(r'\s+'));

    filteredProducts = products.where((item) {
      final title = item['title'].toString().toLowerCase();
      final category = (item['category'] ?? '').toString().toLowerCase();
      final description = (item['description'] ?? '').toString().toLowerCase();

      return queryWords.every((word) =>
          title.contains(word) ||
          category.contains(word) ||
          description.contains(word));
    }).toList();
  });
}

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;


    return Scaffold(
      appBar: AppBar(
        title: const Text("Search"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: TextField(
              controller: controller,
              onChanged: search,
              decoration: InputDecoration(
                hintText: "Find your next statement piece...",
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: isDarkMode
                    ? scheme.surfaceContainerLow
                    : const Color(0xFFF5F7F9),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide:
                      const BorderSide(color: Colors.blueGrey, width: 1.5),
                ),
                suffixIcon: controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 20),
                        onPressed: () {
                          controller.clear();
                          search('');
                        },
                      )
                    : null,
              ),
            ),
          ),
          Expanded(
            child: controller.text.isEmpty
                ? _buildLuxeSuggestions(scheme, isDarkMode)
                : _buildSearchResults(scheme, isDarkMode),
          ),
        ],
      ),
    );
  }

  Widget _buildLuxeSuggestions(ColorScheme scheme, bool isDarkMode) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Recently Viewed", style: _sectionHeaderStyle(isDarkMode)),
            TextButton(
              onPressed: () {},
              child: const Text("Clear All",
                  style: TextStyle(color: Colors.black, fontSize: 12)),
            ),
          ],
        ),
        const Wrap(
          spacing: 8,
          children: [
            Chip(
                label: Text("Silk Dress"),
                backgroundColor: Colors.transparent),
            Chip(
                label: Text("Summer Bag"),
                backgroundColor: Colors.transparent),
          ],
        ),
        const SizedBox(height: 24),
        Text("What's Trending", style: _sectionHeaderStyle(isDarkMode)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 0,
          children: [
            _buildTag("#SummerLinen"),
            _buildTag("#SilkEssentials"),
            _buildTag("#EveningGlow"),
          ],
        ),
        const SizedBox(height: 24),
        Text("Shop by Occasion", style: _sectionHeaderStyle(isDarkMode)),
        const SizedBox(height: 12),
        _buildOccasionCard("Professional & Polished", "Workwear",
            "https://images.unsplash.com/photo-1487222477894-8943e31ef7b2?q=80&w=1000&auto=format&fit=crop"),
        _buildOccasionCard("Resort Ready", "Vacation",
            "https://images.unsplash.com/photo-1520923642038-b4259ace9451?q=80&w=1000&auto=format&fit=crop"),
        _buildOccasionCard("The Midnight Collection", "Gala/Evening",
            "https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?q=80&w=1000&auto=format&fit=crop"),
      ],
    );
  }


  Widget _buildSearchResults(ColorScheme scheme, bool isDarkMode) {
    
  if (isLoading) return const Center(child: CircularProgressIndicator());
  
  if (products.isEmpty) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.cloud_off, size: 60, color: Colors.red),
          SizedBox(height: 12),
          Text('API returned 0 products', style: TextStyle(color: Colors.red, fontSize: 16)),
          Text('Check terminal logs', style: TextStyle(color: Colors.grey, fontSize: 13)),
        ],
      ),
    );
  }

  if (filteredProducts.isEmpty) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 60, color: Colors.grey),
          const SizedBox(height: 12),
          Text('No results for "${controller.text}"',
              style: const TextStyle(color: Colors.grey, fontSize: 16)),
          const SizedBox(height: 8),
          Text('Total products in DB: ${products.length}',
              style: const TextStyle(color: Colors.blue, fontSize: 13)),
        ],
      ),
    );
  }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: filteredProducts.length,
      itemBuilder: (context, index) {
        final item = filteredProducts[index];
        print('Image data for ${item['title']}: ${item['images']}');
        print('Keys: ${item.keys.toList()}');
        print('Full item: $item');
         String imageUrl = '';
          final raw = item['imageUrl'] ?? 
                      item['image'] ?? 
                      item['thumbnail'] ?? 
                      item['photo'] ?? 
                      item['img'] ?? 
                      item['images'] ?? 
              '';
              if (raw is String && raw.isNotEmpty) {
                imageUrl = raw;
              } else if (raw is List && raw.isNotEmpty) {
                imageUrl = raw[0].toString();
              }


        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
          color: isDarkMode ? scheme.surfaceContainerLow : const Color(0xFFF9F9F9),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: imageUrl.isNotEmpty
                  ? Image.network(
                      imageUrl,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 60,
                        height: 60,
                        color: Colors.grey[200],
                        child: const Icon(Icons.image_not_supported,
                            color: Colors.grey),
                      ),
                    )
                  : Container(
                      width: 60,
                      height: 60,
                      color: Colors.grey[200],
                      child: const Icon(Icons.image, color: Colors.grey),
                    ),
            ),
            title: Text(
              item['title'] ?? '',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                "\$${item['price']}",
                style: TextStyle(
                  color: isDarkMode ? Colors.white70 : Colors.blueGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            trailing: const Icon(Icons.arrow_forward_ios,
                size: 14, color: Colors.grey),
            onTap: () {
              // Navigate to product detail
            },
          ),
        );
      },
    );
  }

  TextStyle _sectionHeaderStyle(bool isDarkMode) => TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      fontFamily: 'Serif',
      color: isDarkMode ? Colors.white : black);

  Widget _buildTag(String label) {
    return ActionChip(
      label:
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.black)),
      backgroundColor: luxePeach,
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      side: BorderSide.none,
      onPressed: () {},
    );
  }

  Widget _buildOccasionCard(
      String title, String subtitle, String imageUrl) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.3), BlendMode.darken)),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(subtitle,
                style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 18)),
            Text(title,
                style:
                    const TextStyle(color: Colors.yellow, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
