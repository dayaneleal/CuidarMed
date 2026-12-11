import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../app/theme/app_colors.dart';
import '../controllers/usage_notice_controller.dart';

class UsageNoticePage extends StatefulWidget {
  const UsageNoticePage({super.key});

  @override
  State<UsageNoticePage> createState() => _UsageNoticePageState();
}

class _UsageNoticePageState extends State<UsageNoticePage> {
  @override
  void initState() {
    super.initState();
    Future<void>.microtask(
      () => context.read<UsageNoticeController>().load(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<UsageNoticeController>();

    if (controller.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (controller.hasAccepted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.go('/inicio');
        }
      });
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Container(
                width: 72,
                height: 72,
                decoration: const BoxDecoration(
                  color: AppColors.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.favorite_outline,
                  size: 36,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Bem-vindo ao CuidarMed',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 12),
              Text(
                'Organize medicamentos, acompanhe administrações programadas '
                'e consulte o histórico das alterações.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.errorContainer,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.error.withOpacity(0.35)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Icon(Icons.info_outline, color: AppColors.error),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Este app é uma ferramenta de organização e registro. '
                        'Não realiza diagnósticos, prescrições ou '
                        'recomendações clínicas.',
                      ),
                    ),
                  ],
                ),
              ),
              if (controller.errorMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  controller.errorMessage!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ],
              const Spacer(),
              ElevatedButton(
                onPressed: () async {
                  final accepted = await controller.accept();
                  if (accepted && context.mounted) {
                    context.go('/inicio');
                  }
                },
                child: const Text('Entendi e continuar'),
              ),
              const SizedBox(height: 12),
              Text(
                'Os dados ficam somente neste dispositivo.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
