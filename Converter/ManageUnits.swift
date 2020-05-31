//
//  ManageUnits.swift
//  Converter
//
//  Created by David Stribling on 17/05/2020.
//  Copyright © 2020 David Stribling. All rights reserved.
//

import SwiftUI

struct ManageUnits: View {
    
    @EnvironmentObject var state: ConverterModelView
    @State private var isEditable = false
    
    var body: some View {
        

                List {
                    ForEach(0..<self.state.units2.count, id: \.self) { index in
                        
                        HStack (spacing: 15) {
                            ZStack {
                                Rectangle()
                                    .frame(width: 40, height: 40)
                                    .foregroundColor(self.state.colourSets[self.state.currentColourSet].colours[index % self.state.colourSets[self.state.currentColourSet].colours.count])
                                    .clipShape(RoundedRectangle(cornerRadius: 15 , style: .continuous))
                                
                                Text(self.state.units2[index].title)
                                    .font(.system(size: 17, design: .rounded))
                                    .foregroundColor(.white)
                            }
                            
                            Text(self.state.units2[index].displayText)
                                .font(.system(size: 17, weight: .regular, design: .rounded))
                            
                            
                        }
                        .frame(height:40)
                        
                        
                    }
                    .onDelete() { index in
                       // self.state.unitsOff.append(self.state.units2.remove(at: index.first!))
                        if(self.state.units2.count > 1) {
                        let unit = self.state.units2.remove(at: index.first!)
                        self.state.unitsAll[unit.id].show = false
                        self.state.unitsOff.append(unit)
                        
                        //unit.show = false
                        }
                    }
                    .onMove { (source: IndexSet, destination: Int) in
                        self.state.units2.move(fromOffsets: source, toOffset: destination)
                    }
                    
//                    if(!state.unitsOff.isEmpty) {
//                        NavigationLink(destination: AddUnit()) {
//                            HStack (spacing: 20) {
//                                ZStack {
//                                    Rectangle()
//                                        .frame(width: 50, height: 50)
//                                        .foregroundColor(Color(.systemGray5))
//                                        .clipShape(RoundedRectangle(cornerRadius: 20 , style: .continuous))
//                                    
//                                    Text("+")
//                                        .font(.system(size: 20, weight: .bold, design: .rounded))
//                                        .foregroundColor(.gray)
//                                }
//                                
//                                Text("add unit")
//                                    .font(.system(size: 20, weight: .bold, design: .rounded))
//                                    .foregroundColor(.gray)
//                                
//                                
//                            }
//                        }
//                    }
                    
                    
                }
               .environment(\.editMode, isEditable ? .constant(.active) : .constant(.inactive))
                .navigationBarTitle(Text("Manage units").font(.system(.largeTitle, design: .rounded)))
                .onAppear {
                    self.isEditable = true
                }
                .onDisappear {
                    self.isEditable = false
                  }
                //.navigationBarItems(trailing: EditButton())
                
            
        
    }
    
}

struct ManageUnits_Previews: PreviewProvider {
    static var previews: some View {
        ManageUnits().environmentObject(ConverterModelView())
    }
}
