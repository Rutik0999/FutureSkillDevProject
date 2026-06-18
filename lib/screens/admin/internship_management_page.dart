import 'package:flutter/material.dart';

class InternshipManagementPage extends StatefulWidget {
  const InternshipManagementPage({super.key});

  @override
  State<InternshipManagementPage> createState() =>
      _InternshipManagementPageState();
}

class _InternshipManagementPageState
    extends State<InternshipManagementPage> {

  final List<Map<String, dynamic>> internships = [
    {
      "title": "Flutter Development",
      "duration": "3 Months",
      "fee": "₹1500",
      "seats": "50"
    },
    {
      "title": "Java Full Stack",
      "duration": "3 Months",
      "fee": "₹1500",
      "seats": "40"
    },
    {
      "title": "Python Full Stack",
      "duration": "3 Months",
      "fee": "₹1500",
      "seats": "30"
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        title: const Text(
          "Internship Management",
        ),
        backgroundColor:
        const Color(0xFF111827),
      ),

      floatingActionButton:
      FloatingActionButton.extended(
        backgroundColor:
        const Color(0xFFFF6B6B),
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text("Add Internship"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              decoration: InputDecoration(
                hintText: "Search Internship",
                prefixIcon:
                const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount:
                internships.length,
                itemBuilder: (context, index) {

                  final item =
                  internships[index];

                  return Card(
                    color:
                    const Color(
                      0xFF1E293B,
                    ),
                    margin:
                    const EdgeInsets.only(
                      bottom: 15,
                    ),
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(
                          Icons.work,
                        ),
                      ),
                      title:
                      Text(item["title"]),
                      subtitle: Text(
                        "${item["duration"]} • ${item["fee"]}",
                      ),
                      trailing: Row(
                        mainAxisSize:
                        MainAxisSize.min,
                        children: [

                          IconButton(
                            icon: const Icon(
                              Icons.edit,
                            ),
                            onPressed: () {},
                          ),

                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}