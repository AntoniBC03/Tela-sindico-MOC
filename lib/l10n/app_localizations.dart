import 'package:flutter/widgets.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const _localizedValues = <String, Map<String, String>>{
    'en': {
      'appName': 'Condo System',
      'dashboard': 'Dashboard',
      'activeBookings': 'Active Bookings',
      'areasInUse': 'Areas in Use',
      'pendingRequests': 'Pending Requests',
      'residents': 'Residents',
      'commonAreasUsage': 'Common Areas Usage',
      'requestsPerMonth': 'Requests per Month',
      'latestNotices': 'Latest Notices',
      'nextAssemblies': 'Next Assemblies',
      'nextBookings': 'Next Reservations',
      'urgency': 'Request Urgency',
      'support': 'Support',
      'today': '+2 today',
      'available': '2 available',
      'vsYesterday': '-3 vs yesterday',
      'thisMonth': '+4 this month',
      'menu': 'Menu',
      'bookings': 'Bookings',
      'assemblies': 'Assemblies',
      'servicesDesk': 'Services',
      'notices': 'Notices',
      'assets': 'Assets',
      'keys': 'Keys',
      'condo': 'Condominium',
      'documents': 'Documents',
      'deliveries': 'Packages',
      'facilities': 'Facilities',
      'loginUnlock': 'Login Unlock',
      'moreData': 'More Data',
      'email': 'E-mail',
      'extension': 'Extension',
      'reports': 'Reports',
      'services': 'Services',
      'contractors': 'Contractors',
      'units': 'Units',
      'parking': 'Parking',
      'visitors': 'Visitors',
      'wifi': 'Wi-Fi',
      'theme': 'Theme',
      'language': 'Language',
      'light': 'Light',
      'dark': 'Dark',
      'system': 'System',
    },
    'pt': {
      'appName': 'Sistema de Condomínio',
      'dashboard': 'Dashboard',
      'activeBookings': 'Agendamentos Ativos',
      'areasInUse': 'Áreas em Uso',
      'pendingRequests': 'Solicitações Pendentes',
      'residents': 'Moradores',
      'commonAreasUsage': 'Uso das Áreas Comuns',
      'requestsPerMonth': 'Solicitações por Mês',
      'latestNotices': 'Últimos Avisos',
      'nextAssemblies': 'Próximas Assembleias',
      'nextBookings': 'Próximas Reservas',
      'urgency': 'Solicitar Urgência',
      'support': 'Suporte',
      'today': '+2 hoje',
      'available': '2 disponíveis',
      'vsYesterday': '-3 vs ontem',
      'thisMonth': '+4 este mês',
      'menu': 'Menu',
      'bookings': 'Agendamentos',
      'assemblies': 'Assembleias',
      'servicesDesk': 'Atendimentos',
      'notices': 'Avisos',
      'assets': 'Bens Patrimoniais',
      'keys': 'Chaves',
      'condo': 'Condomínio',
      'documents': 'Documentos',
      'deliveries': 'Encomendas',
      'facilities': 'Facilities',
      'loginUnlock': 'Liberação de Login',
      'moreData': 'Mais Dados',
      'email': 'E-mail',
      'extension': 'Ramal',
      'reports': 'Relatórios',
      'services': 'Serviços',
      'contractors': 'Terceirizados',
      'units': 'Unidades',
      'parking': 'Vagas',
      'visitors': 'Visitantes',
      'wifi': 'Wi-Fi',
      'theme': 'Tema',
      'language': 'Idioma',
      'light': 'Claro',
      'dark': 'Escuro',
      'system': 'Sistema',
    },
    'es': {
      'appName': 'Sistema de Condominio',
      'dashboard': 'Panel',
      'activeBookings': 'Reservas Activas',
      'areasInUse': 'Áreas en Uso',
      'pendingRequests': 'Solicitudes Pendientes',
      'residents': 'Residentes',
      'commonAreasUsage': 'Uso de Áreas Comunes',
      'requestsPerMonth': 'Solicitudes por Mes',
      'latestNotices': 'Últimos Avisos',
      'nextAssemblies': 'Próximas Asambleas',
      'nextBookings': 'Próximas Reservas',
      'urgency': 'Solicitar Urgencia',
      'support': 'Soporte',
      'today': '+2 hoy',
      'available': '2 disponibles',
      'vsYesterday': '-3 vs ayer',
      'thisMonth': '+4 este mes',
      'menu': 'Menú',
      'bookings': 'Agendamientos',
      'assemblies': 'Asambleas',
      'servicesDesk': 'Atenciones',
      'notices': 'Avisos',
      'assets': 'Bienes Patrimoniales',
      'keys': 'Llaves',
      'condo': 'Condominio',
      'documents': 'Documentos',
      'deliveries': 'Paquetes',
      'facilities': 'Facilities',
      'loginUnlock': 'Liberación de Login',
      'moreData': 'Más Datos',
      'email': 'E-mail',
      'extension': 'Extensión',
      'reports': 'Reportes',
      'services': 'Servicios',
      'contractors': 'Tercerizados',
      'units': 'Unidades',
      'parking': 'Estacionamientos',
      'visitors': 'Visitantes',
      'wifi': 'Wi-Fi',
      'theme': 'Tema',
      'language': 'Idioma',
      'light': 'Claro',
      'dark': 'Oscuro',
      'system': 'Sistema',
    },
  };

  String text(String key) {
    final map = _localizedValues[locale.languageCode] ?? _localizedValues['en']!;
    return map[key] ?? key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'pt', 'es'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) => false;
}
