//
//  MoreItemsViewController.swift
//  CraftStore
//
//  Created by Garima Gupta on 3/2/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import UIKit

class MoreItemsViewController: UIViewController {

    @IBOutlet var moreLabel: UILabel!
    var passedValue = String()
    var moreItemName = String()
    
    override func viewDidLoad() {
        moreLabel.text = passedValue
        super.viewDidLoad()
        switch passedValue {
        case "Acknowledgement":
            moreItemName = StringConstants().acknowledgementConstant
        case "Privacy Policy":
            moreItemName = StringConstants().privacyPolicyConstant
        case "Terms & Conditions":
            moreItemName = StringConstants().termsConstant
        default:
            moreItemName = StringConstants().feedbackConstant
        }
        navigationItem.title = moreItemName
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
}
