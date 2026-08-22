import 'dart:io';

import 'package:collection/collection.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/avatar_system/data/avatar_assets_response.dart';
import 'package:el_moasser_app/features/avatar_system/logic/avatar_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'dart:developer' as d;
import '../../../core/networking/api_result.dart';
import '../data/avatar_repo.dart';

class AvatarCubit extends Cubit<AvatarState> {
  final AvatarRepo _avatarRepo;

  AvatarCubit(this._avatarRepo) : super(const AvatarState.initial());

  String selectedTap = "skinsTap";
  bool isSaving = false;

  AvatarAssetsComponent? selectedSkin;
  AvatarAssetsComponent? selectedHair;
  AvatarAssetsComponent? selectedFace;
  AvatarAssetsComponent? selectedCloth;
  AvatarAssetsComponent? selectedAccessories;

  AvatarAssetsModel? avatarAssets;
  void getAvatarAssets() async {
    try {
      avatarAssets = null;
      emit(const AvatarState.loading());

      final response = await _avatarRepo.getAvatarAssets();

      if (isClosed) return;

      response.when(
        success: (apiResponse) {
          avatarAssets = apiResponse;
          // The endpoint can answer 200 with every list empty. Taking .first
          // here threw "Bad state: No element", which surfaced to the user as
          // the raw exception text instead of a real explanation.
          selectedSkin = avatarAssets?.skinList?.firstOrNull;
          selectedHair = avatarAssets?.hairList?.firstOrNull;
          selectedFace = avatarAssets?.faceList?.firstOrNull;
          selectedCloth = avatarAssets?.clothList?.firstOrNull;
          selectedAccessories = avatarAssets?.accessoriesList?.firstOrNull;

          if (_hasNoAssets) {
            emit(AvatarState.error(message: 'no_avatar_assets'.tr()));
            return;
          }

          emit(AvatarState.success(avatarAssets));
        },
        failure: (error) {
          emit(AvatarState.error(message: error.displayMessage));
        },
      );
    } catch (e, s) {
      if (isClosed) return;
      d.log('Get avatar assets error', error: e, stackTrace: s);
      emit(AvatarState.error(message: 'unexpected_error'.tr()));
    }
  }

  /// Whether the server returned no avatar parts at all — nothing can be built
  /// or previewed, so the screen has to say so rather than show an empty grid.
  bool get _hasNoAssets {
    final lists = [
      avatarAssets?.skinList,
      avatarAssets?.hairList,
      avatarAssets?.faceList,
      avatarAssets?.clothList,
      avatarAssets?.accessoriesList,
      avatarAssets?.eyesList,
    ];
    return lists.every((list) => list == null || list.isEmpty);
  }

  void changeSelectedTap(String tap) {
    emit(const AvatarState.loading());
    selectedTap = tap;
    emit(AvatarState.success(avatarAssets));
  }

  List<AvatarAssetsComponent> getCurrentList() {
    switch (selectedTap) {
      case "skinsTap":
        return avatarAssets?.skinList ?? [];
      case "faceTap":
        return avatarAssets?.faceList ?? [];
      case "hairTap":
        return avatarAssets?.hairList ?? [];
      case "clothesTap":
        return avatarAssets?.clothList ?? [];
      case "accessoriesTap":
        return avatarAssets?.accessoriesList ?? [];
      default:
        return [];
    }
  }

  bool isSelected(AvatarAssetsComponent item) {
    switch (selectedTap) {
      case "skinsTap":
        return selectedSkin?.id == item.id;
      case "faceTap":
        return selectedFace?.id == item.id;
      case "hairTap":
        return selectedHair?.id == item.id;
      case "clothesTap":
        return selectedCloth?.id == item.id;
      case "accessoriesTap":
        return selectedAccessories?.id == item.id;
      default:
        return false;
    }
  }

  void onItemSelected(AvatarAssetsComponent item) {
    emit(AvatarState.loading());
    switch (selectedTap) {
      case "skinsTap":
        selectedSkin = item;
        break;
      case "faceTap":
        selectedFace = item;
        break;
      case "hairTap":
        selectedHair = item;
        break;
      case "clothesTap":
        selectedCloth = item;
        break;
      case "accessoriesTap":
        selectedAccessories = item;
        break;
    }
    emit(AvatarState.success("data"));
  }

  Future<void> saveAvatarAsSvg() async {
    emit(const AvatarState.loading());
    isSaving = true;

    try {
      final skinSvg = await _getSvgContent(selectedSkin);
      final faceSvg = await _getSvgContent(selectedFace);
      final hairSvg = await _getSvgContent(selectedHair);
      final clothSvg = await _getSvgContent(selectedCloth);
      final accessoriesSvg = await _getSvgContent(selectedAccessories);

      // Combine all SVG parts with proper scaling
      final combinedSvg = '''
      <?xml version="1.0" encoding="UTF-8"?>
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 250 250" width="250" height="250" preserveAspectRatio="xMidYMid meet">
      <g id="skin" transform="scale(1)">$skinSvg</g>
      <g id="face" transform="scale(1)">$faceSvg</g>
      <g id="hair" transform="scale(1)">$hairSvg</g>
      <g id="clothes" transform="scale(1)">$clothSvg</g>
      <g id="accessories" transform="scale(1)">$accessoriesSvg</g>
      </svg>
      ''';

      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/avatar_${DateTime.now().millisecondsSinceEpoch}.svg');

      await file.writeAsString(combinedSvg, flush: true);
      emit(AvatarState.success(file));
      d.log("saved to ${file.path}");
      //d.log("file content to ${combinedSvg}");
    } catch (e, s) {
      d.log('Save avatar error', error: e, stackTrace: s);
      emit(AvatarState.error(message: 'unexpected_error'.tr()));
    } finally {
      isSaving = false;
    }
  }

  Future<String> _getSvgContent(AvatarAssetsComponent? component) async {
    if (component == null) return '';

    String content = '';
    // if (component.avatarCode != null && component.avatarCode!.isNotEmpty) {
    //   content = component.avatarCode!;
    // }
    //
    // else
      if (component.avatarPath != null && component.avatarPath!.isNotEmpty) {
      try {
        final uri = Uri.tryParse(component.avatarPath!);
        if (uri != null) {
          final response = await http.get(uri);
          if (response.statusCode == 200) {
            content = response.body;
          }
        }
      } catch (e) {
        d.log('Error fetching SVG content: $e');
      }
    }

    // Extract inner content while preserving structure
    if (content.contains('<svg') && content.contains('</svg>')) {
      final svgStartIndex = content.indexOf('<svg');
      final tagEndIndex = content.indexOf('>', svgStartIndex);
      final svgEndIndex = content.lastIndexOf('</svg>');

      if (tagEndIndex != -1 && svgEndIndex != -1 && svgEndIndex > tagEndIndex) {
        // Extract viewBox if present to understand original dimensions
        final svgTag = content.substring(svgStartIndex, tagEndIndex + 1);
        final viewBoxMatch = RegExp(r'viewBox="([^"]+)"').firstMatch(svgTag);

        String innerContent = content.substring(tagEndIndex + 1, svgEndIndex).trim();

        // If original had a different viewBox, wrap content in a group with proper transform
        if (viewBoxMatch != null) {
          final viewBoxValues = viewBoxMatch.group(1)!.split(RegExp(r'\s+'));
          if (viewBoxValues.length == 4) {
            final origWidth = double.tryParse(viewBoxValues[2]) ?? 250;
            final origHeight = double.tryParse(viewBoxValues[3]) ?? 250;

            // Only add transform if dimensions differ significantly
            if ((origWidth - 250).abs() > 1 || (origHeight - 250).abs() > 1) {
              final scaleX = 250 / origWidth;
              final scaleY = 250 / origHeight;
              final scale = scaleX < scaleY ? scaleX : scaleY; // uniform scale
              innerContent = '<g transform="scale($scale)">$innerContent</g>';
            }
          }
        }

        return innerContent;
      }
    }
    debugPrint("content is $content");
    return content;
  }
}
