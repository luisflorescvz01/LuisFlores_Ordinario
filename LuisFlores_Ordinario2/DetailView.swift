//
//  DetailView2.swift
//  LuisFlores_Ordinario2
//
//  Created by win603 on 01/12/25.
//

import SwiftUI
import Foundation

struct DetailView: View {
    let character: Character
    
    var body: some View {
        ScrollView {
            HStack(spacing: 20) {
                
                AsyncImage(url: URL(string: character.img ?? "")) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 300)
                            .clipped()
                    case .failure, .empty:
                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 300)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .font(.system(size: 80))
                                    .foregroundColor(.gray)
                            )
                    @unknown default:
                        EmptyView()
                    }
                }
                
                VStack(spacing: 20){
                    Text(String(character.id))
                    Text(character.name).fontWeight(.bold).underline(true)
                    
                    HStack{
                        VStack{
                            Text("Age").fontWeight(.bold)
                            Text(String(character.age ?? 0))
                        }
                        Spacer()
                        VStack{
                            Text("Race").fontWeight(.bold)
                            Text(character.race)
                        }
                    }
                }
            }.padding()
        HStack{
            Text(character.description ?? "")
        }.padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
