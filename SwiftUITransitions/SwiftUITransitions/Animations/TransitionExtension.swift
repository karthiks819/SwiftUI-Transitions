//
//  TransitionExtension.swift
//  DataBinding
//
//  Created by Karthik Solleti on 13/12/25.
//

import SwiftUI

extension AnyTransition {
   static var rotateAndScaleTranisition: AnyTransition {
        AnyTransition
            .modifier(
                active: RotateAndScaleModifier(
                    angle: 90,
                    opacity: 0,
                    scale: 0.1
                ),
                identity: RotateAndScaleModifier(
                    angle: 0,
                    opacity: 1,
                    scale: 1
                )
            )
    }
    
    static var flipTransition: AnyTransition {
        AnyTransition
            .modifier(
                active: FlipTransitionModifier(
                    angle: -90,
                    opacity: 0
                ),
                identity: FlipTransitionModifier(
                    angle: 0,
                    opacity: 1
                )
            )
    }
    
    static var scaleAndBlurTransition: AnyTransition {
        AnyTransition
            .modifier(
                active: ScaleAndBlurTransitionModifier(scale: 0.1, opacity: 0, radius: 10),
                identity: ScaleAndBlurTransitionModifier(scale: 1, opacity: 1, radius: 0)
            )
    }
}


struct RotateAndScaleModifier: ViewModifier {
    let angle: Double
    let opacity: Double
    let scale: Double
    
    func body(content: Content) -> some View {
        content
            .rotationEffect(Angle(degrees: angle))
            .scaleEffect(scale)
            .opacity(opacity)
    }
}

struct FlipTransitionModifier: ViewModifier {
    let angle: Double
    let opacity : Double
    func body(content: Content) -> some View {
        content
            .rotation3DEffect(Angle(degrees: angle), axis: (x: 1, y: 0, z: 0))
            .opacity(opacity)
    }
}


struct ScaleAndBlurTransitionModifier: ViewModifier {
    let scale: Double
    let opacity : Double
    let radius: CGFloat
    
    func body(content: Content) -> some View {
        content
            .scaleEffect(scale)
            .blur(radius: radius, opaque: false)
    }
}
