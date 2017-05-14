//
//  ShareEmailViewController.swift
//  CraftStore
//
//  Created by Garima Gupta on 4/8/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import Foundation
import MapKit
import MessageUI

extension SearchViewController {

    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        controller.dismiss(animated: true)
    }
    
    func ShareUsingEmail(subject: String, messageBody: String) {
        if MFMailComposeViewController.canSendMail() {
            let mail = MFMailComposeViewController()
            mail.mailComposeDelegate = self
            mail.setSubject(subject)
            mail.setMessageBody(messageBody, isHTML: false)
            if let filePath = Bundle.main.path(forResource: "AppIcon", ofType: "png") {
                
                if let fileData = NSData(contentsOfFile: filePath) {
                    mail.addAttachmentData(fileData as Data, mimeType: "image/png", fileName: "AppIcon.png")
                }
            }
            present(mail, animated: true)
        } else {
            // show failure alert
        }
    }
}
