import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = <NewsFeedCard>[
      const NewsFeedCard(
        userName: 'Cyrus Robles',
        postContent: 'Good morning, everyone! How is your day?',
        numOfLikes: 100,
        date: 'December 6, 2026',
        avatarPath: 'assets/images/avatar1.png',
      ),
      const NewsFeedCard(
        userName: 'Roben Juanatas',
        postContent: 'Kicking off the holiday season with ICpEP-NCR!',
        numOfLikes: 200,
        hasImage: true,
        imagePath: 'assets/images/post1.jpg',
        avatarPath: 'assets/images/avatar2.png',
        date: 'December 5, 2026',
      ),
      const NewsFeedCard(
        userName: 'Mika Santos',
        postContent: 'Finished my Flutter prototype today.',
        numOfLikes: 87,
        date: 'December 4, 2026',
        avatarPath: 'assets/images/avatar1.png',
      ),
      const NewsFeedCard(
        userName: 'Leah Cruz',
        postContent: 'Campus event highlights!',
        numOfLikes: 143,
        hasImage: true,
        imagePath: 'assets/images/post1.jpg',
        avatarPath: 'assets/images/avatar2.png',
        date: 'December 3, 2026',
      ),
      const NewsFeedCard(
        userName: 'Andre Lim',
        postContent: 'A productive study session with the team.',
        numOfLikes: 56,
        date: 'December 2, 2026',
        avatarPath: 'assets/images/avatar1.png',
      ),
      const NewsFeedCard(
        userName: 'Ivy Navarro',
        postContent: 'Sharing a new design inspiration.',
        numOfLikes: 175,
        hasImage: true,
        imagePath: 'assets/images/post1.jpg',
        avatarPath: 'assets/images/avatar2.png',
        date: 'December 1, 2026',
      ),
      const NewsFeedCard(
        userName: 'Nathan Flores',
        postContent: 'Reminder: submit the laboratory before the deadline.',
        numOfLikes: 64,
        date: 'November 30, 2026',
        avatarPath: 'assets/images/avatar1.png',
      ),
      const NewsFeedCard(
        userName: 'Ava Garcia',
        postContent: 'Coffee, code, and another successful build.',
        numOfLikes: 231,
        hasImage: true,
        imagePath: 'assets/images/post1.jpg',
        avatarPath: 'assets/images/avatar2.png',
        date: 'November 29, 2026',
      ),
      const NewsFeedCard(
        userName: 'Daniel Reyes',
        postContent: 'Thanks to everyone who joined the review session!',
        numOfLikes: 118,
        date: 'November 28, 2026',
        avatarPath: 'assets/images/avatar1.png',
      ),
      const NewsFeedCard(
        userName: 'Sofia Mendoza',
        postContent: 'One more week of learning and building together.',
        numOfLikes: 192,
        hasImage: true,
        imagePath: 'assets/images/post1.jpg',
        avatarPath: 'assets/images/avatar2.png',
        date: 'November 27, 2026',
      ),
    ];

    return ListView(
      padding: EdgeInsets.zero,
      children: posts,
    );
  }
}
