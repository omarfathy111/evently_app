import 'package:evently_app/core/utils/app_size_utils.dart';
import 'package:evently_app/core/utils/app_styles.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:evently_app/providers/home_provider.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:evently_app/screens/widgets/events_list_section.dart';
import 'package:evently_app/screens/widgets/events_section.dart';
import 'package:evently_app/screens/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    // دول موجودين فوق HomeTab (في main.dart) فمفيش مشكلة
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);


    return ChangeNotifierProvider(
      create: (context) => HomeProvider(),
      builder: (context, child) {
        return Column(
          spacing: AppSizeUtils.getheight(context) * 0.02,
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      textName: AppLocalizations.of(context)!.welcome_back,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    TextWidget(
                      textName: userProvider.currentUser!.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    themeProvider.isDark ? Icons.dark_mode_outlined : Icons.sunny,
                    color: Theme.of(context).cardColor,
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: AppSizeUtils.getwidth(context) * 0.02,
                    vertical: AppSizeUtils.getheight(context) * 0.01,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizeUtils.getwidth(context) * 0.02,
                    vertical: AppSizeUtils.getheight(context) * 0.01,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Theme.of(context).cardColor,
                  ),
                  child: TextWidget(
                    textName: languageProvider.appLanguage.toUpperCase(),
                    style: AppStyles.semi14White,
                  ),
                ),
              ],
            ),
             EventsSection(),
            const Expanded(child: EventsListSection()),
          ],
        );
      },
    );
  }
}