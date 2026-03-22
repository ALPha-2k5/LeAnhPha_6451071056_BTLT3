// MSSV: 6451071056

class Bai4Utils {
  static String getMilestoneMessage(int count) {
    if (count == 10) return '10 lần tap!';
    if (count == 50) return '50 lần tap!';
    if (count == 100) return '100 lần tap!';
    return '';
  }

  static bool isMilestone(int count) {
    return count == 10 || count == 50 || count == 100;
  }
}