import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/app_routes.dart';
import '../bloc/vehicle_type_cubit.dart';

class VehicleTypeScreen extends StatelessWidget {
  final int wheels;

  const VehicleTypeScreen({super.key, required this.wheels});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => VehicleTypeCubit(wheels: wheels)..load(),
      child: const _VehicleTypeView(),
    );
  }
}

class _VehicleTypeView extends StatelessWidget {
  const _VehicleTypeView();

  Widget _stepIndicator() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: List.generate(5, (index) {
            final active = index <= 2;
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
          'Step 3 of 5',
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
                'Choose vehicle type',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Select the type of vehicle you want to rent.',
                style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: BlocBuilder<VehicleTypeCubit, VehicleTypeState>(
                  builder: (context, state) {
                    if (state.status == VehicleTypeStatus.loading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state.status == VehicleTypeStatus.error) {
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
                              onPressed: () => context.read<VehicleTypeCubit>().load(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      );
                    }

                    if (state.options.isEmpty) {
                      return Center(
                        child: Text(
                          'No vehicle types available for this selection.',
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      );
                    }

                    return ListView(
                      children: [
                        ...state.options.map((vehicleType) {
                          final selected = state.selectedId == vehicleType.id;
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: selected ? AppColors.primary : Colors.transparent,
                                width: 1.5,
                              ),
                            ),
                            child: RadioListTile<String>(
                              value: vehicleType.id,
                              groupValue: state.selectedId,
                              onChanged: (value) {
                                if (value != null) {
                                  context.read<VehicleTypeCubit>().selectType(value);
                                }
                              },
                              title: Text(
                                vehicleType.name,
                                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                              ),
                              subtitle: Text('${vehicleType.wheels} wheels'),
                              activeColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          );
                        }),
                        if (state.showValidationError)
                          Padding(
                            padding: const EdgeInsets.only(top: 8, left: 4),
                            child: Text(
                              'Please select an option to continue.',
                              style: TextStyle(color: Colors.red.shade600, fontSize: 13),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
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
                    final cubit = context.read<VehicleTypeCubit>();
                    final ok = await cubit.saveAndProceed();
                    if (ok && context.mounted) {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.vehicleModel,
                        arguments: cubit.state.selectedId,
                      );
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
}
