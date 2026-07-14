import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/providers.dart';
import '../profile/profile_page.dart';
import '../creator/creator_profile_view.dart';
import '../shared/buy_tokens_sheet.dart';

class MobileHomePage extends ConsumerStatefulWidget {
  const MobileHomePage({super.key});

  @override
  ConsumerState<MobileHomePage> createState() => _MobileHomePageState();
}

class _MobileHomePageState extends ConsumerState<MobileHomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          HomeFeed(),
          Scaffold(body: Center(child: Text("Search Creators"))),
          WalletTab(),
          MobileProfilePage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: "Wallet"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class HomeFeed extends ConsumerWidget {
  const HomeFeed({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final creatorsAsync = ref.watch(creatorsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Lushy")),
      body: creatorsAsync.when(
        data: (creators) {
          if (creators.isEmpty) {
            return const Center(child: Text("No creators found yet. Be the first!"));
          }
          
          return ListView.builder(
            itemCount: creators.length,
            itemBuilder: (context, index) {
              final creator = creators[index];
              return Card(
                margin: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: creator.profileImageUrl != null 
                        ? NetworkImage(creator.profileImageUrl!) 
                        : null,
                    child: creator.profileImageUrl == null 
                        ? const Icon(Icons.person) 
                        : null,
                  ),
                  title: Text(creator.email.split('@')[0]),
                  subtitle: Text(creator.bio ?? "No bio available"),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CreatorProfileView(creator: creator)),
                    );
                  },
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text("Error: $e")),
      ),
    );
  }
}

class WalletTab extends ConsumerWidget {
  const WalletTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(userProfileProvider);
    
    return Scaffold(
      appBar: AppBar(title: const Text("My Wallet")),
      body: profileAsync.when(
        data: (user) {
          if (user == null) return const Center(child: Text("Login to view wallet"));
          
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                const Icon(Icons.account_balance_wallet, size: 80, color: Colors.deepPurple),
                const SizedBox(height: 16),
                const Text("Current Balance", style: TextStyle(fontSize: 18)),
                Text("${user.tokens} Tokens", style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold)),
                const SizedBox(height: 48),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) => const BuyTokensSheet(),
                      );
                    },
                    child: const Text("Buy Tokens"),
                  ),
                ),
                const SizedBox(height: 20),
                if (user.role == 'creator')
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: OutlinedButton(
                      onPressed: () {
                        // Withdrawal logic
                      },
                      child: const Text("Withdraw to USDT/Mobile Money"),
                    ),
                  ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text("Error: $e")),
      ),
    );
  }
}
