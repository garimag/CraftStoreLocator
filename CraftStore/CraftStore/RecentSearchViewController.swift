
//
//  RecentSearchViewController.swift
//  CraftStore
//
//  Created by Garima Gupta on 3/19/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import UIKit

class RecentSearchViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    var readRecentSearchArray : [NSString] = []
    
    @IBOutlet var recentSearchTable: UITableView!
    let section = ["", "Recent Searches"]
    var stringPassed : [NSString] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        recentSearchTable.delegate = self
        recentSearchTable.dataSource = self
        recentSearchTable.center.x = self.view.center.x
        recentSearchTable.frame = CGRect(x: 0, y: 0, width: ScreenSize().getScreenWidth(), height: ScreenSize().getScreenHeight())
        self.recentSearchTable.contentInset = UIEdgeInsets(top: 64,left: 0,bottom: 0,right: 0);
    }
    
    override func viewDidAppear(_ animated: Bool) {
        readRecentSearchArray = DataStore().getUserSearch()! as [NSString]
        self.recentSearchTable.reloadData()
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        readRecentSearchArray = DataStore().getUserSearch()! as [NSString]
        print(readRecentSearchArray)
        let cell = self.recentSearchTable.dequeueReusableCell(withIdentifier: "RecentSearchCell", for: indexPath)
        if (indexPath.section == 0) {
            cell.textLabel?.text = "My Current Location"
        }
        else {
            if (readRecentSearchArray.count > 0) {
                for i in 0...readRecentSearchArray.count-1 {
                    if (indexPath.count <= readRecentSearchArray.count) {
                        cell.textLabel?.text = readRecentSearchArray[indexPath.row] as String
                    }
                }
                //for j in readRecentSearchArray.count...10 {
                //    cell.textLabel?.text = ""
                //}
            }
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 40.0
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if (indexPath.section == 0) {
            return 50
        } else {
            return 40
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if (section == 0) {
            return 1
        }
        else {
            return readRecentSearchArray.count
        }
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView : UITableView,  titleForHeaderInSection section: Int)->String? {
        switch(section) {
        case 1:return "Recent Searches"
            
        default :return "Search By"
            
        }
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
}
