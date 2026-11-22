
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_size_utils.dart';
import 'package:evently_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static void showLoading({
    required BuildContext context,
    required String loadingMessage,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Row(
          spacing: AppSizeUtils.getheight(context) * 0.02,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: AppColors.darkBgColor),
            Text(loadingMessage, style: AppStyles.medium14Black),
          ],
        ),
      ),
    );
  }

  static void hideLoading({required BuildContext context}) {
    Navigator.pop(context);
  }

  static void showMessage({
    required BuildContext context,
    required String message,
    String title = '',
    String? posActionName,
    VoidCallback? onPosAction,
    String? negActionName,
    VoidCallback? onNegAction,
  }) {
    List<Widget> actions = [];
    if (posActionName != null) {
      actions.add(
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onPosAction?.call();
          },
          child: Text(posActionName),
        ),
      );
    }
    if (negActionName != null) {
      actions.add(
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onNegAction?.call();
          },
          child: Text(negActionName),
        ),
      );
    }
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(message, style: AppStyles.semi24MainLightColor),
        title: Text(title, style: AppStyles.medium18MainColor),
        actions: actions,
      ),
    );
  }
}
