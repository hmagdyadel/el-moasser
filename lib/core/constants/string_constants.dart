
const String fontName = "Tajawal";
const String appName = "المعاصر والإمتحان";
const String imageUrl = "assets/images";
const int appId = 1;
const int otpInterval = 60;
const String defaultAppLanguageCode = "ar";
const String termsAndConditionsUrl = "https://gpseducation.com/terms-and-conditions/";
const String technicalSupportPhone = "15014";
const String androidAppPackageName = "eg.com.gps.elmoasser.el_moasser_app";
const String iosAppId = "id1234567890";
const String googlePlayUrl = 'https://play.google.com/store/apps/details?id=eg.com.gps.app';
const String appStoreUrl = 'https://apps.apple.com/app/id6743208056';
const String appGalleryUrl = 'https://.huawei.com/#/app/C115119209';
const String svgsUrl = "assets/svgs";
//create
const String multipleChoiceTypeId='10000001-0000-0000-0000-000000000001';
const String multipleSelectTypeId='10000001-0000-0000-0000-000000000004';
const String assistantRole='12000001-0000-0000-0000-000000000007';
const int levelIOfDifficulty=3;

//chatbot
const String appIdForChat="eg.com.gps.app";

/// Where a QR/deep link code is rebuilt into a browsable URL.
///
/// The OS strips the scheme and host before handing the route to Flutter, so
/// the original link cannot be recovered from the route alone. When the code
/// resolves to no learning object we fall back to opening it on the web, which
/// needs a host to rebuild against.
const String deepLinkWebBase = "https://gps-eg.org";

// API keys are injected at build time — see ApiKeys in core/constants/api_keys.dart.


//const String urlTestFor3d='https://storage.gps.com.eg/unity/ss_ar9/index.html';
//const String urlTestFor2d='https://storage.gps.com.eg/e-book/2491213213/index.html';

const String htmlForTest = '''
    <h1 style="color:#1e88e5; background-color:#e3f2fd; padding:10px;">
      اختبار عارض HTML
    </h1>
    <p style="background-color:#fff3e0; padding:8px;"> هذه <b style="color:#d32f2f;"> فقرة </b> تحتوي على <i style="color:#6a1b9a;">مائل </i>،<u style="color:#2e7d32;"> تسطير</u>، وفاصل سطر <br>داخل نفس الفقرة.
</p>
<h2 style="color:#ef6c00;">قسم الرياضيات</h2>
<p>
مثال على رياضيات مضمّنة:<span class="math">x^2 + y^2 = z^2</span> مع بعض <span style="color:#00897b;">النص الملوّن</span>
</p>
<p style="background-color:#f1f8e9;">
رياضيات أخرى:<span class="math">\frac{a}{b} = c</span>
</p>
<h2 style="color:#6d4c41;">اختبار الصورة</h2>

<p style="background-color:#ede7f6;">
هذه صورة مضمّنة:<img src="https://upload.wikimedia.org/wikipedia/commons/3/3f/Fronalpstock_big.jpg" width="100" />
</p>
<h2 style="color:#c62828;">اختبار القوائم</h2>
<ul style="background-color:#fce4ec; padding:10px;">
<li>العنصر الأول</li>
<li style="color:#1b5e20;">العنصر الثاني مع نص <b>عريض</b></li>
<li>
قائمة متداخلة:
<ul>
<li style="color:#283593;">العنصر الفرعي أ</li>
<li>العنصر الفرعي ب</li>
</ul>
</li>
</ul>

<ol style="background-color:#e8f5e9; padding:10px;">
<li>الأول مرتّب</li>
<li style="color:#ad1457;">الثاني مرتّب</li>
<li>
الثالث مع رياضيات
<span class="math">E = mc^2</span>
</li>
</ol>

<h2 style="color:#0277bd;">اختبار الاقتباس</h2>

<blockquote style="background-color:#eceff1;">
هذا نص اقتباس.
يجب أن يحتوي على حد أيسر ومسافة داخلية.
</blockquote>

<h2 style="color:#4e342e;">اختبار كتلة الكود</h2>

<pre dir="ltr"  style="background-color:#263238; color:#ffffff; padding:10px;">
void main() {
print("مرحبا بالعالم");
}
</pre>
<h2 style="color:#0277bd;">اختبار الصوت</h2>

<p style="background-color:#e3f2fd;">
استمع إلى هذا المقطع الصوتي:
<audio src="https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3" controls></audio>
</p>

<h2 style="color:#5e35b1;">محتوى مختلط</h2>

<p style="background-color:#fffde7;">
هذا مزيج: نص، <b style="color:#e53935;">عريض</b>، رياضيات <span class="math">\\int_0^1 x^2 dx</span>،وصورة أدناه.
</p>
<h2 style="color:#00838f;">اختبار الفيديو</h2>

<p style="background-color:#e0f7fa; padding:10px;">
شاهد هذا المقطع:
<video width="320" height="240" controls>
<source src="https://www.w3schools.com/html/mov_bbb.mp4" type="video/mp4">
</video>
</p>
<p style="background-color:#f3e5f5;">
نهاية الاختبار ✔
</p>
''';
// const String htmlForTestFromKhaled ='''
// <div dir=\"rtl\"><br><\/div>i can&nbsp; (<mjx-container class=\"MathJax CtxtMenu_Attached_0\" jax=\"SVG\" tabindex=\"0\" ctxtmenu_counter=\"5\" style=\"position: relative;\"><svg xmlns=\"http:\/\/www.w3.org\/2000\/svg\" width=\"4.587ex\" height=\"1.934ex\" role=\"img\" focusable=\"false\" viewBox=\"0 -705 2027.6 855\" xmlns:xlink=\"http:\/\/www.w3.org\/1999\/xlink\" aria-hidden=\"true\" style=\"vertical-align: -0.339ex;\"><g stroke=\"currentColor\" fill=\"currentColor\" stroke-width=\"0\" transform=\"scale(1,-1)\"><g data-mml-node=\"math\"><g data-mml-node=\"mi\"><use data-c=\"1D436\" xlink:href=\"#MJX-TEX-I-1D436\"><\/use><\/g><g data-mml-node=\"msub\" transform=\"translate(760,0)\"><g data-mml-node=\"mi\"><use data-c=\"1D43B\" xlink:href=\"#MJX-TEX-I-1D43B\"><\/use><\/g><g data-mml-node=\"mn\" transform=\"translate(864,-150) scale(0.707)\"><use data-c=\"34\" xlink:href=\"#MJX-TEX-N-34\"><\/use><\/g><\/g><\/g><\/g><\/svg><mjx-assistive-mml unselectable=\"on\" display=\"inline\"><math xmlns=\"http:\/\/www.w3.org\/1998\/Math\/MathML\"><mi>C<\/mi><msub><mi>H<\/mi><mn>4<\/mn><\/msub><\/math><\/mjx-assistive-mml><\/mjx-container>) have&nbsp; &nbsp;<span class=\"math-equation\" data-latex=\"99^{982}\\,8^2\" contenteditable=\"false\" style=\"display: inline-block; padding: 0 0 0 0; margin: 0 0 4px 0\"><mjx-container class=\"MathJax CtxtMenu_Attached_0\" jax=\"SVG\" tabindex=\"0\" ctxtmenu_counter=\"24\" style=\"position: relative;\"><svg xmlns=\"http:\/\/www.w3.org\/2000\/svg\" width=\"7.347ex\" height=\"2.005ex\" role=\"img\" focusable=\"false\" viewBox=\"0 -864 3247.2 886\" xmlns:xlink=\"http:\/\/www.w3.org\/1999\/xlink\" aria-hidden=\"true\" style=\"vertical-align: -0.05ex;\"><g stroke=\"currentColor\" fill=\"currentColor\" stroke-width=\"0\" transform=\"scale(1,-1)\"><g data-mml-node=\"math\"><g data-mml-node=\"msup\"><g data-mml-node=\"mn\"><use data-c=\"39\" xlink:href=\"#MJX-TEX-N-39\"><\/use><use data-c=\"39\" xlink:href=\"#MJX-TEX-N-39\" transform=\"translate(500,0)\"><\/use><\/g><g data-mml-node=\"TeXAtom\" transform=\"translate(1033,393.1) scale(0.707)\" data-mjx-texclass=\"ORD\"><g data-mml-node=\"mn\"><use data-c=\"39\" xlink:href=\"#MJX-TEX-N-39\"><\/use><use data-c=\"38\" xlink:href=\"#MJX-TEX-N-38\" transform=\"translate(500,0)\"><\/use><use data-c=\"32\" xlink:href=\"#MJX-TEX-N-32\" transform=\"translate(1000,0)\"><\/use><\/g><\/g><\/g><g data-mml-node=\"mstyle\" transform=\"translate(2143.7,0)\"><g data-mml-node=\"mspace\"><\/g><\/g><g data-mml-node=\"msup\" transform=\"translate(2310.7,0)\"><g data-mml-node=\"mn\"><use data-c=\"38\" xlink:href=\"#MJX-TEX-N-38\"><\/use><\/g><g data-mml-node=\"mn\" transform=\"translate(533,363) scale(0.707)\"><use data-c=\"32\" xlink:href=\"#MJX-TEX-N-32\"><\/use><\/g><\/g><\/g><\/g><\/svg><mjx-assistive-mml unselectable=\"on\" display=\"inline\"><math xmlns=\"http:\/\/www.w3.org\/1998\/Math\/MathML\"><msup><mn>99<\/mn><mrow data-mjx-texclass=\"ORD\"><mn>982<\/mn><\/mrow><\/msup><mstyle scriptlevel=\"0\"><mspace width=\"0.167em\"><\/mspace><\/mstyle><msup><mn>8<\/mn><mn>2<\/mn><\/msup><\/math><\/mjx-assistive-mml><\/mjx-container><\/span>&nbsp;&nbsp;''';