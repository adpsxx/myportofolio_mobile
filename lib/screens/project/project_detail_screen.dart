import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/project.dart';
import 'package:myportofolio_mobile/widgets/project/project_url_card.dart';
import 'package:myportofolio_mobile/widgets/stars_box.dart';
import 'package:myportofolio_mobile/widgets/text_box.dart';

class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Project Detail"),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (project.thumbnail.isNotEmpty) ...[
              Image.network(
                project.thumbnail,
                errorBuilder: (context, error, stackTrace) =>
                    const Text('Failed to load image.'),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              project.title,
              style: Theme.of(
                context,
              ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 3),
            StarsBox(starAmount: project.starCount),
            const SizedBox(height: 8),
            DescriptionBox(message: project.description),
            const SizedBox(height: 8),
            if (project.projectLink.isNotEmpty) ...[
              ProjectUrlCard(url: project.projectLink),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}
