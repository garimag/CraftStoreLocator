//
//  ListMyStoreViewController.swift
//  CraftStore
//
//  Created by Garima Gupta on 2/15/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import UIKit
import MapKit
import QuartzCore
import MessageUI

class ListMyStoreViewController: UIViewController, UITextFieldDelegate, UITextViewDelegate, MFMailComposeViewControllerDelegate {

    @IBOutlet var lblTitle: UILabel!
    @IBOutlet var listMyStoreButton: UIButton!
    
    @IBAction func listMy(_ sender: UIButton) {
        ListMyStoreRequest()
    }
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        lblTitle.center.x = self.view.center.x
        listMyStoreButton.center.x = self.view.center.x
        
        self.navigationItem.title = "List My Store"
        navigationController?.navigationBar.barTintColor = Color.babyBlueColor
        
        lblTitle.text = "Please enter the details of your Craft Store by tapping link below in order to list in this app."
        
        lblTitle.numberOfLines = 3
    }
    
    func convertAddressToCoordinate(address: String) {
        let location: String = address
        let geocoder = CLGeocoder()
        geocoder.geocodeAddressString(location) { [weak self] placemarks, error in
            if let placemark = placemarks?.first, let location = placemark.location {
                let mark = MKPlacemark(placemark: placemark)
                let addresstocoordinate: String
                addresstocoordinate = "\(mark.coordinate.latitude)" + ", \(mark.coordinate.longitude)"
                print(addresstocoordinate)
                
            }
        }
    }
    
    func ListMyStoreRequest() {
        let messageBody = "Hi, \n\n Please list my Craft Store in this app. \n\n Here are the store details- \n\n Store Name: \n\n Address: \n\nShopping Center: \n\nPhone: \n\nStore Hours: \n\nWebsite:"
        if MFMailComposeViewController.canSendMail() {
            let mail = MFMailComposeViewController()
            mail.mailComposeDelegate = self
            mail.setSubject("Craft Stores Listing Request")
            mail.setToRecipients(["narmadefeedback@gmail.com"])
            mail.setMessageBody(messageBody, isHTML: false)
            present(mail, animated: true)
        } else {
            // show failure alert
        }
    }
    
    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        controller.dismiss(animated: true)
    }
    
}
