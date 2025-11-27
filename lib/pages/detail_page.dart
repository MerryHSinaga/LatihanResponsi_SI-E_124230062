import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';
import '../models/item.dart';

class DetailPage extends StatelessWidget {
  final int id;
  final String menu;

  const DetailPage({required this.id, required this.menu, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 18, 129, 233),
        foregroundColor: Colors.white,
        title: const Text("Detail", style: TextStyle(fontWeight: FontWeight.w600)),
      ),

      body: FutureBuilder<Item>(
        future: ApiService().fetchDetail(menu, id),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final item = snapshot.data!;

          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 100, left: 16, right: 16, top: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.network(
                        item.imageUrl,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (c, o, s) => Container(
                          height: 220,
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12.withOpacity(0.06),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text(
                        item.summary,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[800],
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            
              Positioned(
                bottom: 20,
                right: 20,
                child: FloatingActionButton.extended(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  icon: const Icon(Icons.open_in_browser),
                  label: const Text("See more"),
                  onPressed: () async {
                    final Uri url = Uri.parse(item.url);

       
                    await launchUrl(
                      url,
                      mode: LaunchMode.externalApplication,
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
