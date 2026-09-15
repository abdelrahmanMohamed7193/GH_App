import 'package:aqarat/core/constants/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CustomNetWorkImage extends StatelessWidget {
  const CustomNetWorkImage({super.key, required this.imageUrl, required this.raduis,
    this.width,
    this.height, this.fit,
  });
  final String imageUrl;
  final double raduis;
  final double? height;
  final double? width;
  final  BoxFit? fit;
  @override
  Widget build(BuildContext context) {
    // A blank URL can never load: show the fallback immediately instead of
    // a stuck shimmer or an error glyph.
    if (imageUrl.trim().isEmpty) {
      return _buildFallback();
    }
    return  ClipRRect(
      borderRadius: BorderRadius.circular(raduis),
      child: CachedNetworkImage(
        imageUrl: imageUrl.trim(),
        height: height,
        width: width,
        fit:fit ?? BoxFit.contain,
        fadeInDuration: const Duration(milliseconds: 250),
        fadeOutDuration: const Duration(milliseconds: 150),
        placeholder: (context, url) =>   Container(
          width: width,
          height: height,
          color: AppColors.surfaceVariant,
          child: Center(child:   Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(raduis),
              ),
            ),
          )),
        ),
        errorWidget: (context, url, error) => _buildFallback(),
      ),
    );
  }

  Widget _buildFallback() {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(raduis),
      ),
      child: const Center(
        child: Icon(
          Icons.home_work_outlined,
          color: AppColors.primary,
          size: 36,
        ),
      ),
    );
  }
}
