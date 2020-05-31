//
//  IngredientsList.swift
//  Converter
//
//  Created by David Stribling on 10/05/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import SwiftUI

struct IngredientsList: View {
    
    @EnvironmentObject var state: ConverterModelView

    var ingredients = ingredientData
    //@State var unitColor: UIColor = #colorLiteral(red: 0.8078431487, green: 0.02745098062, blue: 0.3333333433, alpha: 1)
    
    //@State var unitColor = Color(.blue)
    
    @Environment(\.presentationMode) var presentationMode

    
    var body: some View {
        
            NavigationView {
                List {
                    ForEach(0..<self.ingredients.count, id: \.self) { index in
                        
                        Button(action: {
                            self.state.currentIngredient = index
                            self.presentationMode.wrappedValue.dismiss()
                        }) {
                            
                            HStack(spacing: 20) {
                                Text("\(self.ingredients[index].emoji)")
                                    .frame(width: 40, height: 40)
                                    .background(Color(.systemGray5))
                                    .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
                                    .font(.title)
                                Text("\(self.ingredients[index].title)")
                                    .font(.system(.body, design: .rounded))
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                Spacer()
                                
                                if (index == self.state.currentIngredient) {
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
                .navigationBarTitle("Choose ingredient")
                .onAppear {
                    //self.unitColor = self.state.colours[self.state.activeIndex]
                }
            }
            

        
    }
}


struct IngredientsList_Previews: PreviewProvider {
    static var previews: some View {
        IngredientsList().environmentObject(ConverterModelView())
    }
}
