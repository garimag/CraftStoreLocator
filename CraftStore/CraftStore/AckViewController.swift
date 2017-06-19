//
//  AckViewController.swift
//  CraftStore
//
//  Created by Garima Gupta on 3/2/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import UIKit
import MessageUI

class AckViewController: UIViewController, MFMailComposeViewControllerDelegate {

    func SendFeedback(subject: String, recipient: String) {
        if MFMailComposeViewController.canSendMail() {
            let mail = MFMailComposeViewController()
            mail.mailComposeDelegate = self
            mail.setSubject(subject)
            mail.setToRecipients([recipient])
            present(mail, animated: true)
        } else {
            // show failure alert
        }
    }
    
    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        controller.dismiss(animated: true)
    }
    
    @IBAction func sendUs(_ sender: UIButton) {
        SendFeedback(subject: "Craft Stores App Feedback",recipient: "narmadefeedback@gmail.com")
    }
    
    @IBOutlet var sendUsButton: UIButton!
    @IBOutlet var labelHeader: UILabel!
    @IBOutlet var ackLabel: UILabel!
    var passedValue = String()
    var moreItemName = String()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        labelHeader.center.x = view.center.x
        
        switch passedValue {
        case "Privacy Policy":
            moreItemName = More().privacyPolicyConstant
            sendUsButton.isHidden = true
        case "Terms & Conditions":
            moreItemName = More().termsConstant
            sendUsButton.isHidden = true
        case "Feedback":
            moreItemName = More().feedbackConstant
            labelHeader.text = "Your feedback is valuable to us and we will appreciate any feedback you provide us."
            ackLabel.text = " to send feedback."
        case "About Craft Store Locator":
            moreItemName = More().aboutConstant
            sendUsButton.isHidden = true
        default:
            moreItemName = More().helpConstant
            sendUsButton.isHidden = true
        }
        navigationItem.title = moreItemName
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
}
