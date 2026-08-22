import 'package:camera/camera.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/mixins/pick_up_mixin.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/loader.dart';
import '../../../../generated/assets.dart';
import '../../logic/channel_cubit.dart';
import '../../logic/channel_state.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';
class InputController extends StatefulWidget {
  const InputController({super.key,required this.channelId});
  final String  channelId;

  @override
  State<InputController> createState() => _InputControllerState();
}

class _InputControllerState extends State<InputController> with  FilePickerMixin{
  late final ChannelCubit cubit = context.read<ChannelCubit>();

  final FocusNode _focusNode = FocusNode();
  XFile? selectedFile;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChannelCubit, ChannelStates>(
      builder: (context, state) {
        final keyboardInset = MediaQuery
            .of(context)
            .viewInsets
            .bottom;
        bool canInteract = state is! LoadingChannel;
        // final hasText = _controller.text.isNotEmpty;
        bool isLoading = state is LoadingSendingMessage;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selectedFile != null)
              Container(
                margin: EdgeInsets.symmetric(horizontal: edge, vertical: 8),
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: blue100),
                ),
                child: Row(
                  children: [
                    Icon(Icons.insert_drive_file, color: blue100),
                    SizedBox(width: 8),
                    Expanded(child: Text(selectedFile!.name, maxLines: 1, overflow: TextOverflow.ellipsis)),
                    PressScale(
                      onTap: () {
                        setState(() {
                          selectedFile = null;
                        });
                      },
                      child: Icon(Icons.close, color: Colors.red),
                    )
                  ],
                ),
              ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              padding: EdgeInsets.only(bottom: (edge) + keyboardInset, top: edge / 2),
              color: whiteColor,
              child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 70, maxHeight: 70),
            padding: EdgeInsets.only(left: edge, right: edge, top: edge * 0.5, bottom: edge * 0.5),
            decoration: const BoxDecoration(
              color: whiteColor,
              border: Border(top: BorderSide(color: blue100, width: 1)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: InputText(
                    hint: 'send_course_share'.tr(),
                    disableColor: whiteColor,
                    controller: cubit.controller,
                    focusNode: _focusNode,
                    textInputAction: TextInputAction.send,
                    maxLine: 1,
                    enable: canInteract,
                    onChanged: (v) =>setState(() {

                    }),
                    suffixIcon: cubit.controller.text.isEmpty ?
                    PressScale(
                      behavior: HitTestBehavior.opaque,
                      onTap: canInteract
                          ? () => _openFilePicker(context)
                          : null,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: SvgPicture.asset(
                          Assets.svgsAddFileIcon,

                        ),
                      ),
                    ) :
                    SizedBox.shrink(),
                    onSubmit: (_) {
                      if (cubit.controller.text.trim().isEmpty && selectedFile == null) {
                        context.showErrorToast("post_content_required".tr());
                        return;
                      }
                      cubit.sendMessage(
                          channelId:[ widget.channelId],
                          file: selectedFile
                      );
                      setState(() {
                        selectedFile = null;
                      });
                    },
                  ),
                ),
                SizedBox(width: edge / 2),
                Center(
                  child: PressScale(
                    onTap: () {
                      if (cubit.controller.text.trim().isEmpty && selectedFile == null) {
                        context.showErrorToast("post_content_required".tr());
                        return;
                      }
                      cubit.sendMessage(
                          channelId: [widget.channelId],
                          file: selectedFile
                      );
                      setState(() {
                        selectedFile = null;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput), color: canInteract ? aiColor : aiSecColor),
                      child: Center(
                        child: Opacity(
                          opacity: 1,
                          child: isLoading ? Loader(color: Colors.white,) :
                          SvgPicture.asset(
                            Assets.svgsSendMessage,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
          ],
        );
      },
    );
  }
  void _openFilePicker(BuildContext context) async {
    _focusNode.unfocus();

    final pickedFile = await pickFile(
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png', 'webp'],
    );

    if (pickedFile == null) {
      return;
    }

    setState(() {
      selectedFile = pickedFile;
    });
  }
}
