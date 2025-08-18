//
//  ContentView.swift
//  OutlineGroup
//
//  Created by 조운경 on 8/17/25.
//

import SwiftUI

struct FileItem: Hashable, Identifiable, CustomStringConvertible {
    var id: Self { self }
    var name: String
    var children: [FileItem]? = nil
    var description: String {
        switch children {
        case nil:
            return "📄 \(name)"
        case .some(let children):
            return children.isEmpty ? "📂 \(name)" : "📁 \(name)"
        }
    }
}

struct ContentView: View {
    let data =
    FileItem(name: "users", children:
        [FileItem(name: "gyeong", children:
          [FileItem(name: "Photos", children:
            [FileItem(name: "photo001.jpg"),
             FileItem(name: "photo002.jpg")]),
           FileItem(name: "Movies", children:
             [FileItem(name: "movie001.mp4")]),
              FileItem(name: "Documents", children: [])
          ]),
         FileItem(name: "new_user", children:
           [FileItem(name: "Documents", children: [])
           ])
        ])
    
    var body: some View {
        OutlineGroup(data, children: \.children) { item in
            Text("\(item.description)")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
