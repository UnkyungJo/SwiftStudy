//
//  ContentView.swift
//  contextMenu
//
//  Created by 조운경 on 8/18/25.
//

import SwiftUI

struct ContentView: View {
    @State private var showMap = false
    
    var options = ["옵션1", "옵션2", "옵션3", "옵션4"]
    @State private var selectionOption = 0
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .contextMenu {
            Button {
                print("좋아요")
            } label: {
                Label("Add to Favorites", systemImage: "heart")
            }
            Toggle("지도 켜기", isOn: $showMap)
            Picker("Select Choice", selection: $selectionOption) {
              ForEach(0 ..< options.count) {
                Text(options[$0])
              }
            }
        }
        
        if showMap {
            Text("지도")
        }
        
        Text(options[selectionOption])
    }
}

#Preview {
    ContentView()
}
