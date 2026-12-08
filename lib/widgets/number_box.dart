import 'package:material_ui/material_ui.dart';

class NumberBox extends StatelessWidget {
  final int number;
  final Color color;
  final VoidCallback onTap;

  const NumberBox({
    super.key,
    required this.number,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 150,
        width: 150,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: Colors.black, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text("$number", style: const TextStyle(fontSize: 40)),
      ),
    );
  }
}
