import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPage extends StatelessWidget {
  const MapPage({super.key});

  // Bandırma Onyedi Eylül Üniversitesi Merkez Kampüs koordinatı
  static const LatLng campusCenter = LatLng(40.337550, 27.938087);

  // Haritanın kampüs çevresinden fazla uzaklaşmasını engeller
  static final LatLngBounds campusBounds = LatLngBounds(
    southwest: const LatLng(40.333500, 27.932500),
    northeast: const LatLng(40.341500, 27.943500),
  );

  @override
  Widget build(BuildContext context) {

    // Kampüs içerisindeki önemli noktaları temsil eden markerlar
    final Set<Marker> markers = {
      const Marker(
        markerId: MarkerId("kampus"),
        position: LatLng(40.337550, 27.938087),
        infoWindow: InfoWindow(
          title: "Bandırma Onyedi Eylül Üniversitesi",
          snippet: "Merkez Yerleşke",
        ),
      ),

      const Marker(
        markerId: MarkerId("kutuphane"),
        position: LatLng(40.338000, 27.937600),
        infoWindow: InfoWindow(
          title: "Kütüphane",
        ),
      ),

      const Marker(
        markerId: MarkerId("yemekhane"),
        position: LatLng(40.336900, 27.939000),
        infoWindow: InfoWindow(
          title: "Yemekhane",
        ),
      ),

      const Marker(
        markerId: MarkerId("spor"),
        position: LatLng(40.336300, 27.937400),
        infoWindow: InfoWindow(
          title: "Spor Alanı",
        ),
      ),

      const Marker(
        markerId: MarkerId("ogrenci"),
        position: LatLng(40.338400, 27.938900),
        infoWindow: InfoWindow(
          title: "Öğrenci İşleri",
        ),
      ),

      const Marker(
        markerId: MarkerId("kafe"),
        position: LatLng(40.337100, 27.938600),
        infoWindow: InfoWindow(
          title: "Kampüs Kafe",
        ),
      ),
    };

    // Kampüs sınırını mavi şeffaf alan olarak gösterir
    final Set<Polygon> polygons = {
      Polygon(
        polygonId: const PolygonId("kampus_siniri"),

        // Kampüs sınır koordinatları
        points: const [
          LatLng(40.340800, 27.936000),
          LatLng(40.340400, 27.939800),
          LatLng(40.339200, 27.942400),
          LatLng(40.337300, 27.943000),
          LatLng(40.335300, 27.941300),
          LatLng(40.334000, 27.938900),
          LatLng(40.334400, 27.935500),
          LatLng(40.336200, 27.933900),
          LatLng(40.338600, 27.934500),
        ],

        // Polygon kenar rengi
        strokeColor: Colors.blue,

        // Polygon kenar kalınlığı
        strokeWidth: 4,

        // Polygon iç dolgu rengi
        fillColor: Colors.blue.withOpacity(0.18),
      ),
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kampüs Haritası"),
      ),

      body: GoogleMap(

        // Harita ilk açıldığında gösterilecek konum
        initialCameraPosition: const CameraPosition(
          target: campusCenter,
          zoom: 17,
        ),

        // Kampüs noktalarını haritada gösterir
        markers: markers,

        // Kampüs sınırlarını haritada gösterir
        polygons: polygons,

        // Normal harita görünümünü kullanır
        mapType: MapType.normal,

        // Harita hareketini kampüs çevresiyle sınırlar
        cameraTargetBounds: CameraTargetBounds(campusBounds),

        // Kullanıcının çok uzaklaşmasını veya aşırı yakınlaşmasını engeller
        minMaxZoomPreference: const MinMaxZoomPreference(16, 20),
      ),
    );
  }
}