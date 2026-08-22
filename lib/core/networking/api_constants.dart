class ApiConstants {
  // =========================
  // Core APIs
  // =========================
  static const String version = 'v1';
  // Auth
  static const String login = 'core/api/$version/profiles/auth/login';
  static const String register = 'core/api/$version/profiles/auth/register';
  static const String loginGuest = 'core/api/$version/profiles/auth/guest/login';
  static const String completeAccount = 'core/api/$version/profiles/auth/complete';
  static const String refreshToken = 'core/api/$version/profiles/auth/refresh-token';
  static const String searchForPerson =
      'core/api/$version/profiles/relationships/search';
  static const String searchForTeacher =
      'core/api/$version/profiles/relationships/search-teacher';
  static const String getLinkedUsers =
      'core/api/$version/profiles/relationships/dependents';
  static const String sendAddRequest =
      'core/api/$version/profiles/relationships/request';
  static const String createDependentChild =
      'core/api/$version/profiles/relationships/dependents';

  // OTP / Verification
  static const String sendOtp = 'core/api/$version/profiles/auth/request-otp';
  static const String checkOtp = 'core/api/$version/profiles/auth/verify-otp';
  static const String verifyOtp = 'core/api/$version/profiles/auth/verify-phone-otp';
  static const String resendPhoneOtp =
      'core/api/$version/profiles/auth/resend-phone-otp';
  static const String phoneVerification =
      'core/api/$version/profiles/auth/phone-verification';
  static const String updatePhoneEmail =
      'core/api/$version/profiles/auth/update-contact/request';
  static const String verifyPhoneEmail =
      'core/api/$version/profiles/auth/update-contact/verify';

  // Password
  static const String resetPassword = 'core/api/$version/profiles/auth/reset-password';
  static const String changePassword = 'core/api/$version/profiles/auth/change-password';
  static const String deleteAccount = 'core/api/$version/profiles/auth/delete-account';

  // Profile
  static const String getProfile = 'core/api/$version/profiles/auth/profile';
  static const String getGeneralInformation =
      'core/api/$version/profiles/auth/user-general-information';
  static const String updateProfile = 'core/api/$version/profiles/auth/update';
  static const String avatarAssets = 'core/api/$version/profiles/avatar/assets';
  static const String applyReferralCode =
      'core/api/$version/profiles/auth/apply-referral-code';

  // Lookups / General
  static const String getLookups = 'core/api/$version/lookups';
  static const String getParents = 'core/api/$version/parents';
  static const String getFaqs = 'core/api/$version/profiles/faqs';
  static const String getContactUs = 'core/api/$version/profiles/links';

  // Notifications
  static const String getNotifications = 'core/api/$version/notifications/all';
  static const String getCourseNotifications = 'core/api/$version/notifications';
  static const String markNotificationViewed =
      'core/api/$version/notifications/{id}/viewed';

  // Rewards / Gamification
  static const String claimPoints = 'core/api/$version/rewards/claim';
  static const String deductPoints = 'core/api/$version/rewards/deduct-quiz';
  static const String getGamification = 'core/api/$version/profiles/gamification';

  // Bookmarks
  static const String bookmarkItem = 'core/api/$version/profiles/bookmarks/toggle';
  static const String getBookmarks = 'core/api/$version/profiles/bookmarks/categorized';

  // Barcode / Scan
  static const String addScannedSubject = 'core/api/$version/barcodes/scan';

  // Ads
  static const String getSliders = 'core/api/$version/ads';

  // =========================
  // Content APIs
  // =========================

  // Reels
  static const String getReels = 'content/api/$version/reels/feed';
  static const String makeReelsAsViewed = 'content/api/$version/reels/';

  // Subjects
  static const String getSubjectList = 'content/api/$version/subjects';
  static const String getGiftSubjectList =
      'content/api/$version/weekly-missions/locked-subjects-gifts';
  static const String getSubjectTree = 'content/api/$version/subject-nodes';
  static const String getSubjectStatistics = 'core/api/$version/subject-statistics';
  static const String getGeneralStatistics = 'content/api/$version/subjects/statistics';
  static const String getLibraryContent = 'content/api/$version/subjects/library';

  // Study Plans
  static const String getStudyPlan = 'content/api/$version/study-plans/list';

  // Learning Objects
  static const String getLearningObject = 'content/api/$version/learning-objects';
  static const String getQrCodeObject = 'content/api/$version/learning-objects/qr-code/{code}';
  static const String getLoData = 'content/api/$version/learning-objects/details/{id}';
  static const String getQuiz = 'content/api/$version/learning-objects/details/';
  static const String getVideoData = 'content/api/$version/learning-objects/details/';
  static const String submitGPSQuiz = 'content/api/$version/learning-objects/details/';
  static const String getDictionaryData =
      'content/api/$version/learning-objects/{learningObjectId}/dictionary';
  static const String getLastActivities =
      'content/api/$version/learning-objects/interactions/recent';

  static const String setTime = 'content/api/$version/learning-objects/{id}/interaction';
  static const String rateItem = 'content/api/$version/learning-objects/{id}/rating';

  // Weekly Missions / Competition
  static const String getCompetition = 'content/api/$version/weekly-missions';
  static const String accessLearningObject =
      'content/api/$version/weekly-missions/learning-objects';
  static const String claimWeeklyCompetition =
      'content/api/$version/weekly-missions/sections/{id}/claim';
  static const String redeemGift = 'content/api/$version/weekly-missions/redeem-gift';

  // Exams
  static const String getExams = 'content-proxy/content/exams/all';
  static const String sendExerciseGrade =
      'content-proxy/content/questions/add_answer';
  static const String notificationsRespond =
      'core/api/$version/notifications/{notificationId}/respond';
  static const String unlinkDependents =
      'core/api/$version/profiles/relationships/dependents/{studentId}/unlink';
  static const String verifyPassword = 'core/api/$version/profiles/auth/verify-password';
  static const String activateChild = 'core/api/$version/profiles/auth/restore-account';
  static const String separateChild =
      'core/api/$version/profiles/relationships/dependents/{studentId}/separate';
  static const String getProgressChart = 'core/api/$version/study-plan/progress-chart';
  static const String getQuizResultChart =
      'core/api/$version/subject-statistics/records/quiz-result/{learningObjectId}';

  static const String getTeacherCourses =
      'core/api/$version/profiles/courses/my-courses';
  static const String joinCourse = 'core/api/$version/profiles/courses/join';
  static const String getStudentCourses = 'core/api/$version/profiles/courses/enrolled';
  static const String leaveCourse = 'core/api/$version/profiles/courses/{id}/leave';
  static const String toggleArchiveCourse =
      'core/api/$version/profiles/courses/{id}/toggle-archive';
  static const String getStudentAssignments =
      'core/api/$version/profiles/courses/{id}/student-assignments';

  static const String createCourse = 'core/api/$version/profiles/courses';
  static const String inviteStudentToCourse =
      'core/api/$version/profiles/courses/{courseId}/invite';
  static const String getCourseModerators =
      'core/api/$version/profiles/courses/{courseId}/moderations';
  static const String addCourseModerator =
      'core/api/$version/profiles/courses/{courseId}/moderation-requests';
  static const String deleteCourseModerator =
      'core/api/$version/profiles/courses/{courseId}/moderations/{teacherId}';
  static const String handleCourseInvite =
      'core/api/$version/profiles/courses/requests/{requestId}/handle';
  static const String createHomework = 'core/api/$version/profiles/courses/assignments';
  static const String getCourseAssignments =
      'core/api/$version/profiles/courses/assignments';
  static const String editCourseAssignment =
      'core/api/$version/profiles/courses/assignments/{assignmentId}';
  static const String resendCourseAssignment =
      'core/api/$version/profiles/courses/assignments/{assignmentId}/resend';
  static const String respondCourseAssignment =
      'core/api/$version/profiles/courses/assignments/{assignmentId}/respond';

  static const String getTeacherSubjects =
      'core/api/$version/profiles/auth/teacher-subjects';
  static const String getTeacherHomeStatistics =
      'core/api/$version/profiles/courses/statistics/sent-items';
  static const String getTracks = 'content/api/$version/tracks';
  static const String filterSubjects =
      'core/api/$version/profiles/courses/teacher-subjects/filter';
  static const String getCourseRanking =
      'core/api/$version/profiles/teacher/courses/{id}/quiz-ranking';
  static const String getStudentCourseRanking =
      'core/api/$version/profiles/student/quizzes/{id}/ranking';
  static const String getHomeworkStudents =
      'core/api/$version/profiles/courses/assignments/{courseAssignmentId}/students';
  static const String getTerms = 'content/api/$version/subjects/terms';

  static const String getChannelMessages =
      'core/api/$version/profiles/courses/channels/{channelId}/messages';
  static const String sendChannelMessages =
      'core/api/$version/profiles/courses/channels/messages';
  static const String addMessageReaction =
      'core/api/$version/profiles/courses/channels/{channelId}/messages/{messageId}/reactions';
  static const String getTeacherGrades =
      'core/api/$version/profiles/courses/teacher-grades';
  static const String notifyPerson =
      'core/api/$version/profiles/teacher/courses/{courseId}/students/{studentId}/notify';
  static const String getTeacherCourseStudents =
      'core/api/$version/profiles/teacher/courses/{courseId}/students';
  static const String getTeacherStudentsInCourse =
      'core/api/$version/profiles/courses/students/{studentId}/courses';
  static const String getStudentWeeklyStats =
      'core/api/$version/profiles/teacher/courses/{courseId}/students/{studentId}/weekly-stats';

  static const String getStudentInteractions =
      'core/api/$version/profiles/teacher/courses/{courseId}/students/{studentId}/interactions';
  static const String getChildSubjectWeeklyStats =
      'core/api/$version/profiles/relationships/subjects/{subjectId}/weekly-stats';
  static const String getChildSubjectInteractions =
      'core/api/$version/profiles/relationships/subjects/{subjectId}/interactions';
  static const String deleteStudentFromCourse =
      'core/api/$version/profiles/courses/{courseId}/students/{studentId}';
  static const String getTeacherQuestions = 'core/api/$version/profiles/teacher/questions';
  static const String updateQuestion = 'core/api/$version/profiles/teacher/questions';
  static const String updateQuestionAnswers = 'core/api/$version/profiles/teacher/questions/{questionId}/answers';
  static const String getGpsQuestions = 'content/api/$version/learning-objects/questions';
  static const String getAllExams = 'core/api/$version/profiles/teacher/quizzes';
  
  static const String learningObjects = 'content/api/$version/learning-objects';


  static const String createExam = 'core/api/$version/profiles/teacher/quizzes/create-and-send';
  static const String updateQuiz = 'core/api/$version/profiles/teacher/quizzes';
  static const String deleteQuiz = 'core/api/$version/profiles/teacher/course-quizzes';
  static const String resendQuiz = 'core/api/$version/profiles/teacher/quizzes';
  static const String getQuizTracker = 'core/api/$version/profiles/teacher/course-quizzes';
  static const String archiveQuiz = 'core/api/$version/profiles/teacher/course-quizzes/{courseQuiz}/archive';
  static const String getStudentQuizzesForCourse = 'core/api/$version/profiles/student/quizzes';

  static const String submitTeacherQuiz = 'core/api/$version/profiles/student/quizzes/submissions/{submissionId}/submit';
  static const String verifyLogin = 'core/api/$version/profiles/auth/social-login';

}
