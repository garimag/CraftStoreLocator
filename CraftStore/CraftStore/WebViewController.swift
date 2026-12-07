//
//  WebViewController.swift
//  CraftStore
//
//  Created by Garima Gupta on 4/23/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import UIKit
import WebKit

class WebViewController: UIViewController {
    @IBOutlet var webViewWK: WKWebView!
    
    var passedValue = String()
    var moreItemName = String()
    var url = NSURL()
    override func viewDidLoad() {
        super.viewDidLoad()
        webViewWK.center.x = view.center.x
        let screenSize = ScreenSize(view: view)
        webViewWK.frame = CGRect(x: 0, y: 0, width: screenSize.getScreenWidth(), height: screenSize.getScreenHeight())
        
        let about = JSONFetcher().about
        let privacy = JSONFetcher().privacy
        let terms = JSONFetcher().terms
        let help = JSONFetcher().help
        
        switch passedValue {
        case "Privacy Policy":
            moreItemName = More().privacyPolicyConstant
            url = NSURL (string: privacy)!
        case "Terms & Conditions":
            moreItemName = More().termsConstant
            url = NSURL (string: terms)!
        case "About Craft Store Locator":
            moreItemName = More().aboutConstant
            url = NSURL (string: about)!
        case "Feedback":
            moreItemName = More().feedbackConstant
        default:
            moreItemName = More().helpConstant
            url = NSURL (string: help)!
        }
        navigationItem.title = moreItemName
        let requestObj = NSURLRequest(url: url as URL);
        webViewWK.load(requestObj as URLRequest)
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destinationViewController.
        // Pass the selected object to the new view controller.
    }
    */

}
