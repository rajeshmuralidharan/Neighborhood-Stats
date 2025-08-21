//
//  SegmentDataView.swift
//  Neighborhood Stats
//
//  Created by RAJESH MURALIDHARAN on 8/4/25.
//

import SwiftUI

struct SegmentDataView: View {
    var segmentData: NeighborhoodSegmentData?
    
    var body: some View {
        HStack() {
            Text(segmentData?.segment.rawValue ?? "")
                .font(.headline)
                .padding(.leading, 10)
            Spacer()
            
            Text("\(segmentData?.population ?? 0.0, specifier: "%.0f")")
                .padding(.leading, 10)
                .padding(.trailing, 10)
            
        }
    }
}

#Preview {
    SegmentDataView(segmentData: NeighborhoodSegmentData(segment: Segments.BlueCollar, population: 10000 ))
}
