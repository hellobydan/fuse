import 'package:flutter/material.dart';

/// Custom List Tile
/// You may customize look according to you desire; include or not to include
/// a leading widget and | or trailing widget..

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    Key? key,
    required this.heightOfListTile,
    this.widthOfListTile = double.infinity,
    this.marginTop = 0,
    this.paddingLeft = 0,
    this.paddingRight = 0,
    this.contentPadding = null,
    this.leading = null,
    this.title = const Text('Title'),
    this.subtitle = null,
    this.trailing = null,
    /// to avoid border render(ing) error within Box Decoration widget..
    /// if isApplyBorderRadius is true, borderRadius will not be set for this
    /// widget while borderBottom's color will be set automatically | displayed
    /// and vice versa
    this.isApplyBorderRadius = true,
    /// ideally should not be set to true if isApplyBorderRadius has already
    /// been set to true
    this.isDisplayBorderTop = false,
    this.color = Colors.white
  }) : super(key: key);

  final double heightOfListTile;
  final double widthOfListTile;
  final double marginTop;
  final double paddingLeft;
  final double paddingRight;
  final EdgeInsetsGeometry? contentPadding;
  final Widget? leading;
  final Widget title;
  final Widget? subtitle;
  final Widget? trailing;
  final bool isApplyBorderRadius;
  final bool isDisplayBorderTop;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
        height: heightOfListTile,
        width: widthOfListTile,
        margin: EdgeInsets.only(
          top: marginTop,
        ),
        padding: EdgeInsets.only(
          left: paddingLeft,
          right: paddingRight
        ),
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: color,
            borderRadius: isApplyBorderRadius == false ? null : BorderRadius.circular(8),
            border: isApplyBorderRadius == true ? null : Border(
                top: BorderSide(
                  color: isDisplayBorderTop == false ? Colors.white : Color(0xFFECECEC),
                ),

                bottom: BorderSide(
                  color: Color(0xFFECECEC)
                )
            ) // Border.symmetric(
              // horizontal: BorderSide(
                //color: Color(0xFFECECEC),
              // ),
            // )
        ),
        child: ListTile(
          contentPadding: contentPadding == null ? null : contentPadding,
          leading: leading,
          title: title,
          subtitle: subtitle,
          trailing: trailing,
        )
    );
  }
}