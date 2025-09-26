import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';

import 'projects_screen.dart';
import 'contact_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _bgController;

  // Palette designed to match AboutScreen and work in older SDKs
  ColorScheme _schemeOf(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    if (brightness == Brightness.dark) {
      return const ColorScheme.dark(
        primary: Color(0xFF8EA2FF),   // periwinkle
        secondary: Color(0xFFB57BFF), // orchid
        tertiary: Color(0xFF2EE6A6),  // mint
        surface: Color(0xFF0E1220),   // deep navy
        surfaceVariant: Color(0xFF161B2C),
        outline: Color(0xFF2C3554),
      );
    }
    return const ColorScheme.light(
      primary: Color(0xFF6C77FF),
      secondary: Color(0xFF9B59FF),
      tertiary: Color(0xFF2DD4BF),
      surface: Color(0xFFF6F7FF),
      surfaceVariant: Color(0xFFFFFFFF),
      outline: Color(0xFFE5E7F0),
    );
  }

  // Compatibility helpers (older Flutter without newer ColorScheme fields)
  // Removed unused _containerColor
  Color _outlineColor(ColorScheme cs) =>
      cs.brightness == Brightness.dark ? cs.outline.withOpacity(.7) : cs.outline;

  @override
  void initState() {
    super.initState();
    _bgController = AnimationController(vsync: this, duration: const Duration(seconds: 12))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _bgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = _schemeOf(context);

    return Theme(
      // Local theme so your global MaterialApp theme stays as-is
      data: Theme.of(context).copyWith(
        useMaterial3: true,
        colorScheme: cs,
        scaffoldBackgroundColor: cs.surface,
        textTheme: Theme.of(context).textTheme.apply(
              bodyColor: cs.brightness == Brightness.dark ? Colors.white : const Color(0xFF0F172A),
              displayColor: cs.brightness == Brightness.dark ? Colors.white : const Color(0xFF0F172A),
            ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: cs.brightness == Brightness.dark ? Colors.white : const Color(0xFF0F172A),
          elevation: 0,
          centerTitle: false,
          titleTextStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: cs.primary,
            foregroundColor: cs.onPrimary,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 0,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: cs.primary,
            side: BorderSide(color: _outlineColor(cs)),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        body: Stack(
          children: [
            _HeroBackground(controller: _bgController, scheme: cs),

            CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 220,
                  flexibleSpace: FlexibleSpaceBar(
                    titlePadding: const EdgeInsetsDirectional.only(start: 16, bottom: 14),
                    title: Row(
                      children: [
                        _GradientRingAvatar(
                          colors: [cs.primary, cs.secondary],
                          size: 36,
                        ),
                        const SizedBox(width: 10),
                        const Text('Home'),
                      ],
                    ),
                    background: const SizedBox.expand(), // bg painted by _HeroBackground
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // HEADER CARD (Glass)
                        _AnimatedIn(
                          delayMs: 40,
                          child: _GlassCard(
                            scheme: cs,
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _GradientRingAvatar(
                                      colors: [cs.primary, cs.tertiary],
                                      size: 72,
                                      image: const AssetImage('Profile/PORTFOLIO PROFILE.jpg'),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('Zeuel Lalaguna',
                                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                    fontWeight: FontWeight.w900,
                                                  )),
                                          const SizedBox(height: 6),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: cs.primary.withOpacity(.12),
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(color: _outlineColor(cs)),
                                            ),
                                            child: Text('BSIT Student',
                                                style: TextStyle(
                                                  color: cs.primary,
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 12,
                                                )),
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              Icon(Icons.location_on_rounded, size: 16, color: cs.onSurface.withOpacity(.6)),
                                              const SizedBox(width: 6),
                                              Expanded(
                                                child: Text(
                                                  'Davao City, Philippines',
                                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                        color: cs.onSurface.withOpacity(.8),
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  'Passionate about technology and innovation. I enjoy learning new skills, creating engaging content, and exploring ways to apply IT solutions to real-world challenges.',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.45),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 14),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: const [
                                    _StatItem(value: '12', label: 'Projects'),
                                    _StatItem(value: '4+', label: 'Years Learning'),
                                    _StatItem(value: '6', label: 'Skills'),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // QUICK ACTIONS
                        _AnimatedIn(
                          delayMs: 120,
                          child: Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ProjectsScreen()));
                                  },
                                  icon: const Icon(Icons.code_rounded),
                                  label: const Text('View Projects'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () {
                                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactScreen()));
                                  },
                                  icon: const Icon(Icons.mail_outline_rounded),
                                  label: const Text('Get in Touch'),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // SECTION HEADER
                        _AnimatedIn(
                          delayMs: 180,
                          child: Row(
                            children: [
                              _SectionBadge(cs: cs, icon: Icons.history_rounded),
                              const SizedBox(width: 10),
                              Text('Recent Projects',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                              const SizedBox(width: 8),
                              const Expanded(child: Divider()),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (_) => const ProjectsScreen()));
                                },
                                child: const Text('View All'),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),

                        // RECENT PROJECTS
                        _AnimatedIn(
                          delayMs: 220,
                          child: _ProjectCard(
                            cs: cs,
                            title: 'Student Management System',
                            subtitle: 'PHP • MySQL • Bootstrap',
                            status: 'Completed',
                            icon: Icons.school_rounded,
                          ),
                        ),
                        _AnimatedIn(
                          delayMs: 260,
                          child: _ProjectCard(
                            cs: cs,
                            title: 'Mobile Task Manager',
                            subtitle: 'Java • Android • SQLite',
                            status: 'In Progress',
                            icon: Icons.task_alt_rounded,
                          ),
                        ),

                        const SizedBox(height: 36),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------------------------- BACKGROUND ---------------------------- */

class _HeroBackground extends StatelessWidget {
  final AnimationController controller;
  final ColorScheme scheme;
  const _HeroBackground({required this.controller, required this.scheme});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final t = Curves.easeInOut.transform(controller.value);
        final primary = Color.lerp(scheme.primary, scheme.secondary, t * .25)!;
        final secondary = Color.lerp(scheme.secondary, scheme.tertiary, (1 - t) * .25)!;

        return Stack(
          fit: StackFit.expand,
          children: [
            // Top gradient wash
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [primary.withOpacity(.75), Colors.transparent],
                  stops: const [0, .55],
                ),
              ),
            ),
            // Base surface (readability)
            Container(color: scheme.surface.withOpacity(.9)),

            // Soft blobs
            _SoftBlob(offset: Offset(-60 + 10 * t, -40 + 8 * (1 - t)), diameter: 260, color: primary.withOpacity(.32), blur: 50),
            _SoftBlob(offset: Offset(180 - 14 * t, 90 + 6 * t), diameter: 200, color: secondary.withOpacity(.28), blur: 44),
            _SoftBlob(offset: Offset(-10 + 8 * (1 - t), 210 - 6 * t), diameter: 170, color: scheme.tertiary.withOpacity(.18), blur: 36),

            // Vignette
            IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.3, -0.75),
                    radius: 1.1,
                    colors: [Colors.transparent, Colors.black.withOpacity(scheme.brightness == Brightness.dark ? 0.10 : 0.04)],
                    stops: const [0.6, 1.0],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SoftBlob extends StatelessWidget {
  final Offset offset;
  final double diameter;
  final Color color;
  final double blur;

  const _SoftBlob({
    required this.offset,
    required this.diameter,
    required this.color,
    required this.blur,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: offset.dx,
      top: offset.dy,
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(diameter),
          boxShadow: [BoxShadow(color: color, blurRadius: blur, spreadRadius: blur * 0.35)],
        ),
      ),
    );
  }
}

/* --------------------------------- CARDS ---------------------------------- */

class _GlassCard extends StatelessWidget {
  final Widget child;
  final ColorScheme scheme;
  final EdgeInsetsGeometry padding;
  const _GlassCard({
    required this.child,
    required this.scheme,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = (scheme.outline).withOpacity(.7);
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: (scheme.brightness == Brightness.dark
                    ? Colors.white.withOpacity(.06)
                    : Colors.white.withOpacity(.65))
                .withOpacity(.9),
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(scheme.brightness == Brightness.dark ? .35 : .08),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

/* ---------------------------- SMALL UI PARTS ------------------------------- */

// ...existing _GlassCard...

class _GradientRingAvatar extends StatelessWidget {
  final List<Color> colors;
  final double size;
  final ImageProvider? image;

  const _GradientRingAvatar({
    required this.colors,
    this.size = 36,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2.2),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
        shape: BoxShape.circle,
      ),
      child: CircleAvatar(
        radius: size / 2,
        backgroundColor: colors.first,
        backgroundImage: image,
      ),
    );
  }
}

class _SectionBadge extends StatelessWidget {
  final ColorScheme cs;
  final IconData icon;
  const _SectionBadge({required this.cs, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: cs.primary.withOpacity(.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.outline),
      ),
      child: Icon(icon, color: cs.primary, size: 18),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: cs.brightness == Brightness.dark ? Colors.white : const Color(0xFF0F172A),
            fontWeight: FontWeight.w900,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(color: cs.onSurface.withOpacity(.7), fontSize: 12)),
      ],
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final ColorScheme cs;
  final String title;
  final String subtitle;
  final String status;
  final IconData icon;

  const _ProjectCard({
    required this.cs,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isCompleted = status.toLowerCase().contains('complete');
    final badgeBg = isCompleted ? Colors.green.withOpacity(.14) : Colors.orange.withOpacity(.14);
    final badgeText = isCompleted ? Colors.green[800] : Colors.orange[800];

    return _GlassCard(
      scheme: cs,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: cs.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: cs.outline),
            ),
            child: Icon(icon, size: 28, color: cs.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: cs.primary)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: (badgeText ?? Colors.black).withOpacity(.2)),
            ),
            child: Text(status, style: const TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

/* -------------------------- BACK-COMPATIBLE ANIM -------------------------- */

class _AnimatedIn extends StatefulWidget {
  final Widget child;
  final int delayMs;
  const _AnimatedIn({
    required this.child,
    this.delayMs = 0,
  });

  @override
  State<_AnimatedIn> createState() => _AnimatedInState();
}

class _AnimatedInState extends State<_AnimatedIn> with SingleTickerProviderStateMixin {
  late final AnimationController _ac;
  late final Animation<double> _opacity;
  late final Animation<Offset> _offset;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _ac = AnimationController(vsync: this, duration: const Duration(milliseconds: 520));
    final curve = CurvedAnimation(parent: _ac, curve: Curves.easeOutCubic);
    _opacity = Tween<double>(begin: 0, end: 1).animate(curve);
    _offset = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero).animate(curve);
    _timer = Timer(Duration(milliseconds: widget.delayMs), _ac.forward);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _offset, child: widget.child),
    );
  }
}
