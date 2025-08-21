//
//  Neighborhoods.swift
//  Sim Data
//
//  Created by RAJESH MURALIDHARAN on 7/28/25.
//

import Foundation
import FoundationModels

enum Neighborhoods : String, CaseIterable, Identifiable  {
   
    var id: Self { self }
    
    case BedroomCommunity = "Bedroom Community"
    case Downtown = "Downtown"
    case IndustrialCorridor = "Industrial Corridor"
    case LightIndustrial = "Light Industrial"
    case NewSuburbia = "New Suburbia"
    case OldMoney = "Old Money"
    case OldSuburbia = "Old Suburbia"
    case StartUp = "Start Up"
    case TradeUp = "Trade Up"
    case WorkingClass = "Working Class"
    
    
}

@Generable(description: "Basic profile of neighborhood")
struct NeighborhoodsData: Equatable, CaseIterable, Identifiable {
    static var allCases = [] as [NeighborhoodsData]
    
    var id: String { UUID().uuidString }
    
    
    @Guide(description: "Set of customer segment data in this neighborhood")
    var data: [NeighborhoodSegmentData]
}

@Generable(description: "Basic profile of neighborhood segment data")
struct NeighborhoodSegmentData  : Equatable, CaseIterable, Identifiable {
    static var allCases = [] as [NeighborhoodSegmentData]
    
    var id: String { segment.rawValue }
    
    @Guide(description: "Customer segment")
    var segment : Segments
    
    @Guide(description: "Population of customers in this customer segment")
    var population : Double
}

