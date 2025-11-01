import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'services_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        textTheme: GoogleFonts.poppinsTextTheme().apply(
          bodyColor: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        colorScheme: const ColorScheme.dark(
          primary: Colors.pinkAccent,
          secondary: Colors.orangeAccent,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedFilter = 'All';
  String selectedSort = 'Sort by';
  String selectedLocation = 'Pune, Maharashtra';

  final List<String> filterOptions = ['All', 'Authorized', 'Third-party'];
  final List<String> sortOptions = ['Sort by', 'Distance', 'Rating'];
  final List<String> locationOptions = [
    'Pune, Maharashtra',
    'Mumbai, Maharashtra',
    'Nagpur, Maharashtra',
    'Nashik, Maharashtra',
  ];

  final List<String> carouselImages = [
    "https://bikepromech.in/wp-content/uploads/2023/12/Premium-Bike-service-at-unbeatable-prices-1.jpg.webp",
    "https://lh5.googleusercontent.com/proxy/TeRygv22hF8mtloiOiG3srpXP4ao-_4NT2iutvLsZ4ca7PZZpmZwxcVwLOPuy2UXCcADtSR1VfRXSDRB1cU",
    "https://bikepromech.in/wp-content/uploads/2023/12/General-Service-bike-scooty-@-699%E2%82%B9-3.jpg.webp",
  ];

  // --------- SERVICE CENTER DATA FOR EACH CITY ----------
  final Map<String, List<ServiceCenter>> allCenters = {
    'Pune, Maharashtra': [
      ServiceCenter(
        name: "Go Mechanics",
        location: "FC Road, Pune",
        distance: 12.5,
        rating: 4.5,
        authorized: true,
        image:
            "https://content3.jdmagicbox.com/v2/comp/bangalore/t9/080pxx80.xx80.141205085547.d3t9/catalogue/acclaim-royal-enfield-services-centre-yelahanka-bangalore-motorcycle-repair-and-services-royal-enfield-cfjuh91xql.jpg",
      ),
      ServiceCenter(
        name: "S.S. Auto Care",
        location: "JM Road, Pune",
        distance: 8.2,
        rating: 4.0,
        authorized: false,
        image:
            "https://static.wixstatic.com/media/703249_880250e1360145ceb1c860bee04a1687~mv2.jpg/v1/fill/w_960,h_720,al_c,q_85,enc_avif,quality_auto/Service%20Centre.jpg",
      ),
      ServiceCenter(
        name: "Hero",
        location: "Katraj, Pune",
        distance: 5.8,
        rating: 3.8,
        authorized: true,
        image:
            "https://i.pinimg.com/736x/ba/f6/99/baf69945a9cb36f9752ca1a02d68c703.jpg",
      ),
      ServiceCenter(
        name: "Crank Moto",
        location: "Kothrud, Pune",
        distance: 5.8,
        rating: 3.8,
        authorized: true,
        image:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTvttpWZa16tY3wR5652MPbVnQOgsjtjkEBNQ&s",
      ),
      ServiceCenter(
        name: "Wheel Masters",
        location: "Viman Nagar, Pune",
        distance: 9.0,
        rating: 4.3,
        authorized: false,
        image:
            "https://static.vecteezy.com/system/resources/thumbnails/007/156/148/small_2x/mechanic-repairing-motorcycle-using-wrench-or-socket-on-the-engine-of-motorcycle-maintenance-repair-motorcycle-concept-in-garage-free-photo.jpg",
      ),
      ServiceCenter(
        name: "AutoFix Garage",
        location: "Hadapsar, Pune",
        distance: 10.1,
        rating: 4.2,
        authorized: true,
        image:
            "https://5.imimg.com/data5/GP/SN/QK/SELLER-103746547/doorstep-bike-service-in-gurgaon-500x500.jpg",
      ),
      ServiceCenter(
        name: "BikePoint Service",
        location: "Baner, Pune",
        distance: 6.7,
        rating: 4.6,
        authorized: false,
        image:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcThZTNl4d7_HBZCwymqMC-5kWvFoZlgFPLkaw&s",
      ),
    ],
    'Mumbai, Maharashtra': [
      ServiceCenter(
        name: "MotoCare Hub",
        location: "Andheri, Mumbai",
        distance: 7.2,
        rating: 4.4,
        authorized: true,
        image:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQy_JPngDokE8s2xbQOoIflu66nuW5FsjTemw&s",
      ),
      ServiceCenter(
        name: "Royal Auto",
        location: "Dadar, Mumbai",
        distance: 5.6,
        rating: 4.1,
        authorized: false,
        image:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7khgqc89dkyTWO9zk0I8Q8QL-sw5-PTL1kw&s",
      ),
      ServiceCenter(
        name: "BikeFix Station",
        location: "Bandra, Mumbai",
        distance: 8.8,
        rating: 4.3,
        authorized: true,
        image:
            "https://media.istockphoto.com/id/1363985678/photo/a-man-in-the-garage-is-checking-a-motorcycle.jpg?s=612x612&w=0&k=20&c=FYGJvzMS87Doci4v-GBAxHPR0B6Fi4vfVkTQMAxqE3s=",
      ),
      ServiceCenter(
        name: "Sahil Auto Garage",
        location: "Kurla, Mumbai",
        distance: 6.0,
        rating: 4.0,
        authorized: false,
        image:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTPkI4dTVfejQnsOYz9SblnvEfGyZnZwQ8Uhg&s",
      ),
    ],
    'Nagpur, Maharashtra': [
      ServiceCenter(
        name: "FastFix Garage",
        location: "Sitabuldi, Nagpur",
        distance: 4.5,
        rating: 4.5,
        authorized: true,
        image:
            "https://st3.depositphotos.com/13194036/18625/i/1600/depositphotos_186254938-stock-photo-close-shot-bike-repair-station.jpg",
      ),
      ServiceCenter(
        name: "Perfect Auto Care",
        location: "Wardhaman Nagar, Nagpur",
        distance: 6.7,
        rating: 4.2,
        authorized: false,
        image:
            "https://static.vecteezy.com/system/resources/thumbnails/006/965/663/small/biker-man-cleaning-motorcycle-polished-and-coating-wax-on-fuel-tank-at-garage-motorcycle-maintenance-and-repair-concept-photo.jpg",
      ),
      ServiceCenter(
        name: "Shree Motors",
        location: "Mahal, Nagpur",
        distance: 5.5,
        rating: 3.9,
        authorized: true,
        image:
            "https://5.imimg.com/data5/SELLER/Default/2021/12/AT/DL/IP/38627318/motorcycle-repair-services-500x500.jpg",
      ),
    ],
    'Nashik, Maharashtra': [
      ServiceCenter(
        name: "RideZone Garage",
        location: "College Road, Nashik",
        distance: 5.8,
        rating: 4.6,
        authorized: true,
        image:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQLiQKjPsibbIMuwB0bt1ZVmCvcg2azsjNsvA&s",
      ),
      ServiceCenter(
        name: "AutoMate Service",
        location: "CIDCO, Nashik",
        distance: 8.1,
        rating: 4.2,
        authorized: false,
        image:
            "https://www.shutterstock.com/image-photo/cheerful-mechanic-repairing-motorcycle-workshop-260nw-2159125433.jpg",
      ),
      ServiceCenter(
        name: "S.P. Motors",
        location: "Dwarka, Nashik",
        distance: 6.3,
        rating: 4.0,
        authorized: true,
        image:
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTx44aJGcMaEDcb18E8I4Bd43q_ckew7eLukg&s",
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    // Get centers for selected city
    List<ServiceCenter> centers = allCenters[selectedLocation] ?? [];

    // ---------- FILTER + SORT ----------
    List<ServiceCenter> filteredList = centers;

    if (selectedFilter == "Authorized") {
      filteredList = centers.where((c) => c.authorized).toList();
    } else if (selectedFilter == "Third-party") {
      filteredList = centers.where((c) => !c.authorized).toList();
    }

    if (selectedSort == "Distance") {
      filteredList.sort((a, b) => a.distance.compareTo(b.distance));
    } else if (selectedSort == "Rating") {
      filteredList.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.location_on, color: Colors.orangeAccent),
            const SizedBox(width: 5),
            Expanded(
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedLocation,
                  dropdownColor: Colors.black,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white,
                  ),
                  items:
                      locationOptions
                          .map(
                            (loc) => DropdownMenuItem(
                              value: loc,
                              child: Text(
                                loc,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          )
                          .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedLocation = value;
                      });
                    }
                  },
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none,
              color: Colors.orangeAccent,
            ),
            onPressed: () {},
          ),
        ],
        backgroundColor: Colors.transparent,
      ),

      // ---------- BODY ----------
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A1A1A), Color(0xFF2C1B1B)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Explore Service Centers",
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),

                // ---------- CAROUSEL ----------
                CarouselSlider(
                  options: CarouselOptions(
                    height: 200,
                    autoPlay: true,
                    enlargeCenterPage: true,
                    viewportFraction: 1.0,
                  ),
                  items:
                      carouselImages.map((img) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(img, fit: BoxFit.cover),
                          ),
                        );
                      }).toList(),
                ),
                const SizedBox(height: 16),

                // ---------- FILTER BUTTONS ----------
                SizedBox(
                  height: 32,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: filterOptions.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final filter = filterOptions[index];
                      final isSelected = selectedFilter == filter;
                      return GestureDetector(
                        onTap: () => setState(() => selectedFilter = filter),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color:
                                isSelected
                                    ? Colors.orangeAccent
                                    : Colors.grey[850],
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Text(
                            filter,
                            style: GoogleFonts.poppins(
                              color: isSelected ? Colors.black : Colors.white,
                              fontWeight:
                                  isSelected
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),

                // ---------- SORT DROPDOWN ----------
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    width: 130,
                    height: 32,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.grey[850],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        dropdownColor: Colors.black,
                        value: selectedSort,
                        icon: const Icon(
                          Icons.sort,
                          color: Colors.orangeAccent,
                        ),
                        items:
                            sortOptions
                                .map(
                                  (option) => DropdownMenuItem(
                                    value: option,
                                    child: Text(
                                      option,
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                        onChanged: (value) {
                          if (value != null)
                            setState(() => selectedSort = value);
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // ---------- SERVICE CENTERS LIST ----------
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: filteredList.length,
                    itemBuilder:
                        (context, index) =>
                            ServiceCenterCard(center: filteredList[index]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --------- DATA MODEL ----------
class ServiceCenter {
  final String name;
  final String location;
  final double distance;
  final double rating;
  final bool authorized;
  final String image;

  ServiceCenter({
    required this.name,
    required this.location,
    required this.distance,
    required this.rating,
    required this.authorized,
    required this.image,
  });
}

// --------- CARD UI ----------
class ServiceCenterCard extends StatelessWidget {
  final ServiceCenter center;
  const ServiceCenterCard({super.key, required this.center});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey[900],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            center.image,
            width: 70,
            height: 70,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          center.name,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              center.location,
              style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orangeAccent, size: 16),
                const SizedBox(width: 4),
                Text(
                  center.rating.toString(),
                  style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(width: 10),
                Text(
                  "${center.distance} km",
                  style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        trailing: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ServicesScreen()),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.pinkAccent, Colors.orangeAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              "Book",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
