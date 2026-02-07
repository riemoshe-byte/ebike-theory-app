import { AdMob, BannerAdOptions, BannerAdSize, BannerAdPosition, InterstitialAdPluginEvents, AdMobBannerSize } from '@capacitor-community/admob';
import { Capacitor } from '@capacitor/core';

const ANDROID_BANNER_AD_UNIT_ID = 'ca-app-pub-1596570053180492/8689292542';
const IOS_BANNER_AD_UNIT_ID = 'ca-app-pub-1596570053180492/6201045791';

const ANDROID_INTERSTITIAL_AD_UNIT_ID = 'ca-app-pub-1596570053180492/7775009580';
const IOS_INTERSTITIAL_AD_UNIT_ID = 'ca-app-pub-1596570053180492/2639067128';

class AdMobService {
  private isInitialized = false;
  private isBannerShowing = false;
  private isInterstitialReady = false;
  private pageCount = 0;
  private readonly PAGES_BEFORE_INTERSTITIAL = 35;

  async initialize() {
    if (!Capacitor.isNativePlatform()) {
      console.log('AdMob is only available on native platforms');
      return;
    }

    try {
      await AdMob.initialize({
        testingDevices: ['YOUR_DEVICE_ID'],
        initializeForTesting: false,
      });

      this.isInitialized = true;
      console.log('AdMob initialized successfully');

      this.prepareInterstitial();
    } catch (error) {
      console.error('Failed to initialize AdMob:', error);
    }
  }

  async showBanner() {
    if (!this.isInitialized || !Capacitor.isNativePlatform() || this.isBannerShowing) {
      return;
    }

    const adId = Capacitor.getPlatform() === 'android'
      ? ANDROID_BANNER_AD_UNIT_ID
      : IOS_BANNER_AD_UNIT_ID;

    const options: BannerAdOptions = {
      adId,
      adSize: BannerAdSize.BANNER,
      position: BannerAdPosition.BOTTOM_CENTER,
      margin: 0,
    };

    try {
      await AdMob.showBanner(options);
      this.isBannerShowing = true;
      console.log('Banner ad shown successfully');
    } catch (error) {
      console.error('Failed to show banner ad:', error);
    }
  }

  async hideBanner() {
    if (!this.isBannerShowing) {
      return;
    }

    try {
      await AdMob.hideBanner();
      this.isBannerShowing = false;
      console.log('Banner ad hidden');
    } catch (error) {
      console.error('Failed to hide banner ad:', error);
    }
  }

  async removeBanner() {
    if (!this.isBannerShowing) {
      return;
    }

    try {
      await AdMob.removeBanner();
      this.isBannerShowing = false;
      console.log('Banner ad removed');
    } catch (error) {
      console.error('Failed to remove banner ad:', error);
    }
  }

  private async prepareInterstitial() {
    if (!this.isInitialized || !Capacitor.isNativePlatform()) {
      return;
    }

    const adId = Capacitor.getPlatform() === 'android'
      ? ANDROID_INTERSTITIAL_AD_UNIT_ID
      : IOS_INTERSTITIAL_AD_UNIT_ID;

    try {
      await AdMob.prepareInterstitial({ adId });
      this.isInterstitialReady = true;
      console.log('Interstitial ad prepared');
    } catch (error) {
      console.error('Failed to prepare interstitial ad:', error);
      this.isInterstitialReady = false;
    }
  }

  async showInterstitial() {
    if (!this.isInterstitialReady || !Capacitor.isNativePlatform()) {
      return;
    }

    try {
      await AdMob.showInterstitial();
      console.log('Interstitial ad shown');

      this.isInterstitialReady = false;

      setTimeout(() => {
        this.prepareInterstitial();
      }, 1000);
    } catch (error) {
      console.error('Failed to show interstitial ad:', error);
      this.prepareInterstitial();
    }
  }

  incrementPageCount() {
    this.pageCount++;

    if (this.pageCount >= this.PAGES_BEFORE_INTERSTITIAL) {
      this.showInterstitial();
      this.pageCount = 0;
    }
  }

  resetPageCount() {
    this.pageCount = 0;
  }

  getPageCount() {
    return this.pageCount;
  }
}

export const adMobService = new AdMobService();
