import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _bgController;

  // Palette to match Home/About and work on older Flutter versions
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

  // Compatibility helpers for older SDKs (no outlineVariant/surfaceContainerHighest)
  Color _containerColor(ColorScheme cs) =>
      cs.brightness == Brightness.dark ? const Color(0xFF161B2C) : Colors.white;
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

    // Your projects data (you can add more here)
    final projects = <_Project>[
      _Project(
        image: 'Profile/Confi.jpg',
        title: 'Student Management System',
        tech: ['PHP', 'MySQL', 'Bootstrap'],
        status: 'Completed',
        description:
            'Comprehensive system for managing student records, grades, and enrollment with responsive design and secure authentication.',
      ),
      _Project(
        image: 'Profile/Task.jpg',
        title: 'Mobile Task Manager',
        tech: ['Java', 'Android', 'SQLite'],
        status: 'In Progress',
        description:
            'Productivity app with task scheduling, push notifications, and offline data synchronization for seamless user experience.',
      ),
    ];

    return Theme(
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
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: cs.primary,
            side: BorderSide(color: _outlineColor(cs)),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: cs.primary,
            foregroundColor: cs.onPrimary,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 0,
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
                        const Text('Projects'),
                      ],
                    ),
                    background: const SizedBox.expand(), // bg painted beneath
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _AnimatedIn(
                          delayMs: 60,
                          child: Text(
                            'My Projects',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w900,
                                ),
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Responsive grid via Wrap + SizedBox
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final isWide = constraints.maxWidth >= 720;
                            final gap = 14.0;
                            final itemWidth = isWide
                                ? (constraints.maxWidth - gap) / 2
                                : constraints.maxWidth;
                            return Wrap(
                              spacing: gap,
                              runSpacing: gap,
                              children: [
                                for (int i = 0; i < projects.length; i++)
                                  SizedBox(
                                    width: itemWidth,
                                    child: _AnimatedIn(
                                      delayMs: 100 + i * 60,
                                      child: _ProjectCard(
                                        cs: cs,
                                        project: projects[i],
                                        containerColor: _containerColor(cs),
                                        outlineColor: _outlineColor(cs),
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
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

/* ------------------------------ DATA MODEL ------------------------------ */

class _Project {
  final String image;
  final String title;
  final List<String> tech;
  final String status;
  final String description;

  const _Project({
    required this.image,
    required this.title,
    required this.tech,
    required this.status,
    required this.description,
  });
}

/* ------------------------------ BACKGROUND ------------------------------ */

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
            // Base surface for readability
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

class _ProjectCard extends StatelessWidget {
  final ColorScheme cs;
  final _Project project;
  final Color containerColor;
  final Color outlineColor;

  const _ProjectCard({
    required this.cs,
    required this.project,
    required this.containerColor,
    required this.outlineColor,
  });

  @override
  Widget build(BuildContext context) {
    final isCompleted = project.status.toLowerCase().contains('complete');
    final badgeBg = isCompleted ? Colors.green.withOpacity(.14) : Colors.orange.withOpacity(.14);
    final badgeText = isCompleted ? Colors.green[800] : Colors.orange[800];

    return _GlassCard(
      scheme: cs,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image header with overlay and status chip
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Stack(
              children: [
                // Project image
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.asset(
                    project.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: cs.surfaceVariant,
                      child: Icon(Icons.image_not_supported, size: 48, color: cs.onSurface.withOpacity(.4)),
                    ),
                  ),
                ),

                // Gradient overlay for text legibility
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(.12),
                          Colors.transparent,
                          Colors.black.withOpacity(.25),
                        ],
                        stops: const [0.0, 0.5, 1.0],
                      ),
                    ),
                  ),
                ),

                // Status chip
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: (badgeText ?? Colors.black).withOpacity(.25)),
                    ),
                    child: Text(project.status,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: badgeText,
                        )),
                  ),
                ),
              ],
            ),
          ),

          // Body
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(project.title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),

                // Tech chips
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final t in project.tech)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: containerColor,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: outlineColor),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(cs.brightness == Brightness.dark ? .25 : .05),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.circle, size: 6, color: cs.primary),
                            const SizedBox(width: 6),
                            Text(t, style: const TextStyle(fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 10),
                Text(project.description, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.45)),
                const SizedBox(height: 12),

                // Actions
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Project details coming soon'),
                            behavior: SnackBarBehavior.floating,
                            duration: Duration(milliseconds: 1200),
                          ),
                        );
                      },
                      icon: const Icon(Icons.info_outline_rounded),
                      label: const Text('Details'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Open project link'),
                            behavior: SnackBarBehavior.floating,
                            duration: Duration(milliseconds: 1200),
                          ),
                        );
                      },
                      icon: const Icon(Icons.open_in_new_rounded),
                      label: const Text('View Project'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* -------------------------------- GLASS CARD ------------------------------ */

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

/* ----------------------------- AVATAR (RING) ------------------------------ */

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

/* ------------------------- BACK-COMPATIBLE ANIMATION ---------------------- */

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
