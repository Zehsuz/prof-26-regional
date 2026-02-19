import 'package:application/presentation/pages/settings_page.dart';
import 'package:application/presentation/pages/sign_up_page.dart';
import 'package:application/presentation/widgets/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:application/main.dart';

class SideBarPage extends StatefulWidget {
  const SideBarPage({super.key});

  @override
  State<SideBarPage> createState() => _SideBarPageState();
}

class _SideBarPageState extends State<SideBarPage> {
  String _countsNotes = '';
  String _nameNote = sideBarUseCase.getNameNote;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback(
      (_) async => await _getCountsNotes(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    final colors = theme.palette;
    return Scaffold(
      backgroundColor: colors.background,
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: .only(top: 62.h, left: 20.w, right: 20.w, bottom: 44.h),
        child: Column(
          mainAxisAlignment: .spaceBetween,
          crossAxisAlignment: .stretch,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  textAlign: .center,
                  '$_countsNotes files',
                  style: CustomStyles.nunitoMedium14.copyWith(
                    color: colors.hint,
                  ),
                ),
                CustomButton(
                  type: .simple,
                  onPressed: () {
                    Get.to(SignUpPage());
                  },
                  text: 'Auth',
                ),
              ],
            ),
            Container(
              color: colors.block,
              child: Text(
                textAlign: .center,
                '$_nameNote',
                style: CustomStyles.nunitoBold32.copyWith(color: colors.text),
              ),
            ),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Icon(CustomIconsFont.sidebar, size: 32.r),
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(SettingsPage());
                  },
                  child: Icon(CustomIconsFont.settings, size: 32.r),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _getCountsNotes() async {
    await sideBarUseCase.getNotesListLength(
      onResponse: (result) {
        setState(() {
          _countsNotes = result.toString();
        });
      },
      onError: (e) => showError(e),
    );
  }
}
