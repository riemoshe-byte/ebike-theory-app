import { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'com.ebike.theory',
  appName: 'תאוריה אופניים חשמליים',
  webDir: 'dist',
  ios: {
    contentInset: 'automatic'
  },
  plugins: {
    SplashScreen: {
      launchShowDuration: 0
    },
    AdMob: {
      appId: 'ca-app-pub-1596570053180492~1401172923',
      testingDevices: ['YOUR_DEVICE_ID']
    }
  }
};

export default config;
