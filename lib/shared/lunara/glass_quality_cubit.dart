import 'package:flutter_bloc/flutter_bloc.dart';

/// 3 Liquid Glass rendering tiers as specified in `01_UI_UX_DESIGN_GUIDE.md`
/// and Screen 07 / 08 / 10.
enum GlassQuality {
  full, // Blur + specular highlight + luminous tint
  lite, // Lighter blur, static border
  fallback, // Zero blur, opaque high-contrast dark surface (A11Y / low-end)
}

class GlassQualityCubit extends Cubit<GlassQuality> {
  GlassQualityCubit() : super(GlassQuality.full);

  void setQuality(GlassQuality quality) => emit(quality);

  void toggleFallback() {
    emit(state == GlassQuality.fallback ? GlassQuality.full : GlassQuality.fallback);
  }
}
