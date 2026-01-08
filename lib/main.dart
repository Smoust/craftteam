import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';

void main() {
  setUrlStrategy(const HashUrlStrategy());
  runApp(const CraftTeamApp());
}

class CraftTeamApp extends StatelessWidget {
  const CraftTeamApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF0F766E);
    const accent = Color(0xFFF6B14A);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Craft Team | Team Management',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          brightness: Brightness.light,
        ).copyWith(secondary: accent),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        textTheme: Typography.blackCupertino.apply(
          displayColor: const Color(0xFF0D1B2A),
          bodyColor: const Color(0xFF1B263B),
        ),
        chipTheme: ChipThemeData(
          side: BorderSide.none,
          backgroundColor: primary.withOpacity(0.08),
          labelStyle: const TextStyle(fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
      home: const CraftTeamHome(),
    );
  }
}

class CraftTeamHome extends StatelessWidget {
  const CraftTeamHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 960;
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _HeroSection(isWide: isWide),
                  _SectionShell(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _SectionHeader(
                          eyebrow: 'Why Craft Team',
                          title:
                              'Keep every squad in sync without the admin drag',
                          subtitle:
                              'Plan smarter, communicate faster, and see progress in one glance. Craft Team keeps your managers and crews aligned so execution stays smooth.',
                        ),
                        const SizedBox(height: 24),
                        _FeatureGrid(isWide: isWide),
                      ],
                    ),
                  ),
                  _MetricsStrip(isWide: isWide),
                  _SectionShell(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _SectionHeader(
                          eyebrow: 'How it works',
                          title: 'Clarity from kickoff to delivery',
                          subtitle:
                              'Craft Team removes friction at every step so teams can focus on moving work forward.',
                        ),
                        const SizedBox(height: 24),
                        _StepsTimeline(isWide: isWide),
                      ],
                    ),
                  ),
                  _CallToAction(isWide: isWide),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    const gradientStart = Color(0xFF0E1A2B);
    const gradientEnd = Color(0xFF0B3A42);
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.only(bottom: 48),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [gradientStart, gradientEnd],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              _TopBar(isWide: isWide),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isWide ? 120 : 24,
                  vertical: 32,
                ),
                child: Flex(
                  direction: isWide ? Axis.horizontal : Axis.vertical,
                  crossAxisAlignment: isWide
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: isWide ? 6 : 0,
                      child: Column(
                        crossAxisAlignment: isWide
                            ? CrossAxisAlignment.start
                            : CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 12),
                          Chip(
                            avatar: const Icon(
                              Icons.flash_on,
                              color: Color(0xFF0F766E),
                            ),
                            label: const Text('All-in-one team command'),
                            backgroundColor: Colors.white.withOpacity(0.12),
                            labelStyle: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Craft Team keeps leaders and crews moving as one.',
                            style: Theme.of(context).textTheme.displayMedium
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -1.2,
                                  height: 1.05,
                                ),
                            textAlign: isWide
                                ? TextAlign.left
                                : TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'A focused operating space for assigning work, tracking momentum, and sharing updates without juggling disconnected tools.',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(color: Colors.white70, height: 1.4),
                            textAlign: isWide
                                ? TextAlign.left
                                : TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            alignment: isWide
                                ? WrapAlignment.start
                                : WrapAlignment.center,
                            children: [
                              ElevatedButton(
                                onPressed: () {},
                                child: const Text('Book a demo'),
                              ),
                              OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                    color: Colors.white70,
                                    width: 1.3,
                                  ),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 22,
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  textStyle: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                                onPressed: () {},
                                child: const Text('See product tour'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          _HeroStats(isWide: isWide),
                        ],
                      ),
                    ),
                    if (isWide)
                      const SizedBox(width: 48)
                    else
                      const SizedBox(height: 36),
                    Expanded(
                      flex: isWide ? 5 : 0,
                      child: _GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _MiniHeader(
                              icon: Icons.palette_outlined,
                              title: 'Squad load map',
                              color: const Color(0xFFF6B14A),
                            ),
                            const SizedBox(height: 12),
                            const _LoadChart(),
                            const SizedBox(height: 18),
                            const _TeamList(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 40,
          top: 40,
          child: _GlowOrb(
            size: isWide ? 180 : 120,
            color: Colors.white.withOpacity(0.08),
          ),
        ),
        Positioned(
          left: 60,
          bottom: 20,
          child: _GlowOrb(
            size: isWide ? 140 : 100,
            color: const Color(0xFF4FD1C5).withOpacity(0.15),
          ),
        ),
      ],
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 120 : 20,
        vertical: 18,
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(0.18)),
            ),
            child: const Icon(
              Icons.hub_outlined,
              color: Colors.white,
              size: 26,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'Craft Team',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const Spacer(),
          if (isWide)
            Row(
              children: const [
                _NavLink(label: 'Product'),
                _NavLink(label: 'Solutions'),
                _NavLink(label: 'Pricing'),
                _NavLink(label: 'Resources'),
              ],
            ),
          const SizedBox(width: 16),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.white24),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {},
            child: const Text('Contact'),
          ),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Colors.white.withOpacity(0.82),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _SectionShell extends StatelessWidget {
  const _SectionShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: child,
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
  });

  final String eyebrow;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 3,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              eyebrow.toUpperCase(),
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.4,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.6,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: const Color(0xFF4B5563),
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _FeatureGrid extends StatelessWidget {
  const _FeatureGrid({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final features = [
      _Feature(
        icon: Icons.timeline_outlined,
        title: 'Live timelines',
        description:
            'See priorities, capacity, and blockers in one visual timeline so every squad knows what moves next.',
        accent: const Color(0xFF48CAE4),
      ),
      _Feature(
        icon: Icons.groups_3_outlined,
        title: 'Role-aware spaces',
        description:
            'Keep leads, contributors, and stakeholders aligned with tailored views and permissions.',
        accent: const Color(0xFFF59E0B),
      ),
      _Feature(
        icon: Icons.chat_bubble_outline,
        title: 'Signal-rich updates',
        description:
            'Async updates with context, decisions, and links so status meetings become optional.',
        accent: const Color(0xFFA3E635),
      ),
      _Feature(
        icon: Icons.auto_awesome_mosaic_outlined,
        title: 'Playbooks',
        description:
            'Reusable workflows for launches, sprints, and escalations so teams respond the same way every time.',
        accent: const Color(0xFFFB7185),
      ),
    ];

    return Wrap(
      spacing: 18,
      runSpacing: 18,
      children: features
          .map(
            (feature) => SizedBox(
              width: isWide
                  ? (MediaQuery.of(context).size.width - 120) / 2 - 18
                  : double.infinity,
              child: _FeatureCard(feature: feature),
            ),
          )
          .toList(),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.feature});

  final _Feature feature;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black.withOpacity(0.04)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A0F172A),
            blurRadius: 22,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: feature.accent.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(feature.icon, color: feature.accent, size: 26),
          ),
          const SizedBox(height: 16),
          Text(
            feature.title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            feature.description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: const Color(0xFF4B5563),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _Feature {
  const _Feature({
    required this.icon,
    required this.title,
    required this.description,
    required this.accent,
  });

  final IconData icon;
  final String title;
  final String description;
  final Color accent;
}

class _MetricsStrip extends StatelessWidget {
  const _MetricsStrip({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final metrics = [
      _Metric(label: 'Weekly hours saved', value: '18', suffix: 'hrs'),
      _Metric(label: 'Teams synced in one hub', value: '24'),
      _Metric(label: 'Faster decision cycles', value: '42%', suffix: ' faster'),
      _Metric(
        label: 'Adoption in first month',
        value: '93%',
        suffix: ' onboarded',
      ),
    ];
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 120 : 18,
        vertical: 28,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF0F766E),
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF0F766E), Color(0xFF0EA5E9)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x330E7490),
            blurRadius: 26,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Wrap(
        spacing: isWide ? 32 : 18,
        runSpacing: 12,
        alignment: WrapAlignment.spaceBetween,
        children: metrics
            .map(
              (metric) => SizedBox(
                width: isWide
                    ? (MediaQuery.of(context).size.width - 280) / 4
                    : 150,
                child: _MetricTile(metric: metric),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.metric});

  final _Metric metric;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          metric.value,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (metric.suffix != null)
          Text(
            metric.suffix!,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        const SizedBox(height: 4),
        Text(
          metric.label,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: Colors.white.withOpacity(0.8)),
        ),
      ],
    );
  }
}

class _Metric {
  const _Metric({required this.label, required this.value, this.suffix});

  final String label;
  final String value;
  final String? suffix;
}

class _StepsTimeline extends StatelessWidget {
  const _StepsTimeline({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final steps = [
      _Step(
        title: 'Align on goals',
        detail:
            'Kick off with clear outcomes, owners, and timelines. Craft Team turns them into a shared workspace instantly.',
        icon: Icons.flag_outlined,
      ),
      _Step(
        title: 'Orchestrate work',
        detail:
            'Auto-assign tasks, handoffs, and dependencies with templates so teams never wonder who does what next.',
        icon: Icons.architecture_outlined,
      ),
      _Step(
        title: 'Signal progress',
        detail:
            'Short updates roll into a digest for leaders. See risks, health, and decisions without interrupting the team.',
        icon: Icons.wifi_tethering_outlined,
      ),
      _Step(
        title: 'Deliver and learn',
        detail:
            'Close the loop with retros, keep playbooks updated, and spin the next initiative up in minutes.',
        icon: Icons.emoji_events_outlined,
      ),
    ];

    return Column(
      children: steps
          .asMap()
          .entries
          .map(
            (entry) => _StepRow(
              step: entry.value,
              isWide: isWide,
              index: entry.key + 1,
            ),
          )
          .toList(),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.step,
    required this.isWide,
    required this.index,
  });

  final _Step step;
  final bool isWide;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.04)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                index.toString().padLeft(2, '0'),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary.withOpacity(0.14),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              step.icon,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Text(
                  step.detail,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: const Color(0xFF4B5563),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          if (isWide) ...[
            const SizedBox(width: 18),
            Column(
              children: [
                Text(
                  'Ready',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Colors.green.shade700,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Automated',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Step {
  const _Step({required this.title, required this.detail, required this.icon});

  final String title;
  final String detail;
  final IconData icon;
}

class _CallToAction extends StatelessWidget {
  const _CallToAction({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isWide ? 48 : 24,
          vertical: 32,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Colors.black.withOpacity(0.04)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A0F172A),
              blurRadius: 28,
              offset: Offset(0, 14),
            ),
          ],
        ),
        child: Flex(
          direction: isWide ? Axis.horizontal : Axis.vertical,
          crossAxisAlignment: isWide
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Chip(
                    avatar: const Icon(Icons.bolt, color: Color(0xFF0F766E)),
                    label: const Text('Launch in days, not months'),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Ready to see Craft Team in action?',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Showcase your team management hub with a guided walkthrough or start with a template that fits your workflow.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFF4B5563),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: isWide ? 18 : 0, height: isWide ? 0 : 18),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Schedule my tour'),
                ),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    foregroundColor: Theme.of(context).colorScheme.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  child: const Text('Download overview'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 22,
            offset: Offset(0, 18),
          ),
        ],
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.16),
            Colors.white.withOpacity(0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: child,
    );
  }
}

class _MiniHeader extends StatelessWidget {
  const _MiniHeader({
    required this.icon,
    required this.title,
    required this.color,
  });

  final IconData icon;
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.16),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _LoadChart extends StatelessWidget {
  const _LoadChart();

  @override
  Widget build(BuildContext context) {
    final bars = [
      _Bar(label: 'Product', value: 0.92, color: const Color(0xFF0EA5E9)),
      _Bar(label: 'Engineering', value: 0.74, color: const Color(0xFFFBBF24)),
      _Bar(label: 'Ops', value: 0.63, color: const Color(0xFF34D399)),
    ];
    return Column(
      children: bars
          .map(
            (bar) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  SizedBox(
                    width: 90,
                    child: Text(
                      bar.label,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Stack(
                      children: [
                        Container(
                          height: 14,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        FractionallySizedBox(
                          widthFactor: bar.value,
                          child: Container(
                            height: 14,
                            decoration: BoxDecoration(
                              color: bar.color,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${(bar.value * 100).round()}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _Bar {
  const _Bar({required this.label, required this.value, required this.color});

  final String label;
  final double value;
  final Color color;
}

class _TeamList extends StatelessWidget {
  const _TeamList();

  @override
  Widget build(BuildContext context) {
    final teams = [
      _Team(name: 'Atlas Crew', status: 'Shipping sprint 12', emoji: '🚀'),
      _Team(name: 'North Ops', status: 'Playbook refresh', emoji: '🧭'),
      _Team(name: 'Revenue Pod', status: 'New accounts rollout', emoji: '💼'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: teams
          .map(
            (team) => Container(
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Row(
                children: [
                  Text(team.emoji, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          team.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          team.status,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF34D399).withOpacity(0.16),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'On track',
                      style: TextStyle(
                        color: Color(0xFF34D399),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _Team {
  const _Team({required this.name, required this.status, required this.emoji});

  final String name;
  final String status;
  final String emoji;
}

class _HeroStats extends StatelessWidget {
  const _HeroStats({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final stats = [
      _Metric(label: 'Teams onboarded', value: '120+'),
      _Metric(label: 'Avg. fewer meetings', value: '7 /wk'),
      _Metric(label: 'Faster launch readiness', value: '2x'),
    ];
    return Wrap(
      spacing: isWide ? 28 : 16,
      runSpacing: 12,
      children: stats
          .map(
            (stat) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withOpacity(0.12)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stat.value,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    stat.label,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [BoxShadow(color: color, blurRadius: 80, spreadRadius: 12)],
      ),
    );
  }
}
