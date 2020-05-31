//
//  AddUnitDirect.swift
//  Converter
//
//  Created by David Stribling on 19/05/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import SwiftUI

struct AddUnitDirect: View {
    
    @EnvironmentObject var state: ConverterModelView
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @State var units3 = [Unit]()
    
    var body: some View {
    
        NavigationView {
            VStack {
                List {
                    
                    ForEach(0..<self.state.unitsOff.count, id: \.self) { index in
                        
                        Button(action: {
                            self.presentationMode.wrappedValue.dismiss()
                            self.units3.append(self.state.unitsOff[index])
                            self.state.unitsAll[self.state.unitsOff[index].id].show = true
                            self.state.unitsOff.remove(at: index)
                            
                        }) {
                            HStack (spacing: 20) {
                                ZStack {
                                    Rectangle()
                                        .frame(width: 40, height: 40)
                                        .foregroundColor(self.state.colourSets[self.state.currentColourSet].colours[index % self.state.colourSets[self.state.currentColourSet].colours.count])
                                        .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
                                    
                                    Text(self.state.unitsOff[index].title)
                                        .font(.system(.body, design: .rounded))
                                        .foregroundColor(.white)
                                }
                                
                                Text(self.state.unitsOff[index].displayText)
                                    .font(.system(.body, design: .rounded))
                                
                                
                            }.frame(height: 40)
                        }
                        
                        
                    }
                }
                .navigationBarTitle(Text("Add unit").font(.system(.largeTitle, design: .rounded)))
            } .onAppear {
                self.units3 = self.state.units2
               }
               .onDisappear {
                self.state.units2 = self.units3
                self.state.RefreshUnits()
                self.state.UpdateValues()
                AppStoreReviewManager.requestReviewIfAppropriate()
            }
        }
        
        
    }
  
}

struct AddUnitDirect_Previews: PreviewProvider {
    static var previews: some View {
        AddUnitDirect().environmentObject(ConverterModelView())
        
    }
}
