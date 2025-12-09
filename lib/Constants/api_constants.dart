class ApiConstants {
  // Base URL
  static const String baseUrl =
      "https://svrwatersystems.in/api/v1";
        // "https://darkturquoise-trout-636237.hostingersite.com/api/v1";

  // "https://hotpink-beaver-970504.hostingersite.com/api/v1";
  static const String imageurl =
      "https://svrwatersystems.in/storage/";
  static const String loginUrl = "$baseUrl/user/login-or-signup";
  static const String VerifyOtpUrl  = "$baseUrl/user/login-or-signup/verify-otp";
  static const String profileUrl = "$baseUrl/user/profile";
  static const String updateprofileUrl = "$baseUrl/user/profile/edit-profile";
  static const String products = "$baseUrl/user/products";
  static const String productDetailsurl = "$baseUrl/user/product/view";
  static const String productverifyPaymentUrl =
      "$baseUrl/user/transaction/store-product-transaction";
  static const String servicesurl = "$baseUrl/user/services";
  static const String warretnyClaimUrl = "$baseUrl/user/warranty/claim";
  static const String verifyservicetransectionUrl =
      "$baseUrl/user/transaction/store-booking-transaction";
  static const String bookserviceurl = "$baseUrl/user/service/book-service";
  static const String bookedserviceUrl = "$baseUrl/user/services/bookings";
  static const String verifyServicePaymentUrl =
      "$baseUrl/user/transaction/store-booking-transaction";
  static const String cancelServiceUrl = "$baseUrl/user/service/cancel-service";
  static const String addtocarturl = "$baseUrl/user/cart/add-to-cart";
  static const String cartitemurl = "$baseUrl/user/cart";
  static const String removeFromCartUrl = "$baseUrl/user/cart/remove-from-cart";
  static const String orderurl = "$baseUrl/user/orders";
  static const String cancelOrderUrl = "$baseUrl/user/orders/cancel-order";
  static const String placeOrderUrl = "$baseUrl/user/cart/place-order";
  static const String updateCartQuantityUrl =
      "$baseUrl/user/cart/update-product-quantity";
  static const String warrantyUrl = "$baseUrl/user/warranty";
  static const String freeServiceBalanceUrl = "$baseUrl/user/free-services";
  static const String redeemFreeServiceUrl =
      "$baseUrl/user/free-services/redeem";
}
