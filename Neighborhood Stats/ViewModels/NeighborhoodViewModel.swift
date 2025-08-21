//
//  NeighborhoodViewModel.swift
//  Sim Data
//
//  Created by RAJESH MURALIDHARAN on 7/28/25.
//

import Swift
import SwiftUI
internal import Combine


class NeighborhoodViewModel : ObservableObject {
    
    var promptStart = "Get data about which customer segments  live in the "
    var promptEnd = " neighborhood. Use data only from the neighborhoods table and return the numbers. Return the response in JSON format."
    @Published var neighborhoodInformation: String = "Loading neighborhood data..."
    let fetcher = NeighborhoodDataFetcher.shared
    @Published var neighorhoodDetail : [NeighborhoodSegmentData] = []
    var fetcheNeighborhoodDetail : NeighborhoodsData.PartiallyGenerated?
    
    init()
    {
        
    }
    
    func fetchNeighborhoodDataFor(neighborhoodName :String) async {
        
        let neighborhoodInfo =  await fetcher.fetchSync(prompt: "\(promptStart)\(neighborhoodName)\(promptEnd)")
        
        await MainActor.run {
           
            guard let neighborhoodInfo else { return }
            
            neighorhoodDetail = neighborhoodInfo.data.sorted(by: { op1, op2 in
                op1.population > op2.population
            })
        }
         
        
        
    }
    
    
    
}
