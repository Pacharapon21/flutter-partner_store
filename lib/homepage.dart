import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int _selectedCategoryIndex = 0;
  int _currentBottomNavIndex = 1; // Partner Store is selected
  bool _isMapView = false; // Toggle between list and map view

  final List<String> categories = ["ทั้งหมด", "คาเฟ่", "ร้านอาหาร", "ช้อปปิ้ง"];
  final List<IconData> categoryIcons = [
    Icons.grid_view_rounded,
    Icons.local_cafe_rounded,
    Icons.restaurant_rounded,
    Icons.shopping_bag_rounded,
  ];

  final List<Map<String, dynamic>> stores = [
    {
      'name': 'G1',
      'type': 'คาเฟ่',
      'distance': '116.5 km',
      'rating': '4.3',
      'reviews': '99',
      'tags': ['รักษ์โลก', 'Eco-Friendly', 'แก้วพกพา'],
      'points': '0 GP',
      'imageUrl':
          'https://images.unsplash.com/photo-1597848212624-a19eb35e2651?w=200&auto=format&fit=crop&q=80', // Sunflower
      'isVerified': true,
    },
    {
      'name': 'Light up cafe x Nimman',
      'type': 'คาเฟ่',
      'distance': '115.5 km',
      'rating': '4.2',
      'reviews': '22',
      'tags': ['รักษ์โลก', 'Eco-Friendly', 'ลดขยะ'],
      'points': '0 GP',
      'imageUrl':
          'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=200&auto=format&fit=crop&q=80', // Cafe
      'isVerified': true,
    },
    {
      'name': 'Cafe Amazon',
      'type': 'ร้านกาแฟ',
      'distance': '1.2 km',
      'rating': '4.8',
      'reviews': '120',
      'tags': ['รักษ์โลก', 'แก้วพกพา'],
      'points': '0 GP',
      'imageUrl':
          'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=200&auto=format&fit=crop&q=80', // Coffee cup
      'isVerified': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Premium off-white background
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFFFFF3E0), // Soft orange/peach background
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(6),
              child: const Icon(
                Icons.eco_rounded,
                color: Color(
                  0xFFFF6D00,
                ), // Orange leaf logo representing GreenPoint in orange/black/white theme
                size: 20,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              "GreenPoint",
              style: TextStyle(
                color: Color(0xFF1E1E1E),
                fontWeight: FontWeight.w900,
                fontSize: 22,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.notifications_outlined,
                      color: Color(0xFF1E1E1E),
                      size: 24,
                    ),
                    onPressed: () {},
                  ),
                ),
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: const Text(
                      '1',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Top Section (Search & Categories & Tabs) in a White Card for clean layout
            Container(
              color: Colors.white,
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: 0,
                top: 8,
              ),
              child: Column(
                children: [
                  // Search & Filter
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F3F4),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: const TextField(
                            decoration: InputDecoration(
                              hintText: "ค้นหาร้านค้า, ประเภท, สถานที่...",
                              hintStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                              prefixIcon: Icon(
                                Icons.search,
                                color: Colors.grey,
                                size: 20,
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 12,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        height: 48,
                        width: 48,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF1F3F4),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.tune_rounded,
                            color: Color(0xFF1E1E1E),
                            size: 20,
                          ),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Categories Horizontal Scroll
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: List.generate(categories.length, (index) {
                        final isSelected = _selectedCategoryIndex == index;
                        return Padding(
                          padding: const EdgeInsets.only(
                            right: 8.0,
                            bottom: 4.0,
                          ),
                          child: ChoiceChip(
                            showCheckmark: false,
                            avatar: Icon(
                              categoryIcons[index],
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF1E1E1E),
                              size: 16,
                            ),
                            label: Text(
                              categories[index],
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : const Color(0xFF1E1E1E),
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 13,
                              ),
                            ),
                            selected: isSelected,
                            selectedColor: const Color(
                              0xFFFF6D00,
                            ), // Vibrant Orange for selected
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                color: isSelected
                                    ? const Color(0xFFFF6D00)
                                    : Colors.grey.shade300,
                                width: 1,
                              ),
                            ),
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategoryIndex = index;
                              });
                            },
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Custom Tab Switcher (รายชื่อร้าน vs แผนที่)
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _isMapView = false;
                            });
                          },
                          child: Column(
                            children: [
                              Text(
                                "รายชื่อร้าน",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: !_isMapView
                                      ? const Color(0xFF1E1E1E)
                                      : Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                height: 3,
                                decoration: BoxDecoration(
                                  color: !_isMapView
                                      ? const Color(0xFFFF6D00)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(1.5),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _isMapView = true;
                            });
                          },
                          child: Column(
                            children: [
                              Text(
                                "แผนที่",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: _isMapView
                                      ? const Color(0xFF1E1E1E)
                                      : Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                height: 3,
                                decoration: BoxDecoration(
                                  color: _isMapView
                                      ? const Color(0xFFFF6D00)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(1.5),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: _isMapView
                  ? _buildMapView()
                  : SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 1. Featured Card ("ร้านที่คุณสนับสนุนมากที่สุด")
                            _buildFeaturedCard(),
                            const SizedBox(height: 20),

                            // 2. Section Header: "ร้านค้าที่ร่วมโครงการ GreenPoint" & "เรียงตาม"
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: const [
                                    Icon(
                                      Icons.group_outlined,
                                      color: Color(0xFF1E1E1E),
                                      size: 20,
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      "ร้านค้าที่ร่วมโครงการ GreenPoint",
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF1E1E1E),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: const [
                                    Text(
                                      "เรียงตาม: ใกล้สุด",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      size: 16,
                                      color: Colors.grey,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            // 3. Store List Items
                            ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: stores.length,
                              itemBuilder: (context, index) {
                                return _buildStoreItemCard(stores[index]);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.grey.shade200, width: 1),
          ),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFFFF6D00), // Orange for active item
          unselectedItemColor: Colors.grey.shade500,
          currentIndex: _currentBottomNavIndex,
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          onTap: (index) {
            setState(() {
              _currentBottomNavIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, size: 24),
              activeIcon: Icon(Icons.home, size: 24),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.storefront_outlined, size: 24),
              activeIcon: Icon(Icons.storefront, size: 24),
              label: "Partner Store",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.qr_code_scanner_rounded, size: 24),
              label: "Scan",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded, size: 24),
              activeIcon: Icon(Icons.person_rounded, size: 24),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }

  // Widget to build the Mock Map View
  Widget _buildMapView() {
    return Container(
      color: Colors.grey.shade100,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.map_outlined, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text(
              "แผนที่ร้านค้า (Map View)",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "ฟังก์ชันแผนที่จะแสดงที่นี่",
              style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
            ),
          ],
        ),
      ),
    );
  }

  // Widget to build the Highlighted Card ("ร้านที่คุณสนับสนุนมากที่สุด")
  Widget _buildFeaturedCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBF7), // Extremely light orange/white shade
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFFFFE0B2), // Light peach border
          width: 1.5,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Eco Tag Badge
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9), // Light green tag
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.eco_rounded, color: Color(0xFF2E7D32), size: 14),
                  SizedBox(width: 4),
                  Text(
                    "ร้านที่คุณสนับสนุนมากที่สุด",
                    style: TextStyle(
                      color: Color(0xFF2E7D32),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Store Info & Product Image Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Info Column
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Store name "11" with verified badge
                      Row(
                        children: const [
                          Text(
                            "11",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF1E1E1E),
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(
                            Icons.verified_rounded,
                            color: Color(0xFF4CAF50), // Verified green badge
                            size: 18,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),

                      // Rating & Categories
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: Colors.amber,
                            size: 16,
                          ),
                          const SizedBox(width: 2),
                          const Text(
                            "4.8",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            " | คาเฟ่ | 116.4 km",
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Accumulated Points Container (Sub-card inside)
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.grey.shade100,
                              width: 1,
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "แต้มสะสมจากร้านนี้",
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 10,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: const [
                                      Text(
                                        "0 GP",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                          color: Color(
                                            0xFFFF6D00,
                                          ), // Theme Orange for points
                                        ),
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        "จาก 8 รายการ",
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const Icon(
                                Icons.chevron_right_rounded,
                                color: Colors.grey,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),

                // Image Column
                Stack(
                  children: [
                    // Product image (Lay's)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1566478989037-eec170784d0b?w=200&auto=format&fit=crop&q=80', // Premium food/chips photo
                        width: 96,
                        height: 96,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          // Fallback container if network error
                          return Container(
                            width: 96,
                            height: 96,
                            color: Colors.amber.shade100,
                            child: const Icon(
                              Icons.fastfood,
                              color: Colors.amber,
                              size: 32,
                            ),
                          );
                        },
                      ),
                    ),
                    // Heart Icon overlay
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Container(
                        height: 28,
                        width: 28,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.favorite_border_rounded,
                          color: Colors.red,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),

            // "ดูรายละเอียด" button aligned right
            Align(
              alignment: Alignment.centerRight,
              child: SizedBox(
                height: 38,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(
                      0xFF1E1E1E,
                    ), // Black button for premium contrast
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    elevation: 0,
                  ),
                  child: const Text(
                    "ดูรายละเอียด",
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget to build individual store items
  Widget _buildStoreItemCard(Map<String, dynamic> store) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Colors.grey.shade200, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Store logo/image (Rounded corners rectangle)
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: (store['imageUrl'] != null && (store['imageUrl'] as String).isNotEmpty)
                      ? Image.network(
                          store['imageUrl'] as String,
                          width: 64,
                          height: 64,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 64,
                              height: 64,
                              color: Colors.grey.shade200,
                              child: const Icon(
                                Icons.store,
                                color: Colors.grey,
                                size: 28,
                              ),
                            );
                          },
                        )
                      : Container(
                          width: 64,
                          height: 64,
                          color: Colors.grey.shade200,
                          child: const Icon(
                            Icons.store,
                            color: Colors.grey,
                            size: 28,
                          ),
                        ),
                ),
                const SizedBox(width: 12),

                // Middle Store Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name & Verified Badge
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              store['name'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Color(0xFF1E1E1E),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (store['isVerified'] == true) ...[
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.verified_rounded,
                              color: Color(0xFF4CAF50),
                              size: 14,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 3),

                      // Rating & type & distance
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: Colors.amber,
                            size: 14,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            store['rating'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                          Text(
                            " (${store['reviews']} รีวิว) | ${store['type']} | ${store['distance']}",
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Eco-tags Row
                      Wrap(
                        spacing: 4,
                        runSpacing: 4,
                        children: (store['tags'] as List<String>).map((tag) {
                          return Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F5E9),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            child: Text(
                              tag,
                              style: const TextStyle(
                                color: Color(0xFF2E7D32),
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),

                // Right side Points
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      "แต้มจากร้านนี้",
                      style: TextStyle(color: Colors.grey, fontSize: 9),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      store['points'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Color(0xFF1E1E1E),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Bottom action "ดูรายละเอียด" button aligned right
            Align(
              alignment: Alignment.centerRight,
              child: SizedBox(
                height: 32,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: Color(0xFFFF6D00),
                      width: 1,
                    ), // Orange border
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                  ),
                  child: const Text(
                    "ดูรายละเอียด",
                    style: TextStyle(
                      color: Color(0xFFFF6D00), // Orange text
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
