import 'package:flutter/material.dart';
import 'package:flutter_pemula_project/component/google_office_grid.dart';
import 'package:flutter_pemula_project/component/google_office_list.dart';
import 'package:flutter_pemula_project/component/google_search_bar.dart';
import 'package:flutter_pemula_project/model/google_office.dart';
import 'package:flutter_pemula_project/model/google_office_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<GoogleOffice> _filteredList = [];

  @override
  void initState() {
    super.initState();
    _filteredList = listOfGoogleOffice;
  }

  void _onSearch(String keyword) {
    setState(() {
      if (keyword.isEmpty) {
        _filteredList = listOfGoogleOffice;
      } else {
        _filteredList = listOfGoogleOffice.where((office) {
          return office.name.toLowerCase().contains(keyword.toLowerCase()) ||
              office.address.toLowerCase().contains(keyword.toLowerCase());
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        shadowColor: const Color(0x1A000000),
        // titleSpacing 0 agar title bisa kelola padding sendiri
        titleSpacing: 0,
        // title menggunakan Center + ConstrainedBox yang sama dengan grid (maxWidth 1000)
        // sehingga logo selalu sejajar dengan konten di bawahnya
        title: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  const _GoogleDotsLogo(),
                  const SizedBox(width: 10),
                  const Text(
                    'Google Offices',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF202124),
                      fontFamily: 'Georgia',
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 700;

          if (isWide) {
            // Mode wide: searchbar + grid dalam Center + ConstrainedBox yang sama
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1000),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 12, 0, 4),
                      child: GoogleSearchBar(onChanged: _onSearch),
                    ),
                    Expanded(
                      child: _filteredList.isEmpty
                          ? const _EmptyState()
                          : GoogleOfficeGrid(offices: _filteredList),
                    ),
                  ],
                ),
              ),
            );
          } else {
            // Mode mobile: searchbar + list full width
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 12, 0, 4),
                  child: GoogleSearchBar(onChanged: _onSearch),
                ),
                Expanded(
                  child: _filteredList.isEmpty
                      ? const _EmptyState()
                      : GoogleOfficeList(offices: _filteredList),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}

// Widget logo Google dots kecil
class _GoogleDotsLogo extends StatelessWidget {
  const _GoogleDotsLogo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: _Dot(color: const Color(0xFF4285F4), size: 9),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: _Dot(color: const Color(0xFFEA4335), size: 9),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            child: _Dot(color: const Color(0xFF34A853), size: 9),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: _Dot(color: const Color(0xFFFBBC05), size: 9),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

// Widget empty state
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 56, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            'Kantor tidak ditemukan',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[400],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Coba kata kunci lain',
            style: TextStyle(fontSize: 13, color: Colors.grey[350]),
          ),
        ],
      ),
    );
  }
}
