import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:financeflow_app/l10n/app_localizations.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_styles.dart';
import '../../data/models/transaction_model.dart';
import '../../data/providers/auth_provider.dart';
import '../../data/providers/theme_provider.dart';
import '../../data/providers/transaction_provider.dart';
import '../widgets/app_drawer.dart';

class StatisticsPage extends StatefulWidget {
  const StatisticsPage({super.key});

  @override
  State<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends State<StatisticsPage> {
  DateTime _calendarMonth = DateTime.now();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TransactionProvider>(context, listen: false).loadTransactions();
    });
  }

  int _daysInMonth(DateTime date) {
    var firstDayNextMonth = DateTime(date.year, date.month + 1, 1);
    var lastDayThisMonth = firstDayNextMonth.subtract(const Duration(days: 1));
    return lastDayThisMonth.day;
  }

  int _firstWeekdayOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1).weekday;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authProvider = Provider.of<AuthProvider>(context);
    final txProvider = Provider.of<TransactionProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    final user = authProvider.currentUser;
    final userId = user?.id ?? '';

    final totalIncome = txProvider.getTotalIncome(userId);
    final totalExpense = txProvider.getTotalExpense(userId);
    final totalBalance = txProvider.getTotalBalance(userId);
    final categoryExpenses = txProvider.getCategoryExpenses(userId);

    final currencyFormatter = NumberFormat.currency(
      locale: 'es_CO',
      symbol: '\$',
      decimalDigits: 0,
    );

    final colors = [
      Colors.orangeAccent,
      Colors.blueAccent,
      Colors.purpleAccent,
      Colors.tealAccent,
      Colors.pinkAccent,
      Colors.yellowAccent,
      Colors.cyanAccent,
    ];

    return Scaffold(
      backgroundColor: AppColors.getScaffoldBg(isDark),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          l10n.statistics,
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.getTextPrimary(isDark)),
        ),
        iconTheme: IconThemeData(color: AppColors.getTextPrimary(isDark)),
      ),
      drawer: const AppDrawer(currentRoute: AppRouter.statistics),
      body: txProvider.isLoading && txProvider.allTransactions.isEmpty
          ? Center(child: CircularProgressIndicator(color: AppColors.getPrimary(isDark)))
          : SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Summary cards
                  Row(
                    children: [
                      Expanded(
                        child: _buildSummaryCard(
                          title: l10n.totalIncome,
                          value: currencyFormatter.format(totalIncome),
                          color: Colors.greenAccent,
                          icon: Icons.arrow_downward_rounded,
                          isDark: isDark,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildSummaryCard(
                          title: l10n.totalExpense,
                          value: currencyFormatter.format(totalExpense),
                          color: Colors.redAccent,
                          icon: Icons.arrow_upward_rounded,
                          isDark: isDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildSummaryCard(
                    title: l10n.currentBalance,
                    value: (totalBalance < 0 ? '-' : '') + currencyFormatter.format(totalBalance.abs()),
                    color: totalBalance >= 0 ? (isDark ? Colors.white : Colors.black87) : Colors.redAccent,
                    icon: Icons.account_balance_wallet_outlined,
                    isDark: isDark,
                  ),
                  const SizedBox(height: 32),

                  // Calendar Section
                  Text(
                    l10n.calendarMovements,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.getTextPrimary(isDark),
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildCalendarSection(context, userId, txProvider, currencyFormatter, isDark),
                  const SizedBox(height: 32),

                  // Bar Chart
                  Text(
                    l10n.flowComparison,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.getTextPrimary(isDark),
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 220,
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                    decoration: AppStyles.getCardDecoration(isDark),
                    child: BarChart(
                      _getBarChartData(totalIncome, totalExpense, isDark, l10n),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Pie Chart
                  Text(
                    l10n.expenseByCategory,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.getTextPrimary(isDark),
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: AppStyles.getCardDecoration(isDark),
                    child: categoryExpenses.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 24.0),
                              child: Text(
                                l10n.noTransactionsDesc,
                                style: const TextStyle(color: Colors.white38),
                              ),
                            ),
                          )
                        : Column(
                            children: [
                              SizedBox(
                                height: 160,
                                child: PieChart(
                                  PieChartData(
                                    sectionsSpace: 3,
                                    centerSpaceRadius: 40,
                                    sections: _getPieSections(categoryExpenses, colors),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              Wrap(
                                spacing: 14,
                                runSpacing: 10,
                                alignment: WrapAlignment.center,
                                children: _buildLegendList(categoryExpenses, colors, isDark),
                              ),
                            ],
                          ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppStyles.getCardDecoration(isDark, radius: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.getTextSecondary(isDark),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCalendarSection(BuildContext context, String userId, TransactionProvider txProvider, NumberFormat formatter, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final transactions = txProvider.allTransactions.where((t) => t.userId == null || t.userId == userId).toList();

    final year = _calendarMonth.year;
    final month = _calendarMonth.month;
    final monthName = DateFormat('MMMM yyyy', 'es').format(_calendarMonth);

    final totalDays = _daysInMonth(_calendarMonth);
    final firstWeekday = _firstWeekdayOfMonth(_calendarMonth);
    final paddingSlots = firstWeekday - 1;

    final gridItems = <int?>[];
    for (int i = 0; i < paddingSlots; i++) {
      gridItems.add(null);
    }
    for (int i = 1; i <= totalDays; i++) {
      gridItems.add(i);
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: AppStyles.getCardDecoration(isDark),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(Icons.chevron_left_rounded, color: AppColors.getTextPrimary(isDark)),
                onPressed: () {
                  setState(() {
                    _calendarMonth = DateTime(_calendarMonth.year, _calendarMonth.month - 1, 1);
                  });
                },
              ),
              Text(
                monthName.toUpperCase(),
                style: TextStyle(
                  color: AppColors.getTextPrimary(isDark),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  letterSpacing: 0.5,
                ),
              ),
              IconButton(
                icon: Icon(Icons.chevron_right_rounded, color: AppColors.getTextPrimary(isDark)),
                onPressed: () {
                  setState(() {
                    _calendarMonth = DateTime(_calendarMonth.year, _calendarMonth.month + 1, 1);
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _WeekdayHeader(day: 'L', isDark: isDark),
              _WeekdayHeader(day: 'M', isDark: isDark),
              _WeekdayHeader(day: 'M', isDark: isDark),
              _WeekdayHeader(day: 'J', isDark: isDark),
              _WeekdayHeader(day: 'V', isDark: isDark),
              _WeekdayHeader(day: 'S', isDark: isDark),
              _WeekdayHeader(day: 'D', isDark: isDark),
            ],
          ),
          const SizedBox(height: 8),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: gridItems.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
            ),
            itemBuilder: (context, index) {
              final dayNum = gridItems[index];
              if (dayNum == null) return const SizedBox.shrink();

              final cellDate = DateTime(year, month, dayNum);

              final dayTxs = transactions.where((t) {
                if (t.createdAt == null) return false;
                return t.createdAt!.year == cellDate.year &&
                    t.createdAt!.month == cellDate.month &&
                    t.createdAt!.day == cellDate.day;
              }).toList();

              final dayIncome = dayTxs.where((t) => t.isIncome).fold(0.0, (sum, t) => sum + t.amount);
              final dayExpense = dayTxs.where((t) => t.isExpense).fold(0.0, (sum, t) => sum + t.amount);
              final hasActivity = dayTxs.isNotEmpty;
              final netResult = dayIncome - dayExpense;

              Color? cellBg;
              Border? cellBorder;
              if (hasActivity) {
                if (netResult > 0) {
                  cellBg = Colors.greenAccent.withValues(alpha: 0.12);
                  cellBorder = Border.all(color: Colors.greenAccent.withValues(alpha: 0.4), width: 1);
                } else if (netResult < 0) {
                  cellBg = Colors.redAccent.withValues(alpha: 0.12);
                  cellBorder = Border.all(color: Colors.redAccent.withValues(alpha: 0.4), width: 1);
                } else {
                  cellBg = AppColors.getPrimary(isDark).withValues(alpha: 0.12);
                  cellBorder = Border.all(color: AppColors.getSecondary(isDark).withValues(alpha: 0.4), width: 1);
                }
              }

              final today = DateTime.now();
              final isToday = cellDate.year == today.year &&
                  cellDate.month == today.month &&
                  cellDate.day == today.day;
              if (isToday) {
                cellBorder = Border.all(color: AppColors.getPrimary(isDark), width: 1.8);
              }

              return GestureDetector(
                onTap: () {
                  if (hasActivity) {
                    _showDayTransactionsSheet(context, cellDate, dayTxs, formatter, isDark, l10n);
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: cellBg ?? (isDark
                        ? const Color(0xFF0F172A).withValues(alpha: 0.4)
                        : Colors.black.withValues(alpha: 0.02)),
                    borderRadius: BorderRadius.circular(10),
                    border: cellBorder,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        dayNum.toString(),
                        style: TextStyle(
                          color: isToday
                              ? AppColors.getSecondary(isDark)
                              : hasActivity
                                  ? AppColors.getTextPrimary(isDark)
                                  : AppColors.getTextSecondary(isDark),
                          fontWeight: isToday || hasActivity ? FontWeight.bold : FontWeight.normal,
                          fontSize: 13,
                        ),
                      ),
                      if (hasActivity) ...[
                        const SizedBox(height: 2),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (dayIncome > 0)
                              Container(
                                width: 4,
                                height: 4,
                                decoration: const BoxDecoration(color: Colors.greenAccent, shape: BoxShape.circle),
                              ),
                            if (dayIncome > 0 && dayExpense > 0) const SizedBox(width: 2),
                            if (dayExpense > 0)
                              Container(
                                width: 4,
                                height: 4,
                                decoration: const BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle),
                              ),
                          ],
                        )
                      ]
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _showDayTransactionsSheet(
    BuildContext context,
    DateTime date,
    List<TransactionModel> txs,
    NumberFormat formatter,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final dateStr = DateFormat('dd MMMM yyyy', 'es').format(date);

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.getCardBg(isDark),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.dayMovements(dateStr),
                    style: TextStyle(
                      color: AppColors.getTextPrimary(isDark),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(Icons.calendar_month_rounded, color: AppColors.getSecondary(isDark), size: 20),
                ],
              ),
              const SizedBox(height: 16),
              Divider(color: isDark ? Colors.white10 : Colors.black12),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: txs.length,
                  itemBuilder: (context, index) {
                    final tx = txs[index];
                    final isIncome = tx.isIncome;
                    final color = isIncome ? Colors.greenAccent : Colors.redAccent;
                    final sign = isIncome ? '+' : '-';

                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isIncome ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
                          color: color,
                          size: 16,
                        ),
                      ),
                      title: Text(
                        tx.title,
                        style: TextStyle(
                          color: AppColors.getTextPrimary(isDark),
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      subtitle: Text(
                        tx.category,
                        style: TextStyle(color: AppColors.getTextSecondary(isDark), fontSize: 12),
                      ),
                      trailing: Text(
                        '$sign${formatter.format(tx.amount)}',
                        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  BarChartData _getBarChartData(double totalIncome, double totalExpense, bool isDark, AppLocalizations l10n) {
    final maxVal = (totalIncome > totalExpense ? totalIncome : totalExpense) * 1.15;
    final yLimit = maxVal > 0 ? maxVal : 1000.0;

    return BarChartData(
      alignment: BarChartAlignment.spaceEvenly,
      maxY: yLimit,
      gridData: const FlGridData(show: false),
      titlesData: FlTitlesData(
        show: true,
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (double value, TitleMeta meta) {
              final style = TextStyle(
                color: AppColors.getTextSecondary(isDark),
                fontWeight: FontWeight.bold,
                fontSize: 13,
              );
              Widget text;
              switch (value.toInt()) {
                case 0:
                  text = Text(l10n.totalIncome, style: style);
                  break;
                case 1:
                  text = Text(l10n.totalExpense, style: style);
                  break;
                default:
                  text = const Text('');
                  break;
              }
              return Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: text,
              );
            },
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 45,
            getTitlesWidget: (double value, TitleMeta meta) {
              String text = '';
              if (value >= 1000000) {
                text = '${(value / 1000000).toStringAsFixed(1)}M';
              } else if (value >= 1000) {
                text = '${(value / 1000).toStringAsFixed(0)}K';
              } else {
                text = value.toStringAsFixed(0);
              }
              return Text(
                text,
                style: TextStyle(
                  color: AppColors.getTextSecondary(isDark).withValues(alpha: 0.5),
                  fontSize: 10,
                ),
              );
            },
          ),
        ),
      ),
      borderData: FlBorderData(show: false),
      barGroups: [
        BarChartGroupData(
          x: 0,
          barRods: [
            BarChartRodData(
              toY: totalIncome,
              color: Colors.greenAccent,
              width: 32,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
          ],
        ),
        BarChartGroupData(
          x: 1,
          barRods: [
            BarChartRodData(
              toY: totalExpense,
              color: Colors.redAccent,
              width: 32,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
          ],
        ),
      ],
    );
  }

  List<PieChartSectionData> _getPieSections(Map<String, double> categoryExpenses, List<Color> colors) {
    final List<PieChartSectionData> sections = [];
    int index = 0;
    final totalExpenses = categoryExpenses.values.fold(0.0, (sum, val) => sum + val);

    categoryExpenses.forEach((category, value) {
      final color = colors[index % colors.length];
      final percentage = totalExpenses > 0 ? (value / totalExpenses) * 100 : 0.0;

      sections.add(
        PieChartSectionData(
          color: color,
          value: value,
          title: '${percentage.toStringAsFixed(0)}%',
          radius: 46,
          titleStyle: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );
      index++;
    });

    return sections;
  }

  List<Widget> _buildLegendList(Map<String, double> categoryExpenses, List<Color> colors, bool isDark) {
    final List<Widget> legendItems = [];
    int index = 0;

    categoryExpenses.forEach((category, value) {
      final color = colors[index % colors.length];
      legendItems.add(
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Text(
              category,
              style: TextStyle(color: AppColors.getTextSecondary(isDark), fontSize: 12),
            ),
          ],
        ),
      );
      index++;
    });

    return legendItems;
  }
}

class _WeekdayHeader extends StatelessWidget {
  final String day;
  final bool isDark;
  const _WeekdayHeader({required this.day, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      child: Text(
        day,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColors.getTextSecondary(isDark).withValues(alpha: 0.5),
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}
