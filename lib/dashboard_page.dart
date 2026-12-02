import 'package:flutter/material.dart';
import 'roomlist_page.dart';

class DashboardPage extends StatefulWidget{
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPage();
}

class _DashboardPage extends State<DashboardPage> {
  DateTime? checkInDate;
  DateTime? checkOutDate;
  double adults = 1;
  double children = 0;
  Map<String, bool> extras = {
    "Breakfast" : false,
    "Pickup Service" : false,
    'Spa Access': false
  };
  String roomView = 'City View';

  Future<void> pickCheckInDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: checkInDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        checkInDate = picked;
      });
    }
  }

  Future<void> pickCheckOutDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: checkOutDate ?? DateTime.now(),
      firstDate: checkInDate ?? DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        checkOutDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hotel Reservation App", style: TextStyle(
            color: Colors.white
        ),),
        backgroundColor: Color(0xFF90C2E7),
        centerTitle: true,
      ),
      body: Container(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Hotel Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    "https://media.istockphoto.com/id/119926339/photo/resort-swimming-pool.jpg?s=612x612&w=0&k=20&c=9QtwJC2boq3GFHaeDsKytF4-CavYKQuy1jBD2IRfYKc=",
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),

                // Reservation Card
                Card(
                  color: Color(0xFFCDD4DD),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 8,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Reservation Details",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 15),

                        // Check-in Date
                        ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          tileColor: Color(0xFF90C2E7),
                          leading: const Icon(Icons.calendar_today,
                              color: Color(0xFFFEF7FB)),
                          title: Text(checkInDate == null
                              ? "Select Check-in Date"
                              : "Check-in: ${checkInDate!.day}/${checkInDate!.month}/${checkInDate!.year}"
                          ),
                          textColor: Color(0xFFFEF7FB),
                          onTap: pickCheckInDate,
                        ),
                        SizedBox(height: 10),

                        // Check-out Date
                        ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          tileColor: Color(0xFF90C2E7),
                          leading: const Icon(Icons.calendar_today,
                              color: Color(0xFFFEF7FB)),
                          title: Text(checkOutDate == null
                              ? "Select Check-out Date"
                              : "Check-out: ${checkOutDate!.day}/${checkOutDate!.month}/${checkOutDate!.year}"
                          ),
                          textColor: Color(0xFFFEF7FB),
                          onTap: pickCheckOutDate,
                        ),
                        const SizedBox(height: 20),

                        Card(
                          color: Color(0xFF90C2E7),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              children: [
                                // Adults Slider
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Adults: ${adults.toInt()}",
                                          style: const TextStyle(
                                              color: Color(0xFFFEF7F8))),
                                      Slider(
                                        activeColor: const Color(0xFF22819A),
                                        value: adults,
                                        min: 1,
                                        max: 5,
                                        divisions: 4,
                                        label: adults.toInt().toString(),
                                        onChanged: (value) {
                                          setState(() => adults = value);
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 10),
                                // Children Slider
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Children: ${children.toInt()}",
                                          style: const TextStyle(
                                              color: Color(0xFFFEF7F8))),
                                      Slider(
                                        activeColor: const Color(0xFF22819A),
                                        value: children,
                                        min: 0,
                                        max: 5,
                                        divisions: 5,
                                        label: children.toInt().toString(),
                                        onChanged: (value) {
                                          setState(() => children = value);
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),
                        // Extras Checkboxes
                        Card(
                          color: Color(0xFF90C2E7),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          elevation: 5,
                          child: ExpansionTile(
                            initiallyExpanded: false,
                            collapsedBackgroundColor: const Color(0xFF90C2E7),
                            backgroundColor: const Color(0xFFE3F2FD),
                            collapsedTextColor: Colors.white,
                            textColor: Colors.black,
                            title: Text("Extras", style: const TextStyle(fontWeight: FontWeight.bold)),
                            children: [
                              Column(
                                children: extras.keys.map((extra) {
                                  return CheckboxListTile(
                                    title: Text(extra),
                                    activeColor: const Color(0xFF0D47A1),
                                    value: extras[extra],
                                    controlAffinity: ListTileControlAffinity.leading,
                                    onChanged: (bool? val) {
                                      setState(() => extras[extra] = val!);
                                    },
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),




                        const SizedBox(height: 10),
                        Card(
                            color: Color(0xFF90C2E7),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.all(16),
                                    child:  Text("Room View", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                                  ),

                                  Column(
                                    children: ['City View', 'Sea View', 'No Preference']
                                        .map((view) => RadioListTile<String>(
                                      title: Text(view, style: TextStyle(color: Colors.white),),
                                      activeColor: const Color(0xFF0D47A1),
                                      value: view
                                    ))
                                        .toList(),
                                  ),
                                ]
                            )

                        ),

                        // Room View Radio buttons


                        const SizedBox(height: 20),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              backgroundColor: const Color(0xFF0D47A1),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15)),
                            ),
                            child: const Text(
                              "Next",
                              style: TextStyle(fontSize: 18, color: Colors.white),
                            ),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("Reservation Info Saved!")),
                              );
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const RoomListPage(),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      backgroundColor: Color(0xFFFEF7F8),
    );
  }

}