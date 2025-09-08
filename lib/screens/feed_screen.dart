import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/post_item.dart';
import 'settings_screen.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Feed',
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            // Implement drawer or menu functionality
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Implement search functionality
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return PostItem(
            title: 'Post ${index + 1}',
            description: 'This is a sample description for post ${index + 1}. '
                'It demonstrates how the post content will look in the feed.',
            imageUrl: 'https://picsum.photos/seed/$index/400/200',
          );
        },
      ),
    );
  }
}