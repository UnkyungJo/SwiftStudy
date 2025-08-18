//
//  SelectionView.swift
//  List
//
//  Created by 조운경 on 8/17/25.
//

import SwiftUI

struct SelectionView: View {
    struct Ocean: Identifiable, Hashable {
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
    
    @State private var multiSelection = Set<String>()
    @State private var isOn = false
    
    var body: some View {
        NavigationView {
            List(oceans, selection: $multiSelection) {
                Text($0.name)
            }
            .navigationTitle("Oceans")
            .refreshable {
                await getSomeData()
            }
            .toolbar { EditButton() }
        }
        Text("\(multiSelection.count) selections")
    }
    
    func getSomeData() async {
      await Task.sleep(3_000_000_000) // 3seconds
      isOn.toggle()
    }
}

#Preview {
    SelectionView()
}
