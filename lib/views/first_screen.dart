import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizationtest/l10n/app_localizations.dart';
import 'package:localizationtest/lang_cubit/lang_cubit.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.translate),
          onPressed: () {
            context.read<LangCubit>().changeLanguage();
          },
        ),
      ),
      body: Center(
        child: Text(
            AppLocalizations.of(context)!.hello,
        ),
      ),
    );
  }
}
