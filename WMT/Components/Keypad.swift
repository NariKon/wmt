//
//  KeypadView.swift
//  WMT
//
//  Created by Nariaki Kon on 2025/09/17.
//

import SwiftUI

struct NumberPadButtonStyle: ButtonStyle {
    var buttonSize: CGFloat = 90
    
    func makeBody(configuration: Self.Configuration) -> some View {
        configuration.label
            .font(.system(size: 35).bold())
            .frame(width: buttonSize, height: buttonSize)
            .background(Color.accent)
            .foregroundColor(Color.white)
            .cornerRadius(10)
            .shadow(color: Color.black.opacity(0.2), radius: 5)
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .animation(.easeIn(duration: 0.1), value: 1)
    }
}


struct Keypad: View {
    @Binding var input: [Int]
    
    var spacing: CGFloat = 20
    var buttonSize: CGFloat = 90
    
    var body: some View {
        VStack(spacing: spacing) {
//            Text("\(input)")
            ForEach((0...2).reversed(), id: \.self) { row in
                HStack(spacing: 20) {
                    ForEach(1...3, id: \.self) { column in
                        Button("\(3 * row + column)") {
                            input.append(3 * row + column)
                        }
                    }
                }
            }
            
            HStack(spacing: spacing) {
                Button {
                    input.removeAll()
                } label: {
                    Image(systemName: "clear.fill")
                }

                Button("0") {
                    input.append(0)
                }
                
                Button {
                    input.removeLast()
                } label: {
                    Image(systemName: "delete.left.fill")
                }
            }
        }
        .buttonStyle(NumberPadButtonStyle(buttonSize: buttonSize))
    }
}

#Preview {
    @Previewable @State var sampleInput = [1,2,3]
    Keypad(input: $sampleInput)
}
