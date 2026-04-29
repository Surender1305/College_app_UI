import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/main_layout.dart';

class StudentFeesPage extends StatelessWidget {
  const StudentFeesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 4, // Finance index
      role: 'student',
      title: 'PJP II College',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 32),
            LayoutBuilder(builder: (context, constraints) {
              if (constraints.maxWidth > 900) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _buildPrimaryContent(context)),
                    const SizedBox(width: 48),
                    Expanded(flex: 1, child: _buildSidebar(context)),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildPrimaryContent(context),
                    const SizedBox(height: 32),
                    _buildSidebar(context),
                  ],
                );
              }
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(width: 4, height: 48, decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.secondary, AppColors.secondaryFixed]), borderRadius: BorderRadius.circular(10))),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Finance & Fees', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 36, color: AppColors.primary)),
            const Text('Manage your tuition payments and view transaction history.', style: TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant)),
          ],
        ),
      ],
    );
  }

  Widget _buildPrimaryContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildOverdueAlert(),
        const SizedBox(height: 32),
        Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text('Current Balance', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.primary)), Text('SEMESTER 4', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.onSurfaceVariant, letterSpacing: 1))],
              ),
              const SizedBox(height: 32),
              const Text('₹ 45,000.00', style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: AppColors.primary, letterSpacing: -1)),
              const Text('Total Outstanding Amount', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
              const SizedBox(height: 32),
              const Divider(height: 1, thickness: 0.1),
              const SizedBox(height: 32),
              _buildFeeComponent('Tuition Fees', '₹ 35,000.00'),
              _buildFeeComponent('Laboratory Fees', '₹ 5,000.00'),
              _buildFeeComponent('Library & Amenities', '₹ 3,000.00'),
              _buildFeeComponent('Examination Fees', '₹ 2,000.00'),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Symbols.payments, size: 18),
                label: const Text('Pay Online Now'),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 56), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              ),
            ],
          ),
        ),
        const SizedBox(height: 48),
        const Text('Transaction History', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.primary)),
        const SizedBox(height: 24),
        _buildTransactionItem('Semester 3 Installment 2', '05 Aug 2023', '₹ 25,000.00', 'SUCCESS'),
        _buildTransactionItem('Semester 3 Installment 1', '12 Jan 2023', '₹ 25,000.00', 'SUCCESS'),
        _buildTransactionItem('Registration Fee', '20 Dec 2022', '₹ 5,000.00', 'SUCCESS'),
      ],
    );
  }

  Widget _buildOverdueAlert() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.errorContainer.withOpacity(0.3), borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.error.withOpacity(0.2))),
      child: Row(
        children: [
          Container(width: 40, height: 40, decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle), child: const Icon(Symbols.warning, color: Colors.white, size: 20)),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Payment Overdue', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.onErrorContainer)),
                Text('Your payment for Semester 4 was due on Oct 15, 2023. A late fee may apply.', style: TextStyle(fontSize: 12, color: AppColors.onErrorContainer)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeeComponent(String label, String amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14, color: AppColors.onSurfaceVariant)),
          Text(amount, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary)),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(String title, String date, String amount, String status) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.outlineVariant.withOpacity(0.15))),
      child: Row(
        children: [
          Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.primaryFixed.withOpacity(0.3), borderRadius: BorderRadius.circular(8)), child: const Icon(Symbols.receipt_long, color: AppColors.primary, size: 20)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary)),
                Text(date, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary)),
              Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: AppColors.primaryFixed.withOpacity(0.2), borderRadius: BorderRadius.circular(4)), child: Text(status, style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: AppColors.primary))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Payment Methods', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primary)),
              const SizedBox(height: 24),
              _buildMethodItem(Symbols.credit_card, 'Credit / Debit Card'),
              _buildMethodItem(Symbols.account_balance, 'Net Banking'),
              _buildMethodItem(Symbols.qr_code, 'UPI / Wallet'),
              const SizedBox(height: 24),
              const Divider(height: 1, thickness: 0.1),
              const SizedBox(height: 24),
              const Text('Need Help?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary)),
              const SizedBox(height: 8),
              const Text('For payment-related queries, please contact the accounts office at accounts@pjpiic.edu or visit Block B, Room 102.', style: TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant, height: 1.5)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMethodItem(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 16),
          Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}
