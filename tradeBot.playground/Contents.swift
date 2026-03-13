import Foundation

var balance: Double = 0.0

let currencyName = "RUB/USD"

let minPrice: Double = 10.0
let maxPrice: Double = 100.0

let buyThreshold: Double = 40.0   // ниже — покупаем
let sellThreshold: Double = 80.0  // выше — продаём

// колво тиков
let ticksCount = 30

for _ in 1...ticksCount {
    let currentPrice = Double.random(in: minPrice...maxPrice)
    let currentPriceString = String(format: "%.2f", currentPrice)

    if currentPrice < buyThreshold {
        // покупка
        print("\(currentPriceString) \(currencyName) - покупка")

        // сразу "закрываем" сделку по другой случайной цене
        let closePrice = Double.random(in: minPrice...maxPrice)
        let income = closePrice - currentPrice   // после покупки выгодно, если цена выросла

        let closePriceString = String(format: "%.2f", closePrice)
        let incomeString = String(format: "%.2f", income)

        balance += income

        print("buy FROM = \(currentPriceString) -> TO = \(closePriceString), INCOME = \(incomeString)")
    } else if currentPrice > sellThreshold {
        // продажа
        print("\(currentPriceString) \(currencyName) - sell")

        // сразу "закрываем" сделку по другой случайной цене
        let closePrice = Double.random(in: minPrice...maxPrice)
        let income = currentPrice - closePrice   // после продажи выгодно, если цена упала

        let closePriceString = String(format: "%.2f", closePrice)
        let incomeString = String(format: "%.2f", income)

        balance += income

        print("sell FROM = \(currentPriceString) -> TO = \(closePriceString), INCOME = \(incomeString)")
    } else {
        // игнорируем
        print("\(currentPriceString) \(currencyName) - ignore")
    }
}

// Итоговый баланс
let finalBalanceString = String(format: "%.2f", balance)
print("final BALANCE = \(finalBalanceString)")


