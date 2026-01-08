import Foundation

// Вспомогательная функция для создания двуязычных продуктов
func createDairyProduct(
    nameRu: String,
    nameEn: String,
    glycemicIndex: Int,
    descriptionRu: String,
    descriptionEn: String,
    emoji: String,
    breadUnits: Double,
    servingSizeRu: String,
    servingSizeEn: String,
    category: DairyCategory
) -> DairyProduct {
    DairyProduct(
        nameRu: nameRu,
        nameEn: nameEn,
        glycemicIndex: glycemicIndex,
        descriptionRu: descriptionRu,
        descriptionEn: descriptionEn,
        emoji: emoji,
        breadUnits: breadUnits,
        servingSizeRu: servingSizeRu,
        servingSizeEn: servingSizeEn,
        category: category
    )
}

// Функция для быстрого создания всех продуктов
func createAllDairyProducts() -> [DairyProduct] {
    var products: [DairyProduct] = []
    
    // МОЛОКО
    products.append(contentsOf: [
        createDairyProduct(nameRu: "Молоко коровье цельное 3,2%", nameEn: "Whole Cow's Milk 3.2%", glycemicIndex: 30, descriptionRu: "Источник кальция и белка", descriptionEn: "Source of calcium and protein", emoji: "🥛", breadUnits: 0.47, servingSizeRu: "200 мл", servingSizeEn: "200 ml", category: .milk),
        createDairyProduct(nameRu: "Молоко обезжиренное 0,5%", nameEn: "Skim Milk 0.5%", glycemicIndex: 32, descriptionRu: "Низкокалорийное", descriptionEn: "Low calorie", emoji: "🥛", breadUnits: 0.48, servingSizeRu: "200 мл", servingSizeEn: "200 ml", category: .milk),
        createDairyProduct(nameRu: "Молоко топленое 4%", nameEn: "Baked Milk 4%", glycemicIndex: 30, descriptionRu: "Особый вкус и аромат", descriptionEn: "Special taste and aroma", emoji: "🥛", breadUnits: 0.47, servingSizeRu: "200 мл", servingSizeEn: "200 ml", category: .milk),
        createDairyProduct(nameRu: "Молоко козье", nameEn: "Goat Milk", glycemicIndex: 30, descriptionRu: "Легко усваивается", descriptionEn: "Easy to digest", emoji: "🥛", breadUnits: 0.45, servingSizeRu: "200 мл", servingSizeEn: "200 ml", category: .milk),
        createDairyProduct(nameRu: "Молоко овечье", nameEn: "Sheep Milk", glycemicIndex: 30, descriptionRu: "Богато жирами", descriptionEn: "Rich in fats", emoji: "🥛", breadUnits: 0.46, servingSizeRu: "200 мл", servingSizeEn: "200 ml", category: .milk),
        createDairyProduct(nameRu: "Молоко соевое", nameEn: "Soy Milk", glycemicIndex: 34, descriptionRu: "Растительная альтернатива", descriptionEn: "Plant-based alternative", emoji: "🥛", breadUnits: 0.3, servingSizeRu: "200 мл", servingSizeEn: "200 ml", category: .milk),
        createDairyProduct(nameRu: "Молоко миндальное", nameEn: "Almond Milk", glycemicIndex: 25, descriptionRu: "Низкий ГИ", descriptionEn: "Low GI", emoji: "🥛", breadUnits: 0.2, servingSizeRu: "200 мл", servingSizeEn: "200 ml", category: .milk),
        createDairyProduct(nameRu: "Молоко кокосовое", nameEn: "Coconut Milk", glycemicIndex: 40, descriptionRu: "Экзотический вкус", descriptionEn: "Exotic taste", emoji: "🥛", breadUnits: 0.3, servingSizeRu: "200 мл", servingSizeEn: "200 ml", category: .milk),
        createDairyProduct(nameRu: "Молоко овсяное", nameEn: "Oat Milk", glycemicIndex: 69, descriptionRu: "Растительное", descriptionEn: "Plant-based", emoji: "🥛", breadUnits: 0.65, servingSizeRu: "200 мл", servingSizeEn: "200 ml", category: .milk),
        createDairyProduct(nameRu: "Молоко рисовое", nameEn: "Rice Milk", glycemicIndex: 86, descriptionRu: "Высокий ГИ", descriptionEn: "High GI", emoji: "🥛", breadUnits: 0.9, servingSizeRu: "200 мл", servingSizeEn: "200 ml", category: .milk)
    ])
    
    // МОЛОЧНЫЕ ПРОДУКТЫ
    products.append(contentsOf: [
        createDairyProduct(nameRu: "Кефир 1%", nameEn: "Kefir 1%", glycemicIndex: 25, descriptionRu: "Улучшает пищеварение", descriptionEn: "Improves digestion", emoji: "🥤", breadUnits: 0.4, servingSizeRu: "200 мл", servingSizeEn: "200 ml", category: .dairyProducts),
        createDairyProduct(nameRu: "Йогурт натуральный 1,5%", nameEn: "Natural Yogurt 1.5%", glycemicIndex: 35, descriptionRu: "Пробиотики и белок", descriptionEn: "Probiotics and protein", emoji: "🥛", breadUnits: 0.6, servingSizeRu: "150 г", servingSizeEn: "150 g", category: .dairyProducts),
        createDairyProduct(nameRu: "Творог 0%", nameEn: "Cottage Cheese 0%", glycemicIndex: 30, descriptionRu: "Обезжиренный", descriptionEn: "Fat-free", emoji: "🧀", breadUnits: 0.18, servingSizeRu: "100 г", servingSizeEn: "100 g", category: .dairyProducts),
        createDairyProduct(nameRu: "Сметана 20%", nameEn: "Sour Cream 20%", glycemicIndex: 10, descriptionRu: "Классическая", descriptionEn: "Classic", emoji: "🥛", breadUnits: 0.3, servingSizeRu: "100 г", servingSizeEn: "100 g", category: .dairyProducts),
        createDairyProduct(nameRu: "Сыр моцарелла", nameEn: "Mozzarella Cheese", glycemicIndex: 0, descriptionRu: "Мягкий итальянский", descriptionEn: "Soft Italian", emoji: "🧀", breadUnits: 0.03, servingSizeRu: "50 г", servingSizeEn: "50 g", category: .dairyProducts)
    ])
    
    // МОРОЖЕНОЕ
    products.append(contentsOf: [
        createDairyProduct(nameRu: "Мороженое пломбир", nameEn: "Ice Cream Plombir", glycemicIndex: 60, descriptionRu: "Классическое", descriptionEn: "Classic", emoji: "🍦", breadUnits: 2.0, servingSizeRu: "100 г", servingSizeEn: "100 g", category: .iceCream),
        createDairyProduct(nameRu: "Мороженое молочное", nameEn: "Milk Ice Cream", glycemicIndex: 60, descriptionRu: "Менее жирное", descriptionEn: "Less fatty", emoji: "🍦", breadUnits: 2.2, servingSizeRu: "100 г", servingSizeEn: "100 g", category: .iceCream),
        createDairyProduct(nameRu: "Мороженое ванильное", nameEn: "Vanilla Ice Cream", glycemicIndex: 60, descriptionRu: "С ванилью", descriptionEn: "With vanilla", emoji: "🍦", breadUnits: 2.0, servingSizeRu: "100 г", servingSizeEn: "100 g", category: .iceCream),
        createDairyProduct(nameRu: "Мороженое шоколадное", nameEn: "Chocolate Ice Cream", glycemicIndex: 60, descriptionRu: "Шоколадный вкус", descriptionEn: "Chocolate flavor", emoji: "🍫", breadUnits: 2.4, servingSizeRu: "100 г", servingSizeEn: "100 g", category: .iceCream),
        createDairyProduct(nameRu: "Мороженое фруктовый лед", nameEn: "Fruit Ice", glycemicIndex: 55, descriptionRu: "Без молока", descriptionEn: "Dairy-free", emoji: "🍧", breadUnits: 2.3, servingSizeRu: "100 г", servingSizeEn: "100 g", category: .iceCream)
    ])
    
    return products
}
