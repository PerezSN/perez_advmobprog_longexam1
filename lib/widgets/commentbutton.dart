import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/constants.dart';
import '../widgets/custom_font.dart';


class Commentbutton extends StatelessWidget{
  final VoidCallback onTap;

  const Commentbutton({
    super.key,
    required this.onTap,
    
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            Icons.comment,
            color: FB_DARK_PRIMARY,
            size: ScreenUtil().setSp(20),
          ),
          SizedBox(
            width: ScreenUtil().setWidth(5),
          ),
          CustomFont(
            text: 'Comment',
            fontSize: ScreenUtil().setSp(14),
            color: FB_DARK_PRIMARY, fontStyle: FontStyle.normal,
          ),
        ],
      ),
    );
  }
}