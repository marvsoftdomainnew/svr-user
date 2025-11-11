import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:svr/Constants/api_constants.dart';
import 'package:svr/models/response/cart_item_list_response.dart';

class CartItemCard extends StatelessWidget {
  final CartItem item;
  final VoidCallback onRemove;
  final Function(int) onQuantityChange;

  const CartItemCard({
    super.key,
    required this.item,
    required this.onRemove,
    required this.onQuantityChange,
  });

  @override
  Widget build(BuildContext context) {
    final price = double.tryParse(item.product.salePrice) ?? 0;
    final discountPercent = double.tryParse(item.product.discount) ?? 0;
    final gstPercent = double.tryParse(item.product.gst) ?? 0;
    final offerPrice = price * (1 - discountPercent / 100);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 14.h,
              width: 28.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: NetworkImage(
                    item.product.productImages.isNotEmpty
                        ? '${ApiConstants.imageurl}/${item.product.productImages[0].image}'
                        : 'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15.sp,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        "↓ ${discountPercent.toStringAsFixed(0)}%",
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "₹${price.toStringAsFixed(0)}",
                        style: TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                          fontSize: 14.sp,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "₹${offerPrice.toStringAsFixed(0)}",
                        style:  TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp
                        ),
                      ),
                      const SizedBox(width: 6),

                      Text(
                        "+ ${gstPercent.toStringAsFixed(0)}%",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.blue, fontSize: 14.sp),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            icon:  Icon(
                              Icons.remove_circle_outline,
                              size: 17.sp,
                            ),
                            onPressed:
                                () => onQuantityChange(item.quantity - 1),
                          ),
                          Text(
                            "${item.quantity}",
                            style:  TextStyle(fontSize: 16.sp),
                          ),
                          IconButton(
                            icon:  Icon(
                              Icons.add_circle_outline,
                              size: 17.sp,
                            ),
                            onPressed:
                                () => onQuantityChange(item.quantity + 1),
                          ),
                        ],
                      ),
                      IconButton(
                        icon:  Icon(Icons.delete, color: Colors.red, size: 18.sp,),
                        onPressed: onRemove,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
