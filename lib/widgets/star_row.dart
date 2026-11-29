import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/widgets/stars_box.dart';

class StarRow extends StatelessWidget {
  const StarRow({super.key, required this.starCount, this.starredByNames = ''});

  final int starCount;
  final String starredByNames;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 10,
      runSpacing: 6,
      children: [
        StarsBox(starAmount: starCount),
        if (starredByNames.isNotEmpty)
          Text(
            'Starred by: $starredByNames',
            style: const TextStyle(fontSize: 12, color: Color(0xFF636878)),
          ),
      ],
    );
  }
}
