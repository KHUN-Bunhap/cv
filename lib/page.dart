import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'data.dart';
import 'theme.dart';

/// A single scrolling document: wide screens get a sidebar + main column,
/// narrow screens stack everything into one readable column.
class CvPage extends StatelessWidget {
  const CvPage({super.key});

  static const double _wideBreakpoint = 880;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SelectionArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isCompact = constraints.maxWidth < _wideBreakpoint;
            final outer = isCompact ? 0.0 : 24.0;

            return SingleChildScrollView(
              padding: EdgeInsets.all(outer),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1060),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(isCompact ? 0 : 20),
                      boxShadow: isCompact
                          ? const []
                          : const [
                              BoxShadow(
                                color: Color(0x140F172A),
                                blurRadius: 32,
                                offset: Offset(0, 14),
                              ),
                            ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(isCompact ? 0 : 20),
                      child: isCompact
                          ? const _CompactLayout()
                          : const _WideLayout(),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _WideLayout extends StatelessWidget {
  const _WideLayout();

  @override
  Widget build(BuildContext context) {
    // The sidebar background is painted behind the two columns instead of
    // using IntrinsicHeight. The main column contains a LayoutBuilder, and
    // intrinsic layout cannot measure through a LayoutBuilder.
    return Stack(
      children: [
        const Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          width: 320,
          child: ColoredBox(color: CvColors.sidebar),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            SizedBox(width: 320, child: _Sidebar()),
            Expanded(child: _MainColumn()),
          ],
        ),
      ],
    );
  }
}

class _CompactLayout extends StatelessWidget {
  const _CompactLayout();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _CompactHeader(),
        Padding(
          padding: EdgeInsets.fromLTRB(20, 26, 20, 36),
          child: _MainColumn(showSkills: true),
        ),
      ],
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CvColors.sidebar,
      padding: const EdgeInsets.fromLTRB(28, 40, 28, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(child: _Avatar(size: 132)),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              CvData.name,
              textAlign: TextAlign.center,
              style: CvText.name,
            ),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Text(
              CvData.headline,
              textAlign: TextAlign.center,
              style: CvText.role,
            ),
          ),
          const SizedBox(height: 6),
          const Center(
            child: Text(
              CvData.school,
              textAlign: TextAlign.center,
              style: CvText.contact,
            ),
          ),
          const SizedBox(height: 32),
          const _SidebarHeading('Contact'),
          const SizedBox(height: 14),
          for (final contact in CvData.contacts)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ContactTile(contact: contact),
            ),
          const SizedBox(height: 24),
          const _SidebarHeading('Technical Skills'),
          const SizedBox(height: 16),
          for (final group in CvData.skills)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _SkillGroupBlock(group: group),
            ),
          const SizedBox(height: 8),
          const _SidebarHeading('Soft Skills'),
          const SizedBox(height: 14),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [for (final skill in CvData.softSkills) SkillTag(skill)],
          ),
        ],
      ),
    );
  }
}

class _CompactHeader extends StatelessWidget {
  const _CompactHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CvColors.sidebar,
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _Avatar(size: 84),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      CvData.name,
                      style: CvText.name.copyWith(fontSize: 24),
                    ),
                    const SizedBox(height: 6),
                    Text(CvData.headline, style: CvText.role),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final contact in CvData.contacts)
                _InlineContact(contact: contact),
            ],
          ),
        ],
      ),
    );
  }
}

class _MainColumn extends StatelessWidget {
  const _MainColumn({this.showSkills = false});

  final bool showSkills;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: showSkills
          ? EdgeInsets.zero
          : const EdgeInsets.fromLTRB(40, 40, 40, 44),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader('Profile'),
          Text(CvData.summary, style: CvText.bodyText),
          const SizedBox(height: 34),
          const SectionHeader('Experience & Projects'),
          for (final entry in CvData.experience) _EntryBlock(entry: entry),
          const SizedBox(height: 14),
          const SectionHeader('Education'),
          for (final entry in CvData.education) _EntryBlock(entry: entry),
          if (showSkills) ...[
            const SizedBox(height: 14),
            const SectionHeader('Technical Skills'),
            for (final group in CvData.skills)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _SkillGroupBlock(group: group),
              ),
            const SizedBox(height: 18),
            const SectionHeader('Soft Skills'),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final skill in CvData.softSkills) SkillTag(skill),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A0F172A),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/e20221595.jpg',
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => const ColoredBox(
            color: CvColors.accentSoft,
            child: Icon(Icons.person_rounded, size: 48, color: CvColors.accent),
          ),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(width: 14, height: 2, color: CvColors.accent),
          const SizedBox(width: 10),
          Text(title.toUpperCase(), style: CvText.sectionTitle),
          const SizedBox(width: 12),
          const Expanded(child: Divider(color: CvColors.line, height: 1)),
        ],
      ),
    );
  }
}

class _SidebarHeading extends StatelessWidget {
  const _SidebarHeading(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title.toUpperCase(), style: CvText.sidebarHeading),
        const SizedBox(width: 10),
        const Expanded(child: Divider(color: CvColors.line, height: 1)),
      ],
    );
  }
}

class _EntryBlock extends StatelessWidget {
  const _EntryBlock({required this.entry});

  final CvEntry entry;

  @override
  Widget build(BuildContext context) {
    final hasPeriod = entry.period != null;
    final periodText = hasPeriod ? entry.period!.toUpperCase() : '';

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Below this width the right-aligned period would squeeze the title,
          // so it moves next to the organization instead.
          final stacked = constraints.maxWidth < 430;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (hasPeriod && !stacked)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(entry.title, style: CvText.entryTitle),
                    ),
                    const SizedBox(width: 16),
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(periodText, style: CvText.meta),
                    ),
                  ],
                )
              else
                Text(entry.title, style: CvText.entryTitle),
              const SizedBox(height: 3),
              if (hasPeriod && stacked)
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: entry.organization,
                        style: CvText.entryOrg,
                      ),
                      TextSpan(
                        text: '  ·  ${entry.period}',
                        style: CvText.entryOrg.copyWith(color: CvColors.muted),
                      ),
                    ],
                  ),
                )
              else
                Text(entry.organization, style: CvText.entryOrg),
              if (entry.bullets.isNotEmpty) ...[
                const SizedBox(height: 10),
                for (final bullet in entry.bullets) _Bullet(bullet),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 8),
            width: 5,
            height: 5,
            decoration: const BoxDecoration(
              color: CvColors.accent,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: CvText.bodyText.copyWith(fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

class _SkillGroupBlock extends StatelessWidget {
  const _SkillGroupBlock({required this.group});

  final CvSkillGroup group;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(group.label, style: CvText.groupLabel),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [for (final skill in group.skills) SkillTag(skill)],
        ),
      ],
    );
  }
}

class SkillTag extends StatelessWidget {
  const SkillTag(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: CvColors.accentSoft,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: CvColors.accent.withValues(alpha: 0.16)),
      ),
      child: Text(label, style: CvText.chip),
    );
  }
}

class ContactTile extends StatefulWidget {
  const ContactTile({super.key, required this.contact});

  final CvContact contact;

  @override
  State<ContactTile> createState() => _ContactTileState();
}

class _ContactTileState extends State<ContactTile> {
  bool _hovering = false;

  Future<void> _open() async {
    final url = widget.contact.url;
    if (url == null) return;
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.platformDefault);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open ${widget.contact.value}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final contact = widget.contact;
    final textStyle = CvText.contact.copyWith(
      color: contact.isLink ? CvColors.accent : CvColors.body,
      fontWeight: contact.isLink ? FontWeight.w500 : FontWeight.w400,
    );

    final row = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(contact.icon, size: 15, color: CvColors.accent),
        ),
        const SizedBox(width: 10),
        Expanded(child: Text(contact.value, style: textStyle)),
      ],
    );

    if (!contact.isLink) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: row,
      );
    }

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: _open,
        // The hover highlight extends 6px past the text on each side without
        // shifting the layout. A negative margin is not allowed on containers.
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              left: -6,
              right: -6,
              child: IgnorePointer(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  decoration: BoxDecoration(
                    color: _hovering ? CvColors.accentSoft : Colors.transparent,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: row,
            ),
          ],
        ),
      ),
    );
  }
}

class _InlineContact extends StatelessWidget {
  const _InlineContact({required this.contact});

  final CvContact contact;

  Future<void> _open(BuildContext context) async {
    final url = contact.url;
    if (url == null) return;
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.platformDefault);
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open ${contact.value}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final child = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: contact.isLink ? CvColors.accentSoft : Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: CvColors.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(contact.icon, size: 14, color: CvColors.accent),
          const SizedBox(width: 6),
          Flexible(child: Text(contact.value, style: CvText.chip)),
        ],
      ),
    );

    if (!contact.isLink) return child;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(onTap: () => _open(context), child: child),
    );
  }
}
