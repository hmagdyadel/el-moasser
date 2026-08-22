import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../subject_tree/logic/subject_tree_cubit.dart';
import '../../subject_tree/ui/index_list_widget.dart';
class ChildSubjectProgress extends StatefulWidget {
  final String subjectId;
  const ChildSubjectProgress({super.key, required this.subjectId});

  @override
  State<ChildSubjectProgress> createState() => _ChildSubjectProgressState();
}

class _ChildSubjectProgressState extends State<ChildSubjectProgress> {
  late final cubit = context.read<SubjectTreeCubit>();
  @override
  void initState() {
    cubit.getSubjectTree(widget.subjectId);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return IndexListWidget(isRTL: true,showProgress: true,);
  }
}
