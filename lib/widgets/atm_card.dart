import 'package:flutter/material.dart';

class AtmCard extends StatelessWidget {
  final String bankName;
  final String balance;
  final String cardNumber;
  final String cardType;
  final Color startColor;
  final Color endColor;
  final String cardLogo;

  const AtmCard({
    super.key,
    required this.bankName,
    required this.balance,
    required this.cardNumber,
    required this.cardType,
    required this.startColor,
    required this.endColor,
    required this.cardLogo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 170,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [startColor, endColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: endColor.withAlpha((0.3 * 255).round()),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Nama Bank kiri atas
          Positioned(
            top: 0,
            left: 0,
            child: Text(
              bankName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // Saldo & Nomor Kartu di tengah/bawah kiri
          Positioned(
            top: 40,
            left: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Balance',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                Text(
                  balance,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '**** **** **** $cardNumber',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          // Logo tipe kartu kanan bawah
          Positioned(
            bottom: 0,
            right: 0,
            child: Image.asset(
              cardLogo,
              width: 40,
              height: 40,
            ),
          ),
        ],
      ),
    );
  }
}
