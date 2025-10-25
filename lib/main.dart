import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MortgageCalculator());
}

class MortgageCalculator extends StatelessWidget {
  const MortgageCalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mortgage Calculator',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF6E3CA),
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: const Color(0xFF7A614A),
          secondary: const Color(0xFFD7B589),
        ),
      ),
      home: const MortgageHomeScreen(),
    );
  }
}

class MortgageHomeScreen extends StatefulWidget {
  const MortgageHomeScreen({super.key});

  @override
  State<MortgageHomeScreen> createState() => _MortgageHomeScreenState();
}

class _MortgageHomeScreenState extends State<MortgageHomeScreen> {
  double homePrice = 150000;
  double downPayment = 18000;
  double interestRate = 7.5;
  int loanTerm = 30;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset('assets/images/logo.png', height: 40),
                        const SizedBox(width: 8),
                        Text(
                          "Mortgage\nCalculator",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: const Color(0xFF7A614A),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const Icon(Icons.nightlight_round, color: Color(0xFF7A614A)),
                  ],
                ),
                const SizedBox(height: 30),

                _buildSliderSection(
                  title: "Home Price",
                  value: homePrice,
                  min: 0,
                  max: 999999,
                  onChanged: (val) => setState(() => homePrice = val),
                ),

                _buildSliderSection(
                  title: "Down Payment",
                  value: downPayment,
                  min: 0,
                  max: 999999,
                  onChanged: (val) => setState(() => downPayment = val),
                ),

                _buildInterestRateSection(),

                const SizedBox(height: 20),

                _buildLoanTermSelector(),

                const SizedBox(height: 40),

                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7A614A),
                      padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      "Calculate",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSliderSection({
    required String title,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500, fontSize: 16, color: const Color(0xFF7A614A))),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFD7B589),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Image.asset('assets/images/dollar_icon.png', height: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    value.toStringAsFixed(0),
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          activeColor: const Color(0xFF7A614A),
          inactiveColor: const Color(0xFFD7B589),
          onChanged: onChanged,
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildInterestRateSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Interest Rate",
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500, fontSize: 16, color: const Color(0xFF7A614A))),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFD7B589),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                const Icon(Icons.percent, color: Color(0xFF7A614A)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    interestRate.toStringAsFixed(1),
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ),
        Slider(
          value: interestRate,
          min: 0,
          max: 15,
          divisions: 150,
          activeColor: const Color(0xFF7A614A),
          inactiveColor: const Color(0xFFD7B589),
          onChanged: (val) => setState(() => interestRate = val),
        ),
      ],
    );
  }

  Widget _buildLoanTermSelector() {
    final terms = [30, 20, 15, 10];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Loan Term",
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500, fontSize: 16, color: const Color(0xFF7A614A))),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: terms
              .map((term) => GestureDetector(
                    onTap: () => setState(() => loanTerm = term),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: loanTerm == term
                            ? const Color(0xFF7A614A)
                            : const Color(0xFFD7B589),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        "$term",
                        style: GoogleFonts.poppins(
                          color: loanTerm == term ? Colors.white : const Color(0xFF7A614A),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }
}
