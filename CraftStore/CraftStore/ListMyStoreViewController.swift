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
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        lblTitle.center.x = view.bounds.midX
        listMyStoreButton.center.x = view.bounds.midX
    }

    func convertAddressToCoordinate(address: String) {
        guard let request = MKGeocodingRequest(addressString: address) else { return }
        Task {
            do {
                let mapItems = try await request.mapItems
                if let coordinate = mapItems.first?.location.coordinate {
                    let addresstocoordinate = "\(coordinate.latitude), \(coordinate.longitude)"
                    print(addresstocoordinate)
                }
            } catch {
                print(error)
            }
        }
    }

    func ListMyStoreRequest() {
        let recipient = "narmadefeedback@gmail.com"
        let subject = "Craft Stores Listing Request"
        let messageBody = "Hi, \n\n Please list my Craft Store in this app. \n\n Here are the store details- \n\n Store Name: \n\n Address: \n\nShopping Center: \n\nPhone: \n\nStore Hours: \n\nWebsite:"

        if MFMailComposeViewController.canSendMail() {
            let mail = MFMailComposeViewController()
            mail.mailComposeDelegate = self
            mail.setSubject(subject)
            mail.setToRecipients([recipient])
            mail.setMessageBody(messageBody, isHTML: false)
            present(mail, animated: true)
            return
        }

        // Fall back to mailto: (supports third-party default mail apps) or present an alert if unavailable
        var components = URLComponents()
        components.scheme = "mailto"
        components.path = recipient
        components.queryItems = [
            URLQueryItem(name: "subject", value: subject),
            URLQueryItem(name: "body", value: messageBody)
        ]

        guard let mailtoURL = components.url else {
            showMailUnavailableAlert(recipient: recipient, messageBody: messageBody)
            return
        }

        Task { @MainActor in
            let opened = await UIApplication.shared.open(mailtoURL)
            if !opened {
                showMailUnavailableAlert(recipient: recipient, messageBody: messageBody)
            }
        }
    }

    private func showMailUnavailableAlert(recipient: String, messageBody: String) {
        let alert = UIAlertController(
            title: "Mail Not Available",
            message: "No email app is configured on this device. Please send your craft store details to \(recipient).",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Copy Email Address", style: .default) { _ in
            UIPasteboard.general.string = recipient
        })
        alert.addAction(UIAlertAction(title: "Copy Email Template", style: .default) { _ in
            UIPasteboard.general.string = "To: \(recipient)\nSubject: Craft Stores Listing Request\n\n\(messageBody)"
        })
        alert.addAction(UIAlertAction(title: "OK", style: .cancel))
        present(alert, animated: true)
    }
    
    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        controller.dismiss(animated: true)
    }
    
}
