// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use
import 'dart:html' as html;

bool isGoogleMapsApiAvailableImpl() {
  try {
    final google = (html.window as dynamic).google;
    if (google == null) return false;
    final maps = (google.maps as dynamic);
    return maps != null;
  } catch (_) {
    return false;
  }
}
