// MSSV: 6451071056

class Bai5Utils {
  /// Clamp a coordinate so the tooltip never goes off-screen
  static double clampX(double x, double width, double tooltipWidth) {
    return x.clamp(tooltipWidth / 2, width - tooltipWidth / 2);
  }

  static double clampY(double y, double topOffset) {
    return y < topOffset ? topOffset : y;
  }

  static String formatCoord(double value) => value.toStringAsFixed(1);
}