import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PrimaryImage<T> extends StatelessWidget {
  final T? url;
  final BoxFit fit;
  final bool? isProfile;
  final double? height;
  final double? width;
  final double? radius;
  final Color? colors;

  const PrimaryImage({
    required this.url,
    this.fit = BoxFit.cover,
    this.isProfile,
    this.radius,
    this.height,
    this.width,
    this.colors,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint("url: $url");
    return ClipRRect(
      borderRadius: isProfile == true
          ? BorderRadius.circular(100.sp)
          : BorderRadius.circular(radius ?? 0),
      child: url.toString().startsWith('https:')
          ? CachedNetworkImage(
              imageUrl: "$url",
              fit: fit,
              height: height,
              width: width,
              imageBuilder: (context, imageProvider) => Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: imageProvider,
                    fit: fit,
                  ),
                ),
              ),
              placeholder: (context, url) => Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.sp),
                  color: Colors.grey[300],
                ),
                child: Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (context, url, error) => Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.sp),
                  color: Colors.grey[300],
                ),
                child: Center(child: Icon(Icons.broken_image, size: 50.sp)),
              ),
            )
          : url is File
          ? Image.file(url as File, fit: fit, height: height, width: width)
          : url is String && url.toString().endsWith('.png')
          ? Image.asset(
              url.toString(),
              fit: fit,
              height: height,
              width: width,
              color: colors,
            )
          : SvgPicture.asset(
              url.toString(),
              fit: fit,
              height: height,
              width: width,
              color: colors,
            ),
    );
  }
}
