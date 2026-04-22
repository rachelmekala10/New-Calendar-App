//
//  SideMenu.swift
//  New Calendar App
//
//  Created by Rachel Mekala on 4/20/26.
//

import SwiftUI

struct SideMenu: View {
    var body: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 25){
                
                
                Rectangle()
                    .foregroundColor(.red)
                    .position(x:10 , y: 450)
                    .frame(width: 300, height: 1000)
            }
            Button(action: {
                print("")
            }) {
                Label("Themes", systemImage:"rectangle.fill")
                    .foregroundColor(Color(red: 0.212, green: 0.405, blue: 0.516))
                   
                    .scaleEffect(1.5)
                    
            }
            .position(x: 90, y: 200)
            Spacer()
        }
        
    }
}
    #Preview {
        SideMenu()
    }


