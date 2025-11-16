


import 'package:flutter/material.dart';

class VerifyCodeViewBody extends StatelessWidget {
  const VerifyCodeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    // VerfiyCodeControllerImp controller =
    //     Get.put(VerfiyCodeControllerImp());
    return Scaffold(
      appBar: AppBar(
        
      //  centerTitle: true,
        title: const Text(
          "Verification Code",
          // style: Theme.of(context)
          //     .textTheme
          //     .headline1!
          //     .copyWith(color: AppColor.grey),
        ),
        elevation: 0.0,
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
        child: ListView(children: const [
          //  CustomTextTitleAuth(
          //   text: "Check Code".tr,
          // ),
           SizedBox(
            height: 10,
          ),
          //  CustomTextBodyAuth(
          //     textBody: "Please Enter The Digit Code Sent To yousra@gmail.com".tr),
          // const SizedBox(
          //   height: 15,
          // ),
        //   OtpTextField(
        //     fieldWidth: 50.0,
        //     borderRadius: BorderRadius.circular(20),
        //     numberOfFields: 5,
        // //    borderColor: AppColor.primaryColor,
        //     //set to true to show as box or false to show as dash
        //     showFieldAsBox: true,
        //     //runs when a code is typed in
        //     onCodeChanged: (String code) {
        //       //handle validation or checks here
        //     },
        //     //runs when every textfield is filled
        //     onSubmit: (String verificationCode) {
        //    //   controller.goToResetPassword();
        //     }, // end onSubmit
        //   ),
           SizedBox(
            height: 30,
          ),
        ]),
      ),
    );
  }
}
