import 'package:flutter/material.dart';
import 'package:masar/core/constants/app_size.dart';

class BuildImage extends StatelessWidget {

  final String? imageUrl;

  const BuildImage({super.key, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 50),
      color: Colors.grey.shade100,
      child: imageUrl != null && imageUrl!.isNotEmpty
          ? Image.network(
        imageUrl!,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          return Center(
            child: Icon(
              Icons.broken_image,
              size: 64.wp,
              color: Colors.grey.shade400,
            ),
          );
        },
      )
          : Center(
        child: Icon(
          Icons.directions_car,
          size: 64.wp,
          color: Colors.grey.shade400,
        ),
      ),
    );
  }
}
