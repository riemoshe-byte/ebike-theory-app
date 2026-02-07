# התחלה מהירה - בניית אפליקציית מובייל

## 🚀 הקמנדות החשובות ביותר

### לפני הכל - בנה את האפליקציה:
```bash
npm run build
```

### פתיחת פרויקט Android:
```bash
npm run mobile:android
```

זה יפתח את Android Studio. אחר כך:
1. חכה שה-Gradle יסיים להיטען
2. לחץ על הכפתור הירוק ▶️ (Run)
3. או: **Build → Build APK** ליצירת APK

קובץ ה-APK יהיה ב:
```
android/app/build/outputs/apk/debug/app-debug.apk
```

### פתיחת פרויקט iOS (רק ב-Mac):
```bash
npm run mobile:ios
```

זה יפתח את Xcode. אחר כך:
1. בחר iPhone/iPad simulator או מכשיר אמיתי
2. לחץ על ▶️ (Run)

---

## 📱 מה אתה צריך להתקין?

### לאנדרואיד:
1. **Android Studio** - [הורד כאן](https://developer.android.com/studio)
2. **Java JDK 17** - (בדרך כלל בא עם Android Studio)

### ל-iOS (רק ב-Mac!):
1. **Xcode** - [הורד מה-App Store](https://apps.apple.com/us/app/xcode/id497799835)
2. **Command Line Tools**:
   ```bash
   xcode-select --install
   ```

---

## 🔄 עשיתי שינויים בקוד - מה עושים?

אחרי כל שינוי בקוד:
```bash
npm run mobile:sync
```

זה יבנה את האפליקציה ויסנכרן את השינויים לאנדרואיד ו-iOS.

---

## 📦 איך מפרסמים לחנות?

### Google Play Store:
1. צור חשבון ב-[Google Play Console](https://play.google.com/console) - $25 פעם אחת
2. ב-Android Studio: **Build → Generate Signed Bundle / APK**
3. צור keystore חדש אם עוד אין לך
4. העלה ל-Play Console

### Apple App Store:
1. הרשם ל-[Apple Developer](https://developer.apple.com/programs/) - $99 לשנה
2. ב-Xcode: **Product → Archive**
3. אחרי הארכיון: **Distribute App**
4. העלה ל-App Store Connect

---

## ⚠️ בעיות נפוצות

### "command not found: cap"
```bash
npm install
```

### שגיאות ב-Android Studio
```bash
cd android
./gradlew clean
cd ..
npm run mobile:sync
```

### שגיאות ב-Xcode
```bash
cd ios/App
pod install
cd ../..
npm run mobile:sync
```

---

## 🆘 עזרה נוספת?

קרא את המדריך המלא: `MOBILE_BUILD_INSTRUCTIONS.md`
