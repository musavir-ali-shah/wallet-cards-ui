// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Wallet & Cards';

  @override
  String greeting(String name) {
    return 'Hi, $name';
  }

  @override
  String get notifications => 'Notifications';

  @override
  String get openSettings => 'Open settings';

  @override
  String get checkBalance => 'Check balance';

  @override
  String get hideBalance => 'Hide balance';

  @override
  String get availableBalance => 'Available balance';

  @override
  String get actionSend => 'Send';

  @override
  String get actionRequest => 'Request';

  @override
  String get actionPayment => 'Payment';

  @override
  String get actionMore => 'More';

  @override
  String demoActionMessage(String action) {
    return '$action is not part of this demo.';
  }

  @override
  String get quickSend => 'Quick send';

  @override
  String get addContact => 'Add';

  @override
  String get recentTransactions => 'Recent transactions';

  @override
  String get seeAll => 'See all';

  @override
  String get noTransactionsTitle => 'No transactions yet';

  @override
  String get noTransactionsMessage =>
      'Payments and transfers you make will show up here.';

  @override
  String transferTo(String name) {
    return 'Transfer to $name';
  }

  @override
  String receivedFrom(String name) {
    return 'Received from $name';
  }

  @override
  String topUpFrom(String name) {
    return 'Top up from $name';
  }

  @override
  String get categoryTransfer => 'Transfer';

  @override
  String get categoryFood => 'Food';

  @override
  String get categoryTransport => 'Transport';

  @override
  String get categoryShopping => 'Shopping';

  @override
  String get categoryBills => 'Bills';

  @override
  String get categoryEntertainment => 'Entertainment';

  @override
  String get categoryIncome => 'Income';

  @override
  String get cardNumber => 'Card number';

  @override
  String get cardholderName => 'Cardholder name';

  @override
  String get cardExpiry => 'Exp';

  @override
  String get showCardNumber => 'Show card number';

  @override
  String get hideCardNumber => 'Hide card number';

  @override
  String get navHome => 'Home';

  @override
  String get navCards => 'Cards';

  @override
  String get navSend => 'Send money';

  @override
  String get navStatistics => 'Statistics';

  @override
  String get navExchange => 'Exchange';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get errorMessage =>
      'We couldn\'t load this section. Check your connection and try again.';

  @override
  String get retry => 'Try again';

  @override
  String upcomingTitle(String screen) {
    return '$screen is on the way';
  }

  @override
  String get upcomingMessage => 'This screen is built in the next step.';

  @override
  String get back => 'Back';

  @override
  String get loading => 'Loading';
}
