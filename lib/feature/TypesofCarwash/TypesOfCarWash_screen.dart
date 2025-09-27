import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../vehicle/vehicle/view/vehicle_select_view.dart';
import 'TypesOfCarWash_controller.dart';

class TypesOfCarWashView extends StatelessWidget {
  final String categoryId;

  TypesOfCarWashView({super.key, required this.categoryId});

  final controller = Get.put(TypesOfCarWashController());

  @override
  Widget build(BuildContext context) {
    controller.fetchServicesByCategory(categoryId);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: const Text('Available Service'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.offAllNamed('home');  // or Get.offNamed(initial) if you want to keep history
          },
        ),
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.error.value != null) {
          return Center(child: Text('Error: ${controller.error.value}'));
        }

        final services = controller.typesOfCarWash.value?.services ?? [];

        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemCount: services.length,
          itemBuilder: (context, index) {
            final service = services[index];
            return GestureDetector(
              onTap: () {
                print('Service IDddddd: ${service.id}');
                print('subCategoryId IDddddd: ${service.subCategoryId}');

                Get.to(() => VehicleSelectView(

                    serviceId: service.id ?? '',
                    subCategoryId: service.subCategoryId ?? '',
                    categoryId: categoryId,

                  ),
                  arguments: {'service': service},

                );
              },
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Expanded(
                        child: Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              service.coverImageFullPath ?? 'https://via.placeholder.com/150',
                              fit: BoxFit.contain,
                              height: 180,
                              width: 180,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(Icons.broken_image, size: 48),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        service.name ?? '',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
