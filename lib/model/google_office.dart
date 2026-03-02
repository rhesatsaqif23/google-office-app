class GoogleOffice {
  final String id;
  final String address;
  final String image;
  final double lat;
  final double lng;
  final String name;
  final String phone;
  final String region;

  GoogleOffice({
    required this.id,
    required this.address,
    required this.image,
    required this.lat,
    required this.lng,
    required this.name,
    required this.phone,
    required this.region,
  });

  @override
  String toString() {
    return 'GoogleOffice(id: $id, address: $address, image: $image, lat: $lat, lng: $lng, name: $name, phone: $phone, region: $region)';
  }
}
