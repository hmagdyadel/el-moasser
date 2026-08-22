

import '../../../core/networking/api_result.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/networking/safe_call.dart';
import 'reels_response.dart';



class ReelsRepo extends BaseRepository {
  final ApiService _apiService;


  ReelsRepo(this._apiService, );

  Future<ApiResult<ReelsResponse>> getReels({bool useMock = false, int currentPage = 1, int perPage = 5,}) async {
    if (useMock) {
      return _getMockData(page: currentPage, limit: perPage);
    }
    return safeApiCall(() => _apiService.getReels( currentPage,  perPage));
  }

  Future<ApiResult<ReelsResponse>> _getMockData({required int page, required int limit,}) async {
    // 1️⃣ OLD DATA (UNCHANGED)
    final reelsList = [
      {
        "id": "1",
        "code": "reel_1",
        "title": {"en": "Vertical Reel 1", "ar": "ريل عمودي 1"},
        "descriptions": {
          "en": "A smooth 9:16 vertical reel streamed directly from the network. Designed to demonstrate full-screen playback, immersive viewing experience, and seamless video loading performance.",
          "ar": "ريل عمودي بنسبة 9:16 يتم تشغيله مباشرة من الإنترنت، مصمم لتجربة مشاهدة كاملة الشاشة مع أداء سلس وجودة تشغيل عالية."
        },
        "hasBtn": true,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=1",
        "isRead": false
      },
      {
        "id": "2",
        "code": "reel_2",
        "title": {"en": "Vertical Reel 2", "ar": "ريل عمودي 2"},
        "descriptions": {
          "en": "An engaging vertical reel optimized for mobile viewing.",
          "ar": "ريل عمودي تفاعلي مهيأ للموبايل."
        },
        "hasBtn": false,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=2",
        "isRead": false
      },
      {
        "id": "3",
        "code": "reel_3",
        "title": {"en": "Vertical Reel 3", "ar": "ريل عمودي 3"},
        "descriptions": {
          "en": "High-quality vertical video showcasing smooth playback, responsive controls, and a clean overlay UI suitable for reels, shorts, and story-like experiences.",
          "ar": "فيديو عمودي عالي الجودة يوضح سلاسة التشغيل وسرعة الاستجابة مع واجهة عرض نظيفة مناسبة للريلز والقصص."
        },
        "hasBtn": true,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=3",
        "isRead": false
      },
      {
        "id": "4",
        "code": "reel_4",
        "title": {"en": "Vertical Reel 4", "ar": "ريل عمودي 4"},
        "descriptions": {
          "en": "Perfect for testing autoplay and looping.",
          "ar": "مثالي لاختبار التشغيل التلقائي والتكرار."
        },
        "hasBtn": false,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=4",
        "isRead": false
      },
      {
        "id": "5",
        "code": "reel_5",
        "title": {"en": "Vertical Reel 5", "ar": "ريل عمودي 5"},
        "descriptions": {
          "en": "Immersive full-screen reel designed for testing UI overlays such as titles, descriptions, action buttons, and gradient shadows over video content.",
          "ar": "ريل كامل الشاشة لاختبار عناصر الواجهة مثل العناوين والأوصاف وأزرار التفاعل والتدرجات اللونية فوق الفيديو."
        },
        "hasBtn": true,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=5",
        "isRead": false
      },
      {
        "id": "6",
        "code": "reel_6",
        "title": {"en": "Vertical Reel 6", "ar": "ريل عمودي 6"},
        "descriptions": {
          "en": "Stunning visuals with smooth transitions.",
          "ar": "مرئيات مذهلة مع انتقالات سلسة."
        },
        "hasBtn": false,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=6",
        "isRead": false
      },
      {
        "id": "7",
        "code": "reel_7",
        "title": {"en": "Vertical Reel 7", "ar": "ريل عمودي 7"},
        "descriptions": {
          "en": "A vertically formatted reel created to test buffering behavior, loading placeholders, and fallback images in slow or unstable network conditions.",
          "ar": "ريل عمودي مخصص لاختبار التحميل المؤقت وصور الانتظار والتعامل مع ضعف أو عدم استقرار الإنترنت."
        },
        "hasBtn": true,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=7",
        "isRead": false
      },
      {
        "id": "8",
        "code": "reel_8",
        "title": {"en": "Vertical Reel 8", "ar": "ريل عمودي 8"},
        "descriptions": {
          "en": "Quick and captivating content.",
          "ar": "محتوى سريع وجذاب."
        },
        "hasBtn": false,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=8",
        "isRead": false
      },
      {
        "id": "9",
        "code": "reel_9",
        "title": {"en": "Vertical Reel 9", "ar": "ريل عمودي 9"},
        "descriptions": {
          "en": "Engaging vertical content with dynamic camera movements and cinematic effects, perfect for showcasing modern video player capabilities and gesture controls.",
          "ar": "محتوى عمودي جذاب مع حركات كاميرا ديناميكية وتأثيرات سينمائية، مثالي لعرض قدرات مشغل الفيديو الحديث والتحكم باللمس."
        },
        "hasBtn": true,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=9",
        "isRead": false
      },
      {
        "id": "10",
        "code": "reel_10",
        "title": {"en": "Vertical Reel 10", "ar": "ريل عمودي 10"},
        "descriptions": {
          "en": "Vibrant colors and fluid motion.",
          "ar": "ألوان نابضة بالحياة وحركة سلسة."
        },
        "hasBtn": false,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/SubaruOutbackOnStreetAndDirt.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=10",
        "isRead": false
      },
      {
        "id": "11",
        "code": "reel_11",
        "title": {"en": "Vertical Reel 11", "ar": "ريل عمودي 11"},
        "descriptions": {
          "en": "Optimized for fast loading and instant playback across all devices and network speeds, ensuring a seamless user experience with minimal buffering time.",
          "ar": "محسّن للتحميل السريع والتشغيل الفوري عبر جميع الأجهزة وسرعات الإنترنت، مما يضمن تجربة مستخدم سلسة مع الحد الأدنى من وقت التحميل."
        },
        "hasBtn": true,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/VolkswagenGTIReview.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=11",
        "isRead": false
      },
      {
        "id": "12",
        "code": "reel_12",
        "title": {"en": "Vertical Reel 12", "ar": "ريل عمودي 12"},
        "descriptions": {
          "en": "Crisp visuals for modern displays.",
          "ar": "مرئيات واضحة للشاشات الحديثة."
        },
        "hasBtn": false,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/WeAreGoingOnBullrun.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=12",
        "isRead": false
      },
      {
        "id": "13",
        "code": "reel_13",
        "title": {"en": "Vertical Reel 13", "ar": "ريل عمودي 13"},
        "descriptions": {
          "en": "Showcasing advanced video compression techniques while maintaining high visual quality, ideal for testing adaptive bitrate streaming and quality selection.",
          "ar": "يعرض تقنيات ضغط الفيديو المتقدمة مع الحفاظ على جودة بصرية عالية، مثالي لاختبار البث التكيفي واختيار الجودة."
        },
        "hasBtn": true,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/WhatCarCanYouGetForAGrand.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=13",
        "isRead": false
      },
      {
        "id": "14",
        "code": "reel_14",
        "title": {"en": "Vertical Reel 14", "ar": "ريل عمودي 14"},
        "descriptions": {
          "en": "Smooth playback with no interruptions.",
          "ar": "تشغيل سلس بدون انقطاعات."
        },
        "hasBtn": false,
        "video": "https://storage.googleapis.com/exoplayer-test-media-0/play.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=14",
        "isRead": false
      },
      {
        "id": "15",
        "code": "reel_15",
        "title": {"en": "Vertical Reel 15", "ar": "ريل عمودي 15"},
        "descriptions": {
          "en": "Features excellent audio-video synchronization and supports multiple quality levels, making it perfect for testing player controls and quality  from the network.",
          "ar": "ريل عمودي بنسبة 9:16 يتم تشغيله مباشرة من الإنترنت."
        },
        "hasBtn": true,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=1",
        "isRead": false
      },
      {
        "id": "16",
        "code": "reel_16",
        "title": {"en": "Vertical Reel 16", "ar": "ريل عمودي 16"},
        "descriptions": {
          "en": "An engaging vertical reel optimized for mobile viewing.",
          "ar": "ريل عمودي تفاعلي مهيأ للموبايل."
        },
        "hasBtn": false,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=2",
        "isRead": false
      },
      {
        "id": "17",
        "code": "reel_17",
        "title": {"en": "Vertical Reel 17", "ar": "ريل عمودي 17"},
        "descriptions": {
          "en": "High-quality vertical video showcasing smooth playback.",
          "ar": "فيديو عمودي عالي الجودة يوضح سلاسة التشغيل."
        },
        "hasBtn": true,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=3",
        "isRead": false
      },
      {
        "id": "18",
        "code": "reel_18",
        "title": {"en": "Vertical Reel 18", "ar": "ريل عمودي 18"},
        "descriptions": {
          "en": "A vertically formatted reel for testing buffering behavior.",
          "ar": "ريل عمودي مخصص لاختبار التحميل المؤقت."
        },
        "hasBtn": false,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=4",
        "isRead": false
      },
      {
        "id": "19",
        "code": "reel_19",
        "title": {"en": "Vertical Reel 19", "ar": "ريل عمودي 19"},
        "descriptions": {
          "en": "Immersive full-screen reel designed for testing UI overlays.",
          "ar": "ريل كامل الشاشة لاختبار عناصر الواجهة."
        },
        "hasBtn": true,
        "video": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4",
        "imageUrl": "https://picsum.photos/1080/1920?random=5",
        "isRead": false
      },
    ];

    await Future.delayed(const Duration(seconds: 2));

    // 2️⃣ Pagination math (CORRECT)
    final totalCount = reelsList.length;
    final totalPages = (totalCount / limit).ceil();

    final startIndex = (page - 1) * limit;
    if (startIndex >= totalCount) {
      return ApiResult.success(
        data: ReelsResponse(
          items: [],
          meta: MetaDataModel(
            currentPage: page,
            totalPages: totalPages,
            perPage: limit,
            totalCount: totalCount,
            nextPage: null,
            previousPage: page > 1 ? page - 1 : null,
            lastPage: totalPages,
          ),
        ),
      );
    }

    final endIndex = (startIndex + limit).clamp(0, totalCount);
    final paginatedItems = reelsList.sublist(startIndex, endIndex);

    // 3️⃣ Build response (MATCHES REAL API)
    return ApiResult.success(
      data: ReelsResponse(
        items: paginatedItems
            .map((e) => ReelsModel.fromJson(e))
            .toList(),
        meta: MetaDataModel(
          currentPage: page,
          totalPages: totalPages,
          perPage: limit,
          totalCount: totalCount,
          nextPage: page < totalPages ? page + 1 : null,
          previousPage: page > 1 ? page - 1 : null,
          lastPage: totalPages,
        ),
      ),
    );
  }


  Future<ApiResult<ReelsResponse>> makeReelsAsViewed({required String reelId }) async {
    return safeApiCall(() => _apiService.makeReelsAsViewed( reelId));
  }



}





