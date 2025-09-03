import 'package:flutter/material.dart';
import 'dart:math';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const IslamicQuoteApp());
}

class IslamicQuoteApp extends StatelessWidget {
  const IslamicQuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Islamic Quote Generator',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
      ),
      home: const IslamicQuotePage(),
    );
  }
}

class IslamicQuotePage extends StatefulWidget {
  const IslamicQuotePage({super.key});

  @override
  State<IslamicQuotePage> createState() => _IslamicQuotePageState();
}

class _IslamicQuotePageState extends State<IslamicQuotePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  final List<Map<String, String>> quotes = [
    {
      'text': 'Indeed, Allah is with the patient.',
      'author': 'Quran 2:153'
    },
    {
      'text': 'So remember Me; I will remember you.',
      'author': 'Quran 2:152'
    },
    {
      'text': 'Do not despair of the mercy of Allah.',
      'author': 'Quran 39:53'
    },
    {
      'text': 'The best among you are those who have the best manners and character.',
      'author': 'Prophet Muhammad ﷺ (Bukhari)'
    },
    {
      'text': 'The strongest among you is the one who controls his anger.',
      'author': 'Prophet Muhammad ﷺ (Bukhari)'
    },
    {
      'text': 'And He found you lost and guided you.',
      'author': 'Quran 93:7'
    },
    {
      'text': 'Whoever relies upon Allah, He is sufficient for him.',
      'author': 'Quran 65:3'
    },
    {
      'text': 'Seek help through patience and prayer.',
      'author': 'Quran 2:45'
    },
    {
      'text': 'Do not grieve; indeed Allah is with us.',
      'author': 'Quran 9:40'
    },
    {
      'text': 'The best among you are those who bring the most benefit to others.',
      'author': 'Prophet Muhammad ﷺ (Bukhari)'
    },
    {
      'text': 'Verily, with hardship comes ease.',
      'author': 'Quran 94:6'
    },
    {
      'text': 'Speak good or remain silent.',
      'author': 'Prophet Muhammad ﷺ (Tirmidhi)'
    },
    {
      'text': 'Allah loves those who put their trust in Him.',
      'author': 'Quran 3:159'
    },
    {
      'text': 'He created death and life to test you as to which of you is best in deed.',
      'author': 'Quran 67:2'
    },
    {
      'text': 'Do not waste water even if you perform ablution on the banks of a river.',
      'author': 'Prophet Muhammad ﷺ (Ibn Majah)'
    },
  ];

  String currentQuote = "";
  String currentAuthor = "";

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _generateRandomQuote();
  }

  void _generateRandomQuote() {
    setState(() {
      final random = Random();
      int index = random.nextInt(quotes.length);
      currentQuote = quotes[index]['text']!;
      currentAuthor = quotes[index]['author']!;
      _controller.forward(from: 0);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F7),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // HEADER
              ClipPath(
                clipper: _HeaderClipper(),
                child: Container(
                  height: 220,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF1B5E20), Color(0xFF004D40)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Islamic Quotes",
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // QUOTE CARD
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: FadeTransition(
                  opacity: _animation,
                  child: Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.teal.shade200.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.format_quote,
                            size: 55, color: Color(0xFF1B5E20)),
                        const SizedBox(height: 20),
                        Text(
                          currentQuote,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lora(
                            fontSize: 24,
                            fontStyle: FontStyle.italic,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "- $currentAuthor",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // BUTTON
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1B5E20), Color(0xFF004D40)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.shade800.withOpacity(0.4),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: _generateRandomQuote,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding:
                    const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(35),
                    ),
                  ),
                  child: const Text(
                    "New Quote",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom header clipper for a modern curve design
class _HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(
        size.width / 2, size.height, size.width, size.height - 50);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
