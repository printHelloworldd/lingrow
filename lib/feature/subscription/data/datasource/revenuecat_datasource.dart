import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class RevenuecatDatasource {
  // Gets available products and subscriptions
  Future<List<StoreProduct>> getProducts(List<String> productIds) async {
    try {
      final offerings = await Purchases.getOfferings();

      if (offerings.current != null) {
        return offerings.current!.availablePackages
            .map((package) => package.storeProduct)
            .toList();
      }

      return [];
    } catch (e) {
      if (kDebugMode) {
        print('Failed to get products from Revenuecat: $e');
      }
      return [];
    }
  }

  Future<CustomerInfo?> purchaseSubscription(Package package) async {
    try {
      final purchaserInfo = await Purchases.purchasePackage(package);
      return purchaserInfo.customerInfo;
    } on PlatformException catch (e) {
      final errorCode = PurchasesErrorHelper.getErrorCode(e);

      if (errorCode == PurchasesErrorCode.purchaseCancelledError) {
        if (kDebugMode) {
          print('Purchase has been canceled by user');
        }
      } else if (errorCode == PurchasesErrorCode.purchaseNotAllowedError) {
        if (kDebugMode) {
          print('Purchase is forbidden');
        }
      } else {
        if (kDebugMode) {
          print('Failed to make purchase: ${e.message}');
        }
      }
      return null;
    }
  }

  Future<CustomerInfo?> restorePurchases() async {
    try {
      final customerInfo = await Purchases.restorePurchases();
      return customerInfo;
    } catch (e) {
      if (kDebugMode) {
        print('Failed to restore purchases: $e');
      }
      return null;
    }
  }

  Future<bool> hasActiveSubscription() async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();

      return customerInfo.entitlements.active.isNotEmpty;
    } catch (e) {
      if (kDebugMode) {
        print('Failed to check subscription: $e');
      }
      return false;
    }
  }

  Future<bool> hasEntitlement(String entitlementId) async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();

      return customerInfo.entitlements.all[entitlementId]?.isActive ?? false;
    } catch (e) {
      if (kDebugMode) {
        print('Failed to check entitlement: $e');
      }
      return false;
    }
  }

  Future<CustomerInfo?> getCustomerInfo() async {
    try {
      return await Purchases.getCustomerInfo();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to get customer info: $e');
      }
      return null;
    }
  }

  Future<Map<String, dynamic>?> getSubscriptionInfo() async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();

      if (customerInfo.entitlements.active.isEmpty) {
        return null;
      }

      final activeEntitlement = customerInfo.entitlements.active.values.first;

      return {
        'isActive': activeEntitlement.isActive,
        'willRenew': activeEntitlement.willRenew,
        'periodType': activeEntitlement.periodType.toString(),
        'expirationDate': activeEntitlement.expirationDate,
        'productIdentifier': activeEntitlement.productIdentifier,
        'isSandbox': activeEntitlement.isSandbox,
        'unsubscribeDetectedAt': activeEntitlement.unsubscribeDetectedAt,
        'billingIssueDetectedAt': activeEntitlement.billingIssueDetectedAt,
      };
    } catch (e) {
      if (kDebugMode) {
        print('Failed to get subscription info: $e');
      }
      return null;
    }
  }

  Future<void> setUserAttributes(Map<String, String> attributes) async {
    try {
      await Purchases.setAttributes(attributes);
    } catch (e) {
      if (kDebugMode) {
        print('Failed to set user attributes: $e');
      }
    }
  }

  Future<void> loginUser(String userId) async {
    try {
      await Purchases.logIn(userId);
    } catch (e) {
      if (kDebugMode) {
        print('Failed to login user: $e');
      }
    }
  }

  Future<void> logoutUser() async {
    try {
      await Purchases.logOut();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to logout user: $e');
      }
    }
  }

  Future<bool> isInTrialPeriod(String entitlementId) async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      final entitlement = customerInfo.entitlements.all[entitlementId];

      if (entitlement == null || !entitlement.isActive) {
        return false;
      }

      return entitlement.periodType == PeriodType.trial;
    } catch (e) {
      if (kDebugMode) {
        print('Failed to check trial: $e');
      }
      return false;
    }
  }

  Future<Offerings?> getOfferings() async {
    try {
      return await Purchases.getOfferings();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to get all offerings: $e');
      }
      return null;
    }
  }
}
