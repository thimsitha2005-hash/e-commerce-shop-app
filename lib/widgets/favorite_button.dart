import 'package:flutter/material.dart';
import '../services/favorite_service.dart';

class FavoriteButton extends StatelessWidget {
  final int productId;
  final double size;
  const FavoriteButton({super.key, required this.productId, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: FavoriteService.instance,
      builder: (context, _) {
        final isFav = FavoriteService.instance.isFavorite(productId);
        return IconButton(
          onPressed: () => FavoriteService.instance.toggle(productId),
          icon: Icon(
            isFav ? Icons.favorite : Icons.favorite_border_outlined,
            color: isFav ? Colors.red : null,
            size: size,
          ),
        );
      },
    );
  }
}