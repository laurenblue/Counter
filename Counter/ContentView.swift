//
//  ContentView.swift
//  Counter
//
//  Created by Sofia Noelle on 01.02.26.
//

import SwiftUI

struct ContentView: View {
    @State private var count = 0
    
    @State private var history = "История изменений:"
    
    private var timestamp: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
        return formatter.string(from: Date())
    }
    
    var body: some View {
        VStack {
            Text("\(count)")
                .padding()
                .font(.system(size: 110))
                .bold()
            
            HStack {

                Button("-") {
                    if count > 0 {
                        count -= 1
                        history += "\n[\(timestamp)]: значение изменено на -1"
                    } else {
                        history += "\n[\(timestamp)]: попытка уменьшить значение счётчика ниже 0"
                    }
                }
                    .buttonStyle(CounterButtonStyle(buttonColor: .blue))
                
                Button("Сброс") {
                    count = 0
                    history += "\n[\(timestamp)]: значение сброшено"
                }
                    .buttonStyle(CounterButtonStyle(buttonColor: .gray))

                Button("+") {
                    count += 1
                    history += "\n[\(timestamp)]: значение изменено на +1"
                }
                    .buttonStyle(CounterButtonStyle(buttonColor: .red))
            }
            
            VStack(alignment: .leading) {
                            ScrollView {
                                Text(history)
                                    .font(.system(.body, design: .monospaced))
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding()
                            }
                            .background(Color(.secondarySystemBackground))
                            .cornerRadius(10)
                        }
                        .padding()
        }
    }
}

struct CounterButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) var isEnabled
    let buttonColor: Color
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.title)
            .bold()
            .padding()
            .background(buttonColor)
            .cornerRadius(10)
    }
}

#Preview {
    ContentView()
}
