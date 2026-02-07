# הוראות בניית אפליקציית מובייל

## סקירה כללית
האפליקציה מוכנה כעת להפיכה לאפליקציית Android ו-iOS באמצעות Capacitor.

---

## 🤖 בניית APK לאנדרואיד

### דרישות מקדימות:
1. התקן [Android Studio](https://developer.android.com/studio)
2. וודא ש-Java JDK 17 מותקן
3. הגדר את משתני הסביבה:
   - `ANDROID_HOME` (לדוגמה: `C:\Users\YourName\AppData\Local\Android\Sdk`)
   - הוסף לנתיב: `%ANDROID_HOME%\platform-tools` ו-`%ANDROID_HOME%\tools`

### שלבי הבנייה:

#### 1. בנה את אפליקציית הווב:
```bash
npm run build
```

#### 2. סנכרן עם Android:
```bash
npx cap sync android
```

#### 3. פתח ב-Android Studio:
```bash
npx cap open android
```

#### 4. בנה APK ב-Android Studio:
- בתפריט: **Build → Build Bundle(s) / APK(s) → Build APK(s)**
- קובץ ה-APK יהיה ב: `android/app/build/outputs/apk/debug/app-debug.apk`

#### 5. בנה APK חתום לפרסום (Production):
1. צור keystore חדש (רק פעם אחת):
   ```bash
   keytool -genkey -v -keystore my-release-key.keystore -alias my-key-alias -keyalg RSA -keysize 2048 -validity 10000
   ```

2. ב-Android Studio:
   - **Build → Generate Signed Bundle / APK**
   - בחר **APK**
   - בחר את ה-keystore שיצרת
   - בחר **release**

3. קובץ ה-APK החתום יהיה ב: `android/app/release/app-release.apk`

---

## 🍎 בניית אפליקציה ל-iOS

### דרישות מקדימות:
1. Mac עם macOS (חובה!)
2. התקן [Xcode](https://apps.apple.com/us/app/xcode/id497799835) מ-App Store
3. התקן Command Line Tools:
   ```bash
   xcode-select --install
   ```
4. חשבון Apple Developer (לפרסום לחנות)

### שלבי הבנייה:

#### 1. בנה את אפליקציית הווב:
```bash
npm run build
```

#### 2. סנכרן עם iOS:
```bash
npx cap sync ios
```

#### 3. פתח ב-Xcode:
```bash
npx cap open ios
```

#### 4. ב-Xcode:
1. בחר team (חשבון Developer) ב-Signing & Capabilities
2. חבר iPhone או בחר סימולטור
3. לחץ על הכפתור ▶️ (Run) כדי להריץ על המכשיר

#### 5. צור ארכיון לפרסום:
1. בחר **Product → Archive**
2. אחרי שהארכיון נוצר, לחץ **Distribute App**
3. בחר **App Store Connect** או **Ad Hoc** לפי הצורך
4. עקוב אחרי השלבים לחתימה והעלאה

---

## 🔄 עדכון האפליקציה

אחרי כל שינוי בקוד:

```bash
# בנה את אפליקציית הווב
npm run build

# סנכרן עם שתי הפלטפורמות
npx cap sync

# אופציונלי: פתח את הפרויקט המתאים
npx cap open android
# או
npx cap open ios
```

---

## 📱 בדיקה על מכשיר

### Android:
1. הפעל **USB Debugging** בטלפון:
   - הגדרות → אודות הטלפון → לחץ 7 פעמים על "מספר גרסה"
   - הגדרות → אפשרויות מפתח → הפעל USB Debugging
2. חבר את הטלפון למחשב
3. ב-Android Studio לחץ ▶️ (Run)

### iOS:
1. חבר iPhone למק
2. ב-Xcode בחר את המכשיר שלך מהרשימה
3. לחץ ▶️ (Run)
4. באייפון: הגדרות → כללי → ניהול מכשירים → אשר את האפליקציה

---

## 🚀 פרסום לחנויות

### Google Play Store:
1. צור חשבון ב-[Google Play Console](https://play.google.com/console) (תשלום חד פעמי של $25)
2. צור אפליקציה חדשה
3. העלה את קובץ ה-APK החתום או AAB (מומלץ)
4. מלא פרטים, צילומי מסך, אייקון
5. שלח לאישור

### Apple App Store:
1. הרשם ל-[Apple Developer Program](https://developer.apple.com/programs/) ($99/שנה)
2. צור App ID ב-[Developer Portal](https://developer.apple.com/)
3. העלה דרך Xcode (Organizer → Upload to App Store Connect)
4. ב-[App Store Connect](https://appstoreconnect.apple.com/):
   - צור רשומת אפליקציה
   - מלא פרטים, צילומי מסך
   - שלח לאישור

---

## ⚙️ הגדרות נוספות

### שינוי שם האפליקציה:
ערוך את `capacitor.config.ts`:
```typescript
appName: 'השם החדש שלך'
```

### שינוי אייקון:
1. צור אייקון 1024x1024 פיקסלים
2. השתמש ב-[Icon Generator](https://www.appicon.co/)
3. החלף את הקבצים ב:
   - Android: `android/app/src/main/res/mipmap-*`
   - iOS: `ios/App/App/Assets.xcassets/AppIcon.appiconset`

### הגדרת צבע Splash Screen:
ב-Android: `android/app/src/main/res/values/styles.xml`
ב-iOS: `ios/App/App/Assets.xcassets/Splash.imageset`

---

## 🔧 פתרון בעיות

### שגיאת "command not found: cap"
```bash
npm install -g @capacitor/cli
```

### שגיאת Gradle ב-Android:
```bash
cd android
./gradlew clean
cd ..
npx cap sync android
```

### שגיאת CocoaPods ב-iOS:
```bash
cd ios/App
pod install
cd ../..
npx cap sync ios
```

---

## 📚 משאבים נוספים

- [תיעוד Capacitor](https://capacitorjs.com/docs)
- [Android Publishing Guide](https://developer.android.com/studio/publish)
- [iOS Publishing Guide](https://developer.apple.com/ios/submit/)
- [Capacitor Community](https://github.com/capacitor-community)

---

## 💡 טיפים חשובים

1. **גרסאות**: עדכן את `version` ב-`package.json` וגרסת הבנייה בפרויקטים המקוריים לפני כל פרסום
2. **הרשאות**: הוסף הרשאות נדרשות ב-`AndroidManifest.xml` ו-`Info.plist`
3. **בדיקות**: תמיד בדוק על מכשירים אמיתיים לפני פרסום
4. **גיבוי**: שמור את קובצי ה-keystore במקום בטוח - אי אפשר לעדכן אפליקציה בלעדיהם!
5. **תמיכה ב-RTL**: הקוד כבר תומך בעברית ו-RTL
