import 'dart:io';

import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_unit_ids.dart';

/// Loads and shows the interstitial and rewarded ads for AI Nilam Smart.
class AdManager {
  AdManager._();

  static InterstitialAd? _interstitial;
  static RewardedAd? _rewarded;
  static bool _loadingInterstitial = false;
  static bool _loadingRewarded = false;

  static void preload() {
    if (Platform.environment['FLUTTER_TEST'] == 'true') return;
    loadInterstitial();
    loadRewarded();
  }

  static void loadInterstitial() {
    if (_interstitial != null || _loadingInterstitial) return;
    _loadingInterstitial = true;
    InterstitialAd.load(
      adUnitId: AdUnitIds.interstitial,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitial = ad;
          _loadingInterstitial = false;
        },
        onAdFailedToLoad: (error) {
          _loadingInterstitial = false;
        },
      ),
    );
  }

  static Future<void> showInterstitial() async {
    final ad = _interstitial;
    if (ad == null) {
      loadInterstitial();
      return;
    }
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitial = null;
        loadInterstitial();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _interstitial = null;
        loadInterstitial();
      },
    );
    await ad.show();
  }

  static void loadRewarded() {
    if (_rewarded != null || _loadingRewarded) return;
    _loadingRewarded = true;
    RewardedAd.load(
      adUnitId: AdUnitIds.rewarded,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewarded = ad;
          _loadingRewarded = false;
        },
        onAdFailedToLoad: (error) {
          _loadingRewarded = false;
        },
      ),
    );
  }

  static Future<bool> showRewarded() async {
    final ad = _rewarded;
    if (ad == null) {
      loadRewarded();
      return false;
    }
    var rewarded = false;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _rewarded = null;
        loadRewarded();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _rewarded = null;
        loadRewarded();
      },
    );
    await ad.show(onUserEarnedReward: (ad, reward) {
      rewarded = true;
    });
    return rewarded;
  }
}
