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
 
    let screenSize = UIScreen.main.bounds
    
    func getScreenHeight() -> Double {
        let screenHeight = screenSize.height
        return Double(screenHeight)
    }
    
    func getScreenWidth() -> Double {
        let screenWidth = screenSize.width
        return Double(screenWidth)
    }
}
