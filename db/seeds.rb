Like.destroy_all
Review.destroy_all
Recipe.destroy_all
Restaurant.destroy_all
User.destroy_all

nastya = User.create!(name: "Nastya")
valera  = User.create!(name: "Valera")


pizza  = Recipe.create!(title: "Pizza Margherita", user: nastya)
burger = Recipe.create!(title: "Cheeseburger", user: valera)


italian_house = Restaurant.create!(name: "Italian House")
burger_city   = Restaurant.create!(name: "Burger City")

pizza.reviews.create!(body: "Лучшая пицца!", rating: 5, user: valera)
burger.reviews.create!(body: "Очень сочный бургер!", rating: 4, user: nastya)
italian_house.reviews.create!(body: "Отличная атмосфера!", rating: 5, user: nastya)
burger_city.reviews.create!(body: "Классные бургеры!", rating: 4, user: valera)

pizza.likes.create!(user: valera)
burger.likes.create!(user: nastya)
italian_house.likes.create!(user: nastya)
burger_city.likes.create!(user: valera)

Review.all.each { |r| puts r.summary }

Like.all.each { |l| puts l.summary }

puts nastya.all_recipes_summary
