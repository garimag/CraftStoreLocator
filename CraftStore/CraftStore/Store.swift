	//
//  Store.swift
//  CraftStore
//
//  Created by Garima Gupta on 2/4/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import UIKit
import MapKit
import Contacts

class Store: NSObject, MKAnnotation {
    
    let title: String?
    let address: String
    let zip: String
    let city: String
    let state: String
    let phone: String
    let storehour: String
    let type: String
    let latitude: Double
    let longitude: Double
    let coordinate: CLLocationCoordinate2D
    var imageName: String
    let shoppingCenter: String
    
    init(title: String, address: String, zip: String, city: String, state: String, phone: String, storehour: String, type: String, latitude: Double, longitude: Double, shoppingCenter: String) {
        var titleModified: String
        if (title == "Joann") {
            titleModified = "Jo-Ann"
        }
        else {
            titleModified = title
        }
        self.title = titleModified
        self.address = address
        self.zip = zip
        self.city = city
        self.state = state
        self.phone = phone
        self.storehour = storehour
        self.type = type
        self.latitude = latitude
        self.longitude = longitude
        self.coordinate = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
        self.imageName = ""
        self.shoppingCenter = shoppingCenter
        super.init()
    }
    

        // annotation callout info button opens this mapItem in Maps app
    func mapItem() -> MKMapItem {
        let addressDictionary = [String(CNPostalAddressStreetKey): subtitle]
        let placemark = MKPlacemark(coordinate: coordinate, addressDictionary: addressDictionary as! [String : Any])
        
        let mapItem = MKMapItem(placemark: placemark)
        mapItem.name = address
        
        return mapItem
    }
    
    // pinTintColor for name: Michaels, Joann, Other
    func pinTintColor() -> UIColor  {
        switch type {
        case "Michaels":
            return MKPinAnnotationView.redPinColor()
        case "Joann":
            return MKPinAnnotationView.purplePinColor()
        default:
            return MKPinAnnotationView.greenPinColor()
        }
    }
    
    func imageType1(type: String) -> String  {
        switch type {
        case "Michaels":
            imageName = "Michaels"
        case "Joann":
            imageName = "Joann"
        default:
            imageName = "Garima"
        }
        return imageName
    }
    
    class func fromJSON(_ array: [[String: Any]]) -> Store? {
        // 1
        let title = array.flatMap { $0["name"] as? String }
//        if let titleOrNil = json[0] {
//            title = titleOrNil
//        } else {
//            title = ""
//        }
        let address = array.flatMap { $0["address"] as? String }
        let zip = array.flatMap { $0["zip"] as? String }
        let city = array.flatMap { $0["city"] as? String }
        let state = array.flatMap { $0["state"] as? String }
        let phone = array.flatMap { $0["phone"] as? String }
        let storehour = array.flatMap { $0["hours"] as? String }
        let type = array.flatMap { $0["storeType"] as? String }
        let latitude = array.flatMap { $0["lat"] as? Double }
        let longitude = array.flatMap { $0["long"] as? Double }
        let shoppingCenter = array.flatMap { $0["shoppingCenter"] as? String }
        
        return Store(title: title[0], address: address[0], zip: zip[0], city: city[0], state: state[0], phone: phone[0], storehour: storehour[0], type: type[0], latitude: latitude[0], longitude: longitude[0], shoppingCenter: shoppingCenter[0])
    }
    
    var subtitle: String? {
        return shoppingCenter
    }
}
