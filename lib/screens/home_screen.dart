import 'package:flutter/material.dart';
import '../widgets/debit_card.dart';
import '../widgets/transaction_item.dart';
import '../widgets/grid_menu_item.dart';
import '../widgets/bottom_nav.dart';
import '../models/transaction.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionModel(
        title: 'Traveloka',
        amount: '-Rp 120.000',
        category: 'Travel',
        iconPath: 'assets/icons/traveloka.png',
        date: '20 March, 08:00 AM',
      ),
      TransactionModel(
        title: 'Fore Coffee',
        amount: '-Rp 25.000',
        category: 'Food',
        iconPath: 'assets/icons/fore.png',
        date: '19 March, 10:12 AM',
      ),
      TransactionModel(
        title: 'Gym Membership',
        amount: '-Rp 80.000',
        category: 'Health',
        iconPath: 'assets/icons/gym.png',
        date: '18 March, 07:00 AM',
      ),
      TransactionModel(
        title: 'Shopee',
        amount: '-Rp 43.000',
        category: 'Shopping',
        iconPath: 'assets/icons/shopee.png',
        date: '17 March, 06:11 PM',
      ),
      TransactionModel(
        title: 'Grab',
        amount: '-Rp 9.900',
        category: 'Transport',
        iconPath: 'assets/icons/grab.png',
        date: '17 March, 01:03 PM',
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF6F8FF),
      bottomNavigationBar: const BottomNav(activeIndex: 1),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ====================== TOP BAR =========================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.arrow_back),
                  const Text(
                    "My Cards",
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.add, color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // ====================== CARDS ===========================
              SizedBox(
                height: 220,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    DebitCard(
                      bankName: "GMM Bank",
                      cardNumber: "**** 4321",
                      balance: "12.500.000",
                      color1: Color(0xff007BFF),
                      color2: Color(0xff60A5FA),
                    ),
                    DebitCard(
                      bankName: "Domundi Bank",
                      cardNumber: "**** 8890",
                      balance: "8.200.000",
                      color1: Color(0xffFF8C3B),
                      color2: Color(0xffFFD9B0),
                    ),
                    DebitCard(
                      bankName: "GMM Bank",
                      cardNumber: "**** 7711",
                      balance: "5.900.000",
                      color1: Color(0xff2563EB),
                      color2: Color(0xff60A5FA),
                    ),
                    DebitCard(
                      bankName: "Domundi Bank",
                      cardNumber: "**** 5512",
                      balance: "2.200.000",
                      color1: Color(0xffFB923C),
                      color2: Color(0xffFED7AA),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // ================= POPULAR OPS ==================
              const Text(
                "Popular operations",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 14),

              SizedBox(
                height: 78,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    GridMenuItem(
                      label: "All",
                      icon: Icons.apps,
                      isActive: true,
                    ),
                    SizedBox(width: 12),
                    GridMenuItem(label: "Transfer", icon: Icons.swap_horiz),
                    SizedBox(width: 12),
                    GridMenuItem(label: "Top Up", icon: Icons.add_card),
                    SizedBox(width: 12),
                    GridMenuItem(label: "Bill", icon: Icons.receipt_long),
                    SizedBox(width: 12),
                    GridMenuItem(label: "QR Pay", icon: Icons.qr_code_2),
                    SizedBox(width: 12),
                    GridMenuItem(label: "Withdraw", icon: Icons.money_off),
                    SizedBox(width: 12),
                    GridMenuItem(label: "Analytics", icon: Icons.show_chart),
                    SizedBox(width: 12),
                    GridMenuItem(label: "Voucher", icon: Icons.card_giftcard),
                    SizedBox(width: 12),
                    GridMenuItem(label: "Split Bill", icon: Icons.groups_3),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ================= TRANSACTIONS ==================
              const Text(
                "Transactions",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: transactions.length,
                itemBuilder: (context, index) =>
                    TransactionItem(transaction: transactions[index]),
              ),

              // === FIX OVERFLOW !!! ===
              SizedBox(height: MediaQuery.of(context).padding.bottom + 90),
            ],
          ),
        ),
      ),
    );
  }
}
