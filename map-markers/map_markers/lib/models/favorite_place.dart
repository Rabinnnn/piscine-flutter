class FavoritePlace {
final String id;
final String title;
final double lat;
final double lng;
final String? address;


FavoritePlace({required this.id, required this.title, required this.lat, required this.lng, this.address});


Map<String, dynamic> toJson() => {
'id': id,
'title': title,
'lat': lat,
'lng': lng,
'address': address,
};


static FavoritePlace fromJson(Map<String, dynamic> j) => FavoritePlace(
id: j['id'],
title: j['title'],
lat: (j['lat'] as num).toDouble(),
lng: (j['lng'] as num).toDouble(),
address: j['address'],
);
}