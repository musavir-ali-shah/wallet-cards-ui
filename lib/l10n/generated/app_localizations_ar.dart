// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'المحفظة والبطاقات';

  @override
  String greeting(String name) {
    return 'مرحبًا، $name';
  }

  @override
  String get notifications => 'الإشعارات';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get checkBalance => 'عرض الرصيد';

  @override
  String get hideBalance => 'إخفاء الرصيد';

  @override
  String get availableBalance => 'الرصيد المتاح';

  @override
  String get actionSend => 'إرسال';

  @override
  String get actionRequest => 'طلب';

  @override
  String get actionPayment => 'دفع';

  @override
  String get actionMore => 'المزيد';

  @override
  String demoActionMessage(String action) {
    return '$action ليست جزءًا من هذا العرض.';
  }

  @override
  String get quickSend => 'إرسال سريع';

  @override
  String get addContact => 'إضافة';

  @override
  String get recentTransactions => 'آخر المعاملات';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get noTransactionsTitle => 'لا توجد معاملات بعد';

  @override
  String get noTransactionsMessage =>
      'ستظهر هنا المدفوعات والتحويلات التي تجريها.';

  @override
  String transferTo(String name) {
    return 'تحويل إلى $name';
  }

  @override
  String receivedFrom(String name) {
    return 'استلام من $name';
  }

  @override
  String topUpFrom(String name) {
    return 'شحن من $name';
  }

  @override
  String get categoryTransfer => 'تحويل';

  @override
  String get categoryFood => 'طعام';

  @override
  String get categoryTransport => 'مواصلات';

  @override
  String get categoryShopping => 'تسوق';

  @override
  String get categoryBills => 'فواتير';

  @override
  String get categoryEntertainment => 'ترفيه';

  @override
  String get categoryIncome => 'دخل';

  @override
  String get cardNumber => 'رقم البطاقة';

  @override
  String get cardholderName => 'اسم حامل البطاقة';

  @override
  String get cardExpiry => 'الانتهاء';

  @override
  String get showCardNumber => 'إظهار رقم البطاقة';

  @override
  String get hideCardNumber => 'إخفاء رقم البطاقة';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navCards => 'البطاقات';

  @override
  String get navSend => 'إرسال الأموال';

  @override
  String get navStatistics => 'الإحصائيات';

  @override
  String get navExchange => 'الصرف';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get appearance => 'المظهر';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get language => 'اللغة';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get errorTitle => 'حدث خطأ ما';

  @override
  String get errorMessage =>
      'تعذر تحميل هذا القسم. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get retry => 'حاول مرة أخرى';

  @override
  String upcomingTitle(String screen) {
    return 'شاشة $screen قادمة';
  }

  @override
  String get upcomingMessage => 'سيتم بناء هذه الشاشة في الخطوة التالية.';

  @override
  String get back => 'رجوع';

  @override
  String get loading => 'جارٍ التحميل';

  @override
  String get myCardsTitle => 'بطاقاتي';

  @override
  String cardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بطاقة',
      many: '$count بطاقة',
      few: '$count بطاقات',
      two: 'بطاقتان',
      one: 'بطاقة واحدة',
      zero: 'لا توجد بطاقات',
    );
    return '$_temp0';
  }

  @override
  String get manageCards => 'إدارة البطاقات';

  @override
  String get addNewCard => 'إضافة بطاقة';

  @override
  String showCardFromBank(String bank) {
    return 'عرض بطاقة $bank';
  }

  @override
  String get flipCardToBack => 'عرض ظهر البطاقة ورمز CVV';

  @override
  String get flipCardToFront => 'عرض وجه البطاقة';

  @override
  String get cardCvv => 'CVV';

  @override
  String cardPosition(int index, int total) {
    return 'البطاقة $index من $total';
  }

  @override
  String get deckHint => 'انقر للقلب، واسحب للتبديل';

  @override
  String get cardFrozen => 'مجمّدة';

  @override
  String get cardActive => 'نشطة';

  @override
  String get monthlyLimit => 'الحد الشهري';

  @override
  String limitOf(String amount) {
    return 'من $amount';
  }

  @override
  String limitUsedPercent(int percent) {
    return '$percent٪ مستخدم';
  }

  @override
  String limitLeft(String amount) {
    return 'متبقٍ $amount';
  }

  @override
  String get limitAlmostReached => 'اقتربت من الحد الشهري لهذه البطاقة.';

  @override
  String get cardControls => 'التحكم بالبطاقة';

  @override
  String get freezeCard => 'تجميد البطاقة';

  @override
  String get freezeCardHint => 'إيقاف جميع المدفوعات حتى تلغي التجميد';

  @override
  String get onlinePayments => 'المدفوعات عبر الإنترنت';

  @override
  String get onlinePaymentsHint => 'المواقع والشراء داخل التطبيقات';

  @override
  String get contactlessPayments => 'الدفع اللاتلامسي';

  @override
  String get contactlessHint => 'قرّب البطاقة للدفع في المتاجر';

  @override
  String get controlsSaveFailed => 'تعذّر تحديث البطاقة. حاول مرة أخرى.';

  @override
  String get noCardsTitle => 'لا توجد بطاقات بعد';

  @override
  String get noCardsMessage => 'أضف بطاقة خصم أو ائتمان لتبدأ الدفع.';
}
