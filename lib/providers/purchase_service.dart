import 'package:in_app_purchase/in_app_purchase.dart';

class PurchaseService {
  static final PurchaseService _instance = PurchaseService._internal();
  factory PurchaseService() => _instance;
  PurchaseService._internal();

  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  bool _isAvailable = false;

  Future<void> initialize() async {
    _isAvailable = await _inAppPurchase.isAvailable();

    _inAppPurchase.purchaseStream.listen((purchases) {
      for (final purchase in purchases) {
        _handlePurchase(purchase);
      }
    });
  }

  Future<void> _handlePurchase(PurchaseDetails purchase) async {
    if (purchase.status == PurchaseStatus.purchased) {
    } else if (purchase.status == PurchaseStatus.error) {}

    if (purchase.pendingCompletePurchase) {
      await _inAppPurchase.completePurchase(purchase);
    }
  }

  Future<void> restorePurchases() async {
    await _inAppPurchase.restorePurchases();
  }

  Future<void> buyProduct(String productId) async {
    if (!_isAvailable) return;

    final productDetailsResponse = await _inAppPurchase.queryProductDetails({
      productId,
    });

    if (productDetailsResponse.error != null) {
      return;
    }

    if (productDetailsResponse.productDetails.isNotEmpty) {
      final productDetails = productDetailsResponse.productDetails.first;
      final purchaseParam = PurchaseParam(productDetails: productDetails);
      await _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
    }
  }
}
