//
//  TableViewHelper.swift
//  CraftStore
//
//  Created by Garima Gupta on 4/15/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import Foundation
import UIKit

class TableViewHelper {
    
    class func EmptyMessage(message:String, viewController:SearchViewController) {
        let messageLabel = UILabel(frame: CGRect(x: 0,y: 0,width: 50, height: 50))
        messageLabel.text = message
        messageLabel.textColor = UIColor.black
        messageLabel.numberOfLines = 0;
        messageLabel.textAlignment = .center;
        messageLabel.font = UIFont(name: "TrebuchetMS", size: 15)
        messageLabel.sizeToFit()
        
        //viewController.tableView.backgroundView = messageLabel;
        //viewController.tableView.separatorStyle = .none;
    }
}
