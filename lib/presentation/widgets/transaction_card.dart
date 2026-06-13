import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:financeflow_app/l10n/app_localizations.dart';
import '../../data/models/transaction_model.dart';

class TransactionCard extends StatelessWidget {
  final TransactionModel transaction;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TransactionCard({
    super.key,
    required this.transaction,
    required this.onEdit,
    required this.onDelete,
  });

  IconData _getCategoryIcon(String category, String type) {
    final cat = category.toLowerCase().trim();
    if (type == 'income') {
      if (cat.contains('salario') || cat.contains('sueldo') || cat.contains('salary') || cat.contains('pago') || cat.contains('nomina')) {
        return Icons.monetization_on_outlined;
      }
      if (cat.contains('inversion') || cat.contains('rendimiento') || cat.contains('ahorro') || cat.contains('dividendos')) {
        return Icons.trending_up;
      }
      if (cat.contains('regalo') || cat.contains('premio')) {
        return Icons.card_giftcard;
      }
      return Icons.arrow_downward;
    } else {
      if (cat.contains('comida') || cat.contains('restaurante') || cat.contains('alimento') || cat.contains('mercado') || cat.contains('cena')) {
        return Icons.fastfood_outlined;
      }
      if (cat.contains('transporte') || cat.contains('gasolina') || cat.contains('uber') || cat.contains('bus') || cat.contains('taxi')) {
        return Icons.directions_car_outlined;
      }
      if (cat.contains('servicio') || cat.contains('luz') || cat.contains('agua') || cat.contains('gas') || cat.contains('internet') || cat.contains('telefono')) {
        return Icons.power_outlined;
      }
      if (cat.contains('salud') || cat.contains('medico') || cat.contains('farmacia') || cat.contains('clinica')) {
        return Icons.medical_services_outlined;
      }
      if (cat.contains('entretenimiento') || cat.contains('cine') || cat.contains('diversion') || cat.contains('fiesta') || cat.contains('suscripcion')) {
        return Icons.local_play_outlined;
      }
      if (cat.contains('ropa') || cat.contains('compras') || cat.contains('shopping')) {
        return Icons.shopping_bag_outlined;
      }
      return Icons.arrow_upward;
    }
  }

  Color _getCategoryColor(String category, String type) {
    if (type == 'income') return Colors.greenAccent;
    final cat = category.toLowerCase().trim();
    if (cat.contains('comida')) return Colors.orangeAccent;
    if (cat.contains('transporte')) return Colors.blueAccent;
    if (cat.contains('servicio')) return Colors.purpleAccent;
    if (cat.contains('salud')) return Colors.tealAccent;
    if (cat.contains('entretenimiento')) return Colors.pinkAccent;
    return Colors.redAccent;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final currencyFormatter = NumberFormat.currency(
      locale: 'es_CO',
      symbol: '\$',
      decimalDigits: 0,
    );

    final dateFormatter = DateFormat('dd MMM yyyy, hh:mm a', 'es');
    final formattedDate = transaction.createdAt != null
        ? dateFormatter.format(transaction.createdAt!)
        : 'Sin fecha';

    final isIncome = transaction.isIncome;
    final color = isIncome
        ? (isDark ? Colors.greenAccent : const Color(0xFF16A34A))
        : (isDark ? Colors.redAccent : const Color(0xFFDC2626));
    final sign = isIncome ? '+' : '-';

    Color iconColor = _getCategoryColor(transaction.category, transaction.type);
    if (!isDark && transaction.type == 'expense') {
      iconColor = iconColor.withBlue(100).withRed(40);
    }

    final iconData = _getCategoryIcon(transaction.category, transaction.type);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.black.withValues(alpha: 0.05),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.1 : 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Slidable(
          key: ValueKey(transaction.id),
          endActionPane: ActionPane(
            motion: const ScrollMotion(),
            extentRatio: 0.5,
            children: [
              SlidableAction(
                onPressed: (context) => onEdit(),
                backgroundColor: const Color(0xFF3B82F6),
                foregroundColor: Colors.white,
                icon: Icons.edit_rounded,
                label: l10n.edit,       // ← antes: 'Editar'
              ),
              SlidableAction(
                onPressed: (context) => onDelete(),
                backgroundColor: const Color(0xFFEF4444),
                foregroundColor: Colors.white,
                icon: Icons.delete_outline_rounded,
                label: l10n.delete,     // ← antes: 'Eliminar'
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: isDark ? 0.12 : 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(iconData, color: iconColor, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        transaction.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: theme.textTheme.bodyLarge?.color,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.04),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              transaction.category,
                              style: TextStyle(
                                fontSize: 10,
                                color: theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              formattedDate,
                              style: TextStyle(
                                fontSize: 10,
                                color: theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.4),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '$sign${currencyFormatter.format(transaction.amount)}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
