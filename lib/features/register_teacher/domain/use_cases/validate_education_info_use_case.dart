// class ValidateEducationInfoUseCase {
//   ValidateEducationInfoUseCase();
//
//   ({bool isValid, List<String> errors, Map<String, String?>? data}) execute({
//     String? educationTypeId,
//     String? gradeId,
//     String? divisionId,
//     bool? hasDivision,
//   }) {
//     final errors = <String>[];
//
//     // Add validation if needed
//     if (gradeId == null || gradeId.isEmpty) {
//       errors.add("grade_required");
//     }
//
//     if (educationTypeId == null || educationTypeId.isEmpty) {
//       errors.add("education_type_required");
//     }
//
//     if ((hasDivision??false) && divisionId==null) {
//       errors.add("divisionId_required");
//     }
//
//     if (errors.isNotEmpty) {
//       return (isValid: false, errors: errors, data: null);
//     }
//
//     return (
//     isValid: true,
//     errors: [],
//     data: {
//       'gradeId': gradeId,
//       'educationTypeId': educationTypeId,
//       'divisionId': divisionId,
//     }
//     );
//   }
// }