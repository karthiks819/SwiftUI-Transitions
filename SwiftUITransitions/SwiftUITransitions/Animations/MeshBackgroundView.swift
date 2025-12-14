//
//  MeshBackgroundView.swift
//  DataBinding
//
//  Created by Karthik Solleti on 13/12/25.
//

import SwiftUI

struct MeshBackgroundView: View {
    var body: some View {
        if #available(iOS 18.0, *) {
            MeshGradient(
                width: 2,
                height: 2,
                points: [
                    [0,0],
                    [0,1],
                    [1,0],
                    [1,1]
                ],
                colors: [
                    Color.blue,
                    Color.red,
                    Color.green,
                    Color.yellow
                    
                ]
            )
            .ignoresSafeArea()
            .opacity(0.7)
        } else {
            // Fallback on earlier versions
        }
    }
}

#Preview {
    MeshBackgroundView()
}
