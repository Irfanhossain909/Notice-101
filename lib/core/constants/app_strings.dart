import 'package:get/get.dart';

/// Translation keys and GetX [Translations] for English (`en_US`) and Bangla (`bn_BD`).
class AppStrings extends Translations {
  // Keys
  static const String appTitle = 'app_title';
  static const String notices = 'notices';
  static const String all = 'all';
  static const String unread = 'unread';
  static const String markAllRead = 'mark_all_read';
  static const String newBadge = 'new_badge';
  static const String noNoticesTitle = 'no_notices_title';
  static const String noNoticesSubtitle = 'no_notices_subtitle';
  static const String allCaughtUpTitle = 'all_caught_up_title';
  static const String allCaughtUpSubtitle = 'all_caught_up_subtitle';
  static const String loadErrorTitle = 'load_error_title';
  static const String loadErrorSubtitle = 'load_error_subtitle';
  static const String retry = 'retry';
  static const String undo = 'undo';
  static const String markReadFailed = 'mark_read_failed';
  static const String markAllReadFailed = 'mark_all_read_failed';
  static const String markedAllReadSuccess = 'marked_all_read_success';
  static const String markedAsRead = 'marked_as_read';
  static const String markedAsUnread = 'marked_as_unread';
  static const String refreshFailed = 'refresh_failed';
  static const String noInternet = 'no_internet';
  static const String requestTimeout = 'request_timeout';
  static const String serverError = 'server_error';
  static const String invalidResponse = 'invalid_response';
  static const String catAll = 'cat_all';
  static const String catClasses = 'cat_classes';
  static const String catExams = 'cat_exams';
  static const String catGeneral = 'cat_general';
  static const String catEvents = 'cat_events';
  static const String attachmentLabel = 'attachment_label';
  static const String attachmentOpened = 'attachment_opened';
  static const String debugSimulate5s = 'debug_simulate_5s';
  static const String debugFailLoad = 'debug_fail_load';
  static const String debugFailRead = 'debug_fail_read';
  static const String debugFailReadAll = 'debug_fail_read_all';
  static const String debugEmptyOnce = 'debug_empty_once';

  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          appTitle: 'Notice 101',
          notices: 'Notices',
          all: 'All',
          unread: 'Unread',
          markAllRead: 'Mark all read',
          newBadge: 'New',
          noNoticesTitle: 'No notices yet',
          noNoticesSubtitle: 'New notices from your institution will show up here.',
          allCaughtUpTitle: "You're all caught up",
          allCaughtUpSubtitle: 'All notices have been read.',
          loadErrorTitle: "Couldn't load notices",
          loadErrorSubtitle: 'Check your connection and try again.',
          retry: 'Retry',
          undo: 'Undo',
          markReadFailed: "Couldn't mark as read",
          markAllReadFailed: "Couldn't mark all as read",
          markedAllReadSuccess: 'All notices marked as read',
          markedAsRead: 'Marked as read',
          markedAsUnread: 'Marked as unread',
          refreshFailed: "Couldn't refresh notices",
          noInternet: 'No internet connection. Please check your network.',
          requestTimeout: 'Request timed out. Please try again.',
          serverError: 'Server is unavailable right now. Please try again.',
          invalidResponse: 'Unexpected server response. Please try again.',
          catAll: 'All Categories',
          catClasses: 'Classes',
          catExams: 'Exams',
          catGeneral: 'General',
          catEvents: 'Events',
          attachmentLabel: 'View attachment',
          attachmentOpened: 'Attachment link copied / ready',
          debugSimulate5s: 'Verify 5s loading skeleton',
          debugFailLoad: 'Fail next load once',
          debugFailRead: 'Fail next read once',
          debugFailReadAll: 'Fail next mark-all once',
          debugEmptyOnce: 'Show empty state once',
        },
        'bn_BD': {
          appTitle: 'নোটিশ ১০১',
          notices: 'নোটিশসমূহ',
          all: 'সব',
          unread: 'অপঠিত',
          markAllRead: 'সব পঠিত করুন',
          newBadge: 'নতুন',
          noNoticesTitle: 'এখনো কোনো নোটিশ নেই',
          noNoticesSubtitle: 'আপনার প্রতিষ্ঠানের নতুন নোটিশ এখানে দেখা যাবে।',
          allCaughtUpTitle: 'সব নোটিশ পড়া হয়েছে',
          allCaughtUpSubtitle: 'কোনো অপঠিত নোটিশ বাকি নেই।',
          loadErrorTitle: 'নোটিশ লোড করা যায়নি',
          loadErrorSubtitle: 'ইন্টারনেট সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।',
          retry: 'আবার চেষ্টা',
          undo: 'পূর্বাবস্থা',
          markReadFailed: 'পঠিত হিসেবে সংরক্ষণ করা যায়নি',
          markAllReadFailed: 'সব নোটিশ পঠিত করা যায়নি',
          markedAllReadSuccess: 'সব নোটিশ পঠিত হিসেবে চিহ্নিত হয়েছে',
          markedAsRead: 'পঠিত হিসেবে চিহ্নিত হয়েছে',
          markedAsUnread: 'অপঠিত হিসেবে চিহ্নিত হয়েছে',
          refreshFailed: 'নোটিশ রিফ্রেশ করা যায়নি',
          noInternet: 'ইন্টারনেট সংযোগ নেই। সংযোগ পরীক্ষা করুন।',
          requestTimeout: 'অনুরোধের সময় শেষ হয়েছে। আবার চেষ্টা করুন।',
          serverError: 'সার্ভার এই মুহূর্তে অনুপলব্ধ। আবার চেষ্টা করুন।',
          invalidResponse: 'সার্ভার থেকে অপ্রত্যাশিত তথ্য পাওয়া গেছে।',
          catAll: 'সব বিভাগ',
          catClasses: 'ক্লাস',
          catExams: 'পরীক্ষা',
          catGeneral: 'সাধারণ',
          catEvents: 'ইভেন্ট',
          attachmentLabel: 'সংযুক্তি দেখুন',
          attachmentOpened: 'সংযুক্তি লিংক প্রস্তুত',
          debugSimulate5s: '৫ সেকেন্ড লোডিং স্কেলেটন দেখুন',
          debugFailLoad: 'পরবর্তী লোড একবার ব্যর্থ করুন',
          debugFailRead: 'পরবর্তী পঠিত অনুরোধ একবার ব্যর্থ করুন',
          debugFailReadAll: 'পরবর্তী সব-পঠিত অনুরোধ একবার ব্যর্থ করুন',
          debugEmptyOnce: 'একবার খালি অবস্থা দেখান',
        },
      };
}
