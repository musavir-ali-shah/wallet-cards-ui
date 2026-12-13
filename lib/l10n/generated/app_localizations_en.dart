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

  @override
  String get myCardsTitle => 'My cards';

  @override
  String cardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards',
      one: '1 card',
      zero: 'No cards',
    );
    return '$_temp0';
  }

  @override
  String get manageCards => 'Manage cards';

  @override
  String get addNewCard => 'Add new card';

  @override
  String showCardFromBank(String bank) {
    return 'Show $bank card';
  }

  @override
  String get flipCardToBack => 'Show card back and CVV';

  @override
  String get flipCardToFront => 'Show card front';

  @override
  String get cardCvv => 'CVV';

  @override
  String cardPosition(int index, int total) {
    return 'Card $index of $total';
  }

  @override
  String get deckHint => 'Tap to flip, swipe to switch';

  @override
  String get cardFrozen => 'Frozen';

  @override
  String get cardActive => 'Active';

  @override
  String get monthlyLimit => 'Monthly limit';

  @override
  String limitOf(String amount) {
    return 'of $amount';
  }

  @override
  String limitUsedPercent(int percent) {
    return '$percent% used';
  }

  @override
  String limitLeft(String amount) {
    return '$amount left';
  }

  @override
  String get limitAlmostReached =>
      'You\'re close to this card\'s monthly limit.';

  @override
  String get cardControls => 'Card controls';

  @override
  String get freezeCard => 'Freeze card';

  @override
  String get freezeCardHint => 'Block all payments until you unfreeze it';

  @override
  String get onlinePayments => 'Online payments';

  @override
  String get onlinePaymentsHint => 'Websites and in-app purchases';

  @override
  String get contactlessPayments => 'Contactless';

  @override
  String get contactlessHint => 'Tap to pay in shops';

  @override
  String get controlsSaveFailed => 'Couldn\'t update the card. Try again.';

  @override
  String get noCardsTitle => 'No cards yet';

  @override
  String get noCardsMessage => 'Add a debit or credit card to start paying.';

  @override
  String get chooseWallet => 'Choose wallet';

  @override
  String get continueAction => 'Continue';

  @override
  String cardBalance(String amount) {
    return 'Balance: $amount';
  }

  @override
  String get sendTo => 'Send to';

  @override
  String get sendFrom => 'From';

  @override
  String get change => 'Change';

  @override
  String get chooseRecipient => 'Choose recipient';

  @override
  String get chooseRecipientHint => 'Pick who gets the money';

  @override
  String get noContactsTitle => 'No contacts yet';

  @override
  String get noContactsMessage => 'People you send money to will show up here.';

  @override
  String get sendingAmount => 'Sending amount';

  @override
  String amountFieldLabel(String currency) {
    return 'Amount in $currency';
  }

  @override
  String get amountExceedsBalance => 'That\'s more than this card\'s balance.';

  @override
  String get amountCardFrozen =>
      'This card is frozen. Unfreeze it or choose another card.';

  @override
  String get addNote => 'Add note (optional)';

  @override
  String get noteHint => 'What\'s this for?';

  @override
  String get reviewTransfer => 'Review transfer';

  @override
  String get confirmTransfer => 'Confirm transfer';

  @override
  String get noteLabel => 'Note';

  @override
  String sendAmountAction(String amount) {
    return 'Send $amount';
  }

  @override
  String get sendingInProgress => 'Sending';

  @override
  String get sendFailedGeneric =>
      'Couldn\'t send the money. Nothing was taken from your card. Try again.';

  @override
  String get sendFailedInsufficient =>
      'This card doesn\'t have enough balance any more.';

  @override
  String get sendFailedFrozen =>
      'This card was frozen, so the transfer was stopped.';

  @override
  String get sendFailedInvalid =>
      'This amount can\'t be sent. Check it and try again.';

  @override
  String get paymentSentTitle => 'Payment sent';

  @override
  String paymentSentMessage(String amount, String name) {
    return '$amount is on its way to $name.';
  }

  @override
  String get transactionOverview => 'Transaction overview';

  @override
  String get amountLabel => 'Amount';

  @override
  String get newBalance => 'New balance';

  @override
  String get recipientLabel => 'Recipient';

  @override
  String get transactionId => 'Transaction ID';

  @override
  String get dateAndTime => 'Date & time';

  @override
  String get shareReceipt => 'Share';

  @override
  String get downloadPdf => 'Download PDF';

  @override
  String get backToHome => 'Back to Home';
}
