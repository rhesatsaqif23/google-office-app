import 'package:flutter/material.dart';
import 'package:flutter_pemula_project/model/google_office.dart';

class GoogleOfficeCard extends StatelessWidget {
  const GoogleOfficeCard({
    super.key,
    required this.office,
    required this.onTap,
  });

  final GoogleOffice office;
  final VoidCallback onTap;

  static const Map<String, Color> _regionColors = {
    'europe': Color(0xFF4285F4),
    'north-america': Color(0xFF34A853),
    'asia-pacific': Color(0xFFEA4335),
    'latin-america': Color(0xFFFBBC05),
    'africa-middle-east': Color(0xFF4285F4),
  };

  Color get _regionColor =>
      _regionColors[office.region] ?? const Color(0xFF4285F4);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        elevation: 0,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE8EAED), width: 1),
            ),
            // ClipRRect di level Container agar gambar benar-benar menempel flush
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Gambar full height, flush ke tepi kiri parent
                  Stack(
                    children: [
                      SizedBox(
                        width: 120,
                        height: double.infinity,
                        child: Image.network(
                          office.image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: const Color(0xFFF1F3F4),
                            child: Icon(
                              Icons.business,
                              size: 36,
                              color: _regionColor,
                            ),
                          ),
                          loadingBuilder: (_, child, progress) {
                            if (progress == null) return child;
                            return Container(
                              color: const Color(0xFFF1F3F4),
                              child: Center(
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: _regionColor,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      // Accent bar kiri di atas gambar
                      Positioned(
                        left: 0,
                        top: 0,
                        bottom: 0,
                        child: Container(width: 4, color: _regionColor),
                      ),
                    ],
                  ),

                  // Info
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            office.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF202124),
                              fontFamily: 'Georgia',
                              letterSpacing: 0.2,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            office.address,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF5F6368),
                              height: 1.4,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          _RegionBadge(
                            region: office.region,
                            color: _regionColor,
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Icon(
                      Icons.chevron_right,
                      color: const Color(0xFFBDC1C6),
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RegionBadge extends StatelessWidget {
  const _RegionBadge({required this.region, required this.color});

  final String region;
  final Color color;

  String get _label => region
      .split('-')
      .map((w) => w[0].toUpperCase() + w.substring(1))
      .join(' ');

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: color,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
