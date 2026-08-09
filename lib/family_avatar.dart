import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/routine.dart';

class FamilyAvatarWidget extends StatelessWidget {
  final FamilyMember member;
  final bool isSelected;
  final bool isActive;
  final VoidCallback? onTap;

  const FamilyAvatarWidget({
    super.key,
    required this.member,
    this.isSelected = false,
    this.isActive = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? AppTheme.primary : Colors.transparent,
                    width: 2.5,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppTheme.primary.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          )
                        ]
                      : [],
                ),
                child: CircleAvatar(
                  radius: 26,
                  backgroundColor: member.isDoctor
                      ? const Color(0xFF4A90D9)
                      : AppTheme.pinkMedium,
                  child: Text(
                    member.avatarInitials,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: member.isDoctor ? Colors.white : AppTheme.primary,
                    ),
                  ),
                ),
              ),
              if (isActive)
                Positioned(
                  bottom: 2,
                  right: 2,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: AppTheme.success,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              if (member.isDoctor)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: AppTheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.settings, size: 10, color: Colors.white),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            member.name,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? AppTheme.primary : AppTheme.textMedium,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class AddFamilyButton extends StatelessWidget {
  final VoidCallback? onTap;

  const AddFamilyButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppTheme.primary,
                width: 2,
                style: BorderStyle.solid,
              ),
              color: AppTheme.pinkSoft,
            ),
            child: const Icon(Icons.add, color: AppTheme.primary, size: 24),
          ),
          const SizedBox(height: 6),
          const Text(
            'Invite',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppTheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
