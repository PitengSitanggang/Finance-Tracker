import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage>
    with TickerProviderStateMixin {
  // --- Animation Controllers ---
  late AnimationController _logoController;
  late AnimationController _pulseController;
  late AnimationController _ringController;
  late AnimationController _textController;
  late AnimationController _fadeOutController;

  // --- Animations ---
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _pulseScale;
  late Animation<double> _ringExpand;
  late Animation<double> _ringOpacity;
  late Animation<double> _textSlide;
  late Animation<double> _textOpacity;
  late Animation<double> _subtitleOpacity;
  late Animation<double> _loaderOpacity;
  late Animation<double> _fadeOut;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _startSequence();
  }

  void _initAnimations() {
    // 1. Logo bounces in (0 → 800ms)
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _logoScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.4, curve: Curves.easeIn),
      ),
    );

    // 2. Continuous pulse glow
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _pulseScale = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // 3. Expanding ring effect
    _ringController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _ringExpand = Tween<double>(begin: 0.8, end: 2.5).animate(
      CurvedAnimation(parent: _ringController, curve: Curves.easeOut),
    );
    _ringOpacity = Tween<double>(begin: 0.6, end: 0.0).animate(
      CurvedAnimation(parent: _ringController, curve: Curves.easeOut),
    );

    // 4. Text slides up (delayed)
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _textSlide = Tween<double>(begin: 30.0, end: 0.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOutCubic),
    );
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeIn),
    );
    _subtitleOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: const Interval(0.4, 1.0, curve: Curves.easeIn),
      ),
    );
    _loaderOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: const Interval(0.6, 1.0, curve: Curves.easeIn),
      ),
    );

    // 5. Fade out everything before navigation
    _fadeOutController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeOut = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _fadeOutController, curve: Curves.easeInCubic),
    );
  }

  void _startSequence() async {
    // Step 1: Logo entrance
    await Future.delayed(const Duration(milliseconds: 300));
    _logoController.forward();

    // Step 2: Start pulse + ring after logo lands
    await Future.delayed(const Duration(milliseconds: 600));
    _pulseController.repeat(reverse: true);
    _ringController.repeat();

    // Step 3: Text slides in
    await Future.delayed(const Duration(milliseconds: 400));
    _textController.forward();

    // Step 4: Wait then fade out & navigate
    await Future.delayed(const Duration(milliseconds: 2200));
    await _fadeOutController.forward();

    if (mounted) {
      context.go('/home');
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _pulseController.dispose();
    _ringController.dispose();
    _textController.dispose();
    _fadeOutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: Listenable.merge([
          _logoController,
          _pulseController,
          _ringController,
          _textController,
          _fadeOutController,
        ]),
        builder: (context, child) {
          return Opacity(
            opacity: _fadeOut.value.clamp(0.0, 1.0),
            child: _buildContent(),
          );
        },
      ),
    );
  }

  Widget _buildContent() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0D3B12), // Deep forest green
            Color(0xFF1B5E20), // Primary emerald
            Color(0xFF2E7D32), // Medium green
            Color(0xFF0A2E0F), // Dark accent
          ],
          stops: [0.0, 0.35, 0.65, 1.0],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // --- Background decorative particles ---
          ..._buildParticles(),

          // --- Expanding ring ---
          _buildExpandingRing(),

          // --- Main content ---
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 3),

              // Logo with pulse glow
              _buildAnimatedLogo(),

              const SizedBox(height: 32),

              // App title
              _buildTitle(),

              const SizedBox(height: 8),

              // Subtitle
              _buildSubtitle(),

              const Spacer(flex: 2),

              // Loading indicator
              _buildLoader(),

              const SizedBox(height: 48),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedLogo() {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Transform.scale(
          scale: _logoScale.value * _pulseScale.value,
          child: Opacity(
            opacity: _logoOpacity.value.clamp(0.0, 1.0),
            child: child,
          ),
        );
      },
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF43A047),
              Color(0xFF1B5E20),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4CAF50).withValues(alpha: 0.4),
              blurRadius: 30,
              spreadRadius: 8,
            ),
            BoxShadow(
              color: const Color(0xFF1B5E20).withValues(alpha: 0.3),
              blurRadius: 60,
              spreadRadius: 20,
            ),
          ],
        ),
        child: const Center(
          child: Icon(
            Icons.account_balance_wallet_rounded,
            size: 56,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildExpandingRing() {
    return AnimatedBuilder(
      animation: _ringController,
      builder: (context, child) {
        return Transform.scale(
          scale: _ringExpand.value,
          child: Opacity(
            opacity: _ringOpacity.value.clamp(0.0, 1.0),
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF4CAF50).withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTitle() {
    return AnimatedBuilder(
      animation: _textController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _textSlide.value),
          child: Opacity(
            opacity: _textOpacity.value.clamp(0.0, 1.0),
            child: child,
          ),
        );
      },
      child: ShaderMask(
        shaderCallback: (bounds) {
          return const LinearGradient(
            colors: [
              Colors.white,
              Color(0xFFA5D6A7),
              Colors.white,
            ],
          ).createShader(bounds);
        },
        child: const Text(
          'Finance Tracker',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _buildSubtitle() {
    return AnimatedBuilder(
      animation: _textController,
      builder: (context, child) {
        return Opacity(
          opacity: _subtitleOpacity.value.clamp(0.0, 1.0),
          child: child,
        );
      },
      child: Text(
        'Kelola Keuanganmu dengan Mudah',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Colors.white.withValues(alpha: 0.7),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildLoader() {
    return AnimatedBuilder(
      animation: _textController,
      builder: (context, child) {
        return Opacity(
          opacity: _loaderOpacity.value.clamp(0.0, 1.0),
          child: child,
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 160,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                minHeight: 3,
                backgroundColor: Colors.white.withValues(alpha: 0.15),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFF66BB6A),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Mempersiapkan data...',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.5),
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildParticles() {
    // Static decorative floating dots
    final particles = <Widget>[];
    final random = math.Random(42); // Fixed seed for consistency

    for (int i = 0; i < 20; i++) {
      final size = random.nextDouble() * 4 + 2;
      final top = random.nextDouble();
      final left = random.nextDouble();
      final opacity = random.nextDouble() * 0.15 + 0.05;

      particles.add(
        Positioned(
          top: MediaQuery.of(context).size.height * top,
          left: MediaQuery.of(context).size.width * left,
          child: AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              final shift = math.sin(
                    _pulseController.value * math.pi * 2 + i * 0.5,
                  ) *
                  3;
              return Transform.translate(
                offset: Offset(0, shift),
                child: child,
              );
            },
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: opacity),
              ),
            ),
          ),
        ),
      );
    }
    return particles;
  }
}