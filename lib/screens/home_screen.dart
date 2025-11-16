// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../widgets/atm_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: const BoxDecoration(
                  color: Color(0xFF6A11CB),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: const Center(
                  child: Text(
                    'Finance Mate',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // WELCOME
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome,',
                          style: TextStyle(fontSize: 16, color: Colors.black54),
                        ),
                        Text(
                          'Syahra Khairunnisa',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // TOTAL BALANCE
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6A11CB),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Balance',
                            style: TextStyle(color: Colors.white70, fontSize: 14),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Rp21.000.000',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Icon(Icons.account_balance_wallet,
                          color: Colors.white, size: 32),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // MY CARDS
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'My Cards',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),


              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 20),
                child: Row(
                  children: [
                    AtmCard(
                      bankName: 'BNI',
                      balance: 'Rp2.950.000',
                      cardNumber: '6579',
                      cardType: 'GPN',
                      startColor: const Color(0xFFB388FF),
                      endColor: const Color(0xFF6A11CB),
                      cardLogo: 'assets/images/logo_gpn.png', 
                    ),
                    const SizedBox(width: 20),
                    AtmCard(
                      bankName: 'BJB',
                      balance: 'Rp7.500.000',
                      cardNumber: '1873',
                      cardType: 'GPN',
                      startColor: const Color(0xFFB388FF),
                      endColor: const Color(0xFF6A11CB),
                      cardLogo: 'assets/images/logo_gpn.png',
                    ),
                    AtmCard(
                      bankName: 'BCA',
                      balance: 'Rp8.760.000',
                      cardNumber: '6579',
                      cardType: 'GPN',
                      startColor: const Color(0xFFB388FF),
                      endColor: const Color(0xFF6A11CB),
                      cardLogo: 'assets/images/logo_gpn.png', 
                    ),
                    AtmCard(
                      bankName: 'VISA',
                      balance: 'Rp1.790.000',
                      cardNumber: '6579',
                      cardType: 'VISA',
                      startColor: const Color(0xFFB388FF),
                      endColor: const Color(0xFF6A11CB),
                      cardLogo: 'assets/images/logo_visa.png', 
                    ),
                  ],
                ),
              ),


              const SizedBox(height: 20),

              // QUICK ACCESS
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Quick Access',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    QuickAccessButton(
                        icon: Icons.health_and_safety,
                        label: 'Health',
                        color: Colors.green),
                    QuickAccessButton(
                        icon: Icons.flight_takeoff,
                        label: 'Travel',
                        color: Colors.blue),
                    QuickAccessButton(
                        icon: Icons.fastfood,
                        label: 'Food',
                        color: Colors.orange),
                    QuickAccessButton(
                        icon: Icons.event,
                        label: 'Event',
                        color: Colors.purple),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // RECENT TRANSACTIONS
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Recent Transactions',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: const [
                    TransactionTile(
                        icon: Icons.local_cafe,
                        title: 'Coffee Shop',
                        category: 'Food',
                        amount: '-Rp35.000',
                        color: Colors.red),
                    TransactionTile(
                        icon: Icons.directions_car,
                        title: 'Grab Ride',
                        category: 'Travel',
                        amount: '-Rp25.000',
                        color: Colors.red),
                    TransactionTile(
                        icon: Icons.fitness_center,
                        title: 'Gym Membership',
                        category: 'Health',
                        amount: '-Rp150.000',
                        color: Colors.red),
                    TransactionTile(
                        icon: Icons.movie,
                        title: 'Movie Ticket',
                        category: 'Event',
                        amount: '-Rp60.000',
                        color: Colors.red),
                    TransactionTile(
                        icon: Icons.attach_money,
                        title: 'Salary',
                        category: 'Income',
                        amount: '+Rp5.000.000',
                        color: Colors.green),
                  ],
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6A11CB),
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

// Quick Access Button
class QuickAccessButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const QuickAccessButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.black87),
        ),
      ],
    );
  }
}

// Transaction Tile
class TransactionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String category;
  final String amount;
  final Color color;

  const TransactionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.category,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey.shade100,
                child: Icon(icon, color: Colors.black54),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14)),
                  Text(category,
                      style:
                          const TextStyle(fontSize: 12, color: Colors.black54)),
                ],
              ),
            ],
          ),
          Text(
            amount,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
