//
//  Constants.swift
//  CraftStore
//
//  Created by Garima Gupta on 3/5/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import Foundation
import UIKit

struct JSONFetcher {
    //var storesByMilesLocalUrl = "http://192.168.1.110:3000/api/storesAroundLocation"
    //var storesByMilesRemoteUrl = "https://hamikai.herokuapp.com/api/storesAroundLocation"
    //var storesWithinAreaLocalUrl = "http://192.168.1.110:3000/api/storesWithinArea"
    //var storesWithinAreaRemoteUrl = "https://hamikai.herokuapp.com/api/storesWithinArea"
    //var privacy = "https://hamikai.herokuapp.com/public/privacy.html"
    //var terms = "https://hamikai.herokuapp.com/public/terms.html"
    //var help = "https://hamikai.herokuapp.com/public/terms.html"
    //var storesByMilesLocalUrl = "http://127.0.0.1:3000/api/storesAroundLocation"
    var storesByMilesRemoteUrl = "https://api.craftstorelocator.com/v1/storesAroundLocation"
    //var storesWithinAreaLocalUrl = "http://127.0.0.1:3000/api/storesWithinArea"
    var storesWithinAreaRemoteUrl = "https://api.craftstorelocator.com/v1/storesWithinArea"
    
    //var storesByMilesRemoteUrl = "http://192.168.1.100:3000/v1/storesAroundLocation"
    //var storesWithinAreaRemoteUrl = "http://192.168.1.100:3000/v1/storesWithinArea"
    var privacy = "https://www.craftstorelocator.com/privacy.html"
    var terms = "https://www.craftstorelocator.com/terms.html"
    var help = "https://www.craftstorelocator.com/help.html"
    var about = "https://www.craftstorelocator.com/about.html"
}

struct Color {
    static let babyBlueColor = UIColor(red: 210/223, green: 1, blue: 1, alpha: 1)
    static let darkGreenColor = UIColor(red: 1/223, green: 100/223, blue: 1/223, alpha: 1)
}

struct More {
    let privacyPolicyConstant = "Privacy Policy"
    let termsConstant = "Terms & Conditions"
    let feedbackConstant = "Feedback"
    let helpConstant = "Help"
    let aboutConstant = "About"
}
