//
//  LocalService.swift
//  GoSports
//
//  Created by Youssef Abd El-Fatah on 05/06/2026.
//

import UIKit
import CoreData

protocol LocalServiceProtocol {
    
    func fetchLeagues(sportType: SportType?) -> [LeagueEntity]
    func addLeague(league: League, sportType: SportType) -> Bool
    func deleteLeague(leagueID: Int) -> Bool
    func isInDatabase(leagueID: Int) -> Bool
}

class LocalService : LocalServiceProtocol {
    
    let context: NSManagedObjectContext
    
    // initializer for dependency injection (testing)
    init(context: NSManagedObjectContext? = nil) {
        if let context = context {
            self.context = context
        } else {
            self.context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
        }
    }
    
    func fetchLeagues(sportType: SportType? = nil) -> [LeagueEntity] {
        // make a fetch request and give the request to the context
        
        let fetchReq = LeagueEntity.fetchRequest()
        
        if sportType != nil {
            // filter according to sportType
            let sportTypePredicate = NSPredicate(format: "sportTypeRaw == %@", sportType?.rawValue ?? "football")
            fetchReq.predicate = sportTypePredicate
        }
        
        do {
            return try context.fetch(fetchReq)
        } catch {
            print("CoreData: Failed to fetch: \(error)")
            return []
        }
    }
    
    func addLeague(league: League, sportType: SportType) -> Bool {
        // Create an object and store it to the Database
        var leagueAdded = false
        
        let leagueEntity = LeagueEntity(context: self.context)
        leagueEntity.id = Int64(league.leagueId)
        leagueEntity.name = league.leagueName
        leagueEntity.logo = league.leagueLogo
        leagueEntity.sportType = sportType
        
        do {
            try context.save()
            leagueAdded = true
        } catch {
            print("CoreData: Failed to add league: \(error)")
        }
        return leagueAdded
    }
    
    func deleteLeague(leagueID: Int) -> Bool {
        var leagueDeleted = false
        
        let leagues = fetchLeagues()
        
        for league in leagues {
            
            if league.id == leagueID {
                
                context.delete(league)
                
                do {
                    try context.save()
                    leagueDeleted = true
                } catch {
                    print("CoreData: Failed to delete league \(league.name ?? "leagueName"): \(error)")
                }
                break
            }
        }
        return leagueDeleted
    }
    
    func isInDatabase(leagueID: Int) -> Bool {
        var leagueFound = false
        
        let leagues = fetchLeagues()
        
        for league in leagues {
            
            if league.id == leagueID {
                leagueFound = true
                break
            }
        }
        
        return leagueFound
    }
    
}
