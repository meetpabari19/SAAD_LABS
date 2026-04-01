import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xFF080B12),
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF080B12),
    ),
  );
  runApp(const VisionReadApp());
}

// ─────────────────────────────────────────────────────────────────────────────
// COLORS
// ─────────────────────────────────────────────────────────────────────────────

class C {
  static const bg         = Color(0xFF080B12);
  static const surface    = Color(0xFF0E1118);
  static const card       = Color(0xFF131824);
  static const cardAlt    = Color(0xFF181F2E);
  static const border     = Color(0xFF1E2540);
  static const borderHi   = Color(0xFF2A3860);
  static const blue       = Color(0xFF4F8EF7);
  static const blueDim    = Color(0xFF0D1E3D);
  static const violet     = Color(0xFFA78BFA);
  static const violetDim  = Color(0xFF1A1540);
  static const green      = Color(0xFF34D399);
  static const greenDim   = Color(0xFF0B2A22);
  static const danger     = Color(0xFFF87171);
  static const textHi     = Color(0xFFECF0FA);
  static const textMid    = Color(0xFFB4BCCE);
  static const textLo     = Color(0xFF6B7490);
  static const textGhost  = Color(0xFF3A4060);
  static const white      = Color(0xFFFFFFFF);

  static const gradPrimary = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [Color(0xFF4F8EF7), Color(0xFF5C6AF5), Color(0xFF7B5CF5)],
  );
  static const gradLogo = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [blue, violet],
  );
  static const gradHeadline = LinearGradient(
    begin: Alignment.centerLeft, end: Alignment.centerRight,
    colors: [blue, violet],
  );
  static const gradCard = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [Color(0xFF131824), Color(0xFF0E1420)],
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// APP
// ─────────────────────────────────────────────────────────────────────────────

class VisionReadApp extends StatelessWidget {
  const VisionReadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VisionRead',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: C.bg,
        colorScheme: const ColorScheme.dark(
          primary: C.blue, secondary: C.violet, surface: C.surface,
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.all(C.white),
          trackColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? C.blue : C.border),
        ),
        sliderTheme: const SliderThemeData(
          activeTrackColor: C.blue, inactiveTrackColor: C.border,
          thumbColor: C.blue, overlayColor: Color(0x1A4F8EF7),
          trackHeight: 3,
          thumbShape: RoundSliderThumbShape(enabledThumbRadius: 7),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SPLASH SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))
      ..forward();
    Future.delayed(const Duration(milliseconds: 2600), () {
      if (!mounted) return;
      Navigator.pushReplacement(context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => const HomeScreen(),
            transitionsBuilder: (_, a, __, child) =>
                FadeTransition(opacity: a, child: child),
            transitionDuration: const Duration(milliseconds: 500),
          ));
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  Animation<double> _fade(double s, double e) => CurvedAnimation(
      parent: _ctrl, curve: Interval(s, e, curve: Curves.easeOut));
  Animation<Offset> _slide(double s, double e) =>
      Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero).animate(
          CurvedAnimation(parent: _ctrl, curve: Interval(s, e, curve: Curves.easeOut)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.bg,
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          // Pulsing logo icon
          SlideTransition(position: _slide(0.0, 0.45),
              child: FadeTransition(opacity: _fade(0.0, 0.45),
                  child: _GlowBox(
                    width: 80, height: 80, radius: 22,
                    gradient: C.gradLogo,
                    glowColor: C.blue,
                    child: const Text('👁', style: TextStyle(fontSize: 36)),
                  ))),
          const SizedBox(height: 28),

          // App name with gradient
          SlideTransition(position: _slide(0.2, 0.65),
              child: FadeTransition(opacity: _fade(0.2, 0.65),
                  child: ShaderMask(
                    shaderCallback: (b) => C.gradLogo.createShader(
                        Rect.fromLTWH(0, 0, b.width, b.height)),
                    child: const Text('VisionRead',
                        style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800,
                            color: Colors.white, letterSpacing: -1.0)),
                  ))),
          const SizedBox(height: 10),

          // Tagline
          SlideTransition(position: _slide(0.35, 0.8),
              child: FadeTransition(opacity: _fade(0.35, 0.8),
                  child: const Text('Smart OCR  ·  Visual Accessibility',
                      style: TextStyle(color: C.textLo, fontSize: 13, letterSpacing: 0.3)))),
          const SizedBox(height: 48),

          // Dot loader
          FadeTransition(opacity: _fade(0.6, 1.0),
              child: const _DotLoader()),
        ]),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// HOME SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {

  // UI state (no backend — pure UI simulation)
  bool   _isCameraMode    = true;
  bool   _hasImage        = false;
  bool   _isProcessing    = false;
  bool   _showResult      = false;
  bool   _autoRead        = true;
  double _ttsSpeed        = 150;
  String _language        = 'English';
  String _preprocessing   = 'Grayscale';

  late AnimationController _entryCtrl;
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _entryCtrl = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 1000))..forward();
  }

  @override
  void dispose() { _entryCtrl.dispose(); _scroll.dispose(); super.dispose(); }

  _FI _f(double s, double e) => _FI(_entryCtrl, s, e);

  void _selectInput() {
    setState(() { _hasImage = true; _showResult = false; });
  }

  void _removeImage() {
    setState(() { _hasImage = false; _showResult = false; });
  }

  Future<void> _extract() async {
    if (!_hasImage) { _snack('Please select or capture an image first.', error: true); return; }
    setState(() => _isProcessing = true);
    await Future.delayed(const Duration(milliseconds: 2000));
    setState(() { _isProcessing = false; _showResult = true; });
    await Future.delayed(const Duration(milliseconds: 300));
    _scroll.animateTo(_scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 600), curve: Curves.easeOut);
  }

  void _snack(String msg, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg,
          style: const TextStyle(color: C.bg, fontWeight: FontWeight.w700)),
      backgroundColor: error ? C.danger : C.green,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scroll,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 48),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            // ── HEADER ──────────────────────────────────────────────────
            _Reveal(fi: _f(0.0, 0.3), child: _buildHeader()),
            const SizedBox(height: 36),

            // ── HERO ────────────────────────────────────────────────────
            _Reveal(fi: _f(0.05, 0.35), child: _buildHero()),
            const SizedBox(height: 28),

            // ── INPUT SOURCE TABS ────────────────────────────────────────
            _Reveal(fi: _f(0.1, 0.4), child: _buildInputTabs()),
            const SizedBox(height: 14),

            // ── UPLOAD / CAMERA ZONE ─────────────────────────────────────
            _Reveal(fi: _f(0.15, 0.45), child: _buildInputZone()),
            const SizedBox(height: 16),

            // ── SETTINGS GRID ────────────────────────────────────────────
            _Reveal(fi: _f(0.25, 0.55), child: _buildSettingsGrid()),
            const SizedBox(height: 20),

            // ── EXTRACT BUTTON ───────────────────────────────────────────
            _Reveal(fi: _f(0.35, 0.65), child: _buildExtractButton()),

            // ── PROGRESS ─────────────────────────────────────────────────
            if (_isProcessing) ...[
              const SizedBox(height: 20),
              _buildProgress(),
            ],

            // ── RESULT SECTION ───────────────────────────────────────────
            if (_showResult) ...[
              const SizedBox(height: 28),
              AnimatedOpacity(
                opacity: _showResult ? 1 : 0,
                duration: const Duration(milliseconds: 500),
                child: _buildResultSection(),
              ),
            ],

            // ── FEATURE TILES ────────────────────────────────────────────
            const SizedBox(height: 40),
            _Reveal(fi: _f(0.5, 0.85), child: _buildFeatureTiles()),

            // ── FOOTER ───────────────────────────────────────────────────
            const SizedBox(height: 36),
            _Reveal(fi: _f(0.65, 1.0), child: _buildFooter()),
          ]),
        ),
      ),
    );
  }

  // ── HEADER ──────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Row(children: [
        _GlowBox(
          width: 40, height: 40, radius: 11,
          gradient: C.gradLogo, glowColor: C.blue,
          child: const Text('👁', style: TextStyle(fontSize: 20)),
        ),
        const SizedBox(width: 10),
        RichText(text: const TextSpan(
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
          children: [
            TextSpan(text: 'Vision', style: TextStyle(color: C.textHi)),
            TextSpan(text: 'Read',   style: TextStyle(color: C.blue)),
          ],
        )),
      ]),
      _Pill(
        label: 'ACCESSIBILITY',
        textColor: C.blue, bgColor: C.blueDim, borderColor: C.borderHi,
        fontSize: 9,
      ),
    ]);
  }

  // ── HERO ────────────────────────────────────────────────────────────────

  Widget _buildHero() {
    return Column(children: [
      const Text('SMART OCR  ·  TEXT TO SPEECH',
          textAlign: TextAlign.center,
          style: TextStyle(color: C.green, fontSize: 10,
              fontWeight: FontWeight.w700, letterSpacing: 0.14)),
      const SizedBox(height: 16),
      const Text('Read the world,',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800,
              color: C.textHi, height: 1.15, letterSpacing: -0.8)),
      ShaderMask(
        shaderCallback: (b) => C.gradHeadline.createShader(
            Rect.fromLTWH(0, 0, b.width, b.height)),
        child: const Text('hear every word.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800,
                fontStyle: FontStyle.italic, color: Colors.white,
                height: 1.15, letterSpacing: -0.8)),
      ),
      const SizedBox(height: 16),
      const Text(
          'Point your camera at any text, or pick from gallery —\nwe extract it and read it aloud instantly.',
          textAlign: TextAlign.center,
          style: TextStyle(color: C.textLo, fontSize: 13.5, height: 1.7)),
    ]);
  }

  // ── INPUT SOURCE TABS ────────────────────────────────────────────────────

  Widget _buildInputTabs() {
    return Container(
      height: 50,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: C.card,
        border: Border.all(color: C.border),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(children: [
        _InputTab(label: '📷  Camera',  active: _isCameraMode,
            onTap: () => setState(() => _isCameraMode = true)),
        _InputTab(label: '🖼️  Gallery', active: !_isCameraMode,
            onTap: () => setState(() => _isCameraMode = false)),
      ]),
    );
  }

  // ── INPUT ZONE ───────────────────────────────────────────────────────────

  Widget _buildInputZone() {
    return Column(children: [
      GestureDetector(
        onTap: _selectInput,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          height: 200,
          decoration: BoxDecoration(
            color: _hasImage ? const Color(0xFF0B1828) : C.card,
            border: Border.all(
              color: _hasImage ? C.blue : C.border, width: 2,
              strokeAlign: BorderSide.strokeAlignInside,
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Stack(children: [
            // Top glow shimmer
            Positioned(top: 0, left: 0, right: 0, height: 90,
                child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                      gradient: RadialGradient(
                        center: Alignment.topCenter, radius: 1.1,
                        colors: [C.blue.withAlpha(22), Colors.transparent],
                      ),
                    ))),
            Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              // Icon box
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: 66, height: 66,
                decoration: BoxDecoration(
                  gradient: _hasImage ? C.gradPrimary : const LinearGradient(
                      colors: [Color(0xFF182040), Color(0xFF1A1840)]),
                  border: Border.all(
                      color: _hasImage ? C.blue.withAlpha(100) : C.borderHi),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: _hasImage ? [BoxShadow(
                      color: C.blue.withAlpha(55), blurRadius: 24, spreadRadius: 2)] : [],
                ),
                child: Center(child: Text(
                  _hasImage ? '✓' : (_isCameraMode ? '📷' : '🖼️'),
                  style: TextStyle(
                      fontSize: _hasImage ? 28 : 26,
                      color: _hasImage ? Colors.white : null),
                )),
              ),
              const SizedBox(height: 18),
              Text(
                _hasImage
                    ? (_isCameraMode ? 'Photo ready' : 'Image selected')
                    : (_isCameraMode ? 'Tap to take a photo' : 'Tap to pick from gallery'),
                style: TextStyle(
                    color: _hasImage ? C.blue : C.textHi,
                    fontSize: 15, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 5),
              Text(
                _hasImage ? 'Tap again to replace' : 'PNG  ·  JPG  ·  BMP  ·  TIFF',
                style: const TextStyle(color: C.textLo, fontSize: 12),
              ),
            ])),
          ]),
        ),
      ),

      // Preview placeholder
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, anim) => FadeTransition(
            opacity: anim,
            child: SlideTransition(
                position: Tween<Offset>(
                    begin: const Offset(0, 0.08), end: Offset.zero).animate(anim),
                child: child)),
        child: _hasImage
            ? Padding(
          key: const ValueKey('preview'),
          padding: const EdgeInsets.only(top: 12),
          child: Container(
            height: 180,
            decoration: BoxDecoration(
              color: C.cardAlt,
              border: Border.all(color: C.border),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Stack(children: [
              // Simulated image — replace with Image.file() in real app
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                      colors: [Color(0xFF0D1828), Color(0xFF1A1040), Color(0xFF0D2018)],
                    ),
                  ),
                  child: const Center(child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('🖼️', style: TextStyle(fontSize: 44)),
                      SizedBox(height: 8),
                      Text('Image Preview',
                          style: TextStyle(color: C.textLo, fontSize: 13,
                              fontWeight: FontWeight.w500)),
                    ],
                  )),
                ),
              ),
              // Remove button
              Positioned(top: 10, right: 10,
                  child: GestureDetector(
                    onTap: _removeImage,
                    child: Container(
                      width: 30, height: 30,
                      decoration: BoxDecoration(
                        color: C.bg.withAlpha(220),
                        border: Border.all(color: C.border),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                          child: Text('✕',
                              style: TextStyle(color: C.textMid, fontSize: 12,
                                  fontWeight: FontWeight.w700))),
                    ),
                  )),
            ]),
          ),
        )
            : const SizedBox.shrink(key: ValueKey('empty')),
      ),
    ]);
  }

  // ── SETTINGS GRID ────────────────────────────────────────────────────────

  Widget _buildSettingsGrid() {
    return Column(children: [
      Row(children: [
        Expanded(child: _DropCard(
          dot: C.violet, label: 'OCR LANGUAGE',
          value: _language,
          items: const ['English','Hindi','Marathi','French','German','Spanish','Chinese'],
          onChanged: (v) => setState(() => _language = v),
        )),
        const SizedBox(width: 12),
        Expanded(child: _DropCard(
          dot: C.green, label: 'PROCESSING',
          value: _preprocessing,
          items: const ['None (Raw)','Grayscale','Threshold','Denoise'],
          onChanged: (v) => setState(() => _preprocessing = v),
        )),
      ]),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: _CardShell(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              _DotLabel(color: C.blue, text: 'TTS SPEED'),
              const Spacer(),
              Text('${_ttsSpeed.round()}',
                  style: const TextStyle(color: C.blue, fontSize: 11,
                      fontWeight: FontWeight.w700)),
              const Text(' wpm', style: TextStyle(color: C.textLo, fontSize: 10)),
            ]),
            const SizedBox(height: 8),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: C.blue,
                inactiveTrackColor: C.border,
                thumbColor: C.blue,
                overlayColor: C.blue.withAlpha(20),
              ),
              child: Slider(
                value: _ttsSpeed, min: 50, max: 250,
                onChanged: (v) => setState(() => _ttsSpeed = v),
              ),
            ),
          ],
        ))),
        const SizedBox(width: 12),
        Expanded(child: _CardShell(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _DotLabel(color: C.violet, text: 'AUTO READ'),
            const SizedBox(height: 12),
            Row(children: [
              const Expanded(child: Text('Speak on extract',
                  style: TextStyle(color: C.textMid, fontSize: 12, height: 1.4))),
              Switch(
                value: _autoRead,
                onChanged: (v) => setState(() => _autoRead = v),
                activeColor: C.white,
                activeTrackColor: C.blue,
                inactiveThumbColor: C.white,
                inactiveTrackColor: C.border,
              ),
            ]),
          ],
        ))),
      ]),
    ]);
  }

  // ── EXTRACT BUTTON ───────────────────────────────────────────────────────

  Widget _buildExtractButton() {
    return GestureDetector(
      onTap: _isProcessing ? null : _extract,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 58,
        decoration: BoxDecoration(
          gradient: _isProcessing
              ? const LinearGradient(colors: [Color(0xFF1E2540), Color(0xFF1E2540)])
              : C.gradPrimary,
          borderRadius: BorderRadius.circular(18),
          boxShadow: _isProcessing ? [] : [
            BoxShadow(color: C.blue.withAlpha(70), blurRadius: 28, offset: const Offset(0,6))
          ],
        ),
        child: Stack(children: [
          // Gloss overlay
          if (!_isProcessing)
            Positioned(top: 0, left: 0, right: 0, height: 29,
                child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter, end: Alignment.bottomCenter,
                        colors: [Colors.white.withAlpha(28), Colors.transparent],
                      ),
                    ))),
          Center(child: _isProcessing
              ? Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            SizedBox(width: 20, height: 20,
                child: CircularProgressIndicator(
                    strokeWidth: 2.2, color: C.blue.withAlpha(200))),
            const SizedBox(width: 12),
            const Text('Extracting text…',
                style: TextStyle(color: C.textMid, fontSize: 15,
                    fontWeight: FontWeight.w600)),
          ])
              : const Text('🔍  Extract & Read Text',
              style: TextStyle(color: C.white, fontSize: 15,
                  fontWeight: FontWeight.w700, letterSpacing: 0.2))),
        ]),
      ),
    );
  }

  // ── PROGRESS ────────────────────────────────────────────────────────────

  Widget _buildProgress() {
    return Column(children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: const LinearProgressIndicator(
          backgroundColor: C.border, color: C.blue,
          minHeight: 4,
        ),
      ),
      const SizedBox(height: 10),
      const Text('Running OCR…',
          style: TextStyle(color: C.textLo, fontSize: 12, letterSpacing: 0.3)),
    ]);
  }

  // ── RESULT SECTION ───────────────────────────────────────────────────────

  Widget _buildResultSection() {
    const sampleText =
        'The quick brown fox jumps over the lazy dog.\n\n'
        'Tesseract OCR detected language: English\n'
        'Confidence score: 94.2%\n\n'
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
        'Sed do eiusmod tempor incididunt ut labore.';
    final words = sampleText.trim().split(RegExp(r'\s+')).length;
    final chars = sampleText.length;

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Header row
      Row(children: [
        const Text('EXTRACTED TEXT',
            style: TextStyle(color: C.textLo, fontSize: 10,
                fontWeight: FontWeight.w700, letterSpacing: 0.12)),
        const SizedBox(width: 8),
        _Pill(label: '✓  Done', textColor: C.green,
            bgColor: C.greenDim, borderColor: const Color(0xFF1A5040), fontSize: 10),
        const Spacer(),
      ]),
      const SizedBox(height: 12),

      // Action buttons
      Row(children: [
        Expanded(child: _ActionBtn(
          label: '🔊  Listen',
          textColor: C.violet, borderColor: const Color(0xFF3D2FA0),
          bgColor: C.violetDim,
          onTap: () => _snack('TTS — connect flutter_tts package'),
        )),
        const SizedBox(width: 8),
        Expanded(child: _ActionBtn(
          label: '📋  Copy',
          onTap: () {
            Clipboard.setData(const ClipboardData(text: sampleText));
            _snack('Copied to clipboard ✓');
          },
        )),
        const SizedBox(width: 8),
        Expanded(child: _ActionBtn(
          label: '↗  Share',
          onTap: () => _snack('Share — connect share_plus package'),
        )),
      ]),
      const SizedBox(height: 12),

      // Text card
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: C.card,
          border: Border.all(color: C.border),
          borderRadius: BorderRadius.circular(18),
        ),
        child: SelectableText(sampleText,
            style: const TextStyle(color: C.textHi, fontSize: 13.5,
                height: 1.75, letterSpacing: 0.1)),
      ),
      const SizedBox(height: 10),

      // Stats pills
      Row(children: [
        _Pill(label: 'Words: $words', textColor: C.blue,
            bgColor: C.blueDim, borderColor: C.borderHi, fontSize: 11),
        const SizedBox(width: 8),
        _Pill(label: 'Chars: $chars', textColor: C.blue,
            bgColor: C.blueDim, borderColor: C.borderHi, fontSize: 11),
      ]),
    ]);
  }

  // ── FEATURE TILES ────────────────────────────────────────────────────────

  Widget _buildFeatureTiles() {
    return Column(children: [
      Row(children: [
        Expanded(child: _FeatureTile(icon: '🧠', title: 'Tesseract OCR',
            desc: '80+ language scripts supported.')),
        const SizedBox(width: 12),
        Expanded(child: _FeatureTile(icon: '🔊', title: 'Text to Speech',
            desc: 'Natural voice, adjustable speed.')),
      ]),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: _FeatureTile(icon: '📷', title: 'Live Camera',
            desc: 'Capture text directly with your camera.')),
        const SizedBox(width: 12),
        Expanded(child: _FeatureTile(icon: '♿', title: 'Accessible',
            desc: 'TalkBack compatible, high contrast.')),
      ]),
    ]);
  }

  // ── FOOTER ───────────────────────────────────────────────────────────────

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: C.border)),
      ),
      child: const Center(child: Column(children: [
        Text('VisionRead',
            style: TextStyle(color: C.textMid, fontSize: 13,
                fontWeight: FontWeight.w700, letterSpacing: 0.2)),
        SizedBox(height: 4),
        Text('Smart OCR for Visual Accessibility\nBuilt with ❤️  using Flutter + Tesseract',
            textAlign: TextAlign.center,
            style: TextStyle(color: C.textLo, fontSize: 11, height: 1.7)),
      ])),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// REUSABLE WIDGETS
// ─────────────────────────────────────────────────────────────────────────────

// Glowing box with gradient
class _GlowBox extends StatelessWidget {
  final double width, height, radius;
  final Gradient gradient;
  final Color glowColor;
  final Widget child;
  const _GlowBox({required this.width, required this.height, required this.radius,
    required this.gradient, required this.glowColor, required this.child});

  @override
  Widget build(BuildContext context) => Container(
    width: width, height: height,
    decoration: BoxDecoration(
      gradient: gradient, borderRadius: BorderRadius.circular(radius),
      boxShadow: [BoxShadow(
          color: glowColor.withAlpha(90), blurRadius: 28, spreadRadius: 3)],
    ),
    child: Center(child: child),
  );
}

// Animated entry: fade + slide
class _FI {
  final AnimationController ctrl;
  final double start, end;
  const _FI(this.ctrl, this.start, this.end);
}

class _Reveal extends StatelessWidget {
  final Widget child;
  final _FI fi;
  const _Reveal({super.key, required this.child, required this.fi});

  @override
  Widget build(BuildContext context) {
    final fade = CurvedAnimation(
        parent: fi.ctrl, curve: Interval(fi.start, fi.end, curve: Curves.easeOut));
    final slide = Tween<Offset>(begin: const Offset(0, 0.10), end: Offset.zero)
        .animate(CurvedAnimation(
        parent: fi.ctrl, curve: Interval(fi.start, fi.end, curve: Curves.easeOut)));
    return FadeTransition(opacity: fade,
        child: SlideTransition(position: slide, child: child));
  }
}

// Card shell
class _CardShell extends StatelessWidget {
  final Widget child;
  const _CardShell({required this.child});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: C.card, border: Border.all(color: C.border),
      borderRadius: BorderRadius.circular(18),
    ),
    child: child,
  );
}

// Dot + label
class _DotLabel extends StatelessWidget {
  final Color color;
  final String text;
  const _DotLabel({required this.color, required this.text});
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
    const SizedBox(width: 7),
    Text(text, style: const TextStyle(color: C.textLo, fontSize: 10,
        fontWeight: FontWeight.w700, letterSpacing: 0.09)),
  ]);
}

// Pill badge
class _Pill extends StatelessWidget {
  final String label;
  final Color textColor, bgColor, borderColor;
  final double fontSize;
  const _Pill({required this.label, required this.textColor,
    required this.bgColor, required this.borderColor, required this.fontSize});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: bgColor, border: Border.all(color: borderColor),
      borderRadius: BorderRadius.circular(100),
    ),
    child: Text(label, style: TextStyle(color: textColor,
        fontSize: fontSize, fontWeight: FontWeight.w700, letterSpacing: 0.06)),
  );
}

// Input tab chip
class _InputTab extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _InputTab({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) => Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: double.infinity,
        decoration: BoxDecoration(
          color: active ? C.blueDim : Colors.transparent,
          border: active ? Border.all(color: C.borderHi) : null,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(child: Text(label,
            style: TextStyle(
                color: active ? C.blue : C.textLo,
                fontSize: 13, fontWeight: FontWeight.w600))),
      ),
    ),
  );
}

// Dropdown card
class _DropCard extends StatelessWidget {
  final Color dot;
  final String label, value;
  final List<String> items;
  final ValueChanged<String> onChanged;
  const _DropCard({required this.dot, required this.label, required this.value,
    required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) => _CardShell(child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _DotLabel(color: dot, text: label),
      const SizedBox(height: 10),
      Container(
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: C.surface, border: Border.all(color: C.border),
          borderRadius: BorderRadius.circular(10),
        ),
        child: DropdownButtonHideUnderline(child: DropdownButton<String>(
          value: value, isExpanded: true,
          dropdownColor: C.card,
          icon: const Icon(Icons.keyboard_arrow_down_rounded,
              color: C.textLo, size: 18),
          style: const TextStyle(color: C.textHi, fontSize: 13),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (v) { if (v != null) onChanged(v); },
        )),
      ),
    ],
  ));
}

// Action button
class _ActionBtn extends StatefulWidget {
  final String label;
  final Color textColor, borderColor, bgColor;
  final VoidCallback onTap;
  const _ActionBtn({required this.label, required this.onTap,
    this.textColor = C.textMid, this.borderColor = C.border, this.bgColor = C.card});

  @override
  State<_ActionBtn> createState() => _ActionBtnState();
}

class _ActionBtnState extends State<_ActionBtn> {
  bool _pressed = false;
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTapDown: (_) => setState(() => _pressed = true),
    onTapUp: (_) { setState(() => _pressed = false); widget.onTap(); },
    onTapCancel: () => setState(() => _pressed = false),
    child: AnimatedScale(
      scale: _pressed ? 0.95 : 1.0,
      duration: const Duration(milliseconds: 100),
      child: Container(
        height: 42,
        decoration: BoxDecoration(
          color: widget.bgColor,
          border: Border.all(color: widget.borderColor),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Center(child: Text(widget.label,
            style: TextStyle(color: widget.textColor, fontSize: 12.5,
                fontWeight: FontWeight.w600))),
      ),
    ),
  );
}

// Feature tile
class _FeatureTile extends StatelessWidget {
  final String icon, title, desc;
  const _FeatureTile({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: C.cardAlt, border: Border.all(color: C.border),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(icon, style: const TextStyle(fontSize: 24)),
      const SizedBox(height: 10),
      Text(title, style: const TextStyle(color: C.textHi, fontSize: 13,
          fontWeight: FontWeight.w700)),
      const SizedBox(height: 5),
      Text(desc, style: const TextStyle(color: C.textLo, fontSize: 11, height: 1.55)),
    ]),
  );
}

// Dot loader animation
class _DotLoader extends StatefulWidget {
  const _DotLoader();
  @override
  State<_DotLoader> createState() => _DotLoaderState();
}

class _DotLoaderState extends State<_DotLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _ctrl,
    builder: (_, __) => Row(mainAxisSize: MainAxisSize.min, children: List.generate(3, (i) {
      final t = ((_ctrl.value - i * 0.2) % 1.0).clamp(0.0, 1.0);
      final scale = 0.6 + 0.4 * (t < 0.5 ? 2 * t : 2 - 2 * t);
      return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Transform.scale(scale: scale,
              child: Container(width: 7, height: 7,
                  decoration: BoxDecoration(
                      color: C.blue.withAlpha((scale * 200).round()),
                      shape: BoxShape.circle))));
    })),
  );
}
