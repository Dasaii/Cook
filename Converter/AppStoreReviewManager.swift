//
//  AppStoreReviewManager.swift
//  Converter
//
//  Created by David Stribling on 23/05/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import StoreKit

enum AppStoreReviewManager {
    
    static let minimumReviewWorthyActionCount = 1
    
    static func requestReviewIfAppropriate() {
        
        let defaults = UserDefaults.standard
        let bundle = Bundle.main
        
        var actionCount = defaults.integer(forKey: "reviewActionCount")
        
        actionCount += 1
        
        guard actionCount >= minimumReviewWorthyActionCount else {
            return
        }
        
        let bundleVersionKey = kCFBundleVersionKey as String
         let currentVersion = bundle.object(forInfoDictionaryKey: bundleVersionKey) as? String
         let lastVersion = defaults.string(forKey: "lastReviewRequestAppVersion")
        
        guard lastVersion == nil || lastVersion != currentVersion else {
          return
        }
        
        defaults.set(0, forKey: "reviewActionCount")
        defaults.set(currentVersion, forKey: "lastReviewRequestAppVersion")
        
        
        SKStoreReviewController.requestReview()
        
    }
}
