//
//  DataStore.swift
//  CraftStore
//
//  Created by Garima Gupta on 3/18/17.
//  Copyright © 2017 Garima Gupta. All rights reserved.
//

import Foundation

struct StorageKeys {
    static let SavedStringArray = "SavedStringArray"
}

class DataStore {
    
    var SavedStringArray = ""
    var element: String!
    var array1: [String?] = []
    var savestring : [String?] = []
    var readRecentSearchArray : [NSString] = []
    var finalRecentSearchArray : [NSString] = []
    let defaults = UserDefaults.standard
    
    func StoreUserSearch (recentSearchString: String) {
//        let readStoredSearches = defaults.object(forKey: SavedStringArray) as AnyObject
//        if readStoredSearches != nil {
//            array1 = readStoredSearches as! [String?]
//        }
        var array1 = defaults.object(forKey: SavedStringArray) as? [String] ?? [String]()
        array1.append(recentSearchString)
        savestring = array1 as [String?]
        defaults.set(savestring, forKey: SavedStringArray)
        defaults.synchronize()
    }
    
    func getUserSearch () -> [String]? {
        let readStoredSearches : AnyObject? = (defaults.object(forKey: SavedStringArray) as AnyObject??)!
        if readStoredSearches != nil
        {
            readRecentSearchArray = readStoredSearches! as! [NSString]
        }
        readRecentSearchArray.reverse()
        readRecentSearchArray = readRecentSearchArray.removeDuplicates()
        if (readRecentSearchArray.count > 10) {
            finalRecentSearchArray = Array(readRecentSearchArray[0...9])
        } else {
            finalRecentSearchArray = readRecentSearchArray
        }
        return finalRecentSearchArray as [String]?
    }
}

extension Array where Element:Equatable {
    func removeDuplicates() -> [Element] {
        var result = [Element]()
        
        for value in self {
            if result.contains(value) == false {
                result.append(value)
            }
        }
        
        return result
    }
}
