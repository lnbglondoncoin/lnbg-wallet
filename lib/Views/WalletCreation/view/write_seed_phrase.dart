import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lnbg_crypto_wallet_app/Constants/colors.dart';
import 'package:lnbg_crypto_wallet_app/Routes/app_routes.dart';
import 'package:lnbg_crypto_wallet_app/Views/WalletCreation/Services/wallet_address_service.dart';
import 'package:lnbg_crypto_wallet_app/Views/WalletCreation/controller/wallet_controller.dart';
import 'package:lnbg_crypto_wallet_app/Views/WalletCreation/view/confirm_seed_phrase.dart';
import 'package:lnbg_crypto_wallet_app/Widgets/custom_button.dart';
import 'package:lnbg_crypto_wallet_app/Widgets/custom_divider.dart';
import 'package:lnbg_crypto_wallet_app/Widgets/custom_step_app_bar.dart';

class WriteSeedPhraseScreen extends StatelessWidget {
  WriteSeedPhraseScreen({super.key});
  final StepController controller = Get.put(StepController());
  final walletCreatingController = Get.find<WalletCreatingController>();

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    bool isDarkMode =
        theme.brightness == Brightness.dark; // Check if dark mode is active

    return Scaffold(
      backgroundColor: isDarkMode ? lightBlackColor3 : whiteColor,
      appBar: CustomStepAppBar(
        onBackTap: () {
          Get.back();
        },
        currentIndex: controller.currentIndex,
        onWillPop: () {
          Get.back();
        }, // Pass the RxInt
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 15.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomDivider(),
                  SizedBox(
                    height: 10.h,
                  ),
                  Center(
                    child: Text(
                      textAlign: TextAlign.center,
                      "Write Down Your Seed Phrase".tr,
                      style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w700,
                          fontSize: 32.sp,
                          color: orange3),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    'This is your seed phrase. Write it down on a paper and keep it in a safe place. You\'ll be asked to re-enter this phrase (in order) on the next step.'.tr,
                    style: GoogleFonts.urbanist(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? whiteColor : darkGreyColor,
                    ),
                  ),
                  SizedBox(
                    height: 25.h,
                  ),
                  const CustomDivider(),
                  SizedBox(
                    height: 25.h,
                  ),
                  Container(
                  //  height: 378.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            isDarkMode
                                ? const Color(0XffFB9400)
                                : const Color(0xFFFACC15),
                            isDarkMode
                                ? const Color(0xffFFAB38)
                                : const Color(0xFFFFE580)
                          ],
                        ),
                        borderRadius: BorderRadius.circular(40.r)),
                    child: Padding(
                      padding: EdgeInsets.all(2.h),
                      child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40.r),
                            color: isDarkMode ? lightBlackColor3 : whiteColor,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(10.h),
                            child: GridViewBuilderWidget(),
                          )),
                    ),
                  ),
                  SizedBox(
                    height: 25.h,
                  ),
                ],
              ),
            ),
            const CustomDivider(),
            SizedBox(
              height: 200.h,
            )
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
          padding:
              EdgeInsets.only(left: 20.w, top: 20.h, right: 20.w, bottom: 10.h),
          child: CustomOrangeButton(
              buttonText: "Next".tr,
              onPressed: () {
                walletCreatingController.shuffleFirstList(
                    walletCreatingController.mnemonicWords.sublist(0, 6));
                    Get.toNamed(AppRoutes.confirmSeedPhraseScreen);
                //Get.to(() => ConfirmSeedPhraseScreen());
                controller.updateIndex(2);
              })),
    );
  }
}

class GridViewBuilderWidget extends StatelessWidget {
  final walletCreatingController = Get.find<WalletCreatingController>();

  GridViewBuilderWidget({super.key});
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    bool isDarkMode =
        theme.brightness == Brightness.dark; // Check if dark mode is active

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
          shrinkWrap: true, // ADD THIS!
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 columns
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 3, // Width to height ratio
        ),
        itemCount: walletCreatingController.mnemonicWords.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {},
            child: Container(
              decoration: BoxDecoration(
                color: isDarkMode ? lightBlackColor : greyColor4,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${(index + 1).toString()} ",
                      style: GoogleFonts.urbanist(
                          fontSize: 18.sp,
                          color: isDarkMode ? whiteColor : darkGreyColor,
                          fontWeight: FontWeight.w700),
                    ),
                    Text(
                      walletCreatingController.mnemonicWords[index],
                      style: GoogleFonts.urbanist(
                          fontSize: 18.sp,
                          color: isDarkMode ? whiteColor : darkGreyColor,
                          fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
