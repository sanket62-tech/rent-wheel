import '../../../../core/database/db_helper.dart';

class RentalDateRepository {
  static const String _startKey = 'rental_start_date';
  static const String _endKey = 'rental_end_date';

  Future<void> saveDates(DateTime start, DateTime end) async {
    await DBHelper.instance.saveDraftValue(_startKey, start.toIso8601String());
    await DBHelper.instance.saveDraftValue(_endKey, end.toIso8601String());
  }

  Future<DateTime?> getStartDate() async {
    final value = await DBHelper.instance.getDraftValue(_startKey);
    return value != null ? DateTime.tryParse(value) : null;
  }

  Future<DateTime?> getEndDate() async {
    final value = await DBHelper.instance.getDraftValue(_endKey);
    return value != null ? DateTime.tryParse(value) : null;
  }
}
