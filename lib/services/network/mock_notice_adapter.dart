import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:notice_101/core/constants/api_constants.dart';
import 'package:notice_101/services/network/api_endpoints.dart';

/// Dio [HttpClientAdapter] simulating the four documented Notice 101 endpoints
/// with in-memory state, configurable delays, and single-use failure switches.
class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter({
    Duration? responseDelay,
  }) : responseDelay = responseDelay ?? ApiConstants.mockNormalDelay {
    _resetSeedNotices();
  }

  Duration responseDelay;

  // Single-use debug switches (auto-reset after triggering once)
  bool useFiveSecondDelayOnce = false;
  bool failNextLoad = false;
  bool failNextMarkRead = false;
  bool failNextMarkAllRead = false;
  bool returnEmptyOnce = false;

  final List<Map<String, dynamic>> _notices = [];

  void _resetSeedNotices() {
    _notices
      ..clear()
      ..addAll(_initialSeedNotices.map((e) => Map<String, dynamic>.from(e)));
  }

  /// Synchronizes in-memory mock read flags with persisted local storage on startup.
  void syncReadStates({
    required Set<String> readIds,
    required Set<String> unreadOverrideIds,
  }) {
    for (final notice in _notices) {
      final id = notice['id'] as String;
      if (unreadOverrideIds.contains(id)) {
        notice['is_read'] = false;
      } else if (readIds.contains(id)) {
        notice['is_read'] = true;
      }
    }
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final delay = useFiveSecondDelayOnce
        ? ApiConstants.mockVerificationDelay
        : responseDelay;
    if (useFiveSecondDelayOnce) {
      useFiveSecondDelayOnce = false;
    }

    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }

    if (cancelFuture != null) {
      // Respect cancellation if already completed
    }

    final path = options.path;
    final method = options.method.toUpperCase();

    // 1. GET /notices & GET /notices?filter=unread
    if (method == 'GET' && path == ApiEndpoints.notices) {
      if (failNextLoad) {
        failNextLoad = false;
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          message: 'Simulated network connection error',
        );
      }

      if (returnEmptyOnce) {
        returnEmptyOnce = false;
        return _jsonResponse(200, {
          'server_time': DateTime.now().toUtc().toIso8601String(),
          'notices': <Map<String, dynamic>>[],
        });
      }

      final filter = options.queryParameters['filter']?.toString();
      final items = filter == 'unread'
          ? _notices.where((n) => n['is_read'] != true).toList()
          : _notices.toList();

      return _jsonResponse(200, {
        'server_time': DateTime.now().toUtc().toIso8601String(),
        'notices': items,
      });
    }

    // 2. POST /notices/read-all
    if (method == 'POST' && path == ApiEndpoints.markAllNoticesRead) {
      if (failNextMarkAllRead) {
        failNextMarkAllRead = false;
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: options,
            statusCode: 500,
            data: {'message': 'Simulated mark-all failure'},
          ),
        );
      }

      var updated = 0;
      for (final notice in _notices) {
        if (notice['is_read'] != true) {
          notice['is_read'] = true;
          updated++;
        }
      }
      return _jsonResponse(200, {'updated': updated});
    }

    // 3. POST /notices/{id}/read
    final readMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
    if (method == 'POST' && readMatch != null) {
      if (failNextMarkRead) {
        failNextMarkRead = false;
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: options,
            statusCode: 503,
            data: {'message': 'Simulated mark-read failure'},
          ),
        );
      }

      final id = readMatch.group(1)!;
      final index = _notices.indexWhere((n) => n['id'] == id);
      if (index == -1) {
        return _jsonResponse(404, {'message': 'Notice not found'});
      }

      _notices[index]['is_read'] = true;
      return _jsonResponse(200, {
        'id': id,
        'is_read': true,
      });
    }

    return _jsonResponse(404, {'message': 'Endpoint not found: $method $path'});
  }

  ResponseBody _jsonResponse(int statusCode, Map<String, dynamic> body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}

  /// 12 bilingual mock notices (5 core + 7 clearly documented sample records).
  static const List<Map<String, dynamic>> _initialSeedNotices = [
    {
      'id': 'n_001',
      'category': 'exams',
      'title_en': 'Exam routine published',
      'title_bn': 'পরীক্ষার রুটিন প্রকাশিত হয়েছে',
      'body_en':
          'The Mid-Term examination routine for Fall 2026 has been published. Please check your seat plan and reporting time carefully.',
      'body_bn':
          'ফল ২০২৬ মিড-টার্ম পরীক্ষার রুটিন প্রকাশিত হয়েছে। অনুগ্রহ করে আপনার আসন বিন্যাস ও উপস্থিতির সময় ভালোভাবে দেখে নিন।',
      'published_at': '09:45:00',
      'is_read': false,
      'attachment_url': 'https://notice101.edu/docs/fall-2026-exam-routine.pdf',
    },
    {
      'id': 'n_002',
      'category': 'classes',
      'title_en': 'New live class added',
      'title_bn': 'নতুন লাইভ ক্লাস যুক্ত হয়েছে',
      'body_en':
          "Tomorrow's Math live class moves from 4:00 PM to 5:00 PM. Join link will be active 10 minutes before the session.",
      'body_bn':
          'আগামীকালের গণিত লাইভ ক্লাস বিকাল ৪টার পরিবর্তে ৫টায় অনুষ্ঠিত হবে। ক্লাস শুরুর ১০ মিনিট আগে জয়েন লিংক সক্রিয় হবে।',
      'published_at': '08:30:00',
      'is_read': false,
      'attachment_url': 'https://notice101.edu/live/math-101',
    },
    {
      'id': 'n_003',
      'category': 'general',
      'title_en': 'Holiday notice',
      'title_bn': 'ছুটির নোটিশ',
      'body_en':
          'Campus and online academic classes will remain closed this Thursday on account of an institutional holiday.',
      'body_bn':
          'প্রতিষ্ঠানের ছুটির কারণে আগামী বৃহস্পতিবার ক্যাম্পাস ও অনলাইন ক্লাস বন্ধ থাকবে।',
      'published_at': '16:15:00',
      'is_read': true,
    },
    {
      'id': 'n_004',
      'category': 'general',
      'title_en': 'Fee reminder',
      'title_bn': 'টিউশন ফি সংক্রান্ত অনুস্মারক',
      'body_en':
          'Students are kindly reminded to clear their semester tuition installment before the 15th of this month to avoid late fees.',
      'body_bn':
          'বিলম্ব ফি এড়াতে চলতি মাসের ১৫ তারিখের মধ্যে সেমিস্টার টিউশন ফি পরিশোধ করার জন্য অনুরোধ করা হচ্ছে।',
      'published_at': '14:00:00',
      'is_read': true,
    },
    {
      'id': 'n_005',
      'category': 'classes',
      'title_en': 'Physics lab group update',
      'title_bn': 'পদার্থবিজ্ঞান ল্যাব গ্রুপ হালনাগাদ',
      'body_en':
          'Section B students will attend Lab Room 304 instead of 202 for this week’s optics experiment.',
      'body_bn':
          'সেকশন বি-এর শিক্ষার্থীরা এই সপ্তাহের অপটিক্স পরীক্ষার জন্য ২০২ নং কক্ষের পরিবর্তে ৩০৪ নং ল্যাবে উপস্থিত থাকবে।',
      'published_at': '11:20:00',
      'is_read': false,
    },
    // Fictional sample records n_006 to n_012 completing the 12-item dataset
    {
      'id': 'n_006',
      'category': 'events',
      'title_en': 'Annual Science Fair registration',
      'title_bn': 'বার্ষিক বিজ্ঞান মেলা নিবন্ধন',
      'body_en':
          'Project team registrations for the Annual Science Fair 2026 are now open until Friday 6:00 PM.',
      'body_bn':
          'বার্ষিক বিজ্ঞান মেলা ২০২৬-এর জন্য প্রজেক্ট টিম নিবন্ধন শুক্রবার সন্ধ্যা ৬টা পর্যন্ত খোলা থাকবে।',
      'published_at': '10:05:00',
      'is_read': false,
    },
    {
      'id': 'n_007',
      'category': 'exams',
      'title_en': 'Assignment submission deadline extended',
      'title_bn': 'অ্যাসাইনমেন্ট জমার সময়সীমা বৃদ্ধি',
      'body_en':
          'The Data Structures assignment submission portal will remain open until Sunday 11:59 PM.',
      'body_bn':
          'ডেটা স্ট্রাকচার অ্যাসাইনমেন্ট জমার পোর্টাল রবিবার রাত ১১:৫৯ পর্যন্ত খোলা থাকবে।',
      'published_at': '17:40:00',
      'is_read': true,
    },
    {
      'id': 'n_008',
      'category': 'general',
      'title_en': 'Library extended hours',
      'title_bn': 'লাইব্রেরির বর্ধিত সময়সূচি',
      'body_en':
          'During the exam preparation weeks, the central library will remain open until 9:00 PM on weekdays.',
      'body_bn':
          'পরীক্ষার প্রস্তুতি সপ্তাহগুলোতে কেন্দ্রীয় লাইব্রেরি কর্মদিবসে রাত ৯টা পর্যন্ত খোলা থাকবে।',
      'published_at': '13:10:00',
      'is_read': true,
    },
    {
      'id': 'n_009',
      'category': 'classes',
      'title_en': 'Guest lecture on Mobile Architecture',
      'title_bn': 'মোবাইল আর্কিটেকচার বিষয়ক অতিথি বক্তৃতা',
      'body_en':
          'Join the special seminar on clean Flutter architecture this Saturday at 11:00 AM in Auditorium A.',
      'body_bn':
          'আগামী শনিবার সকাল ১১টায় অডিটোরিয়াম এ-তে ক্লিন ফ্লাটার আর্কিটেকচার বিষয়ক বিশেষ সেমিনারে অংশগ্রহণ করুন।',
      'published_at': '12:00:00',
      'is_read': false,
    },
    {
      'id': 'n_010',
      'category': 'events',
      'title_en': 'Campus Coding Bootcamp',
      'title_bn': 'ক্যাম্পাস কোডিং বুটক্যাম্প',
      'body_en':
          'Beginner-friendly problem-solving workshop starts next Monday. Bring your laptop and student ID.',
      'body_bn':
          'নতুনদের জন্য প্রবলেম-সলভিং ওয়ার্কশপ আগামী সোমবার শুরু হবে। আপনার ল্যাপটপ ও স্টুডেন্ট আইডি সাথে আনুন।',
      'published_at': '15:25:00',
      'is_read': true,
    },
    {
      'id': 'n_011',
      'category': 'exams',
      'title_en': 'Practical viva schedule',
      'title_bn': 'ব্যবহারিক ভাইভা সময়সূচি',
      'body_en':
          'Roll numbers 101–150 are scheduled for Morning Session (9:30 AM) and 151–200 for Afternoon Session (2:00 PM).',
      'body_bn':
          'রোল ১০১–১৫০ সকাল ৯:৩০ সেশনে এবং ১৫১–২০০ দুপুর ২:০০ সেশনে ব্যবহারিক ভাইভায় অংশগ্রহণ করবে।',
      'published_at': '09:00:00',
      'is_read': true,
    },
    {
      'id': 'n_012',
      'category': 'general',
      'title_en': 'Student ID card renewal',
      'title_bn': 'স্টুডেন্ট আইডি কার্ড নবায়ন',
      'body_en':
          'Students whose ID cards are expiring this month may collect renewed cards from the Student Affairs desk.',
      'body_bn':
          'যাদের স্টুডেন্ট আইডি কার্ডের মেয়াদ এই মাসে শেষ হচ্ছে, তারা স্টুডেন্ট অ্যাফেয়ার্স ডেস্ক থেকে নবায়নকৃত কার্ড সংগ্রহ করতে পারবেন।',
      'published_at': '10:50:00',
      'is_read': true,
    },
  ];
}
