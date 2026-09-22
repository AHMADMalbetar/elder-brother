import 'package:elder_brother/features/courses/data/models/course_summary_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('courseSummaryListFromJson', () {
    test('parses subject courses nested under data.courses', () {
      final courses = courseSummaryListFromJson({
        'success': true,
        'code': 'OPERATION_COMPLETED',
        'message': 'تمت العملية بنجاح.',
        'data': {
          'subject': {
            'id': 1,
            'academic_year_id': 1,
            'title': 'الرياضيات',
            'image_url': null,
            'image_signature': null,
            'image_expires_at': null,
            'courses_count': 1,
            'sort_order': 1,
          },
          'courses': [
            {
              'id': 1,
              'subject_id': 1,
              'slug': 'arabic-course-1-1',
              'title': 'المنهاج الكامل في الرياضيات - السنة الأولى',
              'short_description':
                  'شرح القواعد الرياضية والتدريب على حل المسائل. تتضمن الدورة شرحًا مبسطًا وأمثلة محلولة وتدريبات متدرجة.',
              'thumbnail_url':
                  'https://elder-brothers.mustafafares.com/storage/courses/1-1/images/thumbnail.jpg?expires=1785286521&signature=a21e274b7f8429b7957216019a5e84fc5310070d0ebb28ae5072cbf3b77ff902',
              'thumbnail_signature':
                  'a21e274b7f8429b7957216019a5e84fc5310070d0ebb28ae5072cbf3b77ff902',
              'thumbnail_expires_at': '2026-07-29T00:55:21+00:00',
              'is_featured': true,
              'is_subscribed': true,
              'subscription_status': 'active',
              'progress_percentage': 42,
              'watched_hours': 2.75,
              'videos_count': 4,
              'files_count': 2,
              'total_duration_seconds': 9600,
              'published_at': '2026-05-14T05:47:42+00:00',
            },
          ],
        },
        'meta': {
          'current_page': 1,
          'last_page': 1,
          'per_page': 15,
          'total': 1,
          'from': 1,
          'to': 1,
          'has_more': false,
        },
      });

      expect(courses, hasLength(1));

      final course = courses.single;
      expect(course.id, 1);
      expect(course.title, 'المنهاج الكامل في الرياضيات - السنة الأولى');
      expect(course.isSubscribed, isTrue);
      expect(course.subscriptionStatus, 'active');
      expect(course.progressPercentage, 42);
      expect(course.watchedHours, 2.75);
    });

    test('parses wrapped data list response', () {
      final courses = courseSummaryListFromJson({
        'data': [
          {'id': 7, 'title': 'Algebra', 'subscription_status': 'active'},
        ],
      });

      expect(courses, hasLength(1));
      expect(courses.single.id, 7);
      expect(courses.single.title, 'Algebra');
    });

    test('parses raw list response', () {
      final courses = courseSummaryListFromJson([
        {'id': 3, 'title': 'Geometry'},
      ]);

      expect(courses, hasLength(1));
      expect(courses.single.id, 3);
      expect(courses.single.title, 'Geometry');
    });

    test('parses watched hours from subscription wrapper strings', () {
      final courses = courseSummaryListFromJson({
        'data': [
          {
            'watched_hours': '3.5',
            'course': {'id': 9, 'title': 'Physics'},
          },
        ],
      });

      expect(courses.single.watchedHours, 3.5);
    });
  });
}
