import 'package:material_ui/material_ui.dart';

class StarsBox extends StatelessWidget {
  const StarsBox({super.key, required this.starAmount});

  final int starAmount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3D5),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star, color: const Color.fromARGB(255, 130, 102, 4)),
          const SizedBox(width: 5),
          Text(
            '$starAmount ${starAmount == 1 ? 'star' : 'stars'}',
            style: TextStyle(color: Color.fromARGB(255, 130, 102, 4)),
          ),
        ],
      ),
    );
  }
}
