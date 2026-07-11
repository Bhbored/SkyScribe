import 'package:flutter/material.dart';
import 'package:skyscribe/core/constant/app_sizes.dart';

class SearchStatePanel extends StatelessWidget {
  const SearchStatePanel({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(context.spacingLg),
        child: child,
      ),
    );
  }
}
