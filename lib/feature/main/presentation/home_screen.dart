import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:marketplace/feature/main/presentation/detail_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../shared/circle_button.dart';
import '../../../shared/sized_box_widget.dart';
import '../model/brands_model.dart';
import '../model/products_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  int? selectedBrandId;
  String? searchText;
  Timer? _debounce;

  void logout() async {
    try {
      await Supabase.instance.client.auth.signOut();

      if (!mounted) return;

      Navigator.pushReplacementNamed(context, '/login');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<List<BrandsModel>> fetchBrands() async {
    final response = await Supabase.instance.client
        .from('brands')
        .select()
        .order('title');

    return (response as List)
        .map((brand) => BrandsModel.fromJson(brand))
        .toList();
  }

  Future<List<ProductModel>> fetchProducts({
    int? brandId,
    String? searchText,
  }) async {
    var query = Supabase.instance.client.from('product').select();

    if (brandId != null) {
      query = query.eq('brand_id', brandId);
    }

    if (searchText != null) {
      query = query.ilike('name', '%$searchText%');
    }
    final response = await query;

    return (response as List)
        .map((product) => ProductModel.fromJson(product))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: const CustomAppDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (BuildContext context) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: InkWell(
                borderRadius: BorderRadius.circular(30),
                onTap: () {
                  Scaffold.of(context).openDrawer();
                },
                child: const CircleAvatar(
                  backgroundColor: Color(0xFFF5F6FA),
                  backgroundImage: AssetImage('assets/icons/menu2.png'),
                ),
              ),
            );
          },
        ),
        actions: [
          CircleAvatar(
            backgroundColor: Color(0xFFF5F6FA),
            child: IconButton(
              onPressed: () {},
              icon: Image.asset('assets/icons/bag (2).png'),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CustomScrollView(
          slivers: [
            SizesBoxWidget(height: 20),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: .start,
                mainAxisSize: .min,
                children: [
                  Text(
                    'Hello',
                    style: TextStyle(fontSize: 28, fontWeight: .w600),
                  ),
                  Text(
                    'Welcome to Laza.',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: .w400,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),//HELLO, WELCOME
            SizesBoxWidget(height: 20),
            SearchBody(
              onChanged: (value) {

                if (_debounce?.isActive ?? false) _debounce!.cancel();


                _debounce = Timer(const Duration(milliseconds: 500), () {
                  setState(() {
                    searchText = value
                        .trim();
                  });
                });
              },
            ),
            SizesBoxWidget(height: 20),
            SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: .spaceBetween,
                mainAxisSize: .min,
                children: [
                  Text(
                    'Choose Brand',
                    style: TextStyle(fontSize: 17, fontWeight: .w700),
                  ),
                  Text(
                    'View All',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: .w400,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ), //CHOOSE BRAND
            SizesBoxWidget(height: 20),
            CategoryBody(
                brands: fetchBrands(),
                selectedBrandId: selectedBrandId,
                onTap: (brandId) {
                  setState(() {
                    selectedBrandId = (selectedBrandId == brandId)
                        ? null
                        : brandId;
                  });
                },
              ),
            SizesBoxWidget(height: 20),
            ProductBody(
                  products: fetchProducts(
                    brandId: selectedBrandId,
                    searchText: searchText,
                  ),
                ),
          ],
        ),
      ),
    );
  }
}





class ProductBody extends StatelessWidget {
  final Future<List<ProductModel>> products;

  const ProductBody({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: FutureBuilder<List<ProductModel>>(
        future: products,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: CircularProgressIndicator(),
              ),
            );
          }
          if (snapshot.hasError) {
            return Center(
              child: Text("Ошибка: ${snapshot.error}"),
            );
          }

          final products = snapshot.data ?? [];
          if (products.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text("Продукты не найдены"),
              ),
            );
          }

          return GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: snapshot.data!.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.57,
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailScreen(productsModel: product),
                    ),
                  );
                },
                child: Container(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 250,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(15)
                        ),
                        child: Column(
                          crossAxisAlignment: .end,
                          mainAxisAlignment: .spaceBetween,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () {
                              },
                              icon: Icon(Icons.favorite_border),
                            ),
                            Image.network(
                              product.imageUrl,
                              fit: BoxFit.cover,

                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Text(snapshot.data![index].name,style: TextStyle(fontSize: 15,fontWeight: .bold),),
                          Text('${snapshot.data![index].price}'),
                        ],
                      ),

                    ],
                  ),

                ),
              );
            },
          );
        },
      ),
    );
  }
}



class SearchBody extends StatelessWidget {
  final Function(String)? onChanged;

  const SearchBody({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Row(
        mainAxisSize: .min,
        children: [
          Expanded(
            child: TextField(
              onChanged: onChanged,
              decoration: InputDecoration(
                filled: true,
                fillColor: Color(0xFFF5F6FA),
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                contentPadding: EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(borderSide: .none),
              ),
            )
          ),
          SizedBox(width: 10),
          Container(
            alignment: Alignment.center,
            width: 50,
            height: 50,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color(0xFF9775FA),
            ),
            child: Center(
              child: IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.mic_none,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



class CategoryBody extends StatelessWidget {
  final Future<List<BrandsModel>> brands;
  final int? selectedBrandId;
  final ValueChanged<int> onTap;

  const CategoryBody({
    super.key,
    required this.brands,
    this.selectedBrandId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: FutureBuilder<List<BrandsModel>>(
        future: brands,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Text("Ошибка: ${snapshot.error}");
          }

          final brands = snapshot.data ?? [];

          if (brands.isEmpty) {
            return const Text("Бренды не найдены");
          }

          return SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: brands.length,
              itemBuilder: (context, index) {
                final brand = brands[index];
                final isSelected = brand.id == selectedBrandId;
                return GestureDetector(
                  onTap: () => onTap(brand.id),
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    decoration: BoxDecoration(
                      color: Color(0xFFF5F6FA),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: isSelected
                            ? Colors.deepPurpleAccent
                            : Colors.white,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      children: [
                        Container(
                          child: Image.network(
                            snapshot.data![index].image,
                            height: 40,
                            width: 40,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 11),
                        Text(
                          brand.title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}



class CustomAppDrawer extends StatefulWidget {
  const CustomAppDrawer({super.key});

  @override
  State<CustomAppDrawer> createState() => _CustomAppDrawerState();
}
class _CustomAppDrawerState extends State<CustomAppDrawer> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              MenuCloseButton(),
              const SizedBox(height: 30),
              UserProfileSection(onTap: () {}),
              const SizedBox(height: 40),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      DrawerTile(
                        onTap: () {},
                        icon: Icons.wb_sunny_outlined,
                        title: 'Dark Mode',
                        trailing: CupertinoSwitch(
                          value: isDarkMode,
                          activeColor: Colors.deepPurpleAccent,
                          onChanged: (v) => setState(() => isDarkMode = v),
                        ),
                      ),
                      DrawerTile(
                        onTap: () {},
                        icon: Icons.info_outline,
                        title: 'Account Information',
                      ),
                      DrawerTile(
                        onTap: () {},
                        icon: Icons.lock_outline,
                        title: 'Password',
                      ),
                      DrawerTile(
                        onTap: () {},
                        icon: Icons.shopping_bag_outlined,
                        title: 'Order',
                      ),
                      DrawerTile(
                        onTap: () {},
                        icon: Icons.card_membership,
                        title: ' My Cards',
                      ),
                      DrawerTile(
                        onTap: () {},
                        icon: Icons.favorite_border,
                        title: 'Wishlist ',
                      ),
                      DrawerTile(
                        onTap: () {},
                        icon: Icons.settings_outlined,
                        title: 'Settings ',
                      ),
                    ],
                  ),
                ),
              ),
              LogoutButton(onTap: () {}),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}



class DrawerTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;

  const DrawerTile({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.black87),
            const SizedBox(width: 16),
            Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

class LogoutButton extends StatelessWidget {
  final Function()? onTap;

  const LogoutButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: const Row(
          children: [
            Icon(Icons.logout, color: Colors.redAccent),
            SizedBox(width: 16),
            Text(
              'Logout',
              style: TextStyle(fontSize: 16, color: Colors.redAccent),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuCloseButton extends StatelessWidget {
  const MenuCloseButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: () => Scaffold.of(context).closeDrawer(),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.sort, color: Colors.black87),
      ),
    );
  }
}

class UserProfileSection extends StatelessWidget {
  final VoidCallback? onTap;

  const UserProfileSection({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundImage: AssetImage('assets/image/women.png'),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: const [
                Text(
                  'Mrh Raju',
                  style: TextStyle(fontSize: 18, fontWeight: .w600),
                ),
                SizedBox(height: 4),
                Text('Verified Profile'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


