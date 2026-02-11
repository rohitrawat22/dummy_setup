import 'package:anu_app/core/utils/full.image.dart';
import 'package:anu_app/core/widgets/cached.network.service.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AppImageCarousel extends StatefulWidget {
  final List<String> images;
  final double height;
  final BorderRadius? borderRadius;
  final bool autoPlay;
  final bool showIndicator;

  const AppImageCarousel({
    super.key,
    required this.images,
    this.height = 220,
    this.borderRadius,
    this.autoPlay = true,
    this.showIndicator = true,
  });

  @override
  State<AppImageCarousel> createState() => _AppImageCarouselState();
}

class _AppImageCarouselState extends State<AppImageCarousel> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return _emptyImage();
    }

    return Column(
      children: [
        CarouselSlider(
          items: widget.images.asMap().entries.map((entry) {
            final index = entry.key;
            final image = entry.value;

            return GestureDetector(
              onTap: () {
                Get.to(
                  () => FullScreenImage(
                    imageUrl: image,
                    heroTag: 'carousel_${widget.hashCode}_$index',
                  ),
                );
              },
              child: Hero(
                tag: 'carousel_${widget.hashCode}_$index',
                child: AppCachedImage(
                  imageUrl: image,
                  width: double.infinity,
                  height: 220.h,
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            );
          }).toList(),

          options: CarouselOptions(
            height: widget.height,
            viewportFraction: 1,
            aspectRatio: 16 / 9,
            autoPlay: widget.autoPlay,
            enlargeCenterPage: false,
            onPageChanged: (index, reason) {
              setState(() => _currentIndex = index);
            },
          ),
        ),

        if (widget.showIndicator && widget.images.length > 1) _buildIndicator(),
      ],
    );
  }

  /// 🔵 Indicator dots
  Widget _buildIndicator() {
    return Padding(
      padding: EdgeInsets.only(top: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: widget.images.asMap().entries.map((entry) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: _currentIndex == entry.key ? 16.w : 6.w,
            height: 6.h,
            margin: EdgeInsets.symmetric(horizontal: 3.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: _currentIndex == entry.key
                  ? Colors.black
                  : Colors.grey.shade400,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _emptyImage() {
    return Container(
      height: widget.height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: widget.borderRadius ?? BorderRadius.circular(12.r),
      ),
      child: const Icon(Icons.image_not_supported),
    );
  }
}
