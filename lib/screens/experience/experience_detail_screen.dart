import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/widgets/experience/experience_timeline_card.dart';
import 'package:myportofolio_mobile/widgets/star_row.dart';
import 'package:myportofolio_mobile/widgets/text_box.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  static const Map<String, String> _categoryLabels = {
    'internship': 'Internship',
    'research': 'Research',
    'volunteer': 'Volunteer',
    'part-time': 'Part-Time',
    'full-time': 'Full-Time',
    'freelance': 'Freelance',
    'member': 'Member',
  };

  @override
  Widget build(BuildContext context) {
    final categoryLabel =
        _categoryLabels[experience.category] ?? experience.category;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Experience Detail'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFDBE1F7),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                categoryLabel,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF303F9F),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              experience.title,
              style: Theme.of(
                context,
              ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            StarRow(
              starCount: experience.starCount,
              starredByNames: experience.starredByNames,
            ),
            const SizedBox(height: 12),
            ExperienceTimelineCard(
              startedAt: experience.startedAt,
              endedAt: experience.endedAt,
              isOngoing: experience.isOngoing,
            ),
            const SizedBox(height: 8),
            DescriptionBox(message: experience.description),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
