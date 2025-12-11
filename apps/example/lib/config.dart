// Configuración para Santa Cruz de la Sierra
// Usa variables de entorno para URLs del backend

class AppConfig {
  // Backend URLs - cambiar según ambiente (desarrollo/producción)
  // NOTA: Para emulador Android usar 10.0.2.2 (IP especial que apunta al host)
  // Para Chrome/Web usar localhost
  // Para dispositivo físico usar la IP de tu PC (ej: 192.168.1.x)
  static const String backendBaseUrl = String.fromEnvironment(
    'BACKEND_URL',
    defaultValue: 'https://planificador-de-rutas-de-micros-santa.onrender.com',
  );
  
  // Endpoints OTP (Open Trip Planner compatible)
  static String get otpEndpoint => '$backendBaseUrl/api/v1';
  
  // GraphQL para listar líneas/rutas
  static String get graphqlEndpoint => '$backendBaseUrl/graphql';
  
  // Photon-compatible geocoding
  static String get photonUrl => backendBaseUrl;
  
  // Información de la ciudad
  static const String appName = 'Transporte Santa Cruz';
  static const String cityName = 'Santa Cruz de la Sierra';
  static const String countryName = 'Bolivia';
  
  // Coordenadas centro de Santa Cruz (Plaza 24 de Septiembre)
  static const double centerLat = -17.7833;
  static const double centerLon = -63.1821;
  
  // Bounding box para búsquedas (Santa Cruz área metropolitana)
  static const String searchBbox = '-63.35,-17.95,-63.05,-17.65';
  
  // Contacto y redes
  static const String emailContact = 'soporte@transportesc.bo';
  static const String urlFeedback = 'https://transportesc.bo/feedback';
  static const String urlShareApp = 'https://transportesc.bo/app';
  static const String urlFacebook = 'https://facebook.com/TransporteSantaCruz';
}
