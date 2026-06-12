import '../../../../core/database/db_helper.dart';

class BookingRepository {
  /// Aggregates the in-progress booking draft + customer name into a
  /// permanent booking record, then clears the draft and customer name so
  /// the next booking starts with empty fields.
  Future<int> confirmBooking() async {
    final db = DBHelper.instance;
    final customer = await db.getCustomerName();

    final booking = <String, Object?>{
      'first_name': customer?['first_name'],
      'last_name': customer?['last_name'],
      'wheels': await db.getDraftValue('selected_wheels'),
      'vehicle_type_name': await db.getDraftValue('selected_vehicle_type_name'),
      'vehicle_name': await db.getDraftValue('selected_vehicle_name'),
      'vehicle_image': await db.getDraftValue('selected_vehicle_image'),
      'start_date': await db.getDraftValue('rental_start_date'),
      'end_date': await db.getDraftValue('rental_end_date'),
      'created_at': DateTime.now().toIso8601String(),
    };

    final id = await db.insertBooking(booking);

    // Clear draft + customer so fields don't auto-fill on the next booking.
    await db.clearDraft();
    await db.clearCustomerName();

    return id;
  }

  Future<Map<String, Object?>?> getBooking(int id) => DBHelper.instance.getBookingById(id);

  Future<List<Map<String, Object?>>> getAllBookings() => DBHelper.instance.getAllBookings();
}
