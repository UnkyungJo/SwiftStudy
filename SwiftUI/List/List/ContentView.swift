//
//  ContentView.swift
//  List
//
//  Created by 조운경 on 8/17/25.
//

import SwiftUI

struct ContentView: View {
    struct Ocean: Identifiable {
        let name: String
        let id = UUID()
    }


    private var oceans = [
        Ocean(name: "Pacific"),
        Ocean(name: "Atlantic"),
        Ocean(name: "Indian"),
        Ocean(name: "Southern"),
        Ocean(name: "Arctic")
    ]
    
    var body: some View {
        List(oceans) {
            Text($0.name)
        }
    }
}

#Preview {
    ContentView()
}
