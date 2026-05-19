// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'product_model.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'favorite_provider.dart'; 
import 'cart_provider.dart';
import 'cart_screen.dart';

class DetailScreen extends StatefulWidget {
  final ProductModel item;
  const DetailScreen(this.item, {super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String selectedSize = 'M'; // Default selection
  Color selectedColor = Colors.black;
  late bool isFavorited; // Tracks favorite status dynamically

  @override
  void initState() {
    super.initState();
    final favoriteProvider = Provider.of<FavoriteProvider>(context, listen: false);
    isFavorited = favoriteProvider.isProductFavorited(widget.item);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Details"),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomAction(),
    );
  }

  Widget _buildBody() {
    double screenWidth = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1000 ? (screenWidth - 1000) / 2 : 0,
      ),
      child: _buildContent(),
    );
  }

  Widget _buildContent() {
    final item = widget.item;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSlideshow(item.images),

        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      item.title,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Text(
                    "USD ${item.price.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 20, color: Colors.blueAccent, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              
              Row(
                children: [
                  Icon(
                    item.inStock ? Icons.check_circle_outline : Icons.highlight_off,
                    color: item.inStock ? Colors.green : Colors.red,
                    size: 18,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    item.inStock ? "In Stock" : "Out of Stock",
                    style: TextStyle(
                      color: item.inStock ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text("Description", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),


              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDarkMode ? scheme.surfaceContainerLow : Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDarkMode ? scheme.outlineVariant : Colors.grey.shade200,
                  ),
                ),
                child: Text(
                  item.description,
                  style: TextStyle(
                    color: isDarkMode ? scheme.onSurface.withOpacity(0.9) : Colors.grey.shade800,
                    height: 1.6,
                    fontSize: 15,
                  ),
                ),
              ),

              const SizedBox(height: 15),
              const Text("Select Size", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              _buildSizeSelector(),
              
              const SizedBox(height: 15),
              _buildSpecs(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSizeSelector() {
    List<String> sizes = ['S', 'M', 'L', 'XL'];
    return Row(
      children: sizes.map((size) {
        bool isSelected = selectedSize == size;
        return GestureDetector(
          onTap: () => setState(() => selectedSize = size),
          child: Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? Colors.green : Colors.white,
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              size,
              style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.bold),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSpecs() {
    return const ExpansionTile(
      title: Text("Specifications", style: TextStyle(fontWeight: FontWeight.bold)),
      tilePadding: EdgeInsets.zero,
      children: [
        ListTile(title: Text("Material"), trailing: Text("100% Organic Cotton")),
        ListTile(title: Text("Fit"), trailing: Text("Oversized / Relaxed")),
        ListTile(title: Text("Care"), trailing: Text("Machine Washable")),
      ],
    );
  }

  Widget _buildBottomAction() {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    bool isAvailable = widget.item.inStock;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.black : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDarkMode ? Colors.white10 : Colors.grey.shade200,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Favorite Button Container
            Container(
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.black : Colors.white,
                border: Border.all(
                  color: isFavorited ? Colors.red.shade300 : Colors.grey.shade300,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                onPressed: () {
                  setState(() {
                    isFavorited = !isFavorited;
                  });

                  // 🟢 FIXED: Using FavoriteProvider class instead of FavoriteScreen widget
                  final favoriteProvider = Provider.of<FavoriteProvider>(context, listen: false);


                  if (isFavorited) {
                    favoriteProvider.addToFavorites(widget.item);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${widget.item.title} added to Favorites"),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  } else {
                    favoriteProvider.removeFromFavorites(widget.item);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${widget.item.title} removed from Favorites"),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  }
                },
                icon: Icon(
                  isFavorited ? Icons.favorite : Icons.favorite_border,
                  color: isFavorited ? Colors.red : (isDarkMode ? Colors.white : Colors.black),
                ),
              ),
            ),
            const SizedBox(width: 12),
             Expanded(
              flex: 1,
              child: OutlinedButton(
                onPressed: isAvailable ? () {
                  // Save product inside our dynamic Cart state
                  Provider.of<CartProvider>(context, listen: false).addToCart(widget.item);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${widget.item.title} added to Cart!"),
                      duration: const Duration(seconds: 1),
                    ),
                  );

                  // Navigate seamlessly straight into our Cart screen page view
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
                } : null,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: isAvailable ? Colors.pink : Colors.grey.shade300),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  "Cart",
                  style: TextStyle(
                    color: isAvailable ? Colors.pink : Colors.grey.shade400,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Expanded(
            //   flex: 2,
            //   child: ElevatedButton(
            //     onPressed: isAvailable ? () {} : null,
            //     style: ElevatedButton.styleFrom(
            //       backgroundColor: isAvailable ? Colors.deepOrange : Colors.grey.shade400,
            //       foregroundColor: Colors.white,
            //       elevation: 0,
            //       padding: const EdgeInsets.symmetric(vertical: 16),
            //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            //     ),
            //     child: Text(
            //       isAvailable ? "Buy Now" : "Out of Stock",
            //       style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            //     ),
            //   ),
            // ),
            
          ],
        ),
      ),
    );
  }


  Widget _buildSlideshow(List<String> images) {
    return CarouselSlider.builder(
      itemCount: images.length,
      options: CarouselOptions(
        aspectRatio: 4 / 3,
        viewportFraction: 0.8,
      ),
      itemBuilder: (context, index, viewIndex) {
        final item = images[index];
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: item,
              memCacheWidth: 1000,
              placeholder: (context, url) => Container(color: Colors.grey),
              errorWidget: (context, url, error) => Container(color: Colors.grey.shade800),
              width: double.maxFinite,
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }
}
