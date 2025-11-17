//
//  ContentView.swift
//  FruitShop
//
//  Created by Omkar Vijay Bagade on 17/11/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            Color.black.opacity(0.8).ignoresSafeArea()
            VStack {
                Header()
                ProductOfferCard()
                CategoryTextHeader()
                ProductList()
                Spacer()
                BottomTabBar()
            }.padding()
        }
    }
    
    @ViewBuilder
    private func Header() -> some View {
        HStack {
            Button(action: {}) {
                Image(systemName: "menucard")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(.white)
                    .frame(width: 30, height: 30)
            }
            Spacer()
            Button(action: {}) {
                Image(systemName: "cart")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(.white)
                    .frame(width: 30, height: 30)
            }
            Button(action: {}) {
                Image(systemName: "person.crop.circle")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(.white)
                    .frame(width: 30, height: 30)
            }
            
        }
    }
    
    @ViewBuilder
    private func ProductOfferCard() -> some View {
        Button(
            action: {},
            label: {
                RoundedRectangle(cornerRadius: 10.0)
                    .frame(height: 210)
                    .overlay {
                        ZStack {
                            Image("kiwi")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .offset(CGSize(width: 100, height: 50))
                            HStack {
                                VStack(alignment: .listRowSeparatorLeading) {
                                    Text("O F F E R")
                                        .foregroundStyle(Color.green)
                                    Text("Flat 40% off")
                                        .foregroundStyle(Color.white)
                                        .font(.title)
                                    Text(
                                        "In honor to Mother Earth and all the wonderful fruits of the world, special offer"
                                    )
                                    .foregroundStyle(Color.white)
                                    .font(.caption)
                                    .frame(width: 150)
                                    Button(action: {}) {
                                        RoundedRectangle(cornerRadius: 10.0)
                                            .frame(width: 120, height: 40)
                                            .overlay(
                                                Text("View Offers")
                                                    .foregroundStyle(.black)
                                            )
                                            .foregroundStyle(.green)
                                    }
                                }
                                Spacer()
                            }.padding()
                        }
                    }
                    .clipped()
                    .shadow(radius: 10)
                    .padding(.top, 20)
            }
        )
        .foregroundStyle(Color.black)
    }
    
    @ViewBuilder
    private func CategoryTextHeader() -> some View {
        HStack {
            Text("Fruits")
                .foregroundStyle(.white)
                .font(.title2)
                .bold()
            Spacer()
            Text("View All")
                .foregroundStyle(.green)
                .font(.callout)
            
        }.padding(.top, 10)
    }
    
    @ViewBuilder
    private func ProductList() -> some View {
        HStack{
            ForEach(fruits, id: \.id){fruit in
                ProductCard(fruit: fruit)
            }
        }
    }
    
    @ViewBuilder
    private func ProductCard(fruit: Fruit) -> some View{
        Button(action:{}, label:{
            RoundedRectangle(cornerRadius: 0)
                .frame(height:300)
                .overlay{
                    VStack{
                        Rectangle()
                            .foregroundStyle(.white.opacity(0.4))
                            .frame(height: 150)
                            .overlay{
                                Image(fruit.imagename)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width:120)
                            }
                            .offset(CGSize(width: 0, height: -10))
                        HStack{
                            VStack(alignment: .leading,spacing: 5){
                                Text("F R U I T")
                                    .foregroundStyle(Color(.white))
                                    .font(.caption)
                                Text(fruit.name)
                                    .foregroundStyle(.white)
                                    .font(Font.system(size: 28))
                                    .bold()
                                
                                HStack{
                                    Image(systemName: "star.fill")
                                        .resizable()
                                        .foregroundStyle(.green)
                                        .frame(width: 18, height: 18)
                                    Text("(\(fruit.reviews))")
                                        .foregroundStyle(Color(.white))
                                        .bold()
                                }
                                
                                HStack{
                                    Text("$\(fruit.price)")
                                        .foregroundStyle(Color(.green))
                                        .bold()
                                    Text("per kg")
                                        .foregroundStyle(.gray)
                                        .font(.system(size: 12))
                                        .bold()
                                }
                            }.padding()
                            Spacer()
                        }
                    }
                }
                .clipShape(
                    .rect(
                        topLeadingRadius: 20,
                        bottomLeadingRadius: 10,
                        bottomTrailingRadius: 10,
                        topTrailingRadius: 80
                    )
                )
        })
        .foregroundStyle(.black)
    }
    
    @State var selectedTab = 1
    @ViewBuilder
    private func BottomTabBar() -> some View{
        ZStack{
            HStack{
                ForEach(TabItems.allCases, id: \.self){item in
                    Button{
                        selectedTab = item.rawValue
                    }label:{
                        TabItemView(
                            imageName: item.iconName,
                            title: item.title,
                            isActive: (selectedTab == item.rawValue)
                        )
                    }
                }
            }
        }
    }
    
    @ViewBuilder
    private func TabItemView(imageName:String, title:String, isActive:Bool) -> some View{
        HStack{
            Image(systemName: imageName)
                .resizable()
                .renderingMode(.template)
                .foregroundColor(isActive ? .green: .gray)
                .frame(width: 20, height:20)
            if isActive{
                Text(title)
                    .font(.system(size: 16))
                    .bold()
                    .foregroundStyle(Color.green)
            }
        }
        .frame(width: isActive ? 150 : 60, height: 60)
        .background(isActive ? .white : .clear)
        .cornerRadius(30)
    }
}

#Preview {
    ContentView()
}

struct Fruit: Identifiable {
    let id = UUID()
    var name: String
    var imagename: String
    var price: String
    var reviews: String
}
var fruits = [
    Fruit(name: "Orange", imagename: "kiwi", price: "1.29", reviews: "4.3/5"),
    Fruit(name: "Pineapple", imagename: "pineapple", price: "1.49", reviews: "4.9/5"),
]

enum TabItems: Int,CaseIterable {
    case search=0
    case home
    case cart
    
    var title: String{
        switch self {
        case .home:
            return "Home"
        case .search:
            return "Search"
        case .cart:
            return "Cart"
        }
    }
    
    var iconName: String{
        switch self {
        case .home:
            return "house"
        case .search:
            return "magnifyingglass"
        case .cart:
            return "cart"
        }
    }
    
}
