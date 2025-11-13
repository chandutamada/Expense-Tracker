import 'package:flutter/material.dart';

/// Dialog for selecting currency
class CurrencySelectionDialog extends StatefulWidget {
  final String currentCurrency;
  final Function(String) onCurrencySelected;

  const CurrencySelectionDialog({
    super.key,
    required this.currentCurrency,
    required this.onCurrencySelected,
  });

  @override
  State<CurrencySelectionDialog> createState() => _CurrencySelectionDialogState();
}

class _CurrencySelectionDialogState extends State<CurrencySelectionDialog> {
  late String selectedCurrency;
  String searchQuery = '';

  // List of popular currencies
  static const List<Map<String, String>> currencies = [
    {'code': 'USD', 'name': 'US Dollar', 'symbol': '\$', 'flag': '🇺🇸'},
    {'code': 'EUR', 'name': 'Euro', 'symbol': '€', 'flag': '🇪🇺'},
    {'code': 'GBP', 'name': 'British Pound', 'symbol': '£', 'flag': '🇬🇧'},
    {'code': 'JPY', 'name': 'Japanese Yen', 'symbol': '¥', 'flag': '🇯🇵'},
    {'code': 'CAD', 'name': 'Canadian Dollar', 'symbol': 'C\$', 'flag': '🇨🇦'},
    {'code': 'AUD', 'name': 'Australian Dollar', 'symbol': 'A\$', 'flag': '🇦🇺'},
    {'code': 'CHF', 'name': 'Swiss Franc', 'symbol': 'CHF', 'flag': '🇨🇭'},
    {'code': 'CNY', 'name': 'Chinese Yuan', 'symbol': '¥', 'flag': '🇨🇳'},
    {'code': 'INR', 'name': 'Indian Rupee', 'symbol': '₹', 'flag': '🇮🇳'},
    {'code': 'BRL', 'name': 'Brazilian Real', 'symbol': 'R\$', 'flag': '🇧🇷'},
    {'code': 'RUB', 'name': 'Russian Ruble', 'symbol': '₽', 'flag': '🇷🇺'},
    {'code': 'KRW', 'name': 'South Korean Won', 'symbol': '₩', 'flag': '🇰🇷'},
    {'code': 'SGD', 'name': 'Singapore Dollar', 'symbol': 'S\$', 'flag': '🇸🇬'},
    {'code': 'HKD', 'name': 'Hong Kong Dollar', 'symbol': 'HK\$', 'flag': '🇭🇰'},
    {'code': 'NZD', 'name': 'New Zealand Dollar', 'symbol': 'NZ\$', 'flag': '🇳🇿'},
    {'code': 'MXN', 'name': 'Mexican Peso', 'symbol': '\$', 'flag': '🇲🇽'},
    {'code': 'ZAR', 'name': 'South African Rand', 'symbol': 'R', 'flag': '🇿🇦'},
    {'code': 'TRY', 'name': 'Turkish Lira', 'symbol': '₺', 'flag': '🇹🇷'},
    {'code': 'SEK', 'name': 'Swedish Krona', 'symbol': 'kr', 'flag': '🇸🇪'},
    {'code': 'NOK', 'name': 'Norwegian Krone', 'symbol': 'kr', 'flag': '🇳🇴'},
    {'code': 'DKK', 'name': 'Danish Krone', 'symbol': 'kr', 'flag': '🇩🇰'},
    {'code': 'PLN', 'name': 'Polish Zloty', 'symbol': 'zł', 'flag': '🇵🇱'},
    {'code': 'CZK', 'name': 'Czech Koruna', 'symbol': 'Kč', 'flag': '🇨🇿'},
    {'code': 'HUF', 'name': 'Hungarian Forint', 'symbol': 'Ft', 'flag': '🇭🇺'},
    {'code': 'ILS', 'name': 'Israeli Shekel', 'symbol': '₪', 'flag': '🇮🇱'},
    {'code': 'AED', 'name': 'UAE Dirham', 'symbol': 'د.إ', 'flag': '🇦🇪'},
    {'code': 'SAR', 'name': 'Saudi Riyal', 'symbol': 'ر.س', 'flag': '🇸🇦'},
    {'code': 'QAR', 'name': 'Qatari Riyal', 'symbol': 'ر.ق', 'flag': '🇶🇦'},
    {'code': 'KWD', 'name': 'Kuwaiti Dinar', 'symbol': 'د.ك', 'flag': '🇰🇼'},
    {'code': 'BHD', 'name': 'Bahraini Dinar', 'symbol': 'د.ب', 'flag': '🇧🇭'},
    {'code': 'OMR', 'name': 'Omani Rial', 'symbol': 'ر.ع.', 'flag': '🇴🇲'},
    {'code': 'JOD', 'name': 'Jordanian Dinar', 'symbol': 'د.ا', 'flag': '🇯🇴'},
    {'code': 'LBP', 'name': 'Lebanese Pound', 'symbol': 'ل.ل', 'flag': '🇱🇧'},
    {'code': 'EGP', 'name': 'Egyptian Pound', 'symbol': '£', 'flag': '🇪🇬'},
    {'code': 'MAD', 'name': 'Moroccan Dirham', 'symbol': 'د.م.', 'flag': '🇲🇦'},
    {'code': 'TND', 'name': 'Tunisian Dinar', 'symbol': 'د.ت', 'flag': '🇹🇳'},
    {'code': 'DZD', 'name': 'Algerian Dinar', 'symbol': 'د.ج', 'flag': '🇩🇿'},
    {'code': 'LYD', 'name': 'Libyan Dinar', 'symbol': 'ل.د', 'flag': '🇱🇾'},
    {'code': 'SDG', 'name': 'Sudanese Pound', 'symbol': 'ج.س.', 'flag': '🇸🇩'},
    {'code': 'ETB', 'name': 'Ethiopian Birr', 'symbol': 'Br', 'flag': '🇪🇹'},
    {'code': 'KES', 'name': 'Kenyan Shilling', 'symbol': 'KSh', 'flag': '🇰🇪'},
    {'code': 'UGX', 'name': 'Ugandan Shilling', 'symbol': 'USh', 'flag': '🇺🇬'},
    {'code': 'TZS', 'name': 'Tanzanian Shilling', 'symbol': 'TSh', 'flag': '🇹🇿'},
    {'code': 'ZMW', 'name': 'Zambian Kwacha', 'symbol': 'ZK', 'flag': '🇿🇲'},
    {'code': 'BWP', 'name': 'Botswana Pula', 'symbol': 'P', 'flag': '🇧🇼'},
    {'code': 'NAD', 'name': 'Namibian Dollar', 'symbol': 'N\$', 'flag': '🇳🇦'},
    {'code': 'SZL', 'name': 'Swazi Lilangeni', 'symbol': 'L', 'flag': '🇸🇿'},
    {'code': 'LSL', 'name': 'Lesotho Loti', 'symbol': 'L', 'flag': '🇱🇸'},
    {'code': 'MUR', 'name': 'Mauritian Rupee', 'symbol': '₨', 'flag': '🇲🇺'},
    {'code': 'SCR', 'name': 'Seychellois Rupee', 'symbol': '₨', 'flag': '🇸🇨'},
    {'code': 'MVR', 'name': 'Maldivian Rufiyaa', 'symbol': 'Rf', 'flag': '🇲🇻'},
    {'code': 'LKR', 'name': 'Sri Lankan Rupee', 'symbol': '₨', 'flag': '🇱🇰'},
    {'code': 'NPR', 'name': 'Nepalese Rupee', 'symbol': '₨', 'flag': '🇳🇵'},
    {'code': 'BDT', 'name': 'Bangladeshi Taka', 'symbol': '৳', 'flag': '🇧🇩'},
    {'code': 'PKR', 'name': 'Pakistani Rupee', 'symbol': '₨', 'flag': '🇵🇰'},
    {'code': 'AFN', 'name': 'Afghan Afghani', 'symbol': '؋', 'flag': '🇦🇫'},
    {'code': 'UZS', 'name': 'Uzbekistani Som', 'symbol': 'лв', 'flag': '🇺🇿'},
    {'code': 'KZT', 'name': 'Kazakhstani Tenge', 'symbol': '₸', 'flag': '🇰🇿'},
    {'code': 'KGS', 'name': 'Kyrgyzstani Som', 'symbol': 'лв', 'flag': '🇰🇬'},
    {'code': 'TJS', 'name': 'Tajikistani Somoni', 'symbol': 'SM', 'flag': '🇹🇯'},
    {'code': 'TMT', 'name': 'Turkmenistani Manat', 'symbol': 'T', 'flag': '🇹🇲'},
    {'code': 'AMD', 'name': 'Armenian Dram', 'symbol': '֏', 'flag': '🇦🇲'},
    {'code': 'AZN', 'name': 'Azerbaijani Manat', 'symbol': '₼', 'flag': '🇦🇿'},
    {'code': 'GEL', 'name': 'Georgian Lari', 'symbol': '₾', 'flag': '🇬🇪'},
    {'code': 'MDL', 'name': 'Moldovan Leu', 'symbol': 'L', 'flag': '🇲🇩'},
    {'code': 'UAH', 'name': 'Ukrainian Hryvnia', 'symbol': '₴', 'flag': '🇺🇦'},
    {'code': 'BYN', 'name': 'Belarusian Ruble', 'symbol': 'Br', 'flag': '🇧🇾'},
    {'code': 'RON', 'name': 'Romanian Leu', 'symbol': 'lei', 'flag': '🇷🇴'},
    {'code': 'BGN', 'name': 'Bulgarian Lev', 'symbol': 'лв', 'flag': '🇧🇬'},
    {'code': 'HRK', 'name': 'Croatian Kuna', 'symbol': 'kn', 'flag': '🇭🇷'},
    {'code': 'RSD', 'name': 'Serbian Dinar', 'symbol': 'дин', 'flag': '🇷🇸'},
    {'code': 'BAM', 'name': 'Bosnia-Herzegovina Mark', 'symbol': 'KM', 'flag': '🇧🇦'},
    {'code': 'MKD', 'name': 'Macedonian Denar', 'symbol': 'ден', 'flag': '🇲🇰'},
    {'code': 'ALL', 'name': 'Albanian Lek', 'symbol': 'L', 'flag': '🇦🇱'},
    {'code': 'MNT', 'name': 'Mongolian Tugrik', 'symbol': '₮', 'flag': '🇲🇳'},
    {'code': 'VND', 'name': 'Vietnamese Dong', 'symbol': '₫', 'flag': '🇻🇳'},
    {'code': 'THB', 'name': 'Thai Baht', 'symbol': '฿', 'flag': '🇹🇭'},
    {'code': 'MYR', 'name': 'Malaysian Ringgit', 'symbol': 'RM', 'flag': '🇲🇾'},
    {'code': 'IDR', 'name': 'Indonesian Rupiah', 'symbol': 'Rp', 'flag': '🇮🇩'},
    {'code': 'PHP', 'name': 'Philippine Peso', 'symbol': '₱', 'flag': '🇵🇭'},
    {'code': 'MMK', 'name': 'Myanmar Kyat', 'symbol': 'K', 'flag': '🇲🇲'},
    {'code': 'LAK', 'name': 'Laotian Kip', 'symbol': '₭', 'flag': '🇱🇦'},
    {'code': 'KHR', 'name': 'Cambodian Riel', 'symbol': '៛', 'flag': '🇰🇭'},
    {'code': 'BND', 'name': 'Brunei Dollar', 'symbol': 'B\$', 'flag': '🇧🇳'},
    {'code': 'FJD', 'name': 'Fijian Dollar', 'symbol': 'FJ\$', 'flag': '🇫🇯'},
    {'code': 'TOP', 'name': 'Tongan Paʻanga', 'symbol': 'T\$', 'flag': '🇹🇴'},
    {'code': 'WST', 'name': 'Samoan Tala', 'symbol': 'WS\$', 'flag': '🇼🇸'},
    {'code': 'VUV', 'name': 'Vanuatu Vatu', 'symbol': 'Vt', 'flag': '🇻🇺'},
    {'code': 'SBD', 'name': 'Solomon Islands Dollar', 'symbol': 'SI\$', 'flag': '🇸🇧'},
    {'code': 'PGK', 'name': 'Papua New Guinea Kina', 'symbol': 'K', 'flag': '🇵🇬'},
    {'code': 'NZD', 'name': 'New Zealand Dollar', 'symbol': 'NZ\$', 'flag': '🇳🇿'},
  ];

  @override
  void initState() {
    super.initState();
    selectedCurrency = widget.currentCurrency;
  }

  List<Map<String, String>> get filteredCurrencies {
    if (searchQuery.isEmpty) {
      return currencies;
    }
    return currencies.where((currency) {
      return currency['name']!.toLowerCase().contains(searchQuery.toLowerCase()) ||
             currency['code']!.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.7,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header
            Row(
              children: [
                Text(
                  'Select Currency',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Search field
            TextField(
              decoration: InputDecoration(
                hintText: 'Search currencies...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
            const SizedBox(height: 16),
            
            // Currency list
            Expanded(
              child: ListView.builder(
                itemCount: filteredCurrencies.length,
                itemBuilder: (context, index) {
                  final currency = filteredCurrencies[index];
                  final isSelected = selectedCurrency == currency['code'];
                  
                  return ListTile(
                    leading: Text(
                      currency['flag']!,
                      style: const TextStyle(fontSize: 24),
                    ),
                    title: Text(
                      currency['name']!,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                    subtitle: Text(
                      currency['code']!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          currency['symbol']!,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (isSelected)
                          Icon(
                            Icons.check_circle,
                            color: theme.colorScheme.primary,
                            size: 20,
                          ),
                      ],
                    ),
                    onTap: () {
                      setState(() {
                        selectedCurrency = currency['code']!;
                      });
                    },
                  );
                },
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onCurrencySelected(selectedCurrency);
                      Navigator.of(context).pop();
                    },
                    child: const Text('Select'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
