import 'package:flutter/material.dart';

class MockAcademicYear {
  const MockAcademicYear({
    required this.id,
    required this.titleKey,
    required this.subtitleKey,
    required this.icon,
  });

  final String id;
  final String titleKey;
  final String subtitleKey;
  final IconData icon;
}

class MockFeaturedCourse {
  const MockFeaturedCourse({
    required this.id,
    required this.titleKey,
    required this.categoryKey,
    required this.imageAsset,
    this.isNew = true,
  });

  final String id;
  final String titleKey;
  final String categoryKey;
  final String imageAsset;
  final bool isNew;
}

class MockSubject {
  const MockSubject({
    required this.id,
    required this.titleKey,
    required this.coursesCount,
    required this.imageAsset,
  });

  final String id;
  final String titleKey;
  final int coursesCount;
  final String imageAsset;
}

abstract final class MockHome {
  static const String greetingFirstName = 'أحمد';

  static const List<MockAcademicYear> years = [
    MockAcademicYear(
      id: 'year_1',
      titleKey: 'home.year_1',
      subtitleKey: 'home.year_1_subtitle',
      icon: Icons.school_outlined,
    ),
    MockAcademicYear(
      id: 'year_2',
      titleKey: 'home.year_2',
      subtitleKey: 'home.year_2_subtitle',
      icon: Icons.menu_book_outlined,
    ),
    MockAcademicYear(
      id: 'year_3',
      titleKey: 'home.year_3',
      subtitleKey: 'home.year_3_subtitle',
      icon: Icons.history_edu_outlined,
    ),
    MockAcademicYear(
      id: 'year_4',
      titleKey: 'home.year_4',
      subtitleKey: 'home.year_4_subtitle',
      icon: Icons.workspace_premium_outlined,
    ),
  ];

  static const List<MockFeaturedCourse> featuredCourses = [
    MockFeaturedCourse(
      id: 'featured_1',
      titleKey: 'home.featured_1_title',
      categoryKey: 'home.featured_1_category',
      imageAsset: 'assets/stitch/home/featured_ai.jpg',
    ),
    MockFeaturedCourse(
      id: 'featured_2',
      titleKey: 'home.featured_2_title',
      categoryKey: 'home.featured_2_category',
      imageAsset: 'assets/stitch/home/featured_react.jpg',
    ),
    MockFeaturedCourse(
      id: 'featured_3',
      titleKey: 'home.featured_3_title',
      categoryKey: 'home.featured_3_category',
      imageAsset: 'assets/stitch/home/featured_security.jpg',
    ),
  ];

  static const List<MockSubject> subjects = [
    MockSubject(
      id: 'chem',
      titleKey: 'home.subject_chemistry',
      coursesCount: 8,
      imageAsset: 'assets/stitch/home/subject_chemistry.jpg',
    ),
    MockSubject(
      id: 'phys',
      titleKey: 'home.subject_physics',
      coursesCount: 12,
      imageAsset: 'assets/stitch/home/subject_physics.jpg',
    ),
    MockSubject(
      id: 'math',
      titleKey: 'home.subject_math',
      coursesCount: 15,
      imageAsset: 'assets/stitch/home/subject_math.jpg',
    ),
    MockSubject(
      id: 'bio',
      titleKey: 'home.subject_biology',
      coursesCount: 6,
      imageAsset: 'assets/stitch/home/subject_biology.jpg',
    ),
    MockSubject(
      id: 'ar',
      titleKey: 'home.subject_arabic',
      coursesCount: 10,
      imageAsset: 'assets/stitch/home/subject_arabic.jpg',
    ),
    MockSubject(
      id: 'en',
      titleKey: 'home.subject_english',
      coursesCount: 7,
      imageAsset: 'assets/stitch/home/subject_english.jpg',
    ),
  ];

  static List<MockSubject> subjectsForYear(String yearId) {
    // Same catalog for all years until API is wired.
    assert(yearId.isNotEmpty);
    return subjects;
  }
}
