import 'package:flutter/material.dart';
import '../../../data/models/user_model.dart';
import '../shared/gift_creator_sheet.dart';

class CreatorProfileView extends StatelessWidget {
  final UserModel creator;
  const CreatorProfileView({super.key, required this.creator});

  @override
  Widget build(BuildContext context) {
    final socialLinks = creator.socialLinks ?? [];
    
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(creator.email.split('@')[0]),
              background: creator.profileImageUrl != null 
                  ? Image.network(creator.profileImageUrl!, fit: BoxFit.cover)
                  : Container(color: Colors.deepPurple),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Bio", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(creator.bio ?? "This creator hasn't written a bio yet."),
                  const SizedBox(height: 24),
                  if (socialLinks.isNotEmpty) ...[
                    const Text("Social Links", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    if (socialLinks.isNotEmpty && socialLinks[0].isNotEmpty)
                      _buildSocialLink(Icons.link, "Instagram", socialLinks[0]),
                    if (socialLinks.length > 1 && socialLinks[1].isNotEmpty)
                      _buildSocialLink(Icons.link, "Twitter", socialLinks[1]),
                    if (socialLinks.length > 2 && socialLinks[2].isNotEmpty)
                      _buildSocialLink(Icons.link, "YouTube", socialLinks[2]),
                    const SizedBox(height: 40),
                  ],
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        _showGiftSheet(context);
                      },
                      icon: const Icon(Icons.card_giftcard),
                      label: const Text("Send a Gift"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialLink(IconData icon, String title, String url) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title),
      subtitle: Text(url, style: const TextStyle(fontSize: 12)),
      trailing: const Icon(Icons.open_in_new, size: 16),
      onTap: () {
        // Use url_launcher to open link
      },
    );
  }

  void _showGiftSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => GiftCreatorSheet(creator: creator),
    );
  }
}
