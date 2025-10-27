import 'package:flutter/material.dart';
import 'package:my_pos/widgets/bill_bar/payment_method.dart';
import 'package:my_pos/core/theme/app_colors.dart';
import 'package:my_pos/core/theme/app_text_styles.dart';

class TBillFooter extends StatelessWidget {
  final VoidCallback onPlaceOrder;

  const TBillFooter({super.key, required this.onPlaceOrder});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          buildPaymentDetail(label: 'Sub Total', value: '\$50.00'),
          buildPaymentDetail(label: 'Tax 10% (VAT Included)', value: '\$5.00'),
          Container(
            margin: const EdgeInsets.only(top: 5),
            padding: const EdgeInsets.only(top: 5),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.border, width: 2, style: BorderStyle.solid),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Total', style: AppTextStyles.paymentTotal),
                Text('\$55.00', style: AppTextStyles.paymentTotalValue),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.only(top: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Payment Methods', style: AppTextStyles.paymentSectionTitle),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TPaymentMethod(icon: Icons.money, label: 'Cash', onTap: () {}),
                    TPaymentMethod(icon: Icons.credit_card, label: 'Card', onTap: () {}),
                    TPaymentMethod(icon: Icons.account_balance_wallet, label: 'E-Wallet', onTap: () {}),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onPlaceOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7.5)),
              ),
              child: const Text('Place Order', style: AppTextStyles.button),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPaymentDetail({required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.paymentLabel),
          Text(value, style: AppTextStyles.paymentValue),
        ],
      ),
    );
  }
}
