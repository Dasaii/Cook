//
//  ColourSetList.swift
//  Converter
//
//  Created by David Stribling on 10/05/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import SwiftUI

struct ColourSetList: View {
    
    @EnvironmentObject var state: ConverterModelView

    @Environment(\.presentationMode) var presentationMode

    
    var body: some View {
        
                List {
                    ForEach(0..<self.state.colourSets.count, id: \.self) { index in
                        
                        Button(action: {
                            self.state.currentColourSet = index
                            UserDefaults.standard.set(self.state.currentColourSet, forKey: "currentColourSet")
                            self.state.updateThemeColours()
                            self.presentationMode.wrappedValue.dismiss()
                        }) {
                            
                            HStack(spacing: 20) {
                                VStack(spacing: 0) {
                                    ForEach(0..<self.state.colourSets[index].colours.count, id: \.self) { index2 in
                                    Rectangle()
                                        .foregroundColor(self.state.colourSets[index].colours[index2])
                                        .frame(height: (40 / CGFloat(self.state.colourSets[index].colours.count)))
                                    }
                                }
                                    .frame(width: 40, height: 40)
                                    .background(Color(.systemGray5))
                                    .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
                                    .font(.title)
                                Text("\(self.state.colourSets[index].title)")
                                    .font(.system(.body, design: .rounded))
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .foregroundColor(Color(.label))
                                Spacer()
                                
                                if (index == self.state.currentColourSet) {
                                    Image(systemName: "checkmark")
                                    .font(.system(size: 22, weight: .heavy))
                                        .foregroundColor(self.state.colourSets[self.state.currentColourSet].colours[self.state.activeIndex % self.state.colourSets[self.state.currentColourSet].colours.count])
                                }
                                
                            }
                            .frame(height:40)
                            .background(Color(.white).opacity(0.0001))
                            
                        }
                        
                        
                        
                    }
                }
                .navigationBarTitle("Choose colours")
            
            

        
    }
}


struct ColourSetList_Previews: PreviewProvider {
    static var previews: some View {
        ColourSetList().environmentObject(ConverterModelView())
    }
}
