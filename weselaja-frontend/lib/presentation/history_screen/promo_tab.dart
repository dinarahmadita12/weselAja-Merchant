import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../services/api/advertisements_service.dart';
import '../../api_client/model/advertisements.dart';

class PromoTab extends StatelessWidget {
  const PromoTab({super.key});

  void _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Advertisements>>(
      future: AdvertisementsService().fetchAdvertisements(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError || snapshot.data == null) {
          return const Center(child: Text('Gagal memuat data promo'));
        }

        final advertisements = snapshot.data!;

        if (advertisements.isEmpty) {
          return const Center(child: Text('Tidak ada promo'));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: advertisements.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final ad = advertisements[index];
            return InkWell(
              onTap: () {
                if (ad.redirectUrl != null) {
                  _launchUrl(ad.redirectUrl!);
                }
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  ad.imageUrl ?? '',
                  fit: BoxFit.cover,
                  height: 18.h,
                  width: double.infinity,
                  errorBuilder: (_, __, ___) =>
                      const Center(child: Icon(Icons.broken_image)),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
