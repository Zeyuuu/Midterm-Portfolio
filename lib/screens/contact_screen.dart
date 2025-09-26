import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _bgController;

  // Same palette as your other screens (works on older Flutter SDKs)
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

    const email = 'zlalaguna_200000000121@uic.edu.ph';
    const phone = '09914392420';
    // Use a clean Google Maps universal search URL (properly encoded)
    final mapsQuery = Uri.encodeComponent('7°03\'27.2"N 125°35\'59.9"E Davao City, Philippines');
    final mapsUrl = 'https://www.google.com/maps/search/?api=1&query=$mapsQuery';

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
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: cs.primary),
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
                        const Text('Contact'),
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
                        // Intro / CTA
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
                                  size: 72,
                                  image: const AssetImage('Profile/PORTFOLIO PROFILE.jpg'),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Get In Touch',
                                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                fontWeight: FontWeight.w900,
                                              )),
                                      const SizedBox(height: 6),
                                      Text(
                                        "I'm always open to discussing new opportunities, collaborations, or just having a friendly chat about technology!",
                                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.45),
                                      ),
                                      const SizedBox(height: 12),
                                      Row(
                                        children: [
                                          ElevatedButton.icon(
                                            onPressed: () => _composeEmail(email: email),
                                            icon: const Icon(Icons.email_rounded),
                                            label: const Text('Email Me'),
                                          ),
                                          const SizedBox(width: 10),
                                          OutlinedButton.icon(
                                            onPressed: () => _callPhone(phone),
                                            icon: const Icon(Icons.call_rounded),
                                            label: const Text('Call Me'),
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

                        // Contact details list
                        _AnimatedIn(
                          delayMs: 100,
                          child: _GlassCard(
                            scheme: cs,
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    _SectionBadge(cs: cs, icon: Icons.contact_mail_rounded),
                                    const SizedBox(width: 10),
                                    Text('Contact Details',
                                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                                    const SizedBox(width: 8),
                                    Expanded(child: Divider(color: _outlineColor(cs))),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                _ContactTile(
                                  cs: cs,
                                  icon: Icons.email_rounded,
                                  label: 'Email',
                                  value: email,
                                  onTap: () => _composeEmail(email: email),
                                  trailing: [
                                    _MiniAction(
                                      icon: Icons.copy_rounded,
                                      tooltip: 'Copy',
                                      onTap: () => _copyToClipboard(email),
                                    ),
                                    _MiniAction(
                                      icon: Icons.open_in_new_rounded,
                                      tooltip: 'Open mail app',
                                      onTap: () => _composeEmail(email: email),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),

                                _ContactTile(
                                  cs: cs,
                                  icon: Icons.phone_rounded,
                                  label: 'Phone',
                                  value: phone,
                                  onTap: () => _callPhone(phone),
                                  trailing: [
                                    _MiniAction(
                                      icon: Icons.copy_rounded,
                                      tooltip: 'Copy',
                                      onTap: () => _copyToClipboard(phone),
                                    ),
                                    _MiniAction(
                                      icon: Icons.open_in_new_rounded,
                                      tooltip: 'Call',
                                      onTap: () => _callPhone(phone),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),

                                _ContactTile(
                                  cs: cs,
                                  icon: Icons.location_on_rounded,
                                  label: 'Location',
                                  value: "7°03'27.2\"N 125°35'59.9\"E\n",
                                  hint: 'Tap to view on map',
                                  onTap: () => _openExternal(mapsUrl),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Resume
                        _AnimatedIn(
                          delayMs: 160,
                          child: _GlassCard(
                            scheme: cs,
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    _SectionBadge(cs: cs, icon: Icons.picture_as_pdf_rounded),
                                    const SizedBox(width: 10),
                                    Text('Résumé',
                                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                                    const SizedBox(width: 8),
                                    Expanded(child: Divider(color: _outlineColor(cs))),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text('Get a copy of my latest résumé with details about my experience and skills.',
                                    style: Theme.of(context).textTheme.bodyMedium),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    ElevatedButton.icon(
                                      onPressed: () {
                                        // TODO: Replace with your PDF link or asset
                                        // Example (asset on mobile/desktop):  assets/resume.pdf
                                        // Example (web): public URL
                                        _snack('Resume link coming soon');
                                      },
                                      icon: const Icon(Icons.download_rounded),
                                      label: const Text('Download PDF'),
                                    ),
                                    const SizedBox(width: 10),
                                    TextButton.icon(
                                      onPressed: () => _snack('Preview coming soon'),
                                      icon: const Icon(Icons.visibility_rounded),
                                      label: const Text('Preview'),
                                    ),
                                  ],
                                )
                              ],
                            ),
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

  /* ------------------------------- Actions -------------------------------- */

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
    );
  }

  Future<void> _copyToClipboard(String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    _snack('Copied to clipboard');
  }

  Future<void> _openExternal(String url) async {
    final uri = Uri.parse(url);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) _snack('Could not open link');
  }

  Future<void> _composeEmail({required String email}) async {
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {
        'subject': 'Hello Zeuel — From your Portfolio',
        'body': 'Hi Zeuel,%0D%0A%0D%0A',
      },
    );
    final ok = await launchUrl(uri);
    if (!ok) _snack('Could not open mail app');
  }

  Future<void> _callPhone(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    final ok = await launchUrl(uri);
    if (!ok) _snack('Could not open dialer');
  }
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

class _GradientRingAvatar extends StatelessWidget {
  final List<Color> colors;
  final double size;
  final ImageProvider? image;
  final Widget? child;

  const _GradientRingAvatar({
    required this.colors,
    this.size = 36,
    this.image,
    this.child,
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
        child: image == null ? child : null,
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

class _ContactTile extends StatelessWidget {
  final ColorScheme cs;
  final IconData icon;
  final String label;
  final String value;
  final String? hint;
  final VoidCallback onTap;
  final List<Widget> trailing;

  const _ContactTile({
    required this.cs,
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.hint,
    this.trailing = const [],
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: cs.primary.withOpacity(.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: cs.outline),
            ),
            padding: const EdgeInsets.all(10),
            child: Icon(icon, color: cs.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 2),
                  Text(value),
                  if (hint != null)
                    Text(hint!, style: TextStyle(color: cs.primary, fontSize: 12)),
                ],
              ),
            ),
          ),
          if (trailing.isNotEmpty) Row(children: trailing),
        ],
      ),
    );
  }
}

class _MiniAction extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  const _MiniAction({required this.icon, required this.tooltip, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(left: 6.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Tooltip(
          message: tooltip,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: cs.surfaceVariant,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: cs.outline),
            ),
            child: Icon(icon, size: 16, color: cs.primary),
          ),
        ),
      ),
    );
  }
}

/* ------------------------- BACK-COMPATIBLE ANIMATION ---------------------- */

class _AnimatedIn extends StatefulWidget {
  final Widget child;
  final int delayMs;
  final Duration duration;
  const _AnimatedIn({
    required this.child,
    this.delayMs = 0,
    this.duration = const Duration(milliseconds: 520),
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
    _ac = AnimationController(vsync: this, duration: widget.duration);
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
