# Darb Intercity Bus Booking - Client-Side Validation Rules

**Document Version:** 1.2  
**Prepared By:** Darb Digital Team  
**Project:** Darb Digital Modernization Prototype (Phase 1)  
**Target Platform:** Flutter (iOS/Android)  

---

## Overview

To maximize user confidence and ensure accurate data collection before any future backend API integration, the Darb prototype must enforce rigorous client-side input validation. Phone bookings at the call centre are full of misspelled names and wrong numbers; this Flutter prototype must demonstrate a robust, foolproof data entry flow. 

All forms must utilize Flutter's `GlobalKey<FormState>` alongside `TextFormField` widgets. Submission must be blocked until all the following validation criteria are met. Error messages must be localized (keys in app_strings_ar_en.csv) to support both Arabic (RTL) and English (LTR) users seamlessly.

---

## 1. Trip Search Validation

When a user is configuring their route on the primary Search screen, the following rules apply:

### 1.1 Origin and Destination 
* **Rule:** The Origin city and Destination city **cannot** be the same.
* **Logic:** `if (originCity == destinationCity) return error;`
* **Example:** If the user selects "Cairo" as the Origin, selecting "Cairo" as the Destination must immediately flag an error.
* **Localization Key:** `error_same_city` ("Origin and Destination cannot be identical" / "لا يمكن أن تكون مدينة المغادرة والوصول متطابقتين")

### 1.2 Travel Date
* **Rule:** The Travel Date cannot be in the past.
* **Logic:** The selected `DateTime` must be greater than or equal to `DateTime.now()` (ignoring the time of day).
* **Implementation Note:** Restrict the `showDatePicker` `firstDate` parameter to `DateTime.now()` to prevent past dates from being selectable on the calendar UI.
* **Localization Key:** `error_past_date`

### 1.3 Seats
* **Rule:** Select 1 to 4 seats per booking; booked seats cannot be selected.
* **Localization Key:** `error_select_seat` ("Select 1 to 4 available seats" / "اختر من 1 إلى 4 مقاعد متاحة")

---

## 2. Passenger Details Form Validation

During the booking flow, after selecting a trip and a seat, the user must input passenger details. Strict validation applies to the passenger form fields:

### 2.1 Passenger Name
* **Rule:** Must be at least 3 characters long and contain **only** alphabetical characters and spaces. 
* **Crucial Context:** Because Darb operates in Egypt and the app is bilingual, the validation must accept both Latin (English) and Arabic characters. Numbers and special symbols must be rejected.
* **Recommended Dart Regex:** `r'^[a-zA-Z\u0600-\u06FF\s]{3,}$'`
* **Localization Key:** `error_invalid_name` ("Name must be at least 3 letters long" / "يجب أن يتكون الاسم من 3 أحرف على الأقل")

### 2.2 Phone Number (Egyptian Mobile)
* **Rule:** Must be a valid 11-digit Egyptian mobile number.
* **Format:** Must start with `010`, `011`, `012`, or `015`, followed by exactly 8 numerical digits.
* **Recommended Dart Regex:** `r'^(010|011|012|015)[0-9]{8}$'`
* **Example Valid:** `01012345678`, `01198765432`
* **Example Invalid:** `01312345678` (Invalid prefix), `0101234567` (Too short)
* **Localization Key:** `error_invalid_phone` ("Enter a valid 11-digit Egyptian number" / "أدخل رقم هاتف مصري صحيح مكون من 11 رقماً")

### 2.3 Email Address
* **Rule:** Must conform to standard email formatting rules (e.g., `user@domain.com`).
* **Recommended Dart Regex:** `r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'`
* **Localization Key:** `error_invalid_email` ("Enter a valid email address" / "أدخل عنوان بريد إلكتروني صحيح")

---

## 3. Developer Implementation Checklist

- [ ] Wrap forms in a `Form` widget using a `GlobalKey<FormState>`.
- [ ] Assign the provided regex strings to the `validator` property of the respective `TextFormField` widgets.
- [ ] Use `formKey.currentState!.validate()` upon pressing the "Confirm Booking" button.
- [ ] Ensure all form errors come from the localized strings (for example `AppLocalizations.of(context)!.errorInvalidName` or `tr('error_invalid_name')`) to render according to the current locale (`en` or `ar`).
- [ ] Ensure the keyboard types are optimized (e.g., `TextInputType.phone` for the phone field, `TextInputType.emailAddress` for email) to ensure a frictionless mobile experience.