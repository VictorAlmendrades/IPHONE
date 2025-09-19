import SwiftUI

struct MainView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // Header con ubicación y notificación
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Miraflores")
                            .font(.headline)
                        Text("Home")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    Spacer()
                    Button(action: {
                        print("Notification tapped")
                    }) {
                        Image(systemName: "bell.badge")
                            .font(.title2)
                            .foregroundColor(.black)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 10)
                
                // Barra de búsqueda
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search", text: .constant(""))
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(15)
                .padding(.horizontal)
                
                // Banner promocional
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.green)
                        .frame(height: 150)
                    
                    HStack {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Christmas offer")
                                .font(.headline)
                                .foregroundColor(.white)
                            Text("25% OFF")
                                .font(.largeTitle)
                                .bold()
                                .foregroundColor(.white)
                            
                            Button(action: {
                                print("Shop now tapped")
                            }) {
                                Text("Shop now")
                                    .foregroundColor(.black)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 10)
                                    .background(Color.yellow)
                                    .cornerRadius(10)
                            }
                        }
                        Spacer()
                        Image("dog_offer") // 👈 Coloca tu imagen de perro en Assets con este nombre
                            .resizable()
                            .scaledToFit()
                            .frame(height: 140)
                    }
                    .padding()
                }
                .padding(.horizontal)
                
                // Categorías
                HStack {
                    Text("Categories")
                        .font(.headline)
                    Spacer()
                    Button("See all") {
                        print("See all tapped")
                    }
                    .foregroundColor(.green)
                }
                .padding(.horizontal)
                
                // Lista de categorías
                HStack(spacing: 25) {
                    CategoryItem(imageName: "cat_icon", title: "Cat")
                    CategoryItem(imageName: "dog_icon", title: "Dog")
                    CategoryItem(imageName: "bird_icon", title: "Bird")
                    CategoryItem(imageName: "fish_icon", title: "Fish")
                }
                .padding(.horizontal)
                
                Spacer()
            }
        }
    }
}

// Componente para ítems de categorías
struct CategoryItem: View {
    var imageName: String
    var title: String
    
    var body: some View {
        VStack {
            Circle()
                .fill(Color(.systemGray6))
                .frame(width: 70, height: 70)
                .overlay(
                    Image(imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 40, height: 40)
                )
            Text(title)
                .font(.subheadline)
                .foregroundColor(.black)
        }
    }
}

struct MainView_Previews: PreviewProvider {
    static var previews: some View {
        MainView()
    }
}