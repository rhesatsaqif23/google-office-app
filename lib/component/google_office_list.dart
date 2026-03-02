import 'package:flutter/material.dart';
import 'package:flutter_pemula_project/component/google_office_card.dart';
import 'package:flutter_pemula_project/model/google_office.dart';
import 'package:flutter_pemula_project/view/detail_page.dart';

class GoogleOfficeList extends StatelessWidget {
  const GoogleOfficeList({super.key, required this.offices});

  final List<GoogleOffice> offices;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: offices.length,
      itemBuilder: (context, index) {
        final office = offices[index];
        return GoogleOfficeCard(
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
