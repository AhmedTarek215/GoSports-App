//
//  LeagueEntity+CoreDataClass.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 05/06/2026.
//
//

import Foundation
import CoreData

@objc(LeagueEntity)
public class LeagueEntity: NSManagedObject {

    
    // Always use the enum property instead of the raw property
    var sportType: SportType {
        get {
            guard let rawValue = sportTypeRaw else { return .football }
            return SportType(rawValue: rawValue) ?? .football
        }
        set {
            sportTypeRaw = newValue.rawValue
        }
    }
}
