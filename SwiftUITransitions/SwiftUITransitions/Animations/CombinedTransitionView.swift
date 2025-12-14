//
//  CombinedTransitionView.swift
//  DataBinding
//
//  Created by Karthik Solleti on 13/12/25.
//


import SwiftUI

@available(iOS 16.0, *)
struct CombinedTransitionView: View {
    @State var show: Bool = false
    
    var body: some View {
        ZStack {
            MeshBackgroundView()
            VStack {
                Spacer()
                if show {
                    Circle()
                        .fill(Color.indigo.gradient)
                        .frame(width: 200, height: 200)
                        .transition(
                            .move(edge: .bottom)
                            .combined(with: .opacity)
                            .combined(with: .scale)
                        )
                }
                Spacer()
                Button {
                    withAnimation {
                        show.toggle()
                    }
                   
                } label: {
                    Text(show ? "hide" : "show")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.black.opacity(0.8))
                }
                .buttonStyle(.borderedProminent)

                
            }
            .padding()
        }
        .ignoresSafeArea()
        .navigationTitle("Combined Transition")
    }
}

#Preview {
    if #available(iOS 16.0, *) {
        CombinedTransitionView()
    }
}



