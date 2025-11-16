import 'package:asfarnna/Features/settings/presentation/view/widget/custom_header_settings.dart';
import 'package:asfarnna/Features/settings/presentation/view/widget/custom_settings_card.dart';

import 'package:asfarnna/core/utils/app_route.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:asfarnna/core/widget/custom_delet_account_dialog.dart';
import 'package:asfarnna/core/widget/custom_logout_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsViewBody extends StatelessWidget {
  const SettingsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
          const  CustomHeaderSetting(),
            // قائمة الإعدادات
            Column(
              children: [
                CustomSettingsCard(
                  text: 'تغيير كلمة الاسم',
                  icon: const Icon(Icons.lock),
                  onTap: () => GoRouter.of(
                    context,
                  ).push(AppRouter.kChangeOldPasswordView),
                ),
           const     CustomSettingsCard(
                  text: 'عن التطبيق',
                  icon: Icon(Icons.info_outline),
                ),
            const    CustomSettingsCard(
                  text: 'خدماتنا',
                  icon: Icon(Icons.design_services),
                ),
              const  CustomSettingsCard(
                  text: 'سياسة الخصوصية',
                  icon: Icon(Icons.warning_amber_rounded),
                ),
            const    CustomSettingsCard(
                  text: 'الشروط والأحكام',
                  icon: Icon(Icons.description_outlined),
                ),
             const   CustomSettingsCard(
                  text: 'المساعدة والدعم',
                  icon: Icon(Icons.help_outline),
                ),
             const   CustomSettingsCard(
                  text: 'رقم الحجز المباشر',
                  icon: Icon(Icons.phone),
                ),
                CustomSettingsCard(
                  text: 'حذف الحساب',
                  icon: const Icon(Icons.delete_forever),
                  color: Colors.red,
                  onTap: () {
                    showDialog(
                      context: context,
                      barrierDismissible: true,
                      builder: (context) => CustomModalDialog(
                        icon: Icons.warning,
                        message:
                            'سيتم حذف حسابك بشكل نهائي\n هل أنت متأكد انك تريد الإستمرار',
                        cancelText: 'إلغاء',
                        confirmText: 'حذف',
                        onCancel: () => Navigator.pop(context),
                        onConfirm: () {
                          // كود الحذف
                          Navigator.pop(context);
                        },
                      ),
                    );
                  },
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 22, bottom: 22),
                  child: InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        barrierDismissible: true,
                        builder: (context) => SimpleBlackDialog(
                          title: 'تسجيل الخروج',
                          message: 'هل ترغب بتسجيل الخروج ؟',
                          cancelText: 'إلغاء',
                          confirmText: 'نعم',
                          onCancel: () => Navigator.pop(context),
                          onConfirm: () {
                            // كود التأكيد
                            Navigator.pop(context);
                          },
                        ),
                      );
                    },
                    child: const Text('تسجيل الخروج', style: Styles.textStyle14),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
