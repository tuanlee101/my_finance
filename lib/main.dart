import 'package:flutter/material.dart';

void main() {
  runApp(const MyFinanceApp());
}

class AppColors {
  static const Color primaryBlue = Color(0xFF4A90E2);
  static const Color incomeGreen = Color(0xFF27AE60);
  static const Color expenseRed = Color(0xFFE74C3C);
  static const Color warningOrange = Color(0xFFF5A623);
  static const Color background = Color(0xFFF5F7FB);
  static const Color card = Colors.white;
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
}

class MyFinanceApp extends StatelessWidget {
  const MyFinanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tài chính cá nhân',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryBlue,
          primary: AppColors.primaryBlue,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const MainTabScreen(),
    );
  }
}

class MainTabScreen extends StatefulWidget {
  const MainTabScreen({super.key});

  @override
  State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  int _currentIndex = 0;

  final _pages = const [
    HomeScreen(),
    TransactionsScreen(),
    BillsLoansScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Trang chủ',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Giao dịch',
          ),
          NavigationDestination(
            icon: Icon(Icons.request_page_outlined),
            label: 'Hoá đơn',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'Cài đặt',
          ),
        ],
      ),
    );
  }
}

class AccountItem {
  final String name;
  final String numberMasked;
  final int balance;

  const AccountItem({
    required this.name,
    required this.numberMasked,
    required this.balance,
  });
}

class TransactionItem {
  final String title;
  final String category;
  final String time;
  final int amount;
  final bool isIncome;

  const TransactionItem({
    required this.title,
    required this.category,
    required this.time,
    required this.amount,
    required this.isIncome,
  });
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<AccountItem> _accounts = [
    AccountItem(
      name: 'Ví tiền mặt',
      numberMasked: '•••• 1024',
      balance: 12500000,
    ),
    AccountItem(
      name: 'Techcombank',
      numberMasked: '•••• 7788',
      balance: 38500000,
    ),
    AccountItem(name: 'Momo', numberMasked: '•••• 9900', balance: 4200000),
  ];

  static const List<double> _weeklyTrend = [2.4, 3.1, 2.0, 3.6, 3.0, 4.2, 3.8];

  static const List<TransactionItem> _recentTransactions = [
    TransactionItem(
      title: 'Lương tháng 05',
      category: 'Thu nhập',
      time: '08:30',
      amount: 22000000,
      isIncome: true,
    ),
    TransactionItem(
      title: 'Ăn trưa',
      category: 'Ăn uống',
      time: '12:15',
      amount: 85000,
      isIncome: false,
    ),
    TransactionItem(
      title: 'Đổ xăng',
      category: 'Di chuyển',
      time: '18:40',
      amount: 120000,
      isIncome: false,
    ),
    TransactionItem(
      title: 'Freelance UI',
      category: 'Dự án phụ',
      time: '21:10',
      amount: 3500000,
      isIncome: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final totalAssets = _accounts.fold<int>(
      0,
      (sum, account) => sum + account.balance,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Trang chủ',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            _SummaryCard(
              totalAssetsText: formatVnd(totalAssets),
              monthlyIncomeText: formatVnd(28500000),
              monthlyExpenseText: formatVnd(12650000),
            ),
            const SizedBox(height: 16),
            const _SectionTitle(title: 'Tài khoản'),
            const SizedBox(height: 10),
            SizedBox(
              height: 156,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _accounts.length,
                separatorBuilder: (_, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final account = _accounts[index];
                  return _AccountCard(
                    name: account.name,
                    numberMasked: account.numberMasked,
                    balanceText: formatVnd(account.balance),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            const _SectionTitle(title: 'Xu hướng 7 ngày'),
            const SizedBox(height: 12),
            _TrendCard(values: _weeklyTrend),
            const SizedBox(height: 18),
            const _SectionTitle(title: 'Giao dịch gần đây'),
            const SizedBox(height: 10),
            ..._recentTransactions.map(
              (item) => _TransactionTile(
                title: item.title,
                category: item.category,
                time: item.time,
                amountText:
                    '${item.isIncome ? '+' : '-'}${formatVnd(item.amount)}',
                isIncome: item.isIncome,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  static const _items = [
    TransactionItem(
      title: 'Siêu thị Co.opmart',
      category: 'Mua sắm',
      time: '09:40',
      amount: 420000,
      isIncome: false,
    ),
    TransactionItem(
      title: 'Nhận hoàn tiền',
      category: 'Ưu đãi',
      time: '11:12',
      amount: 75000,
      isIncome: true,
    ),
    TransactionItem(
      title: 'Tiền điện',
      category: 'Hoá đơn',
      time: '14:20',
      amount: 680000,
      isIncome: false,
    ),
    TransactionItem(
      title: 'Cafe',
      category: 'Ăn uống',
      time: '16:45',
      amount: 55000,
      isIncome: false,
    ),
    TransactionItem(
      title: 'Trợ cấp dự án',
      category: 'Thu nhập',
      time: '20:10',
      amount: 2000000,
      isIncome: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Giao dịch',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Tìm giao dịch...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: AppColors.card,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              Chip(label: Text('Hôm nay')),
              Chip(label: Text('7 ngày')),
              Chip(label: Text('Tháng này')),
              Chip(label: Text('Tất cả')),
            ],
          ),
          const SizedBox(height: 16),
          const _DateHeader(date: 'Hôm nay'),
          ..._items.map(
            (item) => _TransactionTile(
              title: item.title,
              category: item.category,
              time: item.time,
              amountText:
                  '${item.isIncome ? '+' : '-'}${formatVnd(item.amount)}',
              isIncome: item.isIncome,
            ),
          ),
        ],
      ),
    );
  }
}

class BillsLoansScreen extends StatelessWidget {
  const BillsLoansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hoá đơn & Khoản vay',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: const [
          _BillLoanCard(
            title: 'Tiền nhà',
            subtitle: 'Đến hạn: 25/05/2026',
            amount: '8.000.000 ₫',
            badge: 'Sắp đến hạn',
            badgeColor: AppColors.warningOrange,
            progress: 0.78,
          ),
          _BillLoanCard(
            title: 'Vay mua xe',
            subtitle: 'Kỳ 6/24',
            amount: '2.500.000 ₫',
            badge: 'Đang trả',
            badgeColor: AppColors.primaryBlue,
            progress: 0.25,
          ),
          _BillLoanCard(
            title: 'Thẻ tín dụng',
            subtitle: 'Đến hạn: 18/05/2026',
            amount: '4.200.000 ₫',
            badge: 'Quá hạn',
            badgeColor: AppColors.expenseRed,
            progress: 1,
          ),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  bool _notification = true;
  bool _biometric = false;
  String _currency = 'VND (₫)';
  final List<_ManualAssetItem> _manualAssets = [];

  void _showAddAssetDialog() {
    final nameController = TextEditingController();
    final valueController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nhập thủ công tài sản'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Tên tài sản',
                  hintText: 'Ví dụ: Vàng, Tiết kiệm, Xe máy...',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: valueController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Giá trị (VND)',
                  hintText: 'Ví dụ: 5000000',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Huỷ'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                final amount = int.tryParse(valueController.text.trim());

                if (name.isEmpty || amount == null || amount <= 0) {
                  return;
                }

                setState(() {
                  _manualAssets.add(
                    _ManualAssetItem(name: name, amount: amount),
                  );
                });

                Navigator.pop(context);
              },
              child: const Text('Lưu'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cài đặt',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.primaryBlue,
                  child: Text(
                    'TL',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tuấn Lê',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'tuanlee101@gmail.com',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Tài sản nhập thủ công',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _showAddAssetDialog,
                      icon: const Icon(Icons.add),
                      label: const Text('Thêm'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (_manualAssets.isEmpty)
                  const Text(
                    'Chưa có tài sản nào. Nhấn "Thêm" để bắt đầu.',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  )
                else
                  ..._manualAssets.asMap().entries.map((entry) {
                    final index = entry.key;
                    final asset = entry.value;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              asset.name,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(
                            formatVnd(asset.amount),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryBlue,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                _manualAssets.removeAt(index);
                              });
                            },
                            icon: const Icon(
                              Icons.delete_outline,
                              color: AppColors.expenseRed,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _SettingTileSwitch(
            title: 'Chế độ tối',
            value: _darkMode,
            onChanged: (v) => setState(() => _darkMode = v),
          ),
          _SettingTile(
            title: 'Đơn vị tiền tệ',
            trailing: _currency,
            onTap: () {
              setState(() {
                _currency = _currency == 'VND (₫)' ? 'USD (\$)' : 'VND (₫)';
              });
            },
          ),
          _SettingTileSwitch(
            title: 'Thông báo',
            value: _notification,
            onChanged: (v) => setState(() => _notification = v),
          ),
          _SettingTileSwitch(
            title: 'Bảo mật sinh trắc học',
            value: _biometric,
            onChanged: (v) => setState(() => _biometric = v),
          ),
          _SettingTile(
            title: 'Sao lưu dữ liệu',
            trailing: 'Thủ công',
            onTap: () {},
          ),
          _SettingTile(title: 'Xuất dữ liệu', trailing: 'CSV', onTap: () {}),
        ],
      ),
    );
  }
}

String formatVnd(int amount) {
  final value = amount.abs().toString();
  final buffer = StringBuffer();

  for (var i = 0; i < value.length; i++) {
    final reversedIndex = value.length - i;
    buffer.write(value[i]);
    if (reversedIndex > 1 && reversedIndex % 3 == 1) {
      buffer.write('.');
    }
  }

  return '${amount < 0 ? '-' : ''}${buffer.toString()} ₫';
}

class _ManualAssetItem {
  final String name;
  final int amount;

  const _ManualAssetItem({required this.name, required this.amount});
}

class _DateHeader extends StatelessWidget {
  final String date;

  const _DateHeader({required this.date});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        date,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}

class _BillLoanCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final String badge;
  final Color badgeColor;
  final double progress;

  const _BillLoanCard({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.badge,
    required this.badgeColor,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  badge,
                  style: TextStyle(
                    fontSize: 11,
                    color: badgeColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            amount,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              minHeight: 8,
              value: progress,
              backgroundColor: AppColors.background,
              color: badgeColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final String title;
  final String trailing;
  final VoidCallback onTap;

  const _SettingTile({
    required this.title,
    required this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: onTap,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: Text(
          trailing,
          style: const TextStyle(color: AppColors.textSecondary),
        ),
      ),
    );
  }
}

class _SettingTileSwitch extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingTileSwitch({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String totalAssetsText;
  final String monthlyIncomeText;
  final String monthlyExpenseText;

  const _SummaryCard({
    required this.totalAssetsText,
    required this.monthlyIncomeText,
    required this.monthlyExpenseText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primaryBlue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tổng tài sản',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 6),
          Text(
            totalAssetsText,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _InfoPill(
                  label: 'Thu tháng này',
                  value: monthlyIncomeText,
                  color: AppColors.incomeGreen,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InfoPill(
                  label: 'Chi tháng này',
                  value: monthlyExpenseText,
                  color: AppColors.expenseRed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _InfoPill({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.circle, color: color, size: 8),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AccountCard extends StatelessWidget {
  final String name;
  final String numberMasked;
  final String balanceText;

  const _AccountCard({
    required this.name,
    required this.numberMasked,
    required this.balanceText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            numberMasked,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
          const Spacer(),
          const Text(
            'Số dư',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: 2),
          Text(
            balanceText,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _TrendCard extends StatelessWidget {
  final List<double> values;

  const _TrendCard({required this.values});

  @override
  Widget build(BuildContext context) {
    final maxValue = values.reduce((a, b) => a > b ? a : b);

    return Container(
      height: 170,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(values.length, (index) {
          final barHeight = (values[index] / maxValue) * 100;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: barHeight,
                    decoration: BoxDecoration(
                      color: index == values.length - 1
                          ? AppColors.incomeGreen
                          : AppColors.primaryBlue.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'T${index + 2}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final String title;
  final String category;
  final String time;
  final String amountText;
  final bool isIncome;

  const _TransactionTile({
    required this.title,
    required this.category,
    required this.time,
    required this.amountText,
    required this.isIncome,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: (isIncome ? AppColors.incomeGreen : AppColors.expenseRed)
                  .withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isIncome ? Icons.south_west_rounded : Icons.north_east_rounded,
              color: isIncome ? AppColors.incomeGreen : AppColors.expenseRed,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$category • $time',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            amountText,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: isIncome ? AppColors.incomeGreen : AppColors.expenseRed,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    );
  }
}
