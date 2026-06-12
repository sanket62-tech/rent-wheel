import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/app_routes.dart';
import '../../data/repositories/booking_repository.dart';
import '../bloc/rental_date_cubit.dart';

class RentalDateScreen extends StatelessWidget {
  const RentalDateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RentalDateCubit()..load(),
      child: const _RentalDateView(),
    );
  }
}

class _RentalDateView extends StatelessWidget {
  const _RentalDateView();

  Widget _stepIndicator() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: List.generate(5, (index) {
            return Expanded(
              child: Container(
                margin: EdgeInsets.only(right: index == 4 ? 0 : 6),
                height: 6,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        Text(
          'Step 5 of 5',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
        ),
      ],
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Select date';
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  Future<void> _pickDate({
    required BuildContext context,
    required DateTime? initial,
    required DateTime firstDate,
    required ValueChanged<DateTime> onPicked,
  }) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial ?? (firstDate.isAfter(now) ? firstDate : now),
      firstDate: firstDate,
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) {
      onPicked(picked);
    }
  }

  Widget _dateField({
    required BuildContext context,
    required String label,
    required DateTime? value,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(
                    _formatDate(value),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: color),
          ],
        ),
      ),
    );
  }

  Widget _durationBadge(RentalDateState state) {
    if (state.startDate == null || state.endDate == null) return const SizedBox.shrink();
    final days = state.endDate!.difference(state.startDate!).inDays;
    final label = days <= 0 ? 'Same day' : '$days day${days > 1 ? 's' : ''}';
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          Icon(Icons.timer_outlined, size: 18, color: AppColors.primary),
          const SizedBox(width: 8),
          Text(
            'Total duration: $label',
            style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Future<void> _showConfirmationDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Booking Confirmed'),
          content: const Text(
            'Your vehicle has been booked successfully!',
          ),
          actions: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightGreen,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('OK'),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              _stepIndicator(),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppColors.splashGradient,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.date_range, color: Colors.white, size: 28),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Select rental dates',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Choose your pickup and return dates.',
                            style: TextStyle(fontSize: 13, color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              BlocBuilder<RentalDateCubit, RentalDateState>(
                builder: (context, state) {
                  if (!state.loaded) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final cubit = context.read<RentalDateCubit>();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _dateField(
                        context: context,
                        label: 'Pickup Date',
                        value: state.startDate,
                        icon: Icons.flight_takeoff,
                        color: Colors.teal,
                        onTap: () => _pickDate(
                          context: context,
                          initial: state.startDate,
                          firstDate: DateTime.now(),
                          onPicked: cubit.setStartDate,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _dateField(
                        context: context,
                        label: 'Return Date',
                        value: state.endDate,
                        icon: Icons.flight_land,
                        color: Colors.deepOrange,
                        onTap: () => _pickDate(
                          context: context,
                          initial: state.endDate,
                          firstDate: state.startDate ?? DateTime.now(),
                          onPicked: cubit.setEndDate,
                        ),
                      ),
                      _durationBadge(state),
                      if (state.showValidationError)
                        Padding(
                          padding: const EdgeInsets.only(top: 12, left: 4),
                          child: Text(
                            'Please select both pickup and return dates.',
                            style: TextStyle(color: Colors.red.shade600, fontSize: 13),
                          ),
                        ),
                    ],
                  );
                },
              ),
              const Spacer(),
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  onPressed: () async {
                    final cubit = context.read<RentalDateCubit>();
                    final ok = await cubit.saveAndProceed();
                    if (ok && context.mounted) {
                      try {
                        final bookingId = await BookingRepository().confirmBooking();
                        if (context.mounted) {
                          await _showConfirmationDialog(context);
                          if (context.mounted) {
                            Navigator.pushReplacementNamed(
                              context,
                              AppRoutes.bookingSummary,
                              arguments: bookingId,
                            );
                          }
                        }
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text(
                                'Something went wrong while confirming your booking. Please try again.',
                              ),
                              backgroundColor: Colors.red.shade600,
                            ),
                          );
                        }
                      }
                    }
                  },
                  child: const Text(
                    'Confirm Booking',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
