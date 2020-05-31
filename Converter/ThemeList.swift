//
//  ThemeList.swift
//  Converter
//
//  Created by David Stribling on 10/05/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import SwiftUI

struct ThemeList: View {
    
    @EnvironmentObject var state: ConverterModelView
    
    @Environment(\.presentationMode) var presentationMode

    
    var body: some View {
        
                List {
                    ForEach(0..<self.state.themes.count, id: \.self) { index in
                        
                        Button(action: {
                            self.state.currentTheme = index
                            UserDefaults.standard.set(self.state.currentTheme, forKey: "currentTheme")
                            self.presentationMode.wrappedValue.dismiss()
                        }) {
                            
                            HStack(spacing: 20) {
                                ZStack {
                                    Rectangle()
                                        .frame(width: 80, height: 80)
                                    .foregroundColor(self.state.colourSets[self.state.currentColourSet].colours[self.state.activeIndex % self.state.colourSets[self.state.currentColourSet].colours.count])
                                        

                                    Image(self.state.themes[index].image)
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 80, height: 80)
                                }
                                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                                .overlay(
                                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                                            .strokeBorder(Color(.systemGray5), lineWidth: 1)
                                )
                                
                                Text("\(self.state.themes[index].title)")
                                    .font(.system(.body, design: .rounded))
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .foregroundColor(Color(.label))
                                Spacer()
                                
                                if (index == self.state.currentTheme) {
                                    Image(systemName: "checkmark")
                                    .font(.system(size: 22, weight: .heavy))
                                        .foregroundColor(self.state.colourSets[self.state.currentColourSet].colours[self.state.activeIndex % self.state.colourSets[self.state.currentColourSet].colours.count])
                                }
                                
                            }
                            //.frame(height:150)
                            .background(Color(.white).opacity(0.0001))
                            
                        }
                        
                        
                        
                    }
                }
                .navigationBarTitle("Choose theme")
                
            
            

        
    }
}


struct ThemeList_Previews: PreviewProvider {
    static var previews: some View {
        ThemeList().environmentObject(ConverterModelView())
    }
}
