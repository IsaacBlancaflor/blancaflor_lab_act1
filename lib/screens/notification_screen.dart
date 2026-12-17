import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants.dart';
import '../widgets/custom_info.dart';

class NotificationData {
  const NotificationData({
    required this.name,
    required this.post,
    required this.description,
    required this.time,
  });

  final String name;
  final String post;
  final String description;
  final String time;
}

class NotificationProvider extends ChangeNotifier {
  NotificationProvider() {
    _items = List.generate(20, (index) {
      final names = <String>[
        'Cyrus Robles',
        'Roben Juanatas',
        'Mika Santos',
        'Leah Cruz',
        'Andre Lim',
        'Ivy Navarro',
        'Nathan Flores',
        'Ava Garcia',
        'Daniel Reyes',
        'Sofia Mendoza',
      ];
      final actions = <String>[
        'liked your post',
        'commented on your post',
        'shared your post',
        'started following you',
        'mentioned you',
      ];
      return NotificationData(
        name: names[index % names.length],
        post: 'Post ${(index ~/ names.length) + 1}',
        description: actions[index % actions.length],
        time: index < 5 ? '${index + 1}m ago' : '${(index ~/ 5) + 1}h ago',
      );
    });
  }

  late final List<NotificationData> _items;
  final Set<int> _readIndexes = <int>{};

  List<NotificationData> get items => _items;

  bool isRead(int index) => _readIndexes.contains(index);

  void markRead(int index) {
    if (_readIndexes.add(index)) notifyListeners();
  }

  void markAllRead() {
    _readIndexes
      ..clear()
      ..addAll(List<int>.generate(_items.length, (index) => index));
    notifyListeners();
  }
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NotificationProvider>(
      builder: (context, provider, _) {
        return Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: provider.markAllRead,
                child: const Text(
                  'Mark all as read',
                  style: TextStyle(color: FB_PRIMARY),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: provider.items.length,
                itemBuilder: (context, index) {
                  final item = provider.items[index];
                  return CustomInfo(
                    name: item.name,
                    post: item.post,
                    description: item.description,
                    time: item.time,
                    avatarPath: index.isEven
                        ? 'assets/images/avatar1.png'
                        : 'assets/images/avatar2.png',
                    isRead: provider.isRead(index),
                    onTap: () => provider.markRead(index),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
