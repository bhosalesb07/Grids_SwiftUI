//
//  ContentView.swift
//  Grids_SwiftUI
//
//  Created by Mac on 29/10/25.
//

import SwiftUI

struct ContentView: View {
    
    
    /*
     Normal grid is used for small data
     Lazy grids is used for large and dynamic data
     Three types of lazy grid views
     1. Fixed
     2. Flexible
     3. Adaptive
    */
    
    let FixedColumn = [
        GridItem(.fixed(10)),
        GridItem(.fixed(40)),
        GridItem(.fixed(80))
    ]
    
    let FlexibleColumn = [
        GridItem(.flexible(minimum: 10, maximum: 20)),
        GridItem(.flexible(minimum: 40, maximum: 50)),
        GridItem(.adaptive(minimum: 10,maximum: 100))
    ]
    var body: some View {
        VStack {
            
            Grid {
                GridRow {
                    Text("Test 1")
                    Text("Test 2")
                    Text("Test 3")
                }
            }
            
            LazyVGrid(columns: FixedColumn) {
                Color.red
                    .frame(height: 50)
                Color.green
                Color.yellow
            }
            LazyVGrid(columns: FlexibleColumn) {
                Color.red
                Color.green
                Color.yellow
            }
        }
        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
