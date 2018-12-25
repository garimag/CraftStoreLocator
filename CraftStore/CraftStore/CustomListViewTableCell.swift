//
//  CustomListViewTableCell.swift
//  CraftStore
//
//  Created by Garima Gupta on 4/15/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import Foundation
import UIKit

class CustomListViewTableCell: UITableViewCell {
    var cellButton: UIButton!
    var cellLabel: UILabel!
    
    init(frame: CGRect, title: String) {
        super.init(style: UITableViewCell.CellStyle.default, reuseIdentifier: "cell")
        
        cellLabel = UILabel(frame: CGRect(x: self.frame.width - 100, y: 10, width: 100.0, height: 40))
        
        addSubview(cellLabel)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
    }
}
