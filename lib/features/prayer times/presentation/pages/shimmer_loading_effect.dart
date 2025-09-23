import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';

class ShimmerLoadingEffect extends StatelessWidget {
  const ShimmerLoadingEffect({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(10),
      itemCount: 6,
      itemBuilder: (_,__) {
        return Card(
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: ListTile(
              title: Container(height: 16, width: 80, color: AppColors.primary),
              trailing: Container(height: 16, width: 80, color: AppColors.primary),
            ),
          ),
        );
      },
    );
  }
}
