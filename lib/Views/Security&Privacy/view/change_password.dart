import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lnbg_crypto_wallet_app/Constants/colors.dart';
import 'package:lnbg_crypto_wallet_app/Constants/images.dart';
import 'package:lnbg_crypto_wallet_app/Views/ImportWallet/controller/import_from_seed_controller.dart';
import 'package:lnbg_crypto_wallet_app/Views/Security&Privacy/controller/security_and_privacy_controller.dart';
import 'package:lnbg_crypto_wallet_app/Widgets/custom_button.dart';
import 'package:lnbg_crypto_wallet_app/Widgets/custom_checkbox.dart';
import 'package:lnbg_crypto_wallet_app/Widgets/custom_discription_feild.dart';
import 'package:lnbg_crypto_wallet_app/Widgets/custom_divider.dart';
import 'package:lnbg_crypto_wallet_app/Widgets/custom_switch.dart';
import 'package:lnbg_crypto_wallet_app/Widgets/custom_textfeild.dart';

class ChangePasswordScreen extends StatelessWidget {
  ChangePasswordScreen({super.key});
  final SecurityAndPrivacyController controller =
      Get.find<SecurityAndPrivacyController>();

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    bool isDarkMode =
        theme.brightness == Brightness.dark; // Check if dark mode is active

    return Scaffold(
      backgroundColor: isDarkMode ? lightBlackColor3 : whiteColor,
      appBar: AppBar(
        backgroundColor: isDarkMode ? lightBlackColor3 : whiteColor,
        shadowColor: isDarkMode ? lightBlackColor3 : whiteColor,
        foregroundColor: isDarkMode ? lightBlackColor3 : whiteColor,
        surfaceTintColor: isDarkMode ? lightBlackColor3 : whiteColor,
        elevation: 0.0,
        centerTitle: true,
        leading: Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: GestureDetector(
            onTap: (){
              Get.back();
            },
            child: SizedBox(
                height: 28.h,
                width: 28.w,
                child: Center(
                    child: SvgPicture.asset(
                  arrowLeft,
                  colorFilter: ColorFilter.mode(
                      isDarkMode ? whiteColor : blackColor2, BlendMode.srcIn),
                ))),
          ),
        ),
        title: Text(
          "Change Password".tr,
          style: GoogleFonts.urbanist(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
              color: isDarkMode ? whiteColor : blackColor2),
        ),
       
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Form(
          key: controller.changePasswordKey,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                    top: 45.h, left: 18.w, right: 18.w, bottom: 20.h),
                child: Column(
                  children: [
        
                    CustomTextField(
                      isPasswordField: true,
                      hintText: "Password".tr,
                      controller: controller.passController,
                      labelText: "New Password".tr,
                      suffixIcoPath: eyeIcon,
                      prefixIconPath: lockIcon,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password cannot be empty".tr;
                        } else if (value.length < 8) {
                          return "Must be at least 8 characters".tr;
                        }
                        return null;
                      },
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    CustomTextField(
                      isPasswordField: true,
                      hintText: "Confirm Password".tr,
                      controller: controller.confirmPasswordController,
                      labelText: "Confirm New Password".tr,
                      suffixIcoPath: eyeIcon,
                      prefixIconPath: lockIcon,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Confirm Password cannot be empty".tr;
                        } else if (value != controller.passController.text) {
                          return "Password must be match".tr;
                        }
                        return null;
                      },
                    ),
                    SizedBox(
                      height: 150.h,
                    ),
                    const CustomDivider(),
                   // SizedBox(height: 1000.h,)
                  ],
                ),
              ),
           
            
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
          child:  CustomOrangeButton(
                    buttonText: "Change Password".tr,
                    onPressed: ()async {
                        if (!controller.changePasswordKey.currentState!.validate()) {
      return;
    }
                      else{
                        await controller. walletCreatingController.savePassword(controller.passController.text);
                        
                        Get.back();
                        Get.snackbar("Success".tr, "Password has been changed successfully".tr);
                      }
                    })
          ),
    );
  }
}
