import 'package:flutter/material.dart';
import 'package:pemesanan_tiket/routes/routes.dart';

class Firstpage extends StatefulWidget {
  const Firstpage({super.key});

  @override
  State<Firstpage> createState() => _FirstpageState();
}

class _FirstpageState extends State<Firstpage> {
  final ScrollController _scrollController = ScrollController();
  final PageController _carouselController = PageController();

  bool _isScrolled = false;
  int _selectedIndex = 0;
  int _currentCarouselIndex = 0;
  bool _autoScrollEnabled = true;

  // Data carousel penginapan
  final List<Map<String, dynamic>> _accommodations = [
    {
      'image': 'assets/images/pantai1.jpeg',
      'name': 'Lembang Hill',
      'price': 'Rp 850.000',
      'location': 'Puncak, Bogor'
    },
    {
      'image': 'assets/images/pantai2.jpeg',
      'name': 'jambudipa',
      'price': 'Rp 1.200.000',
      'location': 'Kuta, Bali'
    },
    {
      'image': 'assets/images/konoha.jpeg',
      'name': 'Konoha',
      'price': 'Rp 950.000',
      'location': 'Desa Api, Konoha'
    },
    {
      'image': 'assets/images/kazuha.jpeg',
      'name': 'Durian runtuh',
      'price': 'Rp 750.000',
      'location': 'Jakarta Pusat'
    },
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _startCarouselAutoScroll();
  }

  void _startCarouselAutoScroll() {
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted && _autoScrollEnabled && _carouselController.hasClients) {
        int nextPage = _currentCarouselIndex + 1;
        if (nextPage >= _accommodations.length) nextPage = 0;
        _carouselController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
        _startCarouselAutoScroll();
      } else if (mounted && !_autoScrollEnabled) {
        // Jangan restart otomatis, biarkan paused sampai double tap lagi
      } else if (mounted) {
        _startCarouselAutoScroll();
      }
    });
  }

  void _toggleAutoScroll() {
    setState(() => _autoScrollEnabled = !_autoScrollEnabled);
    if (_autoScrollEnabled) _startCarouselAutoScroll();
  }

  void _onScroll() {
    if (_scrollController.offset > 150 && !_isScrolled) {
      setState(() => _isScrolled = true);
    } else if (_scrollController.offset <= 150 && _isScrolled) {
      setState(() => _isScrolled = false);
    }
  }

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);

  @override
  void dispose() {
    _scrollController.dispose();
    _carouselController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F1F1),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // SliverAppBar dengan gambar background, search bar dan profil sticky
          SliverAppBar(
            expandedHeight: 280,
            automaticallyImplyLeading: false,
            pinned: true,
            backgroundColor: _isScrolled ? Colors.white : Colors.transparent,
            elevation: _isScrolled ? 4 : 0,
            flexibleSpace: Stack(
              fit: StackFit.expand,
              children: [
                // Background image
                Image.asset(
                  'assets/images/swis.jpeg',
                  fit: BoxFit.cover,
                ),

                // Overlay gelap
                Container(color: Colors.black.withOpacity(0.3)),

                // 🔥 SEARCH BAR + PROFILE DI PALING ATAS
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: _isScrolled
                                  ? Colors.white
                                  : Colors.white.withOpacity(0.95),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: _isScrolled
                                  ? [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 8,
                                      )
                                    ]
                                  : [],
                            ),
                            child: const TextField(
                              decoration: InputDecoration(
                                hintText: 'Cari destinasi atau tiket...',
                                prefixIcon: Icon(Icons.search),
                                border: InputBorder.none,
                                contentPadding:
                                    EdgeInsets.symmetric(vertical: 14),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: Colors.grey,
                          backgroundImage:
                              AssetImage('assets/images/kazuha.jpeg'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildTimeToTravelCard(),
                _buildTransportSection(),
                const SizedBox(height: 30),
                _buildAccommodationSection(),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFFF6B35),
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat'),
          BottomNavigationBarItem(
              icon: Icon(Icons.account_box), label: 'Profil'),
        ],
      ),
    );
  }

  Widget _buildTimeToTravelCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
              colors: [Color(0xFFFF6B35), Color(0xFFFF8C42)]),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5))
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.timer, color: Colors.white, size: 30),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Time to Travel!',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('Rencanakan liburanmu sekarang',
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransportSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Pilih Transportasi',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF142A5C))),
          const SizedBox(height: 12),
          Row(
            children: [
              _transportCard('Pesawat', Icons.flight_takeoff),
              const SizedBox(width: 12),
              _transportCard('Kapal Laut', Icons.directions_boat),
              const SizedBox(width: 12),
              _transportCard('Kereta', Icons.train),
              const SizedBox(width: 12),
              _transportCard('Mobil', Icons.directions_car),
            ],
          ),
        ],
      ),
    );
  }

  Widget _transportCard(String title, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2))
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF142A5C), size: 28),
            const SizedBox(height: 8),
            Text(title,
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF142A5C))),
          ],
        ),
      ),
    );
  }

  Widget _buildAccommodationSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Destinasi Populer',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF142A5C))),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.destinasiPage);
                },
                child: const Text(
                  'Lihat semua',
                  style: TextStyle(
                    color: Color(0xFFFF6B35),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onDoubleTap: _toggleAutoScroll,
            child: SizedBox(
              height: 280,
              child: PageView.builder(
                controller: _carouselController,
                onPageChanged: (index) =>
                    setState(() => _currentCarouselIndex = index),
                itemCount: _accommodations.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: _accommodationCard(_accommodations[index]),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _accommodations.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentCarouselIndex == index
                      ? const Color(0xFFFF6B35)
                      : Colors.grey[300],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onDoubleTap: _toggleAutoScroll,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _accommodationCard(Map<String, dynamic> accommodation) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20), topRight: Radius.circular(20)),
            child: Image.asset(
              accommodation['image'],
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                  height: 150,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image_not_supported, size: 50)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(accommodation['name'],
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF142A5C)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(accommodation['location'],
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Mulai dari',
                            style: TextStyle(fontSize: 10, color: Colors.grey)),
                        Text(accommodation['price'],
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFF6B35))),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF6B35),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                      ),
                      child: const Text('Pesan Sekarang',
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
