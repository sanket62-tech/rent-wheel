import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/app_routes.dart';
import '../bloc/vehicle_model_cubit.dart';

class VehicleModelScreen extends StatelessWidget {
  final String vehicleTypeId;

  const VehicleModelScreen({super.key, required this.vehicleTypeId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => VehicleModelCubit(vehicleTypeId: vehicleTypeId)..load(),
      child: const _VehicleModelView(),
    );
  }
}

class _VehicleModelView extends StatelessWidget {
  const _VehicleModelView();

  Widget _stepIndicator() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: List.generate(5, (index) {
            final active = index <= 3;
            return Expanded(
              child: Container(
                margin: EdgeInsets.only(right: index == 4 ? 0 : 6),
                height: 6,
                decoration: BoxDecoration(
                  color: active ? AppColors.primary : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        Text(
          'Step 4 of 5',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
        ),
      ],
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
              const SizedBox(height: 32),
              const Text(
                'Choose your vehicle',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Select the vehicle you would like to rent.',
                style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: BlocBuilder<VehicleModelCubit, VehicleModelState>(
                  builder: (context, state) {
                    if (state.status == VehicleModelStatus.loading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state.status == VehicleModelStatus.error) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error_outline, size: 48, color: Colors.red.shade300),
                            const SizedBox(height: 12),
                            Text(
                              state.errorMessage ?? 'Something went wrong',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey.shade700),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () => context.read<VehicleModelCubit>().load(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      );
                    }

                    if (state.vehicles.isEmpty) {
                      return Center(
                        child: Text(
                          'No vehicles available for this type.',
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: GridView.builder(
                            itemCount: state.vehicles.length,
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 16,
                              childAspectRatio: 0.85,
                            ),
                            itemBuilder: (context, index) {
                              final vehicle = state.vehicles[index];
                              final selected = state.selectedId == vehicle.id;
                              return InkWell(
                                borderRadius: BorderRadius.circular(16),
                                onTap: () => context
                                    .read<VehicleModelCubit>()
                                    .selectVehicle(vehicle.id),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: selected ? AppColors.primary : Colors.transparent,
                                      width: 2,
                                    ),
                                  ),
                                  child: Stack(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(12),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.stretch,
                                          children: [
                                            Expanded(
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(12),
                                                child: vehicle.imageUrl != null &&
                                                        vehicle.imageUrl!.isNotEmpty
                                                    ? Image.network(
                                                        vehicle.imageUrl!,
                                                        fit: BoxFit.cover,
                                                        errorBuilder: (_, __, ___) =>
                                                            _placeholderImage(),
                                                      )
                                                    : _placeholderImage(),
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              vehicle.name,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 15,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: Icon(
                                          selected
                                              ? Icons.check_circle
                                              : Icons.radio_button_unchecked,
                                          color: selected ? AppColors.primary : Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        if (state.showValidationError)
                          Padding(
                            padding: const EdgeInsets.only(top: 8, left: 4),
                            child: Text(
                              'Please select a vehicle to continue.',
                              style: TextStyle(color: Colors.red.shade600, fontSize: 13),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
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
                    final cubit = context.read<VehicleModelCubit>();
                    final ok = await cubit.saveAndProceed();
                    if (ok && context.mounted) {
                      Navigator.pushNamed(context, AppRoutes.rentalDate);
                    }
                  },
                  child: const Text(
                    'Next',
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

  Widget _placeholderImage() {
    return Container(
      color: Colors.grey.shade300,
      child: const Center(
        child: Icon(Icons.directions_car, size: 40, color: Colors.white),
      ),
    );
  }
}
