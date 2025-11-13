import 'package:mobx/mobx.dart';
import '../services/secure_storage_service.dart';

part 'currency_store.g.dart';

/// MobX store for managing app currency
class CurrencyStore = _CurrencyStore with _$CurrencyStore;

abstract class _CurrencyStore with Store {
  @observable
  String selectedCurrency = 'USD';

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  // Currency data
  static const Map<String, Map<String, String>> currencies = {
    'USD': {'name': 'US Dollar', 'symbol': '\$', 'flag': '🇺🇸'},
    'EUR': {'name': 'Euro', 'symbol': '€', 'flag': '🇪🇺'},
    'GBP': {'name': 'British Pound', 'symbol': '£', 'flag': '🇬🇧'},
    'JPY': {'name': 'Japanese Yen', 'symbol': '¥', 'flag': '🇯🇵'},
    'CAD': {'name': 'Canadian Dollar', 'symbol': 'C\$', 'flag': '🇨🇦'},
    'AUD': {'name': 'Australian Dollar', 'symbol': 'A\$', 'flag': '🇦🇺'},
    'CHF': {'name': 'Swiss Franc', 'symbol': 'CHF', 'flag': '🇨🇭'},
    'CNY': {'name': 'Chinese Yuan', 'symbol': '¥', 'flag': '🇨🇳'},
    'INR': {'name': 'Indian Rupee', 'symbol': '₹', 'flag': '🇮🇳'},
    'BRL': {'name': 'Brazilian Real', 'symbol': 'R\$', 'flag': '🇧🇷'},
    'RUB': {'name': 'Russian Ruble', 'symbol': '₽', 'flag': '🇷🇺'},
    'KRW': {'name': 'South Korean Won', 'symbol': '₩', 'flag': '🇰🇷'},
    'SGD': {'name': 'Singapore Dollar', 'symbol': 'S\$', 'flag': '🇸🇬'},
    'HKD': {'name': 'Hong Kong Dollar', 'symbol': 'HK\$', 'flag': '🇭🇰'},
    'NZD': {'name': 'New Zealand Dollar', 'symbol': 'NZ\$', 'flag': '🇳🇿'},
    'MXN': {'name': 'Mexican Peso', 'symbol': '\$', 'flag': '🇲🇽'},
    'ZAR': {'name': 'South African Rand', 'symbol': 'R', 'flag': '🇿🇦'},
    'TRY': {'name': 'Turkish Lira', 'symbol': '₺', 'flag': '🇹🇷'},
    'SEK': {'name': 'Swedish Krona', 'symbol': 'kr', 'flag': '🇸🇪'},
    'NOK': {'name': 'Norwegian Krone', 'symbol': 'kr', 'flag': '🇳🇴'},
    'DKK': {'name': 'Danish Krone', 'symbol': 'kr', 'flag': '🇩🇰'},
    'PLN': {'name': 'Polish Zloty', 'symbol': 'zł', 'flag': '🇵🇱'},
    'CZK': {'name': 'Czech Koruna', 'symbol': 'Kč', 'flag': '🇨🇿'},
    'HUF': {'name': 'Hungarian Forint', 'symbol': 'Ft', 'flag': '🇭🇺'},
    'ILS': {'name': 'Israeli Shekel', 'symbol': '₪', 'flag': '🇮🇱'},
    'AED': {'name': 'UAE Dirham', 'symbol': 'د.إ', 'flag': '🇦🇪'},
    'SAR': {'name': 'Saudi Riyal', 'symbol': 'ر.س', 'flag': '🇸🇦'},
    'QAR': {'name': 'Qatari Riyal', 'symbol': 'ر.ق', 'flag': '🇶🇦'},
    'KWD': {'name': 'Kuwaiti Dinar', 'symbol': 'د.ك', 'flag': '🇰🇼'},
    'BHD': {'name': 'Bahraini Dinar', 'symbol': 'د.ب', 'flag': '🇧🇭'},
    'OMR': {'name': 'Omani Rial', 'symbol': 'ر.ع.', 'flag': '🇴🇲'},
    'JOD': {'name': 'Jordanian Dinar', 'symbol': 'د.ا', 'flag': '🇯🇴'},
    'LBP': {'name': 'Lebanese Pound', 'symbol': 'ل.ل', 'flag': '🇱🇧'},
    'EGP': {'name': 'Egyptian Pound', 'symbol': '£', 'flag': '🇪🇬'},
    'MAD': {'name': 'Moroccan Dirham', 'symbol': 'د.م.', 'flag': '🇲🇦'},
    'TND': {'name': 'Tunisian Dinar', 'symbol': 'د.ت', 'flag': '🇹🇳'},
    'DZD': {'name': 'Algerian Dinar', 'symbol': 'د.ج', 'flag': '🇩🇿'},
    'LYD': {'name': 'Libyan Dinar', 'symbol': 'ل.د', 'flag': '🇱🇾'},
    'SDG': {'name': 'Sudanese Pound', 'symbol': 'ج.س.', 'flag': '🇸🇩'},
    'ETB': {'name': 'Ethiopian Birr', 'symbol': 'Br', 'flag': '🇪🇹'},
    'KES': {'name': 'Kenyan Shilling', 'symbol': 'KSh', 'flag': '🇰🇪'},
    'UGX': {'name': 'Ugandan Shilling', 'symbol': 'USh', 'flag': '🇺🇬'},
    'TZS': {'name': 'Tanzanian Shilling', 'symbol': 'TSh', 'flag': '🇹🇿'},
    'ZMW': {'name': 'Zambian Kwacha', 'symbol': 'ZK', 'flag': '🇿🇲'},
    'BWP': {'name': 'Botswana Pula', 'symbol': 'P', 'flag': '🇧🇼'},
    'NAD': {'name': 'Namibian Dollar', 'symbol': 'N\$', 'flag': '🇳🇦'},
    'SZL': {'name': 'Swazi Lilangeni', 'symbol': 'L', 'flag': '🇸🇿'},
    'LSL': {'name': 'Lesotho Loti', 'symbol': 'L', 'flag': '🇱🇸'},
    'MUR': {'name': 'Mauritian Rupee', 'symbol': '₨', 'flag': '🇲🇺'},
    'SCR': {'name': 'Seychellois Rupee', 'symbol': '₨', 'flag': '🇸🇨'},
    'MVR': {'name': 'Maldivian Rufiyaa', 'symbol': 'Rf', 'flag': '🇲🇻'},
    'LKR': {'name': 'Sri Lankan Rupee', 'symbol': '₨', 'flag': '🇱🇰'},
    'NPR': {'name': 'Nepalese Rupee', 'symbol': '₨', 'flag': '🇳🇵'},
    'BDT': {'name': 'Bangladeshi Taka', 'symbol': '৳', 'flag': '🇧🇩'},
    'PKR': {'name': 'Pakistani Rupee', 'symbol': '₨', 'flag': '🇵🇰'},
    'AFN': {'name': 'Afghan Afghani', 'symbol': '؋', 'flag': '🇦🇫'},
    'UZS': {'name': 'Uzbekistani Som', 'symbol': 'лв', 'flag': '🇺🇿'},
    'KZT': {'name': 'Kazakhstani Tenge', 'symbol': '₸', 'flag': '🇰🇿'},
    'KGS': {'name': 'Kyrgyzstani Som', 'symbol': 'лв', 'flag': '🇰🇬'},
    'TJS': {'name': 'Tajikistani Somoni', 'symbol': 'SM', 'flag': '🇹🇯'},
    'TMT': {'name': 'Turkmenistani Manat', 'symbol': 'T', 'flag': '🇹🇲'},
    'AMD': {'name': 'Armenian Dram', 'symbol': '֏', 'flag': '🇦🇲'},
    'AZN': {'name': 'Azerbaijani Manat', 'symbol': '₼', 'flag': '🇦🇿'},
    'GEL': {'name': 'Georgian Lari', 'symbol': '₾', 'flag': '🇬🇪'},
    'MDL': {'name': 'Moldovan Leu', 'symbol': 'L', 'flag': '🇲🇩'},
    'UAH': {'name': 'Ukrainian Hryvnia', 'symbol': '₴', 'flag': '🇺🇦'},
    'BYN': {'name': 'Belarusian Ruble', 'symbol': 'Br', 'flag': '🇧🇾'},
    'RON': {'name': 'Romanian Leu', 'symbol': 'lei', 'flag': '🇷🇴'},
    'BGN': {'name': 'Bulgarian Lev', 'symbol': 'лв', 'flag': '🇧🇬'},
    'HRK': {'name': 'Croatian Kuna', 'symbol': 'kn', 'flag': '🇭🇷'},
    'RSD': {'name': 'Serbian Dinar', 'symbol': 'дин', 'flag': '🇷🇸'},
    'BAM': {'name': 'Bosnia-Herzegovina Mark', 'symbol': 'KM', 'flag': '🇧🇦'},
    'MKD': {'name': 'Macedonian Denar', 'symbol': 'ден', 'flag': '🇲🇰'},
    'ALL': {'name': 'Albanian Lek', 'symbol': 'L', 'flag': '🇦🇱'},
    'MNT': {'name': 'Mongolian Tugrik', 'symbol': '₮', 'flag': '🇲🇳'},
    'VND': {'name': 'Vietnamese Dong', 'symbol': '₫', 'flag': '🇻🇳'},
    'THB': {'name': 'Thai Baht', 'symbol': '฿', 'flag': '🇹🇭'},
    'MYR': {'name': 'Malaysian Ringgit', 'symbol': 'RM', 'flag': '🇲🇾'},
    'IDR': {'name': 'Indonesian Rupiah', 'symbol': 'Rp', 'flag': '🇮🇩'},
    'PHP': {'name': 'Philippine Peso', 'symbol': '₱', 'flag': '🇵🇭'},
    'MMK': {'name': 'Myanmar Kyat', 'symbol': 'K', 'flag': '🇲🇲'},
    'LAK': {'name': 'Laotian Kip', 'symbol': '₭', 'flag': '🇱🇦'},
    'KHR': {'name': 'Cambodian Riel', 'symbol': '៛', 'flag': '🇰🇭'},
    'BND': {'name': 'Brunei Dollar', 'symbol': 'B\$', 'flag': '🇧🇳'},
    'FJD': {'name': 'Fijian Dollar', 'symbol': 'FJ\$', 'flag': '🇫🇯'},
    'TOP': {'name': 'Tongan Paʻanga', 'symbol': 'T\$', 'flag': '🇹🇴'},
    'WST': {'name': 'Samoan Tala', 'symbol': 'WS\$', 'flag': '🇼🇸'},
    'VUV': {'name': 'Vanuatu Vatu', 'symbol': 'Vt', 'flag': '🇻🇺'},
    'SBD': {'name': 'Solomon Islands Dollar', 'symbol': 'SI\$', 'flag': '🇸🇧'},
    'PGK': {'name': 'Papua New Guinea Kina', 'symbol': 'K', 'flag': '🇵🇬'},
  };

  @computed
  String get currencySymbol => currencies[selectedCurrency]?['symbol'] ?? '\$';

  @computed
  String get currencyName => currencies[selectedCurrency]?['name'] ?? 'US Dollar';

  @computed
  String get currencyFlag => currencies[selectedCurrency]?['flag'] ?? '🇺🇸';

  final SecureStorageService _secureStorage = SecureStorageService();

  @action
  Future<void> initializeCurrency() async {
    try {
      isLoading = true;
      errorMessage = null;
      
      selectedCurrency = await _secureStorage.readString('selected_currency') ?? 'USD';
    } catch (e) {
      errorMessage = 'Failed to load currency preference: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> setCurrency(String currencyCode) async {
    try {
      errorMessage = null;
      
      // Immediately update the currency
      selectedCurrency = currencyCode;
      
      // Save to secure storage in background
      await _secureStorage.writeString('selected_currency', currencyCode);
    } catch (e) {
      errorMessage = 'Failed to save currency preference: $e';
    }
  }

  @action
  void clearError() {
    errorMessage = null;
  }
}
