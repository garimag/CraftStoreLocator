//
//  ScreenSize.swift
//  CraftStore
//
//  Created by Garima Gupta on 3/24/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import Foundation
import UIKit

class ScreenSize {

    private let screenBounds: CGRect

    init(view: UIView? = nil) {
        if let windowScene = view?.window?.windowScene {
            self.screenBounds = windowScene.screen.bounds
        } else if let viewBounds = view?.bounds, viewBounds != .zero {
            self.screenBounds = viewBounds
        } else if let windowScene = UIApplication.shared.connectedScenes.compactMap({ $0 as? UIWindowScene }).first {
            self.screenBounds = windowScene.screen.bounds
        } else {
            self.screenBounds = .zero
        }
    }

    func getScreenHeight() -> Double {
        Double(screenBounds.height)
    }

    func getScreenWidth() -> Double {
        Double(screenBounds.width)
    }
}
