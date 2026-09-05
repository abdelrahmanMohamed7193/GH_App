import 'package:aqarat/features/fav/presentation/view_model/fav_cubit.dart';
import 'package:aqarat/features/fav/presentation/views/widgets/fav_toast_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesLoader extends StatefulWidget {
  final Widget child;

  const FavoritesLoader({super.key, required this.child});

  @override
  State<FavoritesLoader> createState() => _FavoritesLoaderState();
}

class _FavoritesLoaderState extends State<FavoritesLoader> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<FavCubit>().getAllFavProperties();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FavToastListener(child: widget.child);
  }
}