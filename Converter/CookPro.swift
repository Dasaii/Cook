//
//  CookPro.swift
//  Converter
//
//  Created by David Stribling on 31/05/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import SwiftUI

struct CookPro: View {
    
    @EnvironmentObject var state: ConverterModelView
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Cook Pro")
                .font(.largeTitle).bold()
            
            Button(action: {
                
            }) {
                Text("Buy now!!!!")
            }

        }
        .onAppear {
            
        }
    }
    
}

struct CookPro_Previews: PreviewProvider {
    static var previews: some View {
        CookPro()
    }
}
