import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DriverLicenseUploadWidget extends StatelessWidget {
  final VoidCallback? onFrontTap;
  final VoidCallback? onBackTap;
  final String? frontImageUrl;
  final String? backImageUrl;
  final bool isRequired;
  final String noteText;
  final String title;

  const DriverLicenseUploadWidget({
    super.key,
    this.onFrontTap,
    this.onBackTap,
    this.frontImageUrl,
    this.backImageUrl,
    required this.noteText,
    this.isRequired = true,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    Widget buildUploadBox({
      required String label,
      required VoidCallback? onTap,
      required String? imageUrl,
    }) {
      final hasImage = imageUrl != null && imageUrl.isNotEmpty;
      const double borderRadius = 12;

      return AspectRatio(
        aspectRatio: 155 / 103,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: hasImage
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(borderRadius),
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                    ),
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(AppSvgs.defaultImage),
                      // SizedBox(height: AppSizes.height.h6),
                      // CustomText(label, style: AppStyle.body12RegularSecondary),
                    ],
                  ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomText(title, style: AppStyle.body15RegularSecondary),
            if (isRequired)
              CustomText(
                ' *',
                style: TextStyle(color: AppColor.accentAlert),
              ),
          ],
        ),
        SizedBox(height: AppSizes.height.h12),
        Row(
          children: [
            Expanded(
              child: buildUploadBox(
                label: 'Mặt trước',
                onTap: onFrontTap,
                imageUrl: frontImageUrl,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: buildUploadBox(
                label: 'Mặt sau',
                onTap: onBackTap,
                imageUrl: backImageUrl,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSizes.height.h8),
        CustomText(noteText, style: AppStyle.body12RegularSecondary),
      ],
    );
  }
}
