# Elder Brother — Course Application UI/UX Design Brief

> **Project:** Course Video & File Learning Application (Mobile App Only — No Web Dashboard)  
> **Client:** Elder Brother  
> **Developer:** Ahmed Mohammed Al-Bitar  
> **Brand Colors:** `#DDB867` (Gold), `#4D3922` (Brown), `#0D0C0D` (Dark/Black)  
> **Typography Scale:** Flutter TextTheme with `.sp` responsive sizing  
> **Design Tool:** Figma / Sketch (to be created by UI/UX Designer)  
> **Date:** 2026-07-19

---

## 1. Project Overview

Elder Brother is a **premium educational course application** designed for mobile platforms (iOS & Android). The app enables users to browse academic years, subjects, and courses; subscribe via QR code scanning; watch course videos online or download them for offline viewing; and download protected course files. The design must reflect a **luxurious, trustworthy, and professional educational experience** aligned with the golden brand identity.

> ⚠️ **CRITICAL SCOPE NOTE:** This design brief covers **ONLY the MOBILE APPLICATION** for end-users. The **Web Admin Dashboard** is a separate deliverable and is **NOT** included in this design scope.

---

## 2. Brand Identity

### 2.1 Logo
- The logo features a **golden brain with wings** above a caduceus-like staff, enclosed in a rounded square with a gold border on a dark background.
- The text "ELDER BROTHER" appears in elegant gold serif typography within a framed plaque below the icon.
- **Usage:** App icon, splash screen, login/register screens, and as a watermark/brand element throughout the app.

### 2.2 Color Palette

| Token Name | Hex Code | Usage |
|------------|----------|-------|
| **Primary Gold** | `#DDB867` | Primary buttons, active states, highlights, accents, progress indicators, QR code elements, premium badges |
| **Secondary Brown** | `#4D3922` | Secondary buttons, card backgrounds, navigation elements, headers, borders |
| **Dark/Black** | `#0D0C0D` | Primary background, dark mode base, text on light surfaces, deep shadows |
| **Surface Light** | `#1A1A1A` | Card backgrounds on dark theme, elevated surfaces |
| **Text Primary** | `#FFFFFF` | Primary text on dark backgrounds |
| **Text Secondary** | `#B3B3B3` | Secondary text, placeholders, disabled states |
| **Success** | `#4CAF50` | Success states, active subscriptions, completed courses |
| **Error** | `#F44336` | Error states, invalid inputs, expired subscriptions |
| **Warning** | `#FF9800` | Warnings, pending states |

### 2.3 Typography System

All text sizes use **responsive scaling** (`.sp` units). The designer must ensure all text elements map to this scale:

| Token | Size | Weight | Height | Usage |
|-------|------|--------|--------|-------|
| `displayLarge` | 40sp | w400 | 1.12 | Splash screen title, major headlines |
| `displayMedium` | 35sp | w400 | 1.15 | Onboarding headers |
| `displaySmall` | 30sp | w400 | 1.20 | Section hero titles |
| `headlineLarge` | 25sp | w400 | 1.25 | Screen titles, course names |
| `headlineMedium` | 23sp | w400 | 1.28 | Subject names, category headers |
| `headlineSmall` | 21sp | w200 | 1.30 | Subtitles, descriptions |
| `titleLarge` | 22sp | w700 | 1.27 | Card titles, prominent labels |
| `titleMedium` | 20sp | w700 | 1.50 | Button text, active tabs |
| `titleSmall` | 18sp | w500 | 1.40 | List item titles, form labels |
| `bodyLarge` | 17sp | w500 | 1.40 | Primary body text, descriptions |
| `bodyMedium` | 16sp | w400 | 1.30 | Standard body text |
| `bodySmall` | 15sp | w400 | 1.45 | Secondary body text, metadata |
| `labelLarge` | 14sp | w300 | 1.50 | Captions, timestamps, small labels |
| `labelMedium` | 12sp | w300 | 1.40 | Badges, tags, micro-copy |
| `labelSmall` | 10sp | w300 | 1.30 | Fine print, legal text, watermarks |

> **Font Family Recommendation:** Use a clean, modern Arabic-compatible font such as **Cairo**, **Tajawal**, or **Noto Sans Arabic** for body text. Use an elegant serif or display font for the "Elder Brother" brand text.

---

## 3. Design Philosophy & Principles

1. **Premium Luxury:** Every screen should feel high-end. Use generous spacing, subtle gradients, and gold accents against dark backgrounds.
2. **Content-First:** The educational content (videos, files, courses) is the hero. UI chrome should be minimal and unobtrusive.
3. **Hierarchy Clarity:** The academic structure (Year → Subject → Course → Content) must be visually clear and intuitive.
4. **Trust & Security:** Since content is protected and encrypted, the design should convey security and exclusivity.
5. **Accessibility:** Ensure sufficient contrast ratios (especially gold on dark), touch targets minimum 48dp, and readable text sizes.
6. **Dialog-First Editing:** ⚠️ **CRITICAL RULE:** Any action involving **adding, editing, or modifying data** (user profile, settings, preferences, notes, etc.) **MUST** be implemented as a **Dialog/Bottom Sheet**, NOT a full-screen page. Full-screen transitions are reserved for primary navigation flows only.

---

## 4. Information Architecture

### 4.1 App Structure (Mobile Only)

```
├── Splash Screen
├── Onboarding (Optional — 3 slides max)
├── Authentication Flow
│   ├── Login Screen
│   ├── Register Screen
│   ├── OTP Verification Screen
│   └── Forgot Password / Reset Password
├── Main App (Bottom Navigation — 4 Tabs)
│   ├── Tab 1: Home / Browse
│   │   ├── Academic Years List
│   │   ├── Subjects List (per Year)
│   │   ├── Courses List (per Subject)
│   │   └── Course Detail
│   ├── Tab 2: My Courses (Subscribed)
│   │   └── Course Content (Videos + Files)
│   ├── Tab 3: QR Scanner
│   └── Tab 4: Profile
│       ├── Profile Info (View)
│       ├── Edit Profile → Dialog
│       ├── My Subscriptions
│       ├── Settings → Dialog
│       ├── Help & Support → Dialog
│       └── Logout → Confirmation Dialog
├── Video Player (Full Screen)
├── File Viewer (In-App or External)
└── Dialogs / Bottom Sheets
    ├── OTP Verification
    ├── Edit Profile
    ├── Change Password
    ├── Subscription Details
    ├── Download Progress
    ├── QR Code Result
    ├── Filter / Sort
    ├── Confirm Actions
    └── Notifications
```

### 4.2 Navigation Pattern
- **Bottom Navigation Bar:** 4 tabs with icons and labels.
- **Top App Bar:** Contextual — shows back button, title, and action icons.
- **Floating Action Button (FAB):** QR Scanner button (prominent, gold) on Home tab.
- **Dialogs & Bottom Sheets:** For all edit/add/modify operations as per critical rule.

---

## 5. Screen-by-Screen Design Specifications

### 5.1 Splash Screen
- **Background:** Solid `#0D0C0D` or subtle dark gradient.
- **Center:** Elder Brother logo (large, 150×150dp) with subtle glow/pulse animation.
- **Below Logo:** "ELDER BROTHER" text in `displaySmall` (30sp), gold color `#DDB867`.
- **Bottom:** Small loading indicator (circular, gold) or progress bar.
- **Duration:** 2-3 seconds.

### 5.2 Onboarding Screens (Optional — Max 3)
- **Purpose:** Introduce app features (Browse, Subscribe via QR, Download, Watch Offline).
- **Layout:** Full-screen illustrations with text overlays.
- **Typography:** `displayMedium` for titles, `bodyLarge` for descriptions.
- **Navigation:** Dot indicators + "Skip" and "Next" buttons.
- **Final Slide:** "Get Started" primary button (gold).

### 5.3 Authentication Flow

#### 5.3.1 Login Screen
- **Background:** Dark `#0D0C0D` with subtle gold gradient at top (20% opacity).
- **Logo:** Centered at top (80×80dp).
- **Title:** "Welcome Back" — `headlineLarge`, white.
- **Subtitle:** "Sign in to continue learning" — `bodyMedium`, gray.
- **Form Fields:**
  - Email: Outlined text field with gold focus border, prefix icon (email).
  - Password: Same with visibility toggle icon.
- **Primary Button:** "Sign In" — Full width, gold background `#DDB867`, dark text, `titleMedium`.
- **Secondary Actions:**
  - "Forgot Password?" — Text button, gold color.
  - "Don't have an account? Register" — Text with gold link.
- **Social Login (Optional):** Google/Apple icons in a row.

#### 5.3.2 Register Screen
- **Layout:** Similar to Login.
- **Fields:** Full Name, Email, Password, Confirm Password.
- **Validation:** Inline error messages in red.
- **Terms Checkbox:** Small text with link to terms.
- **Button:** "Create Account" — Gold primary.

#### 5.3.3 OTP Verification Screen
- **Layout:** Centered, minimal.
- **Title:** "Verify Your Email" — `headlineLarge`.
- **Subtitle:** "Enter the 6-digit code sent to your email" — `bodyMedium`.
- **Input:** 6 separate boxes for digits, auto-focus flow, gold border on active.
- **Timer:** "Resend code in 00:59" — `labelLarge`, gold.
- **Button:** "Verify" — Gold, disabled until 6 digits entered.

#### 5.3.4 Forgot Password Screen
- **Fields:** Email input.
- **Button:** "Send Reset Link".
- **Success State:** Checkmark icon + "Check your email" message.

### 5.4 Home / Browse Tab (Tab 1)

#### 5.4.1 Academic Years List (Home Root)
- **App Bar:** 
  - Title: "Browse Courses" — `titleLarge`.
  - Actions: Search icon, Notification icon (with badge).
- **Body:**
  - Greeting: "Welcome back, [Name]" — `headlineSmall`.
  - **Years Grid:** 2-column grid of cards.
    - **Card Design:**
      - Background: Gradient from `#4D3922` to `#0D0C0D` or image with dark overlay.
      - Border: 1px gold `#DDB867` at 30% opacity.
      - Border Radius: 16dp.
      - Content: Year name (e.g., "First Year") — `titleMedium`, white, centered.
      - Subtitle: "12 Subjects" — `labelLarge`, gray.
      - Elevation: 4dp with gold-tinted shadow.
  - **FAB:** QR Scanner button (circular, 56dp, gold `#DDB867`, QR icon in dark).

#### 5.4.2 Subjects List (per Year)
- **App Bar:** Back button + Year name title.
- **List View:** Vertical list of subject cards.
  - **Card Design:**
    - Horizontal layout: Thumbnail (80×80dp, rounded 12dp) + text column.
    - Thumbnail: Subject image or gradient placeholder with subject initial.
    - Title: Subject name — `titleSmall`, white.
    - Subtitle: "8 Courses" — `bodySmall`, gray.
    - Arrow: Right chevron, gold.
    - Divider: Subtle line between items (`#4D3922` at 30%).

#### 5.4.3 Courses List (per Subject)
- **App Bar:** Back button + Subject name.
- **List View:** Course cards (larger than subject cards).
  - **Card Design:**
    - Full-width card, 120dp height.
    - Left: Course thumbnail (100×100dp, 12dp radius).
    - Right: Course info.
      - Title: Course name — `titleSmall`, white.
      - Description: 2 lines max — `bodySmall`, gray.
      - Price/Status: "Free" or "Subscribed" badge — `labelMedium`.
      - Duration: "12 Videos • 5 Files" — `labelLarge`, gray.
    - Border: 1px gold if subscribed or featured.

#### 5.4.4 Course Detail Screen
- **Hero Section:**
  - Course thumbnail (full width, 200dp height, gradient overlay).
  - Play button overlay (circular, 64dp, gold, centered) if preview available.
  - Course title: `headlineLarge`, white, bottom-left with padding.
  - Back button: Top-left, circular dark background.
  - Share/Favorite icons: Top-right.
- **Content Section:**
  - Description: `bodyMedium`, gray, expandable text.
  - Stats row: "12 Videos • 5 Files • 45 Hours" — `bodySmall`, gold.
  - **Subscribe Section (if not subscribed):**
    - Price display: Large gold text `headlineMedium`.
    - "Subscribe via QR Code" button: Full width, gold, with QR icon.
    - Instructions: "Scan the QR code provided by your instructor" — `bodySmall`.
  - **Content Tabs (if subscribed):**
    - Tab Bar: "Videos" | "Files" — gold indicator, white text.
    - **Videos Tab:**
      - List of video items:
        - Thumbnail (80×60dp) + play icon overlay.
        - Title: Video name — `bodySmall`.
        - Duration: "15:30" — `labelMedium`, bottom-right on thumbnail.
        - Download icon: Right side, gold if downloadable.
        - Progress bar: If partially downloaded.
    - **Files Tab:**
      - List of file items:
        - File icon (PDF/DOC/Generic) — gold.
        - File name — `bodySmall`.
        - File size — `labelLarge`, gray.
        - Download icon — right side.

### 5.5 My Courses Tab (Tab 2)
- **App Bar:** Title "My Courses" — `titleLarge`.
- **Body:**
  - **Empty State:** Illustration + "No courses yet" + "Browse Courses" button.
  - **List View:** Vertical list of subscribed course cards.
    - **Card Design:**
      - Thumbnail (100×100dp, 12dp radius).
      - Course name — `titleSmall`.
      - Progress bar: "60% Complete" — gold progress on dark track.
      - Last accessed: "2 days ago" — `labelLarge`.
      - Continue button: "Continue Learning" — small gold outlined button.
- **Tap Action:** Opens Course Detail with full content access.

### 5.6 QR Scanner Tab (Tab 3)
- **Camera View:** Full-screen camera with QR scanning overlay.
- **Overlay Design:**
  - Corner brackets (gold, animated) forming a scan area (250×250dp).
  - "Align QR code within the frame" — `bodyMedium`, white, bottom.
  - Flash toggle icon: Top-right.
  - Gallery icon: Bottom-left (to pick QR from photos).
- **Success State:**
  - Bottom sheet slides up:
    - Course thumbnail + name.
    - "Subscribe to [Course Name]?" — `titleMedium`.
    - "Confirm" button (gold) + "Cancel" text button.
- **Error State:**
  - Toast/Dialog: "Invalid QR Code" — red accent.

### 5.7 Profile Tab (Tab 4)

#### 5.7.1 Profile Main Screen
- **Header:**
  - Background: Gradient from `#4D3922` to `#0D0C0D`.
  - Avatar: Circular, 80dp, gold border 2dp, placeholder with initials.
  - User name: `titleLarge`, white.
  - Email: `bodySmall`, gray.
- **Stats Row (3 columns):**
  - "Courses" — count — `titleMedium`, gold.
  - "Hours" — count — same.
  - "Certificates" — count — same.
- **Menu List:**
  - "My Subscriptions" — list icon, right chevron.
  - "Edit Profile" — person icon → **Opens Dialog**.
  - "Change Password" — lock icon → **Opens Dialog**.
  - "Settings" — gear icon → **Opens Dialog**.
  - "Help & Support" — help icon → **Opens Dialog**.
  - "Privacy Policy" — shield icon.
  - "Terms of Service" — document icon.
  - "Logout" — exit icon, red text → Confirmation Dialog.

#### 5.7.2 Edit Profile Dialog (Bottom Sheet)
- **Type:** Modal Bottom Sheet (not full screen).
- **Height:** 70% of screen.
- **Handle:** Drag handle at top (gold, 40dp wide).
- **Title:** "Edit Profile" — `titleMedium`, centered.
- **Fields:**
  - Avatar: Circular with edit icon overlay.
  - Full Name: Text field.
  - Email: Text field (disabled if verified).
  - Phone: Text field.
- **Actions:**
  - "Save Changes" — Gold primary button.
  - "Cancel" — Text button.

#### 5.7.3 Change Password Dialog
- **Type:** Alert Dialog / Bottom Sheet.
- **Fields:** Current Password, New Password, Confirm New Password.
- **Button:** "Update Password" — Gold.

#### 5.7.4 Settings Dialog
- **Type:** Bottom Sheet.
- **Options:**
  - Dark Mode toggle (if supported).
  - Download Quality selector (Auto / HD / SD).
  - Notifications toggle.
  - Language selector (Arabic / English).
  - Clear Cache button with size display.

#### 5.7.5 My Subscriptions Screen
- **Note:** This is a **view screen**, so it can be full-page.
- **List:** Subscribed courses with:
  - Course thumbnail + name.
  - Subscription date.
  - Expiry date (if applicable).
  - Status badge: "Active" (green) / "Expired" (red).

### 5.8 Video Player Screen
- **Orientation:** Supports both portrait and landscape.
- **Controls:**
  - Play/Pause: Center, large circular button.
  - Progress bar: Gold scrubber, dark track.
  - Time: Current / Total — `labelLarge`.
  - Fullscreen toggle: Corner icon.
  - Download button: If video is downloadable.
  - Back button: Top-left.
  - Title: Top-center, `bodySmall`, fades after 3 seconds.
- **Gestures:**
  - Double-tap left/right: Skip backward/forward 10 seconds.
  - Vertical left: Brightness.
  - Vertical right: Volume.
  - Horizontal: Seek.

### 5.9 File Viewer
- **In-App PDF Viewer:** Dark theme, gold scrollbar.
- **Downloaded Files:** Open with system default apps (protected/encrypted).

---

## 6. Component Design System

### 6.1 Buttons

| Type | Background | Text Color | Border | Border Radius | Height | Usage |
|------|------------|------------|--------|---------------|--------|-------|
| **Primary** | `#DDB867` | `#0D0C0D` | None | 12dp | 48dp | Main CTAs: Subscribe, Sign In, Save |
| **Secondary** | `#4D3922` | `#FFFFFF` | None | 12dp | 48dp | Secondary actions: Cancel, Back |
| **Outlined** | Transparent | `#DDB867` | 1dp gold | 12dp | 48dp | Tertiary actions: Continue, View |
| **Text Button** | Transparent | `#DDB867` | None | — | — | Inline links: Forgot Password, Terms |
| **Icon Button** | `#1A1A1A` | `#DDB867` | None | 50% | 48dp | Actions: Download, Share, Favorite |
| **FAB** | `#DDB867` | `#0D0C0D` | None | 50% | 56dp | QR Scanner |

### 6.2 Text Fields
- **Background:** `#1A1A1A`.
- **Border:** 1dp `#4D3922`, 2dp gold when focused.
- **Border Radius:** 12dp.
- **Text Color:** White.
- **Label:** `bodySmall`, gray, floating.
- **Error State:** Border red, error text below.
- **Icons:** Prefix (gray), Suffix (gold for actions like visibility toggle).

### 6.3 Cards
- **Background:** Gradient or `#1A1A1A`.
- **Border:** 1dp gold at 20-40% opacity (subtle).
- **Border Radius:** 16dp (large cards), 12dp (small cards).
- **Elevation:** 4dp with gold-tinted shadow.
- **Padding:** 16dp internal.

### 6.4 Dialogs & Bottom Sheets
> ⚠️ **CRITICAL: All add/edit/modify operations MUST use Dialogs or Bottom Sheets.**

**Alert Dialog:**
- Background: `#1A1A1A`.
- Border Radius: 20dp.
- Title: `titleMedium`, white.
- Content: `bodyMedium`, gray.
- Actions: Row of buttons (Primary + Text).

**Modal Bottom Sheet:**
- Background: `#0D0C0D`.
- Border Radius: 24dp top corners only.
- Drag Handle: 4dp height, 40dp width, gold, centered top.
- Padding: 24dp horizontal, 16dp vertical.
- Max Height: 85% of screen.

### 6.5 Lists & Dividers
- **List Item Height:** 72dp minimum.
- **Divider:** 1dp, `#4D3922` at 20% opacity.
- **Ripple Effect:** Gold at 10% opacity on tap.

### 6.6 Badges & Chips
- **Subscribed Badge:** Green `#4CAF50` background, white text, `labelMedium`.
- **Premium Badge:** Gold `#DDB867` background, dark text.
- **New Badge:** Red accent, rounded pill shape.
- **Category Chip:** Outlined gold, rounded 20dp, `labelMedium`.

### 6.7 Progress Indicators
- **Circular:** Gold track on dark background.
- **Linear:** Gold fill, `#4D3922` track, 4dp height, rounded ends.
- **Skeleton Loading:** Shimmer effect with gold gradient animation on dark gray base.

### 6.8 Empty States
- **Illustration:** Custom dark-themed illustration (200×200dp).
- **Title:** `titleMedium`, white, "Nothing Here Yet".
- **Description:** `bodyMedium`, gray, helpful message.
- **Action Button:** Primary gold button to navigate to relevant action.

### 6.9 Error States
- **Icon:** Warning icon, red, 48dp.
- **Title:** `titleMedium`, white.
- **Message:** `bodyMedium`, gray.
- **Retry Button:** Primary gold.

---

## 7. Interaction Design & Animations

### 7.1 Transitions
- **Screen to Screen:** Shared element transitions for thumbnails. Fade + slide up for standard navigation.
- **Bottom Sheet:** Slide up from bottom with backdrop fade (black at 60% opacity).
- **Dialog:** Scale up from center with backdrop fade.

### 7.2 Micro-interactions
- **Button Press:** Scale to 0.96, gold ripple.
- **Card Tap:** Elevation increase, subtle gold glow.
- **Pull to Refresh:** Gold circular indicator.
- **Download Progress:** Animated linear progress with percentage text.
- **QR Scan Success:** Gold confetti or checkmark animation.

### 7.3 Loading States
- **Initial Load:** Skeleton screens matching content layout.
- **Pagination Load:** Bottom spinner (gold).
- **Action Load:** Button shows circular progress instead of text.

---

## 8. Assets & Icons

### 8.1 Required Icons (Material Design + Custom)
- Navigation: Home, BookOpen, QrCode, Person.
- Actions: Search, Notifications, Share, Favorite, Download, Play, Pause, Fullscreen, Settings, Edit, Delete, Add, Close, ArrowBack, ArrowForward, ChevronRight, Visibility, VisibilityOff, FlashOn, FlashOff, Image (gallery).
- Status: CheckCircle, Error, Warning, Info, Lock, Unlock.
- File Types: PictureAsPdf, Description, VideoFile, AudioFile.

### 8.2 Custom Illustrations
- Empty state illustrations (dark theme).
- Onboarding illustrations (3 slides).
- Error state illustrations (no internet, server error).
- Success state illustrations (subscription confirmed, download complete).

### 8.3 Logo Assets
- App Icon: 1024×1024px PNG with transparency.
- Splash Logo: 512×512px.
- Brand Watermark: Small, for video player overlay.

---

## 9. Responsive Considerations

- **Typography:** All sizes use `.sp` (scalable pixels) — ensure designs account for system font scaling.
- **Layout:** Use flexible grids (2-column for years, 1-column for lists).
- **Tablet:** Consider 3-column grid for years, side-by-side layout for course detail.
- **Safe Areas:** Respect notch, status bar, and home indicator areas.

---

## 10. Accessibility Requirements

- **Contrast Ratio:** Minimum 4.5:1 for normal text, 3:1 for large text.
- **Touch Targets:** Minimum 48×48dp.
- **Screen Reader:** All icons must have content descriptions.
- **Focus Indicators:** Visible gold outline for keyboard navigation.
- **Color Independence:** Never rely on color alone to convey information (use icons + text).

---

## 11. Deliverables Checklist

The UI/UX designer must deliver:

- [ ] **Design System File:** Colors, typography, components (buttons, cards, inputs, dialogs).
- [ ] **Splash Screen** — High-fidelity mockup.
- [ ] **Onboarding Flow** — 3 screens (if applicable).
- [ ] **Authentication Flow** — Login, Register, OTP, Forgot Password.
- [ ] **Home Tab** — Years grid, Subjects list, Courses list, Course detail.
- [ ] **My Courses Tab** — List with progress, empty state.
- [ ] **QR Scanner** — Camera overlay, success/error bottom sheets.
- [ ] **Profile Tab** — Profile view, and **Dialog designs** for Edit Profile, Change Password, Settings.
- [ ] **Video Player** — Controls layout, portrait & landscape.
- [ ] **File Viewer** — In-app viewer design.
- [ ] **All Dialogs & Bottom Sheets** — Edit/add/modify operations as per critical rule.
- [ ] **Empty States** — For all list screens.
- [ ] **Error States** — No internet, server error, invalid QR.
- [ ] **Loading States** — Skeleton screens.
- [ ] **Icon Library** — All required icons in SVG/PNG.
- [ ] **Prototype** — Clickable prototype showing main user flows.

---

## 12. Important Notes for the Designer

> ⚠️ **CRITICAL RULE — Dialog-First Design:**
> Any operation that involves **adding, editing, or modifying** any data (profile info, settings, preferences, notes, filters, etc.) **MUST** be designed as a **Dialog or Bottom Sheet**. **DO NOT** design these as full-screen pages. Full-screen pages are reserved for:
> - Primary navigation flows (Browse, Course Detail, Video Player).
> - View-only screens (My Subscriptions list, Course Content).
> - Authentication flows (Login, Register).

> ⚠️ **SCOPE BOUNDARY:**
> This design brief covers **ONLY the MOBILE APPLICATION**. The **Web Admin Dashboard** (for managing years, subjects, courses, videos, files, QR codes, users) is a **separate project** and is **NOT** included here.

> ⚠️ **CONTENT PROTECTION:**
> The design should convey that downloaded content is protected. Use lock icons, encrypted badges, and subtle visual cues to indicate protected files without being intrusive.

> ⚠️ **RTL SUPPORT:**
> The app primarily targets Arabic speakers. All layouts must support **RTL (Right-to-Left)** text direction. Ensure icons, chevrons, and alignments adapt correctly.

---

## 13. Contact & Approval

- **Developer:** Ahmed Mohammed Al-Bitar
- **Project Manager:** [To be assigned]
- **Designer:** [To be assigned]
- **Review Cycle:** Initial draft → Feedback → Revisions → Final approval → Handoff to development.

---

*End of Design Brief — Elder Brother Course Application*
