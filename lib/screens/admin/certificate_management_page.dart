import 'package:flutter/material.dart';

class CertificateManagementPage
    extends StatelessWidget {

  const CertificateManagementPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFF0F172A),

      appBar: AppBar(
        title:
        const Text(
          "Certificate Management",
        ),
        backgroundColor:
        const Color(0xFF111827),
      ),

      body: ListView(
        padding:
        const EdgeInsets.all(20),
        children: [

          _certificateCard(
            "Rutik Kohakade",
            "Flutter Development",
          ),

          _certificateCard(
            "Ajay Shinde",
            "Java Full Stack",
          ),

          _certificateCard(
            "Umesh Banjara",
            "Python Full Stack",
          ),
        ],
      ),
    );
  }

  Widget _certificateCard(
      String name,
      String domain) {

    return Card(
      color:
      const Color(0xFF1E293B),
      margin:
      const EdgeInsets.only(
        bottom: 15,
      ),
      child: ListTile(
        leading: const Icon(
          Icons.workspace_premium,
          color: Colors.amber,
        ),
        title: Text(name),
        subtitle: Text(domain),
        trailing:
        ElevatedButton(
          onPressed: () {},
          child: const Text(
            "Generate",
          ),
        ),
      ),
    );
  }
}