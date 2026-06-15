# Rent Wheel

A Flutter app for booking rental vehicles (bikes, cars, SUVs, trucks) in a simple 5-step flow.

## How to Run

### Method 1: Run from source code

```bash
flutter pub get
flutter run
```

### Method 2: Install the prebuilt app

1. Locate the provided build file (`app-release.apk`).
2. Transfer it to your Android device (if not already on it).
3. Open the APK file and tap **Install** (allow installation from unknown sources if prompted).
4. Launch **Rent Wheel** from the app drawer.

## How to use

1. **Splash Screen** – shows the app logo briefly, then opens Home.
2. **Home Screen**
   - Use the **drawer** (menu icon) for profile, bookings, settings, etc.
   - Tap **Book Vehicle** to start a new booking.
   - Tap **View Vehicle** to browse sample vehicles.
   - Switch to the **View Bookings** tab to see all confirmed bookings.
3. **Booking Flow (Step 1–5)**
   - **Step 1:** Enter your first & last name.
   - **Step 2:** Choose 2-wheeler or 4-wheeler.
   - **Step 3:** Pick a vehicle type (loaded from the vehicle types API).
   - **Step 4:** Select a specific vehicle/model.
   - **Step 5:** Pick pickup & return dates, then tap **Confirm Booking**.
4. After confirming, a success dialog appears — tap **OK** to view the **Booking Summary**, then **Back to Home**.

## Notes

- Booking data and progress are saved locally with SQLite, so the form auto-fills if you leave and come back mid-booking.
- After a successful booking, the form fields are cleared for the next booking.
- Requires an internet connection to load vehicle type/model data.
