//
//  MoreViewController.swift
//  CraftStore
//
//  Created by Garima Gupta on 2/25/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import UIKit

class MoreViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet var moreTableView: UITableView!
    @IBOutlet var lblLogin: UILabel!
    var moreTableViewItems = ["Feedback","Rate the App","About Craft Store Locator","Privacy Policy","Terms & Conditions","Help"]
    let moreSegueIdentifier = "showMoreItemSegue"
    var valueToPass:String!
    let webViewSegueIdentifier = "WebViewSegue"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.moreTableView.delegate = self
        self.moreTableView.dataSource = self
        self.navigationItem.title = "More"
        moreTableView.center.x = self.view.center.x
        self.moreTableView.tableFooterView = UIView(frame: CGRect.zero)
        navigationController?.navigationBar.barTintColor = Color.babyBlueColor
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = self.moreTableView.dequeueReusableCell(withIdentifier: "MoreTableCell", for: indexPath)
        
        cell.textLabel?.text = moreTableViewItems[indexPath.row]
        
        return cell
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return moreTableViewItems.count
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        moreTableView.deselectRow(at: indexPath as IndexPath, animated: true)
        
        let row = indexPath.row
        print(moreTableViewItems[row])
        valueToPass = moreTableViewItems[row]
        if (row == 0) {
            self.performSegue(withIdentifier: moreSegueIdentifier, sender: self)
        }
        else if (row == 1) {
            let url  = NSURL(string: "https://itunes.apple.com/us/app/craft-stores/id1231698260?ls=1&mt=8&action=write-review")
            if UIApplication.shared.canOpenURL(url! as URL) == true  {
                UIApplication.shared.open(url! as URL, options: [:], completionHandler: nil)
            }
        }
        else {
            self.performSegue(withIdentifier: webViewSegueIdentifier, sender: self)
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60.0
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if (segue.identifier == moreSegueIdentifier) {
            let destination = segue.destination as? AckViewController
            destination?.passedValue = valueToPass
        }
        else {
            let destination = segue.destination as? WebViewController
            destination?.passedValue = valueToPass
        }
    }
}
