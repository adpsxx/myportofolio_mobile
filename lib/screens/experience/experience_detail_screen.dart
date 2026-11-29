import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/widgets/experience/experience_timeline_card.dart';
import 'package:myportofolio_mobile/widgets/stars_box.dart';
import 'package:myportofolio_mobile/widgets/text_box.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Experience Detail"),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              experience.title,
              style: Theme.of(
                context,
              ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 3),
            StarsBox(starAmount: experience.starCount),
            const SizedBox(height: 8),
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
