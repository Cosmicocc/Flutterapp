import 'package:flutter_dynamic_icon/flutter_dynamic_icon.dart';

class IconService {
  /// Verifica si el dispositivo soporta el cambio de iconos
  static Future<bool> supportsAlternateIcons() async {
    try {
      return await FlutterDynamicIcon.supportsAlternateIcons;
    } catch (e) {
      return false;
    }
  }

  /// Cambia el icono de la aplicación
  static Future<void> changeAppIcon(String? iconName) async {
    try {
      if (iconName == null || iconName == 'default') {
        // Usar setAlternateIconName(null) en lugar de resetLauncherIcon
        await FlutterDynamicIcon.setAlternateIconName(null);
      } else {
        await FlutterDynamicIcon.setAlternateIconName(iconName);
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Obtiene el nombre del icono actual
  static Future<String?> getAlternateIconName() async {
    try {
      return await FlutterDynamicIcon.getAlternateIconName();
    } catch (e) {
      return null;
    }
  }
}
