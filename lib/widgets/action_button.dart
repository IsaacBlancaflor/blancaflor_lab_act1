import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

/// Reusable icon + label button used for Comment and Share.
class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
    this.color = FB_DARK_PRIMARY,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed ?? () {},
      icon: Icon(icon, color: color),
      label: CustomText(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: color,
      ),
    );
  }
}

/// Stateful like button: toggles liked state and updates the count.
class LikeButton extends StatefulWidget {
  const LikeButton({super.key, this.initialLikes = 0});

  final int initialLikes;

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  late int _likes = widget.initialLikes;
  bool _liked = false;

  void _toggle() {
    setState(() {
      _liked = !_liked;
      _likes += _liked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ActionButton(
      icon: _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
      label: _likes.toString(),
      color: _liked ? FB_PRIMARY : FB_DARK_PRIMARY,
      onPressed: _toggle,
    );
  }
}
