import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:carbooking/core/widgets/appbar/custom_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/divider/custom_icon_divider.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/features/auth/presentation/register-driver-license/bloc/register_driver_license_bloc.dart';
import 'package:carbooking/features/auth/presentation/register-driver-license/widget/driver_license_upload_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:image_picker/image_picker.dart';

part 'register_driver_license_screen_mixin.dart';

@RoutePage()
class RegisterDriverLicenseScreen extends StatefulWidget {
  const RegisterDriverLicenseScreen({super.key});

  @override
  State<RegisterDriverLicenseScreen> createState() =>
      _RegisterDriverLicenseScreenState();
}

class _RegisterDriverLicenseScreenState
    extends State<RegisterDriverLicenseScreen>
    with RegisterDriverLicenseScreenMixin {
  String? driverLicenseFront;
  String? driverLicenseBack;
  String? vehicleRegFront;
  String? vehicleRegBack;

  final picker = ImagePicker();

  Future<String?> _pickImage(BuildContext context) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Chụp ảnh'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Chọn từ thư viện'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );

    if (source == null) return null;

    final pickedFile = await picker.pickImage(source: source);
    return pickedFile?.path;
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: const CustomAppbar(
        showBack: true,
        title: 'Đăng ký Tài xế',
        subTitle: 'Cùng Connect kiếm thu nhập nhé!',
      ),
      body: Form(
        key: _formKey,
        child: CustomCard(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomText('Đăng ký tài xế',
                    style: AppStyle.heading20BoldPrimary),
                SizedBox(height: AppSizes.height.h16),
                RegisterStepIndicator(currentStep: 2),
                SizedBox(height: AppSizes.height.h16),

                // --- Giấy phép lái xe ---
                DriverLicenseUploadWidget(
                  title: 'Giấy phép lái xe',
                  onFrontTap: () async {
                    final path = await _pickImage(context);
                    if (path != null) {
                      setState(() => driverLicenseFront = path);
                    }
                  },
                  onBackTap: () async {
                    final path = await _pickImage(context);
                    if (path != null) {
                      setState(() => driverLicenseBack = path);
                    }
                  },
                  frontImageUrl: driverLicenseFront,
                  backImageUrl: driverLicenseBack,
                  noteText:
                      'Vui lòng tải lên 2 hình ảnh mặt trước và sau Giấy phép lái xe của bạn.',
                ),

                SizedBox(height: AppSizes.height.h16),

                // --- Giấy đăng ký xe ---
                DriverLicenseUploadWidget(
                  title: 'Giấy đăng ký xe',
                  onFrontTap: () async {
                    final path = await _pickImage(context);
                    if (path != null) {
                      setState(() => vehicleRegFront = path);
                    }
                  },
                  onBackTap: () async {
                    final path = await _pickImage(context);
                    if (path != null) {
                      setState(() => vehicleRegBack = path);
                    }
                  },
                  frontImageUrl: vehicleRegFront,
                  backImageUrl: vehicleRegBack,
                  noteText:
                      'Vui lòng tải lên 2 hình ảnh mặt trước và sau Giấy đăng ký xe của bạn.',
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Hoàn thành đăng ký',
          onPressed: onRegister,
        ),
      ),
    );
  }
}
