//
//  SearchViewController.swift
//  CraftStore
//
//  Created by Garima Gupta on 2/15/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import UIKit
import MapKit
import CoreLocation
import Alamofire
import MessageUI
//import Toast_Swift
import Social

class SearchViewController: UIViewController, UISearchBarDelegate, CLLocationManagerDelegate, UITableViewDelegate, UITableViewDataSource, MFMailComposeViewControllerDelegate {
    
    @IBOutlet var listTableView: UITableView!
    @IBOutlet var mapModeButton: UIButton!
    @IBOutlet var mainTableView: UITableView!
    @IBOutlet var resultLabel: UILabel!
    @IBOutlet var mapView: MKMapView!
    @IBOutlet var currentLocationButton: UIButton!
    
    let locationManager = CLLocationManager()
    var longitude = CLLocationDegrees()
    var latitude = CLLocationDegrees()
    var currentLocation = CLLocation()
    var currentLocationRequested = false
    let mainSearchBar1 = UISearchBar()
    var storeNameToDisplayInDetails: String = ""
    var storePhoneToDisplayInDetails: String = ""
    var storeAddressToDisplayInDetails: String = ""
    var storeHoursToDisplayInDetails: String = ""
    var cityToDisplayInDetails: String = ""
    var stateToDisplayInDetails: String = ""
    var zipToDisplayInDetails: String = ""
    let Array: NSArray = ["First","Second","Third","Fourth","Fifth","Sixth"]
    var myTableView: UITableView!
    var stores = [Store]()
    var storesBeforeDraw = [Store]()
    let recentSearchSegueIdentifier = "recentSearchSegue"
    var valueToPass:String!
    var mapChangedFromUserInteraction = false
    var mapMode = true
    var resultMode = true
    let source: String = ""
    var listTableViewCalled = false
    var readRecentSearchArrayInMapView : [NSString] = []
    var readRecentSearchArray : [NSString] = []
    var leftNavigationItemButton = UIBarButtonItem()
    var rightNavigationItemButton = UIBarButtonItem()
    
    // viewDidLoad
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // code to initialize locationManager
        locationManager.delegate = self
        
        mainTableView.isHidden = true
        mainTableView.frame = CGRect(x: 0, y: 64, width: ScreenSize().getScreenWidth(), height: ScreenSize().getScreenHeight())
        
        listTableView.isHidden = true
        listTableView.frame = CGRect(x: 0, y: 15, width: ScreenSize().getScreenWidth(), height: ScreenSize().getScreenHeight() - 55)
        
        if CLLocationManager.authorizationStatus() != .authorizedWhenInUse {
            locationManager.requestWhenInUseAuthorization()
        } else {
            mapView.showsUserLocation = true
        }
        
        // 1609 meters in 1 mile
        //locationManager.distanceFilter = 50 * 1609
        locationManager.startUpdatingLocation()
        
        // initialize search bar in map view
        mapView.delegate = self
        mainSearchBar1.delegate = self
        self.tabBarController?.tabBar.isHidden = false;
        
        mapView.frame = CGRect(x: 0, y: 0, width: ScreenSize().getScreenWidth(), height: ScreenSize().getScreenHeight())
        
        // set navigationbar title, left and right button
        //var imageShare = UIImage(named: #imageLiteral(resourceName: "Share"))
        //imageShare = imageShare?.imageWithRenderingMode(UIImageRenderingMode.AlwaysOriginal)
        leftNavigationItemButton = UIBarButtonItem(title: "List", style: .plain, target: self, action: #selector(leftBarButtonItemClicked))
        rightNavigationItemButton = UIBarButtonItem(image: #imageLiteral(resourceName: "Share"), style: .plain, target: self, action: #selector(rightBarButtonItemClicked))
        //rightNavigationItemButton = UIBarButtonItem(title: "Filter", style: .plain, target: self, action: #selector(rightBarButtonItemClicked))
        
        navigationItem.titleView = mainSearchBar1
        mainSearchBar1.placeholder = "Enter Zip Code or City Name"
        navigationController?.navigationBar.barTintColor = Color.babyBlueColor
        leftNavigationItemButton.tintColor = Color.darkGreenColor
        rightNavigationItemButton.tintColor = Color.darkGreenColor
        //rightNavigationItemButton.width = 5.0
        
        navigationBarItemsShow()
        
        updateCurrentLocation()
        
        DataStore().StoreUserSearch(recentSearchString: "Current Location")
        
        let latitude = currentLocation.coordinate.latitude
        let longitude = currentLocation.coordinate.longitude
        
        let topRightCoordinate: CLLocationCoordinate2D = CLLocationCoordinate2DMake(latitude + 0.1, longitude + 0.1)
        
        let bottomLeftCoordinate: CLLocationCoordinate2D = CLLocationCoordinate2DMake(latitude - 0.1, longitude - 0.1)
        
        JSONDataFetcherWithinArea(topRightCoordinate: topRightCoordinate, bottomLeftCoordinate: bottomLeftCoordinate, source: source)
        
        mainSearchBar1.text = "Current Location"
        //reverseGeocode(location: currentLocation)
        
        let displayWidth: CGFloat = self.view.frame.width
        let displayHeight: CGFloat = self.view.frame.height * 0.33
        let totalHeight: CGFloat = self.view.frame.height
        
        myTableView = UITableView(frame: CGRect(x: 0, y: totalHeight - displayHeight, width: displayWidth, height: displayHeight))
        myTableView.register(UITableViewCell.self, forCellReuseIdentifier: "MyCell")
        myTableView.dataSource = self
        myTableView.delegate = self
        mapView.tintColor = Color.darkGreenColor
        
        mapView.isUserInteractionEnabled = true
        
        mainTableView.dataSource = self
        mainTableView.delegate = self
        
        listTableView.dataSource = self
        listTableView.delegate = self
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideDetailTableView))
        tapGesture.cancelsTouchesInView = true
        mapView.addGestureRecognizer(tapGesture)
        
        //currentLocationNotSharedPopUp.delegate = self
        resultLabel.backgroundColor = Color.babyBlueColor
    }
    
    @IBAction func mapModeButtonTapped(_ sender: UIButton) {
        if(mapMode) {
            mapModeButton.setImage(#imageLiteral(resourceName: "MapMode"), for: .normal)
            mapView.mapType = MKMapType.satellite
        }
        else {
            mapModeButton.setImage(#imageLiteral(resourceName: "SatelliteMode"), for: .normal)
            mapView.mapType = MKMapType.standard
        }
        
        mapMode = !mapMode
    }
    
    func mapViewRegionDidChangeFromUserInteraction() -> Bool {
        let view = self.mapView.subviews[0]
        //  Look through gesture recognizers to determine whether this region change is from user interaction
        if let gestureRecognizers = view.gestureRecognizers {
            for recognizer in gestureRecognizers {
                if( recognizer.state == UIGestureRecognizer.State.began || recognizer.state == UIGestureRecognizer.State.ended ) {
                    print("map changed by user interaction")
                    return true
                }
            }
        }
        return false
    }
    
    // reads the current location from locationManager and saves into
    // currentLocation
    func updateCurrentLocation() {
        if let longitudeG = locationManager.location?.coordinate.longitude {
            longitude = longitudeG
        }
        if let latitudeG = locationManager.location?.coordinate.latitude {
            latitude = latitudeG
        }
        currentLocation = CLLocation(latitude: latitude, longitude: longitude)
    }
    
    @IBAction func currentLocationButtonClicked(_ sender: UIButton) {
        if CLLocationManager.authorizationStatus() != .authorizedWhenInUse {
            let currentLocationNotSharedPopUp = UIAlertController(title: "Location not enabled", message: "In order to use this feature, you need to authorize Craft Stores to access your current location by changing it in iOS settings.", preferredStyle: .alert)
            
            let defaultAction = UIAlertAction(title: "OK", style: .default) { action -> Void in
                //Just dismiss the action sheet
            }
            currentLocationNotSharedPopUp.addAction(defaultAction)
            
            present(currentLocationNotSharedPopUp, animated: true, completion: nil)
            
            //self.view.makeToast("", duration: 3.0, position: .center)
        }
        else {
            updateCurrentLocation()
            onCurrentLocationChanged()
            currentLocationRequested = true
            locationManager.startUpdatingLocation()
        }
    }
    
    @objc func hideDetailTableView() {
        myTableView.removeFromSuperview()
    }
    
    func reverseGeocode(location: CLLocation) {
        CLGeocoder().reverseGeocodeLocation(location, completionHandler: {(placemarks, error) -> Void in
            
            if error != nil {
                print("Reverse geocoder failed with error" + (error?.localizedDescription)!)
                return
            }
            
            if (placemarks?.count)! > 0 {
                let pm = placemarks?[0] as CLPlacemark????
                //self.mainSearchBar1.text = pm?.postalCode
            }
            else {
                print("Problem with the data received from geocoder")
            }
        })
    }
    
    func locationManager(_ manager: CLLocationManager,
                         didUpdateUserLocation locations: [CLLocation]) {
        mapView.userLocation.title = ""
    }
    
    func showAnnotations() {
        
        print("inside showAnnotations")
        writeResultLabel(storesCount: stores.count)
        if (stores.count > 0 && mapView != nil) {
            mapView.addAnnotations(stores)
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        guard status == .authorizedWhenInUse else {
            print("Location not enabled")
            return
        }
        print("Location enabled")
        mapView.showsUserLocation = true
        updateCurrentLocation()
        onCurrentLocationChanged()
        currentLocationRequested = true
        locationManager.startUpdatingLocation()
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }
    

    func searchBarSearchButtonClicked(_ mainSearchBar1: UISearchBar)
    {
        fetchAndShowForUserString(userInput: mainSearchBar1.text!)
        dismissKeyboard(mainSearchBar1)
        mapView.isUserInteractionEnabled = true
        DataStore().StoreUserSearch(recentSearchString: mainSearchBar1.text!)
        mainTableView.isHidden = true
        navigationBarItemsShow()
        resultLabel.isHidden = false
    }
    
    func dismissKeyboard(_ mainSearchBar1: UISearchBar) {
        mainSearchBar1.endEditing(true)
        mainSearchBar1.showsCancelButton = false
    }
    
    // center map on location
    let regionRadius: CLLocationDistance = 1000
    func centerMapOnLocation(_ location: CLLocation) {
        let coordinateRegion = MKCoordinateRegion(center: location.coordinate,
                                                  latitudinalMeters: regionRadius * 20.0, longitudinalMeters: regionRadius * 20.0)
        mapView.setRegion(coordinateRegion, animated: true)
    }
    
    func centerMapOnLocationUponTapOfCurrentLocation(_ location1: CLLocationCoordinate2D) {
        let coordinateRegion = MKCoordinateRegion(center: location1,
                                                  latitudinalMeters: regionRadius * 20.0, longitudinalMeters: regionRadius * 20.0)
        mapView.setRegion(coordinateRegion, animated: true)
    }
    
    
    func fetchAndShowForUserString(userInput: String) {
        var coordinate : CLLocationCoordinate2D!
            CLGeocoder().geocodeAddressString(userInput, completionHandler: { (placemarks, error) in
                if error != nil {
                    print(error as Any)
                    return
                }
                if (placemarks?.count)! > 0 {
                    let placemark = placemarks?[0]
                    let location = placemark?.location
                    coordinate = (location?.coordinate)!
                    print("\nlat: \(coordinate.latitude), long: \(coordinate.longitude)")
                    self.JSONDataFetcherByMiles(lat: coordinate.latitude, long: coordinate.longitude)
                }
                }) // end of CLGeocoder().geocodeAddressString
    }
    
    func zommToFitMapAnnotation() {
        let mapEdgePadding = UIEdgeInsets(top: 20, left: 20, bottom: 20, right: 20)
        var zoomRect:MKMapRect = MKMapRect.null
        for index in 0..<mapView.annotations.count {
            let annotation = mapView.annotations[index]
            if !((annotation.title)! == "My Location") {
                let aPoint:MKMapPoint = MKMapPoint(annotation.coordinate)
                let rect:MKMapRect = MKMapRect(x: aPoint.x, y: aPoint.y, width: 0.1, height: 0.1)
            
            if zoomRect.isNull {
                zoomRect = rect
            } else {
                zoomRect = zoomRect.union(rect)
            }
        }
        }
        mapView.setVisibleMapRect(zoomRect, edgePadding: mapEdgePadding, animated: true)
    }
    
    func searchBarTextDidBeginEditing(_ mainSearchBar1: UISearchBar) {
        mainSearchBar1.showsCancelButton = true
        self.myTableView.removeFromSuperview()
        mapView.isUserInteractionEnabled = false
        mainTableView.isHidden = false
        readRecentSearchArray = DataStore().getUserSearch()! as [NSString]
        mainTableView.reloadData()
        mainTableView.isUserInteractionEnabled = true
        navigationBarItemsHide()
        resultLabel.isHidden = true
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.showsCancelButton = false
        searchBar.resignFirstResponder()
        mapView.isUserInteractionEnabled = true
        mainTableView.isHidden = true
        navigationBarItemsShow()
        resultLabel.isHidden = false
    }
    
    func navigationBarItemsShow() {
        navigationItem.leftBarButtonItem = leftNavigationItemButton
        navigationItem.rightBarButtonItem = rightNavigationItemButton
    }
    
    func navigationBarItemsHide() {
        navigationItem.leftBarButtonItem = nil
        navigationItem.rightBarButtonItem = nil
    }
    
    func writeResultLabel (storesCount:Int) {
        if (storesCount == 1) {
            self.resultLabel.text = " " + String(storesCount) + " Result "
        }
        else {
            self.resultLabel.text = " " + String(storesCount) + " Results "
        }
    }
    
    func calculateDistnaceBetweenPoints(mapWidthStart: CLLocation, mapWidthEnd: CLLocation) -> Double{
        let latDiff = mapWidthStart.distance(from: mapWidthEnd)
        return latDiff
    }
    
    func fetchAndDisplayData(strSearchUrl: String, json: [String:Any], source: String) {
        let url = NSURL(string: strSearchUrl)!
        var request = URLRequest(url: url as URL)
        request.httpMethod = "POST"
        
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: json, options: .prettyPrinted)
        } catch let error {
            print(error.localizedDescription)
        }
        
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        print("storesWithinAreaUrl")
        print(json)
        
        let sessionManager = Alamofire.Session.default
        sessionManager.session.getTasksWithCompletionHandler { dataTasks, uploadTasks, downloadTasks in dataTasks.forEach { $0.cancel() }
            uploadTasks.forEach { $0.cancel() }
            downloadTasks.forEach { $0.cancel() } }
        
        AF.request(strSearchUrl, method: .post, parameters: json, encoding: JSONEncoding.default, headers: nil)
            .responseJSON{ response in
                print("Alamo \(response.result)")
                if let JSON = response.value {
                    print("JSON \(JSON)")
                    // empty stores array before loading data of next search
                    self.stores.removeAll()
                    if let array = response.value as? [[String: Any]] {
                        if array.count > 0 {
                            for index in 0...array.count-1 {
                                if let store1 = Store.fromJSON([array[index]]) {
                                    self.stores.append(store1)
                                }
                            }
                            print(self.stores)
                            
                            self.showAnnotations()
                            self.listTableView.reloadData()
                            if (source != "panorzoom") {
                                self.zommToFitMapAnnotation()
                            }
                            else {
                                if (self.stores.count > 0) {
                                    self.mainSearchBar1.text = self.stores[0].zip
                                }
                            }
                        }
                        else {
                            if (source != "panorzoom") {
                                if (json["lat"] != nil && json["long"] != nil) {
                                    let center = CLLocationCoordinate2D(latitude: json["lat"] as! CLLocationDegrees, longitude: json["long"] as! CLLocationDegrees)
                                    self.centerMapOnLocationUponTapOfCurrentLocation(center)
                                }
                            }
                            self.resultLabel.text = " 0 Results "
                        }
                    }
                }
                self.listTableView.reloadData()
        }// end of responseJSON
    }
    
    var store1 = [Store]()
    func JSONDataFetcherWithinArea(topRightCoordinate: CLLocationCoordinate2D, bottomLeftCoordinate: CLLocationCoordinate2D, source: String) {
        let topRightLat = topRightCoordinate.latitude
        let topRightLong = topRightCoordinate.longitude
        let leftBottomLat = bottomLeftCoordinate.latitude
        let leftBottomLong = bottomLeftCoordinate.longitude
        
        let json: [String: Any] = ["topRightLat" : topRightLat, "topRightLong" : topRightLong ,
                                   "leftBottomLat" : leftBottomLat , "leftBottomLong" : leftBottomLong]
        

        let strStoresWithinAreaUrl: String = JSONFetcher().storesWithinAreaRemoteUrl
    
        fetchAndDisplayData(strSearchUrl: strStoresWithinAreaUrl, json: json, source: source)
        
    } // end of func JSONDataFetcherWithinArea
    
    func JSONDataFetcherByMiles(lat: Double, long: Double) {
        // remove map pins before loading pins of next search
        mapView.removeAnnotations(mapView.annotations)
        let json: [String: Any] = ["lat" : lat, "long" : long, "miles" : 5 ]
        let strStoresByMilesUrl: String = JSONFetcher().storesByMilesRemoteUrl
        
        fetchAndDisplayData(strSearchUrl: strStoresByMilesUrl, json: json, source: source)
        
    } // end of func JSONDataFetcherByMiles

    func fetchAndShowWithinArea(source: String) {
        mapView.removeAnnotations(mapView.annotations)
        let topRightCoordinate = mapView.convert(CGPoint(x: mapView.bounds.width, y: 0), toCoordinateFrom: mapView)
        let bottomLeftCoordinate = mapView.convert(CGPoint(x: 0, y: mapView.bounds.height), toCoordinateFrom: mapView)
        let topLeftCoordinate = mapView.convert(CGPoint(x: 0, y: 0), toCoordinateFrom: mapView)
        
        let mapWidthStart = CLLocation(latitude: topLeftCoordinate.latitude, longitude: topLeftCoordinate.longitude)
        let mapWidthEnd = CLLocation(latitude: topRightCoordinate.latitude, longitude: topRightCoordinate.longitude)
        
        let latDiff: Double = calculateDistnaceBetweenPoints(mapWidthStart: mapWidthStart, mapWidthEnd: mapWidthEnd)
        
        // 450616 in meters for 280 miles
        if (latDiff < 450616) {
            JSONDataFetcherWithinArea(topRightCoordinate: topRightCoordinate, bottomLeftCoordinate: bottomLeftCoordinate, source: source)
        }
        else {
            //self.view.makeToast("Your search area is too big, please zoom in to search further.", duration: 3.0, position: .center)
        }
    }
    
    func locationManager(_ manager: CLLocationManager,
                         didUpdateLocations locations: [CLLocation]) {

        if (currentLocationRequested) {
            currentLocationRequested = false
            updateCurrentLocation()
            onCurrentLocationChanged()
        }
    }
    
    func onCurrentLocationChanged() {
        //calculate user location and move center of map there
        let center = CLLocationCoordinate2D(latitude: currentLocation.coordinate.latitude, longitude: currentLocation.coordinate.longitude)
        
        //let region = MKCoordinateRegion(center: center, span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02))
        //mapView.setRegion(region, animated: true)
        centerMapOnLocationUponTapOfCurrentLocation(center)
        JSONDataFetcherByMiles(lat: currentLocation.coordinate.latitude, long: currentLocation.coordinate.longitude)
        //fetchAndShowWithinArea(source: "currentlocation")
        mainSearchBar1.text = "Current Location"
        // reverseGeocode(location: currentLocation)
    }
    
    @objc func leftBarButtonItemClicked() {
        if(resultMode) {
            mapView.isHidden = true
            listTableView.isHidden = false
            currentLocationButton.isHidden = true
            mapModeButton.isHidden = true
            myTableView.isHidden = true
            listTableView.reloadData()
            navigationItem.leftBarButtonItem?.title = "Map"
            listTableViewCalled = true
        }
        else {
            mapView.isHidden = false
            listTableView.isHidden = true
            currentLocationButton.isHidden = false
            mapModeButton.isHidden = false
            myTableView.isHidden = false
            navigationItem.leftBarButtonItem?.title = "List"
        }
        
        resultMode = !resultMode
    }
    
    @objc func rightBarButtonItemClicked() {
        let alertController = UIAlertController(title: "Share", message: nil, preferredStyle: UIAlertController.Style.actionSheet)
        
        let facebookAction = UIAlertAction(title: "Facebook", style: UIAlertAction.Style.default, handler: {(alert :UIAlertAction!) in
            let vc = SLComposeViewController(forServiceType:SLServiceTypeFacebook)
            vc?.add(UIImage(named: "AppIcon.png")!)
            vc?.add(URL(string: "https://appsto.re/us/uLJAjb.i"))
            //vc?.setInitialText("Hi Friends,I found this awesome Craft Stores Locator app. Check it out on iPhone/iPad!")
            self.present(vc!, animated: true, completion: nil)
        })
        alertController.addAction(facebookAction)
        
        let emailAction = UIAlertAction(title: "Email", style: UIAlertAction.Style.default, handler: {(alert :UIAlertAction!) in
            self.ShareUsingEmail(subject: "Craft Stores Finder App", messageBody: "Hi, \n\n I found this app to conveniently search craft stores. Check it out! \n\n https://appsto.re/us/uLJAjb.i")
        })
        alertController.addAction(emailAction)
        
        let cancelAction = UIAlertAction(title: "Cancel", style: UIAlertAction.Style.destructive, handler: {(alert :UIAlertAction!) in
            print("Cancel button tapped")
        })
        alertController.addAction(cancelAction)
        
        present(alertController, animated: true, completion: nil)
    }
    
    func filterButtonItemClicked() {
        let alertController = UIAlertController(title: "Filter", message: "By Store", preferredStyle: UIAlertController.Style.actionSheet)
        
        let michaelsAction = UIAlertAction(title: "Michaels", style: UIAlertAction.Style.default, handler: {(alert :UIAlertAction!) in
            print("Delete button tapped")
        })
        alertController.addAction(michaelsAction)
        
        let joannAction = UIAlertAction(title: "Jo-Ann", style: UIAlertAction.Style.default, handler: {(alert :UIAlertAction!) in
            print("OK button tapped")
        })
        alertController.addAction(joannAction)
        
        let cancelAction = UIAlertAction(title: "Cancel", style: UIAlertAction.Style.destructive, handler: {(alert :UIAlertAction!) in
            print("Cancel button tapped")
        })
        alertController.addAction(cancelAction)
        
        present(alertController, animated: true, completion: nil)
        }
}
