//
//  AnimationsView.swift
//  DataBinding
//
//  Created by Karthik Solleti on 13/12/25.
//

import SwiftUI

@available(iOS 16.0, *)
struct AnimationsView: View {
    var body: some View {
        NavigationStack {
            Form {
                Section("Built in Transitions") {
                    NavigationLink("Move Transition") {
                        MoveTransitionView()
                            .navigationTitle("MoveTransitionView")
                    }
                    
                    
                    NavigationLink("Slide Transition") {
                        SlideTransitionView()
                    }
                    
                    NavigationLink("Symmetric Transition") {
                        ASymmetricTransitionView()
                    }
                    
                    NavigationLink("Combined Transition") {
                        CombinedTransitionView()
                    }
                }
                
                Section("Custom Transitions") {
                    NavigationLink("Rotating And Scale") {
                        RotateAndScaleTransitionView()
                    }
                    
                    NavigationLink("Flip TransitionView") {
                        FlipTransitionView()
                    }
                    
                    NavigationLink("Scale And Blur") {
                        ScaleAndBlurTransitionView()
                    }
                }
            }
            .navigationTitle("Transitions")
        }
        
    }
}

#Preview {
    if #available(iOS 16.0, *) {
        AnimationsView()
    } else {
        // Fallback on earlier versions
    }
}
