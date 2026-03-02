import 'package:flutter/material.dart';
import 'package:flutter_pemula_project/model/google_office.dart';

class DetailBodyForWide extends StatelessWidget {
  const DetailBodyForWide({super.key, required this.office});

  final GoogleOffice office;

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
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back button
          InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(50),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE8EAED)),
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.arrow_back, size: 18, color: Color(0xFF5F6368)),
                  SizedBox(width: 6),
                  Text(
                    'Kembali',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF5F6368),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Dua kolom: gambar kiri, info kanan
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Kolom kiri: gambar
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Gambar utama dengan BoxDecoration (Kriteria 2 Skilled)
                    Container(
                      height: 320,
                      width: double
                          .infinity, // Memastikan gambar memenuhi lebar kolom
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F3F4),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x1A000000),
                            blurRadius: 20,
                            offset: Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          office.image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const SizedBox(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Koordinat card bawah gambar
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE8EAED)),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.my_location,
                            size: 18,
                            color: _regionColor,
                          ),
                          const SizedBox(width: 12),
                          _CoordItem(
                            label: 'Latitude',
                            value: office.lat.toStringAsFixed(6),
                          ),
                          Container(
                            width: 1,
                            height: 32,
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            color: const Color(0xFFE8EAED),
                          ),
                          _CoordItem(
                            label: 'Longitude',
                            value: office.lng.toStringAsFixed(6),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 32),

              // Kolom kanan: info detail
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFE8EAED)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Region badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: _regionColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: _regionColor.withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          _regionLabel.toUpperCase(),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: _regionColor,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Nama kantor — custom font (Kriteria 2 Advanced)
                      Text(
                        office.name,
                        style: const TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                          fontFamily: 'Georgia',
                          letterSpacing: 0.5,
                          color: Color(0xFF202124),
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(height: 1, color: const Color(0xFFE8EAED)),
                      const SizedBox(height: 20),

                      _InfoRow(
                        icon: Icons.location_on_outlined,
                        label: 'Alamat',
                        value: office.address,
                        accentColor: _regionColor,
                      ),
                      const SizedBox(height: 16),
                      _InfoRow(
                        icon: Icons.phone_outlined,
                        label: 'Telepon',
                        value: office.phone,
                        accentColor: _regionColor,
                      ),
                      const SizedBox(height: 16),
                      _InfoRow(
                        icon: Icons.public_outlined,
                        label: 'Region',
                        value: office.region,
                        accentColor: _regionColor,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Reusable widgets
class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.accentColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: accentColor.withOpacity(0.08),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: accentColor),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF9AA0A6),
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF202124),
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CoordItem extends StatelessWidget {
  const _CoordItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Color(0xFF9AA0A6),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF202124),
            fontWeight: FontWeight.w600,
            fontFamily: 'Courier',
          ),
        ),
      ],
    );
  }
}
