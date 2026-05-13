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
      home: const HomeScreen(),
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

  String _formatVnd(int amount) {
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

  @override
  Widget build(BuildContext context) {
    final totalAssets = _accounts.fold<int>(
      0,
      (sum, account) => sum + account.balance,
    );
    const monthlyIncome = 28500000;
    const monthlyExpense = 12650000;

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
              totalAssetsText: _formatVnd(totalAssets),
              monthlyIncomeText: _formatVnd(monthlyIncome),
              monthlyExpenseText: _formatVnd(monthlyExpense),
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
                    balanceText: _formatVnd(account.balance),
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
                    '${item.isIncome ? '+' : '-'}${_formatVnd(item.amount)}',
                isIncome: item.isIncome,
              ),
            ),
          ],
        ),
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
