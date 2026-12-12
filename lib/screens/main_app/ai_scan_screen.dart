import 'package:material_ui/material_ui.dart';
import 'package:ai_calorie_tracker/core/app_colors.dart';
import 'package:ai_calorie_tracker/screens/main_app/calorie_estimation_screen.dart';

class AiScanScreen extends StatefulWidget {
  const AiScanScreen({super.key});

  @override
  State<AiScanScreen> createState() => _AiScanScreenState();
}

class _AiScanScreenState extends State<AiScanScreen> {
  bool _isAnalyzing = false;
  int _sampleIndex = 0;

  final List<_AiFoodSample> _samples = const [
    _AiFoodSample(
      foodName: 'Rendang Sapi, Nasi Putih & Sayur',
      accuracy: '96%',
      portionLabel: '1 Porsi Standar (330 g)',
      calories: 490,
      protein: 24,
      carbs: 52,
      fat: 19,
      ingredients: [
        'Rendang Sapi (1 ptg)',
        'Nasi Putih (150 g)',
        'Sayur Bayam (100 g)',
      ],
    ),
    _AiFoodSample(
      foodName: 'Gado-gado Sayur & Telur Rebus',
      accuracy: '94%',
      portionLabel: '1 Piring (280 g)',
      calories: 320,
      protein: 18,
      carbs: 28,
      fat: 14,
      ingredients: [
        'Sayuran Rebus (150 g)',
        'Telur Rebus (1 btr)',
        'Bumbu Kacang (3 sdm)',
      ],
    ),
  ];

  void _simulateAnalyze({bool switchSample = false}) async {
    setState(() {
      _isAnalyzing = true;
      if (switchSample) {
        _sampleIndex = (_sampleIndex + 1) % _samples.length;
      }
    });

    await Future.delayed(const Duration(milliseconds: 700));

    if (!mounted) return;
    setState(() {
      _isAnalyzing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentSample = _samples[_sampleIndex];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        size: 19,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'AI Food Recognition',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'AI Vision',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Bingkai Kamera / Foto Makanan
              Container(
                height: 220,
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1F2923),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: AppColors.primary, width: 2),
                ),
                child: Stack(
                  children: [
                    // Garis Bingkai Fokus di Dalam Kamera
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white54,
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: _isAnalyzing
                            ? const Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(
                              color: Colors.white,
                            ),
                            SizedBox(height: 12),
                            Text(
                              'AI sedang mengenali hidangan...',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        )
                            : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(
                                  alpha: 0.14,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.restaurant_rounded,
                                color: Colors.white,
                                size: 36,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              currentSample.foodName,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Label Bawah di Dalam Bingkai
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Posisikan makanan di dalam bingkai',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Tombol Analisis Makanan dengan AI
              ElevatedButton.icon(
                onPressed: _isAnalyzing ? null : () => _simulateAnalyze(),
                icon: const Icon(Icons.auto_awesome_rounded, size: 20),
                label: const Text('Analisis Makanan dengan AI'),
              ),
              const SizedBox(height: 10),

              // Baris Ambil Foto & Upload Galeri
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _simulateAnalyze(switchSample: true),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 46),
                        backgroundColor: AppColors.surface,
                        side: const BorderSide(color: AppColors.border),
                      ),
                      icon: const Icon(
                        Icons.camera_alt_outlined,
                        size: 18,
                        color: AppColors.primary,
                      ),
                      label: const Text(
                        'Ambil Foto',
                        style: TextStyle(color: AppColors.textPrimary),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _simulateAnalyze(switchSample: true),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 46),
                        backgroundColor: AppColors.surface,
                        side: const BorderSide(color: AppColors.border),
                      ),
                      icon: const Icon(
                        Icons.photo_library_outlined,
                        size: 18,
                        color: AppColors.primary,
                      ),
                      label: const Text(
                        'Upload Galeri',
                        style: TextStyle(color: AppColors.textPrimary),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Kartu Hasil Identifikasi AI
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.primaryBorder, width: 1.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          decoration: const BoxDecoration(
                            color: AppColors.primaryLight,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.primary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hasil Identifikasi AI (Akurasi ${currentSample.accuracy})',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                currentSample.foodName,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Badge Komponen Bahan Terdeteksi
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: currentSample.ingredients.map((item) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            item,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 14),

                    // Tombol Lihat Estimasi Kalori & Nutrisi
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CalorieEstimationScreen(
                              foodName: currentSample.foodName,
                              basePortionLabel: currentSample.portionLabel,
                              baseCalories: currentSample.calories,
                              baseProtein: currentSample.protein,
                              baseCarbs: currentSample.carbs,
                              baseFat: currentSample.fat,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 46),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Lihat Estimasi Kalori & Nutrisi'),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_rounded, size: 18),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AiFoodSample {
  final String foodName;
  final String accuracy;
  final String portionLabel;
  final int calories;
  final int protein;
  final int carbs;
  final int fat;
  final List<String> ingredients;

  const _AiFoodSample({
    required this.foodName,
    required this.accuracy,
    required this.portionLabel,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.ingredients,
  });
}
