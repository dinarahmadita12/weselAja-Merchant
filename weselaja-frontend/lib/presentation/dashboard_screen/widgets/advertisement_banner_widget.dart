import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

class AdvertisementBannerWidget extends StatelessWidget {
  const AdvertisementBannerWidget({super.key});

  final List<Map<String, String>> promos = const [
    {
      'image': 'assets/images/promo1.png',
      'url': 'https://tokopedia.com/weselaja',
    },
    {
      'image': 'assets/images/promo2.png',
      'url': 'https://shopee.co.id/weselaja',
    },
  ];

  void _launchPromoLink(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: 0.5.w), // Supaya sejajar dengan card summary
      child: SizedBox(
        height: 17.h,
        width: double.infinity,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: PageView.builder(
            itemCount: promos.length,
            controller: PageController(viewportFraction: 1.0),
            itemBuilder: (context, index) {
              final promo = promos[index];
              return Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: 1.w), // Jarak antar gambar
                child: GestureDetector(
                  onTap: () => _launchPromoLink(promo['url']!),
                  child: Image.asset(
                    promo['image']!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
