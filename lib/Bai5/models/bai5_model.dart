// MSSV: 6451071056

class Bai5Model {
  final double x;
  final double y;
  final bool isTouching;

  const Bai5Model({
    this.x = 0,
    this.y = 0,
    this.isTouching = false,
  });

  Bai5Model copyWith({double? x, double? y, bool? isTouching}) {
    return Bai5Model(
      x: x ?? this.x,
      y: y ?? this.y,
      isTouching: isTouching ?? this.isTouching,
    );
  }

  String get xDisplay => x.toStringAsFixed(1);
  String get yDisplay => y.toStringAsFixed(1);
  String get coordLabel =>
      '(${x.toStringAsFixed(0)}, ${y.toStringAsFixed(0)})';
  String get statusLabel => isTouching ? 'Đang chạm' : 'Chưa chạm';
}