import 'package:flutter/material.dart';
import 'package:flutter_pemula_project/model/google_office.dart';

class DetailBodyForMobile extends StatelessWidget {
  const DetailBodyForMobile({super.key, required this.office});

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Hero image dengan Stack untuk back button
        Stack(
          children: [
            // Gambar dengan BoxDecoration container
            Container(
              width: double.infinity,
              height: 280,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F3F4),
                image: DecorationImage(
                  image: NetworkImage(office.image),
                  fit: BoxFit.cover,
                  onError: (_, __) {},
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x1A000000),
                    blurRadius: 16,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
            ),
            // Gradient overlay
            Container(
              height: 280,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x80000000),
                    Colors.transparent,
                    Color(0x40000000),
                  ],
                  stops: [0.0, 0.4, 1.0],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
            ),
            // Back button
            Positioned(
              top: 12,
              left: 12,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(50),
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0x99FFFFFF),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      size: 20,
                      color: Color(0xFF202124),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        // Konten info
        Padding(
          padding: const EdgeInsets.all(24),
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
                  border: Border.all(color: _regionColor.withOpacity(0.3)),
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
              const SizedBox(height: 12),

              // Nama kantor — custom font (Kriteria 2 Advanced)
              Text(
                office.name,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  fontFamily: 'Georgia',
                  letterSpacing: 0.5,
                  color: Color(0xFF202124),
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 24),

              // Divider tipis
              Container(height: 1, color: const Color(0xFFE8EAED)),
              const SizedBox(height: 20),

              // Info rows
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
              const SizedBox(height: 20),

              // Koordinat card
              _CoordinateCard(
                lat: office.lat,
                lng: office.lng,
                accentColor: _regionColor,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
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

class _CoordinateCard extends StatelessWidget {
  const _CoordinateCard({
    required this.lat,
    required this.lng,
    required this.accentColor,
  });

  final double lat;
  final double lng;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8EAED)),
      ),
      child: Row(
        children: [
          Icon(Icons.my_location, size: 18, color: accentColor),
          const SizedBox(width: 12),
          Expanded(
            child: Row(
              children: [
                _CoordItem(label: 'Latitude', value: lat.toStringAsFixed(6)),
                Container(
                  width: 1,
                  height: 32,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  color: const Color(0xFFE8EAED),
                ),
                _CoordItem(label: 'Longitude', value: lng.toStringAsFixed(6)),
              ],
            ),
          ),
        ],
      ),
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
