import 'package:flutter/material.dart';

class RoomItem {
  String name;
  String details;
  String bedInfo;
  String imageUrl;
  double price;
  bool isExpanded;
  RoomItem({
    required this.name,
    required this.details,
    required this.bedInfo,
    required this.imageUrl,
    required this.price,
    this.isExpanded = false,
  });
}

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  double maxPrice = 500;
  String roomType = "Any";
  Map<String, bool> facilities = {
    'Wi-Fi': false,
    'Parking': false,
    'Swimming Pool': false,
  };
  List<RoomItem> rooms = [
    RoomItem(
      name: "King Room",
      details: "Large bed, free breakfast, sea view",
      bedInfo: "1 King Bed",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSWZyk3bnU2PtoXlGqCi54ksES4iYok-BUOSC1Cc3_JewiYGzEiT2n_Jr4&s=10",
      price: 500
    ),
    RoomItem(
      name: "Double Bed Room",
      details: "Two beds, city view, balcony",
      bedInfo: "2 Single Beds",
      imageUrl: "https://djmzubtjl6upi.cloudfront.net/wp-content/uploads/sites/3/2017/12/Deluxe-Double-Guestroom2.jpg",
      price: 300
    ),
    RoomItem(
      name: "Family Room",
      details: "Two bedrooms, living room, kitchen",
      bedInfo: "2 Queen Beds + Sofa Bed",
      imageUrl: "https://image-tc.galaxy.tf/wijpeg-aqolumwjs8hakl6ryslaxcb3s/family-suite-3-2023_standard.jpg?crop=112%2C0%2C1777%2C1333",
      price: 600
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final roomsWithinBudget = rooms
        .where((room) => room.price <= maxPrice)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Your Room", style: TextStyle(
            color: Colors.white
        ),),
        backgroundColor: Color(0xFF90C2E7),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                'Find your favourite stay',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00695C),
                ),
              ),
              const SizedBox(height: 6),
              const Text('Choose your preferences, then explore our rooms.'),
              const SizedBox(height: 16),
              Card(
                color: Color(0xFFCDD4DD),
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        'Maximum budget: RM ${maxPrice.toInt()} / night',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Slider(
                        value: maxPrice,
                        min: 100,
                        max: 600,
                        divisions: 10,
                        label: 'RM ${maxPrice.toInt()}',
                        onChanged: (value) {
                          setState(() => maxPrice = value);
                        },
                      ),
                      const SizedBox(height: 8),
                      Card(
                        child: ExpansionTile(
                          title: Text("Additional facilities", style: const TextStyle(fontWeight: FontWeight.bold)),
                          initiallyExpanded: false,
                          collapsedBackgroundColor: const Color(0xFF90C2E7),
                          backgroundColor: const Color(0xFFE3F2FD),
                          collapsedTextColor: Colors.white,
                          textColor: Colors.black,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(height: 8),
                                ...facilities.keys.map(
                                      (facility) => CheckboxListTile(
                                    title: Text(facility),
                                    contentPadding: EdgeInsets.zero,
                                    controlAffinity: ListTileControlAffinity.leading,
                                    value: facilities[facility] ?? false,
                                    onChanged: (value) {
                                      setState(
                                            () => facilities[facility] = value ?? false,
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const Divider(),
                      Card(
                        child: ExpansionTile(
                          title: Text("Preferred room type", style: const TextStyle(fontWeight: FontWeight.bold)),
                          initiallyExpanded: false,
                          collapsedBackgroundColor: const Color(0xFF90C2E7),
                          backgroundColor: const Color(0xFFE3F2FD),
                          collapsedTextColor: Colors.white,
                          textColor: Colors.black,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ...[
                                  'Any',
                                  'King Room',
                                  'Double Bed Room',
                                  'Family Room',
                                ].map(
                                      (type) => RadioListTile<String>(
                                    title: Text(type),
                                    contentPadding: EdgeInsets.zero,
                                    value: type,
                                    groupValue: roomType,
                                    onChanged: (value) {
                                      setState(() => roomType = value!);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Rooms within budget (${roomsWithinBudget.length})',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (roomsWithinBudget.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'No rooms within this budget. Increase the budget to see more rooms.',
                  ),
                ),

              ...roomsWithinBudget.map(
                    (room) => Card(
                  key: ValueKey(room.name),
                  color: Colors.white,
                  elevation: 1,
                  clipBehavior: Clip.antiAlias,
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Image.network(
                        room.imageUrl,
                        height: 160,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          height: 160,
                          color: Colors.teal[50],
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.bed,
                            size: 48,
                            color: Color(0xFF00695C),
                          ),
                        ),
                      ),
                      ExpansionTile(
                        initiallyExpanded: room.isExpanded,
                        onExpansionChanged: (expanded) {
                          setState(() => room.isExpanded = expanded);
                        },
                        title: Text(
                          room.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF00695C),
                          ),
                        ),
                        subtitle: Text(
                          'RM ${room.price.toInt()} / night\n${room.bedInfo}',
                        ),
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            color: Colors.teal[50],
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(room.details),
                                const SizedBox(height: 10),
                                const Text(
                                  'Facilities: Wi-Fi, air conditioning, '
                                      'private bathroom and TV.',
                                ),
                                const SizedBox(height: 15),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF00695C),
                                      foregroundColor: Colors.white,
                                    ),
                                    onPressed: () {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            '${room.name} Reserved Successfully!',
                                          ),
                                        ),
                                      );
                                    },
                                    child: const Text('Select'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
