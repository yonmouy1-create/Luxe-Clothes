// ignore_for_file: unused_element, unused_local_variable

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:midterm/start/gridstyle_logic.dart';
import 'package:midterm/start/product_service.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'product_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'theme_logic.dart';    
import 'counter_logic.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'detail_screen.dart';
// import 'cart_provider.dart';
import 'cart_screen.dart';
import 'favorite_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showUpIcon = false;
  bool _gridStyle = false;
  final _scroller = ScrollController();
  
  // Search State
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  
  // Data Fetching
  late Future<List<ProductModel>> _futureData;

  @override
  void initState() {
    super.initState();
    _futureData = ProductService().readApiData(); 
    
    _scroller.addListener(() {
      if (_scroller.position.pixels < 500) {
        if (_showUpIcon) setState(() => _showUpIcon = false);
      } else {
        if (!_showUpIcon) setState(() => _showUpIcon = true);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      floatingActionButton: _showUpIcon ? _buildFloating() : null,
      drawer: _buildDrawer(),
      body: _buildBody(),
    );
  }
  Widget _buildLoading() {
    return Skeletonizer(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: double.maxFinite,
                height: 200,
                color: Colors.pink,
              ),
              Text("a das dsd as da ds dsa da"),
              Text("da ds dsa da"),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildSkeletonizer(){
    bool isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    double screenWidth = MediaQuery.of(context).size.width;


    return Skeletonizer(
      child: GridView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth > 1000 ? (screenWidth - 1000) / 2 : 8,
          vertical: 8,
        ),
        // controller: _scroller,
        // physics: BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: _gridStyle ? (isLandscape ? 4 : 2) : 1,
          childAspectRatio: _gridStyle ? 3 / 5 : 3 / 3,
        ),
        itemCount: 20,
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(8),
                    child: Container(
                      width: double.maxFinite,
                      height: double.maxFinite,
                      color: Colors.grey,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "asd asd asd sd asd sad asd",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  width: double.maxFinite,
                  padding: const EdgeInsets.all(8.0),
                  child: Text("asdasd sa d", textAlign: TextAlign.right),
                ),
              ],
            ),
          );
        },
      ),
    );
  }


  Widget _buildDrawer() {
   // return Drawer(backgroundColor: Theme.of(context).colorScheme.primary);
   return  Drawer(
  child: Column( // Changed to Column to allow for the Spacer at the bottom
    children: [
      Expanded(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Updated Header with your brand details
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 20, 3, 116), // Matches the red in image_8548ef.png
              ),
              accountName: const Text(
                "LUXE CLOTHES", 
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              accountEmail: const Text("support@luxeclothes.com"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                // Replace with your local asset path for the logo in watermarked_img_6703103129658064829.png
                child: Padding(
                  padding: const EdgeInsets.all(11.0),

                  child: Image.network('data:image/jpeg;base64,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',)
                ),
              ),
            ),
            
            ListTile(
              leading: const Icon(Icons.collections_sharp),
              title: const Text('Men\'s Clothes'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.collections),
              title: const Text('Women\'s Clothes'),
              onTap: () => Navigator.pop(context),
            ),

            ListTile(
              leading: const Icon(Icons.collections),
              title: const Text('Kids\'s Clothes'),
              onTap: () => Navigator.pop(context),
            ),
            
            const Divider(),
            ListTile(
                leading: const Icon(Icons.favorite_border),
                title: const Text("Favorites"),
                onTap: () {
                  // Closes the drawer sidebar first
                  Navigator.pop(context);


                  // 🟢 NAVIGATES DIRECTLY TO THE FAVORITE SCREEN
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const FavoriteScreen()),
                  );
                },
              ),
            // ListTile(
            //   leading: const Icon(Icons.favorite_border),
            //   title: const Text('Favorite'),
            //   onTap: () => Navigator.pop(context),
            // ),
            // ListTile(
            //   leading: const Icon(Icons.shopping_cart_outlined),
            //   title: const Text('My Cart'),
            //   onTap: () => Navigator.pop(context),
            // ),
            ListTile(
              leading: const Icon(Icons.shopping_cart_checkout_outlined),
              title: const Text("My Cart"),
              onTap: () {
                Navigator.pop(context); 
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CartScreen()),
                );
              },
),
          ],
        ),
      ),
      
      const Divider(),
      ListTile(
        leading: const Icon(Icons.settings),
        title: const Text('Settings'),
        onTap: () => Navigator.pop(context),
      ),
      const SizedBox(height: 20), 
    ],
  ),
);
  }
  
  
  AppBar _buildAppBar() {
    bool dark = context.watch<ThemeLogic>().dark;
    _gridStyle = context.watch<GridstyleLogic>().gridStyle;
    return AppBar(
      title: const Text("Luxe clothes"),
      actions: [
        IconButton(
          onPressed: () => context.read<ThemeLogic>().toggleDark(),
          icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
        ),
        IconButton(
          onPressed: () => context.read<CounterLogic>().decrease(),
          icon: const Icon(Icons.remove),
        ),
        IconButton(
          onPressed: () => context.read<CounterLogic>().increase(),
          icon: const Icon(Icons.add),
        ),
        IconButton(
          onPressed: () {
            // setState(() {
            //   _gridStyle = !_gridStyle;
            // });
            context.read<GridstyleLogic>().toggleStyle();
          },
          icon: Icon(_gridStyle ? Icons.list : Icons.grid_on),
        ),
      ],
    );
  }
  
   Future<String> _readFakeData() {
    return Future.delayed(Duration(seconds: 2), () {
      return "Some Fake Data";
    });
  }

  Future<List<Map<String, dynamic>>> _readApiData() async {
    try {
      http.Response response = await http.get(
        Uri.parse("https://raw.githubusercontent.com/ghjkdswe/clothing-api-/refs/heads/main/products.json"),
      );
      if (response.statusCode == 200) {
        String res = response.body;

        List list = jsonDecode(res);
        List<Map<String, dynamic>> jsonList = list
            .map((x) => x as Map<String, dynamic>)
            .toList();
        return jsonList;
      } else {
        throw Exception("Error status code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }


  Widget _buildBody() {
    return Column(
      children: [
        // Search Bar Section
        Padding(
          padding: const EdgeInsets.all(10),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: "Find Products...",
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
            ),
            onChanged: (value) {
              setState(() => _searchQuery = value);
            },
          ),
        ),

        // Product Display Section
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              setState(() {
                _futureData = ProductService().readApiData();
              });
            },
            child: FutureBuilder<List<ProductModel>>(
              future: _futureData,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return _buildSkeletonizer();
                }
                
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Error: ${snapshot.error}"),
                        const SizedBox(height: 10),
                        FilledButton(
                          onPressed: () {
                            setState(() {
                              _futureData = ProductService().readApiData();
                            });
                          },
                          child: const Text("RETRY"),
                        ),
                      ],
                    ),
                  );
                }

                if (snapshot.hasData) {
                  final items = snapshot.data!.where((p) => 
                    p.title.toLowerCase().contains(_searchQuery.toLowerCase())
                  ).toList();

                  if (items.isEmpty) {
                    return const Center(child: Text("No products found"));
                  }

                  return _buildGridView(items);
                
                }

                return const Center(child: Text("No data available"));
              },
            ),
          ),
        ),
      ],
    );
  }
  
  

  Widget _buildGridView(List<ProductModel> items) {
  
    bool isLandscape = 
    MediaQuery.of(context).orientation == Orientation.landscape;

    double screenWidth = MediaQuery.of(context).size.width;
    return GridView.builder(
      padding:  EdgeInsets.symmetric(
        horizontal: screenWidth > 1000 ? (screenWidth - 1000) / 2 : 8,
      ),
      controller: _scroller,
      physics: BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        // crossAxisCount: 2,
        // childAspectRatio: 3/5,


        crossAxisCount: _gridStyle ? (isLandscape ? 4:2) : 1,
        childAspectRatio: _gridStyle ? 3 / 5 : 4 / 3,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
       final item = items[index];
       return InkWell(
       onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => DetailScreen(item)),
        );
      },
      child: Card(
          child: Column(
            children: [
               Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: item.images.isNotEmpty
                        ? item.images[0]
                        : "https://picsum.photos/300",

                    placeholder: (_, _) => Container(
                      color: Colors.grey,
                    ),

                    errorWidget: (_, _, _) => Container(
                      color: Colors.grey.shade800,
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    width: double.maxFinite,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      //  style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8), 
                Align(
                  alignment: Alignment.centerRight, 
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  
                  child: Text(
                    "USD ${item.price}",
                    style: const TextStyle(
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  )
                ),
                  ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFloating() {
    return FloatingActionButton(
      onPressed: () {
        _scroller.animateTo(
          0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      },
      child: const Icon(Icons.arrow_upward),
    );
  }
}
