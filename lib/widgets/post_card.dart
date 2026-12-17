import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'action_button.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;

  /// Optional image source. Accepts an asset path ("assets/images/a.jpg")
  /// or a network URL ("https://..."). If missing/failing, a Placeholder shows.
  final String? imagePath;

  /// Optional avatar image (asset path or URL). Falls back to a person icon.
  final String? avatarPath;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imagePath,
    this.avatarPath,
  });

  ImageProvider? _provider(String? path) {
    if (path == null || path.isEmpty) return null;
    return path.startsWith('http') ? NetworkImage(path) : AssetImage(path);
  }

  // Enhancement 2: avatar widget
  Widget _avatar(double radius) {
    final provider = _provider(avatarPath);
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[300],
      child: provider == null
          ? Icon(Icons.person, color: Colors.black54, size: radius * 1.2)
          : ClipOval(
              child: Image(
                image: provider,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Icon(
                  Icons.person,
                  color: Colors.black54,
                  size: radius * 1.2,
                ),
              ),
            ),
    );
  }

  // Enhancement 1: image area (dynamic, with placeholder fallback)
  Widget _postImage() {
    final placeholder = SizedBox(
      height: ScreenUtil().setHeight(200),
      width: double.infinity,
      child: const Placeholder(),
    );
    final path = imagePath;
    if (path == null || path.isEmpty) return placeholder;

    final image = path.startsWith('http')
        ? Image.network(
            path,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => placeholder,
            loadingBuilder: (context, child, progress) => progress == null
                ? child
                : SizedBox(
                    height: ScreenUtil().setHeight(200),
                    child: const Center(child: CircularProgressIndicator()),
                  ),
          )
        : Image.asset(
            path,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => placeholder,
          );
    return ClipRRect(borderRadius: BorderRadius.circular(8), child: image);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _avatar(ScreenUtil().setSp(18)),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),

            // Post content
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),

            // Dynamic image: only rendered when hasImage is true
            if (hasImage)
              _postImage()
            else
              SizedBox(height: ScreenUtil().setHeight(1)),

            // Actions (Enhancement 3: widget-based buttons)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LikeButton(initialLikes: numOfLikes),
                ActionButton(
                  icon: Icons.comment,
                  label: 'Comment',
                  onPressed: () {},
                ),
                ActionButton(
                  icon: Icons.redo,
                  label: 'Share',
                  onPressed: () {},
                ),
              ],
            ),

            // Write a comment
            Row(
              children: [
                _avatar(ScreenUtil().setSp(12)),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: ScreenUtil().setSp(10)),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
