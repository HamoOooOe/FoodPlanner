import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_sizes_utils.dart';
import 'avatar_cubit.dart';

/// The current user's avatar: gallery photo when set, default icon otherwise.
class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, this.radius, this.onTap});

  final double? radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final responsiveRadius = radius != null
        ? AppSizesUtils.radius(radius!)
        : AppSizesUtils.radius(24);


    return BlocBuilder<AvatarCubit, String?>(
      builder: (context, path) {
        final avatar = CircleAvatar(
          radius: responsiveRadius,
          backgroundColor: scheme.primaryContainer,
          foregroundImage: path == null ? null : FileImage(File(path)),
          child: Icon(
            Icons.person,
            size: responsiveRadius,
            color: scheme.onPrimaryContainer,
          ),
        );
        return Semantics(
          label: 'Profile picture',
          button: onTap != null,
          child: onTap == null
              ? avatar
              : InkResponse(
                  onTap: onTap,
                  radius: responsiveRadius + AppSizesUtils.radius(8),
                  child: avatar,
                ),
        );
      },
    );
  }
}

