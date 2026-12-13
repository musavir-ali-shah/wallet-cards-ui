import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallet & Cards'**
  String get appTitle;

  /// No description provided for @greeting.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}'**
  String greeting(String name);

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @checkBalance.
  ///
  /// In en, this message translates to:
  /// **'Check balance'**
  String get checkBalance;

  /// No description provided for @hideBalance.
  ///
  /// In en, this message translates to:
  /// **'Hide balance'**
  String get hideBalance;

  /// No description provided for @availableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available balance'**
  String get availableBalance;

  /// No description provided for @actionSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get actionSend;

  /// No description provided for @actionRequest.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get actionRequest;

  /// No description provided for @actionPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get actionPayment;

  /// No description provided for @actionMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get actionMore;

  /// No description provided for @demoActionMessage.
  ///
  /// In en, this message translates to:
  /// **'{action} is not part of this demo.'**
  String demoActionMessage(String action);

  /// No description provided for @quickSend.
  ///
  /// In en, this message translates to:
  /// **'Quick send'**
  String get quickSend;

  /// No description provided for @addContact.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addContact;

  /// No description provided for @recentTransactions.
  ///
  /// In en, this message translates to:
  /// **'Recent transactions'**
  String get recentTransactions;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @noTransactionsTitle.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get noTransactionsTitle;

  /// No description provided for @noTransactionsMessage.
  ///
  /// In en, this message translates to:
  /// **'Payments and transfers you make will show up here.'**
  String get noTransactionsMessage;

  /// No description provided for @transferTo.
  ///
  /// In en, this message translates to:
  /// **'Transfer to {name}'**
  String transferTo(String name);

  /// No description provided for @receivedFrom.
  ///
  /// In en, this message translates to:
  /// **'Received from {name}'**
  String receivedFrom(String name);

  /// No description provided for @topUpFrom.
  ///
  /// In en, this message translates to:
  /// **'Top up from {name}'**
  String topUpFrom(String name);

  /// No description provided for @categoryTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get categoryTransfer;

  /// No description provided for @categoryFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get categoryFood;

  /// No description provided for @categoryTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get categoryTransport;

  /// No description provided for @categoryShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get categoryShopping;

  /// No description provided for @categoryBills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get categoryBills;

  /// No description provided for @categoryEntertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get categoryEntertainment;

  /// No description provided for @categoryIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get categoryIncome;

  /// No description provided for @cardNumber.
  ///
  /// In en, this message translates to:
  /// **'Card number'**
  String get cardNumber;

  /// No description provided for @cardholderName.
  ///
  /// In en, this message translates to:
  /// **'Cardholder name'**
  String get cardholderName;

  /// No description provided for @cardExpiry.
  ///
  /// In en, this message translates to:
  /// **'Exp'**
  String get cardExpiry;

  /// No description provided for @showCardNumber.
  ///
  /// In en, this message translates to:
  /// **'Show card number'**
  String get showCardNumber;

  /// No description provided for @hideCardNumber.
  ///
  /// In en, this message translates to:
  /// **'Hide card number'**
  String get hideCardNumber;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get navCards;

  /// No description provided for @navSend.
  ///
  /// In en, this message translates to:
  /// **'Send money'**
  String get navSend;

  /// No description provided for @navStatistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get navStatistics;

  /// No description provided for @navExchange.
  ///
  /// In en, this message translates to:
  /// **'Exchange'**
  String get navExchange;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorTitle;

  /// No description provided for @errorMessage.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load this section. Check your connection and try again.'**
  String get errorMessage;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @upcomingTitle.
  ///
  /// In en, this message translates to:
  /// **'{screen} is on the way'**
  String upcomingTitle(String screen);

  /// No description provided for @upcomingMessage.
  ///
  /// In en, this message translates to:
  /// **'This screen is built in the next step.'**
  String get upcomingMessage;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @myCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'My cards'**
  String get myCardsTitle;

  /// No description provided for @cardCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No cards} =1{1 card} other{{count} cards}}'**
  String cardCount(int count);

  /// No description provided for @manageCards.
  ///
  /// In en, this message translates to:
  /// **'Manage cards'**
  String get manageCards;

  /// No description provided for @addNewCard.
  ///
  /// In en, this message translates to:
  /// **'Add new card'**
  String get addNewCard;

  /// No description provided for @showCardFromBank.
  ///
  /// In en, this message translates to:
  /// **'Show {bank} card'**
  String showCardFromBank(String bank);

  /// No description provided for @flipCardToBack.
  ///
  /// In en, this message translates to:
  /// **'Show card back and CVV'**
  String get flipCardToBack;

  /// No description provided for @flipCardToFront.
  ///
  /// In en, this message translates to:
  /// **'Show card front'**
  String get flipCardToFront;

  /// No description provided for @cardCvv.
  ///
  /// In en, this message translates to:
  /// **'CVV'**
  String get cardCvv;

  /// No description provided for @cardPosition.
  ///
  /// In en, this message translates to:
  /// **'Card {index} of {total}'**
  String cardPosition(int index, int total);

  /// No description provided for @deckHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to flip, swipe to switch'**
  String get deckHint;

  /// No description provided for @cardFrozen.
  ///
  /// In en, this message translates to:
  /// **'Frozen'**
  String get cardFrozen;

  /// No description provided for @cardActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get cardActive;

  /// No description provided for @monthlyLimit.
  ///
  /// In en, this message translates to:
  /// **'Monthly limit'**
  String get monthlyLimit;

  /// No description provided for @limitOf.
  ///
  /// In en, this message translates to:
  /// **'of {amount}'**
  String limitOf(String amount);

  /// No description provided for @limitUsedPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% used'**
  String limitUsedPercent(int percent);

  /// No description provided for @limitLeft.
  ///
  /// In en, this message translates to:
  /// **'{amount} left'**
  String limitLeft(String amount);

  /// No description provided for @limitAlmostReached.
  ///
  /// In en, this message translates to:
  /// **'You\'re close to this card\'s monthly limit.'**
  String get limitAlmostReached;

  /// No description provided for @cardControls.
  ///
  /// In en, this message translates to:
  /// **'Card controls'**
  String get cardControls;

  /// No description provided for @freezeCard.
  ///
  /// In en, this message translates to:
  /// **'Freeze card'**
  String get freezeCard;

  /// No description provided for @freezeCardHint.
  ///
  /// In en, this message translates to:
  /// **'Block all payments until you unfreeze it'**
  String get freezeCardHint;

  /// No description provided for @onlinePayments.
  ///
  /// In en, this message translates to:
  /// **'Online payments'**
  String get onlinePayments;

  /// No description provided for @onlinePaymentsHint.
  ///
  /// In en, this message translates to:
  /// **'Websites and in-app purchases'**
  String get onlinePaymentsHint;

  /// No description provided for @contactlessPayments.
  ///
  /// In en, this message translates to:
  /// **'Contactless'**
  String get contactlessPayments;

  /// No description provided for @contactlessHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to pay in shops'**
  String get contactlessHint;

  /// No description provided for @controlsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update the card. Try again.'**
  String get controlsSaveFailed;

  /// No description provided for @noCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'No cards yet'**
  String get noCardsTitle;

  /// No description provided for @noCardsMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a debit or credit card to start paying.'**
  String get noCardsMessage;

  /// No description provided for @chooseWallet.
  ///
  /// In en, this message translates to:
  /// **'Choose wallet'**
  String get chooseWallet;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @cardBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance: {amount}'**
  String cardBalance(String amount);

  /// No description provided for @sendTo.
  ///
  /// In en, this message translates to:
  /// **'Send to'**
  String get sendTo;

  /// No description provided for @sendFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get sendFrom;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @chooseRecipient.
  ///
  /// In en, this message translates to:
  /// **'Choose recipient'**
  String get chooseRecipient;

  /// No description provided for @chooseRecipientHint.
  ///
  /// In en, this message translates to:
  /// **'Pick who gets the money'**
  String get chooseRecipientHint;

  /// No description provided for @noContactsTitle.
  ///
  /// In en, this message translates to:
  /// **'No contacts yet'**
  String get noContactsTitle;

  /// No description provided for @noContactsMessage.
  ///
  /// In en, this message translates to:
  /// **'People you send money to will show up here.'**
  String get noContactsMessage;

  /// No description provided for @sendingAmount.
  ///
  /// In en, this message translates to:
  /// **'Sending amount'**
  String get sendingAmount;

  /// No description provided for @amountFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount in {currency}'**
  String amountFieldLabel(String currency);

  /// No description provided for @amountExceedsBalance.
  ///
  /// In en, this message translates to:
  /// **'That\'s more than this card\'s balance.'**
  String get amountExceedsBalance;

  /// No description provided for @amountCardFrozen.
  ///
  /// In en, this message translates to:
  /// **'This card is frozen. Unfreeze it or choose another card.'**
  String get amountCardFrozen;

  /// No description provided for @addNote.
  ///
  /// In en, this message translates to:
  /// **'Add note (optional)'**
  String get addNote;

  /// No description provided for @noteHint.
  ///
  /// In en, this message translates to:
  /// **'What\'s this for?'**
  String get noteHint;

  /// No description provided for @reviewTransfer.
  ///
  /// In en, this message translates to:
  /// **'Review transfer'**
  String get reviewTransfer;

  /// No description provided for @confirmTransfer.
  ///
  /// In en, this message translates to:
  /// **'Confirm transfer'**
  String get confirmTransfer;

  /// No description provided for @noteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteLabel;

  /// No description provided for @sendAmountAction.
  ///
  /// In en, this message translates to:
  /// **'Send {amount}'**
  String sendAmountAction(String amount);

  /// No description provided for @sendingInProgress.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get sendingInProgress;

  /// No description provided for @sendFailedGeneric.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the money. Nothing was taken from your card. Try again.'**
  String get sendFailedGeneric;

  /// No description provided for @sendFailedInsufficient.
  ///
  /// In en, this message translates to:
  /// **'This card doesn\'t have enough balance any more.'**
  String get sendFailedInsufficient;

  /// No description provided for @sendFailedFrozen.
  ///
  /// In en, this message translates to:
  /// **'This card was frozen, so the transfer was stopped.'**
  String get sendFailedFrozen;

  /// No description provided for @sendFailedInvalid.
  ///
  /// In en, this message translates to:
  /// **'This amount can\'t be sent. Check it and try again.'**
  String get sendFailedInvalid;

  /// No description provided for @paymentSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment sent'**
  String get paymentSentTitle;

  /// No description provided for @paymentSentMessage.
  ///
  /// In en, this message translates to:
  /// **'{amount} is on its way to {name}.'**
  String paymentSentMessage(String amount, String name);

  /// No description provided for @transactionOverview.
  ///
  /// In en, this message translates to:
  /// **'Transaction overview'**
  String get transactionOverview;

  /// No description provided for @amountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountLabel;

  /// No description provided for @newBalance.
  ///
  /// In en, this message translates to:
  /// **'New balance'**
  String get newBalance;

  /// No description provided for @recipientLabel.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get recipientLabel;

  /// No description provided for @transactionId.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID'**
  String get transactionId;

  /// No description provided for @dateAndTime.
  ///
  /// In en, this message translates to:
  /// **'Date & time'**
  String get dateAndTime;

  /// No description provided for @shareReceipt.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareReceipt;

  /// No description provided for @downloadPdf.
  ///
  /// In en, this message translates to:
  /// **'Download PDF'**
  String get downloadPdf;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
