import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// Section badge widget (copied from home_screen.dart for consistency)
class _SectionBadge extends StatelessWidget {
  final ColorScheme cs;
  final IconData icon;
  const _SectionBadge({required this.cs, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: cs.primary.withAlpha((0.12 * 255).toInt()),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.outline),
      ),
      child: Icon(icon, color: cs.primary, size: 18),
    );
  }
}

class GitHubScreen extends StatefulWidget {
  const GitHubScreen({super.key});

  @override
  State<GitHubScreen> createState() => _GitHubScreenState();
}

class _GitHubScreenState extends State<GitHubScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _bgController;

  // Palette to match your other screens + older Flutter compatibility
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

  // Helpers for older SDKs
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

    // --- DATA (you can edit these) ---
    const handle = 'Zeyuuu';
    const profileUrl = 'https://github.com/Zeyuuu';
    final repos = <_Repo>[
      _Repo(
        name: 'LMS',
        language: 'TypeScript',
        description: 'Language Management System',
        stars: 5,
        forks: 1,
        watchers: 3,
        updated: 'Jan 8, 2024',
        url: 'https://github.com/Zeyuuu/LMS',
      ),
      _Repo(
        name: 'Cypress-FastAPI',
        language: 'Javascript',
        description: 'Testing for Cypress',
        stars: 8,
        forks: 2,
        watchers: 4,
        updated: 'Jan 5, 2024',
        url: 'https://github.com/Zeyuuu/CYPRESS-FASTAPI',
      ),
      _Repo(
        name: 'Final Project for Mobile Development',
        language: 'C++',
        description: 'Mobile Development Final Project',
        stars: 3,
        forks: 0,
        watchers: 2,
        updated: 'Jan 3, 2024',
        url: 'https://github.com/Zeyuuu/MY_FINAL_PROJECT',
      ),
    ];

    final totalStars = repos.fold<int>(0, (sum, r) => sum + r.stars);
    final totalWatchers = repos.fold<int>(0, (sum, r) => sum + r.watchers);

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
                        const Text('GitHub'),
                      ],
                    ),
                    background: const SizedBox.expand(),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // PROFILE CARD
                        _AnimatedIn(
                          delayMs: 40,
                          child: _GlassCard(
                            scheme: cs,
                            padding: const EdgeInsets.all(18),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _GradientRingAvatar(
                                  colors: [cs.primary, cs.tertiary],
                                  size: 80,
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
                                      Row(
                                        children: [
                                          Icon(Icons.alternate_email_rounded, size: 16, color: cs.primary),
                                          const SizedBox(width: 6),
                                          Text('@$handle',
                                              style: TextStyle(
                                                color: cs.primary,
                                                fontWeight: FontWeight.w700,
                                              )),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          Icon(Icons.location_on_rounded, size: 16, color: cs.onSurface.withOpacity(.6)),
                                          const SizedBox(width: 6),
                                          Text('Davao City, Philippines',
                                              style: TextStyle(color: cs.onSurface.withOpacity(.8))),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Wrap(
                                        spacing: 10,
                                        runSpacing: 10,
                                        children: const [
                                          _ProfileStat(value: '3', label: 'Featured Repos'),
                                          _ProfileStat(value: '5', label: 'Followers'), // You can fill real numbers later
                                          _ProfileStat(value: '32', label: 'Following'),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      Row(
                                        children: [
                                          ElevatedButton.icon(
                                            onPressed: () => _open(profileUrl),
                                            icon: const Icon(Icons.open_in_new_rounded),
                                            label: const Text('Open Profile'),
                                          ),
                                          const SizedBox(width: 10),
                                          OutlinedButton.icon(
                                            onPressed: () => _open(profileUrl),
                                            icon: const Icon(Icons.link_rounded),
                                            label: Text('github.com/$handle'),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // HIGHLIGHTS
                        _AnimatedIn(
                          delayMs: 100,
                          child: _GlassCard(
                            scheme: cs,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            child: Row(
                              children: [
                                _Highlight(icon: Icons.folder_open_rounded, label: 'Repositories', value: repos.length.toString()),
                                _DividerDot(cs: cs),
                                _Highlight(icon: Icons.star_rounded, label: 'Stars', value: totalStars.toString()),
                                _DividerDot(cs: cs),
                                _Highlight(icon: Icons.remove_red_eye_rounded, label: 'Watchers', value: totalWatchers.toString()),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 22),

                        // SECTION HEADER
                        _AnimatedIn(
                          delayMs: 160,
                          child: Row(
                            children: [
                              _SectionBadge(cs: cs, icon: Icons.book_rounded),
                              const SizedBox(width: 10),
                              Text('Featured Repositories',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                              const SizedBox(width: 8),
                              const Expanded(child: Divider()),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),

                        // REPO CARDS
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
                                for (int i = 0; i < repos.length; i++)
                                  SizedBox(
                                    width: itemWidth,
                                    child: _AnimatedIn(
                                      delayMs: 200 + i * 60,
                                      child: _RepoCard(
                                        cs: cs,
                                        repo: repos[i],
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

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open link'), behavior: SnackBarBehavior.floating),
      );
    }
  }
}

/* ------------------------------- DATA MODEL ------------------------------- */

class _Repo {
  final String name;
  final String language;
  final String description;
  final int stars;
  final int forks;
  final int watchers;
  final String updated;
  final String url;

  const _Repo({
    required this.name,
    required this.language,
    required this.description,
    required this.stars,
    required this.forks,
    required this.watchers,
    required this.updated,
    required this.url,
  });
}

/* ------------------------------- BACKGROUND ------------------------------- */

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
            Container(color: scheme.surface.withOpacity(.9)),
            _SoftBlob(offset: Offset(-60 + 10 * t, -40 + 8 * (1 - t)), diameter: 260, color: primary.withOpacity(.32), blur: 50),
            _SoftBlob(offset: Offset(180 - 14 * t, 90 + 6 * t), diameter: 200, color: secondary.withOpacity(.28), blur: 44),
            _SoftBlob(offset: Offset(-10 + 8 * (1 - t), 210 - 6 * t), diameter: 170, color: scheme.tertiary.withOpacity(.18), blur: 36),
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

class _RepoCard extends StatelessWidget {
  final ColorScheme cs;
  final _Repo repo;
  final Color containerColor;
  final Color outlineColor;

  const _RepoCard({
    required this.cs,
    required this.repo,
    required this.containerColor,
    required this.outlineColor,
  });

  @override
  Widget build(BuildContext context) {
    // language colors (simple map)
    final langColor = _langColor(repo.language, cs);

    return _GlassCard(
      scheme: cs,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row: name + language chip
          Row(
            children: [
              Expanded(
                child: Text(
                  repo.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: outlineColor),
                ),
                child: Row(
                  children: [
                    Icon(Icons.circle, size: 8, color: langColor),
                    const SizedBox(width: 6),
                    Text(
                      repo.language,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          Text(
            repo.description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.45),
          ),

          const SizedBox(height: 12),

          // Stats row
          Row(
            children: [
              Icon(Icons.star_rounded, size: 18, color: cs.onSurface.withOpacity(.8)),
              Text(' ${repo.stars}   '),
              Icon(Icons.call_split_rounded, size: 18, color: cs.onSurface.withOpacity(.8)),
              Text(' ${repo.forks}   '),
              Icon(Icons.remove_red_eye_rounded, size: 18, color: cs.onSurface.withOpacity(.8)),
              Text(' ${repo.watchers}   '),
              const Spacer(),
              Icon(Icons.calendar_today_rounded, size: 14, color: cs.onSurface.withOpacity(.7)),
              Text(' ${repo.updated}', style: TextStyle(color: cs.onSurface.withOpacity(.8))),
            ],
          ),

          const SizedBox(height: 12),

          // Actions
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () => _open(repo.url, context),
                icon: const Icon(Icons.open_in_new_rounded),
                label: const Text('View on GitHub'),
              ),
              const SizedBox(width: 10),
              TextButton.icon(
                onPressed: () => _open(repo.url, context),
                icon: const Icon(Icons.code_rounded),
                label: const Text('Source'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _langColor(String language, ColorScheme cs) {
    switch (language.toLowerCase()) {
      case 'typescript':
        return const Color(0xFF3178C6);
      case 'javascript':
        return const Color(0xFFF7DF1E);
      case 'dart':
        return const Color(0xFF0175C2);
      case 'php':
        return const Color(0xFF777BB3);
      case 'java':
        return const Color(0xFFEA2D2E);
      case 'kotlin':
        return const Color(0xFF7F52FF);
      case 'html':
        return const Color(0xFFE34F26);
      case 'css':
        return const Color(0xFF2965F1);
      case 'python':
        return const Color(0xFF3776AB);
      default:
        return cs.primary;
    }
  }

  Future<void> _open(String url, BuildContext context) async {
    final uri = Uri.parse(url);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open repository'), behavior: SnackBarBehavior.floating),
      );
    }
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

/* ---------------------------- SMALL UI PARTS ------------------------------- */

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

class _ProfileStat extends StatelessWidget {
  final String value;
  final String label;
  const _ProfileStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: cs.primary.withOpacity(.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
          Text(label, style: TextStyle(color: cs.onSurface.withOpacity(.8), fontSize: 12)),
        ],
      ),
    );
  }
}

class _Highlight extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _Highlight({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: cs.primary),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: const TextStyle(fontWeight: FontWeight.w900)),
              Text(label, style: TextStyle(color: cs.onSurface.withOpacity(.8), fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

class _DividerDot extends StatelessWidget {
  final ColorScheme cs;
  const _DividerDot({required this.cs});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 28,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      color: cs.outline.withOpacity(.7),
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