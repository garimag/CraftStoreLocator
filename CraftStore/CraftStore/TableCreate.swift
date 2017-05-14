//
//  TableCreate.swift
//  CraftStore
//
//  Created by Garima Gupta on 3/2/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import Foundation
import  UIKit

class SomeClass {
//    var myTableView: UITableView!
    
    func tableCreate(view: UIView, myTableView: UITableView) -> UITableView{
        var myTableView = myTableView
        let displayWidth: CGFloat = view.frame.width
        let displayHeight: CGFloat = view.frame.height * 0.33
        let totalHeight: CGFloat = view.frame.height
    myTableView = UITableView(frame: CGRect(x: 0, y: totalHeight - displayHeight, width: displayWidth, height: displayHeight))
    myTableView.register(UITableViewCell.self, forCellReuseIdentifier: "MyCell")
//    myTableView.dataSource = self
//    myTableView.delegate = self
        return myTableView
    }
}
