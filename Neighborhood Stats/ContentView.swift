//
//  ContentView.swift
//  Neighborhood Stats
//
//  Created by RAJESH MURALIDHARAN on 8/1/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedNeighborhood = Neighborhoods.Downtown
    
    @StateObject private var vm = NeighborhoodViewModel()
    var body: some View {
        VStack {
           
            Picker("NeighborHood", selection: $selectedNeighborhood) {
                ForEach(Neighborhoods.allCases) { neighborhood in
                    Text(neighborhood.rawValue)
                }
            }
            .onChange(of: selectedNeighborhood) { oldValue, newValue in
                Task {
                    await vm.fetchNeighborhoodDataFor(neighborhoodName: newValue.rawValue)
                }
            }
            .padding(.bottom, 10)
            .padding(.top, 10)
            
           List {
               ForEach(vm.neighorhoodDetail) {segment in
                   SegmentDataView(segmentData: segment)
               }
            }
            
               
            Spacer()
                
        }
        .frame(maxHeight: .infinity, alignment: .top)
    }
}

#Preview {
    ContentView()
}
