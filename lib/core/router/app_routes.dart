abstract final class AppRoutes {
  static const home = '/home';
  static const cards = '/cards';
  static const statistics = '/statistics';
  static const exchange = '/exchange';
  static const send = '/send';
  static const sendDetails = '/send/details';
  static const sendDone = '/send/done';

  /// Send money with a recipient already chosen, e.g. from Quick send.
  static String sendTo(String contactId) =>
      Uri(path: send, queryParameters: {'to': contactId}).toString();
}
