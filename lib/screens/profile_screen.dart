import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;

  static const List<String> _photos = [
    'assets/images/post1.jpg',
    'assets/images/avatar1.png',
    'assets/images/avatar2.png',
    'assets/images/post1.jpg',
    'assets/images/avatar2.png',
    'assets/images/avatar1.png',
  ];

  ImageProvider? _imageProvider(String path) {
    if (path.isEmpty) return null;
    return path.startsWith('http') ? NetworkImage(path) : AssetImage(path);
  }

  Widget _profileImage() {
    const imagePath = 'assets/images/avatar1.png';
    final provider = _imageProvider(imagePath);
    return CircleAvatar(
      radius: 42,
      backgroundColor: FB_LIGHT_PRIMARY,
      child: provider == null
          ? const Icon(Icons.person, color: FB_DARK_PRIMARY, size: 42)
          : ClipOval(
              child: Image(
                image: provider,
                width: 84,
                height: 84,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    const Icon(Icons.person, color: FB_DARK_PRIMARY, size: 42),
              ),
            ),
    );
  }

  Widget _count(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            color: FB_DARK_PRIMARY,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.black54)),
      ],
    );
  }

  Widget _aboutTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text(
          'About',
          style: TextStyle(
            color: FB_DARK_PRIMARY,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.school, color: FB_PRIMARY),
          title: Text('Studying Mobile Programming'),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.location_on, color: FB_PRIMARY),
          title: Text('Philippines'),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.favorite, color: FB_PRIMARY),
          title: Text('Learning, building, and connecting'),
        ),
      ],
    );
  }

  Widget _postsTab() {
    return ListView(
      padding: EdgeInsets.zero,
      children: const [
        PostCard(
          userName: 'Isaac Blancaflor',
          postContent: 'Learning Flutter and building something new!',
          date: 'Today',
          numOfLikes: 24,
          avatarPath: 'assets/images/avatar1.png',
          hasImage: true,
          imagePath: 'assets/images/post1.jpg',
        ),
        PostCard(
          userName: 'Isaac Blancaflor',
          postContent: 'A new day to learn and connect with everyone.',
          date: 'Yesterday',
          numOfLikes: 16,
          avatarPath: 'assets/images/avatar1.png',
        ),
      ],
    );
  }

  Widget _photosTab() {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: _photos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemBuilder: (context, index) {
        final path = _photos[index];
        final provider = _imageProvider(path);
        return ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: provider == null
              ? const ColoredBox(
                  color: FB_LIGHT_PRIMARY,
                  child: Icon(
                    Icons.image_not_supported,
                    color: FB_DARK_PRIMARY,
                  ),
                )
              : Image(
                  image: provider,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const ColoredBox(
                    color: FB_LIGHT_PRIMARY,
                    child: Icon(
                      Icons.image_not_supported,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Column(
              children: [
                _profileImage(),
                const SizedBox(height: 10),
                const Text(
                  'Isaac Blancaflor',
                  style: TextStyle(
                    color: FB_DARK_PRIMARY,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _count('125', 'Posts'),
                    _count('1.2K', 'Followers'),
                    _count('350', 'Following'),
                  ],
                ),
                const SizedBox(height: 12),
                CustomButton(
                  label: _isFollowing ? 'Following' : 'Follow',
                  icon: _isFollowing ? Icons.check : Icons.person_add_alt_1,
                  onPressed: () {
                    setState(() {
                      _isFollowing = !_isFollowing;
                    });
                  },
                ),
              ],
            ),
          ),
          const TabBar(
            labelColor: FB_PRIMARY,
            unselectedLabelColor: Colors.black54,
            indicatorColor: FB_PRIMARY,
            tabs: [
              Tab(text: 'About'),
              Tab(text: 'Posts'),
              Tab(text: 'Photos'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [_aboutTab(), _postsTab(), _photosTab()],
            ),
          ),
        ],
      ),
    );
  }
}
