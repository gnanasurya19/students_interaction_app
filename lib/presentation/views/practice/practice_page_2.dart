import 'package:students_interaction_app/core/constants/common_lib.dart';

class PracticePage2 extends StatefulWidget {
  final double height;
  final String path;
  const PracticePage2({super.key, required this.height, required this.path});

  @override
  State<PracticePage2> createState() => _PracticePage2State();
}

class _PracticePage2State extends State<PracticePage2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Expanded(
            flex: 6,
            child: Center(
              child: Hero(
                tag: widget.path,
                child: Container(
                    clipBehavior: Clip.hardEdge,
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(20)),
                    height: widget.height,
                    child: Image.asset(
                      widget.path,
                      fit: BoxFit.cover,
                    )),
              ),
            ),
          ),
          Expanded(flex: 4, child: Container()),
        ],
      ),
    );
  }
}
