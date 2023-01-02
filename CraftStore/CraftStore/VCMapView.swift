//
//  VCMapView.swift
//  CraftStore
//
//  Created by Garima Gupta on 2/5/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import Foundation
import MapKit

extension SearchViewController: MKMapViewDelegate, UIGestureRecognizerDelegate {
    // 1
    func mapView(_ mapView: MKMapView,
                 viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        var imageName: String
        if let annotation = annotation as? Store {
            let annotationIdentifier = "pin"
            var annotationView: MKAnnotationView
            if let dequeuedAnnotationView = mapView.dequeueReusableAnnotationView(withIdentifier: annotationIdentifier) {
                annotationView = dequeuedAnnotationView
                annotationView.annotation = annotation
            }
            else {
                annotationView = MKAnnotationView(annotation: annotation, reuseIdentifier: annotationIdentifier)
                annotationView.rightCalloutAccessoryView = UIButton(type: .detailDisclosure)
            }
            
                annotationView.canShowCallout = true
                imageName = annotation.type
                annotationView.image = UIImage(named: imageName)
            return annotationView
        }
        return nil
    }
    
    func mapView(_ mapView: MKMapView, annotationView view: MKAnnotationView, calloutAccessoryControlTapped control: UIControl) {
        let location = view.annotation as! Store
        let launchOptions = [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeDriving]
        location.mapItem().openInMaps(launchOptions: launchOptions)
    }
    
    func mapView(_ mapView: MKMapView, didSelect view: MKAnnotationView) {
        
        if !((view.annotation?.title)! == "My Location" || (view.annotation?.title)! == "Current Location") {
            
            let selectedMapPin = view.annotation as! Store
            storeNameToDisplayInDetails = selectedMapPin.title!
            storePhoneToDisplayInDetails = selectedMapPin.phone
            storeAddressToDisplayInDetails = selectedMapPin.address
            storeHoursToDisplayInDetails = selectedMapPin.storehour
            cityToDisplayInDetails = selectedMapPin.city
            stateToDisplayInDetails = selectedMapPin.state
            zipToDisplayInDetails = selectedMapPin.zip
            self.view.addSubview(myTableView)
            
            if (storeNameToDisplayInDetails == "Joann") {
                storeNameToDisplayInDetails = "Jo-Ann"
            }
            
            myTableView.reloadData()
            
            myTableView.cellForRow(at: IndexPath.init(row: 0, section: 0))?.textLabel!.text = storeNameToDisplayInDetails
            myTableView.cellForRow(at: IndexPath.init(row: 1, section: 0))?.textLabel!.text = "\(storeAddressToDisplayInDetails), \(cityToDisplayInDetails), \(stateToDisplayInDetails), \(zipToDisplayInDetails)"
            myTableView.cellForRow(at: IndexPath.init(row: 2, section: 0))?.imageView?.image = #imageLiteral(resourceName: "Phone")
            
            if (storePhoneToDisplayInDetails != "") {
                myTableView.cellForRow(at: IndexPath.init(row: 2, section: 0))?.textLabel!.text = storePhoneToDisplayInDetails
            }
            else {
                myTableView.cellForRow(at: IndexPath.init(row: 2, section: 0))?.textLabel!.text = "N/A"
            }
            
            if (storeHoursToDisplayInDetails != "") {
                myTableView.cellForRow(at: IndexPath.init(row: 3, section: 0))?.imageView?.image = nil
                myTableView.cellForRow(at: IndexPath.init(row: 3, section: 0))?.textLabel!.text = storeHoursToDisplayInDetails
            }
            else {
                myTableView.cellForRow(at: IndexPath.init(row: 3, section: 0))?.imageView?.image = #imageLiteral(resourceName: "Clock")
                myTableView.cellForRow(at: IndexPath.init(row: 3, section: 0))?.textLabel!.text = "N/A"
            }
        }
    }
    
    func mapView(_ mapView: MKMapView, regionWillChangeAnimated animated: Bool) {
        mapChangedFromUserInteraction = mapViewRegionDidChangeFromUserInteraction()
        if (mapChangedFromUserInteraction) {
            print("regionWillChangeAnimated")
        }
    }
    
    func mapView(_ mapView: MKMapView, regionDidChangeAnimated animated: Bool) {
        if (mapChangedFromUserInteraction) {
            print("regionDidChangeAnimated")
            fetchAndShowWithinArea(source: "panorzoom")
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if (tableView == mainTableView) {
            let recentSearchData = mainTableView.cellForRow(at: indexPath)?.textLabel?.text
            mainTableView.isHidden = true
            mainSearchBar1.text = recentSearchData
            mainSearchBar1.endEditing(true)
            mainSearchBar1.showsCancelButton = false
            mainSearchBar1.resignFirstResponder()
            mapView.isUserInteractionEnabled = true
            navigationBarItemsShow()
            resultLabel.isHidden = false
            if (readRecentSearchArray[indexPath.row] == "Current Location") {
                updateCurrentLocation()
                onCurrentLocationChanged()
                currentLocationRequested = true
                locationManager.startUpdatingLocation()
            }
            else {
                fetchAndShowForUserString(userInput: recentSearchData!)
            }
        }
        else if (tableView == myTableView) {
            if (indexPath.row == 2) {
                phoneCall()
            }
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if (tableView == mainTableView) {
            return readRecentSearchArray.count
        }
        else if (tableView == listTableView) {
            return stores.count
        }
        else {
            return 5
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if (tableView == listTableView) {
            return 180.0
        }
        else {
            return 50.0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        readRecentSearchArray = DataStore().getUserSearch()! as [NSString]
        var cell: UITableViewCell
        
        if (tableView == mainTableView) {
            cell = mainTableView.dequeueReusableCell(withIdentifier: "RecentSearchCell", for: indexPath)
            if (readRecentSearchArray.count > 0) {
                        cell.textLabel?.text = readRecentSearchArray[indexPath.row] as String
            }
        }
        else if (tableView == listTableView) {
            
            cell = listTableView.dequeueReusableCell(withIdentifier: "ListTableCell", for: indexPath)
            if (listTableViewCalled){
                cell.textLabel?.numberOfLines = 6
                
                let addressInList = stores[indexPath.item].address
                let cityInList = stores[indexPath.item].city
                let stateInList = stores[indexPath.item].state
                let zipInList = stores[indexPath.item].zip
                var nameInList = stores[indexPath.item].title
                var shoppingCenterInList = stores[indexPath.item].subtitle
                var hoursInList = stores[indexPath.item].storehour
                var phoneInList = stores[indexPath.item].phone
                //let latList = stores[indexPath.item].latitude
                //let longInList = stores[indexPath.item].longitude
                
                let fullAddressInList = "\(cityInList), \(stateInList), \(zipInList)"
                
                if (hoursInList == "") {
                    hoursInList = "Store Hours: N/A"
                }
                
                if (phoneInList == "") {
                    phoneInList = "Phone: N/A"
                }
                
                if (nameInList == "Joann") {
                    nameInList = "Jo-Ann"
                }
                
                let attributedStringTextAttachment = NSTextAttachment()
                attributedStringTextAttachment.image = UIImage(named: "phone")
                
                var myString = "\(nameInList ?? "") \n"
                
                if (shoppingCenterInList != "") {
                    myString = "\(myString)\(shoppingCenterInList ?? "Shopping Center: N/A") \n"
                }
                
                myString = "\(myString)\(addressInList ),\n\(fullAddressInList) \n\(phoneInList ) \n\(hoursInList)"
                
                let myAttrString = NSAttributedString(string: myString)
                
                cell.textLabel?.attributedText = myAttrString
            }
        }
        else {
            cell = tableView.dequeueReusableCell(withIdentifier: "MyCell", for: indexPath as IndexPath)
        }
        
        cell.selectionStyle = UITableViewCell.SelectionStyle.none
        return cell
    }

    func phoneCall() {
        let phone = "tel://" + String(describing: storePhoneToDisplayInDetails);
        let url:NSURL = NSURL(string:phone)!;
        if #available(iOS 10.0, *) {
            UIApplication.shared.open(url as URL, options: [:], completionHandler: nil)
        } else {
            // Fallback on earlier versions
        };
    }

    
    func numberOfSections(in tableView: UITableView) -> Int
    {
        var numOfSections: Int = 1
        if (tableView == listTableView) {
        if (stores.count > 0)
        {
            tableView.separatorStyle = .singleLine
            numOfSections = 1
            tableView.backgroundView = nil
        }
        else
        {
            numOfSections = 0
            let noDataLabel: UILabel     = UILabel(frame: CGRect(x: 50, y: 50, width: tableView.bounds.size.width, height: tableView.bounds.size.height))
            noDataLabel.numberOfLines = 2
            noDataLabel.text          = "Craft Stores not found in\n searched location."
            noDataLabel.textColor     = UIColor.black
            noDataLabel.textAlignment = .center
            tableView.backgroundView  = noDataLabel
            tableView.separatorStyle  = .none
        }
        }
        return numOfSections
    }
}
