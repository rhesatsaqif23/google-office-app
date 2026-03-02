import 'package:flutter/material.dart';
import 'package:flutter_pemula_project/component/google_office_card_for_grid.dart';
import 'package:flutter_pemula_project/model/google_office.dart';
import 'package:flutter_pemula_project/view/detail_page.dart';

class GoogleOfficeGrid extends StatelessWidget {
  const GoogleOfficeGrid({super.key, required this.offices});

  final List<GoogleOffice> offices;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 320, // lebar max tiap card
        childAspectRatio:
            0.85, // tinggi lebih dari lebar agar gambar + info muat
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: offices.length,
      itemBuilder: (context, index) {
        final office = offices[index];
        return GoogleOfficeCardForGrid(
          office: office,
          onTap: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    DetailPage(googleOfficeId: office.id),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                      const begin = Offset(0.0, 1.0);
                      const end = Offset.zero;
                      final tween = Tween(
                        begin: begin,
                        end: end,
                      ).chain(CurveTween(curve: Curves.easeOutCubic));
                      return SlideTransition(
                        position: animation.drive(tween),
                        child: child,
                      );
                    },
              ),
            );
          },
        );
      },
    );
  }
}
