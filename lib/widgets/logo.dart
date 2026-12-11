import 'package:material_ui/material_ui.dart';

class Logo extends StatelessWidget {
  final double size;

  const Logo({super.key, this.size = 80});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.3375),
      child: Image.asset(
        'Assets/logo.png',
        width: size,
        height: size,
        fit: BoxFit.contain,
      ),
    );
  }
}
