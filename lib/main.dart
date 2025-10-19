import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const KalkulatorBMIApp());
}

class KalkulatorBMIApp extends StatelessWidget {
  const KalkulatorBMIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator BMI',
      theme: ThemeData(
        textTheme: GoogleFonts.montserratTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFF7F7FF),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8E7CFF)),
        useMaterial3: true,
      ),
      home: const BMIScreen(),
    );
  }
}

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  int usia = 25;
  int berat = 60;
  double tinggi = 170;
  String gender = "Laki-laki";

  final TextEditingController tinggiController = TextEditingController(
    text: "170",
  );

  double? bmi;

  void hitungBMI() {
    double tinggiInput = double.tryParse(tinggiController.text) ?? tinggi;
    double tinggiMeter = tinggiInput / 100;
    double hasil = berat / (tinggiMeter * tinggiMeter);

    setState(() {
      bmi = hasil;
      tinggi = tinggiInput;
    });

    String kategori;
    if (bmi! < 18.5) {
      kategori = "Kurus";
    } else if (bmi! < 25) {
      kategori = "Normal";
    } else if (bmi! < 30) {
      kategori = "Gemuk";
    } else {
      kategori = "Obesitas";
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Hasil BMI Anda"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              bmi!.toStringAsFixed(1),
              style: GoogleFonts.montserrat(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF8E7CFF),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              kategori,
              style: GoogleFonts.montserrat(
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            child: const Text("Tutup"),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(
    String judul,
    String nilai,
    VoidCallback onKurang,
    VoidCallback onTambah,
  ) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 10,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              judul,
              style: GoogleFonts.montserrat(
                fontSize: 16,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              nilai,
              style: GoogleFonts.montserrat(
                fontSize: 38,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF8E7CFF),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: onKurang,
                  icon: const Icon(
                    Icons.remove_circle,
                    color: Color(0xFF8E7CFF),
                    size: 32,
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: onTambah,
                  icon: const Icon(
                    Icons.add_circle,
                    color: Color(0xFF8E7CFF),
                    size: 32,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGenderToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildGenderButton("Laki-laki"),
          _buildGenderButton("Perempuan"),
        ],
      ),
    );
  }

  Widget _buildGenderButton(String label) {
    final bool selected = gender == label;
    return GestureDetector(
      onTap: () => setState(() => gender = label),
      child: Container(
        width: 120,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF8E7CFF) : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.montserrat(
            fontSize: 18,
            color: selected ? Colors.white : Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Text(
                "KALKULATOR BMI",
                style: GoogleFonts.montserrat(
                  fontSize: 18,
                  color: Colors.black54,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  _buildCard(
                    "Usia",
                    "$usia",
                    () {
                      setState(() {
                        if (usia > 1) usia--;
                      });
                    },
                    () {
                      setState(() => usia++);
                    },
                  ),
                  _buildCard(
                    "Berat (KG)",
                    "$berat",
                    () {
                      setState(() {
                        if (berat > 1) berat--;
                      });
                    },
                    () {
                      setState(() => berat++);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // GANTI SLIDER JADI TEXTFIELD
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 10,
                      offset: const Offset(2, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      "Tinggi (CM)",
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: tinggiController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF8E7CFF),
                      ),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              _buildGenderToggle(),
              const Spacer(),
              GestureDetector(
                onTap: hitungBMI,
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF8E7CFF),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Text(
                    "Hitung BMI",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.montserrat(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
