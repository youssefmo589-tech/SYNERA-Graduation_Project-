// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/apple.svg
  SvgGenImage get apple => const SvgGenImage('assets/icons/apple.svg');

  /// File path: assets/icons/email.svg
  SvgGenImage get email => const SvgGenImage('assets/icons/email.svg');

  /// File path: assets/icons/favorite.svg
  SvgGenImage get favorite => const SvgGenImage('assets/icons/favorite.svg');

  /// File path: assets/icons/gogle.svg
  SvgGenImage get gogle => const SvgGenImage('assets/icons/gogle.svg');

  /// File path: assets/icons/home.svg
  SvgGenImage get home => const SvgGenImage('assets/icons/home.svg');

  /// File path: assets/icons/lock.svg
  SvgGenImage get lock => const SvgGenImage('assets/icons/lock.svg');

  /// File path: assets/icons/notificationicon.svg
  SvgGenImage get notificationicon =>
      const SvgGenImage('assets/icons/notificationicon.svg');

  /// File path: assets/icons/stars.svg
  SvgGenImage get stars => const SvgGenImage('assets/icons/stars.svg');

  /// File path: assets/icons/statistics.svg
  SvgGenImage get statistics =>
      const SvgGenImage('assets/icons/statistics.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    apple,
    email,
    favorite,
    gogle,
    home,
    lock,
    notificationicon,
    stars,
    statistics,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/AppIcon-01.png
  AssetGenImage get appIcon01 =>
      const AssetGenImage('assets/images/AppIcon-01.png');

  /// File path: assets/images/Banque Misr official logo.png
  AssetGenImage get banqueMisrOfficialLogo =>
      const AssetGenImage('assets/images/Banque Misr official logo.png');

  /// File path: assets/images/Banque du Caire official logo.png
  AssetGenImage get banqueDuCaireOfficialLogo =>
      const AssetGenImage('assets/images/Banque du Caire official logo.png');

  /// File path: assets/images/Brand header (diagonal).png
  AssetGenImage get brandHeaderDiagonal =>
      const AssetGenImage('assets/images/Brand header (diagonal).png');

  /// File path: assets/images/CIB official logo.png
  AssetGenImage get cIBOfficialLogo =>
      const AssetGenImage('assets/images/CIB official logo.png');

  /// File path: assets/images/Glass slab.png
  AssetGenImage get glassSlab =>
      const AssetGenImage('assets/images/Glass slab.png');

  /// File path: assets/images/Lavender ambient light.png
  AssetGenImage get lavenderAmbientLight =>
      const AssetGenImage('assets/images/Lavender ambient light.png');

  /// File path: assets/images/Logo mark.png
  AssetGenImage get logoMark =>
      const AssetGenImage('assets/images/Logo mark.png');

  /// File path: assets/images/Silver ambient light.png
  AssetGenImage get silverAmbientLight =>
      const AssetGenImage('assets/images/Silver ambient light.png');

  /// File path: assets/images/Wordmark YNERA.png
  AssetGenImage get wordmarkYNERA =>
      const AssetGenImage('assets/images/Wordmark YNERA.png');

  /// File path: assets/images/nativeSplash-01.png
  AssetGenImage get nativeSplash01 =>
      const AssetGenImage('assets/images/nativeSplash-01.png');

  /// File path: assets/images/splash background.png
  AssetGenImage get splashBackground =>
      const AssetGenImage('assets/images/splash background.png');

  /// File path: assets/images/surface1.png
  AssetGenImage get surface1 =>
      const AssetGenImage('assets/images/surface1.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    appIcon01,
    banqueMisrOfficialLogo,
    banqueDuCaireOfficialLogo,
    brandHeaderDiagonal,
    cIBOfficialLogo,
    glassSlab,
    lavenderAmbientLight,
    logoMark,
    silverAmbientLight,
    wordmarkYNERA,
    nativeSplash01,
    splashBackground,
    surface1,
  ];
}

abstract final class Assets {
  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
