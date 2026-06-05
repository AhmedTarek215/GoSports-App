//
//  LeagueEntity+CoreDataProperties.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 05/06/2026.
//
//

import Foundation
import CoreData


extension LeagueEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<LeagueEntity> {
        return NSFetchRequest<LeagueEntity>(entityName: "LeagueEntity")
    }

    @NSManaged public var id: Int64
    @NSManaged public var name: String?
    @NSManaged public var logo: String?
    @NSManaged public var sportTypeRaw: String?

}

extension LeagueEntity : Identifiable {

}
