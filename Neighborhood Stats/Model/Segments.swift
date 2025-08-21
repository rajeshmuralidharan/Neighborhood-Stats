//
//  Segment.swift
//  Sim Data
//
//  Created by RAJESH MURALIDHARAN on 7/24/25.
//

import Foundation
import FoundationModels

@Generable(description: "Name of the Segment")
enum Segments : String,  CaseIterable, Identifiable {
    var id: Self { self }
    
    case JustStarting = "Just Starting"
    case WorkingPoor = "Working Poor"
    case FirstHouse = "First House"
    case BlueCollar = "Blue Collar"
    case EmergingAffluent = "Emerging Affluent"
    case SIWC = "Single Income White Collar"
    case PreRetired = "Pre-Retired"
    case Retired = "Retired"
    case HighIncome = "High-Income Make and Spend"
    case MoneyMogul = "Money Mogul"
}
    
