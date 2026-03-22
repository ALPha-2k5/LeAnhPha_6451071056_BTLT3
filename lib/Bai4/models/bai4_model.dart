// MSSV: 6451071056

class Bai4Model {
  final int count;

  const Bai4Model({this.count = 0});

  Bai4Model increment() => Bai4Model(count: count + 1);
  Bai4Model reset() => const Bai4Model(count: 0);

  String get displayText => 'Tap count: $count';
}