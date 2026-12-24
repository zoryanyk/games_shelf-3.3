import Foundation

var favgames: [String] = [
    "Hitman",
    "GTA V Enhanced",
    "Minecraft",
    "Horizon Zero Dawn",
    "Steam VR Essentials Pack"
]

var ratings: [String: Int] = [
    "Hitman": 0,
    "Minecraft": 0,
    "Horizon Zero Dawn": 0
]

var isRunning: Bool = true

while isRunning {
        
print("🎮 Моя ігрова полиця")
print("1 - показати")
print("2 - додати")
print("3 - видалити")
print("4 - показати першу і останню гру")
print("5 - оцінити гру")
print("0 - вихід")

    print("Виберіть дію з меню: ")
    var Input = readLine()

    switch Input {
    case "1":
        for (index, game) in favgames.enumerated() {
            var rating: String = "без оцінки"

            if let gameRating = ratings[game] {
                rating = "\(gameRating)/10"
            }

            print("\(index + 1). \(game) - \(rating)")
        }
    case "2":
        print("Введи назву гри:")
        if let APpe = readLine() {
            favgames.append(APpe)
        }
    case "3":
        print("Яку гру за порядком ти хочеш видалити?")

        if let delor = readLine() {
            let intDelor = Int(delor) ?? 0
            favgames.remove(at: intDelor - 1)
            continue
        }
    case "4":
        print("Перша гра:", favgames.first)
        print("Остання гра:", favgames.last)
    case "5":
        print("Яку гру за порядком хочете оцінити?")
        var gameIndex: Int? = nil

        guard let input = readLine(), let index = Int(input), favgames.count >= index else {
            print("Невірний порядковий номер")
            continue
        }

        gameIndex = index

        guard let gameIndex else {
            print("Невірний порядковий номер")
            continue
        }

        let game = favgames[gameIndex - 1]
        print("Як хочеш оцінити гру \(game)?")

        guard let input = readLine(), let rating = Int(input), rating < 11, rating > 0 else {
            print("Оцінка має бути в межах від 1 до 10")
            continue
        }

        ratings[game] = rating
    case "6":
           if ratings.isEmpty {
               print("Оцінок ще немає")
               continue
           }

           var game: (name: String, rating: Int) = (name: "", rating: 0)

           for rating in ratings {
               if rating.value > game.rating {
                   game.name = rating.key
                   game.rating = rating.value
               }
           }

           print("Найкраща гра: \(game.name) - \(game.rating)/10")
    case "0":
        print("Вихід з програми")
        isRunning = false
    default:
        print("Неіснуючий пункт з меню")
    }
}


