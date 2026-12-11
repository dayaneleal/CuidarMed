import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../features/person_assisted/domain/entities/person_assisted.dart';
import '../../../../features/person_assisted/domain/repositories/person_assisted_repository.dart';
import '../di/service_locator.dart';
import '../utils/date_formatter.dart';

class AppHeader extends StatefulWidget {
  const AppHeader({super.key});

  @override
  State<AppHeader> createState() => _AppHeaderState();
}

class _AppHeaderState extends State<AppHeader> {
  PersonAssisted? _person;

  @override
  void initState() {
    super.initState();
    _loadPerson();
  }

  Future<void> _loadPerson() async {
    if (!getIt.isRegistered<PersonAssistedRepository>()) {
      return;
    }
    try {
      final person = await getIt<PersonAssistedRepository>().getCurrent();
      if (mounted) {
        setState(() => _person = person);
      }
    } on Object {
      // Keep fallback subtitle if person assisted cannot be loaded.
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final subtitle = _buildSubtitle();
    final dateBadge = DateFormatter.dayMonth(DateTime.now());

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        border: Border(
          bottom: BorderSide(
            color: colors.outlineVariant.withOpacity(0.45),
          ),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colors.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.favorite,
                  color: colors.onPrimary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'CuidarMed',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: colors.primary,
                      ),
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: colors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: colors.brandTeal.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  dateBadge,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: colors.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _buildSubtitle() {
    final person = _person;
    if (person == null || person.name.trim().isEmpty) {
      return 'Rotina de cuidados';
    }
    final birthDate = person.birthDate;
    if (birthDate == null) {
      return person.name;
    }
    final now = DateTime.now();
    var age = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    if (age > 0 && age < 130) {
      return '${person.name} • $age anos';
    }
    return person.name;
  }
}
