class ApiConstants {
  static const baseUrl = 'https://test-api-jlbn.onrender.com/lab2026/v1';
  static const feed = '/feed';
  static const feedDetails = '/feed/details';

  // Serverul de pe Render (plan gratuit) poate dormi: prima cerere dureaza mult.
  static const timeout = Duration(seconds: 60);
}