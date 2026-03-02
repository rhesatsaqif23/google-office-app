import 'package:flutter/material.dart';
import 'package:flutter_pemula_project/component/detail_body_for_mobile.dart';
import 'package:flutter_pemula_project/component/detail_body_for_wide.dart';
import 'package:flutter_pemula_project/model/google_office.dart';
import 'package:flutter_pemula_project/model/google_office_data.dart';

class DetailPage extends StatelessWidget {
  final GoogleOffice googleOffice;
  final String? googleOfficeId;

  // Initializer list — filter berdasarkan ID (Kriteria 3 - Skilled)
  DetailPage({super.key, GoogleOffice? googleOffice, this.googleOfficeId})
    : googleOffice =
          googleOffice ??
          listOfGoogleOffice.firstWhere(
            (office) => office.id == googleOfficeId,
            orElse: () => listOfGoogleOffice.first,
          );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // SingleChildScrollView (Kriteria 2 - Skilled)
      body: SafeArea(
        child: SingleChildScrollView(
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 700) {
                // Layout wide (tablet/desktop)
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: DetailBodyForWide(office: googleOffice),
                  ),
                );
              } else {
                // Layout mobile
                return DetailBodyForMobile(office: googleOffice);
              }
            },
          ),
        ),
      ),
    );
  }
}
