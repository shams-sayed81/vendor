import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/cubit/language/language_cubit.dart';

import 'core/rouets/app_router.dart';
import 'features/onboarding/ui/views/onboarding_page_view.dart';
import 'generated/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<LanguageCubit>(create: (context) => LanguageCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return BlocBuilder<LanguageCubit, LanguageState>(
          builder: (context, state) {
            final cubit = context.read<LanguageCubit>();
            bool isArabic = cubit.isArabic ?? false;

            if (state is LanguageChanged) {
              isArabic = state.isArabic;
            }

            final currentLocale = isArabic
                ? const Locale('ar')
                : const Locale('en');

            return MaterialApp.router(
              routerConfig: AppRouter.getRouter(
                isNotFirstLogin: false,
                token: '',
              ),
              debugShowCheckedModeBanner: false,
              theme: ThemeData.light(),


              locale: currentLocale,
              supportedLocales: S.delegate.supportedLocales,
              localizationsDelegates: const [
                S.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],

              builder: (context, widget) {
                return MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: TextScaler.linear(1.0)),
                  child:OnboardingView(),
                );
              },
            );
          },
        );
      },
    );
  }
}
