//
//  DarkModeList.swift
//  Converter
//
//  Created by David Stribling on 10/05/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import SwiftUI

struct DarkModeList: View {
    
    @EnvironmentObject var state: ConverterModelView
    
    @Environment(\.presentationMode) var presentationMode

    
    var body: some View {
        
                List {
                        
                        Button(action: {
                            self.state.darkmode = "Automatic"
                            self.presentationMode.wrappedValue.dismiss()
                        }) {
                            
                            HStack(spacing: 20) {
                                Text("🌓")
                                    .frame(width: 40, height: 40)
                                    .background(Color(.systemGray5))
                                    .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
                                    .font(.title)
                                Text("Automatic")
                                    .font(.system(.body, design: .rounded))
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .foregroundColor(Color(.label))
                                Spacer()
                                
                                if (self.state.darkmode == "Automatic") {
                                    Image(systemName: "checkmark")
                                    .font(.system(size: 22, weight: .heavy))
                                        .foregroundColor(self.state.colourSets[self.state.currentColourSet].colours[self.state.activeIndex % self.state.colourSets[self.state.currentColourSet].colours.count])
                                }
                                
                            }
                            .frame(height:40)
                            .background(Color(.white).opacity(0.0001))
                            
                        }
                    
                    Button(action: {
                                               self.state.darkmode = "Dark"
                                               self.presentationMode.wrappedValue.dismiss()
                                           }) {
                                               
                                               HStack(spacing: 20) {
                                                   Text("🌚")
                                                       .frame(width: 40, height: 40)
                                                       .background(Color(.systemGray5))
                                                       .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
                                                       .font(.title)
                                                   Text("Dark")
                                                       .font(.system(.body, design: .rounded))
                                                       .frame(maxWidth: .infinity, alignment: .leading)
                                                       .foregroundColor(Color(.label))
                                                   Spacer()
                                                   
                                                   if (self.state.darkmode == "Dark") {
                                                       Image(systemName: "checkmark")
                                                       .font(.system(size: 22, weight: .heavy))
                                                           .foregroundColor(self.state.colourSets[self.state.currentColourSet].colours[self.state.activeIndex % self.state.colourSets[self.state.currentColourSet].colours.count])
                                                   }
                                                   
                                               }
                                               .frame(height:40)
                                               .background(Color(.white).opacity(0.0001))
                                               
                                           }
                    
                    Button(action: {
                                               self.state.darkmode = "Light"
                                               self.presentationMode.wrappedValue.dismiss()
                                           }) {
                                               
                                               HStack(spacing: 20) {
                                                   Text("🌝")
                                                       .frame(width: 40, height: 40)
                                                       .background(Color(.systemGray5))
                                                       .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
                                                       .font(.title)
                                                   Text("Light")
                                                       .font(.system(.body, design: .rounded))
                                                       .frame(maxWidth: .infinity, alignment: .leading)
                                                       .foregroundColor(Color(.label))
                                                   Spacer()
                                                   
                                                   if (self.state.darkmode == "Light") {
                                                       Image(systemName: "checkmark")
                                                       .font(.system(size: 22, weight: .heavy))
                                                           .foregroundColor(self.state.colourSets[self.state.currentColourSet].colours[self.state.activeIndex % self.state.colourSets[self.state.currentColourSet].colours.count])
                                                   }
                                                   
                                               }
                                               .frame(height:40)
                                               .background(Color(.white).opacity(0.0001))
                                               
                                           }
                        
                        
                        
                    
                }
                .navigationBarTitle("Dark mode")
                
            
            

        
    }
}


struct DarkModeList_Previews: PreviewProvider {
    static var previews: some View {
        DarkModeList().environmentObject(ConverterModelView())
    }
}
