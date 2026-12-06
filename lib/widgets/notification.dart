import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

class NotificationItem extends StatelessWidget {
  const NotificationItem({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.time,
    this.isRead = false,
    this.onTap,
  });

  final String name;
  final String post;
  final String description;
  final String time;
  final bool isRead;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.fromLTRB(
          ScreenUtil().setWidth(10),
          ScreenUtil().setHeight(4),
          ScreenUtil().setWidth(10),
          ScreenUtil().setHeight(4),
        ),
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        decoration: BoxDecoration(
          color: isRead ? Colors.white : FB_LIGHT_PRIMARY.withValues(alpha: 0.28),
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(10)),
          border: Border.all(
            color: isRead ? Colors.grey.shade200 : FB_PRIMARY.withValues(alpha: 0.35),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(22),
              backgroundColor: FB_LIGHT_PRIMARY,
              child: Icon(Icons.person, color: FB_DARK_PRIMARY),
            ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      color: FB_DARK_PRIMARY,
                      fontSize: ScreenUtil().setSp(15),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: ScreenUtil().setHeight(2)),
                  Text(
                    post,
                    style: TextStyle(
                      color: FB_PRIMARY,
                      fontSize: ScreenUtil().setSp(12),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: ScreenUtil().setHeight(2)),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: ScreenUtil().setSp(12),
                    ),
                  ),
                  SizedBox(height: ScreenUtil().setHeight(4)),
                  Text(
                    time,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: ScreenUtil().setSp(11),
                    ),
                  ),
                ],
              ),
            ),
            if (!isRead)
              Container(
                width: ScreenUtil().setWidth(8),
                height: ScreenUtil().setWidth(8),
                decoration: const BoxDecoration(
                  color: FB_PRIMARY,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
