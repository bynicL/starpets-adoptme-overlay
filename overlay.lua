-- ============================================
--  Adopt Me Price Overlay — ПУБЛИЧНАЯ ВЕРСИЯ
--  Один файл: логика + встроенные актуальные цены
--  Игрок запускает: loadstring(game:HttpGet("URL"))()
-- ============================================
-- Ждём полной загрузки игры (иначе LocalPlayer/PlayerGui могут быть nil -> скрипт упадёт)
if not game:IsLoaded() then
    game.Loaded:Wait()
end

print("===== ADOPT ME PRICE OVERLAY (public) =====")

-- Надёжный поиск PlayerGui с ожиданием LocalPlayer при необходимости
local function get_player_gui()
    local p = game.Players.LocalPlayer
    if not p then
        game.Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
        p = game.Players.LocalPlayer
    end
    if not p then return nil end
    return p:FindFirstChild("PlayerGui")
end
local PG = get_player_gui()
local DISCORD_URL = "https://discord.gg/QsxA7ybDa"

-- ===== ВСТРОЕННЫЕ ДАННЫЕ (заполняет генератор / GitHub Actions) =====
-- Структура: ["rbxassetid://..."] = { name="...", prices={ ["default"]=цена, ... } }
-- =====BEGIN_PRICES=====
local PRICES_DATA = {
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 350.63, ["Fly"] = 907.98, ["Ride"] = 396, ["Fly|Ride"] = 481.25, ["Neon"] = 9625, ["Neon|Ride"] = 1874.51, ["Neon|Fly|Ride"] = 1967.55, ["Mega|Fly|Ride"] = 8623.59}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 425.42, ["Ride"] = 426.25, ["Fly|Ride"] = 567.43, ["Neon|Ride"] = 3222.94, ["Neon|Fly|Ride"] = 3025.08}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6876.38, ["Ride"] = 6187.5, ["Fly|Ride"] = 5814.88, ["Neon|Fly|Ride"] = 24974.93, ["Mega|Fly|Ride"] = 69594.54}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 103.13, ["Ride"] = 152.08, ["Fly|Ride"] = 317.76, ["Neon"] = 825, ["Neon|Ride"] = 1128.7, ["Neon|Fly|Ride"] = 660, ["Mega|Fly|Ride"] = 4995.72}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 716.91, ["Ride"] = 802.33, ["Fly|Ride"] = 756.24, ["Neon|Ride"] = 1650, ["Neon|Fly|Ride"] = 1860.38, ["Mega|Fly|Ride"] = 6503.19}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 8.25, ["Fly"] = 454, ["Ride"] = 34.38, ["Fly|Ride"] = 150.43, ["Neon"] = 35.75, ["Neon|Ride"] = 104.5, ["Neon|Fly|Ride"] = 122.38, ["Mega"] = 302.98, ["Mega|Ride"] = 481.25, ["Mega|Fly|Ride"] = 467.68}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.69, ["Fly"] = 34.04, ["Ride"] = 22.72, ["Fly|Ride"] = 59.13, ["Neon"] = 16.49, ["Neon|Ride"] = 53.07, ["Neon|Fly|Ride"] = 123.75, ["Mega"] = 116.88, ["Mega|Ride"] = 184, ["Mega|Fly|Ride"] = 275}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 136.98, ["Ride"] = 168.52, ["Neon"] = 631.89, ["Neon|Ride"] = 893.01, ["Neon|Fly|Ride"] = 907.76, ["Mega"] = 1967.55, ["Mega|Ride"] = 1452.41, ["Mega|Fly|Ride"] = 1446.26}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 38.7, ["Fly"] = 151.24, ["Ride"] = 44.36, ["Fly|Ride"] = 98.99, ["Neon"] = 322.73, ["Neon|Ride"] = 181.5, ["Neon|Fly|Ride"] = 242.53, ["Mega"] = 2200, ["Mega|Ride"] = 756.25, ["Mega|Fly|Ride"] = 997.4}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 21.58, ["Fly"] = 45.41, ["Ride"] = 30.03, ["Fly|Ride"] = 54.43, ["Neon"] = 212.23, ["Neon|Ride"] = 121.41, ["Neon|Fly|Ride"] = 191.13, ["Mega|Ride"] = 645.32, ["Mega|Fly|Ride"] = 612.74}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 27.5, ["Fly"] = 145.08, ["Ride"] = 53.33, ["Fly|Ride"] = 106.68, ["Neon"] = 48.36, ["Neon|Fly"] = 362.62, ["Neon|Ride"] = 220, ["Neon|Fly|Ride"] = 322.68, ["Mega|Fly|Ride"] = 982.47}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 72.65}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 392.78, ["Fly"] = 385, ["Ride"] = 414.74, ["Fly|Ride"] = 451.68, ["Neon|Fly|Ride"] = 1100, ["Mega|Ride"] = 5317.17, ["Mega|Fly|Ride"] = 5033.46}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 125.13, ["Fly"] = 181.61, ["Ride"] = 112.74, ["Fly|Ride"] = 169.23, ["Neon"] = 680.9, ["Neon|Ride"] = 621.82, ["Neon|Fly|Ride"] = 618.75, ["Mega|Fly|Ride"] = 2310.22}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.2, ["Ride"] = 78.38, ["Neon"] = 12.1, ["Neon|Ride"] = 65.83, ["Mega"] = 96.25, ["Mega|Fly|Ride"] = 399.68}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 128.01, ["Ride"] = 133.38, ["Fly|Ride"] = 174.94, ["Neon"] = 588.94, ["Neon|Fly|Ride"] = 506, ["Mega|Fly|Ride"] = 1856.24}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.2, ["Fly"] = 24.99, ["Ride"] = 16.45, ["Fly|Ride"] = 41.25, ["Neon"] = 18.8, ["Neon|Fly"] = 96.25, ["Neon|Ride"] = 65.27, ["Neon|Fly|Ride"] = 116.88, ["Mega"] = 1068.38, ["Mega|Ride"] = 297, ["Mega|Fly|Ride"] = 303.79}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 35.75, ["Ride"] = 41.25, ["Fly|Ride"] = 107.25, ["Neon"] = 156.55, ["Neon|Ride"] = 152.05, ["Neon|Fly|Ride"] = 286, ["Mega"] = 970.16, ["Mega|Ride"] = 1068.38, ["Mega|Fly|Ride"] = 836}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 44}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 55, ["Ride"] = 137.5, ["Fly|Ride"] = 756.94, ["Neon"] = 261.25, ["Neon|Fly"] = 453.94, ["Neon|Ride"] = 412.5, ["Mega|Fly|Ride"] = 1842.5}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 11.36, ["Ride"] = 30.25, ["Fly|Ride"] = 210.32, ["Neon"] = 55, ["Neon|Ride"] = 106.67, ["Neon|Fly|Ride"] = 258.63, ["Mega"] = 416.44, ["Mega|Ride"] = 497.01, ["Mega|Fly|Ride"] = 481.25}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 55, ["Fly"] = 129.35, ["Ride"] = 65.38, ["Fly|Ride"] = 145.27, ["Neon"] = 529.98, ["Neon|Ride"] = 257.5, ["Neon|Fly|Ride"] = 371.01, ["Mega"] = 1726.15, ["Mega|Ride"] = 1933.53, ["Mega|Fly|Ride"] = 959.75}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 51.48, ["Ride"] = 59.9, ["Fly|Ride"] = 197.48, ["Neon"] = 197.48, ["Neon|Fly"] = 339.32, ["Neon|Ride"] = 292.88, ["Neon|Fly|Ride"] = 226.95, ["Mega"] = 997.4, ["Mega|Ride"] = 4538.74, ["Mega|Fly|Ride"] = 1261.78}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 24.75, ["Ride"] = 47.68, ["Fly|Ride"] = 111.23, ["Neon"] = 147.07, ["Neon|Ride"] = 193.36, ["Neon|Fly|Ride"] = 302.98, ["Mega"] = 1265.44, ["Mega|Ride"] = 1490.5, ["Mega|Fly|Ride"] = 1100}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 47.88, ["Fly"] = 79.75, ["Ride"] = 87.45, ["Fly|Ride"] = 144.15, ["Neon"] = 150.98, ["Neon|Fly"] = 1210.86, ["Neon|Ride"] = 174.23, ["Neon|Fly|Ride"] = 302.98, ["Mega|Ride"] = 3329.18, ["Mega|Fly|Ride"] = 802.23}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 4.11, ["Fly"] = 22.72, ["Ride"] = 18.74, ["Fly|Ride"] = 38.49, ["Neon"] = 30.25, ["Neon|Fly"] = 65.28, ["Neon|Ride"] = 43.1, ["Neon|Fly|Ride"] = 96.14, ["Mega"] = 130.63, ["Mega|Fly"] = 247.5, ["Mega|Ride"] = 236.26, ["Mega|Fly|Ride"] = 243.38}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 323.13, ["Fly"] = 481.25, ["Ride"] = 320.38, ["Fly|Ride"] = 329.99, ["Neon|Ride"] = 1813.23, ["Neon|Fly|Ride"] = 1288.19, ["Mega"] = 11346.82, ["Mega|Fly|Ride"] = 5680.13}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 13.63, ["Ride"] = 27.5, ["Fly|Ride"] = 96.25, ["Neon"] = 163.63, ["Neon|Ride"] = 238.3}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 6.88, ["Fly"] = 45.41, ["Ride"] = 20.12, ["Fly|Ride"] = 61.88, ["Neon"] = 59.13, ["Neon|Ride"] = 82.5, ["Neon|Fly|Ride"] = 137.5, ["Mega"] = 806.04, ["Mega|Ride"] = 453.89, ["Mega|Fly|Ride"] = 515.16}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 65.99, ["Fly"] = 89.38, ["Ride"] = 63.62, ["Fly|Ride"] = 132, ["Neon"] = 214.22, ["Neon|Ride"] = 185.63, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 1361.63, ["Mega|Ride"] = 1237.5, ["Mega|Fly|Ride"] = 1306.25}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 15.73, ["Ride"] = 30.25, ["Fly|Ride"] = 96.71, ["Neon"] = 75.65, ["Neon|Ride"] = 146, ["Neon|Fly|Ride"] = 152.06, ["Mega"] = 567.98}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 192.44, ["Fly"] = 275, ["Ride"] = 205.58, ["Fly|Ride"] = 286.63, ["Neon"] = 693, ["Neon|Ride"] = 638.21, ["Neon|Fly|Ride"] = 824.93, ["Mega"] = 6808.1, ["Mega|Fly|Ride"] = 2718.71}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 27.48}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.73, ["Fly"] = 24.99, ["Ride"] = 20.22, ["Fly|Ride"] = 56.58, ["Neon"] = 13.75, ["Neon|Fly"] = 137.5, ["Neon|Ride"] = 41.25, ["Neon|Fly|Ride"] = 152.62, ["Mega"] = 144.15, ["Mega|Fly"] = 148.5, ["Mega|Ride"] = 132, ["Mega|Fly|Ride"] = 407}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 288.75, ["Fly"] = 440.38, ["Ride"] = 343.75, ["Fly|Ride"] = 357.5, ["Neon"] = 1483.07, ["Neon|Ride"] = 1306.25, ["Neon|Fly|Ride"] = 1649.99, ["Mega|Ride"] = 54380.01, ["Mega|Fly|Ride"] = 5537.26}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.5, ["Fly"] = 60.45, ["Ride"] = 19.35, ["Fly|Ride"] = 83.15, ["Neon"] = 148.5, ["Neon|Fly"] = 152.08, ["Neon|Ride"] = 82.5, ["Neon|Fly|Ride"] = 151.67, ["Mega"] = 679.25, ["Mega|Fly"] = 1128.7, ["Mega|Ride"] = 552.6, ["Mega|Fly|Ride"] = 537.65}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 108.62, ["Ride"] = 133.38, ["Fly|Ride"] = 285.27, ["Neon"] = 645.45, ["Neon|Ride"] = 489.5, ["Neon|Fly|Ride"] = 614.08, ["Mega|Ride"] = 6363.5, ["Mega|Fly|Ride"] = 2107.78}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 45.38}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 22.72, ["Ride"] = 76.05, ["Fly|Ride"] = 275, ["Neon"] = 145.15, ["Neon|Ride"] = 220.15, ["Neon|Fly|Ride"] = 453.89, ["Mega"] = 737.8, ["Mega|Ride"] = 550, ["Mega|Fly|Ride"] = 806.04}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.2}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["Neon|Ride"] = 744.17, ["Neon|Fly|Ride"] = 1134.7, ["Mega|Fly|Ride"] = 2582.95}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 189.56, ["Ride"] = 222.26, ["Fly|Ride"] = 302.5, ["Neon"] = 483.49, ["Neon|Ride"] = 649.06, ["Neon|Fly|Ride"] = 658.63, ["Mega"] = 1834.25, ["Mega|Fly|Ride"] = 1581.25}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 57.75}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 65.31, ["Fly"] = 96.72, ["Ride"] = 48.1, ["Fly|Ride"] = 86.63, ["Neon|Ride"] = 452.75, ["Neon|Fly|Ride"] = 408.65, ["Mega"] = 4538.74, ["Mega|Fly|Ride"] = 1516.63}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 5.15, ["Fly"] = 55.22, ["Ride"] = 27.49, ["Fly|Ride"] = 145.05, ["Neon"] = 22.72, ["Neon|Fly"] = 212.23, ["Neon|Ride"] = 96.25, ["Neon|Fly|Ride"] = 225.81, ["Mega"] = 156.52, ["Mega|Fly"] = 395.18, ["Mega|Fly|Ride"] = 360.84}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 328.63, ["Fly"] = 412.5, ["Ride"] = 316.25, ["Fly|Ride"] = 379.5, ["Neon|Ride"] = 4084.88, ["Neon|Fly|Ride"] = 1237.5, ["Mega|Fly|Ride"] = 5182.38}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 49.61, ["Fly"] = 106.7, ["Ride"] = 74.93, ["Fly|Ride"] = 122.04, ["Neon"] = 264.28, ["Neon|Fly"] = 322.73, ["Neon|Ride"] = 290.49, ["Neon|Fly|Ride"] = 330, ["Mega"] = 1697.5, ["Mega|Fly|Ride"] = 1936.92}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2422.01, ["Ride"] = 3246.48, ["Fly|Ride"] = 2475, ["Neon"] = 16116.54, ["Neon|Fly|Ride"] = 11456.06}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 39.87, ["Fly"] = 242.88, ["Ride"] = 43.14, ["Fly|Ride"] = 110, ["Neon"] = 259.47, ["Neon|Ride"] = 275, ["Neon|Fly|Ride"] = 334.75, ["Mega"] = 2042.44, ["Mega|Ride"] = 2027.69, ["Mega|Fly|Ride"] = 1355.26}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 104.15, ["Ride"] = 160.32, ["Fly|Ride"] = 145.05, ["Neon"] = 687.5, ["Neon|Ride"] = 483.39, ["Neon|Fly|Ride"] = 625.99, ["Mega"] = 6808.1, ["Mega|Fly|Ride"] = 1612.08}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 21.98, ["Fly"] = 49.96, ["Ride"] = 39.42, ["Fly|Ride"] = 104.5, ["Neon"] = 178.75, ["Neon|Ride"] = 133.38, ["Neon|Fly|Ride"] = 204.88, ["Mega"] = 2722.5, ["Mega|Fly|Ride"] = 640.75}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 10.53}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 71.35, ["Ride"] = 74.91, ["Fly|Ride"] = 110, ["Neon|Ride"] = 550, ["Mega|Fly|Ride"] = 1396.39}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 46.75}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 178.75, ["Ride"] = 288.27, ["Fly|Ride"] = 275, ["Neon"] = 1059.94, ["Mega|Fly|Ride"] = 6050}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 605.87, ["Fly"] = 645.53, ["Ride"] = 529.92, ["Fly|Ride"] = 549.45, ["Neon|Fly|Ride"] = 1983.44}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.58}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 32.34, ["Fly"] = 44.31, ["Ride"] = 43.99, ["Fly|Ride"] = 70.13, ["Neon"] = 288.27, ["Neon|Fly"] = 303.01, ["Neon|Ride"] = 166.57, ["Neon|Fly|Ride"] = 187.81, ["Mega|Ride"] = 787.48, ["Mega|Fly|Ride"] = 999.67}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 12.38}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6468.33, ["Ride"] = 7565.84, ["Fly|Ride"] = 5916.63, ["Neon|Fly|Ride"] = 11265.38, ["Mega|Fly|Ride"] = 42400.88}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 12.37, ["Ride"] = 27.49, ["Fly|Ride"] = 60.5, ["Neon"] = 119.95, ["Neon|Ride"] = 112.75, ["Neon|Fly|Ride"] = 288.23, ["Mega"] = 756.85, ["Mega|Ride"] = 1100, ["Mega|Fly|Ride"] = 542.7}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 12.29, ["Fly"] = 85.13, ["Ride"] = 38.6, ["Fly|Ride"] = 110.63, ["Neon"] = 111.23, ["Neon|Ride"] = 123.75, ["Neon|Fly|Ride"] = 185.63, ["Mega"] = 907.76, ["Mega|Ride"] = 442.69, ["Mega|Fly|Ride"] = 485.65}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 151.24, ["Ride"] = 105.88, ["Fly|Ride"] = 197.48, ["Neon|Ride"] = 1210.72, ["Neon|Fly|Ride"] = 1612.08}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 9.68, ["Ride"] = 24.75, ["Fly|Ride"] = 136.16, ["Neon"] = 60.5, ["Neon|Ride"] = 117.59, ["Neon|Fly|Ride"] = 322.68, ["Mega"] = 605.93, ["Mega|Fly|Ride"] = 1068.38}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1993.75, ["Fly"] = 2382.86, ["Ride"] = 1787.5, ["Fly|Ride"] = 1746.25, ["Neon|Fly|Ride"] = 4160.89, ["Mega|Fly|Ride"] = 10998.63}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 37081.33, ["Fly"] = 35136.75, ["Ride"] = 31625, ["Fly|Ride"] = 25162.5, ["Neon|Ride"] = 68750, ["Neon|Fly|Ride"] = 62562.5, ["Mega"] = 220000, ["Mega|Fly|Ride"] = 205327.35}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 17.03, ["Ride"] = 38.11, ["Fly|Ride"] = 226.98, ["Neon"] = 155.87, ["Neon|Ride"] = 151.89, ["Neon|Fly|Ride"] = 309.38, ["Mega"] = 1538.63, ["Mega|Ride"] = 1168.75, ["Mega|Fly|Ride"] = 1000.31}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.2, ["Fly"] = 45.41, ["Ride"] = 28.54, ["Fly|Ride"] = 127.6, ["Neon"] = 9.09, ["Neon|Fly"] = 64.71, ["Neon|Ride"] = 51.58, ["Neon|Fly|Ride"] = 103.13, ["Mega"] = 89.3, ["Mega|Ride"] = 188.04, ["Mega|Fly|Ride"] = 385.81}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 30.25}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 5.23, ["Fly"] = 38.5, ["Ride"] = 34.95, ["Fly|Ride"] = 303.01, ["Neon"] = 30.66, ["Neon|Ride"] = 59.12, ["Neon|Fly|Ride"] = 152.06, ["Mega"] = 267.16, ["Mega|Fly"] = 687.5, ["Mega|Ride"] = 322.68, ["Mega|Fly|Ride"] = 605.93}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 1006.5, ["Ride"] = 990, ["Fly|Ride"] = 1112.65, ["Neon|Fly|Ride"] = 2887.5, ["Mega|Fly|Ride"] = 13130.55}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1366.72, ["Ride"] = 1328.25, ["Fly|Ride"] = 1329.63, ["Neon|Fly|Ride"] = 4325.42, ["Mega|Fly|Ride"] = 15386.25}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 12.38, ["Fly"] = 421.89, ["Ride"] = 30.66, ["Fly|Ride"] = 102.23, ["Neon"] = 68.75, ["Neon|Ride"] = 96.69, ["Neon|Fly|Ride"] = 165, ["Mega"] = 482.29, ["Mega|Ride"] = 274.99, ["Mega|Fly|Ride"] = 696.71}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 37.13}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 84.53, ["Fly"] = 97.62, ["Ride"] = 82.5, ["Fly|Ride"] = 96.25, ["Neon|Ride"] = 419.85, ["Neon|Fly|Ride"] = 440, ["Mega|Fly|Ride"] = 1917.39}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 79.94, ["Ride"] = 129.34, ["Fly|Ride"] = 172.51, ["Neon"] = 471.63, ["Neon|Ride"] = 330, ["Neon|Fly|Ride"] = 410.88, ["Mega|Fly|Ride"] = 2040.5}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 4.13, ["Ride"] = 17.84, ["Fly|Ride"] = 45.37, ["Neon"] = 38.5, ["Neon|Ride"] = 81.13, ["Neon|Fly|Ride"] = 186.1, ["Mega"] = 680.82, ["Mega|Fly|Ride"] = 550}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 70.04, ["Fly"] = 73.98, ["Ride"] = 95.34, ["Fly|Ride"] = 148.49, ["Neon|Ride"] = 378.13, ["Neon|Fly|Ride"] = 342.38, ["Mega|Fly|Ride"] = 1102.75}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.2, ["Ride"] = 27.26, ["Fly|Ride"] = 152.08, ["Neon"] = 22, ["Neon|Ride"] = 157.11, ["Neon|Fly|Ride"] = 221.6, ["Mega|Ride"] = 962.5, ["Mega|Fly|Ride"] = 566.22}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11, ["Fly"] = 40.87, ["Ride"] = 30.64, ["Fly|Ride"] = 82.5, ["Neon"] = 55, ["Neon|Ride"] = 108.51, ["Neon|Fly|Ride"] = 147.65, ["Mega"] = 1100, ["Mega|Fly|Ride"] = 429}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 19.25, ["Ride"] = 64.34, ["Fly|Ride"] = 76.05, ["Neon"] = 137.5, ["Neon|Ride"] = 165, ["Neon|Fly|Ride"] = 412.5, ["Mega"] = 658.82, ["Mega|Fly|Ride"] = 1235.46}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 11.61, ["Fly"] = 90.55, ["Ride"] = 44, ["Fly|Ride"] = 61.82, ["Neon"] = 152.08, ["Neon|Ride"] = 118.36, ["Neon|Fly|Ride"] = 110, ["Mega|Fly|Ride"] = 557.14}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 7777.55, ["Ride"] = 5835.5, ["Fly|Ride"] = 5912.5, ["Neon"] = 37116.75, ["Neon|Ride"] = 27500, ["Neon|Fly|Ride"] = 25719.83}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 253.28, ["Fly"] = 301.13, ["Ride"] = 247.5, ["Fly|Ride"] = 313.5, ["Neon"] = 687.5, ["Neon|Ride"] = 550, ["Neon|Fly|Ride"] = 593.51, ["Mega|Fly|Ride"] = 2571.2}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 17.88, ["Fly"] = 52.77, ["Ride"] = 51.69, ["Fly|Ride"] = 113.63, ["Neon"] = 68.75, ["Neon|Fly"] = 177.38, ["Neon|Ride"] = 115.5, ["Neon|Fly|Ride"] = 110, ["Mega"] = 356.51, ["Mega|Ride"] = 336.88, ["Mega|Fly|Ride"] = 434.26}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.2, ["Ride"] = 16.49, ["Fly|Ride"] = 54.97, ["Neon"] = 27.5, ["Neon|Ride"] = 59.66, ["Mega"] = 478.5, ["Mega|Fly|Ride"] = 756.85}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.2}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 28.88, ["Fly"] = 115.48, ["Ride"] = 67.36, ["Fly|Ride"] = 114.84, ["Neon"] = 127.88, ["Neon|Fly"] = 322.73, ["Neon|Ride"] = 386.96, ["Neon|Fly|Ride"] = 321.62, ["Mega"] = 369.88, ["Mega|Ride"] = 438.63, ["Mega|Fly|Ride"] = 756.85}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 19456.25, ["Ride"] = 16645.5, ["Fly|Ride"] = 11962.5, ["Neon|Fly|Ride"] = 24337.5, ["Mega|Fly|Ride"] = 137500}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 88.44, ["Ride"] = 107.14, ["Fly|Ride"] = 191.13, ["Neon"] = 943.23, ["Neon|Ride"] = 391.25, ["Neon|Fly|Ride"] = 407.37, ["Mega"] = 2421.42, ["Mega|Fly|Ride"] = 1921.02}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 50.88, ["Fly"] = 104.86, ["Ride"] = 87.12, ["Fly|Ride"] = 128.14, ["Neon|Fly"] = 483.49, ["Neon|Ride"] = 356.51, ["Neon|Fly|Ride"] = 351.99, ["Mega|Fly|Ride"] = 1540}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 9.52, ["Ride"] = 22.72, ["Fly|Ride"] = 53.63, ["Neon"] = 160.05, ["Neon|Ride"] = 96.69, ["Neon|Fly|Ride"] = 108.63, ["Mega"] = 434.43, ["Mega|Ride"] = 440, ["Mega|Fly|Ride"] = 409.58}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 522.5, ["Fly"] = 618.75, ["Ride"] = 522.5, ["Fly|Ride"] = 634.59, ["Neon"] = 2412.63, ["Neon|Ride"] = 1540, ["Neon|Fly|Ride"] = 1751.06, ["Mega|Fly|Ride"] = 6348.38}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 5.98, ["Ride"] = 48.36, ["Neon"] = 9.68, ["Neon|Ride"] = 106.84, ["Neon|Fly|Ride"] = 226.95, ["Mega"] = 151.25, ["Mega|Ride"] = 199.18, ["Mega|Fly|Ride"] = 390.34}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 94.88, ["Fly"] = 137.5, ["Ride"] = 123.75, ["Fly|Ride"] = 206.78, ["Neon"] = 412.5, ["Neon|Fly"] = 1059.94, ["Neon|Ride"] = 459.88, ["Neon|Fly|Ride"] = 412.5, ["Mega"] = 2416.9, ["Mega|Fly|Ride"] = 1637.63}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 12.38, ["Fly"] = 19.14, ["Ride"] = 17.85, ["Fly|Ride"] = 34.38, ["Neon|Fly"] = 161.98, ["Neon|Fly|Ride"] = 126.5, ["Mega"] = 2723.25, ["Mega|Fly|Ride"] = 481.25}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 17.03}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 68.75, ["Fly"] = 178.92, ["Ride"] = 79.75, ["Fly|Ride"] = 137.5, ["Neon"] = 338.2, ["Neon|Fly"] = 1815.73, ["Neon|Ride"] = 376.72, ["Neon|Fly|Ride"] = 605.93, ["Mega"] = 1359.36, ["Mega|Ride"] = 1416.1, ["Mega|Fly|Ride"] = 1312.94}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.92, ["Fly"] = 113.65, ["Ride"] = 27.5, ["Fly|Ride"] = 108.63, ["Neon"] = 100.38, ["Neon|Ride"] = 96.17, ["Neon|Fly|Ride"] = 233.75, ["Mega|Ride"] = 536.25, ["Mega|Fly|Ride"] = 749.91}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 13.35}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 34.04, ["Fly"] = 219.99, ["Ride"] = 52.25, ["Fly|Ride"] = 322.73, ["Neon"] = 283.73, ["Neon|Ride"] = 220.15, ["Neon|Fly|Ride"] = 500.41, ["Mega"] = 1114.27, ["Mega|Fly|Ride"] = 1076.63}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.2, ["Ride"] = 41.25, ["Neon"] = 14.89, ["Neon|Ride"] = 152.06, ["Neon|Fly|Ride"] = 336.88, ["Mega"] = 110, ["Mega|Ride"] = 152.06, ["Mega|Fly|Ride"] = 433.82}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 12.49, ["Ride"] = 30.24, ["Fly|Ride"] = 55, ["Neon"] = 111.82, ["Neon|Ride"] = 137.5, ["Neon|Fly|Ride"] = 280.97, ["Mega|Fly|Ride"] = 617.28}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 372.13, ["Ride"] = 275, ["Fly|Ride"] = 439.99, ["Neon"] = 2119.86, ["Neon|Ride"] = 1473.96, ["Neon|Fly|Ride"] = 1407.01, ["Mega|Fly|Ride"] = 9531.34}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 38.5, ["Fly"] = 113.5, ["Ride"] = 60.47, ["Fly|Ride"] = 123.75, ["Neon"] = 160.77, ["Neon|Ride"] = 247.5, ["Mega"] = 798.48, ["Mega|Ride"] = 343.75, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 34.38, ["Ride"] = 65.28, ["Fly|Ride"] = 132, ["Neon"] = 907.88, ["Neon|Ride"] = 907.76, ["Neon|Fly|Ride"] = 293.83, ["Mega"] = 1450.16, ["Mega|Fly|Ride"] = 1216.88}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 24.19, ["Fly"] = 106.7, ["Ride"] = 68.75, ["Fly|Ride"] = 152.08, ["Neon"] = 99.47, ["Neon|Ride"] = 140.72, ["Neon|Fly|Ride"] = 226.95, ["Mega"] = 275, ["Mega|Ride"] = 338.25, ["Mega|Fly|Ride"] = 527.99}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11604.67, ["Fly"] = 12358.54, ["Ride"] = 13750, ["Fly|Ride"] = 9348.63, ["Neon|Fly|Ride"] = 15386.25, ["Mega|Fly|Ride"] = 41250}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1484.99, ["Fly"] = 1886.31, ["Ride"] = 1685.22, ["Fly|Ride"] = 1766.88, ["Neon"] = 7252.1, ["Neon|Fly|Ride"] = 4192.38, ["Mega|Fly|Ride"] = 14231.25}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 350.72, ["Fly"] = 385.9, ["Ride"] = 340.1, ["Fly|Ride"] = 343.75, ["Neon"] = 4514.43, ["Neon|Ride"] = 4538.74, ["Neon|Fly|Ride"] = 2402.7, ["Mega"] = 15125, ["Mega|Fly|Ride"] = 6808.1}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 9.63, ["Fly"] = 35.75, ["Ride"] = 24.18, ["Fly|Ride"] = 46.72, ["Neon"] = 131.66, ["Neon|Fly"] = 136.2, ["Neon|Ride"] = 88, ["Neon|Fly|Ride"] = 130.88, ["Mega|Fly|Ride"] = 454.56}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 4.86, ["Ride"] = 35.74, ["Neon"] = 20.6, ["Neon|Fly"] = 83.99, ["Neon|Ride"] = 60.01, ["Mega"] = 137.5, ["Mega|Fly|Ride"] = 591.25}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 34.04, ["Fly"] = 50.91, ["Ride"] = 41.24, ["Fly|Ride"] = 96.09, ["Neon"] = 193.88, ["Neon|Ride"] = 160.88, ["Neon|Fly|Ride"] = 197.98, ["Mega|Fly|Ride"] = 618.75}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.2, ["Fly"] = 19.69, ["Ride"] = 16.58, ["Fly|Ride"] = 41.24, ["Neon"] = 21.76, ["Neon|Fly"] = 68.75, ["Neon|Ride"] = 38.5, ["Neon|Fly|Ride"] = 96.25, ["Mega"] = 302.98, ["Mega|Ride"] = 242.84, ["Mega|Fly|Ride"] = 301.57}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 366.26, ["Fly"] = 332.74, ["Ride"] = 424.49, ["Fly|Ride"] = 385, ["Neon"] = 2417.38, ["Neon|Ride"] = 1346.88, ["Neon|Fly|Ride"] = 1286.74, ["Mega|Fly|Ride"] = 4800.06}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 23.38, ["Fly"] = 40.81, ["Ride"] = 32.66, ["Fly|Ride"] = 76.05, ["Neon"] = 101.67, ["Neon|Ride"] = 136.17, ["Neon|Fly|Ride"] = 247.5, ["Mega|Ride"] = 687.5, ["Mega|Fly|Ride"] = 678.13}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 6.88, ["Fly"] = 29.52, ["Ride"] = 21.58, ["Fly|Ride"] = 83.88, ["Neon"] = 74.25, ["Neon|Fly"] = 119.11, ["Neon|Ride"] = 74.91, ["Neon|Fly|Ride"] = 110, ["Mega"] = 529.92, ["Mega|Ride"] = 483.39, ["Mega|Fly|Ride"] = 687.5}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 398.75, ["Fly"] = 550, ["Ride"] = 453.94, ["Fly|Ride"] = 483.49, ["Mega|Fly|Ride"] = 6705.75}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1700.47, ["Ride"] = 1512.5, ["Fly|Ride"] = 2042.68, ["Neon"] = 6447.1, ["Neon|Ride"] = 4841.7, ["Neon|Fly|Ride"] = 4688.51, ["Mega|Fly|Ride"] = 20727.24}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 44, ["Fly"] = 60.64, ["Ride"] = 56.38, ["Fly|Ride"] = 82.5, ["Neon|Ride"] = 274.33, ["Neon|Fly|Ride"] = 269.16, ["Mega|Fly|Ride"] = 1098.63}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 211.75, ["Fly"] = 233.75, ["Ride"] = 204.88, ["Fly|Ride"] = 274.05, ["Neon"] = 756.94, ["Neon|Ride"] = 712.05, ["Neon|Fly|Ride"] = 880, ["Mega|Fly|Ride"] = 2755.5}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 38.5, ["Ride"] = 42.16, ["Fly|Ride"] = 226.98, ["Neon"] = 178.91, ["Neon|Fly"] = 303.01, ["Neon|Ride"] = 210.29, ["Neon|Fly|Ride"] = 312.05, ["Mega"] = 756.25, ["Mega|Ride"] = 966.77, ["Mega|Fly|Ride"] = 1828.75}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 248.55, ["Ride"] = 284.85, ["Fly|Ride"] = 307.03, ["Neon"] = 1664.79, ["Neon|Fly|Ride"] = 1815.5, ["Mega|Ride"] = 4238.05, ["Mega|Fly|Ride"] = 4233.51}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1373.63, ["Ride"] = 1514.03, ["Fly|Ride"] = 1237.49, ["Neon|Ride"] = 8232.12, ["Neon|Fly|Ride"] = 6882.99, ["Mega|Fly|Ride"] = 27232.36}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 45.4, ["Ride"] = 49.76, ["Neon"] = 319.66, ["Neon|Ride"] = 257.59, ["Neon|Fly|Ride"] = 424.4, ["Mega|Ride"] = 2496.31, ["Mega|Fly|Ride"] = 1121.08}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 755.51, ["Ride"] = 770, ["Fly|Ride"] = 825, ["Neon|Ride"] = 1740.61, ["Neon|Fly|Ride"] = 1395.63, ["Mega|Fly|Ride"] = 3300}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 34.38, ["Fly"] = 48.13, ["Ride"] = 41.25, ["Fly|Ride"] = 92.5, ["Neon"] = 220.17, ["Neon|Ride"] = 537.9, ["Neon|Fly|Ride"] = 263.99, ["Mega|Fly|Ride"] = 863.01}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.2, ["Fly"] = 32.66, ["Ride"] = 17.65, ["Fly|Ride"] = 48.13, ["Neon"] = 6.82, ["Neon|Fly"] = 62.87, ["Neon|Ride"] = 34.38, ["Neon|Fly|Ride"] = 99, ["Mega"] = 109.98, ["Mega|Ride"] = 158.55, ["Mega|Fly|Ride"] = 250.01}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 47.68, ["Ride"] = 70.13, ["Fly|Ride"] = 241.75, ["Neon"] = 907.88, ["Neon|Ride"] = 264.38, ["Mega"] = 1450.16}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 408.38, ["Fly"] = 515.28, ["Ride"] = 374, ["Fly|Ride"] = 463.03, ["Neon|Ride"] = 1718.75, ["Neon|Fly|Ride"] = 1526.25, ["Mega|Fly|Ride"] = 6445.85}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 445.78, ["Ride"] = 412.5, ["Fly|Ride"] = 606.01}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 13.74, ["Fly"] = 27.5, ["Ride"] = 20.63, ["Fly|Ride"] = 51.99, ["Neon"] = 303.01, ["Neon|Ride"] = 106.67, ["Neon|Fly|Ride"] = 110, ["Mega|Fly|Ride"] = 515.27}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 5.45, ["Fly"] = 34.38, ["Ride"] = 20.63, ["Fly|Ride"] = 60.49, ["Neon"] = 55, ["Neon|Ride"] = 75.63, ["Neon|Fly|Ride"] = 140.84, ["Mega"] = 726.21, ["Mega|Ride"] = 529.92, ["Mega|Fly|Ride"] = 412.5}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.75, ["Ride"] = 34.38, ["Fly|Ride"] = 93.2, ["Neon"] = 16.5, ["Neon|Fly"] = 322.73, ["Neon|Ride"] = 61.27, ["Neon|Fly|Ride"] = 178.86, ["Mega"] = 108.63, ["Mega|Ride"] = 190.8, ["Mega|Fly|Ride"] = 350.63}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 32.75, ["Fly"] = 52.25, ["Ride"] = 48.13, ["Fly|Ride"] = 96.25, ["Neon"] = 330, ["Neon|Ride"] = 298.63, ["Neon|Fly|Ride"] = 221.38, ["Mega|Fly|Ride"] = 687.5}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 26.11, ["Ride"] = 111.38, ["Fly|Ride"] = 322.73, ["Neon"] = 295.06, ["Neon|Ride"] = 333.91, ["Neon|Fly|Ride"] = 728.75, ["Mega"] = 756.85, ["Mega|Ride"] = 1083.64, ["Mega|Fly|Ride"] = 897.55}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 8.87, ["Fly"] = 34.34, ["Ride"] = 33, ["Fly|Ride"] = 67.38, ["Neon"] = 96.71, ["Neon|Ride"] = 106.67, ["Neon|Fly|Ride"] = 181.56, ["Mega"] = 500.41, ["Mega|Ride"] = 273.63, ["Mega|Fly|Ride"] = 415.66}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 34.3, ["Fly"] = 167.99, ["Ride"] = 30.25, ["Fly|Ride"] = 85.25, ["Neon|Ride"] = 261.25, ["Neon|Fly|Ride"] = 295.63, ["Mega"] = 2200, ["Mega|Fly|Ride"] = 885.5}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 4.12, ["Fly"] = 49.5, ["Ride"] = 17.88, ["Fly|Ride"] = 41.24, ["Neon"] = 21.98, ["Neon|Ride"] = 44, ["Neon|Fly|Ride"] = 105.87, ["Mega"] = 1815.5, ["Mega|Ride"] = 275, ["Mega|Fly|Ride"] = 303.88}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 4.6, ["Ride"] = 27.49, ["Fly|Ride"] = 53.35, ["Neon"] = 22.72, ["Neon|Fly"] = 259.89, ["Neon|Ride"] = 31.63, ["Neon|Fly|Ride"] = 148.5, ["Mega"] = 272.34, ["Mega|Fly"] = 226.95, ["Mega|Ride"] = 178.24, ["Mega|Fly|Ride"] = 532.37}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 42.63, ["Fly"] = 66.05, ["Ride"] = 53.34, ["Fly|Ride"] = 81, ["Neon"] = 302.98, ["Neon|Ride"] = 275.44, ["Neon|Fly|Ride"] = 302.98, ["Mega|Fly|Ride"] = 1017.5}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1835.62, ["Fly"] = 2146.32, ["Ride"] = 1814.22, ["Fly|Ride"] = 1945.63, ["Neon|Ride"] = 4883.69, ["Neon|Fly|Ride"] = 4199.18, ["Mega|Fly|Ride"] = 11925.38}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 549.14, ["Fly"] = 460.66, ["Ride"] = 446.88, ["Fly|Ride"] = 550, ["Neon|Fly|Ride"] = 2473.62, ["Mega"] = 12373.63, ["Mega|Fly|Ride"] = 7975}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 330, ["Fly"] = 451.73, ["Ride"] = 357.5, ["Fly|Ride"] = 330, ["Neon"] = 1513.86, ["Neon|Fly"] = 1127.5, ["Neon|Ride"] = 1127.5, ["Neon|Fly|Ride"] = 1772.81, ["Mega|Fly|Ride"] = 6197.65}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 44}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 34.37, ["Fly"] = 98.75, ["Ride"] = 43.29, ["Fly|Ride"] = 122.85, ["Neon"] = 198, ["Neon|Ride"] = 272.25, ["Mega|Fly|Ride"] = 1289.74}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 34048.56, ["Fly"] = 24968.95, ["Ride"] = 27397.12, ["Fly|Ride"] = 17325, ["Neon|Fly|Ride"] = 35750, ["Mega|Fly|Ride"] = 113201}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 136.13, ["Fly"] = 192.5, ["Ride"] = 151.25, ["Fly|Ride"] = 204.88, ["Neon"] = 574.68, ["Neon|Fly"] = 1138.58, ["Neon|Ride"] = 559.11, ["Neon|Fly|Ride"] = 561, ["Mega"] = 2006.14, ["Mega|Ride"] = 6767.3, ["Mega|Fly|Ride"] = 1815.09}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 235.44, ["Ride"] = 299.7, ["Fly|Ride"] = 303.01, ["Neon|Ride"] = 1805.29, ["Neon|Fly|Ride"] = 1772.81, ["Mega|Fly|Ride"] = 4538.74}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 98.75, ["Fly"] = 161.99, ["Ride"] = 130.23, ["Fly|Ride"] = 220, ["Neon"] = 2723.58, ["Neon|Ride"] = 412.5, ["Neon|Fly|Ride"] = 638.24, ["Mega"] = 15129.86, ["Mega|Fly|Ride"] = 2267.1}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 16.88, ["Fly"] = 55, ["Ride"] = 31.63, ["Fly|Ride"] = 89.46, ["Neon"] = 113.49, ["Neon|Ride"] = 165, ["Neon|Fly|Ride"] = 288.23, ["Mega|Fly|Ride"] = 550}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 4124.88, ["Ride"] = 4180, ["Fly|Ride"] = 4325.93, ["Neon|Ride"] = 14977.8, ["Neon|Fly|Ride"] = 15143.46, ["Mega|Fly|Ride"] = 54817.13}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 27.82, ["Fly"] = 50.82, ["Ride"] = 34.38, ["Fly|Ride"] = 54.99, ["Neon|Ride"] = 208.8, ["Neon|Fly|Ride"] = 137.5, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 24.75, ["Fly"] = 96.25, ["Ride"] = 39.59, ["Fly|Ride"] = 96.25, ["Neon|Fly|Ride"] = 255.09, ["Mega"] = 1450.16, ["Mega|Fly|Ride"] = 1226.99}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 869, ["Ride"] = 840.13, ["Fly|Ride"] = 832.98, ["Neon"] = 3665.4, ["Neon|Ride"] = 2155.92, ["Neon|Fly|Ride"] = 1848, ["Mega|Ride"] = 8056.72, ["Mega|Fly|Ride"] = 5694.42}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 12.38, ["Fly"] = 26.39, ["Ride"] = 21.82, ["Fly|Ride"] = 48.11, ["Neon|Ride"] = 112.75, ["Neon|Fly|Ride"] = 137.5, ["Mega|Fly|Ride"] = 921.25}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 16, ["Ride"] = 30.66, ["Fly|Ride"] = 154.73, ["Neon"] = 105.87, ["Neon|Ride"] = 120.85, ["Neon|Fly|Ride"] = 756.85}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 89.38, ["Fly"] = 303.05, ["Ride"] = 100.71, ["Fly|Ride"] = 322.73, ["Neon"] = 603.74, ["Neon|Ride"] = 440, ["Neon|Fly|Ride"] = 566.22, ["Mega|Ride"] = 4264.14, ["Mega|Fly|Ride"] = 2713.47}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 12.38, ["Fly"] = 38.82, ["Ride"] = 32.99, ["Fly|Ride"] = 96.25, ["Neon"] = 30.64, ["Neon|Fly"] = 167.96, ["Neon|Ride"] = 81.13, ["Neon|Fly|Ride"] = 152.06, ["Mega"] = 163.63, ["Mega|Fly"] = 379, ["Mega|Ride"] = 192.5, ["Mega|Fly|Ride"] = 371.25}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 4400, ["Fly"] = 5641.56, ["Ride"] = 4660.72, ["Fly|Ride"] = 4982.99, ["Neon"] = 9831.4, ["Neon|Ride"] = 9829.51, ["Neon|Fly|Ride"] = 7700, ["Mega"] = 68080.86, ["Mega|Fly|Ride"] = 37059.38}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 56.38, ["Fly"] = 220, ["Ride"] = 83.99, ["Fly|Ride"] = 144.15, ["Neon"] = 226.98, ["Neon|Ride"] = 523.88, ["Neon|Fly|Ride"] = 380.13, ["Mega|Ride"] = 1059.81, ["Mega|Fly|Ride"] = 1210.72}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7562.5, ["Ride"] = 9050.12, ["Fly|Ride"] = 6710, ["Neon|Fly|Ride"] = 14162.5, ["Mega|Fly|Ride"] = 58701.6}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.2, ["Fly"] = 19.78, ["Ride"] = 16.49, ["Fly|Ride"] = 38.49, ["Neon"] = 22.72, ["Neon|Fly"] = 137.5, ["Neon|Ride"] = 39.73, ["Neon|Fly|Ride"] = 83.97, ["Mega"] = 467.68, ["Mega|Ride"] = 137.5, ["Mega|Fly|Ride"] = 298.43}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 16.66, ["Fly"] = 27.34, ["Ride"] = 28.88, ["Fly|Ride"] = 52.25, ["Neon|Fly"] = 303.01, ["Neon|Ride"] = 605.93, ["Neon|Fly|Ride"] = 160.88, ["Mega|Ride"] = 1256.08, ["Mega|Fly|Ride"] = 654.5}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.2}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 10.88, ["Ride"] = 33.27, ["Fly|Ride"] = 206.25, ["Neon"] = 80.59, ["Neon|Ride"] = 105.53, ["Neon|Fly|Ride"] = 453.89, ["Mega"] = 1100, ["Mega|Ride"] = 639.38, ["Mega|Fly|Ride"] = 499.87}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 31.21, ["Fly"] = 117.62, ["Ride"] = 46.75, ["Fly|Ride"] = 110, ["Neon"] = 186.72, ["Neon|Ride"] = 181.5, ["Mega"] = 2145, ["Mega|Ride"] = 1048.47, ["Mega|Fly|Ride"] = 1134.7}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 12.87, ["Fly"] = 24.81, ["Ride"] = 20.43, ["Fly|Ride"] = 44, ["Neon|Ride"] = 152.06, ["Neon|Fly|Ride"] = 130.53, ["Mega"] = 2723.25, ["Mega|Fly|Ride"] = 646.25}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 9311.49}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 4314.74}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 21.98}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 232.38, ["Fly"] = 322.78, ["Ride"] = 226.98, ["Fly|Ride"] = 458.48, ["Neon|Fly|Ride"] = 1815.5, ["Mega|Fly|Ride"] = 8321.76}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 15.9, ["Fly"] = 102.16, ["Ride"] = 37.49, ["Fly|Ride"] = 148.61, ["Neon"] = 98.74, ["Neon|Ride"] = 147.13, ["Neon|Fly|Ride"] = 238.97, ["Mega"] = 398.75, ["Mega|Ride"] = 503.53, ["Mega|Fly|Ride"] = 570.76}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 11}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 8.24, ["Ride"] = 20.63, ["Neon"] = 57.9, ["Neon|Ride"] = 261.25, ["Mega"] = 1100, ["Mega|Fly"] = 812.44, ["Mega|Ride"] = 816.99, ["Mega|Fly|Ride"] = 832.87}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 3025}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 82.43, ["Ride"] = 129.25, ["Fly|Ride"] = 120.31, ["Neon"] = 274.99, ["Neon|Ride"] = 753.44, ["Neon|Fly|Ride"] = 500.41, ["Mega|Fly|Ride"] = 1237.5}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 45.4, ["Ride"] = 81.13, ["Fly|Ride"] = 164.26, ["Neon"] = 215.19, ["Neon|Ride"] = 274.33, ["Neon|Fly|Ride"] = 449.07, ["Mega"] = 970.16, ["Mega|Ride"] = 3026.2, ["Mega|Fly|Ride"] = 852.5}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 198.58, ["Ride"] = 193.88, ["Fly|Ride"] = 275, ["Neon"] = 954.13, ["Neon|Fly"] = 907.88, ["Neon|Ride"] = 907.76, ["Neon|Fly|Ride"] = 1237.5, ["Mega|Fly|Ride"] = 3578.8}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 880.27, ["Fly"] = 2723.9, ["Ride"] = 824.98, ["Fly|Ride"] = 893.75, ["Neon"] = 5105.54, ["Neon|Ride"] = 4992.61, ["Neon|Fly|Ride"] = 4491.08, ["Mega|Fly|Ride"] = 19515.39}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.2}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.2}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 13.75, ["Ride"] = 34.38, ["Fly|Ride"] = 96.71, ["Neon"] = 103.89, ["Neon|Ride"] = 137.5, ["Neon|Fly|Ride"] = 218.62, ["Mega"] = 593.45, ["Mega|Ride"] = 605.93, ["Mega|Fly|Ride"] = 522.5}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 405.5, ["Ride"] = 439.19, ["Fly|Ride"] = 453.94, ["Neon|Ride"] = 2269.38, ["Neon|Fly|Ride"] = 2257.39}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 44.27}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 12.38, ["Ride"] = 42.63, ["Fly|Ride"] = 81, ["Neon"] = 70.78, ["Neon|Ride"] = 96.69, ["Neon|Fly|Ride"] = 241.7, ["Mega"] = 320.38, ["Mega|Ride"] = 479.88, ["Mega|Fly|Ride"] = 478.5}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 13.31, ["Fly"] = 357.15, ["Ride"] = 24.75, ["Fly|Ride"] = 76.05, ["Neon"] = 61.3, ["Neon|Ride"] = 83.88, ["Neon|Fly|Ride"] = 148.49, ["Mega"] = 453.89, ["Mega|Ride"] = 412.5, ["Mega|Fly|Ride"] = 412.5}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 65.84}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 24.75, ["Ride"] = 30.33, ["Fly|Ride"] = 68.11, ["Neon"] = 165.7, ["Neon|Ride"] = 123.75, ["Neon|Fly|Ride"] = 266.75, ["Mega|Ride"] = 1284.47, ["Mega|Fly|Ride"] = 1110.87}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 28.44, ["Fly"] = 44.25, ["Ride"] = 31.63, ["Fly|Ride"] = 63.39, ["Neon"] = 247.41, ["Neon|Ride"] = 240.55, ["Neon|Fly|Ride"] = 179.28, ["Mega"] = 983.79, ["Mega|Fly|Ride"] = 723.25}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 6187.5, ["Fly"] = 7700, ["Ride"] = 6875, ["Fly|Ride"] = 5472.5, ["Neon|Ride"] = 14070.06, ["Neon|Fly|Ride"] = 10714.28, ["Mega|Fly|Ride"] = 33000}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 6.86, ["Fly"] = 44.16, ["Ride"] = 24.75, ["Fly|Ride"] = 81, ["Neon"] = 48.13, ["Neon|Fly"] = 142.64, ["Neon|Ride"] = 80.99, ["Neon|Fly|Ride"] = 206.25, ["Mega"] = 322.68, ["Mega|Ride"] = 488.13, ["Mega|Fly|Ride"] = 451}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 21.98}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 226.92, ["Fly"] = 149.82, ["Ride"] = 177.05, ["Fly|Ride"] = 294.45, ["Neon"] = 633.24, ["Neon|Ride"] = 598.33, ["Neon|Fly|Ride"] = 632.5, ["Mega"] = 2345.39, ["Mega|Fly|Ride"] = 2015.7}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 59.13, ["Ride"] = 92.13, ["Fly|Ride"] = 334.79, ["Neon"] = 211.97, ["Neon|Ride"] = 209, ["Neon|Fly|Ride"] = 538.99, ["Mega|Ride"] = 1201.64, ["Mega|Fly|Ride"] = 1150.58}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 22.99, ["Fly"] = 74.25, ["Ride"] = 30.31, ["Fly|Ride"] = 64.02, ["Neon|Ride"] = 120.99, ["Neon|Fly|Ride"] = 200.75, ["Mega"] = 914.38, ["Mega|Ride"] = 561.69, ["Mega|Fly|Ride"] = 767.91}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 2.69, ["Fly"] = 37.9, ["Ride"] = 24.41, ["Fly|Ride"] = 90.75, ["Neon"] = 19.86, ["Neon|Ride"] = 49.49, ["Neon|Fly|Ride"] = 120.88, ["Mega"] = 147.53, ["Mega|Fly"] = 599.43, ["Mega|Ride"] = 209.91, ["Mega|Fly|Ride"] = 281.88}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 9.62, ["Ride"] = 28.88, ["Fly|Ride"] = 74.31, ["Neon"] = 27.5, ["Neon|Fly"] = 129.34, ["Neon|Ride"] = 87.93, ["Neon|Fly|Ride"] = 152.89, ["Mega"] = 453.89, ["Mega|Ride"] = 414.64, ["Mega|Fly|Ride"] = 588.5}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 16.75, ["Fly"] = 25.84, ["Ride"] = 26.13, ["Fly|Ride"] = 55.62, ["Neon"] = 110.75, ["Neon|Fly"] = 222.75, ["Neon|Ride"] = 197.45, ["Neon|Fly|Ride"] = 137.89, ["Mega|Ride"] = 680.82, ["Mega|Fly|Ride"] = 575.29}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 247.5}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 13.63, ["Ride"] = 125.13, ["Neon"] = 76.05, ["Mega"] = 379, ["Mega|Ride"] = 605.93, ["Mega|Fly|Ride"] = 1012.15}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 204.29, ["Ride"] = 1514.03, ["Fly|Ride"] = 193.41, ["Neon|Fly|Ride"] = 1210.72, ["Mega|Fly|Ride"] = 6506.27}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 32.66, ["Fly"] = 153.53, ["Ride"] = 95.29, ["Fly|Ride"] = 199.38, ["Neon"] = 314.88, ["Neon|Ride"] = 451, ["Neon|Fly|Ride"] = 412.5, ["Mega"] = 1134.7, ["Mega|Ride"] = 1015.55, ["Mega|Fly|Ride"] = 1111.82}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 591.25, ["Fly"] = 440, ["Ride"] = 660, ["Fly|Ride"] = 616, ["Neon|Ride"] = 2200, ["Neon|Fly|Ride"] = 2421.42, ["Mega|Fly|Ride"] = 5494.5}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 171.88, ["Ride"] = 233.75, ["Fly|Ride"] = 218.63, ["Neon"] = 861.34, ["Neon|Ride"] = 806.04, ["Neon|Fly|Ride"] = 770, ["Mega"] = 3026.2, ["Mega|Fly|Ride"] = 2984.24}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 74.25}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.2}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 9.63, ["Fly"] = 39.75, ["Ride"] = 23.38, ["Fly|Ride"] = 81, ["Neon"] = 104.5, ["Neon|Fly"] = 108.71, ["Neon|Ride"] = 106.67, ["Neon|Fly|Ride"] = 110, ["Mega|Fly|Ride"] = 453.89}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 376.75, ["Fly"] = 431.14, ["Ride"] = 398.75, ["Fly|Ride"] = 440, ["Neon"] = 1361.79, ["Neon|Ride"] = 1700.9, ["Neon|Fly|Ride"] = 1237.5, ["Mega|Fly|Ride"] = 4995.72}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 12.38}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 72.65, ["Fly"] = 295.11, ["Ride"] = 122.38, ["Fly|Ride"] = 244.07, ["Neon"] = 393.24, ["Neon|Fly"] = 606.01, ["Neon|Ride"] = 411.13, ["Neon|Fly|Ride"] = 508.75, ["Mega"] = 1695.23, ["Mega|Fly|Ride"] = 1560.63}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 248.05, ["Ride"] = 242.86, ["Fly|Ride"] = 305.25, ["Neon"] = 975.96, ["Neon|Ride"] = 1051.88, ["Neon|Fly|Ride"] = 1179.48}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 4.76, ["Fly"] = 38.6, ["Ride"] = 24.75, ["Fly|Ride"] = 61.3, ["Neon"] = 40.87, ["Neon|Ride"] = 74.25, ["Mega"] = 181.56, ["Mega|Ride"] = 221.65, ["Mega|Fly|Ride"] = 454.12}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 16.5, ["Fly"] = 45.41, ["Ride"] = 29.58, ["Fly|Ride"] = 68.11, ["Neon"] = 152.08, ["Neon|Fly"] = 152.08, ["Neon|Ride"] = 119.56, ["Neon|Fly|Ride"] = 123.75}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 7.28, ["Fly"] = 41.25, ["Ride"] = 30.66, ["Fly|Ride"] = 89.14, ["Neon"] = 61.88, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 165, ["Mega"] = 271.2, ["Mega|Ride"] = 341, ["Mega|Fly|Ride"] = 541.25}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 4.54, ["Fly"] = 348.84, ["Ride"] = 39.85, ["Fly|Ride"] = 275, ["Neon"] = 19.03, ["Neon|Ride"] = 46.19, ["Neon|Fly|Ride"] = 176.27, ["Mega"] = 101.75, ["Mega|Fly"] = 288.02, ["Mega|Ride"] = 185.63, ["Mega|Fly|Ride"] = 334.75}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 365.92, ["Fly"] = 452.86, ["Ride"] = 397.25, ["Fly|Ride"] = 427.32, ["Neon"] = 1679.55, ["Neon|Ride"] = 1664.6, ["Neon|Fly|Ride"] = 1375, ["Mega|Fly|Ride"] = 5068.64}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 59.07, ["Fly"] = 193.43, ["Ride"] = 119.63, ["Fly|Ride"] = 188.38, ["Neon"] = 324.49, ["Neon|Ride"] = 379, ["Neon|Fly|Ride"] = 330, ["Mega"] = 1472.83, ["Mega|Ride"] = 1375, ["Mega|Fly|Ride"] = 1215.44}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 81.13, ["Ride"] = 88.38, ["Fly|Ride"] = 170.24, ["Neon"] = 679.77, ["Neon|Ride"] = 308.73, ["Neon|Fly|Ride"] = 478.5, ["Mega|Ride"] = 1786, ["Mega|Fly|Ride"] = 1546.05}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 20.32, ["Ride"] = 60.92, ["Fly|Ride"] = 215.63, ["Neon"] = 500.47, ["Neon|Ride"] = 106.67, ["Mega|Fly|Ride"] = 591.25}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 19.58, ["Ride"] = 32.56, ["Fly|Ride"] = 303.01, ["Neon"] = 75.61, ["Neon|Ride"] = 95.68, ["Neon|Fly|Ride"] = 251.73, ["Mega"] = 325.87, ["Mega|Ride"] = 350.63, ["Mega|Fly|Ride"] = 440}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.2, ["Fly"] = 26.1, ["Ride"] = 16.11, ["Fly|Ride"] = 67.92, ["Neon"] = 13.75, ["Neon|Fly"] = 61.3, ["Neon|Ride"] = 37.13, ["Neon|Fly|Ride"] = 78.4, ["Mega"] = 89.36, ["Mega|Ride"] = 130.98, ["Mega|Fly|Ride"] = 226.88}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 899.73, ["Fly"] = 1060.06, ["Ride"] = 907.5, ["Fly|Ride"] = 1012, ["Neon"] = 2603.28, ["Neon|Ride"] = 2722.11, ["Neon|Fly|Ride"] = 2310, ["Mega|Fly|Ride"] = 6187.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 158.13, ["Fly"] = 322.78, ["Ride"] = 167.99, ["Fly|Ride"] = 226.88, ["Neon"] = 680.9, ["Neon|Ride"] = 666.07, ["Neon|Fly|Ride"] = 708.65, ["Mega"] = 11346.82, ["Mega|Ride"] = 2950.19, ["Mega|Fly|Ride"] = 2727.53}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 86.45, ["Fly"] = 161.99, ["Ride"] = 100.38, ["Fly|Ride"] = 127.88, ["Neon|Ride"] = 333.89, ["Neon|Fly|Ride"] = 392.62, ["Mega|Ride"] = 1536.37, ["Mega|Fly|Ride"] = 1285.43}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 177.05, ["Fly"] = 206.25, ["Ride"] = 212.25, ["Fly|Ride"] = 298.38, ["Neon"] = 817.08, ["Neon|Ride"] = 770.47, ["Neon|Fly|Ride"] = 756.25, ["Mega"] = 11346.82, ["Mega|Fly|Ride"] = 2450.93}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 26.13, ["Fly"] = 137.5, ["Ride"] = 32.98, ["Fly|Ride"] = 68.75, ["Neon"] = 165, ["Neon|Ride"] = 122.38, ["Neon|Fly|Ride"] = 179.29, ["Mega|Ride"] = 645.32, ["Mega|Fly|Ride"] = 811.25}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 275, ["Ride"] = 332.74, ["Fly|Ride"] = 598.32, ["Neon"] = 973.23, ["Neon|Ride"] = 1074.56, ["Neon|Fly|Ride"] = 1121.08, ["Mega"] = 5500, ["Mega|Fly|Ride"] = 4201.74}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 126.75, ["Ride"] = 319.1, ["Fly|Ride"] = 152.08, ["Mega|Fly|Ride"] = 3523.84}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1168.75, ["Ride"] = 990, ["Fly|Ride"] = 1031.25, ["Neon"] = 13750, ["Neon|Ride"] = 4125, ["Neon|Fly|Ride"] = 4280.04, ["Mega"] = 54464.7, ["Mega|Fly|Ride"] = 17853.08}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 14.88, ["Fly"] = 63.24, ["Ride"] = 32.92, ["Fly|Ride"] = 91.88, ["Neon"] = 59.12, ["Neon|Ride"] = 83.96, ["Neon|Fly|Ride"] = 206.25, ["Mega"] = 275, ["Mega|Ride"] = 305.24, ["Mega|Fly|Ride"] = 478.6}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 49.5, ["Fly"] = 152.1, ["Ride"] = 73.02, ["Fly|Ride"] = 172.51, ["Neon"] = 161.98, ["Neon|Ride"] = 408.5, ["Neon|Fly|Ride"] = 565.07, ["Mega|Fly|Ride"] = 1347.5}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 96.56, ["Fly"] = 96.25, ["Ride"] = 79.73, ["Fly|Ride"] = 82.5, ["Neon|Ride"] = 430.38, ["Neon|Fly|Ride"] = 478.49, ["Mega|Fly|Ride"] = 1068.38}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1650, ["Ride"] = 1134.96, ["Fly|Ride"] = 983.13, ["Neon|Ride"] = 4812.5, ["Neon|Fly|Ride"] = 6050, ["Mega|Fly|Ride"] = 16500}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 402.88, ["Fly"] = 561.82, ["Ride"] = 602.61, ["Fly|Ride"] = 543.59, ["Neon|Fly|Ride"] = 1320, ["Mega|Fly|Ride"] = 8775.64}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 119.49, ["Ride"] = 137.5, ["Fly|Ride"] = 255.75, ["Neon"] = 575.37, ["Neon|Ride"] = 440, ["Neon|Fly|Ride"] = 550, ["Mega"] = 4538.74, ["Mega|Fly|Ride"] = 1806.42}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 5.48, ["Fly"] = 48.13, ["Ride"] = 23.08, ["Fly|Ride"] = 63.25, ["Neon"] = 79.78, ["Neon|Ride"] = 70.11, ["Neon|Fly|Ride"] = 158.33, ["Mega"] = 618.75, ["Mega|Ride"] = 479.88, ["Mega|Fly|Ride"] = 651.33}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 27.5, ["Fly"] = 82.5, ["Ride"] = 47.93, ["Fly|Ride"] = 75.21, ["Neon"] = 180.45, ["Neon|Fly"] = 240.6, ["Neon|Ride"] = 213.57, ["Neon|Fly|Ride"] = 188.65, ["Mega"] = 2176.63, ["Mega|Ride"] = 1361.63, ["Mega|Fly|Ride"] = 891.87}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 1134.38, ["Ride"] = 1151.41, ["Fly|Ride"] = 1168.75, ["Neon|Fly|Ride"] = 4123.63, ["Mega|Fly|Ride"] = 16491.47}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 825}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4537.49, ["Ride"] = 4993.2, ["Fly|Ride"] = 4691.35, ["Neon|Ride"] = 32521.11, ["Neon|Fly|Ride"] = 15125, ["Mega|Fly|Ride"] = 96826.88}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 144.64, ["Fly"] = 151.24, ["Ride"] = 453.94, ["Fly|Ride"] = 226.98, ["Neon"] = 1815.73, ["Neon|Ride"] = 680.82, ["Neon|Fly|Ride"] = 983.79, ["Mega"] = 6808.1, ["Mega|Ride"] = 3616.24, ["Mega|Fly|Ride"] = 3613.26}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 79.75, ["Fly"] = 152.1, ["Ride"] = 82.21, ["Fly|Ride"] = 352, ["Neon"] = 1209.73, ["Neon|Ride"] = 451.61, ["Neon|Fly|Ride"] = 539, ["Mega|Ride"] = 1633.96, ["Mega|Fly|Ride"] = 1647.57}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 9.34, ["Fly"] = 137.5, ["Ride"] = 30.02, ["Fly|Ride"] = 81.72, ["Neon"] = 56.75, ["Neon|Fly"] = 99.88, ["Neon|Ride"] = 79.75, ["Neon|Fly|Ride"] = 148.5, ["Mega"] = 352, ["Mega|Ride"] = 470.9, ["Mega|Fly|Ride"] = 598.13}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 19.25, ["Fly"] = 35.2, ["Ride"] = 27.91, ["Fly|Ride"] = 60.5, ["Neon|Ride"] = 159.53, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 1375, ["Mega|Fly|Ride"] = 697.23}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 15.94, ["Fly"] = 152.1, ["Ride"] = 33, ["Fly|Ride"] = 71.48, ["Neon"] = 152.08, ["Neon|Ride"] = 88.74, ["Neon|Fly|Ride"] = 195.19, ["Mega"] = 952.27, ["Mega|Ride"] = 2658.59, ["Mega|Fly|Ride"] = 782.94}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 4.12, ["Fly"] = 41.25, ["Ride"] = 19.25, ["Fly|Ride"] = 61.8, ["Neon"] = 24.28, ["Neon|Fly"] = 34.38, ["Neon|Ride"] = 40.08, ["Neon|Fly|Ride"] = 135.05, ["Mega"] = 316.25, ["Mega|Ride"] = 419.85, ["Mega|Fly|Ride"] = 448.21}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 25.85, ["Ride"] = 63.56, ["Fly|Ride"] = 161.87, ["Neon"] = 185.63, ["Neon|Ride"] = 108.63, ["Neon|Fly|Ride"] = 330, ["Mega"] = 605, ["Mega|Ride"] = 554.13}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 180.13, ["Fly"] = 244.75, ["Ride"] = 257.61, ["Fly|Ride"] = 304.15, ["Neon"] = 838.64, ["Neon|Ride"] = 687.48, ["Neon|Fly|Ride"] = 724.61, ["Mega"] = 3404.06, ["Mega|Ride"] = 3784.18, ["Mega|Fly|Ride"] = 2745.95}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.2, ["Fly"] = 19.25, ["Ride"] = 17.03, ["Fly|Ride"] = 47.14, ["Neon"] = 13.61, ["Neon|Fly"] = 98.74, ["Neon|Ride"] = 26.11, ["Neon|Fly|Ride"] = 61.88, ["Mega"] = 204.25, ["Mega|Ride"] = 233.48, ["Mega|Fly|Ride"] = 242.42}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 33.92, ["Fly"] = 134.73, ["Ride"] = 77.32, ["Fly|Ride"] = 129.25, ["Neon"] = 182.88, ["Neon|Fly"] = 453.94, ["Neon|Ride"] = 213.13, ["Neon|Fly|Ride"] = 299.75, ["Mega"] = 604.99, ["Mega|Ride"] = 725.64, ["Mega|Fly|Ride"] = 643.5}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 907.5, ["Ride"] = 1045, ["Fly|Ride"] = 983.13, ["Neon|Ride"] = 2062.5, ["Neon|Fly|Ride"] = 1680.25, ["Mega|Fly|Ride"] = 3987.5}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 35.75, ["Fly"] = 112.74, ["Ride"] = 47.89, ["Fly|Ride"] = 94.87, ["Neon|Ride"] = 389.16, ["Neon|Fly|Ride"] = 275, ["Mega"] = 1650, ["Mega|Fly|Ride"] = 1375.26}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 288.75, ["Ride"] = 303.01, ["Fly|Ride"] = 357.55, ["Neon|Ride"] = 1306.25, ["Neon|Fly|Ride"] = 1035.37, ["Mega|Fly|Ride"] = 4405.06}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 103.13, ["Fly"] = 121.11, ["Ride"] = 103.13, ["Fly|Ride"] = 137.5, ["Neon|Ride"] = 485.65, ["Neon|Fly|Ride"] = 481.25, ["Mega|Fly|Ride"] = 2278.52}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 632.5, ["Ride"] = 638.74, ["Fly|Ride"] = 715, ["Neon|Fly|Ride"] = 2345.39, ["Mega|Fly|Ride"] = 7644.98}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 15.12, ["Fly"] = 121.44, ["Ride"] = 41.25, ["Fly|Ride"] = 76.01, ["Neon"] = 77, ["Neon|Fly"] = 195.2, ["Neon|Ride"] = 112.2, ["Neon|Fly|Ride"] = 220.15, ["Mega"] = 550, ["Mega|Ride"] = 645.32, ["Mega|Fly|Ride"] = 550}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3850, ["Fly"] = 4126.9, ["Ride"] = 4400, ["Fly|Ride"] = 3341.25, ["Neon"] = 14504.15, ["Neon|Fly|Ride"] = 7049.63, ["Mega|Fly|Ride"] = 24484.63}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 65.99, ["Fly"] = 136.13, ["Ride"] = 72.66, ["Fly|Ride"] = 122.38, ["Neon|Ride"] = 412.5, ["Neon|Fly|Ride"] = 473, ["Mega"] = 2269.38, ["Mega|Fly|Ride"] = 1326.88}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.2, ["Fly"] = 20.63, ["Ride"] = 17.88, ["Fly|Ride"] = 61.3, ["Neon"] = 11.37, ["Neon|Fly"] = 53.23, ["Neon|Ride"] = 44.27, ["Neon|Fly|Ride"] = 71.5, ["Mega"] = 101.73, ["Mega|Fly"] = 473, ["Mega|Ride"] = 136.17, ["Mega|Fly|Ride"] = 165}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.75, ["Ride"] = 22.72, ["Fly|Ride"] = 63.56, ["Neon"] = 15.13, ["Neon|Ride"] = 44.27, ["Neon|Fly|Ride"] = 136.13, ["Mega"] = 195.3, ["Mega|Ride"] = 154, ["Mega|Fly|Ride"] = 446.88}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 48.11, ["Fly"] = 66.98, ["Ride"] = 61.3, ["Fly|Ride"] = 66, ["Neon|Ride"] = 756.85, ["Neon|Fly|Ride"] = 412.5, ["Mega|Fly|Ride"] = 1289.42}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 666.88, ["Ride"] = 732.36, ["Fly|Ride"] = 953.26, ["Neon"] = 3781.22, ["Neon|Ride"] = 4715.75, ["Neon|Fly|Ride"] = 3575, ["Mega"] = 13161.19, ["Mega|Fly|Ride"] = 13374.5}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3231.25, ["Ride"] = 3300, ["Fly|Ride"] = 3726.25}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 18.03, ["Fly"] = 40.81, ["Ride"] = 23.38, ["Fly|Ride"] = 44.92, ["Neon|Ride"] = 143, ["Neon|Fly|Ride"] = 137.49, ["Mega"] = 2723.25, ["Mega|Ride"] = 2117.22, ["Mega|Fly|Ride"] = 674.02}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 7.97, ["Fly"] = 77, ["Ride"] = 24.75, ["Fly|Ride"] = 72.86, ["Neon"] = 75.63, ["Neon|Fly"] = 148.67, ["Neon|Ride"] = 74.91, ["Neon|Fly|Ride"] = 134.75, ["Mega"] = 478.28, ["Mega|Ride"] = 439.15, ["Mega|Fly|Ride"] = 426.01}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 48.12, ["Fly"] = 272.39, ["Ride"] = 46.68, ["Fly|Ride"] = 89.38, ["Neon|Ride"] = 258.5, ["Neon|Fly|Ride"] = 323.13, ["Mega|Fly|Ride"] = 1031.25}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 233.74, ["Fly"] = 240.63, ["Ride"] = 225.5, ["Fly|Ride"] = 307.03, ["Neon|Ride"] = 875.88, ["Neon|Fly|Ride"] = 1053.14, ["Mega"] = 11346.82, ["Mega|Fly|Ride"] = 3025}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 4.13, ["Ride"] = 31.63, ["Fly|Ride"] = 161.98, ["Neon"] = 14.08, ["Neon|Fly"] = 687.5, ["Neon|Ride"] = 54.95, ["Neon|Fly|Ride"] = 160.57, ["Mega"] = 118.23, ["Mega|Fly"] = 687.5, ["Mega|Ride"] = 142.84, ["Mega|Fly|Ride"] = 256.45}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 124, ["Fly"] = 227, ["Ride"] = 156.75, ["Fly|Ride"] = 240.63, ["Neon|Fly"] = 756.94, ["Neon|Ride"] = 584.38, ["Neon|Fly|Ride"] = 755.7, ["Mega|Fly|Ride"] = 1925}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.2, ["Fly"] = 26.61, ["Ride"] = 18.18, ["Fly|Ride"] = 45.38, ["Neon"] = 16.83, ["Neon|Fly"] = 56.75, ["Neon|Ride"] = 41.25, ["Neon|Fly|Ride"] = 110, ["Mega"] = 264, ["Mega|Ride"] = 264, ["Mega|Fly|Ride"] = 406.34}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 261.25, ["Fly"] = 298.6, ["Ride"] = 227, ["Fly|Ride"] = 232.38, ["Neon"] = 1612.4, ["Neon|Ride"] = 2578.83, ["Neon|Fly|Ride"] = 1100, ["Mega"] = 11346.82, ["Mega|Fly|Ride"] = 4673.07}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.37, ["Fly"] = 55, ["Ride"] = 24.75, ["Fly|Ride"] = 90.8, ["Neon"] = 90.18, ["Neon|Fly"] = 121.43, ["Neon|Ride"] = 113.48, ["Neon|Fly|Ride"] = 151.68, ["Mega"] = 453.89, ["Mega|Ride"] = 635.43, ["Mega|Fly|Ride"] = 549.71}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.2, ["Ride"] = 24.74, ["Neon"] = 13.61, ["Neon|Ride"] = 24.75, ["Neon|Fly|Ride"] = 113.48, ["Mega"] = 92.13, ["Mega|Fly"] = 453.89, ["Mega|Ride"] = 125.01, ["Mega|Fly|Ride"] = 214.56}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.2, ["Neon"] = 4.02, ["Mega"] = 21.94}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.2, ["Fly"] = 67.38, ["Ride"] = 42.46, ["Fly|Ride"] = 108.63, ["Neon"] = 6.79, ["Neon|Ride"] = 70.13, ["Neon|Fly|Ride"] = 224.51, ["Mega"] = 57.75, ["Mega|Fly"] = 122.38, ["Mega|Ride"] = 88.74, ["Mega|Fly|Ride"] = 176}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 79.06, ["Fly"] = 550, ["Ride"] = 108.62, ["Fly|Ride"] = 218.7, ["Neon"] = 360.25, ["Neon|Ride"] = 309.38, ["Neon|Fly|Ride"] = 374, ["Mega|Fly|Ride"] = 1095.88}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.2, ["Fly"] = 27.48, ["Ride"] = 17.75, ["Fly|Ride"] = 137.5, ["Neon"] = 4.12, ["Neon|Ride"] = 27.48, ["Neon|Fly|Ride"] = 68.75, ["Mega"] = 147.78, ["Mega|Fly|Ride"] = 287.38}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 8.62, ["Ride"] = 86.26, ["Neon"] = 79.73, ["Neon|Fly"] = 145.05, ["Neon|Ride"] = 291.87, ["Mega"] = 566.22, ["Mega|Ride"] = 423.69, ["Mega|Fly|Ride"] = 502.06}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.2, ["Neon"] = 2.2, ["Neon|Ride"] = 30.25, ["Mega"] = 13.75, ["Mega|Ride"] = 42.98, ["Mega|Fly|Ride"] = 287.38}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.2, ["Fly"] = 19.58, ["Ride"] = 12.36, ["Neon"] = 2.2, ["Neon|Fly"] = 27.5, ["Neon|Ride"] = 13.58, ["Neon|Fly|Ride"] = 70.66, ["Mega"] = 9.57, ["Mega|Fly"] = 45.4, ["Mega|Ride"] = 20.61, ["Mega|Fly|Ride"] = 61.85}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.2, ["Fly"] = 15.13, ["Ride"] = 14.29, ["Fly|Ride"] = 41.53, ["Neon"] = 2.2, ["Neon|Fly"] = 40.87, ["Neon|Ride"] = 16.78, ["Neon|Fly|Ride"] = 61.75, ["Mega"] = 38.59, ["Mega|Ride"] = 63.72, ["Mega|Fly|Ride"] = 109.98}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.2, ["Neon"] = 2.2, ["Neon|Ride"] = 59.13, ["Neon|Fly|Ride"] = 102.13, ["Mega"] = 13.75, ["Mega|Ride"] = 85.91, ["Mega|Fly|Ride"] = 142.98}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.75, ["Fly"] = 29.9, ["Ride"] = 32.73, ["Fly|Ride"] = 45.73, ["Neon"] = 4.45, ["Neon|Fly"] = 34.38, ["Neon|Ride"] = 24.18, ["Neon|Fly|Ride"] = 80.99, ["Mega"] = 28.88, ["Mega|Fly"] = 159.53, ["Mega|Ride"] = 53.29, ["Mega|Fly|Ride"] = 108.63}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.2, ["Neon"] = 2.2, ["Mega"] = 13.17, ["Mega|Ride"] = 137.5}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.2, ["Fly"] = 30.56, ["Ride"] = 19.23, ["Fly|Ride"] = 77.19, ["Neon"] = 6.86, ["Neon|Fly"] = 41.25, ["Neon|Ride"] = 23.38, ["Neon|Fly|Ride"] = 94.53, ["Mega"] = 62.79, ["Mega|Fly"] = 121.42, ["Mega|Ride"] = 68.73, ["Mega|Fly|Ride"] = 152.06}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.2, ["Ride"] = 27.81, ["Fly|Ride"] = 88.53, ["Neon"] = 2.2, ["Neon|Ride"] = 107.79, ["Neon|Fly|Ride"] = 333.49, ["Mega"] = 11, ["Mega|Ride"] = 50.87}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.2, ["Ride"] = 147.13, ["Fly|Ride"] = 145.85, ["Neon"] = 15.13, ["Mega"] = 275, ["Mega|Fly"] = 412.5, ["Mega|Fly|Ride"] = 542.45}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.2, ["Ride"] = 34.38, ["Neon"] = 31.63}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.2, ["Ride"] = 22.72, ["Neon"] = 3.77, ["Neon|Fly"] = 206.25, ["Neon|Ride"] = 34.36, ["Mega"] = 20.22, ["Mega|Ride"] = 93.5, ["Mega|Fly|Ride"] = 152.06}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.2, ["Fly"] = 30.66, ["Ride"] = 16.49, ["Fly|Ride"] = 82.5, ["Neon"] = 2.2, ["Neon|Fly"] = 26.43, ["Neon|Ride"] = 15.13, ["Neon|Fly|Ride"] = 32.83, ["Mega"] = 10.2, ["Mega|Ride"] = 20, ["Mega|Fly|Ride"] = 62.74}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.2}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 4.07, ["Fly"] = 75.63, ["Ride"] = 228.25, ["Neon"] = 68.74}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.2, ["Fly"] = 55, ["Ride"] = 46.75, ["Neon"] = 4.12, ["Neon|Ride"] = 43.14, ["Neon|Fly|Ride"] = 70.37, ["Mega"] = 19.25, ["Mega|Fly"] = 70.37, ["Mega|Ride"] = 53.34, ["Mega|Fly|Ride"] = 170.22}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.75, ["Ride"] = 61.88, ["Neon"] = 16.48, ["Mega"] = 75.98, ["Mega|Ride"] = 242.84, ["Mega|Fly|Ride"] = 239.01}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.2, ["Fly"] = 20.61, ["Ride"] = 21.07, ["Fly|Ride"] = 206.56, ["Neon"] = 24.07, ["Neon|Ride"] = 94.88, ["Neon|Fly|Ride"] = 112.97, ["Mega"] = 179.29, ["Mega|Fly|Ride"] = 453.89}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.2, ["Fly"] = 13.06, ["Ride"] = 24.73, ["Fly|Ride"] = 53.35, ["Neon"] = 2.2, ["Neon|Fly"] = 16.5, ["Neon|Ride"] = 13.45, ["Neon|Fly|Ride"] = 27.48, ["Mega"] = 9.62, ["Mega|Fly"] = 30.65, ["Mega|Ride"] = 22, ["Mega|Fly|Ride"] = 53.63}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.2, ["Fly"] = 22.72, ["Ride"] = 28.85, ["Fly|Ride"] = 52.44, ["Neon"] = 24.75, ["Neon|Ride"] = 94.88, ["Neon|Fly|Ride"] = 206.25, ["Mega"] = 148.5, ["Mega|Ride"] = 302.98, ["Mega|Fly|Ride"] = 347.88}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 6.19, ["Fly|Ride"] = 161.98, ["Neon"] = 68.7, ["Neon|Ride"] = 322.68, ["Neon|Fly|Ride"] = 275, ["Mega"] = 318.99, ["Mega|Ride"] = 453.89, ["Mega|Fly|Ride"] = 732.2}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.2, ["Fly"] = 17.03, ["Ride"] = 15.98, ["Neon"] = 2.2, ["Neon|Fly"] = 29.95, ["Neon|Ride"] = 14.22, ["Neon|Fly|Ride"] = 52.72, ["Mega"] = 24.18, ["Mega|Ride"] = 45.28, ["Mega|Fly|Ride"] = 149.86}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.2, ["Neon"] = 12.1, ["Neon|Ride"] = 68.75, ["Mega"] = 41.24, ["Mega|Fly"] = 128.12, ["Mega|Ride"] = 123.75, ["Mega|Fly|Ride"] = 322.68}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.2, ["Fly|Ride"] = 137.5, ["Neon"] = 5.49, ["Neon|Ride"] = 61.88, ["Neon|Fly|Ride"] = 325.15, ["Mega"] = 28.88, ["Mega|Ride"] = 45.4, ["Mega|Fly|Ride"] = 177.48}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.2, ["Ride"] = 20.61, ["Neon"] = 2.2, ["Neon|Fly"] = 42.63, ["Neon|Ride"] = 19.25, ["Neon|Fly|Ride"] = 54.98, ["Mega"] = 12.37, ["Mega|Ride"] = 26.13, ["Mega|Fly|Ride"] = 105.54}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.2, ["Fly"] = 30.66, ["Ride"] = 16.17, ["Fly|Ride"] = 61.79, ["Neon"] = 12.49, ["Neon|Ride"] = 25.83, ["Mega"] = 75.84, ["Mega|Ride"] = 82.5}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.2, ["Ride"] = 25.67, ["Neon"] = 4.12, ["Neon|Fly"] = 27.26, ["Mega"] = 36.22, ["Mega|Ride"] = 96.24, ["Mega|Fly|Ride"] = 204.25}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.2, ["Fly"] = 24.99, ["Ride"] = 18.15, ["Fly|Ride"] = 36.01, ["Neon"] = 5.65, ["Neon|Fly"] = 72.65, ["Neon|Ride"] = 25.63, ["Neon|Fly|Ride"] = 93.27, ["Mega"] = 120.98, ["Mega|Ride"] = 126.86, ["Mega|Fly|Ride"] = 250.23}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.75, ["Ride"] = 50.82, ["Neon|Ride"] = 302.98, ["Mega"] = 204.25, ["Mega|Fly|Ride"] = 1248.16}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.2, ["Ride"] = 17.84, ["Fly|Ride"] = 40.86, ["Neon"] = 8.19, ["Neon|Fly"] = 45.38, ["Neon|Ride"] = 23.3, ["Mega"] = 330, ["Mega|Fly|Ride"] = 209.17}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 4.39, ["Fly"] = 28.85, ["Ride"] = 19.22, ["Fly|Ride"] = 35.75, ["Neon"] = 16.05, ["Neon|Fly"] = 61.3, ["Neon|Ride"] = 29.21, ["Neon|Fly|Ride"] = 81.34, ["Mega"] = 143, ["Mega|Ride"] = 192.43, ["Mega|Fly|Ride"] = 165}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.2, ["Ride"] = 274999.99, ["Neon"] = 43.78, ["Neon|Ride"] = 161.95, ["Mega"] = 225.81, ["Mega|Ride"] = 453.89}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 12.36, ["Neon"] = 303.01}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.2, ["Neon"] = 65.28, ["Neon|Ride"] = 27.5, ["Mega"] = 297, ["Mega|Ride"] = 297.21}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 5.2, ["Ride"] = 34.37, ["Neon"] = 64.68, ["Neon|Ride"] = 75.63, ["Neon|Fly|Ride"] = 275, ["Mega"] = 305.25, ["Mega|Ride"] = 386.15, ["Mega|Fly|Ride"] = 412.5}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.2, ["Neon"] = 2.2, ["Mega"] = 16.49, ["Mega|Ride"] = 66, ["Mega|Fly|Ride"] = 315.46}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 66}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 2.2, ["Fly"] = 30.66, ["Ride"] = 19.31, ["Fly|Ride"] = 50.88, ["Neon"] = 42.63, ["Neon|Fly"] = 68.75, ["Neon|Ride"] = 39.71, ["Neon|Fly|Ride"] = 101.09, ["Mega"] = 254.38, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 270.81}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.2, ["Ride"] = 26.13, ["Fly|Ride"] = 64.29, ["Neon"] = 4.12, ["Neon|Ride"] = 21.32, ["Neon|Fly|Ride"] = 66, ["Mega"] = 35.75, ["Mega|Ride"] = 52.18, ["Mega|Fly|Ride"] = 1375}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.2, ["Ride"] = 115.78, ["Fly|Ride"] = 113.49, ["Neon"] = 6.87, ["Neon|Ride"] = 20.63, ["Neon|Fly|Ride"] = 123.75, ["Mega"] = 32.32, ["Mega|Ride"] = 57.67, ["Mega|Fly|Ride"] = 132.13}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.2, ["Fly"] = 48.01, ["Ride"] = 28.71, ["Fly|Ride"] = 65.28, ["Neon"] = 8.44, ["Neon|Ride"] = 30.01, ["Mega"] = 87.76, ["Mega|Fly|Ride"] = 262.13}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 5.08, ["Ride"] = 34.31, ["Neon"] = 42.63, ["Neon|Ride"] = 907.76, ["Mega"] = 152.06, ["Mega|Ride"] = 277.75, ["Mega|Fly|Ride"] = 706.92}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.2, ["Ride"] = 32.28, ["Neon"] = 2.2, ["Neon|Fly"] = 34.38, ["Mega"] = 14.38, ["Mega|Ride"] = 47.14, ["Mega|Fly|Ride"] = 128.01}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.2}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.2, ["Fly"] = 21.73, ["Ride"] = 15.11, ["Fly|Ride"] = 76.05, ["Neon"] = 3.56, ["Neon|Fly"] = 40.42, ["Neon|Ride"] = 20.61, ["Neon|Fly|Ride"] = 81.71, ["Mega"] = 31.62, ["Mega|Fly"] = 106.67, ["Mega|Ride"] = 48.11, ["Mega|Fly|Ride"] = 119.19}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.2, ["Fly"] = 18.01, ["Ride"] = 21.98, ["Fly|Ride"] = 48.05, ["Neon"] = 5.49, ["Neon|Fly"] = 34.38, ["Neon|Ride"] = 19.18, ["Neon|Fly|Ride"] = 64.55, ["Mega"] = 66, ["Mega|Ride"] = 119.98, ["Mega|Fly|Ride"] = 111.21}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.2, ["Ride"] = 70.11, ["Fly|Ride"] = 78.38, ["Neon"] = 2.75, ["Neon|Ride"] = 68.41, ["Neon|Fly|Ride"] = 82.5, ["Mega"] = 22, ["Mega|Ride"] = 38.5, ["Mega|Fly|Ride"] = 120.96}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.2, ["Neon"] = 4.1, ["Neon|Fly"] = 123.75, ["Neon|Fly|Ride"] = 137.5, ["Mega"] = 16.5, ["Mega|Fly"] = 104.5, ["Mega|Ride"] = 54.87, ["Mega|Fly|Ride"] = 181.28}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.2, ["Fly"] = 27.5, ["Ride"] = 25.59, ["Neon"] = 4.13, ["Neon|Fly"] = 48.13, ["Neon|Ride"] = 24.99, ["Neon|Fly|Ride"] = 391.87, ["Mega"] = 20.61, ["Mega|Fly"] = 88, ["Mega|Ride"] = 34.3, ["Mega|Fly|Ride"] = 101.74}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.2, ["Neon"] = 2.2, ["Mega"] = 15.13, ["Mega|Ride"] = 118.25}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.2, ["Ride"] = 121.43, ["Neon"] = 2.75, ["Neon|Fly"] = 152.08, ["Neon|Ride"] = 97.63, ["Neon|Fly|Ride"] = 440, ["Mega"] = 20.2, ["Mega|Ride"] = 97.85}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.2, ["Fly"] = 18132.29, ["Ride"] = 16.94, ["Fly|Ride"] = 41.22, ["Neon"] = 4.04, ["Neon|Fly"] = 27.26, ["Neon|Ride"] = 19.94, ["Neon|Fly|Ride"] = 55, ["Mega"] = 38.46, ["Mega|Ride"] = 65.83, ["Mega|Fly|Ride"] = 104.23}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 10.97, ["Ride"] = 55.62, ["Neon"] = 108.27, ["Neon|Ride"] = 152.06, ["Mega"] = 605.93, ["Mega|Ride"] = 435.88, ["Mega|Fly|Ride"] = 590.06}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.75, ["Ride"] = 31.63, ["Fly|Ride"] = 206.25, ["Neon"] = 60.5, ["Mega"] = 299.7}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.59, ["Ride"] = 30.25, ["Fly|Ride"] = 442.13, ["Neon"] = 13.74, ["Neon|Ride"] = 46.74, ["Mega"] = 158.13, ["Mega|Ride"] = 152.06, ["Mega|Fly|Ride"] = 190.88}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.2, ["Fly"] = 12.93, ["Ride"] = 12.34, ["Neon"] = 2.2, ["Neon|Fly"] = 17.03, ["Neon|Ride"] = 11.74, ["Neon|Fly|Ride"] = 34.37, ["Mega"] = 11, ["Mega|Fly"] = 23.37, ["Mega|Ride"] = 27.24, ["Mega|Fly|Ride"] = 56.37}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 4.12, ["Neon"] = 22.64, ["Neon|Fly"] = 152.08, ["Neon|Ride"] = 41.25, ["Neon|Fly|Ride"] = 412.5, ["Mega"] = 68.75, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 226.95}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.2, ["Ride"] = 32.99, ["Neon"] = 2.2, ["Neon|Fly"] = 27.5, ["Neon|Ride"] = 34.05, ["Neon|Fly|Ride"] = 82.35, ["Mega"] = 9.6, ["Mega|Ride"] = 48.07, ["Mega|Fly|Ride"] = 208.32}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.2, ["Ride"] = 59.03, ["Neon"] = 2.75, ["Neon|Fly"] = 44, ["Mega"] = 9.54, ["Mega|Ride"] = 118.25}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.2, ["Ride"] = 17.88, ["Fly|Ride"] = 52.25, ["Neon"] = 8.95, ["Neon|Fly"] = 80.56, ["Neon|Ride"] = 27.5, ["Neon|Fly|Ride"] = 113.6, ["Mega"] = 100.38, ["Mega|Ride"] = 103.27, ["Mega|Fly|Ride"] = 270.6}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 216.77, ["Ride"] = 188.65, ["Fly|Ride"] = 412.5, ["Neon"] = 1210.86, ["Neon|Ride"] = 1210.72, ["Neon|Fly|Ride"] = 984.05, ["Mega"] = 9077.46, ["Mega|Fly|Ride"] = 3510.71}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.2, ["Fly|Ride"] = 161.98, ["Neon"] = 9.62, ["Neon|Ride"] = 49.5, ["Mega"] = 96.24, ["Mega|Fly|Ride"] = 412.1}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 4.13, ["Fly"] = 108.62, ["Ride"] = 38.5, ["Neon"] = 17.03, ["Neon|Ride"] = 149.88, ["Neon|Fly|Ride"] = 269.5, ["Mega"] = 240.56, ["Mega|Ride"] = 429.91, ["Mega|Fly|Ride"] = 435.6}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.2, ["Fly"] = 23.38, ["Ride"] = 15.13, ["Fly|Ride"] = 44.86, ["Neon"] = 6.88, ["Neon|Fly"] = 45.38, ["Neon|Ride"] = 29.51, ["Neon|Fly|Ride"] = 64.63, ["Mega"] = 52.25, ["Mega|Ride"] = 76.04, ["Mega|Fly|Ride"] = 131.63}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.2, ["Fly"] = 38.6, ["Ride"] = 23.38, ["Fly|Ride"] = 131.66, ["Neon"] = 8.93, ["Neon|Fly"] = 45.41, ["Neon|Ride"] = 108.45, ["Mega"] = 302.98, ["Mega|Ride"] = 302.98}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.3, ["Fly"] = 27.49, ["Ride"] = 17.47, ["Fly|Ride"] = 37.13, ["Neon"] = 26.68, ["Neon|Ride"] = 86.26, ["Neon|Fly|Ride"] = 96.94, ["Mega"] = 151.25, ["Mega|Ride"] = 274.39, ["Mega|Fly|Ride"] = 288.23}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 8.19, ["Ride"] = 30.66, ["Fly|Ride"] = 258.5, ["Neon"] = 55, ["Neon|Ride"] = 30.65, ["Neon|Fly|Ride"] = 674.02, ["Mega"] = 243.38, ["Mega|Ride"] = 242.84, ["Mega|Fly|Ride"] = 383.9}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.2, ["Fly"] = 19.22, ["Ride"] = 17.03, ["Fly|Ride"] = 41.62, ["Neon"] = 4.55, ["Neon|Fly"] = 24.99, ["Neon|Ride"] = 23.36, ["Neon|Fly|Ride"] = 59.55, ["Mega"] = 244.75, ["Mega|Ride"] = 292.77, ["Mega|Fly|Ride"] = 206.25}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 68.75, ["Fly"] = 106.7, ["Ride"] = 103.26, ["Fly|Ride"] = 136.27, ["Neon"] = 321.75, ["Neon|Fly"] = 275, ["Neon|Ride"] = 319.28, ["Neon|Fly|Ride"] = 330, ["Mega|Ride"] = 1497.59, ["Mega|Fly|Ride"] = 1506.87}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 260.35, ["Fly"] = 403.76, ["Ride"] = 297, ["Fly|Ride"] = 357.5, ["Neon"] = 907.88, ["Neon|Ride"] = 1142.63, ["Neon|Fly|Ride"] = 1041.65, ["Mega"] = 11346.82, ["Mega|Fly|Ride"] = 4189.68}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 67.63, ["Fly"] = 88, ["Ride"] = 89.68, ["Fly|Ride"] = 113.47, ["Neon"] = 385, ["Neon|Ride"] = 433.46, ["Neon|Fly|Ride"] = 412.5, ["Mega|Fly|Ride"] = 1758.63}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 2.69, ["Ride"] = 34.06, ["Fly|Ride"] = 106.68, ["Neon"] = 20.52, ["Neon|Ride"] = 61.29, ["Neon|Fly|Ride"] = 322.68, ["Mega"] = 134.17, ["Mega|Ride"] = 152.06, ["Mega|Fly|Ride"] = 273.63}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 10.84, ["Ride"] = 25.11, ["Fly|Ride"] = 143.05, ["Neon"] = 41.25, ["Neon|Ride"] = 48.13, ["Neon|Fly|Ride"] = 302.98, ["Mega"] = 363.11, ["Mega|Ride"] = 326.01, ["Mega|Fly|Ride"] = 393.32}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.2, ["Fly"] = 27.5, ["Ride"] = 24.99, ["Fly|Ride"] = 45.38, ["Neon"] = 4.01, ["Neon|Ride"] = 22.71, ["Neon|Fly|Ride"] = 54.48, ["Mega"] = 52.22, ["Mega|Fly"] = 96.25, ["Mega|Ride"] = 135.05, ["Mega|Fly|Ride"] = 272.34}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 4.1, ["Fly"] = 44, ["Ride"] = 27.5, ["Fly|Ride"] = 68.75, ["Neon"] = 30.25, ["Neon|Ride"] = 93.43, ["Neon|Fly|Ride"] = 145.03, ["Mega"] = 301.83, ["Mega|Ride"] = 1251.97, ["Mega|Fly|Ride"] = 247.26}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.2, ["Fly"] = 13.31, ["Ride"] = 17.03, ["Fly|Ride"] = 43.99, ["Neon"] = 16.5, ["Neon|Fly"] = 70.37, ["Neon|Ride"] = 31.59, ["Neon|Fly|Ride"] = 70.37, ["Mega"] = 130.63, ["Mega|Ride"] = 120.85, ["Mega|Fly|Ride"] = 274.61}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.2, ["Ride"] = 21.58, ["Fly|Ride"] = 343.75, ["Neon"] = 32.64, ["Neon|Ride"] = 96.25, ["Mega"] = 275.06, ["Mega|Fly|Ride"] = 340.42}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.2, ["Fly"] = 30.66, ["Ride"] = 16.49, ["Neon"] = 2.2, ["Neon|Ride"] = 17.03, ["Neon|Fly|Ride"] = 82.5, ["Mega"] = 12.14, ["Mega|Ride"] = 29.52, ["Mega|Fly|Ride"] = 85.25}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 3.41, ["Fly"] = 29.1, ["Ride"] = 16.54, ["Fly|Ride"] = 54.5, ["Neon"] = 13.23, ["Neon|Fly"] = 76.05, ["Neon|Ride"] = 32.1, ["Neon|Fly|Ride"] = 68.75, ["Mega"] = 108.63, ["Mega|Ride"] = 148.64, ["Mega|Fly|Ride"] = 181.5}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.2, ["Fly"] = 30.66, ["Ride"] = 18.1, ["Fly|Ride"] = 96.25, ["Neon"] = 20.44, ["Neon|Ride"] = 61.29, ["Neon|Fly|Ride"] = 121.42, ["Mega"] = 133.91, ["Mega|Fly|Ride"] = 284.63}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 112.75, ["Ride"] = 154, ["Fly|Ride"] = 226.09, ["Neon"] = 588.98, ["Neon|Fly"] = 551.38, ["Neon|Ride"] = 462, ["Neon|Fly|Ride"] = 548.62, ["Mega"] = 1967.55, ["Mega|Fly|Ride"] = 1512.5}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 13.75, ["Ride"] = 90.8, ["Neon"] = 49.92, ["Neon|Ride"] = 61.29, ["Neon|Fly|Ride"] = 953.15, ["Mega"] = 295.33, ["Mega|Ride"] = 466.13, ["Mega|Fly|Ride"] = 439.15}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.2, ["Fly"] = 27.5, ["Ride"] = 16.67, ["Fly|Ride"] = 72.96, ["Neon"] = 11, ["Neon|Fly"] = 161.98, ["Neon|Ride"] = 27.5, ["Neon|Fly|Ride"] = 111.36, ["Mega"] = 256.03, ["Mega|Ride"] = 221.28, ["Mega|Fly|Ride"] = 427.62}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 17.03, ["Ride"] = 109.39, ["Fly|Ride"] = 220.17, ["Neon"] = 84.19, ["Neon|Ride"] = 89.28, ["Neon|Fly|Ride"] = 302.98, ["Mega"] = 429.24, ["Mega|Ride"] = 446.88, ["Mega|Fly|Ride"] = 467.5}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 2.75}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.2, ["Ride"] = 30.25, ["Neon"] = 65.28, ["Neon|Fly|Ride"] = 644.85, ["Mega"] = 288.75, ["Mega|Ride"] = 907.76, ["Mega|Fly|Ride"] = 786.54}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 35.52, ["Fly"] = 34.38, ["Ride"] = 30.25, ["Fly|Ride"] = 47.05, ["Neon|Fly"] = 106666.66, ["Neon|Ride"] = 195.78, ["Neon|Fly|Ride"] = 281.88, ["Mega"] = 2269.38, ["Mega|Fly|Ride"] = 605}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.2, ["Ride"] = 18.18, ["Neon"] = 2.2, ["Neon|Ride"] = 29.96, ["Neon|Fly|Ride"] = 117.41, ["Mega"] = 21.76, ["Mega|Fly"] = 258.72, ["Mega|Ride"] = 79.44, ["Mega|Fly|Ride"] = 160.87}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 2.2, ["Fly"] = 35.2, ["Ride"] = 40.81, ["Neon"] = 32.64, ["Neon|Fly|Ride"] = 227.2, ["Mega"] = 289.45, ["Mega|Fly"] = 403.64, ["Mega|Fly|Ride"] = 288.23}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.2, ["Fly"] = 29.96, ["Ride"] = 20.44, ["Fly|Ride"] = 53.35, ["Neon"] = 20.44, ["Neon|Ride"] = 27.5, ["Neon|Fly|Ride"] = 66, ["Mega"] = 119.65, ["Mega|Ride"] = 122.37, ["Mega|Fly|Ride"] = 242.76}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.2, ["Ride"] = 68.75, ["Fly|Ride"] = 135.06, ["Neon"] = 4.07, ["Neon|Ride"] = 25.08, ["Neon|Fly|Ride"] = 90.79, ["Mega"] = 28.87, ["Mega|Ride"] = 68.75, ["Mega|Fly|Ride"] = 233.75}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 26.11, ["Ride"] = 75.96, ["Neon"] = 180.4, ["Neon|Fly"] = 303.01, ["Neon|Ride"] = 236.5, ["Mega"] = 713.63, ["Mega|Ride"] = 764.49, ["Mega|Fly|Ride"] = 865.17}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.77, ["Fly"] = 68.75, ["Ride"] = 33, ["Fly|Ride"] = 178.74, ["Neon"] = 120.31, ["Mega"] = 217.25, ["Mega|Ride"] = 207.45, ["Mega|Fly|Ride"] = 1017.01}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.2, ["Fly"] = 34.36, ["Ride"] = 22.59, ["Fly|Ride"] = 45.41, ["Neon"] = 15.11, ["Neon|Fly"] = 66.94, ["Neon|Ride"] = 32.64, ["Neon|Fly|Ride"] = 86.18, ["Mega"] = 206.03, ["Mega|Ride"] = 137.5, ["Mega|Fly|Ride"] = 191.13}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 152.1, ["Fly"] = 453.75, ["Ride"] = 150.43, ["Neon"] = 19188.4, ["Mega|Ride"] = 1837, ["Mega|Fly|Ride"] = 1825.45}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 9.61, ["Ride"] = 31.63, ["Fly|Ride"] = 68.75, ["Neon"] = 61.88, ["Neon|Ride"] = 61.88, ["Neon|Fly|Ride"] = 137.38, ["Mega"] = 363, ["Mega|Ride"] = 301.12, ["Mega|Fly|Ride"] = 386.72}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 97.61, ["Ride"] = 111.38, ["Fly|Ride"] = 199.41, ["Neon"] = 232.65, ["Neon|Ride"] = 300.45, ["Neon|Fly|Ride"] = 416.39, ["Mega"] = 1004.1, ["Mega|Ride"] = 959.06, ["Mega|Fly|Ride"] = 952.01}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 20.44, ["Ride"] = 56.38, ["Fly|Ride"] = 7376.33, ["Neon"] = 110, ["Neon|Ride"] = 136.17, ["Neon|Fly|Ride"] = 110, ["Mega"] = 725.08, ["Mega|Ride"] = 320.38, ["Mega|Fly|Ride"] = 618.75}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 16.86, ["Fly"] = 30.66, ["Ride"] = 32.64, ["Neon|Ride"] = 65.21, ["Neon|Fly|Ride"] = 221.89, ["Mega|Ride"] = 567.36, ["Mega|Fly|Ride"] = 495}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 14.99, ["Ride"] = 49.93, ["Fly|Ride"] = 145.75, ["Neon"] = 97.44, ["Neon|Ride"] = 129.32, ["Neon|Fly|Ride"] = 288.23, ["Mega"] = 449.35, ["Mega|Ride"] = 316.25, ["Mega|Fly|Ride"] = 519.34}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 9.61, ["Ride"] = 42.32, ["Neon"] = 65.11, ["Neon|Fly"] = 121.43, ["Neon|Ride"] = 75.22, ["Neon|Fly|Ride"] = 81.13, ["Mega"] = 237.88, ["Mega|Ride"] = 356.51, ["Mega|Fly|Ride"] = 398.8}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.2, ["Fly"] = 57.75, ["Neon"] = 2.2, ["Neon|Fly"] = 30.66, ["Neon|Ride"] = 47.89, ["Mega"] = 10.99, ["Mega|Ride"] = 57.75, ["Mega|Fly|Ride"] = 756.85}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 4.13, ["Ride"] = 219.99, ["Neon"] = 10.99, ["Neon|Ride"] = 62.4, ["Mega"] = 89.38, ["Mega|Ride"] = 204.25, ["Mega|Fly|Ride"] = 340.42}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 4.07, ["Neon"] = 27.46, ["Neon|Ride"] = 309.38, ["Mega"] = 352, ["Mega|Fly|Ride"] = 411.4}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 4.12, ["Ride"] = 61.3, ["Neon"] = 17.88, ["Neon|Ride"] = 82.47, ["Neon|Fly|Ride"] = 165, ["Mega"] = 95.15, ["Mega|Ride"] = 165, ["Mega|Fly|Ride"] = 524.57}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 604.41, ["Ride"] = 684.75, ["Fly|Ride"] = 756.25, ["Neon"] = 1941.68, ["Neon|Ride"] = 1503.37, ["Neon|Fly|Ride"] = 1925, ["Mega|Fly|Ride"] = 6158.9}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 4.13, ["Fly"] = 61.3, ["Ride"] = 21.98, ["Fly|Ride"] = 74.95, ["Neon"] = 27.38, ["Neon|Ride"] = 85.36, ["Neon|Fly|Ride"] = 178.75, ["Mega"] = 230.09, ["Mega|Ride"] = 210.29}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 10.86, ["Fly"] = 74.25, ["Ride"] = 23.59, ["Fly|Ride"] = 74.13, ["Neon"] = 42.6, ["Neon|Fly"] = 330, ["Neon|Ride"] = 83.14, ["Neon|Fly|Ride"] = 82.48, ["Mega"] = 274.33, ["Mega|Ride"] = 266.37, ["Mega|Fly|Ride"] = 352}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.68, ["Ride"] = 38.11, ["Fly|Ride"] = 340.45, ["Neon"] = 13.63, ["Mega"] = 302.98, ["Mega|Ride"] = 334.75, ["Mega|Fly|Ride"] = 479.2}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.2, ["Fly"] = 34.06, ["Ride"] = 30.66, ["Fly|Ride"] = 68.75, ["Neon"] = 8.11, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 110, ["Mega"] = 57.74, ["Mega|Fly"] = 177.38, ["Mega|Ride"] = 97.63, ["Mega|Fly|Ride"] = 200.75}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.2, ["Ride"] = 20.44, ["Neon"] = 2.2, ["Neon|Ride"] = 27.24, ["Mega"] = 16.5, ["Mega|Ride"] = 85.12, ["Mega|Fly|Ride"] = 251.04}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 2723.58}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 7.15, ["Fly|Ride"] = 61.3, ["Neon"] = 92.05, ["Neon|Ride"] = 70.13, ["Neon|Fly|Ride"] = 224.79, ["Mega"] = 290.49, ["Mega|Ride"] = 302.5, ["Mega|Fly|Ride"] = 993.25}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.2, ["Neon"] = 6.79, ["Neon|Ride"] = 68.09, ["Mega"] = 42.63, ["Mega|Ride"] = 148.6, ["Mega|Fly|Ride"] = 373.32}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.2, ["Fly"] = 44.32, ["Ride"] = 18.15, ["Fly|Ride"] = 274.99, ["Neon"] = 11.22, ["Neon|Fly"] = 44, ["Neon|Ride"] = 47.68, ["Neon|Fly|Ride"] = 204.27, ["Mega"] = 82.48, ["Mega|Ride"] = 128.23, ["Mega|Fly|Ride"] = 216.74}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 563.75, ["Ride"] = 541.75, ["Fly|Ride"] = 794.39, ["Neon"] = 2538.24, ["Neon|Ride"] = 1264.99, ["Neon|Fly|Ride"] = 1815.5, ["Mega|Fly|Ride"] = 7111.05}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 8.23, ["Fly"] = 206.25, ["Ride"] = 75.51, ["Neon"] = 43.51, ["Neon|Ride"] = 136.17, ["Mega"] = 221.38, ["Mega|Fly|Ride"] = 453.89}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.2, ["Ride"] = 20.63, ["Neon"] = 2.2, ["Neon|Ride"] = 45.4, ["Neon|Fly|Ride"] = 133.45, ["Mega"] = 26.09, ["Mega|Fly"] = 130.63, ["Mega|Ride"] = 82.36, ["Mega|Fly|Ride"] = 222.75}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.2, ["Ride"] = 27.49, ["Neon"] = 2.2, ["Neon|Ride"] = 55, ["Mega"] = 20.61, ["Mega|Ride"] = 110, ["Mega|Fly|Ride"] = 376.07}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 8.23, ["Fly"] = 63.25, ["Ride"] = 32.07, ["Fly|Ride"] = 118.03, ["Neon"] = 64.82, ["Neon|Ride"] = 51.04, ["Neon|Fly|Ride"] = 160.88, ["Mega"] = 289.71, ["Mega|Fly"] = 302.98, ["Mega|Ride"] = 260.42, ["Mega|Fly|Ride"] = 286}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 8.73, ["Neon"] = 85.11, ["Neon|Fly|Ride"] = 896.49, ["Mega"] = 453.89, ["Mega|Ride"] = 873.72, ["Mega|Fly|Ride"] = 1000.32}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 9.68, ["Fly|Ride"] = 106.68, ["Neon"] = 102.15, ["Neon|Ride"] = 61.29, ["Mega"] = 320.95, ["Mega|Fly|Ride"] = 966.77}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 20.63, ["Ride"] = 55, ["Fly|Ride"] = 68.75, ["Neon"] = 115.5, ["Neon|Ride"] = 131.94, ["Neon|Fly|Ride"] = 294.94, ["Mega"] = 530.75, ["Mega|Ride"] = 412.5, ["Mega|Fly|Ride"] = 655.88}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 343.75, ["Ride"] = 508.75, ["Fly|Ride"] = 645.45, ["Neon"] = 3177.5, ["Neon|Ride"] = 1810.96, ["Neon|Fly|Ride"] = 1513.68, ["Mega|Fly|Ride"] = 3712.5}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.61, ["Ride"] = 17.88, ["Fly|Ride"] = 106.68, ["Neon"] = 54.95, ["Neon|Ride"] = 67.92, ["Neon|Fly|Ride"] = 76.04, ["Mega|Ride"] = 264.04, ["Mega|Fly|Ride"] = 322.68}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.73, ["Ride"] = 76.05, ["Fly|Ride"] = 303.01, ["Neon"] = 27.5, ["Neon|Fly"] = 167.75, ["Neon|Ride"] = 98.73, ["Mega"] = 1361.63, ["Mega|Fly|Ride"] = 1286.74}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 7.63, ["Ride"] = 30.66, ["Fly|Ride"] = 152.08, ["Neon"] = 26.13, ["Neon|Ride"] = 94.87, ["Neon|Fly|Ride"] = 162.13, ["Mega"] = 165.68, ["Mega|Ride"] = 242, ["Mega|Fly|Ride"] = 329.98}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.2, ["Ride"] = 21.76, ["Fly|Ride"] = 74.34, ["Neon"] = 6.31, ["Neon|Ride"] = 110, ["Mega"] = 38.32, ["Mega|Ride"] = 105.88, ["Mega|Fly|Ride"] = 204.25}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 45.38, ["Ride"] = 110, ["Fly|Ride"] = 143, ["Neon"] = 245.08, ["Neon|Ride"] = 320.38, ["Neon|Fly|Ride"] = 483.39, ["Mega"] = 1059.81, ["Mega|Ride"] = 949.23, ["Mega|Fly|Ride"] = 993.18}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.2, ["Fly"] = 76.06, ["Ride"] = 18.15, ["Fly|Ride"] = 150.42, ["Neon"] = 8.02, ["Neon|Fly"] = 41.25, ["Neon|Ride"] = 35.19, ["Neon|Fly|Ride"] = 129.32, ["Mega"] = 70.13, ["Mega|Fly"] = 171.35, ["Mega|Ride"] = 89.37, ["Mega|Fly|Ride"] = 209.98}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.2, ["Fly"] = 76.06, ["Ride"] = 29.85, ["Neon"] = 4.13, ["Neon|Fly"] = 26.17, ["Neon|Ride"] = 45.09, ["Neon|Fly|Ride"] = 133.91, ["Mega"] = 39.71, ["Mega|Ride"] = 76.85, ["Mega|Fly|Ride"] = 221.28}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.2, ["Ride"] = 22.72, ["Fly|Ride"] = 274.99, ["Neon"] = 8.55, ["Neon|Ride"] = 317.67, ["Neon|Fly|Ride"] = 493.63, ["Mega"] = 65.91, ["Mega|Ride"] = 72.96, ["Mega|Fly|Ride"] = 220.17}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 105.21, ["Fly"] = 152.05, ["Ride"] = 110, ["Neon"] = 381.85, ["Neon|Fly"] = 453.94, ["Neon|Ride"] = 275, ["Neon|Fly|Ride"] = 590.57, ["Mega|Fly|Ride"] = 962.5}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 334.7, ["Ride"] = 343.75, ["Fly|Ride"] = 515.22, ["Neon|Ride"] = 1430, ["Neon|Fly|Ride"] = 1581.25, ["Mega"] = 13616.19, ["Mega|Fly|Ride"] = 5558.87}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 4.05, ["Ride"] = 129.39, ["Neon"] = 17.88, ["Neon|Ride"] = 142.98, ["Mega"] = 81.13, ["Mega|Ride"] = 210.29, ["Mega|Fly|Ride"] = 424.4}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.2, ["Ride"] = 34.51, ["Neon"] = 11.37, ["Neon|Ride"] = 53.35, ["Mega"] = 68.09, ["Mega|Ride"] = 129.25, ["Mega|Fly|Ride"] = 275}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 4.11, ["Ride"] = 56.38, ["Mega"] = 299.75}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.2, ["Ride"] = 19.11, ["Fly|Ride"] = 45.38, ["Neon"] = 5.49, ["Neon|Ride"] = 29.52, ["Neon|Fly|Ride"] = 68.75, ["Mega"] = 48.39, ["Mega|Ride"] = 64.68, ["Mega|Fly|Ride"] = 453.89}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.2, ["Ride"] = 172.3, ["Neon"] = 7.57, ["Mega"] = 26.12}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.2, ["Fly"] = 60.04, ["Ride"] = 17.86, ["Fly|Ride"] = 80.59, ["Neon"] = 2.75, ["Neon|Ride"] = 20.63, ["Neon|Fly|Ride"] = 55, ["Mega"] = 68.75, ["Mega|Ride"] = 52.25, ["Mega|Fly|Ride"] = 145.91}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.2, ["Fly"] = 52, ["Ride"] = 17.76, ["Fly|Ride"] = 52.25, ["Neon"] = 9.6, ["Neon|Ride"] = 33, ["Neon|Fly|Ride"] = 98.99, ["Mega"] = 196.11, ["Mega|Ride"] = 116.88, ["Mega|Fly|Ride"] = 165}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 85.25, ["Fly"] = 100.38, ["Ride"] = 57.63, ["Fly|Ride"] = 152.08, ["Neon"] = 178.91, ["Neon|Ride"] = 137.5, ["Neon|Fly|Ride"] = 193.36, ["Mega"] = 437.25, ["Mega|Ride"] = 495, ["Mega|Fly|Ride"] = 622.88}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 75.49, ["Fly"] = 128.26, ["Ride"] = 82.43, ["Fly|Ride"] = 303.01, ["Neon"] = 755.81, ["Neon|Ride"] = 403.64, ["Mega"] = 3222.94, ["Mega|Ride"] = 3396.25, ["Mega|Fly|Ride"] = 2241.01}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.2, ["Ride"] = 20.2, ["Fly|Ride"] = 137.5, ["Neon"] = 4.13, ["Neon|Ride"] = 38.1, ["Mega"] = 30.25, ["Mega|Ride"] = 78.38, ["Mega|Fly|Ride"] = 220}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.2, ["Fly"] = 17.54, ["Ride"] = 16.45, ["Fly|Ride"] = 35.62, ["Neon"] = 3.85, ["Neon|Ride"] = 18.67, ["Neon|Fly|Ride"] = 44, ["Mega"] = 37.13, ["Mega|Ride"] = 79.77, ["Mega|Fly|Ride"] = 197.45}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 6.12, ["Fly|Ride"] = 1375, ["Neon"] = 68.37, ["Neon|Ride"] = 453.89, ["Mega"] = 482.63, ["Mega|Ride"] = 437.24, ["Mega|Fly|Ride"] = 664.82}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 413.1, ["Ride"] = 425.4, ["Fly|Ride"] = 538.87, ["Neon|Ride"] = 1210.72, ["Neon|Fly|Ride"] = 1577.23, ["Mega|Fly|Ride"] = 5295.58}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 23.49, ["Fly"] = 228.25, ["Ride"] = 52.25, ["Fly|Ride"] = 145.05, ["Neon"] = 207.94, ["Neon|Ride"] = 148.55, ["Neon|Fly|Ride"] = 268.16, ["Mega|Ride"] = 801.77, ["Mega|Fly|Ride"] = 891.87}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.2, ["Ride"] = 21.58, ["Fly|Ride"] = 152.08, ["Neon"] = 9.63, ["Neon|Ride"] = 48.13, ["Mega"] = 72.74, ["Mega|Ride"] = 111.21, ["Mega|Fly|Ride"] = 302.98}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.2, ["Fly"] = 222.19, ["Ride"] = 121.44, ["Neon"] = 113.99, ["Mega"] = 297.32}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 35.74, ["Fly"] = 276.94, ["Ride"] = 39.87, ["Fly|Ride"] = 63.56, ["Neon"] = 197.48, ["Neon|Ride"] = 145.52, ["Neon|Fly|Ride"] = 215.88, ["Mega"] = 2723.25, ["Mega|Ride"] = 1338.94, ["Mega|Fly|Ride"] = 1289.42}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 76.05, ["Fly"] = 110, ["Ride"] = 130.63, ["Fly|Ride"] = 152.08, ["Neon"] = 424.44, ["Neon|Ride"] = 483.39, ["Neon|Fly|Ride"] = 453.75, ["Mega"] = 3329.18, ["Mega|Fly|Ride"] = 2200}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 303.05, ["Fly"] = 540.26, ["Ride"] = 333.85, ["Fly|Ride"] = 694.38, ["Neon"] = 1100, ["Neon|Ride"] = 1153.06, ["Neon|Fly|Ride"] = 1209.59, ["Mega"] = 5295.58, ["Mega|Fly|Ride"] = 3719.6}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 12.05, ["Ride"] = 47.63, ["Fly|Ride"] = 105.2, ["Neon"] = 83.9, ["Neon|Ride"] = 103.12, ["Neon|Fly|Ride"] = 202.25, ["Mega"] = 605.93, ["Mega|Ride"] = 495, ["Mega|Fly|Ride"] = 572}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.2, ["Fly"] = 27.49, ["Ride"] = 16.49, ["Fly|Ride"] = 60.6, ["Neon"] = 8.24, ["Neon|Fly"] = 76.05, ["Neon|Ride"] = 24.97, ["Neon|Fly|Ride"] = 68.75, ["Mega"] = 74.91, ["Mega|Ride"] = 94.87, ["Mega|Fly|Ride"] = 250.78}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.2, ["Fly"] = 31.33, ["Ride"] = 17.03, ["Fly|Ride"] = 49.5, ["Neon"] = 21.98, ["Neon|Ride"] = 41.39, ["Neon|Fly|Ride"] = 110, ["Mega"] = 225.63, ["Mega|Ride"] = 356.51, ["Mega|Fly|Ride"] = 261.25}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 336.09, ["Ride"] = 550, ["Fly|Ride"] = 1265, ["Neon"] = 1289.68, ["Neon|Ride"] = 1352.37, ["Neon|Fly|Ride"] = 1191.44}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.2, ["Neon"] = 4.55, ["Neon|Fly|Ride"] = 123750, ["Mega"] = 37.12, ["Mega|Ride"] = 196.11}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 6.79, ["Fly"] = 103.29, ["Ride"] = 19.25, ["Neon"] = 27.48, ["Neon|Ride"] = 38.49, ["Neon|Fly|Ride"] = 96.25, ["Mega"] = 152.06, ["Mega|Ride"] = 135.05, ["Mega|Fly|Ride"] = 253.28}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 18.88, ["Ride"] = 96.71, ["Fly|Ride"] = 221.38, ["Neon"] = 99, ["Neon|Ride"] = 145.03, ["Neon|Fly|Ride"] = 275, ["Mega"] = 543.07, ["Mega|Ride"] = 533.22, ["Mega|Fly|Ride"] = 640.75}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 66, ["Fly"] = 106.56, ["Ride"] = 94.88, ["Fly|Ride"] = 94.21, ["Neon|Ride"] = 481.25, ["Neon|Fly|Ride"] = 436.14, ["Mega|Fly|Ride"] = 1377.52}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 23.1, ["Fly"] = 44, ["Ride"] = 31.62, ["Fly|Ride"] = 61.3, ["Neon"] = 106.68, ["Neon|Ride"] = 116.88, ["Neon|Fly|Ride"] = 161.95, ["Mega"] = 603.66, ["Mega|Ride"] = 521.98, ["Mega|Fly|Ride"] = 611.62}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.2, ["Ride"] = 56.84, ["Neon"] = 2.2, ["Neon|Ride"] = 43.14, ["Mega"] = 18.13, ["Mega|Ride"] = 118.02}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.2, ["Fly"] = 41.25, ["Ride"] = 20.5, ["Neon"] = 2.2, ["Neon|Ride"] = 27.81, ["Neon|Fly|Ride"] = 69.51, ["Mega"] = 20.44, ["Mega|Ride"] = 56.93, ["Mega|Fly|Ride"] = 122.36}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 9.52, ["Ride"] = 39.75, ["Fly|Ride"] = 121.43, ["Neon"] = 28.56, ["Neon|Fly"] = 137.5, ["Neon|Ride"] = 68.03, ["Neon|Fly|Ride"] = 121.42, ["Mega"] = 120.99, ["Mega|Fly"] = 197.45, ["Mega|Ride"] = 181.47, ["Mega|Fly|Ride"] = 406.22}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1978.95, ["Fly"] = 1842.5, ["Ride"] = 1925, ["Fly|Ride"] = 2119.86, ["Neon"] = 5674.09, ["Neon|Ride"] = 5962.49, ["Neon|Fly|Ride"] = 4898.9, ["Mega|Fly|Ride"] = 13200}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 708.38, ["Ride"] = 687.5, ["Fly|Ride"] = 687.5, ["Neon|Fly|Ride"] = 1985.98, ["Mega"] = 18154.91, ["Mega|Fly|Ride"] = 9833.16}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 449.02, ["Fly"] = 635.58, ["Ride"] = 456.5, ["Fly|Ride"] = 608.27, ["Neon"] = 930.02, ["Neon|Fly"] = 1234.61, ["Neon|Ride"] = 973.23, ["Neon|Fly|Ride"] = 913, ["Mega|Fly|Ride"] = 2612.49}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 364.38, ["Fly"] = 443.66, ["Ride"] = 397.38, ["Fly|Ride"] = 492.25, ["Neon"] = 800.62, ["Neon|Fly"] = 3223.55, ["Neon|Ride"] = 823.63, ["Neon|Fly|Ride"] = 797.5, ["Mega|Fly|Ride"] = 3562.92}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.2, ["Ride"] = 15.94, ["Fly|Ride"] = 54.98, ["Neon"] = 6.71, ["Neon|Fly"] = 161.98, ["Neon|Ride"] = 26.1, ["Neon|Fly|Ride"] = 74.31, ["Mega"] = 79.44, ["Mega|Ride"] = 152.06, ["Mega|Fly|Ride"] = 144.1}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 148.5, ["Ride"] = 207.63, ["Fly|Ride"] = 317.9, ["Neon"] = 671.33, ["Neon|Ride"] = 605.93, ["Neon|Fly|Ride"] = 610.5, ["Mega"] = 4070.13, ["Mega|Ride"] = 7989.3, ["Mega|Fly|Ride"] = 1993.75}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.2, ["Fly"] = 192.5, ["Neon"] = 4.12, ["Neon|Ride"] = 34.37, ["Neon|Fly|Ride"] = 99, ["Mega"] = 61.88, ["Mega|Ride"] = 128.23, ["Mega|Fly|Ride"] = 206.25}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.2, ["Fly"] = 20.22, ["Ride"] = 17.59, ["Fly|Ride"] = 52.25, ["Neon"] = 14.52, ["Neon|Ride"] = 38.83, ["Neon|Fly|Ride"] = 148.5, ["Mega|Ride"] = 133.91, ["Mega|Fly|Ride"] = 151.25}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.2, ["Neon"] = 4.12, ["Neon|Ride"] = 80.99, ["Mega"] = 27.5, ["Mega|Ride"] = 152.06}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 46.74, ["Fly|Ride"] = 219.87, ["Neon"] = 286, ["Neon|Ride"] = 440, ["Mega"] = 2269.38, ["Mega|Ride"] = 770.47, ["Mega|Fly|Ride"] = 802.23}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.2, ["Fly"] = 21.97, ["Ride"] = 20.2, ["Neon"] = 27.5, ["Mega"] = 91.73, ["Mega|Ride"] = 240.5}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.2, ["Ride"] = 18.21, ["Neon"] = 2.75, ["Neon|Fly"] = 43.14, ["Neon|Ride"] = 28.65, ["Neon|Fly|Ride"] = 137.5, ["Mega"] = 16.5, ["Mega|Ride"] = 52.12, ["Mega|Fly|Ride"] = 113.6}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.2, ["Fly"] = 29.52, ["Ride"] = 17.88, ["Fly|Ride"] = 45.41, ["Neon"] = 5.48, ["Neon|Fly"] = 96.25, ["Neon|Ride"] = 26.32, ["Neon|Fly|Ride"] = 88, ["Mega"] = 55.61, ["Mega|Fly"] = 110, ["Mega|Ride"] = 68.75, ["Mega|Fly|Ride"] = 158.12}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 2.75, ["Fly"] = 30.66, ["Ride"] = 20.44, ["Fly|Ride"] = 72.53, ["Neon"] = 37.46, ["Neon|Ride"] = 49.5, ["Neon|Fly|Ride"] = 206.25, ["Mega"] = 206.25, ["Mega|Ride"] = 434.6, ["Mega|Fly|Ride"] = 483.39}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 20.99, ["Ride"] = 44.86, ["Fly|Ride"] = 113.63, ["Neon"] = 22.72, ["Mega"] = 302.98, ["Mega|Ride"] = 322.68}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.2, ["Ride"] = 23.35, ["Fly|Ride"] = 152.08, ["Neon"] = 194.65, ["Neon|Fly|Ride"] = 725.08, ["Mega"] = 408.5, ["Mega|Ride"] = 479.88}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.2, ["Fly"] = 26.94, ["Ride"] = 19.25, ["Fly|Ride"] = 76.05, ["Neon"] = 3.89, ["Neon|Ride"] = 30.65, ["Neon|Fly|Ride"] = 54.99, ["Mega"] = 41.25, ["Mega|Ride"] = 130.9, ["Mega|Fly|Ride"] = 207.87}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 130.63, ["Fly"] = 277.46, ["Ride"] = 136.2, ["Fly|Ride"] = 228.25, ["Neon"] = 821.91, ["Neon|Ride"] = 907.76, ["Neon|Fly|Ride"] = 806.04, ["Mega"] = 9077.46, ["Mega|Fly|Ride"] = 2467.54}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.2, ["Fly"] = 17.03, ["Ride"] = 15.12, ["Fly|Ride"] = 41.25, ["Neon"] = 2.2, ["Neon|Fly"] = 26.12, ["Neon|Ride"] = 18.86, ["Neon|Fly|Ride"] = 61.59, ["Mega"] = 27.47, ["Mega|Ride"] = 49.64, ["Mega|Fly|Ride"] = 123.75}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 5.5, ["Ride"] = 53.35, ["Neon"] = 59.13, ["Neon|Ride"] = 189.5, ["Neon|Fly|Ride"] = 149.8, ["Mega"] = 280.5, ["Mega|Ride"] = 328.46, ["Mega|Fly|Ride"] = 605.93}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 31.61, ["Ride"] = 93.5, ["Fly|Ride"] = 181.59, ["Neon"] = 256.26, ["Neon|Ride"] = 319.75, ["Neon|Fly|Ride"] = 441.38, ["Mega"] = 725.64, ["Mega|Ride"] = 983.79, ["Mega|Fly|Ride"] = 701.25}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 192.49, ["Ride"] = 252.76, ["Fly|Ride"] = 341, ["Neon"] = 817.08, ["Neon|Ride"] = 732.88, ["Neon|Fly|Ride"] = 1050.74, ["Mega|Fly|Ride"] = 3242.96}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 15.13, ["Neon"] = 71.5, ["Mega"] = 302.5, ["Mega|Ride"] = 357.5, ["Mega|Fly|Ride"] = 1355.96}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 16.7, ["Fly"] = 49.5, ["Ride"] = 44, ["Fly|Ride"] = 129.34, ["Neon"] = 129.25, ["Neon|Ride"] = 451.97, ["Neon|Fly|Ride"] = 302.98, ["Mega"] = 605.93, ["Mega|Ride"] = 494.32, ["Mega|Fly|Ride"] = 537.85}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 1185.28, ["Fly"] = 1508.38, ["Ride"] = 1155, ["Fly|Ride"] = 1168.75, ["Neon|Ride"] = 3850, ["Neon|Fly|Ride"] = 3903.32, ["Mega|Fly|Ride"] = 8758.75}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 8.17, ["Fly"] = 32.99, ["Ride"] = 19.25, ["Fly|Ride"] = 70.13, ["Neon"] = 37.1, ["Neon|Fly"] = 64.84, ["Neon|Ride"] = 48.13, ["Neon|Fly|Ride"] = 110.88, ["Mega"] = 277.07, ["Mega|Fly|Ride"] = 453.75}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 8.85, ["Fly"] = 14981.38, ["Ride"] = 61.3, ["Neon"] = 54.5, ["Neon|Ride"] = 151.25, ["Mega"] = 356.82, ["Mega|Fly"] = 550, ["Mega|Ride"] = 206.25, ["Mega|Fly|Ride"] = 678.55}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.2, ["Ride"] = 21.98, ["Fly|Ride"] = 59.07, ["Neon"] = 13.2, ["Neon|Ride"] = 39.87, ["Neon|Fly|Ride"] = 221.84, ["Mega"] = 85.12, ["Mega|Ride"] = 120.85, ["Mega|Fly|Ride"] = 283.24}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 22, ["Fly"] = 74.31, ["Ride"] = 37.12, ["Fly|Ride"] = 98.23, ["Neon"] = 85.41, ["Neon|Fly"] = 137.5, ["Neon|Ride"] = 110, ["Neon|Fly|Ride"] = 178.74, ["Mega"] = 440, ["Mega|Ride"] = 382.25, ["Mega|Fly|Ride"] = 467.5}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.72, ["Fly"] = 19.35, ["Ride"] = 17.74, ["Fly|Ride"] = 52.98, ["Neon"] = 24.18, ["Neon|Ride"] = 37.48, ["Neon|Fly|Ride"] = 85.25, ["Mega"] = 228.96, ["Mega|Ride"] = 122.38, ["Mega|Fly|Ride"] = 187}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.2, ["Ride"] = 29.03, ["Neon|Fly"] = 13750, ["Neon|Ride"] = 44, ["Mega"] = 97.63, ["Mega|Ride"] = 124.47, ["Mega|Fly|Ride"] = 547.95}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 137.5, ["Ride"] = 192.11, ["Fly|Ride"] = 303.01, ["Neon"] = 907.88, ["Neon|Ride"] = 966.77, ["Neon|Fly|Ride"] = 825, ["Mega|Fly|Ride"] = 3480.09}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.2, ["Fly"] = 27.5, ["Ride"] = 30.64, ["Neon"] = 5.5, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 165, ["Mega"] = 67.32, ["Mega|Ride"] = 87.98, ["Mega|Fly|Ride"] = 163.63}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 6.88, ["Fly"] = 45.26, ["Ride"] = 41.25, ["Neon"] = 17.88, ["Neon|Ride"] = 302.98, ["Mega"] = 112.24, ["Mega|Ride"] = 282.79}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.75, ["Ride"] = 45.41, ["Neon"] = 13.74, ["Neon|Ride"] = 54.99, ["Neon|Fly|Ride"] = 147.53, ["Mega"] = 104.5, ["Mega|Ride"] = 191.82, ["Mega|Fly|Ride"] = 206.25}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 107.02, ["Fly"] = 206.14, ["Ride"] = 151.25, ["Fly|Ride"] = 292.79, ["Neon"] = 408.58, ["Neon|Fly"] = 907.88, ["Neon|Ride"] = 565.92, ["Neon|Fly|Ride"] = 657.73, ["Mega"] = 2269.38, ["Mega|Ride"] = 1655.52, ["Mega|Fly|Ride"] = 1511.13}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 39.71, ["Ride"] = 52.25, ["Fly|Ride"] = 567.43, ["Neon"] = 139.37, ["Neon|Ride"] = 331.34, ["Neon|Fly|Ride"] = 537.85, ["Mega"] = 649.06, ["Mega|Ride"] = 649.42, ["Mega|Fly|Ride"] = 651.33}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 20.61, ["Fly"] = 41.25, ["Ride"] = 49.45, ["Fly|Ride"] = 226.98, ["Neon"] = 68.68, ["Neon|Ride"] = 123.36, ["Neon|Fly|Ride"] = 226.95, ["Mega"] = 645.32, ["Mega|Fly"] = 756.85, ["Mega|Ride"] = 466.13, ["Mega|Fly|Ride"] = 493.63}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.2, ["Neon"] = 2.2, ["Neon|Fly"] = 275, ["Neon|Ride"] = 22.71, ["Neon|Fly|Ride"] = 137.5, ["Mega"] = 31.63, ["Mega|Ride"] = 65.21, ["Mega|Fly|Ride"] = 285.6}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 35.92, ["Fly"] = 82.5, ["Ride"] = 68.75, ["Fly|Ride"] = 158.13, ["Neon"] = 230.99, ["Neon|Fly"] = 262.33, ["Neon|Ride"] = 274.98, ["Neon|Fly|Ride"] = 330, ["Mega|Fly|Ride"] = 822.25}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.2, ["Fly"] = 18.18, ["Ride"] = 22.72, ["Neon"] = 5.05, ["Neon|Fly|Ride"] = 616, ["Mega"] = 38.83, ["Mega|Ride"] = 106.67}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 17.88, ["Fly"] = 56.83, ["Ride"] = 37.24, ["Fly|Ride"] = 88.16, ["Neon"] = 88.69, ["Neon|Ride"] = 59.02, ["Neon|Fly|Ride"] = 136.17, ["Mega|Ride"] = 275, ["Mega|Fly|Ride"] = 385}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 41.25, ["Ride"] = 111.38, ["Fly|Ride"] = 172.8, ["Neon"] = 453.94, ["Neon|Ride"] = 340.42, ["Neon|Fly|Ride"] = 605.93, ["Mega|Fly|Ride"] = 1591.15}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.2, ["Fly"] = 39.75, ["Ride"] = 15.13, ["Fly|Ride"] = 56.48, ["Neon"] = 2.2, ["Neon|Fly"] = 23.51, ["Neon|Ride"] = 20.44, ["Neon|Fly|Ride"] = 45.38, ["Mega"] = 20.44, ["Mega|Fly"] = 106.67, ["Mega|Ride"] = 43.26, ["Mega|Fly|Ride"] = 96.18}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.75, ["Ride"] = 39.88, ["Fly|Ride"] = 503.44, ["Neon"] = 9.51, ["Neon|Fly"] = 61.3, ["Neon|Ride"] = 60.2, ["Neon|Fly|Ride"] = 152.06, ["Mega"] = 220, ["Mega|Fly|Ride"] = 374.7}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 15.13, ["Ride"] = 63.3, ["Fly|Ride"] = 101.34, ["Neon"] = 94.86, ["Neon|Ride"] = 206.25, ["Neon|Fly|Ride"] = 296.11, ["Mega"] = 481.25, ["Mega|Ride"] = 638.85, ["Mega|Fly|Ride"] = 660}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.2, ["Ride"] = 22, ["Fly|Ride"] = 226.98, ["Neon"] = 2.2, ["Neon|Ride"] = 30.25, ["Neon|Fly|Ride"] = 81.55, ["Mega"] = 15.38, ["Mega|Ride"] = 41.25, ["Mega|Fly|Ride"] = 285.95}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.75, ["Fly"] = 220, ["Ride"] = 27.14, ["Fly|Ride"] = 152.08, ["Neon"] = 36.33, ["Neon|Ride"] = 65.27, ["Neon|Fly|Ride"] = 302.98, ["Mega"] = 258.12, ["Mega|Fly"] = 825, ["Mega|Ride"] = 288.23, ["Mega|Fly|Ride"] = 453.75}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 14.69, ["Ride"] = 17.76, ["Fly|Ride"] = 112.75, ["Neon"] = 343.75, ["Neon|Ride"] = 197.45, ["Neon|Fly|Ride"] = 302.5, ["Mega"] = 302.98, ["Mega|Ride"] = 483.39, ["Mega|Fly|Ride"] = 561.69}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.2, ["Ride"] = 44.37, ["Fly|Ride"] = 48.38, ["Neon"] = 20.61, ["Neon|Ride"] = 38.59, ["Mega"] = 178.86, ["Mega|Ride"] = 230.84, ["Mega|Fly|Ride"] = 291.25}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 8.55, ["Fly"] = 2269.91, ["Ride"] = 41.24, ["Fly|Ride"] = 294.11, ["Neon"] = 65.99, ["Neon|Ride"] = 75.63, ["Neon|Fly|Ride"] = 401.7, ["Mega"] = 290.49, ["Mega|Ride"] = 472.32, ["Mega|Fly|Ride"] = 529.92}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.2, ["Ride"] = 30.66, ["Fly|Ride"] = 120.88, ["Neon"] = 6.88, ["Neon|Ride"] = 37.13, ["Neon|Fly|Ride"] = 96.69, ["Mega"] = 54.98, ["Mega|Fly"] = 181.56, ["Mega|Ride"] = 110, ["Mega|Fly|Ride"] = 225.81}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.2}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.2, ["Neon"] = 2.2, ["Neon|Ride"] = 32.64, ["Neon|Fly|Ride"] = 861.23, ["Mega"] = 20.44, ["Mega|Ride"] = 163.16}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 15.12}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 72.88, ["Fly"] = 105.19, ["Ride"] = 85.25, ["Fly|Ride"] = 123.75, ["Neon"] = 232.92, ["Neon|Ride"] = 239.24, ["Neon|Fly|Ride"] = 554.89, ["Mega|Ride"] = 832.87, ["Mega|Fly|Ride"] = 756.85}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.2, ["Neon"] = 2.63, ["Mega"] = 16.14, ["Mega|Ride"] = 119.93}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 547.25, ["Fly"] = 805.83, ["Ride"] = 696.88, ["Fly|Ride"] = 745.35, ["Neon"] = 4539.29, ["Neon|Ride"] = 2723.25, ["Neon|Fly|Ride"] = 3315.55, ["Mega"] = 18154.91, ["Mega|Fly|Ride"] = 8106.18}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 48.13, ["Ride"] = 45.41, ["Fly|Ride"] = 61.11, ["Mega|Ride"] = 149.8, ["Mega|Fly|Ride"] = 589.2}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.2, ["Fly"] = 96.25, ["Ride"] = 18.18, ["Fly|Ride"] = 74.25, ["Neon"] = 9.68, ["Neon|Ride"] = 32.64, ["Neon|Fly|Ride"] = 89.38, ["Mega"] = 127.74, ["Mega|Ride"] = 106.67, ["Mega|Fly|Ride"] = 217.88}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 14.71, ["Ride"] = 61.3, ["Fly|Ride"] = 151.25, ["Neon"] = 104.43, ["Neon|Ride"] = 290.13, ["Neon|Fly|Ride"] = 372.19, ["Mega"] = 404.25, ["Mega|Ride"] = 385, ["Mega|Fly|Ride"] = 474.37}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 4.13, ["Fly"] = 37.73, ["Ride"] = 41.25, ["Fly|Ride"] = 137.5, ["Neon"] = 121.43, ["Mega"] = 308, ["Mega|Ride"] = 288.23, ["Mega|Fly|Ride"] = 1046.53}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 9.3, ["Ride"] = 105.43, ["Fly|Ride"] = 226.98, ["Neon"] = 97.13, ["Neon|Fly"] = 30112.37, ["Neon|Ride"] = 185.63, ["Neon|Fly|Ride"] = 577.5, ["Mega"] = 400.13, ["Mega|Ride"] = 380.88, ["Mega|Fly|Ride"] = 487.72}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 4.1, ["Fly"] = 152.1, ["Ride"] = 27.5, ["Neon"] = 20.63, ["Neon|Fly"] = 303.01, ["Neon|Ride"] = 61.29, ["Neon|Fly|Ride"] = 136.17, ["Mega"] = 225.5, ["Mega|Ride"] = 302.98, ["Mega|Fly|Ride"] = 340.47}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.2, ["Fly"] = 26.13, ["Ride"] = 20.22, ["Fly|Ride"] = 41.25, ["Neon"] = 2.2, ["Neon|Fly"] = 41.25, ["Neon|Ride"] = 17.03, ["Neon|Fly|Ride"] = 48.13, ["Mega"] = 10.82, ["Mega|Fly"] = 69.57, ["Mega|Ride"] = 29.52, ["Mega|Fly|Ride"] = 116.36}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 8.2, ["Fly"] = 76.06, ["Ride"] = 32.56, ["Fly|Ride"] = 130.63, ["Neon"] = 48.13, ["Neon|Fly"] = 403.7, ["Neon|Ride"] = 65.27, ["Neon|Fly|Ride"] = 206.95, ["Mega"] = 483.39, ["Mega|Ride"] = 294.88, ["Mega|Fly|Ride"] = 247.5}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 350.23, ["Fly"] = 348.44, ["Ride"] = 371.25, ["Fly|Ride"] = 510.68, ["Neon"] = 1551, ["Neon|Ride"] = 1086.25, ["Neon|Fly|Ride"] = 1361.63, ["Mega|Fly|Ride"] = 4423.09}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 101.85, ["Ride"] = 166.14, ["Fly|Ride"] = 8321.63, ["Neon"] = 645.45, ["Neon|Ride"] = 802.23, ["Neon|Fly|Ride"] = 802.23, ["Mega"] = 2233.21, ["Mega|Ride"] = 3520, ["Mega|Fly|Ride"] = 1647.57}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.2, ["Fly"] = 34.38, ["Ride"] = 15.54, ["Fly|Ride"] = 41.24, ["Neon"] = 4.82, ["Neon|Ride"] = 20.63, ["Neon|Fly|Ride"] = 160.88, ["Mega"] = 90.79, ["Mega|Fly"] = 225.81, ["Mega|Ride"] = 162.13, ["Mega|Fly|Ride"] = 164.17}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.2, ["Fly"] = 17.88, ["Ride"] = 15.13, ["Fly|Ride"] = 38.6, ["Neon"] = 8.29, ["Neon|Fly"] = 35.19, ["Neon|Ride"] = 24.75, ["Neon|Fly|Ride"] = 61.88, ["Mega"] = 98.73, ["Mega|Ride"] = 94.88, ["Mega|Fly|Ride"] = 201.94}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 4.13, ["Ride"] = 20.61, ["Fly|Ride"] = 103.13, ["Neon"] = 37.4, ["Mega"] = 121.42}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 256.07, ["Ride"] = 273.63, ["Fly|Ride"] = 381.72, ["Neon"] = 1392.43, ["Neon|Ride"] = 1375, ["Neon|Fly|Ride"] = 1361.63, ["Mega|Fly|Ride"] = 4743}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.2, ["Fly"] = 22.65, ["Ride"] = 18.18, ["Fly|Ride"] = 45.37, ["Neon"] = 13.18, ["Neon|Fly"] = 61.88, ["Neon|Ride"] = 28.87, ["Neon|Fly|Ride"] = 65.33, ["Mega"] = 156.6, ["Mega|Ride"] = 149.82, ["Mega|Fly|Ride"] = 178.75}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.89, ["Fly|Ride"] = 226.98, ["Neon"] = 24.17, ["Neon|Ride"] = 34.38, ["Neon|Fly|Ride"] = 483.39, ["Mega"] = 114.13, ["Mega|Ride"] = 123.75}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.2, ["Fly"] = 151.25, ["Ride"] = 34.38, ["Neon"] = 3.99, ["Neon|Ride"] = 76.04, ["Mega"] = 39.73, ["Mega|Ride"] = 338.2, ["Mega|Fly|Ride"] = 756.85}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 13.74, ["Fly"] = 38.6, ["Ride"] = 19.25, ["Fly|Ride"] = 56.57, ["Neon"] = 116.88, ["Neon|Ride"] = 90.74, ["Neon|Fly|Ride"] = 339.62, ["Mega"] = 776.88, ["Mega|Ride"] = 419.68, ["Mega|Fly|Ride"] = 401.5}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 68.74, ["Ride"] = 108.63, ["Fly|Ride"] = 221.84, ["Neon"] = 153.99, ["Neon|Ride"] = 206.24, ["Neon|Fly|Ride"] = 330, ["Mega"] = 572, ["Mega|Ride"] = 591.25, ["Mega|Fly|Ride"] = 618.75}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 28.59, ["Fly"] = 96.25, ["Ride"] = 48.13, ["Fly|Ride"] = 145.74, ["Neon"] = 107.25, ["Neon|Fly"] = 303.88, ["Neon|Ride"] = 152.06, ["Neon|Fly|Ride"] = 309.38, ["Mega"] = 1047.33, ["Mega|Ride"] = 662.67, ["Mega|Fly|Ride"] = 753.5}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.2, ["Fly"] = 17.74, ["Ride"] = 16.5, ["Fly|Ride"] = 40.01, ["Neon"] = 2.2, ["Neon|Fly"] = 30.66, ["Neon|Ride"] = 17.03, ["Neon|Fly|Ride"] = 30.25, ["Mega"] = 13.46, ["Mega|Fly"] = 72.64, ["Mega|Ride"] = 31.63, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 221.31, ["Fly"] = 302.22, ["Ride"] = 206.25, ["Fly|Ride"] = 343.86, ["Neon"] = 635.67, ["Neon|Ride"] = 763.13, ["Neon|Fly|Ride"] = 680.82, ["Mega|Fly|Ride"] = 3224.79}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 10.99, ["Fly"] = 220, ["Ride"] = 34.36, ["Fly|Ride"] = 109.32, ["Neon"] = 80, ["Neon|Ride"] = 104.34, ["Mega|Ride"] = 379, ["Mega|Fly|Ride"] = 481.25}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.2, ["Ride"] = 16.37, ["Fly|Ride"] = 61.88, ["Neon"] = 9.09, ["Neon|Ride"] = 20.63, ["Neon|Fly|Ride"] = 133.9, ["Mega"] = 52.22, ["Mega|Fly"] = 116.88, ["Mega|Ride"] = 108.95}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.2, ["Ride"] = 16.5, ["Fly|Ride"] = 56.69, ["Neon"] = 2.2, ["Neon|Ride"] = 18.31, ["Neon|Fly|Ride"] = 66.6, ["Mega"] = 19.35, ["Mega|Fly"] = 128.23, ["Mega|Ride"] = 45.38, ["Mega|Fly|Ride"] = 105.88}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.48, ["Ride"] = 21.98, ["Fly|Ride"] = 148.67, ["Neon"] = 6.86, ["Neon|Ride"] = 38.59, ["Neon|Fly|Ride"] = 7564.94, ["Mega"] = 148.38, ["Mega|Ride"] = 140.32}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 13.75, ["Fly"] = 40.87, ["Ride"] = 27.23, ["Fly|Ride"] = 65.99, ["Neon"] = 52.24, ["Neon|Ride"] = 60.6, ["Neon|Fly|Ride"] = 110, ["Mega"] = 476.59, ["Mega|Ride"] = 302.5, ["Mega|Fly|Ride"] = 441.38}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 16.5, ["Neon"] = 48.36, ["Neon|Ride"] = 88, ["Mega"] = 178.75, ["Mega|Ride"] = 223.17, ["Mega|Fly|Ride"] = 302.5}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.2, ["Ride"] = 68.75, ["Neon"] = 2.2, ["Neon|Ride"] = 32.64, ["Neon|Fly|Ride"] = 65.27, ["Mega"] = 12.38, ["Mega|Fly"] = 107.25, ["Mega|Ride"] = 75.61, ["Mega|Fly|Ride"] = 167.25}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 8.24, ["Ride"] = 27.26, ["Fly|Ride"] = 96.24, ["Neon"] = 21.76, ["Neon|Fly"] = 206.25, ["Neon|Ride"] = 59.68, ["Neon|Fly|Ride"] = 122.85, ["Mega"] = 152.28, ["Mega|Ride"] = 195.19, ["Mega|Fly|Ride"] = 463.38}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.2, ["Ride"] = 220, ["Neon"] = 4.13, ["Neon|Ride"] = 33, ["Mega"] = 24.99, ["Mega|Ride"] = 72.86, ["Mega|Fly|Ride"] = 640.99}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.2, ["Fly"] = 24.99, ["Ride"] = 19.25, ["Fly|Ride"] = 137.5, ["Neon"] = 4.11, ["Neon|Ride"] = 26.6, ["Neon|Fly|Ride"] = 112.26, ["Mega"] = 49.35, ["Mega|Ride"] = 68.75, ["Mega|Fly|Ride"] = 170.22}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1361.23, ["Fly"] = 1895.38, ["Ride"] = 1581.25, ["Fly|Ride"] = 1512.5, ["Neon"] = 6171.15, ["Neon|Ride"] = 6808.1, ["Neon|Fly|Ride"] = 4950, ["Mega|Fly|Ride"] = 17187.5}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.2, ["Fly"] = 16.53, ["Ride"] = 17.03, ["Fly|Ride"] = 35.06, ["Neon"] = 16.83, ["Neon|Fly"] = 68.75, ["Neon|Ride"] = 23.38, ["Neon|Fly|Ride"] = 188.36, ["Mega"] = 152.06, ["Mega|Ride"] = 161.95, ["Mega|Fly|Ride"] = 257.59}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.2, ["Fly"] = 86.27, ["Ride"] = 89.46, ["Fly|Ride"] = 106.68, ["Neon"] = 9.42, ["Neon|Ride"] = 22.71, ["Mega"] = 105.15, ["Mega|Ride"] = 136.13, ["Mega|Fly|Ride"] = 313.49}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 8.83, ["Ride"] = 24.99, ["Fly|Ride"] = 52.25, ["Neon"] = 27.5, ["Neon|Ride"] = 61.88, ["Neon|Fly|Ride"] = 121.42, ["Mega|Ride"] = 511.76, ["Mega|Fly|Ride"] = 493.32}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.2, ["Fly"] = 17.03, ["Ride"] = 14.52, ["Fly|Ride"] = 34.38, ["Neon"] = 4.79, ["Neon|Fly"] = 81, ["Neon|Ride"] = 26.12, ["Neon|Fly|Ride"] = 70.11, ["Mega"] = 54.98, ["Mega|Ride"] = 76.04, ["Mega|Fly|Ride"] = 171.85}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 103.13, ["Fly"] = 145.08, ["Ride"] = 110, ["Fly|Ride"] = 451.68, ["Neon"] = 436.59, ["Neon|Ride"] = 500.41, ["Mega"] = 1361.63, ["Mega|Fly|Ride"] = 1513.68}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.2, ["Fly"] = 99, ["Ride"] = 20.02, ["Fly|Ride"] = 136.2, ["Neon"] = 6.46, ["Neon|Ride"] = 27.5, ["Mega"] = 61.87, ["Mega|Ride"] = 142.61, ["Mega|Fly|Ride"] = 371.25}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.71, ["Fly"] = 55, ["Ride"] = 17.86, ["Fly|Ride"] = 65.28, ["Neon"] = 11.37, ["Neon|Ride"] = 45.4, ["Neon|Fly|Ride"] = 412.5, ["Mega"] = 79.75, ["Mega|Ride"] = 121.42, ["Mega|Fly|Ride"] = 443.66}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.2, ["Fly"] = 30.66, ["Ride"] = 30.64, ["Fly|Ride"] = 68.75, ["Neon"] = 17.86, ["Neon|Fly"] = 65.28, ["Neon|Ride"] = 53.34, ["Mega"] = 110, ["Mega|Ride"] = 137.5, ["Mega|Fly|Ride"] = 189.75}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.2, ["Ride"] = 19.35, ["Fly|Ride"] = 45.38, ["Neon"] = 4.07, ["Neon|Ride"] = 27.5, ["Neon|Fly|Ride"] = 82.5, ["Mega"] = 22, ["Mega|Fly"] = 430.38, ["Mega|Ride"] = 59.13, ["Mega|Fly|Ride"] = 163.41}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 25.82, ["Fly"] = 39.75, ["Ride"] = 24.75, ["Fly|Ride"] = 41.25, ["Neon"] = 103.05, ["Neon|Fly"] = 152.08, ["Neon|Ride"] = 88.88, ["Neon|Fly|Ride"] = 113.48, ["Mega|Ride"] = 430.23, ["Mega|Fly|Ride"] = 360.84}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 1123.38, ["Ride"] = 1184.45, ["Fly|Ride"] = 1375, ["Neon"] = 2959, ["Neon|Ride"] = 2682.63, ["Neon|Fly|Ride"] = 2750, ["Mega"] = 8136.8, ["Mega|Ride"] = 7913.61, ["Mega|Fly|Ride"] = 7933.09}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.2, ["Fly"] = 17.03, ["Ride"] = 17.03, ["Fly|Ride"] = 47.56, ["Neon"] = 2.73, ["Neon|Fly"] = 261318.75, ["Neon|Ride"] = 21.58, ["Neon|Fly|Ride"] = 59.45, ["Mega"] = 41.25, ["Mega|Ride"] = 77.17, ["Mega|Fly|Ride"] = 163.63}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.34, ["Fly"] = 152.1, ["Ride"] = 27.5, ["Neon"] = 80.59, ["Neon|Fly|Ride"] = 363.11, ["Mega"] = 424.4, ["Mega|Ride"] = 374, ["Mega|Fly|Ride"] = 575.29}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 65.93, ["Fly"] = 99.83, ["Ride"] = 78.15, ["Fly|Ride"] = 143.98, ["Neon"] = 385, ["Neon|Ride"] = 369.88, ["Neon|Fly|Ride"] = 443.51, ["Mega"] = 3062.21, ["Mega|Fly|Ride"] = 1400.22}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 45.38, ["Fly"] = 104.21, ["Ride"] = 86.26, ["Fly|Ride"] = 133.38, ["Neon"] = 152.05, ["Neon|Ride"] = 165, ["Neon|Fly|Ride"] = 453.89, ["Mega"] = 887.01, ["Mega|Ride"] = 1211.85, ["Mega|Fly|Ride"] = 1527.63}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 22.06, ["Ride"] = 161.98, ["Fly|Ride"] = 76.05, ["Neon"] = 72.53, ["Neon|Ride"] = 76.04, ["Neon|Fly|Ride"] = 152.06, ["Mega"] = 302.98, ["Mega|Ride"] = 316.25, ["Mega|Fly|Ride"] = 453.28}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 41.24, ["Ride"] = 681.8, ["Neon"] = 98.74, ["Neon|Ride"] = 148.58, ["Mega"] = 395.32, ["Mega|Ride"] = 275, ["Mega|Fly|Ride"] = 385}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 56.32, ["Ride"] = 575.37, ["Neon"] = 275, ["Neon|Ride"] = 325.64, ["Neon|Fly|Ride"] = 334.75, ["Mega"] = 1100, ["Mega|Ride"] = 793.38, ["Mega|Fly|Ride"] = 673.75}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 110}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 5.22, ["Ride"] = 19.25, ["Neon"] = 33.09, ["Neon|Ride"] = 103.27, ["Neon|Fly|Ride"] = 292.77, ["Mega"] = 203.11, ["Mega|Ride"] = 152.06, ["Mega|Fly|Ride"] = 408.5}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.2, ["Ride"] = 27.26, ["Neon"] = 32.33, ["Mega"] = 161.95}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 35.75, ["Fly"] = 70.13, ["Ride"] = 39.87, ["Fly|Ride"] = 65.99, ["Neon"] = 146, ["Neon|Ride"] = 145.34, ["Neon|Fly|Ride"] = 264.25, ["Mega|Ride"] = 547.25, ["Mega|Fly|Ride"] = 540.38}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.75, ["Fly"] = 17.73, ["Ride"] = 16.86, ["Fly|Ride"] = 42.56, ["Neon"] = 16.5, ["Neon|Fly"] = 41.25, ["Neon|Ride"] = 32.33, ["Neon|Fly|Ride"] = 85.52, ["Mega"] = 377.3, ["Mega|Ride"] = 152.06, ["Mega|Fly|Ride"] = 261.25}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 4.02, ["Ride"] = 24.41, ["Fly|Ride"] = 64.3, ["Neon"] = 21.98, ["Neon|Fly"] = 136.2, ["Neon|Ride"] = 50.87, ["Neon|Fly|Ride"] = 148.61, ["Mega"] = 116.88, ["Mega|Ride"] = 147.26, ["Mega|Fly|Ride"] = 348.36}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.2, ["Neon"] = 4.13, ["Neon|Ride"] = 61.29, ["Mega"] = 34.37, ["Mega|Ride"] = 756.85}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 62.15, ["Ride"] = 68.11, ["Fly|Ride"] = 145.27, ["Neon"] = 158.13, ["Neon|Ride"] = 225.81, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 1134.7, ["Mega|Fly|Ride"] = 1290.69}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.2, ["Fly"] = 124.23, ["Ride"] = 16.49, ["Fly|Ride"] = 88.39, ["Neon"] = 13.09, ["Neon|Ride"] = 61.29, ["Mega"] = 75.63, ["Mega|Fly|Ride"] = 645.32}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 7.95, ["Ride"] = 106.59, ["Neon"] = 46.63, ["Neon|Ride"] = 123.75, ["Neon|Fly|Ride"] = 339.28, ["Mega"] = 279.95, ["Mega|Ride"] = 328.63, ["Mega|Fly|Ride"] = 391.88}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.2, ["Ride"] = 13.75, ["Fly|Ride"] = 59.15, ["Neon"] = 16.86, ["Neon|Fly"] = 38.6, ["Neon|Ride"] = 32.76, ["Neon|Fly|Ride"] = 74.13, ["Mega"] = 76.04, ["Mega|Ride"] = 137.5, ["Mega|Fly|Ride"] = 202}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 5.45, ["Fly"] = 45.93, ["Fly|Ride"] = 76.05, ["Neon"] = 54.5, ["Neon|Ride"] = 453.89, ["Neon|Fly|Ride"] = 241.7, ["Mega"] = 165, ["Mega|Ride"] = 302.98, ["Mega|Fly|Ride"] = 379}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 4.1, ["Ride"] = 27.26, ["Neon"] = 17.03, ["Neon|Ride"] = 113.48, ["Neon|Fly|Ride"] = 473, ["Mega"] = 121.2, ["Mega|Ride"] = 161.95}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 24.73, ["Ride"] = 61.88, ["Fly|Ride"] = 123.75, ["Neon"] = 148.93, ["Neon|Ride"] = 195.19, ["Mega"] = 563.01, ["Mega|Ride"] = 790.34, ["Mega|Fly|Ride"] = 746.64}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 68.08, ["Fly"] = 79.75, ["Ride"] = 96.25, ["Neon"] = 110.25, ["Neon|Ride"] = 152.06, ["Mega"] = 379, ["Mega|Ride"] = 495}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 6.79, ["Neon"] = 89.37, ["Mega"] = 350.63, ["Mega|Ride"] = 1613.29, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 23.34, ["Ride"] = 112.38, ["Fly|Ride"] = 137.01, ["Neon"] = 131.32, ["Neon|Ride"] = 907.76, ["Mega"] = 641.82, ["Mega|Ride"] = 783.75, ["Mega|Fly|Ride"] = 759}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 2.75, ["Neon"] = 25.94, ["Neon|Fly|Ride"] = 96.69, ["Mega"] = 907.76, ["Mega|Fly|Ride"] = 605.93}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.2, ["Fly"] = 21.58, ["Ride"] = 16.44, ["Fly|Ride"] = 45.41, ["Neon"] = 5.05, ["Neon|Ride"] = 21.58, ["Neon|Fly|Ride"] = 118.63, ["Mega"] = 76.04, ["Mega|Fly|Ride"] = 326.57}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.2, ["Fly"] = 48.4, ["Ride"] = 28.88, ["Fly|Ride"] = 68.66, ["Neon"] = 6.88, ["Neon|Ride"] = 27.49, ["Neon|Fly|Ride"] = 302.98, ["Mega"] = 96.24, ["Mega|Ride"] = 111.18, ["Mega|Fly|Ride"] = 211.74}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.2, ["Fly"] = 20.21, ["Ride"] = 22.55, ["Fly|Ride"] = 44.88, ["Neon"] = 4.86, ["Neon|Ride"] = 26.18, ["Neon|Fly|Ride"] = 110, ["Mega"] = 30.24, ["Mega|Ride"] = 74.25, ["Mega|Fly|Ride"] = 142.93}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 3.02, ["Ride"] = 29.29, ["Fly|Ride"] = 123.75, ["Neon"] = 12.38, ["Neon|Ride"] = 45.37, ["Neon|Fly|Ride"] = 282.55, ["Mega"] = 481.25, ["Mega|Ride"] = 174.76, ["Mega|Fly|Ride"] = 309.58}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.67, ["Ride"] = 23.3, ["Fly|Ride"] = 110, ["Neon"] = 49.96, ["Neon|Fly"] = 83.99, ["Neon|Ride"] = 123.34, ["Mega"] = 483.39, ["Mega|Ride"] = 295.68, ["Mega|Fly|Ride"] = 999.67}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.2, ["Fly"] = 22.72, ["Ride"] = 26.12, ["Fly|Ride"] = 161.98, ["Neon"] = 20.44, ["Neon|Ride"] = 40.43, ["Neon|Fly|Ride"] = 106.67, ["Mega|Fly"] = 348.36, ["Mega|Ride"] = 390.35, ["Mega|Fly|Ride"] = 394.13}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.2, ["Fly"] = 35.31, ["Ride"] = 21.58, ["Fly|Ride"] = 63.25, ["Neon"] = 19.22, ["Neon|Ride"] = 45.4, ["Neon|Fly|Ride"] = 169.12, ["Mega"] = 174.63, ["Mega|Ride"] = 538.99, ["Mega|Fly|Ride"] = 440}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 4.39, ["Ride"] = 20.38, ["Neon"] = 16.49, ["Neon|Fly"] = 457.88, ["Neon|Ride"] = 72.64, ["Mega"] = 140.69, ["Mega|Fly"] = 356.31, ["Mega|Ride"] = 137.5, ["Mega|Fly|Ride"] = 247.5}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 4.54, ["Ride"] = 89.38, ["Fly|Ride"] = 550, ["Neon"] = 59.13, ["Neon|Ride"] = 157.11, ["Neon|Fly|Ride"] = 387.07, ["Mega"] = 246.13, ["Mega|Ride"] = 412.5, ["Mega|Fly|Ride"] = 579.29}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 60.49, ["Fly"] = 121.44, ["Ride"] = 89.64, ["Fly|Ride"] = 145.75, ["Neon"] = 220, ["Neon|Ride"] = 247.5, ["Neon|Fly|Ride"] = 343.75, ["Mega"] = 1612.08, ["Mega|Ride"] = 948.75, ["Mega|Fly|Ride"] = 907.76}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.2, ["Ride"] = 34.36, ["Fly|Ride"] = 113.49, ["Neon"] = 2.2, ["Neon|Ride"] = 32.69, ["Neon|Fly|Ride"] = 68.75, ["Mega"] = 31.63, ["Mega|Fly"] = 86.26, ["Mega|Ride"] = 47.56, ["Mega|Fly|Ride"] = 316.95}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 15.11, ["Neon"] = 77, ["Mega"] = 671, ["Mega|Fly|Ride"] = 825}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 52.17, ["Ride"] = 91.47, ["Fly|Ride"] = 177.64, ["Neon"] = 265.38, ["Neon|Fly"] = 1549.63, ["Neon|Ride"] = 330, ["Neon|Fly|Ride"] = 340.42, ["Mega"] = 1273.13, ["Mega|Ride"] = 954.09, ["Mega|Fly|Ride"] = 1229.72}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 4.72, ["Fly"] = 199.38, ["Ride"] = 28.75, ["Fly|Ride"] = 152.08, ["Neon"] = 55, ["Neon|Ride"] = 120.85, ["Neon|Fly|Ride"] = 338.16, ["Mega"] = 186.11, ["Mega|Ride"] = 137.48, ["Mega|Fly|Ride"] = 288.23}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.2, ["Fly"] = 165, ["Ride"] = 16.66, ["Neon"] = 3.83, ["Neon|Ride"] = 25.5, ["Neon|Fly|Ride"] = 152.06, ["Mega"] = 21.96, ["Mega|Ride"] = 55, ["Mega|Fly|Ride"] = 143}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.2, ["Fly"] = 27.49, ["Ride"] = 20.44, ["Fly|Ride"] = 61.3, ["Neon"] = 9.42, ["Neon|Fly"] = 37.48, ["Neon|Ride"] = 27.5, ["Neon|Fly|Ride"] = 56.74, ["Mega"] = 197.45, ["Mega|Fly"] = 202, ["Mega|Ride"] = 152.06, ["Mega|Fly|Ride"] = 192.5}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.2, ["Fly"] = 22.72, ["Ride"] = 16.01, ["Fly|Ride"] = 41.25, ["Neon"] = 2.2, ["Neon|Fly"] = 96.25, ["Neon|Ride"] = 19.35, ["Neon|Fly|Ride"] = 51.36, ["Mega"] = 23.81, ["Mega|Ride"] = 57.89}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.2, ["Fly"] = 67.38, ["Ride"] = 19.35, ["Fly|Ride"] = 97.63, ["Neon"] = 3.68, ["Neon|Ride"] = 20.02, ["Neon|Fly|Ride"] = 134.72, ["Mega"] = 37.71, ["Mega|Fly"] = 120.84, ["Mega|Ride"] = 54.95, ["Mega|Fly|Ride"] = 141.63}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.2, ["Ride"] = 45.41, ["Fly|Ride"] = 68.75, ["Neon"] = 2.2, ["Neon|Ride"] = 147.13, ["Mega"] = 20.44, ["Mega|Fly|Ride"] = 178.08}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 6.54, ["Ride"] = 165, ["Neon"] = 27.5, ["Neon|Ride"] = 330, ["Neon|Fly|Ride"] = 680.82, ["Mega"] = 160.88, ["Mega|Fly|Ride"] = 822.95}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 8.97, ["Fly"] = 41.25, ["Ride"] = 29.52, ["Neon"] = 79.73, ["Neon|Ride"] = 96.69, ["Neon|Fly|Ride"] = 302.5, ["Mega"] = 363, ["Mega|Ride"] = 481.25, ["Mega|Fly|Ride"] = 763.13}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 4.94, ["Fly"] = 19.29, ["Ride"] = 20.43, ["Fly|Ride"] = 43.99, ["Neon"] = 41.33, ["Neon|Ride"] = 49.5, ["Neon|Fly|Ride"] = 111.37, ["Mega"] = 567.98, ["Mega|Ride"] = 425.52, ["Mega|Fly|Ride"] = 341.58}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 92.13, ["Ride"] = 152.08, ["Fly|Ride"] = 299.75, ["Neon"] = 478.5, ["Neon|Ride"] = 538.99, ["Mega"] = 2000.63, ["Mega|Ride"] = 2155.92, ["Mega|Fly|Ride"] = 1831.38}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 38.6, ["Ride"] = 137.5, ["Fly|Ride"] = 158.35, ["Neon"] = 412.5, ["Mega"] = 477.82, ["Mega|Fly"] = 696.71, ["Mega|Ride"] = 588.5}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.2, ["Fly"] = 17.52, ["Ride"] = 17.03, ["Fly|Ride"] = 61.3, ["Neon"] = 2.71, ["Neon|Fly"] = 21.98, ["Neon|Ride"] = 17.88, ["Neon|Fly|Ride"] = 56.38, ["Mega"] = 24.99, ["Mega|Ride"] = 98.73, ["Mega|Fly|Ride"] = 453.89}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.2, ["Fly"] = 18.1, ["Ride"] = 15.27, ["Fly|Ride"] = 35.75, ["Neon"] = 3.45, ["Neon|Fly"] = 26.12, ["Neon|Ride"] = 16.94, ["Neon|Fly|Ride"] = 44.75, ["Mega"] = 49.5, ["Mega|Fly"] = 150.43, ["Mega|Ride"] = 44, ["Mega|Fly|Ride"] = 110}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 412.5, ["Ride"] = 522.5, ["Fly|Ride"] = 636.46, ["Neon|Ride"] = 1890.72, ["Neon|Fly|Ride"] = 2014.08}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 5.45, ["Ride"] = 81.13, ["Fly|Ride"] = 275, ["Neon"] = 20.63, ["Neon|Ride"] = 110, ["Mega"] = 287.62, ["Mega|Ride"] = 399.52, ["Mega|Fly|Ride"] = 1361.63}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.2, ["Ride"] = 16.47, ["Fly|Ride"] = 48.13, ["Neon"] = 5.5, ["Neon|Fly"] = 45.41, ["Neon|Ride"] = 17.88, ["Neon|Fly|Ride"] = 76.04, ["Mega"] = 52.86, ["Mega|Fly"] = 106.67, ["Mega|Ride"] = 78.38, ["Mega|Fly|Ride"] = 144.09}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 65.99, ["Ride"] = 107.25, ["Fly|Ride"] = 253.08, ["Neon"] = 289.06, ["Neon|Ride"] = 346.42, ["Neon|Fly|Ride"] = 612.7, ["Mega"] = 863.6, ["Mega|Ride"] = 880, ["Mega|Fly|Ride"] = 1082.65}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.2, ["Fly"] = 45.41, ["Ride"] = 18.12, ["Fly|Ride"] = 38.6, ["Neon"] = 11.37, ["Neon|Fly"] = 74.23, ["Neon|Ride"] = 23.38, ["Neon|Fly|Ride"] = 87.56, ["Mega"] = 107.53, ["Mega|Ride"] = 132.28, ["Mega|Fly|Ride"] = 204.88}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.2, ["Ride"] = 22.98, ["Fly|Ride"] = 160.88, ["Neon"] = 2.2, ["Neon|Ride"] = 24.75, ["Neon|Fly|Ride"] = 162.12, ["Mega"] = 16.48, ["Mega|Fly"] = 89.38, ["Mega|Ride"] = 56.32, ["Mega|Fly|Ride"] = 151.09}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 55, ["Fly"] = 606.08, ["Ride"] = 79.75, ["Fly|Ride"] = 303.01, ["Neon"] = 164.99, ["Neon|Ride"] = 272.34, ["Neon|Fly|Ride"] = 412.5, ["Mega"] = 830.6, ["Mega|Ride"] = 657.25, ["Mega|Fly|Ride"] = 673.72}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.2, ["Ride"] = 51.86, ["Neon"] = 4.11, ["Neon|Ride"] = 59.02, ["Neon|Fly|Ride"] = 136.17, ["Mega"] = 50.68, ["Mega|Ride"] = 68.75, ["Mega|Fly|Ride"] = 123.75}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 41.25, ["Fly"] = 113.5, ["Ride"] = 84, ["Fly|Ride"] = 203.14, ["Neon"] = 239.25, ["Neon|Ride"] = 224.69, ["Neon|Fly|Ride"] = 301.83}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 4.12, ["Fly"] = 55, ["Ride"] = 61.3, ["Neon"] = 31.32, ["Neon|Ride"] = 55, ["Mega"] = 201.26, ["Mega|Ride"] = 272.34, ["Mega|Fly|Ride"] = 389.22}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.2, ["Fly"] = 76.06, ["Ride"] = 20.61, ["Neon"] = 17.03, ["Neon|Ride"] = 127.77, ["Neon|Fly|Ride"] = 426.25, ["Mega"] = 103.13, ["Mega|Ride"] = 220, ["Mega|Fly|Ride"] = 603.66}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 34.38, ["Ride"] = 161.99, ["Fly|Ride"] = 336.8, ["Mega|Ride"] = 2641.38}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.2, ["Fly"] = 105.02, ["Ride"] = 27.81, ["Fly|Ride"] = 148.61, ["Neon"] = 4.11, ["Neon|Ride"] = 32.16, ["Neon|Fly|Ride"] = 101.75, ["Mega"] = 34.38, ["Mega|Ride"] = 74.25, ["Mega|Fly|Ride"] = 225.38}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.2, ["Fly"] = 20.43, ["Ride"] = 16.49, ["Fly|Ride"] = 80.08, ["Neon"] = 12.37, ["Neon|Ride"] = 55, ["Neon|Fly|Ride"] = 90.79, ["Mega|Fly|Ride"] = 439.15}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 8.14, ["Fly"] = 35.2, ["Ride"] = 29.32, ["Fly|Ride"] = 137.5, ["Neon"] = 39.88, ["Neon|Ride"] = 68.74, ["Neon|Fly|Ride"] = 302.98, ["Mega"] = 293.35, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 453.89}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 6.86, ["Fly"] = 59.82, ["Ride"] = 23.14, ["Fly|Ride"] = 55.62, ["Neon"] = 37.13, ["Neon|Fly"] = 90.75, ["Neon|Ride"] = 44.76, ["Neon|Fly|Ride"] = 89.38, ["Mega"] = 236.86, ["Mega|Ride"] = 283.38, ["Mega|Fly|Ride"] = 330}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 34.38, ["Fly"] = 48.13, ["Ride"] = 37.1, ["Fly|Ride"] = 41.25, ["Neon"] = 75.33, ["Neon|Ride"] = 80.99, ["Neon|Fly|Ride"] = 114.13, ["Mega"] = 605.93, ["Mega|Ride"] = 374.97, ["Mega|Fly|Ride"] = 401.82}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 55, ["Ride"] = 121.75, ["Fly|Ride"] = 165, ["Neon"] = 260.67, ["Neon|Ride"] = 301.12, ["Neon|Fly|Ride"] = 343.75, ["Mega"] = 1219.55, ["Mega|Ride"] = 1252.96, ["Mega|Fly|Ride"] = 1186.63}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 4.13, ["Ride"] = 30.66, ["Fly|Ride"] = 45.38, ["Neon"] = 12.37, ["Neon|Ride"] = 64.76, ["Neon|Fly|Ride"] = 320.02, ["Mega"] = 81, ["Mega|Ride"] = 162.25, ["Mega|Fly|Ride"] = 293.56}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 5.49, ["Ride"] = 43.29, ["Fly|Ride"] = 68.74, ["Neon"] = 13.74, ["Neon|Ride"] = 65.83, ["Neon|Fly|Ride"] = 137.5, ["Mega"] = 128.03, ["Mega|Fly"] = 302.98, ["Mega|Ride"] = 220.15, ["Mega|Fly|Ride"] = 392.62}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 11, ["Fly"] = 74.74, ["Ride"] = 35.75, ["Fly|Ride"] = 1513.86, ["Neon"] = 49.61, ["Neon|Ride"] = 111.21, ["Neon|Fly|Ride"] = 663.83, ["Mega|Fly|Ride"] = 452.75}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.2, ["Fly"] = 16.5, ["Ride"] = 12.79, ["Fly|Ride"] = 24.75, ["Neon"] = 2.2, ["Neon|Fly"] = 41.25, ["Neon|Ride"] = 17.03, ["Neon|Fly|Ride"] = 61.11, ["Mega"] = 10.98, ["Mega|Fly"] = 68.75, ["Mega|Ride"] = 45.35, ["Mega|Fly|Ride"] = 90.74}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 66, ["Ride"] = 145.05, ["Fly|Ride"] = 334.79, ["Neon"] = 240.72, ["Neon|Fly"] = 2572.64, ["Neon|Ride"] = 322.68, ["Neon|Fly|Ride"] = 515.16, ["Mega"] = 1612.08, ["Mega|Ride"] = 1023.4, ["Mega|Fly|Ride"] = 1030.3}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.2, ["Ride"] = 303.01, ["Fly|Ride"] = 114.13, ["Neon"] = 4.11, ["Neon|Ride"] = 54.48, ["Mega"] = 48.36, ["Mega|Ride"] = 149.8, ["Mega|Fly|Ride"] = 465.18}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.2, ["Ride"] = 17.86, ["Fly|Ride"] = 138.6, ["Neon"] = 13.73, ["Neon|Ride"] = 27.5, ["Neon|Fly|Ride"] = 129.47, ["Mega"] = 165, ["Mega|Ride"] = 438.44, ["Mega|Fly|Ride"] = 293.57}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 72.86, ["Ride"] = 152.5, ["Fly|Ride"] = 288.27, ["Neon"] = 279.13, ["Neon|Ride"] = 336.88, ["Neon|Fly|Ride"] = 521.71, ["Mega"] = 1247.03, ["Mega|Ride"] = 1139.23, ["Mega|Fly|Ride"] = 1343.48}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.2, ["Ride"] = 76.05, ["Neon"] = 4.95, ["Neon|Ride"] = 55.27, ["Mega"] = 50.36, ["Mega|Ride"] = 119.08, ["Mega|Fly|Ride"] = 327.25}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 5.49}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.2, ["Fly"] = 55, ["Ride"] = 49.96, ["Fly|Ride"] = 267.14, ["Neon"] = 6.88, ["Neon|Ride"] = 44, ["Neon|Fly|Ride"] = 320.48, ["Mega"] = 65.99, ["Mega|Fly"] = 131.63, ["Mega|Ride"] = 104.48, ["Mega|Fly|Ride"] = 257.59}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.2}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 151.25, ["Ride"] = 212.25, ["Fly|Ride"] = 303.01, ["Neon"] = 548.63, ["Neon|Ride"] = 518.68, ["Neon|Fly|Ride"] = 757.63, ["Mega"] = 2523.55, ["Mega|Ride"] = 2723.25, ["Mega|Fly|Ride"] = 2287.66}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.75, ["Ride"] = 61.3, ["Neon"] = 26.12, ["Neon|Ride"] = 96.09, ["Neon|Fly|Ride"] = 142.98, ["Mega"] = 137.5, ["Mega|Ride"] = 161.14, ["Mega|Fly|Ride"] = 403.64}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.2, ["Fly"] = 76.06, ["Ride"] = 20.63, ["Neon"] = 5.49, ["Neon|Ride"] = 29.15, ["Neon|Fly|Ride"] = 302.98, ["Mega"] = 45.28, ["Mega|Ride"] = 104.55, ["Mega|Fly|Ride"] = 197.45}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 4.07, ["Ride"] = 25.6, ["Neon"] = 55, ["Neon|Ride"] = 102.13, ["Neon|Fly|Ride"] = 453.89, ["Mega"] = 379, ["Mega|Ride"] = 722.67, ["Mega|Fly|Ride"] = 550}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 8.23, ["Fly"] = 108.4, ["Ride"] = 16.83, ["Neon"] = 98.73, ["Neon|Ride"] = 106.67, ["Neon|Fly|Ride"] = 133.08, ["Mega"] = 407, ["Mega|Ride"] = 490.2, ["Mega|Fly|Ride"] = 469.26}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 27.5, ["Ride"] = 61.88, ["Fly|Ride"] = 303.01, ["Neon"] = 119.63, ["Neon|Ride"] = 177.38, ["Neon|Fly|Ride"] = 297, ["Mega"] = 330, ["Mega|Ride"] = 453.75, ["Mega|Fly|Ride"] = 708.34}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 152.1, ["Fly"] = 357.5, ["Ride"] = 165, ["Fly|Ride"] = 257.61, ["Neon"] = 683.54, ["Neon|Ride"] = 680.63, ["Neon|Fly|Ride"] = 605.93, ["Mega|Fly|Ride"] = 2062.5}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 4.83, ["Fly"] = 19.31, ["Ride"] = 17.86, ["Fly|Ride"] = 41.25, ["Neon"] = 28.6, ["Neon|Fly"] = 275, ["Neon|Ride"] = 34.35, ["Neon|Fly|Ride"] = 81.68, ["Mega"] = 756.85, ["Mega|Ride"] = 431.19, ["Mega|Fly|Ride"] = 275}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.75, ["Ride"] = 45.41, ["Fly|Ride"] = 148.49, ["Neon"] = 17.75, ["Neon|Ride"] = 61.27, ["Neon|Fly|Ride"] = 226.95, ["Mega"] = 192.5, ["Mega|Ride"] = 96.25}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 8.8, ["Fly"] = 241.77, ["Ride"] = 24.74, ["Fly|Ride"] = 149.81, ["Neon"] = 82.5, ["Neon|Ride"] = 112.36, ["Mega"] = 353.59, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 675.15}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 43.97, ["Fly"] = 90.81, ["Ride"] = 63.25, ["Fly|Ride"] = 56.82, ["Neon"] = 158.12, ["Neon|Fly"] = 453.94, ["Neon|Ride"] = 246.07, ["Neon|Fly|Ride"] = 247.5, ["Mega"] = 953.15, ["Mega|Ride"] = 902.83, ["Mega|Fly|Ride"] = 1237.5}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 76.05, ["Neon"] = 145.37, ["Neon|Ride"] = 605.93, ["Mega"] = 878.27, ["Mega|Ride"] = 544.67, ["Mega|Fly|Ride"] = 641.45}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 294.25, ["Ride"] = 302.93, ["Fly|Ride"] = 481.25, ["Neon"] = 1237.5, ["Neon|Fly|Ride"] = 1424.5, ["Mega"] = 5749.45, ["Mega|Fly|Ride"] = 5631.77}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 28.87, ["Fly"] = 151.02, ["Ride"] = 34.02, ["Fly|Ride"] = 60.5, ["Neon"] = 152.08, ["Neon|Ride"] = 110.93, ["Neon|Fly|Ride"] = 206.25, ["Mega"] = 645.32, ["Mega|Ride"] = 636.86, ["Mega|Fly|Ride"] = 726.21}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.2, ["Fly"] = 17.03, ["Ride"] = 13.63, ["Fly|Ride"] = 36.78, ["Neon"] = 2.2, ["Neon|Fly"] = 34.38, ["Neon|Ride"] = 16.75, ["Neon|Fly|Ride"] = 57.89, ["Mega"] = 17.86, ["Mega|Ride"] = 43.31, ["Mega|Fly|Ride"] = 125.97}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.75, ["Ride"] = 41.25, ["Neon"] = 19.25, ["Neon|Ride"] = 73.29, ["Neon|Fly|Ride"] = 240.5, ["Mega"] = 159.49, ["Mega|Ride"] = 348.36}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.68, ["Fly"] = 48.81, ["Ride"] = 38.5, ["Fly|Ride"] = 165, ["Neon"] = 14.36, ["Neon|Fly"] = 83.99, ["Neon|Ride"] = 39.73, ["Neon|Fly|Ride"] = 687.5, ["Mega"] = 101.41, ["Mega|Fly"] = 605.93, ["Mega|Ride"] = 190.65, ["Mega|Fly|Ride"] = 425.52}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 481.25, ["Ride"] = 619.12, ["Fly|Ride"] = 721.76, ["Neon|Ride"] = 1846.13, ["Neon|Fly|Ride"] = 1925, ["Mega|Fly|Ride"] = 5021.5}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.2, ["Fly"] = 74.25, ["Ride"] = 16.48, ["Fly|Ride"] = 66.19, ["Neon"] = 13.74, ["Neon|Ride"] = 35.72, ["Neon|Fly|Ride"] = 82.5, ["Mega"] = 256.45, ["Mega|Fly|Ride"] = 331.34}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 11, ["Fly"] = 22.72, ["Ride"] = 22, ["Fly|Ride"] = 59.13, ["Neon"] = 45.41, ["Neon|Ride"] = 68.75, ["Neon|Fly|Ride"] = 120.85, ["Mega"] = 299.58, ["Mega|Fly"] = 290.13, ["Mega|Ride"] = 322.68, ["Mega|Fly|Ride"] = 796.57}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 4.11, ["Fly"] = 29.37, ["Ride"] = 31.63, ["Fly|Ride"] = 71.56, ["Neon"] = 13.75, ["Neon|Fly"] = 82.48, ["Neon|Ride"] = 44.27, ["Neon|Fly|Ride"] = 137.44, ["Mega"] = 105.54, ["Mega|Ride"] = 131.98, ["Mega|Fly|Ride"] = 322.68}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 55, ["Fly"] = 95.52, ["Ride"] = 61.88, ["Fly|Ride"] = 60.45, ["Neon"] = 221.82, ["Neon|Fly|Ride"] = 348.36, ["Mega|Ride"] = 885.5, ["Mega|Fly|Ride"] = 603.66}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.2, ["Ride"] = 35.75, ["Fly|Ride"] = 60.5, ["Neon"] = 8.19, ["Neon|Ride"] = 61.29, ["Neon|Fly|Ride"] = 220, ["Mega"] = 90.55, ["Mega|Ride"] = 149.8, ["Mega|Fly|Ride"] = 322.68}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 2.73, ["Fly"] = 55, ["Ride"] = 22, ["Fly|Ride"] = 65.28, ["Neon"] = 136.2, ["Neon|Ride"] = 178.75, ["Neon|Fly|Ride"] = 226.95, ["Mega"] = 756.85, ["Mega|Ride"] = 408.5, ["Mega|Fly|Ride"] = 605.93}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.2, ["Fly"] = 30.25, ["Ride"] = 23.51, ["Fly|Ride"] = 76.05, ["Neon"] = 2.75, ["Neon|Ride"] = 32.92, ["Neon|Fly|Ride"] = 104.5, ["Mega"] = 130.84, ["Mega|Ride"] = 106.67, ["Mega|Fly|Ride"] = 328.79}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 6.74, ["Neon"] = 27.5, ["Mega"] = 211.8, ["Mega|Ride"] = 257.59}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 24.99, ["Ride"] = 150.43, ["Neon"] = 257.61, ["Mega"] = 347.2, ["Mega|Ride"] = 645.32, ["Mega|Fly|Ride"] = 1134.7}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 9.63, ["Fly"] = 35.2, ["Ride"] = 23.38, ["Fly|Ride"] = 55, ["Neon"] = 46.75, ["Neon|Ride"] = 68.75, ["Neon|Fly|Ride"] = 160.88, ["Mega"] = 645.32, ["Mega|Ride"] = 322.68, ["Mega|Fly|Ride"] = 907.76}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 222.75, ["Fly"] = 283.75, ["Ride"] = 218.63, ["Fly|Ride"] = 254.38, ["Neon"] = 1293.19, ["Neon|Ride"] = 3740, ["Neon|Fly|Ride"] = 890.55, ["Mega|Fly|Ride"] = 4185.5}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.2, ["Fly"] = 24.75, ["Ride"] = 16.47, ["Fly|Ride"] = 59.07, ["Neon"] = 38.5, ["Neon|Ride"] = 33, ["Neon|Fly|Ride"] = 195.78, ["Mega"] = 161.95, ["Mega|Ride"] = 298.52, ["Mega|Fly|Ride"] = 275.54}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.2, ["Ride"] = 30.66, ["Fly|Ride"] = 122.38, ["Neon"] = 12.37, ["Neon|Ride"] = 45.4, ["Neon|Fly|Ride"] = 72.88, ["Mega"] = 110, ["Mega|Fly"] = 379, ["Mega|Ride"] = 152.06, ["Mega|Fly|Ride"] = 430.38}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 24.73, ["Ride"] = 96.25, ["Fly|Ride"] = 211.75, ["Neon"] = 79.75, ["Neon|Ride"] = 152.06, ["Neon|Fly|Ride"] = 295.62, ["Mega"] = 343.51, ["Mega|Ride"] = 330, ["Mega|Fly|Ride"] = 488.12}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 48.13, ["Ride"] = 56.38, ["Fly|Ride"] = 95.74, ["Neon"] = 261.25, ["Neon|Ride"] = 284.34, ["Neon|Fly|Ride"] = 466.68, ["Mega|Ride"] = 1531.12, ["Mega|Fly|Ride"] = 979}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 13.74, ["Fly"] = 67.36, ["Ride"] = 53.35, ["Fly|Ride"] = 120.31, ["Neon"] = 55, ["Neon|Ride"] = 71.43, ["Neon|Fly|Ride"] = 453.75, ["Mega"] = 258.5, ["Mega|Ride"] = 137.5, ["Mega|Fly|Ride"] = 367.13}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.2, ["Fly"] = 27.5, ["Ride"] = 16.33, ["Fly|Ride"] = 61.87, ["Neon"] = 16.48, ["Neon|Ride"] = 90.75}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 4.82, ["Ride"] = 39.87, ["Fly|Ride"] = 449.06, ["Neon"] = 17.81, ["Neon|Ride"] = 60.61, ["Neon|Fly|Ride"] = 142.99, ["Mega"] = 132.98, ["Mega|Fly"] = 271.2, ["Mega|Ride"] = 152.06, ["Mega|Fly|Ride"] = 272.25}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 67.09, ["Fly"] = 113.5, ["Ride"] = 113.01, ["Neon"] = 162.25, ["Neon|Ride"] = 206.25, ["Neon|Fly|Ride"] = 295.35, ["Mega"] = 575.29, ["Mega|Ride"] = 563.75, ["Mega|Fly|Ride"] = 529.38}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.2, ["Neon"] = 5.5, ["Neon|Fly"] = 112.26, ["Neon|Ride"] = 96.24, ["Mega"] = 37.12, ["Mega|Fly"] = 98.73, ["Mega|Ride"] = 108.63, ["Mega|Fly|Ride"] = 285.95}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 4.55, ["Ride"] = 316.69, ["Neon"] = 43.99, ["Neon|Ride"] = 756.85, ["Mega"] = 213.44, ["Mega|Ride"] = 275, ["Mega|Fly|Ride"] = 451.61}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1478.11, ["Fly"] = 1968.03, ["Ride"] = 1450.63, ["Fly|Ride"] = 1639, ["Neon"] = 4424.67, ["Neon|Fly|Ride"] = 4689.85, ["Mega|Fly|Ride"] = 15838.63}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 9.62, ["Ride"] = 41.24, ["Fly|Ride"] = 94.2, ["Neon"] = 81, ["Neon|Ride"] = 89.67, ["Neon|Fly|Ride"] = 137.5, ["Mega"] = 283.95, ["Mega|Ride"] = 261.25, ["Mega|Fly|Ride"] = 489.05}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.2, ["Fly"] = 81.01, ["Ride"] = 22.28, ["Fly|Ride"] = 96.71, ["Neon"] = 16.5, ["Neon|Fly"] = 82.5, ["Neon|Ride"] = 35.72, ["Neon|Fly|Ride"] = 106.14, ["Mega"] = 86.63, ["Mega|Ride"] = 93.06, ["Mega|Fly|Ride"] = 193.36}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 9.63, ["Ride"] = 48.36, ["Neon"] = 76.05, ["Neon|Ride"] = 302.98, ["Mega"] = 285.95}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.2, ["Ride"] = 18.04, ["Fly|Ride"] = 453.94, ["Neon"] = 2.2, ["Neon|Ride"] = 26.13, ["Mega"] = 12.36, ["Mega|Ride"] = 49.92, ["Mega|Fly|Ride"] = 104.5}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 82.5, ["Ride"] = 160.71, ["Fly|Ride"] = 415.8, ["Neon"] = 328.63, ["Neon|Ride"] = 410.85, ["Neon|Fly|Ride"] = 480.15, ["Mega"] = 1086.24, ["Mega|Ride"] = 1163.25, ["Mega|Fly|Ride"] = 1194.88}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.52, ["Ride"] = 22.19, ["Fly|Ride"] = 137.49, ["Neon"] = 22.86, ["Neon|Ride"] = 45.4, ["Neon|Fly|Ride"] = 136.17, ["Mega"] = 201.84, ["Mega|Ride"] = 206.25, ["Mega|Fly|Ride"] = 426.25}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.2, ["Ride"] = 26.12, ["Neon"] = 9.63, ["Neon|Ride"] = 74.53, ["Neon|Fly|Ride"] = 152.06, ["Mega"] = 118.25, ["Mega|Fly|Ride"] = 590.57}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 23.38, ["Fly"] = 61.23, ["Ride"] = 34.37, ["Fly|Ride"] = 113.63, ["Neon"] = 74.25, ["Neon|Fly"] = 226.98, ["Neon|Ride"] = 72.64, ["Neon|Fly|Ride"] = 149.8, ["Mega"] = 261.25, ["Mega|Ride"] = 335.78, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 4.12, ["Fly"] = 34.06, ["Ride"] = 28.88, ["Fly|Ride"] = 95.12, ["Neon"] = 20.63, ["Neon|Ride"] = 79.36, ["Neon|Fly|Ride"] = 121.42, ["Mega"] = 220.7, ["Mega|Ride"] = 157.03, ["Mega|Fly|Ride"] = 283.68}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 107.83, ["Ride"] = 113.65, ["Neon"] = 274.99, ["Neon|Ride"] = 548.63, ["Mega"] = 1189.16, ["Mega|Ride"] = 867.93, ["Mega|Fly|Ride"] = 1210.72}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 5.43, ["Ride"] = 70.82, ["Fly|Ride"] = 206.25, ["Neon"] = 13.06, ["Neon|Ride"] = 86.48, ["Neon|Fly|Ride"] = 206.25, ["Mega"] = 92.11, ["Mega|Ride"] = 149.88, ["Mega|Fly|Ride"] = 253}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 6.12, ["Fly"] = 68.75, ["Ride"] = 19.35, ["Fly|Ride"] = 55, ["Neon"] = 44, ["Neon|Ride"] = 44, ["Neon|Fly|Ride"] = 156.75, ["Mega"] = 291.17, ["Mega|Ride"] = 379, ["Mega|Fly|Ride"] = 374.47}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 158.13, ["Fly"] = 288.29, ["Ride"] = 226.92, ["Fly|Ride"] = 302.5, ["Neon"] = 825, ["Neon|Ride"] = 547.24, ["Neon|Fly|Ride"] = 603.63, ["Mega|Ride"] = 2661.65, ["Mega|Fly|Ride"] = 2264.63}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.2, ["Ride"] = 18.18, ["Fly|Ride"] = 50.82, ["Neon"] = 6.87, ["Neon|Fly"] = 68.75, ["Neon|Ride"] = 24.81, ["Neon|Fly|Ride"] = 86.61, ["Mega|Ride"] = 189.5, ["Mega|Fly|Ride"] = 302.5}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.39, ["Fly"] = 26.12, ["Ride"] = 21.58, ["Fly|Ride"] = 61.3, ["Neon"] = 23.19, ["Neon|Ride"] = 37.1, ["Neon|Fly|Ride"] = 110, ["Mega"] = 257.59, ["Mega|Ride"] = 193.11, ["Mega|Fly|Ride"] = 283.68}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.2, ["Fly"] = 17.88, ["Ride"] = 16.56, ["Fly|Ride"] = 54.98, ["Neon"] = 2.2, ["Neon|Fly"] = 20.44, ["Neon|Ride"] = 17.03, ["Neon|Fly|Ride"] = 45.29, ["Mega"] = 12.31, ["Mega|Ride"] = 20.44, ["Mega|Fly|Ride"] = 79.75}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.2, ["Fly"] = 40.4, ["Ride"] = 21.07, ["Neon"] = 3.56, ["Neon|Ride"] = 45.4, ["Neon|Fly|Ride"] = 80.99, ["Mega"] = 15.13, ["Mega|Ride"] = 40.59, ["Mega|Fly|Ride"] = 113.6}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.2, ["Fly"] = 142.32, ["Ride"] = 29.52, ["Neon"] = 10.99, ["Neon|Ride"] = 109.32, ["Neon|Fly|Ride"] = 532.94, ["Mega"] = 220, ["Mega|Ride"] = 250.78}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 79.75, ["Ride"] = 330, ["Neon"] = 452.06, ["Neon|Ride"] = 625.63, ["Neon|Fly|Ride"] = 660, ["Mega"] = 811.25}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.2, ["Fly"] = 15.72, ["Ride"] = 17.69, ["Fly|Ride"] = 47.68, ["Neon"] = 10.99, ["Neon|Fly"] = 21.42, ["Neon|Ride"] = 22, ["Neon|Fly|Ride"] = 69.28, ["Mega"] = 104.54, ["Mega|Fly"] = 224.51, ["Mega|Ride"] = 112.56, ["Mega|Fly|Ride"] = 175.93}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.2, ["Fly"] = 30.25, ["Ride"] = 19.25, ["Fly|Ride"] = 79.45, ["Neon"] = 12.01, ["Neon|Ride"] = 27.49, ["Neon|Fly|Ride"] = 89.38, ["Mega"] = 178.86, ["Mega|Fly"] = 136.17, ["Mega|Ride"] = 94.88, ["Mega|Fly|Ride"] = 199.38}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 4.12, ["Fly"] = 136.13, ["Ride"] = 27.5, ["Fly|Ride"] = 82.5, ["Neon"] = 12.38, ["Neon|Ride"] = 27.5, ["Neon|Fly|Ride"] = 147.13, ["Mega"] = 82.09, ["Mega|Fly"] = 222.75, ["Mega|Ride"] = 100.63, ["Mega|Fly|Ride"] = 166.7}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 8.22, ["Ride"] = 106.67, ["Neon"] = 45.4, ["Neon|Ride"] = 96.33, ["Neon|Fly|Ride"] = 192.5, ["Mega"] = 310.92, ["Mega|Fly"] = 483.39, ["Mega|Ride"] = 610.5, ["Mega|Fly|Ride"] = 764.25}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 9.09, ["Neon"] = 82.5, ["Mega"] = 280.5, ["Mega|Fly|Ride"] = 1361.63}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.2, ["Fly"] = 64.85, ["Ride"] = 17.88, ["Fly|Ride"] = 64.62, ["Neon"] = 19.95, ["Neon|Ride"] = 37.12, ["Neon|Fly|Ride"] = 120.85, ["Mega"] = 169.13, ["Mega|Ride"] = 152.06, ["Mega|Fly|Ride"] = 328.63}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.2, ["Fly"] = 20.63, ["Ride"] = 15.66, ["Fly|Ride"] = 55, ["Neon"] = 11, ["Neon|Fly"] = 48.36, ["Neon|Ride"] = 34.7, ["Neon|Fly|Ride"] = 90.79, ["Mega"] = 302.98, ["Mega|Ride"] = 166.37, ["Mega|Fly|Ride"] = 235.13}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 198, ["Fly"] = 412.5, ["Ride"] = 261.23, ["Fly|Ride"] = 302.5, ["Neon"] = 1461.65, ["Neon|Ride"] = 1450.16, ["Neon|Fly|Ride"] = 1528.43, ["Mega|Fly|Ride"] = 3836.25}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 5.49, ["Fly|Ride"] = 113.49, ["Neon"] = 16.47, ["Neon|Ride"] = 61.29, ["Neon|Fly|Ride"] = 123.75, ["Mega"] = 89.38, ["Mega|Ride"] = 319.06, ["Mega|Fly|Ride"] = 379}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.2, ["Ride"] = 17.38, ["Fly|Ride"] = 64.6, ["Neon"] = 16.91, ["Neon|Ride"] = 36.67, ["Neon|Fly|Ride"] = 296.16, ["Mega"] = 148.5, ["Mega|Ride"] = 152.06, ["Mega|Fly|Ride"] = 247.5}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 4.05, ["Neon"] = 29.97, ["Neon|Fly|Ride"] = 649.97, ["Mega"] = 163.41, ["Mega|Ride"] = 348.36, ["Mega|Fly|Ride"] = 890.32}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.2, ["Fly"] = 27.5, ["Ride"] = 16.94, ["Fly|Ride"] = 41.25, ["Neon"] = 2.2, ["Neon|Fly"] = 28.63, ["Neon|Ride"] = 13.75, ["Neon|Fly|Ride"] = 41.25, ["Mega"] = 20.34, ["Mega|Fly"] = 88, ["Mega|Ride"] = 28.88, ["Mega|Fly|Ride"] = 105.87}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.2, ["Fly"] = 38.19, ["Ride"] = 16.49, ["Fly|Ride"] = 95.95, ["Neon"] = 15.82, ["Neon|Ride"] = 34.35, ["Neon|Fly|Ride"] = 99.44, ["Mega"] = 152.06, ["Mega|Ride"] = 109.99, ["Mega|Fly|Ride"] = 229.61}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 4.13, ["Neon"] = 8.24, ["Neon|Ride"] = 302.98, ["Neon|Fly|Ride"] = 412.5, ["Mega"] = 68.09, ["Mega|Ride"] = 120.85, ["Mega|Fly|Ride"] = 1068.38}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 77, ["Fly"] = 89.47, ["Ride"] = 110, ["Fly|Ride"] = 175.91, ["Neon|Ride"] = 755.7, ["Neon|Fly|Ride"] = 522.5, ["Mega|Ride"] = 3784.18, ["Mega|Fly|Ride"] = 1787.5}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 4.02, ["Fly"] = 82.5, ["Ride"] = 20.44, ["Neon"] = 19.19, ["Neon|Ride"] = 64.54, ["Neon|Fly|Ride"] = 152.06, ["Mega"] = 130.87, ["Mega|Ride"] = 158.13}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.2, ["Neon"] = 5.78, ["Neon|Fly|Ride"] = 542.6, ["Mega"] = 48.13, ["Mega|Fly"] = 275, ["Mega|Ride"] = 89.37, ["Mega|Fly|Ride"] = 258.72}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 72.88, ["Fly"] = 220, ["Ride"] = 129.41, ["Fly|Ride"] = 231.52, ["Neon"] = 198, ["Neon|Ride"] = 220.28, ["Neon|Fly|Ride"] = 360.25, ["Mega"] = 602.53, ["Mega|Ride"] = 577.5, ["Mega|Fly|Ride"] = 783.63}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.2, ["Fly"] = 18.15, ["Ride"] = 13.3, ["Fly|Ride"] = 57.94, ["Neon"] = 2.2, ["Neon|Fly"] = 39.87, ["Neon|Ride"] = 16.49, ["Neon|Fly|Ride"] = 38.5, ["Mega"] = 13.72, ["Mega|Ride"] = 32.93, ["Mega|Fly|Ride"] = 97.35}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.2, ["Ride"] = 18.18, ["Neon"] = 2.2, ["Neon|Ride"] = 48.13, ["Mega"] = 20.6, ["Mega|Fly"] = 137.5, ["Mega|Ride"] = 79.86, ["Mega|Fly|Ride"] = 307.61}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.2, ["Fly"] = 76.06, ["Ride"] = 42.62, ["Neon"] = 7.12, ["Neon|Ride"] = 66.96, ["Neon|Fly|Ride"] = 161.95, ["Mega"] = 57.75, ["Mega|Ride"] = 115.49, ["Mega|Fly|Ride"] = 261.25}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.76, ["Fly"] = 39.88, ["Ride"] = 39.35, ["Fly|Ride"] = 107.5, ["Neon"] = 16.49, ["Neon|Fly"] = 65.82, ["Neon|Ride"] = 59.13, ["Neon|Fly|Ride"] = 177.38, ["Mega"] = 88, ["Mega|Fly"] = 162.25, ["Mega|Ride"] = 98.37, ["Mega|Fly|Ride"] = 224.54}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.2, ["Ride"] = 13.31, ["Fly|Ride"] = 32.54, ["Neon"] = 2.2, ["Neon|Ride"] = 22.71, ["Neon|Fly|Ride"] = 68.75, ["Mega"] = 15.11, ["Mega|Ride"] = 31.63, ["Mega|Fly|Ride"] = 149.88}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 12.38, ["Ride"] = 110, ["Fly|Ride"] = 343.75, ["Neon|Fly"] = 161.98, ["Neon|Fly|Ride"] = 206.25, ["Mega"] = 451.61, ["Mega|Ride"] = 315.46, ["Mega|Fly|Ride"] = 544.67}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2873.75, ["Ride"] = 2706, ["Fly|Ride"] = 2736.25, ["Neon|Ride"] = 9625, ["Neon|Fly|Ride"] = 11187.97, ["Mega|Fly|Ride"] = 37823.47}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.2, ["Fly"] = 39.44, ["Ride"] = 15.93, ["Fly|Ride"] = 49.49, ["Neon"] = 9.63, ["Neon|Fly"] = 24.18, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 48.13, ["Mega"] = 68.74, ["Mega|Fly"] = 113.48, ["Mega|Ride"] = 92.13, ["Mega|Fly|Ride"] = 192.5}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.75, ["Neon"] = 13.74, ["Neon|Fly|Ride"] = 241.7, ["Mega"] = 76.04, ["Mega|Fly"] = 687.5, ["Mega|Ride"] = 338.25, ["Mega|Fly|Ride"] = 907.76}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 15.67, ["Ride"] = 34.37, ["Fly|Ride"] = 81.13, ["Neon"] = 136.13, ["Neon|Ride"] = 151.24, ["Mega"] = 463.29, ["Mega|Ride"] = 424.4, ["Mega|Fly|Ride"] = 878.27}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 59.03, ["Ride"] = 165, ["Neon"] = 167.75, ["Neon|Ride"] = 483.39, ["Neon|Fly|Ride"] = 907.76, ["Mega"] = 806.04, ["Mega|Ride"] = 676.3, ["Mega|Fly|Ride"] = 567.36}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 158.45, ["Fly"] = 303.05, ["Ride"] = 187, ["Fly|Ride"] = 287.09, ["Neon"] = 1207.49, ["Neon|Ride"] = 1005.34, ["Neon|Fly|Ride"] = 907.76, ["Mega"] = 6808.1, ["Mega|Fly|Ride"] = 2994.2}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 5.48, ["Ride"] = 31.63, ["Fly|Ride"] = 93.16, ["Neon"] = 17.03, ["Neon|Ride"] = 102.17, ["Neon|Fly|Ride"] = 96.25, ["Mega"] = 145.03, ["Mega|Fly"] = 158.87, ["Mega|Ride"] = 96.69, ["Mega|Fly|Ride"] = 453.75}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.2, ["Fly|Ride"] = 137.5, ["Neon"] = 8.23, ["Neon|Ride"] = 53.34, ["Mega"] = 76.04, ["Mega|Ride"] = 110, ["Mega|Fly|Ride"] = 295.63}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.2, ["Fly"] = 110, ["Ride"] = 24.75, ["Neon"] = 5.49, ["Neon|Ride"] = 34.38, ["Neon|Fly|Ride"] = 90.79, ["Mega"] = 66.16, ["Mega|Fly"] = 161.95, ["Mega|Ride"] = 119.65, ["Mega|Fly|Ride"] = 192.5}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 17.86, ["Neon|Ride"] = 137.5, ["Mega"] = 467.5, ["Mega|Ride"] = 474.31, ["Mega|Fly|Ride"] = 458.57}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.2, ["Ride"] = 55, ["Neon"] = 2.2, ["Neon|Ride"] = 39.73, ["Mega"] = 13.34, ["Mega|Fly"] = 85.12, ["Mega|Ride"] = 102.79}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 106.68, ["Fly|Ride"] = 177.38, ["Neon"] = 431.25, ["Neon|Ride"] = 429, ["Neon|Fly|Ride"] = 639.91, ["Mega"] = 1756.5, ["Mega|Fly|Ride"] = 1512.5}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.2, ["Ride"] = 33.83, ["Neon"] = 7.28, ["Neon|Ride"] = 137.5, ["Neon|Fly|Ride"] = 302.98, ["Mega"] = 86.26, ["Mega|Ride"] = 127.88}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 43.97, ["Ride"] = 78.38, ["Fly|Ride"] = 334.79, ["Neon"] = 322.73, ["Neon|Ride"] = 398.58, ["Neon|Fly|Ride"] = 452.75, ["Mega"] = 1513.68, ["Mega|Ride"] = 1664.6, ["Mega|Fly|Ride"] = 1375}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.2, ["Fly"] = 20.44, ["Ride"] = 17.1, ["Fly|Ride"] = 90.8, ["Neon"] = 2.9, ["Neon|Fly"] = 76.05, ["Neon|Ride"] = 32.93, ["Neon|Fly|Ride"] = 106.56, ["Mega"] = 35.75, ["Mega|Ride"] = 142.61, ["Mega|Fly|Ride"] = 181.56}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.2, ["Ride"] = 3026.58, ["Neon"] = 12.37, ["Mega"] = 89.38, ["Mega|Ride"] = 190.33, ["Mega|Fly|Ride"] = 680.82}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 2.71, ["Fly"] = 90.81, ["Ride"] = 34.38, ["Fly|Ride"] = 137.5, ["Neon"] = 16.5, ["Neon|Ride"] = 98.73, ["Neon|Fly|Ride"] = 412.5, ["Mega"] = 105.88, ["Mega|Ride"] = 212.21, ["Mega|Fly|Ride"] = 288.23}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 539, ["Ride"] = 756.94, ["Fly|Ride"] = 752.13, ["Neon"] = 1491.08, ["Neon|Ride"] = 1347.5, ["Neon|Fly|Ride"] = 1641.91, ["Mega"] = 6052.4, ["Mega|Ride"] = 3693.25, ["Mega|Fly|Ride"] = 3744.38}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 28.88, ["Fly"] = 907.98, ["Ride"] = 45.95, ["Fly|Ride"] = 102.15, ["Neon"] = 217.74, ["Neon|Ride"] = 137.49, ["Neon|Fly|Ride"] = 275, ["Mega"] = 1150.58, ["Mega|Ride"] = 1007.88, ["Mega|Fly|Ride"] = 893.01}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.2, ["Fly"] = 20.63, ["Ride"] = 16.87, ["Fly|Ride"] = 68.75, ["Neon"] = 4.13, ["Neon|Ride"] = 24.31, ["Neon|Fly|Ride"] = 95.32, ["Mega"] = 116.87, ["Mega|Ride"] = 74.25, ["Mega|Fly|Ride"] = 164.99}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 8.24, ["Fly"] = 116.88, ["Ride"] = 35.75, ["Fly|Ride"] = 61.3, ["Neon"] = 34.68, ["Neon|Fly"] = 113.63, ["Neon|Ride"] = 68.75, ["Neon|Fly|Ride"] = 191.13, ["Mega"] = 242, ["Mega|Fly"] = 618.75, ["Mega|Ride"] = 295.29, ["Mega|Fly|Ride"] = 367.91}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.93, ["Ride"] = 22.72, ["Fly|Ride"] = 71.33, ["Neon"] = 70.37, ["Neon|Ride"] = 96.69, ["Neon|Fly|Ride"] = 160.88, ["Mega"] = 271.2, ["Mega|Ride"] = 281.42, ["Mega|Fly|Ride"] = 397.16}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 6.82, ["Neon"] = 13.75, ["Neon|Ride"] = 302.98, ["Mega"] = 42.63, ["Mega|Ride"] = 110, ["Mega|Fly|Ride"] = 167.95}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.2, ["Fly"] = 152.62, ["Ride"] = 16.04, ["Fly|Ride"] = 57.74, ["Neon"] = 11.37, ["Neon|Ride"] = 61.88, ["Mega"] = 212.21, ["Mega|Ride"] = 145.03, ["Mega|Fly|Ride"] = 453.89}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 110, ["Ride"] = 135.82, ["Fly|Ride"] = 222.75, ["Neon|Ride"] = 481.25, ["Neon|Fly|Ride"] = 591.25, ["Mega"] = 4350.42, ["Mega|Fly|Ride"] = 3326.9}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 48.51, ["Ride"] = 220, ["Neon"] = 203.14, ["Mega"] = 1210.72, ["Mega|Fly|Ride"] = 832.87}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2875.29, ["Fly"] = 2901.19, ["Ride"] = 2310, ["Fly|Ride"] = 2429.63, ["Neon"] = 13617.81, ["Neon|Ride"] = 8056.72, ["Neon|Fly|Ride"] = 5637.5, ["Mega|Fly|Ride"] = 20900}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.2, ["Fly"] = 68750, ["Ride"] = 23.38, ["Fly|Ride"] = 161.74, ["Neon"] = 11.53, ["Neon|Fly"] = 71.5, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 197.23, ["Mega"] = 77.17, ["Mega|Ride"] = 112.36, ["Mega|Fly|Ride"] = 301.83}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 2.48, ["Ride"] = 26.12, ["Neon"] = 12.2, ["Neon|Ride"] = 26.6, ["Neon|Fly|Ride"] = 120.83, ["Mega"] = 82.77, ["Mega|Ride"] = 101.75, ["Mega|Fly|Ride"] = 230.84}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1375, ["Fly"] = 1934.13, ["Ride"] = 1443.75, ["Fly|Ride"] = 1501.5, ["Neon"] = 5143.01, ["Neon|Fly|Ride"] = 3987.5, ["Mega"] = 18154.91, ["Mega|Ride"] = 17182.49, ["Mega|Fly|Ride"] = 13222}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 66, ["Neon"] = 297.21, ["Neon|Ride"] = 907.76, ["Neon|Fly|Ride"] = 1128.7, ["Mega|Ride"] = 1210.72, ["Mega|Fly|Ride"] = 898.41}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.2, ["Ride"] = 39.73, ["Fly|Ride"] = 55, ["Neon"] = 12.41, ["Neon|Ride"] = 110, ["Neon|Fly|Ride"] = 121.42, ["Mega"] = 136.17, ["Mega|Ride"] = 297.3, ["Mega|Fly|Ride"] = 381.57}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.2, ["Neon"] = 3.55, ["Neon|Fly"] = 38.5, ["Neon|Ride"] = 34.38, ["Neon|Fly|Ride"] = 121.42, ["Mega"] = 18.67}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 121, ["Ride"] = 123.75, ["Neon"] = 606.01, ["Neon|Ride"] = 735.29, ["Neon|Fly|Ride"] = 1043.93, ["Mega"] = 9077.46, ["Mega|Fly|Ride"] = 5836.37}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.2}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.2, ["Ride"] = 68.75, ["Neon"] = 8.23, ["Neon|Ride"] = 43.99, ["Neon|Fly|Ride"] = 83.88, ["Mega"] = 74.23, ["Mega|Ride"] = 127.88, ["Mega|Fly|Ride"] = 302.98}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 102.03, ["Ride"] = 199.38, ["Neon"] = 394.93, ["Neon|Ride"] = 449.35, ["Neon|Fly|Ride"] = 481.25, ["Mega"] = 3161.13, ["Mega|Ride"] = 2612.5}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 5.86, ["Fly"] = 103.13, ["Ride"] = 26.12, ["Neon"] = 76.05, ["Neon|Ride"] = 73.7, ["Neon|Fly|Ride"] = 234.45, ["Mega"] = 115.5, ["Mega|Fly|Ride"] = 224.79}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 273.88, ["Fly"] = 416.55, ["Ride"] = 352.28, ["Fly|Ride"] = 401.74, ["Neon|Ride"] = 1248.5, ["Neon|Fly|Ride"] = 1289.42, ["Mega|Fly|Ride"] = 4189.68}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 4.02, ["Fly"] = 96.14, ["Ride"] = 26.09, ["Fly|Ride"] = 96.71, ["Neon"] = 15.92, ["Neon|Ride"] = 53.33, ["Neon|Fly|Ride"] = 137.94, ["Mega"] = 210.29, ["Mega|Ride"] = 120.09, ["Mega|Fly|Ride"] = 313.5}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.2, ["Fly"] = 20.44, ["Ride"] = 16.76, ["Fly|Ride"] = 39.88, ["Neon"] = 4.05, ["Neon|Fly"] = 30.57, ["Neon|Ride"] = 20.61, ["Neon|Fly|Ride"] = 61.82, ["Mega"] = 38.5, ["Mega|Fly"] = 52.18, ["Mega|Ride"] = 63.25, ["Mega|Fly|Ride"] = 126.78}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 907.88, ["Fly"] = 1211.01, ["Ride"] = 1078.09, ["Fly|Ride"] = 1166.61, ["Neon"] = 4713.87, ["Neon|Fly|Ride"] = 6445.85, ["Mega|Fly|Ride"] = 19668.58}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.66, ["Ride"] = 74.91, ["Neon"] = 18.15, ["Mega"] = 120.16, ["Mega|Ride"] = 201.89, ["Mega|Fly|Ride"] = 316.95}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.57, ["Ride"] = 31.63, ["Fly|Ride"] = 129.34, ["Neon"] = 26.12, ["Neon|Fly"] = 55, ["Neon|Ride"] = 54.98, ["Neon|Fly|Ride"] = 120.88, ["Mega"] = 192.91, ["Mega|Ride"] = 149.33, ["Mega|Fly|Ride"] = 310.64}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 49.61, ["Fly"] = 48.13, ["Ride"] = 48.29, ["Fly|Ride"] = 82.5, ["Neon|Fly"] = 13200, ["Neon|Ride"] = 229.22, ["Neon|Fly|Ride"] = 228.25, ["Mega|Fly|Ride"] = 1015.55}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 13.69, ["Fly"] = 68.75, ["Ride"] = 35.75, ["Fly|Ride"] = 103.13, ["Neon"] = 68.74, ["Neon|Ride"] = 64.55, ["Neon|Fly|Ride"] = 126.5, ["Mega"] = 453.89, ["Mega|Ride"] = 451.61, ["Mega|Fly|Ride"] = 408.5}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 36.18, ["Fly"] = 96.25, ["Ride"] = 49.5, ["Fly|Ride"] = 412.5, ["Neon"] = 95.59, ["Neon|Ride"] = 136.17, ["Neon|Fly|Ride"] = 687.5, ["Mega"] = 907.76, ["Mega|Ride"] = 529.92, ["Mega|Fly|Ride"] = 666.07}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.2, ["Ride"] = 195.77, ["Fly|Ride"] = 159.54, ["Neon"] = 2.2, ["Neon|Ride"] = 95.44, ["Neon|Fly|Ride"] = 76.04, ["Mega"] = 13.5, ["Mega|Ride"] = 89.8, ["Mega|Fly|Ride"] = 152.06}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 45.37, ["Fly"] = 68.12, ["Ride"] = 46.75, ["Fly|Ride"] = 87.51, ["Neon"] = 272.38, ["Neon|Ride"] = 262.63, ["Neon|Fly|Ride"] = 337.42, ["Mega"] = 3630.99, ["Mega|Ride"] = 2269.38, ["Mega|Fly|Ride"] = 904.75}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 4.13, ["Fly"] = 784.54, ["Ride"] = 19.39, ["Fly|Ride"] = 118.4, ["Neon"] = 41.11, ["Neon|Ride"] = 49.94}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.2, ["Fly"] = 50.88, ["Ride"] = 19.23, ["Fly|Ride"] = 41.25, ["Neon"] = 28.71, ["Neon|Fly"] = 151.25, ["Neon|Ride"] = 43.14, ["Mega"] = 564.63}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.2, ["Ride"] = 44.91, ["Neon"] = 15.13, ["Neon|Ride"] = 21.58, ["Neon|Fly|Ride"] = 587.78, ["Mega"] = 196.63, ["Mega|Ride"] = 137.5}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 22, ["Fly"] = 188.42, ["Ride"] = 39.87, ["Fly|Ride"] = 567.43, ["Neon"] = 87.63, ["Neon|Ride"] = 174.62, ["Neon|Fly|Ride"] = 137.5, ["Mega|Ride"] = 658.84, ["Mega|Fly|Ride"] = 554.13}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 19.25, ["Neon"] = 22.7, ["Neon|Ride"] = 90.79, ["Mega"] = 140.72, ["Mega|Ride"] = 152.06}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.2, ["Ride"] = 29.32, ["Neon"] = 2.2, ["Neon|Ride"] = 21.58, ["Mega"] = 15.13, ["Mega|Fly|Ride"] = 136.17}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.2, ["Fly"] = 35.75, ["Ride"] = 41.24, ["Neon"] = 2.2, ["Neon|Ride"] = 28, ["Neon|Fly|Ride"] = 141.73, ["Mega"] = 13.35, ["Mega|Ride"] = 41.25, ["Mega|Fly|Ride"] = 130.63}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.2, ["Fly"] = 1542.48, ["Ride"] = 13.19, ["Fly|Ride"] = 55, ["Neon"] = 5.09, ["Neon|Fly"] = 68.75, ["Neon|Ride"] = 18.58, ["Neon|Fly|Ride"] = 86.26, ["Mega"] = 56.38, ["Mega|Ride"] = 77, ["Mega|Fly|Ride"] = 114.82}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.75, ["Ride"] = 30.25, ["Fly|Ride"] = 5439.06, ["Neon"] = 17.88, ["Mega"] = 267.8}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.2, ["Fly"] = 26.62, ["Ride"] = 15.67, ["Fly|Ride"] = 42.62, ["Neon"] = 11.48, ["Neon|Fly"] = 257.61, ["Neon|Ride"] = 38.58, ["Neon|Fly|Ride"] = 152.06, ["Mega"] = 241.32, ["Mega|Fly|Ride"] = 285.98}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 61.86, ["Fly|Ride"] = 567.43, ["Neon"] = 272.38, ["Neon|Ride"] = 238.3, ["Neon|Fly|Ride"] = 515.63, ["Mega"] = 1513.68, ["Mega|Ride"] = 821.53, ["Mega|Fly|Ride"] = 1210.72}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.2, ["Fly"] = 17.65, ["Ride"] = 16.11, ["Fly|Ride"] = 58.63, ["Neon"] = 2.2, ["Neon|Fly"] = 21.67, ["Neon|Ride"] = 17.31, ["Neon|Fly|Ride"] = 50.88, ["Mega"] = 28.88, ["Mega|Ride"] = 41.25, ["Mega|Fly|Ride"] = 102.99}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 6.86, ["Fly"] = 60.6, ["Ride"] = 22.7, ["Fly|Ride"] = 70.92, ["Neon"] = 27.5, ["Neon|Fly"] = 96.25, ["Neon|Ride"] = 38.78, ["Neon|Fly|Ride"] = 123.75, ["Mega"] = 247.5, ["Mega|Ride"] = 206.14, ["Mega|Fly|Ride"] = 252.99}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 12.24, ["Fly"] = 28.87, ["Ride"] = 27.26, ["Fly|Ride"] = 71.5, ["Neon"] = 74.75, ["Neon|Fly"] = 160.88, ["Neon|Ride"] = 54.95, ["Neon|Fly|Ride"] = 129.35, ["Mega"] = 343.75, ["Mega|Ride"] = 314.88, ["Mega|Fly|Ride"] = 350.62}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.75, ["Fly"] = 147.12, ["Ride"] = 41.25, ["Fly|Ride"] = 68.75, ["Neon"] = 10.98, ["Neon|Fly"] = 81, ["Neon|Ride"] = 56.74, ["Neon|Fly|Ride"] = 241.7, ["Mega"] = 185.63, ["Mega|Ride"] = 189.63, ["Mega|Fly|Ride"] = 448.21}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.2, ["Fly"] = 22, ["Ride"] = 15.13, ["Fly|Ride"] = 34.38, ["Neon"] = 4.01, ["Neon|Fly"] = 63.8, ["Neon|Ride"] = 19.06, ["Neon|Fly|Ride"] = 53.43, ["Mega"] = 34.38, ["Mega|Fly"] = 96.25, ["Mega|Ride"] = 56.15, ["Mega|Fly|Ride"] = 117.63}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.2, ["Ride"] = 28.12, ["Neon"] = 12.36, ["Neon|Ride"] = 82.5, ["Neon|Fly|Ride"] = 226.95, ["Mega"] = 134.15, ["Mega|Fly"] = 770, ["Mega|Ride"] = 138.88, ["Mega|Fly|Ride"] = 286}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1223.75, ["Ride"] = 1230.78, ["Fly|Ride"] = 1511.13, ["Neon"] = 3784.62, ["Neon|Fly|Ride"] = 2887.5, ["Mega|Fly|Ride"] = 9473.75}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 79.68, ["Ride"] = 113.65, ["Neon"] = 268.13, ["Neon|Ride"] = 330.06, ["Neon|Fly|Ride"] = 439.15, ["Mega"] = 3297.25, ["Mega|Ride"] = 1205.04, ["Mega|Fly|Ride"] = 1392.14}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.2, ["Fly"] = 66.52, ["Ride"] = 137.5, ["Fly|Ride"] = 161.98, ["Neon"] = 4.13, ["Neon|Fly"] = 99.88, ["Neon|Ride"] = 89.38, ["Neon|Fly|Ride"] = 330, ["Mega"] = 61.88, ["Mega|Fly"] = 206.25, ["Mega|Fly|Ride"] = 453.89}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 41.12, ["Ride"] = 72.53, ["Fly|Ride"] = 171.38, ["Neon"] = 159.5, ["Neon|Ride"] = 167.75, ["Neon|Fly|Ride"] = 295.04, ["Mega"] = 2129.3, ["Mega|Ride"] = 825, ["Mega|Fly|Ride"] = 1002.07}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.17, ["Ride"] = 45.41, ["Neon"] = 19.23, ["Neon|Ride"] = 64.24, ["Neon|Fly|Ride"] = 152.06, ["Mega"] = 121.28, ["Mega|Ride"] = 242.84, ["Mega|Fly|Ride"] = 242.84}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 378.13, ["Fly"] = 967.08, ["Ride"] = 340.95, ["Fly|Ride"] = 404.24, ["Neon|Ride"] = 1357.09, ["Neon|Fly|Ride"] = 1306.25, ["Mega|Fly|Ride"] = 4974.46}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.2, ["Ride"] = 55, ["Fly|Ride"] = 193.41, ["Neon"] = 11, ["Neon|Ride"] = 99.87, ["Neon|Fly|Ride"] = 152.06, ["Mega"] = 106.67, ["Mega|Fly"] = 302.98, ["Mega|Ride"] = 137.5, ["Mega|Fly|Ride"] = 453.89}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.2, ["Ride"] = 33, ["Neon"] = 17.86}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 15.13, ["Ride"] = 26.12, ["Neon"] = 79.68, ["Neon|Ride"] = 144.12, ["Neon|Fly|Ride"] = 275, ["Mega"] = 323.88, ["Mega|Ride"] = 386.72, ["Mega|Fly|Ride"] = 385.81}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.2, ["Ride"] = 44.11, ["Fly|Ride"] = 106.68, ["Neon"] = 16.49, ["Mega"] = 183.84}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.2, ["Fly"] = 17.03, ["Ride"] = 13.3, ["Fly|Ride"] = 44.27, ["Neon"] = 2.2, ["Neon|Fly"] = 15.13, ["Neon|Ride"] = 15.13, ["Neon|Fly|Ride"] = 45.4, ["Mega"] = 34.38, ["Mega|Ride"] = 37.12, ["Mega|Fly|Ride"] = 116.88}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5879.58, ["Ride"] = 5706.25, ["Fly|Ride"] = 5465.63, ["Neon"] = 34044.5, ["Neon|Fly|Ride"] = 23202.15, ["Mega|Fly|Ride"] = 90623.58}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 10.98, ["Ride"] = 48.36, ["Neon"] = 97.62, ["Neon|Ride"] = 55, ["Mega"] = 302.98, ["Mega|Ride"] = 314.97, ["Mega|Fly|Ride"] = 307.37}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.2, ["Fly"] = 24.96, ["Ride"] = 19.97, ["Fly|Ride"] = 53.62, ["Neon"] = 10.99, ["Neon|Ride"] = 29.34, ["Neon|Fly|Ride"] = 72.52, ["Mega"] = 152.06, ["Mega|Ride"] = 238.3, ["Mega|Fly|Ride"] = 246.59}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 584.38, ["Fly"] = 880, ["Ride"] = 591.25, ["Fly|Ride"] = 618.75, ["Neon"] = 2740.09, ["Neon|Ride"] = 1650, ["Neon|Fly|Ride"] = 1760, ["Mega"] = 5500, ["Mega|Fly|Ride"] = 11346.82}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 2.75, ["Neon"] = 17.88, ["Neon|Ride"] = 152.63, ["Neon|Fly|Ride"] = 137.5, ["Mega"] = 108.75, ["Mega|Ride"] = 179.63, ["Mega|Fly|Ride"] = 522.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 4.12, ["Ride"] = 90.8, ["Fly|Ride"] = 106.68, ["Neon|Ride"] = 302.98, ["Neon|Fly|Ride"] = 15129.86, ["Mega"] = 275, ["Mega|Ride"] = 378.12}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.2, ["Ride"] = 21.32, ["Fly|Ride"] = 65.33, ["Neon"] = 4.12, ["Neon|Ride"] = 26.13, ["Neon|Fly|Ride"] = 244.75, ["Mega"] = 41.24, ["Mega|Ride"] = 89.45, ["Mega|Fly|Ride"] = 158.84}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 721.88, ["Ride"] = 796.13, ["Fly|Ride"] = 825, ["Neon|Ride"] = 3383.66, ["Neon|Fly|Ride"] = 2309.99, ["Mega|Fly|Ride"] = 9168.5}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 6.86, ["Fly"] = 76.06, ["Ride"] = 74.25, ["Fly|Ride"] = 55, ["Neon"] = 17.84, ["Neon|Ride"] = 89.67, ["Neon|Fly|Ride"] = 165, ["Mega"] = 123.75, ["Mega|Ride"] = 165.66, ["Mega|Fly|Ride"] = 297.3}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 3.44, ["Fly"] = 76.06, ["Ride"] = 36.33, ["Neon"] = 16.5, ["Neon|Ride"] = 46.75, ["Neon|Fly|Ride"] = 133.38, ["Mega"] = 158.13, ["Mega|Ride"] = 182.88, ["Mega|Fly|Ride"] = 261.25}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.2, ["Ride"] = 15.13, ["Fly|Ride"] = 51.65, ["Neon"] = 13.58, ["Neon|Ride"] = 27.5, ["Neon|Fly|Ride"] = 84.46, ["Mega"] = 127.88, ["Mega|Ride"] = 156.6, ["Mega|Fly|Ride"] = 239.25}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 38.6, ["Ride"] = 64.63, ["Fly|Ride"] = 453.94, ["Neon"] = 322.73, ["Neon|Fly"] = 379.04, ["Neon|Ride"] = 121.42, ["Mega|Fly|Ride"] = 726.21}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.2, ["Fly"] = 27.5, ["Fly|Ride"] = 134.69, ["Neon"] = 3.85, ["Neon|Fly"] = 96.25, ["Neon|Ride"] = 152.06, ["Neon|Fly|Ride"] = 339.28, ["Mega"] = 34.38, ["Mega|Ride"] = 92.12, ["Mega|Fly|Ride"] = 550}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 561.74, ["Ride"] = 583.39, ["Fly|Ride"] = 680.9, ["Neon"] = 3107.5, ["Neon|Ride"] = 2875.29, ["Neon|Fly|Ride"] = 2475, ["Mega|Fly|Ride"] = 7700}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.2, ["Ride"] = 48.04, ["Neon"] = 9.62, ["Neon|Ride"] = 61.29, ["Neon|Fly|Ride"] = 274.99, ["Mega"] = 67.38, ["Mega|Ride"] = 177.38, ["Mega|Fly|Ride"] = 449.35}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.2, ["Ride"] = 18.15, ["Neon"] = 2.72, ["Neon|Ride"] = 148.5, ["Neon|Fly|Ride"] = 165, ["Mega"] = 34.38, ["Mega|Ride"] = 68.75, ["Mega|Fly|Ride"] = 192.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.2, ["Ride"] = 30.73, ["Neon"] = 3.55, ["Neon|Ride"] = 48.13, ["Mega"] = 38.5, ["Mega|Fly"] = 111.21, ["Mega|Ride"] = 68.09, ["Mega|Fly|Ride"] = 136.17}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 3.11, ["Ride"] = 71.5, ["Fly|Ride"] = 113.49, ["Neon"] = 13.75, ["Neon|Ride"] = 45.4}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 37.13, ["Fly"] = 258.7, ["Ride"] = 48.13, ["Fly|Ride"] = 124.35, ["Neon"] = 96.25, ["Neon|Fly"] = 453.94, ["Neon|Ride"] = 122.65, ["Neon|Fly|Ride"] = 323.83, ["Mega"] = 370.42, ["Mega|Ride"] = 411.13, ["Mega|Fly|Ride"] = 501.88}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 14.77, ["Ride"] = 75.63, ["Fly|Ride"] = 217.35, ["Neon"] = 81.13, ["Neon|Ride"] = 136.13, ["Neon|Fly|Ride"] = 220, ["Mega"] = 438.63, ["Mega|Ride"] = 555.65, ["Mega|Fly|Ride"] = 802.23}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.2, ["Fly"] = 30.66, ["Ride"] = 16.49, ["Fly|Ride"] = 34.35, ["Neon"] = 18.18, ["Neon|Fly"] = 158.35, ["Neon|Ride"] = 26.6, ["Neon|Fly|Ride"] = 68.09, ["Mega"] = 459.95, ["Mega|Ride"] = 210.18, ["Mega|Fly|Ride"] = 514.25}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 15.13, ["Fly"] = 3055.25, ["Ride"] = 31.35, ["Neon"] = 214.5, ["Neon|Ride"] = 30.65, ["Mega"] = 302.98, ["Mega|Ride"] = 755.7, ["Mega|Fly|Ride"] = 532.94}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.2, ["Fly"] = 275, ["Ride"] = 21.65, ["Fly|Ride"] = 274.72, ["Neon"] = 11, ["Neon|Ride"] = 22.84, ["Neon|Fly|Ride"] = 113.48, ["Mega"] = 52.25, ["Mega|Ride"] = 116.64, ["Mega|Fly|Ride"] = 299.58}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 30.25, ["Fly"] = 152.1, ["Ride"] = 42.63, ["Fly|Ride"] = 64.84, ["Neon"] = 106.68, ["Neon|Ride"] = 137.5, ["Neon|Fly|Ride"] = 302.98, ["Mega"] = 1100, ["Mega|Ride"] = 544.67, ["Mega|Fly|Ride"] = 543.13}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 68.75, ["Fly|Ride"] = 197.48, ["Neon"] = 140.63, ["Mega"] = 581.44, ["Mega|Ride"] = 692.17, ["Mega|Fly|Ride"] = 687.5}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 52.99, ["Fly"] = 104.5, ["Ride"] = 102.18, ["Fly|Ride"] = 288.27, ["Neon"] = 324.75, ["Neon|Fly"] = 456.21, ["Neon|Ride"] = 346.01, ["Neon|Fly|Ride"] = 384.99, ["Mega|Ride"] = 1601.05, ["Mega|Fly|Ride"] = 1405.67}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 64.63, ["Ride"] = 188.39, ["Fly|Ride"] = 303.01, ["Neon"] = 267.45, ["Neon|Ride"] = 453.89, ["Neon|Fly|Ride"] = 350.27, ["Mega"] = 806.94, ["Mega|Ride"] = 1097.6, ["Mega|Fly|Ride"] = 992.85}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 17.68, ["Ride"] = 98.12, ["Neon"] = 106.68, ["Neon|Ride"] = 137.5, ["Mega"] = 1100, ["Mega|Ride"] = 429.03, ["Mega|Fly|Ride"] = 723.25}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 5.49, ["Fly"] = 45.41, ["Ride"] = 26.93, ["Fly|Ride"] = 90.8, ["Neon"] = 60.37, ["Neon|Fly"] = 440, ["Neon|Ride"] = 103.13, ["Neon|Fly|Ride"] = 152.06, ["Mega"] = 517.43, ["Mega|Ride"] = 314.88, ["Mega|Fly|Ride"] = 628.62}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.2, ["Fly"] = 15.67, ["Ride"] = 15.37, ["Fly|Ride"] = 48.13, ["Neon"] = 3.9, ["Neon|Ride"] = 34.38, ["Neon|Fly|Ride"] = 56.37, ["Mega"] = 50.58, ["Mega|Ride"] = 83.88, ["Mega|Fly|Ride"] = 158.13}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1641.75}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 27.47, ["Ride"] = 80.59, ["Fly|Ride"] = 220, ["Neon"] = 125.13, ["Neon|Ride"] = 112.3, ["Neon|Fly|Ride"] = 337.17, ["Mega"] = 412.5, ["Mega|Ride"] = 443.67, ["Mega|Fly|Ride"] = 587.78}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.2, ["Fly"] = 22.72, ["Ride"] = 59.13, ["Neon"] = 2.75, ["Neon|Ride"] = 110, ["Neon|Fly|Ride"] = 102.77, ["Mega"] = 28.58, ["Mega|Ride"] = 72.51}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 27.32, ["Ride"] = 73.88, ["Fly|Ride"] = 137.5, ["Neon"] = 145.05, ["Neon|Ride"] = 233.75, ["Neon|Fly|Ride"] = 570.63, ["Mega"] = 574.53, ["Mega|Ride"] = 666.07, ["Mega|Fly|Ride"] = 575.29}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.2, ["Neon"] = 2.75, ["Mega"] = 16.48, ["Mega|Ride"] = 105.22}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.2, ["Neon"] = 4.11, ["Mega"] = 32.93, ["Mega|Ride"] = 136.17, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 129.25, ["Ride"] = 167.57, ["Fly|Ride"] = 301.88, ["Neon"] = 495, ["Neon|Ride"] = 330, ["Neon|Fly|Ride"] = 677.87, ["Mega"] = 2269.38, ["Mega|Ride"] = 6646.46, ["Mega|Fly|Ride"] = 1925}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.2, ["Fly"] = 18.18, ["Ride"] = 20.44, ["Fly|Ride"] = 161.03, ["Neon"] = 8.25, ["Neon|Ride"] = 26, ["Mega"] = 70.37, ["Mega|Ride"] = 151.24, ["Mega|Fly|Ride"] = 225.81}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.2, ["Ride"] = 17.86, ["Fly|Ride"] = 90.74, ["Neon"] = 4.07, ["Neon|Ride"] = 29.52, ["Neon|Fly|Ride"] = 112.24, ["Mega"] = 37.13, ["Mega|Fly"] = 81.71, ["Mega|Ride"] = 107.53, ["Mega|Fly|Ride"] = 171.88}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.2, ["Neon"] = 2.2, ["Neon|Fly"] = 275, ["Neon|Ride"] = 22.71, ["Neon|Fly|Ride"] = 137.5, ["Mega"] = 31.63, ["Mega|Ride"] = 65.21, ["Mega|Fly|Ride"] = 285.6}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.2, ["Fly"] = 151.25, ["Ride"] = 34.38, ["Neon"] = 3.99, ["Neon|Ride"] = 76.04, ["Mega"] = 39.73, ["Mega|Ride"] = 338.2, ["Mega|Fly|Ride"] = 756.85}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 26.11, ["Ride"] = 111.38, ["Fly|Ride"] = 322.73, ["Neon"] = 295.06, ["Neon|Ride"] = 333.91, ["Neon|Fly|Ride"] = 728.75, ["Mega"] = 756.85, ["Mega|Ride"] = 1083.64, ["Mega|Fly|Ride"] = 897.55}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 4.1, ["Ride"] = 27.26, ["Neon"] = 17.03, ["Neon|Ride"] = 113.48, ["Neon|Fly|Ride"] = 473, ["Mega"] = 121.2, ["Mega|Ride"] = 161.95}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.2}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.2}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.2}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 343.75, ["Ride"] = 508.75, ["Fly|Ride"] = 645.45, ["Neon"] = 3177.5, ["Neon|Ride"] = 1810.96, ["Neon|Fly|Ride"] = 1513.68, ["Mega|Fly|Ride"] = 3712.5}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.2}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 71.5}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 46.72}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 21.3}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 29.52}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 41.24}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 71.5}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 12.82}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 9.6}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 224.13}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 22}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.2}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 68.75}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.83}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 8.17}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 962.5}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.2}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 4.4}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 10.66}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 9.3}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 4.54}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 13.45}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 804.38}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.2}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.2}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.2}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 682.74}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 13.75}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1650}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.2}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 359.21}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 17.03}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.2}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 14.8}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.2}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.2}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.75}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 41.01}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 322.87}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 16.5}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 12.09}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 32.97}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 8.97}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 13.51}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.2}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.75}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 16.5}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 30.25}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.86}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.2}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.2}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1583.08}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.2}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.2}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 81.13}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.2}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 232.38}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 4.11}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.75}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 9.61}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 9.42}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 43.91}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 164.99}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 9.63}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 9.68}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 453.94}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.2}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 12090.41}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 15.13}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 11.37}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.2}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 30.66}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 9.61}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.75}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 327.25}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 33}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 11}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.2}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.2}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 20.21}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.2}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 9.51}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 343.75}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 11}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 15.11}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.2}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 92.13}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 206.06}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 4.12}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.57}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 24.12}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 160.88}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 67.36}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 104.43}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.2}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.2}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 1112.43}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 44}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 85.22}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 32.61}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 34.38}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 24.69}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 26.13}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 115.5}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 237.87}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 30.22}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 34.38}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 37.13}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 30.25}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 67.38}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.2}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5445}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 9.62}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 8.13}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.2}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.2}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 12.1}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 20.61}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 46.75}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.2}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 12.38}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.2}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.2}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 13.75}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 16.47}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 738.68}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.2}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.2}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1183.91}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.2}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 12.38}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 440}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 19.9}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.2}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.2}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.2}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.2}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 14.58}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 89.38}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 48.9}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 96.05}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 15.12}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.75}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.2}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 15.12}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.2}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.2}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.2}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.2}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.3}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 53.63}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.2}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.2}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.2}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.58}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 4.05}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 36.27}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.2}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 251.95}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.2}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 55}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.2}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.2}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.2}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.2}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.2}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.2}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.2}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 414.81}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 49.45}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 8.23}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 17.03}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 13.75}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 12.08}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 8.25}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.2}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 4.12}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 26.13}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 23.38}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 23.38}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.2}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 6.74}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.2}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 8.24}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.2}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.2}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 10.98}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 13.75}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.2}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.2}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.2}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 2.75}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.2}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.2}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.2}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.2}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 4.51}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.2}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.2}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 5.5}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.2}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6943.75}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 20.63}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 16.5}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 9.66}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 26.13}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.2}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 15.95}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 152.08}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 5.42}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.75}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.2}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.16}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.2}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 753.54}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.2}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.2}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 20.61}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.52}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 4.04}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.2}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.2}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 2.75}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4129.01}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 54.92}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.2}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.2}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 42.62}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.75}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.2}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.2}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 4.05}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 82.48}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.2}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.49}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.2}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.2}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.2}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 2.73}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.2}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.2}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.46}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.2}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 24.99}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 14.45}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.2}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.2}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.2}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.2}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.41}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.75}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.2}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.2}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.2}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 5.5}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 5.37}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.2}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.2}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.2}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.2}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.2}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 4.07}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.2}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.2}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.2}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.2}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 12.38}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.2}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 16.7}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.2}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.2}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.2}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 6.88}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 291.77}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.2}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 19.21}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.71}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 12.37}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.2}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1237.48}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.2}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.2}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 28.87}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.2}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 8.14}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.2}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 2.2}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.2}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 16.33}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.2}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 13.29}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.2}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 8.78}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.2}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 12.93}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.37}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 23.37}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 19.25}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.2}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.2}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.2}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 4.13}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.2}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.37}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 2.62}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 20.63}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 5.1}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.72}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.2}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 17.88}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 6.15}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 5.36}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 4.05}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.2}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.2}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.2}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.2}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 9.09}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 72.85}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.2}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.2}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.2}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 6.21}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.2}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.2}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 4.27}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 64.63}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 17.88}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.2}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.2}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.72}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 20.2}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.2}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.2}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.2}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.2}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.2}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.2}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.2}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.2}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.2}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 4.13}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 109.54}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.75}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.2}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.2}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 111.48}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 9.11}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.2}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1769.63}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.2}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 322.87}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.2}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 6.88}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.2}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.2}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.2}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.2}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.2}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 28.87}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 74.85}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 14.46}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.2}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.2}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 4.1}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.2}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.2}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 64.71}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 23.38}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 4.05}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.2}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.2}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.2}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 10.62}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.2}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.2}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.2}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 4.07}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.2}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 8.56}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 8.95}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 63.52}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 9.09}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 90.8}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 3.85}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 76.05}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.2}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 45.41}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.53}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 27.49}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 126.49}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 5.49}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.75}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.2}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 74.25}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 4.13}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.2}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.2}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 11.37}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.2}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.2}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.2}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 82.42}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.2}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.2}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 89.37}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.2}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 27.49}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 9.63}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 115.5}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.2}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.2}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.75}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 28.88}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 71.44}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 5.43}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 65.99}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 5.5}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 9.63}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 13.75}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.2}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 8.55}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.75}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 2.75}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.2}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 16.48}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.2}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 162.05}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 44}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 4.13}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 4.13}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 43.14}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 8.22}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 6.74}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 61.26}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.75}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 55}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 55}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1899.02}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 8.23}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 6.87}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 44}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 362.83}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 29.84}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 9.63}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 24.75}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 9.63}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.75}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 232.76}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 96.24}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 6.88}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.2}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 64.62}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 317.76}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.46}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.2}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 61.88}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1057.67}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 192.43}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 9.06}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1588.36}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 476.63}},
    ["rbxassetid://8604215904"] = {name = "RGB Reward Box", prices = {["default"] = 2.2}},
}
-- =====END_PRICES=====

-- ===== ФУНКЦИИ =====
local colors = {
    ok = Color3.fromRGB(0, 255, 136),
    unknown = Color3.fromRGB(255, 120, 120),
    bg_ok = Color3.fromRGB(10, 30, 20),
    bg_unknown = Color3.fromRGB(40, 10, 10),
}

-- ===== ПОИСК ЦЕНЫ (каскад) =====
local function find_price(info, variant_key)
    if not info or not info.prices then return nil end
    local prices = info.prices

    local cascade = {
        variant_key,
        variant_key:gsub("|Ride", ""),
        variant_key:gsub("|Fly", ""),
        variant_key:gsub("|Fly", ""):gsub("|Ride", ""),
        "Mega|Fly|Ride", "Mega",
        "Neon|Fly|Ride", "Neon",
        "Fly|Ride", "Fly", "Ride",
        "default",
    }

    for _, key in ipairs(cascade) do
        if key and key ~= "" and prices[key] then
            return prices[key]
        end
    end
    return nil
end

-- ===== ВАРИАНТ СЛОТА =====
local function get_variant_key(slot)
    local parts = {}
    local mega = slot:FindFirstChild("mega_neon", true)
    local neon = slot:FindFirstChild("neon", true)

    if mega and mega.Visible then table.insert(parts, "Mega")
    elseif neon and neon.Visible then table.insert(parts, "Neon") end

    local fly = slot:FindFirstChild("flyable", true)
    if fly and fly.Visible then table.insert(parts, "Fly") end

    local ride = slot:FindFirstChild("rideable", true)
    if ride and ride.Visible then table.insert(parts, "Ride") end

    if #parts == 0 then return "default" end
    return table.concat(parts, "|")
end

-- ===== STACK COUNT =====
local function get_stack_count(slot)
    local stack = slot:FindFirstChild("StackCount", true)
    if stack and stack:IsA("TextLabel") and stack.Text ~= "" then
        local num = stack.Text:match("x(%d+)")
        if num then return tonumber(num) end
    end
    return 1
end

-- ===== ПЛАШКА =====
local function make_label(parent, text, is_unknown)
    local existing = parent:FindFirstChild("PriceOverlay")
    if existing then existing:Destroy() end

    local label = Instance.new("TextLabel")
    label.Name = "PriceOverlay"
    label.AnchorPoint = Vector2.new(0, 1)
    label.Size = UDim2.new(0, 400, 0, 20)
    label.Position = UDim2.new(0, 2, 1, -2)
    label.BackgroundTransparency = 1
    label.TextColor3 = is_unknown and colors.unknown or colors.ok
    label.TextStrokeTransparency = 0.25
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.TextScaled = false
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.GothamBold
    label.ZIndex = 50
    label.Text = text
    label.Parent = parent

    local textW = label.TextBounds.X
    label.Size = UDim2.new(0, textW, 0, 20)
end

-- ===== ФОРМАТ =====
local function format_price(p)
    if not p then return "?" end
    if p >= 1000000 then return string.format("%.2fM", p / 1000000)
    elseif p >= 1000 then return string.format("%.1fK", p / 1000)
    elseif p >= 100 then return tostring(math.floor(p))
    else return string.format("%.2f", p) end
end

-- ===== СКАНИРОВАНИЕ =====
local function scan_container(container, results)
    if not container then return end

    for _, obj in pairs(container:GetDescendants()) do
        if obj:IsA("ImageLabel") and obj.Name == "ItemImageTemplate" and obj.Visible then
            local slot = obj.Parent
            if slot then
                local asset_id = obj.Image
                local info = PRICES_DATA[asset_id]

                if info then
                    local variant = get_variant_key(slot)
                    local price = find_price(info, variant)

                    if price then
                        local stack = get_stack_count(slot)
                        local total = price * stack
                        local text = (stack > 1) and ("x" .. stack .. " = " .. format_price(total) .. "₽") or (format_price(price) .. "₽")
                        make_label(slot, text, false)

                        if results then
                            results.total = (results.total or 0) + total
                            results.count = (results.count or 0) + 1
                        end
                    else
                        make_label(slot, "?", true)
                        if results then
                            results.unknown = (results.unknown or 0) + 1
                        end
                    end
                else
                    make_label(slot, "?", true)
                    if results then
                        results.unknown = (results.unknown or 0) + 1
                    end
                end
            end
        end
    end
end

-- ===== ИНВЕНТАРЬ =====
local function scan_backpack()
    local backpack = PG:FindFirstChild("BackpackApp")
    if not backpack or not backpack.Enabled then return end
    local pets = nil
    for _, obj in pairs(backpack:GetDescendants()) do
        if obj.Name == "pets" then pets = obj; break end
    end
    if pets then scan_container(pets, nil) end
end

-- ===== ПАНЕЛЬ ТРЕЙДА =====
local panel = nil

local function create_panel(body)
    local existing = body:FindFirstChild("VerdictPanel")
    if existing then existing:Destroy() end

    local p = Instance.new("Frame")
    p.Name = "VerdictPanel"
    p.Size = UDim2.new(0, 360, 0, 180)
    p.Position = UDim2.new(0.5, -180, 0, -160)
    p.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
    p.BackgroundTransparency = 0.05
    p.BorderSizePixel = 0
    p.ZIndex = 100
    p.Active = true
    p.Parent = body

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 14)
    corner.Parent = p

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 2
    stroke.Color = Color3.fromRGB(80, 80, 120)
    stroke.Transparency = 0.4
    stroke.Parent = p

    local gradient = Instance.new("UIGradient")
    gradient.Rotation = 90
    gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 28, 40)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 12, 18)),
    }
    gradient.Parent = p

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -60, 0, 18)
    title.Position = UDim2.new(0, 60, 0, 10)
    title.BackgroundTransparency = 1
    title.Text = "АНАЛИЗ ТРЕЙДА"
    title.TextColor3 = Color3.fromRGB(220, 220, 240)
    title.TextSize = 14
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.ZIndex = 102
    title.Parent = p

    local verdict = Instance.new("TextLabel")
    verdict.Name = "Verdict"
    verdict.Size = UDim2.new(1, -24, 0, 38)
    verdict.Position = UDim2.new(0, 12, 0, 35)
    verdict.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    verdict.BackgroundTransparency = 0.3
    verdict.Text = "⚖️  РАВНО"
    verdict.TextColor3 = Color3.fromRGB(255, 220, 100)
    verdict.TextSize = 20
    verdict.Font = Enum.Font.GothamBlack
    verdict.ZIndex = 102
    verdict.Parent = p

    local vc = Instance.new("UICorner")
    vc.CornerRadius = UDim.new(0, 8)
    vc.Parent = verdict

    local my = Instance.new("TextLabel")
    my.Name = "MySum"
    my.Size = UDim2.new(0.5, -18, 0, 20)
    my.Position = UDim2.new(0, 12, 0, 78)
    my.BackgroundTransparency = 1
    my.Text = "💰 Ты: 0 ₽"
    my.TextColor3 = Color3.fromRGB(120, 200, 255)
    my.TextSize = 14
    my.Font = Enum.Font.GothamBold
    my.TextXAlignment = Enum.TextXAlignment.Left
    my.ZIndex = 102
    my.Parent = p

    local partner = Instance.new("TextLabel")
    partner.Name = "PartnerSum"
    partner.Size = UDim2.new(0.5, -18, 0, 20)
    partner.Position = UDim2.new(0.5, 6, 0, 78)
    partner.BackgroundTransparency = 1
    partner.Text = "👤 Партнёр: 0 ₽"
    partner.TextColor3 = Color3.fromRGB(255, 170, 100)
    partner.TextSize = 14
    partner.Font = Enum.Font.GothamBold
    partner.TextXAlignment = Enum.TextXAlignment.Right
    partner.ZIndex = 102
    partner.Parent = p

    local result = Instance.new("TextLabel")
    result.Name = "Result"
    result.Size = UDim2.new(1, -24, 0, 22)
    result.Position = UDim2.new(0, 12, 0, 101)
    result.BackgroundColor3 = Color3.fromRGB(25, 25, 38)
    result.BackgroundTransparency = 0.25
    result.Text = "📊  Общая выгода: 0 ₽"
    result.TextColor3 = Color3.fromRGB(255, 220, 100)
    result.TextSize = 15
    result.Font = Enum.Font.GothamBlack
    result.TextXAlignment = Enum.TextXAlignment.Center
    result.ZIndex = 102
    result.Parent = p

    local rc = Instance.new("UICorner")
    rc.CornerRadius = UDim.new(0, 8)
    rc.Parent = result

    -- ===== КЛИКАБЕЛЬНАЯ ССЫЛКА НА DISCORD =====
    local discord = Instance.new("TextButton")
    discord.Name = "DiscordLink"
    discord.Size = UDim2.new(1, -24, 0, 28)
    discord.Position = UDim2.new(0, 12, 1, -36)
    discord.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
    discord.BackgroundTransparency = 0.1
    discord.BorderSizePixel = 0
    discord.AutoButtonColor = true
    discord.Text = "💬  Вступить в Discord  •  " .. DISCORD_URL
    discord.TextColor3 = Color3.fromRGB(255, 255, 255)
    discord.TextSize = 12
    discord.Font = Enum.Font.GothamBold
    discord.ZIndex = 103
    discord.Parent = p

    local dc = Instance.new("UICorner")
    dc.CornerRadius = UDim.new(0, 8)
    dc.Parent = discord

    local function open_discord()
        local opened = false
        pcall(function()
            game:GetService("GuiService"):OpenBrowserWindow(DISCORD_URL)
            opened = true
        end)

        if not opened then
            local copied = pcall(function()
                if setclipboard then
                    setclipboard(DISCORD_URL)
                    return true
                end
                return false
            end)
            if copied then
                discord.Text = "✅  Ссылка скопирована! Вставь в браузер"
                task.delay(2.5, function()
                    if discord and discord.Parent then
                        discord.Text = "💬  Вступить в Discord  •  " .. DISCORD_URL
                    end
                end)
            end
        end
    end

    discord.MouseButton1Click:Connect(open_discord)

    -- Перетаскивание
    local dragging = false
    local dragStart, startPos
    p.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
           or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = p.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    p.InputChanged:Connect(function(input)
        if (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) and dragging then
            local delta = input.Position - dragStart
            p.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    return p
end

-- ===== ТРЕЙД =====
local function scan_trade()
    local tradeApp = PG:FindFirstChild("TradeApp")
    if not tradeApp or not tradeApp.Enabled then
        if panel then panel.Visible = false end
        return end

    local frame = tradeApp:FindFirstChild("Frame")
    local neg = frame and frame:FindFirstChild("NegotiationFrame")
    local body = neg and neg:FindFirstChild("Body")
    if not body then return end

    if not panel or not panel.Parent then
        panel = create_panel(body)
    end
    if panel then panel.Visible = true end

    local my_results = {total = 0, count = 0, unknown = 0}
    local pt_results = {total = 0, count = 0, unknown = 0}

    scan_container(body:FindFirstChild("MyOffer"), my_results)
    scan_container(body:FindFirstChild("PartnerOffer"), pt_results)

    panel.MySum.Text = "💰 Ты: " .. format_price(my_results.total) .. " ₽ (" .. my_results.count .. ")"
    panel.PartnerSum.Text = "👤 Партнёр: " .. format_price(pt_results.total) .. " ₽ (" .. pt_results.count .. ")"

    local diff = pt_results.total - my_results.total
    if diff > 5 then
        panel.Verdict.Text = "✅  ВЫГОДНО  +" .. format_price(diff) .. " ₽"
        panel.Verdict.TextColor3 = Color3.fromRGB(100, 255, 100)
        panel.Verdict.BackgroundColor3 = Color3.fromRGB(15, 60, 20)
        panel.Result.Text = "📊  Общая выгода: +" .. format_price(diff) .. " ₽"
        panel.Result.TextColor3 = Color3.fromRGB(100, 255, 100)
        panel.Result.BackgroundColor3 = Color3.fromRGB(15, 60, 20)
    elseif diff < -5 then
        panel.Verdict.Text = "❌  НЕВЫГОДНО  " .. format_price(diff) .. " ₽"
        panel.Verdict.TextColor3 = Color3.fromRGB(255, 100, 100)
        panel.Verdict.BackgroundColor3 = Color3.fromRGB(60, 15, 20)
        panel.Result.Text = "📊  Общая выгода: " .. format_price(diff) .. " ₽"
        panel.Result.TextColor3 = Color3.fromRGB(255, 100, 100)
        panel.Result.BackgroundColor3 = Color3.fromRGB(60, 15, 20)
    else
        panel.Verdict.Text = "⚖️  РАВНО  (" .. format_price(diff) .. " ₽)"
        panel.Verdict.TextColor3 = Color3.fromRGB(255, 220, 100)
        panel.Verdict.BackgroundColor3 = Color3.fromRGB(50, 45, 15)
        panel.Result.Text = "📊  Общая выгода: " .. format_price(diff) .. " ₽"
        panel.Result.TextColor3 = Color3.fromRGB(255, 220, 100)
        panel.Result.BackgroundColor3 = Color3.fromRGB(50, 45, 15)
    end
end

-- ===== ЦИКЛ =====
print("[*] Overlay запущен. Проверка каждые 2 сек.")
task.spawn(function()
    while true do
        task.wait(1)
        pcall(scan_backpack)
        pcall(scan_trade)
    end
end)