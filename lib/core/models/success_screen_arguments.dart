class SuccessScreenArguments {
  final String? headTitle;
  final String? lottieUrl;
  final String? title;
  final String? subtitle;
  final String? buttonText;
  final Function? fun;
  final String? secondButtonText;
  final Function? secondButtonFun;


  SuccessScreenArguments(
      {this.title,
      this.lottieUrl,
      this.headTitle,
      this.subtitle,
      this.secondButtonText,
      this.buttonText,
      this.secondButtonFun,
      this.fun});
  Map toJson() => {
        "title": title,
        "lottieUrl": lottieUrl,
        "headTitle": headTitle,
        "subtitle": subtitle,
        "buttonText": buttonText,
        "secondButtonText": secondButtonText,
        "secondButtonFun": secondButtonFun,
        "fun": fun
      };
}
