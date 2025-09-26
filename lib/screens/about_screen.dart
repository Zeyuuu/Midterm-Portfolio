import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final Set<String> _selected = {'Web Development', 'Mobile Apps'};

  // Compatible palette that looks great in light & dark
  ColorScheme _schemeOf(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    if (brightness == Brightness.dark) {
      return const ColorScheme.dark(
        primary: Color(0xFF8EA2FF),
        secondary: Color(0xFFB57BFF),
        tertiary: Color(0xFF2EE6A6),
        surface: Color(0xFF0E1220),
        surfaceVariant: Color(0xFF161B2C), // we’ll use this as a container
        outline: Color(0xFF2C3554), // we’ll derive outlineVariant from this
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

  // Compatibility helpers (in case your SDK doesn’t have surfaceContainerHighest/outlineVariant)
  Color _containerColor(ColorScheme cs) =>
      cs.brightness == Brightness.dark ? const Color(0xFF161B2C) : Colors.white;
  Color _outlineColor(ColorScheme cs) =>
      cs.brightness == Brightness.dark ? cs.outline.withOpacity(.7) : cs.outline;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 12))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static IconData _interestIcon(String label) {
    switch (label) {
      case 'Web Development':
        return Icons.web_rounded;
      case 'Mobile Apps':
        return Icons.phone_android_rounded;
      case 'Data Analysis':
        return Icons.analytics_outlined;
      case 'UI/UX Design':
        return Icons.design_services_rounded;
      case 'Cloud Computing':
        return Icons.cloud_queue_rounded;
      default:
        return Icons.star_border_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = _schemeOf(context);

    return Theme(
      // Local theme so your MaterialApp remains untouched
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
          titleTextStyle: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
        ),
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        body: Stack(
          children: [
            _HeroBackground(controller: _controller, scheme: cs),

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
                          child: Text('ZL',
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                color: cs.onPrimary,
                              )),
                        ),
                        const SizedBox(width: 10),
                        const Text('About Me'),
                      ],
                    ),
                    background: const SizedBox.expand(), // Background is painted by _HeroBackground
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _AnimatedIn(
                          delayMs: 50,
                          child: _GlassCard(
                            scheme: cs,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _GradientRingAvatar(
                                  size: 64,
                                  colors: [cs.primary, cs.tertiary],
                                  child: ClipOval(
                                    child: Image.asset(
                                      'Profile/PORTFOLIO PROFILE.jpg',
                                      width: 64,
                                      height: 64,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Zeuel Lalaguna',
                                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                fontWeight: FontWeight.w900,
                                                letterSpacing: .2,
                                              )),
                                      const SizedBox(height: 4),
                                      Text(
                                        'B.S. in Information Technology • Class of 2025',
                                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                              color: cs.onSurface.withOpacity(.75),
                                            ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        "I'm Zeuel Lalaguna, a Bachelor of Science in Information Technology student with a strong interest in technology, social media, and digital innovation. I enjoy learning new skills, creating engaging content, and exploring ways to apply IT solutions to real-world challenges. I'm adaptable, creative, and eager to grow both academically and professionally.",
                                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.45),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        _SectionHeader(scheme: cs, icon: Icons.school_rounded, label: 'Education'),
                        const SizedBox(height: 10),
                        _AnimatedIn(
                          delayMs: 120,
                          child: _GlassCard(
                            scheme: cs,
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _BadgeIcon(cs: cs, icon: Icons.workspace_premium_rounded),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('Bachelor of Science in Information Technology',
                                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                                    fontWeight: FontWeight.w800,
                                                  )),
                                          const SizedBox(height: 4),
                                          Text(
                                            'University of the Immaculate Conception',
                                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                  color: cs.onSurface.withOpacity(.75),
                                                ),
                                          ),
                                          const SizedBox(height: 2),
                                          Row(
                                            children: [
                                              Icon(Icons.calendar_today_rounded, size: 16, color: cs.onSurface.withOpacity(.6)),
                                              const SizedBox(width: 6),
                                              Text('Expected Graduation: 2026',
                                                  style: Theme.of(context).textTheme.bodySmall),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 22),

                        _SectionHeader(scheme: cs, icon: Icons.favorite_rounded, label: 'Interests'),
                        const SizedBox(height: 8),
                        _AnimatedIn(
                          delayMs: 180,
                          child: Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              for (final label in const [
                                'Web Development',
                                'Mobile Apps',
                                'Data Analysis',
                                'UI/UX Design',
                                'Cloud Computing',
                              ])
                                ChoiceChip(
                                  label: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(_interestIcon(label),
                                          size: 16,
                                          color: _selected.contains(label) ? cs.onPrimary : cs.primary),
                                      const SizedBox(width: 6),
                                      Text(label),
                                    ],
                                  ),
                                  selected: _selected.contains(label),
                                  onSelected: (v) => setState(() {
                                    if (v) _selected.add(label); else _selected.remove(label);
                                  }),
                                  backgroundColor: _containerColor(cs).withOpacity(.85),
                                  selectedColor: cs.primary,
                                  labelStyle: TextStyle(
                                    color: _selected.contains(label) ? cs.onPrimary : cs.onSurface,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  showCheckmark: false,
                                  side: BorderSide(
                                    color: _selected.contains(label) ? Colors.transparent : _outlineColor(cs),
                                  ),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  visualDensity: VisualDensity.compact,
                                ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 22),

                        _SectionHeader(scheme: cs, icon: Icons.workspace_premium_outlined, label: 'Skills & Expertise'),
                        const SizedBox(height: 10),
                        _AnimatedIn(
                          delayMs: 220,
                          child: Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: const [
                              _SkillPill(icon: Icons.code_rounded, label: 'Programming'),
                              _SkillPill(icon: Icons.phone_android_rounded, label: 'Mobile Development'),
                              _SkillPill(icon: Icons.storage_rounded, label: 'Database Management'),
                              _SkillPill(icon: Icons.web_rounded, label: 'Web Development'),
                              _SkillPill(icon: Icons.psychology_alt_rounded, label: 'Problem Solving'),
                              _SkillPill(icon: Icons.chat_bubble_outline_rounded, label: 'Communication'),
                            ],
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

class _SectionHeader extends StatelessWidget {
  final ColorScheme scheme;
  final IconData icon;
  final String label;
  const _SectionHeader({required this.scheme, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [scheme.primary, scheme.secondary], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 18, color: scheme.onPrimary),
        ),
        const SizedBox(width: 10),
        Text(label, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(width: 8),
        Expanded(child: Divider(thickness: 1, color: scheme.outline.withOpacity(.7))),
      ],
    );
  }
}

class _GradientRingAvatar extends StatelessWidget {
  final List<Color> colors;
  final Widget child;
  final double size;
  const _GradientRingAvatar({
    required this.colors,
    required this.child,
    this.size = 36,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2.2),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
        shape: BoxShape.circle,
      ),
      child: CircleAvatar(radius: size / 2, backgroundColor: colors.first, child: child),
    );
  }
}

class _BadgeIcon extends StatelessWidget {
  final ColorScheme cs;
  final IconData icon;
  const _BadgeIcon({required this.cs, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: cs.primary.withOpacity(.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.outline),
      ),
      child: Icon(icon, color: cs.primary),
    );
  }
}

class _SkillPill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SkillPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: cs.surfaceVariant, // container
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: cs.outline),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(cs.brightness == Brightness.dark ? .25 : .06),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [cs.primary, cs.secondary], begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 18, color: cs.onPrimary),
          ),
          const SizedBox(width: 10),
          Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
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