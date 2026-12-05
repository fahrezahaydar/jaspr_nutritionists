const siteName = 'Nutritionist';
const siteUrl = String.fromEnvironment(
  'SITE_URL',
  defaultValue: 'https://nutritionist.example.com',
);
const siteDescription =
    'Personalized nutrition coaching that helps you reach your health and weight goals with a plan built around your lifestyle, preferences, and needs.';

String get siteBaseUrl =>
    siteUrl.endsWith('/') ? siteUrl.substring(0, siteUrl.length - 1) : siteUrl;

const siteBasePath = String.fromEnvironment('BASE_PATH', defaultValue: '/');
