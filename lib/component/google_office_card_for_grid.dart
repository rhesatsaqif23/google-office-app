import 'package:flutter/material.dart';
import 'package:flutter_pemula_project/model/google_office.dart';

class GoogleOfficeCardForGrid extends StatelessWidget {
  const GoogleOfficeCardForGrid({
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

  String get _regionLabel => office.region
      .split('-')
      .map((w) => w[0].toUpperCase() + w.substring(1))
      .join(' ');

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE8EAED), width: 1),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar — flex 3
                Expanded(
                  flex: 3,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        office.image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: const Color(0xFFF1F3F4),
                          child: Icon(
                            Icons.business,
                            size: 40,
                            color: _regionColor,
                          ),
                        ),
                        loadingBuilder: (_, child, progress) {
                          if (progress == null) return child;
                          return Container(
                            color: const Color(0xFFF1F3F4),
                            child: Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: _regionColor,
                              ),
                            ),
                          );
                        },
                      ),
                      // Gradient bawah
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 50,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Color(0x55000000)],
                            ),
                          ),
                        ),
                      ),
                      // Region badge kanan atas
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: _regionColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _regionLabel,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Info — flex 2, konten rapat tanpa ruang kosong
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Nama kantor
                        Text(
                          office.name,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF202124),
                            fontFamily: 'Georgia',
                            height: 1.1,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),

                        // Alamat dengan icon
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 13,
                              color: _regionColor,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                office.address,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF5F6368),
                                  height: 1.3,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),

                        // Telepon dengan icon
                        Row(
                          children: [
                            Icon(
                              Icons.phone_outlined,
                              size: 13,
                              color: _regionColor,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                office.phone,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF5F6368),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
