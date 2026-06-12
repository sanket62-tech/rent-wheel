import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/app_routes.dart';
import '../bloc/wheels_cubit.dart';

class WheelsScreen extends StatelessWidget {
  const WheelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WheelsCubit()..load(),
      child: const _WheelsView(),
    );
  }
}

class _WheelsView extends StatelessWidget {
  const _WheelsView();

  Widget _stepIndicator() {
    return Builder(builder: (context) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: List.generate(5, (index) {
              final active = index <= 1;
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
            'Step 2 of 5',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
        ],
      );
    });
  }

  String _wheelLabel(int wheels) => '$wheels Wheels';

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
                'Choose your ride type',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Select the number of wheels you are looking for.',
                style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: BlocBuilder<WheelsCubit, WheelsState>(
                  builder: (context, state) {
                    if (state.status == WheelsStatus.loading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state.status == WheelsStatus.error) {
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
                              onPressed: () => context.read<WheelsCubit>().load(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView(
                      children: [
                        ...state.options.map((wheels) {
                          final selected = state.selected == wheels;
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
                            child: RadioListTile<int>(
                              value: wheels,
                              groupValue: state.selected,
                              onChanged: (value) {
                                if (value != null) {
                                  context.read<WheelsCubit>().selectWheels(value);
                                }
                              },
                              title: Text(
                                _wheelLabel(wheels),
                                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                              ),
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
                    final cubit = context.read<WheelsCubit>();
                    final ok = await cubit.saveAndProceed();
                    if (ok && context.mounted) {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.vehicleType,
                        arguments: cubit.state.selected,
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
