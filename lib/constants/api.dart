class ApiConstants {
  static const String baseUrl = 'http://localhost:8080';

  // Auth
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String refresh = '/auth/refresh';

  // Utilisateurs
  static const String me = '/utilisateurs/me';

  // Organisations
  static const String organisations = '/organisations';

  // Sites
  static const String sites = '/sitescompostage';

  // Composts
  static const String composts = '/composts';

  // Bacs
  static const String bacs = '/bacscompost';

  // Déchets
  static const String dechets = '/dechets';

  // Types de déchets
  static const String typeDechets = '/typedechets';

  // Notifications
  static const String notifications = '/notification';

  // Images
  static const String images = '/images';

  // Stats
  static const String statsDechets = '/stats/dechets';
  static const String statsCompostsActifs = '/stats/composts/actifs';
  static const String statsSuivi = '/stats/composts';
  static const String statsMaturite = '/stats/composts';
  static const String statsRemplissage = '/stats/bacs';
  static const String statsActions = '/stats/bacs';
  static const String statsClassement = '/stats/participants/classement';
  static const String statsBilan = '/stats/organisations';
  static const String statsAlertes = '/stats/alertes';
  static const String utilisateurOrganisations = '/utilisateurorganisations';
}
