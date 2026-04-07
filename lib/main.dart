import 'package:flutter/material.dart';

void main() => runApp(const FoodApp());

class FoodApp extends StatelessWidget {
  const FoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: FoodHomeScreen(),
    );
  }
}

class FoodHomeScreen extends StatelessWidget {
  const FoodHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTopNavBar(),
                  const SizedBox(height: 25),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(fontSize: 19, color: Colors.black),
                      children: [
                        TextSpan(text: "Hey Halal, "),
                        TextSpan(
                          text: "Good Afternoon!",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    _buildSearchBar(),
                    const SizedBox(height: 30),
                    _buildSectionHeader("All Categories"),
                    const SizedBox(height: 15),
                    _buildCategoryList(),
                    const SizedBox(height: 30),
                    _buildSectionHeader("Open Restaurants"),
                    const SizedBox(height: 20),
                    
                    // rose garden restaurant 
                    _buildRestaurantCard(
                      name: "Rose Garden Restaurant",
                      desc: "Burger - Chicken - Rice - Wings",
                      imgUrl: "https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=800&q=60",
                      rating: "4.7",
                      delivery: "Free",
                      time: "20 min",
                    ),
                    
                    const SizedBox(height: 30),

                    // gloria restaurant
                    _buildRestaurantCard(
                      name: "Gloria Restaurant",
                      desc: "The food you love",
                      imgUrl: "https://images.unsplash.com/photo-1473093226795-af9932fe5856?auto=format&fit=crop&w=800&q=60",
                      rating: "4.9",
                      delivery: "500",
                      time: "30 min",
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopNavBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.grey[100]),
          child: const Icon(Icons.menu_rounded, size: 24, color: Colors.black),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("DELIVER TO", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 11)),
                Row(
                  children: const [
                    Text("Halal Lab office", style: TextStyle(fontSize: 15)),
                    Icon(Icons.arrow_drop_down, size: 20),
                  ],
                ),
              ],
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFF181C2E), borderRadius: BorderRadius.circular(15)),
          child: const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 20),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(15)),
      child: const TextField(
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: "Search dishes, restaurants",
          prefixIcon: Padding(
            padding: EdgeInsets.only(left: 15),
            child: Icon(Icons.search, color: Colors.grey),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w400)),
        GestureDetector(
          onTap: () {},
          child: Row(
            children: const [
              Text("See All ", style: TextStyle(color: Colors.grey, fontSize: 14)),
              Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 12),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 55,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildCatItem("All", "🔥", true),
          _buildCatItem("Hot Dog", "🌭", false),
          _buildCatItem("Pizza", "🍕", false),
          _buildCatItem("Burger", "🍔", false),
        ],
      ),
    );
  }

  Widget _buildCatItem(String title, String img, bool active) {
    return Container(
      margin: const EdgeInsets.only(right: 12, bottom: 5),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: active ? Colors.orange : Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), offset: const Offset(0, 4), blurRadius: 8)],
      ),
      child: Row(
        children: [
          Text(img, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 8),
          Text(title, style: TextStyle(color: active ? Colors.white : Colors.black, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  
  Widget _buildRestaurantCard({
    required String name,
    required String desc,
    required String imgUrl,
    required String rating,
    required String delivery,
    required String time,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            imgUrl, 
            height: 190, 
            width: double.infinity, 
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 12),
        Text(name, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        Text(desc, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.star, color: Colors.orange, size: 20),
            Text(" $rating ", style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 20),
            const Icon(Icons.local_shipping, color: Colors.orange, size: 20),
            Text(" $delivery"),
            const SizedBox(width: 20),
            const Icon(Icons.access_time, color: Colors.orange, size: 20),
            Text(" $time"),
          ],
        )
      ],
    );
  }
}