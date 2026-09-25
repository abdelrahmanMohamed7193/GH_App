import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/features/company_services/data/models/service_model.dart';
import 'package:flutter/material.dart';

/// Centralized navigation handler for services across the application.
/// Ensures that both the Home Screen and All Company Services Screen (See All)
/// execute identical and consistent routing logic for every service item.
class ServicesNavigationHandler {
  ServicesNavigationHandler._();

  static void handleServiceNavigation(
    BuildContext context,
    ServiceModel service,
  ) {
    switch (service.id) {
      case 5:
        // Service 5: Company Formation
        context.pushNamed(Routes.companyFormation, arguments: service);
        break;

      case 6:
        // Service 6: List Property / Sell & Rent CTA
        context.pushNamed(Routes.listProperty, arguments: service);
        break;

      case 1:
      case 2:
      case 3:
      case 4:
      default:
        // Services 1-4: Filtered Properties Listing Screen
        context.pushNamed(
          Routes.properties,
          arguments: {
            'categoryName': service.title,
            'value': service.value,
          },
        );
        break;
    }
  }
}
