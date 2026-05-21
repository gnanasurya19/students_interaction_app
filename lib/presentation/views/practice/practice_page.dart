import 'package:students_interaction_app/core/constants/common_lib.dart';
import 'package:students_interaction_app/presentation/views/practice/practice_page_2.dart';

class PracticePage extends StatefulWidget {
  const PracticePage({super.key});

  @override
  State<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends State<PracticePage>
    with TickerProviderStateMixin {
  late final AnimationController _animationController =
      AnimationController(vsync: this, duration: 500.ms);
  double _value = 0.15;

  int? selectedIndex;

  Future<void> oncardSelect(int index, double height, String path) async {
    setState(() {
      selectedIndex = index;
    });
    _animationController.forward();

    await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PracticePage2(height: height, path: path),
        ));

    _animationController.reverse();
  }

  int getVerticalFactor(int currentIndex) {
    if (selectedIndex == null || selectedIndex == currentIndex) {
      return 0;
    } else if (selectedIndex! < currentIndex) {
      return -1;
    } else {
      return 1;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  double _draggedValue = 0.0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            Expanded(
              flex: 6,
              child: LayoutBuilder(builder: (context, constraints) {
                return GestureDetector(
                  onVerticalDragUpdate: (details) {
                    _draggedValue += details.primaryDelta ?? 0.0;
                    _draggedValue = _draggedValue.clamp(0, 40);
                    setState(() {
                      _value = (_draggedValue / 40).clamp(0.15, 0.5);
                    });
                  },
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateX(_value),
                    child: SizedBox(
                      width: constraints.maxWidth * 0.5,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ...List.generate(
                            4,
                            (index) => CardsWidget(
                              animation: _animationController,
                              onCardSelection: oncardSelect,
                              index: index,
                              verticalFactor: getVerticalFactor(index),
                              height: constraints.maxWidth / 2,
                              percent: _value,
                              path:
                                  "assets/images/album_cover_${index + 1}.png",
                            ),
                          ).reversed,
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class CardsWidget extends AnimatedWidget {
  final double height;
  final double percent;
  final String path;
  final int index;
  final int verticalFactor;
  final Function(int index, double height, String path) onCardSelection;
  Animation<double>? get animation => listenable as Animation<double>;

  const CardsWidget({
    super.key,
    required this.height,
    required this.percent,
    required this.path,
    required this.index,
    this.verticalFactor = 0,
    required this.onCardSelection,
    required Animation<double> animation,
  }) : super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      height: height,
      top: height + (-index * height / 2 * percent),
      child: Opacity(
        opacity: verticalFactor == 0 ? 1 : 1 - animation!.value,
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            onCardSelection(index, height, path);
          },
          child: Transform(
            alignment: AlignmentDirectional.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..setTranslationRaw(
                  0.0, height * animation!.value * verticalFactor, (index * 30).toDouble()),
            child: Hero(
              tag: path,
              child: Container(
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(20)),
                clipBehavior: Clip.hardEdge,
                child: Image.asset(
                  path,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
