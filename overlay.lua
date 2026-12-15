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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 485.63, ["Fly"] = 851.33, ["Ride"] = 709.8, ["Fly|Ride"] = 682.5, ["Neon"] = 9187.5, ["Neon|Ride"] = 2128.31, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Fly|Ride"] = 9081.48}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 346.5, ["Fly"] = 544.79, ["Ride"] = 400.32, ["Fly|Ride"] = 425.67, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 1870.01}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 5385.75, ["Ride"] = 4966.41, ["Fly|Ride"] = 4462.5, ["Neon|Fly|Ride"] = 21112.76, ["Mega|Fly|Ride"] = 67396.92}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 118.11, ["Ride"] = 170.63, ["Fly|Ride"] = 262.5, ["Neon"] = 568.28, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 3230.89, ["Mega|Fly|Ride"] = 3405.29}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 433.13, ["Fly"] = 667.24, ["Ride"] = 498.75, ["Fly|Ride"] = 505.32, ["Neon|Ride"] = 1845.25, ["Neon|Fly|Ride"] = 1404.38, ["Mega|Fly|Ride"] = 6490.32}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 5.92, ["Ride"] = 25.25, ["Fly|Ride"] = 82.69, ["Neon"] = 39.38, ["Neon|Ride"] = 90.81, ["Neon|Fly|Ride"] = 284.15, ["Mega"] = 208.69, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.63, ["Fly"] = 28.76, ["Ride"] = 19.31, ["Fly|Ride"] = 62.98, ["Neon"] = 28.88, ["Neon|Fly"] = 108.48, ["Neon|Ride"] = 36.2, ["Neon|Fly|Ride"] = 109.62, ["Mega"] = 111.55, ["Mega|Fly"] = 346.18, ["Mega|Ride"] = 170.28, ["Mega|Fly|Ride"] = 254.23}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 114.39, ["Fly"] = 105, ["Ride"] = 140.59, ["Fly|Ride"] = 142.62, ["Neon"] = 544.69, ["Neon|Fly"] = 851.33, ["Neon|Ride"] = 359.63, ["Neon|Fly|Ride"] = 616.88, ["Mega"] = 1915.49, ["Mega|Ride"] = 1915.49, ["Mega|Fly|Ride"] = 1539.29}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 24.94, ["Fly"] = 106.42, ["Ride"] = 39.38, ["Fly|Ride"] = 85.15, ["Neon"] = 170.63, ["Neon|Ride"] = 168.93, ["Neon|Fly|Ride"] = 230.78, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 16.46, ["Fly"] = 57.38, ["Ride"] = 30.19, ["Fly|Ride"] = 50.07, ["Neon"] = 121.33, ["Neon|Ride"] = 125.58, ["Neon|Fly|Ride"] = 196.88, ["Mega|Ride"] = 688.52, ["Mega|Fly|Ride"] = 692.34}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 27.57, ["Fly"] = 138.5, ["Ride"] = 48.48, ["Fly|Ride"] = 93.19, ["Neon"] = 208.69, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 283.08, ["Mega"] = 861.97, ["Mega|Ride"] = 898.16, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 52.5}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 376.69, ["Fly"] = 496.97, ["Ride"] = 425.67, ["Fly|Ride"] = 406.88, ["Neon|Fly|Ride"] = 1325.63, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 104.97, ["Fly"] = 134.1, ["Ride"] = 105, ["Fly|Ride"] = 142.62, ["Neon"] = 1419.59, ["Neon|Fly|Ride"] = 408.19, ["Mega|Fly|Ride"] = 1901.65}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Fly|Ride"] = 92.32, ["Neon"] = 15.75, ["Neon|Ride"] = 74.5, ["Mega"] = 91.7, ["Mega|Ride"] = 127.72, ["Mega|Fly|Ride"] = 254.35}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 105, ["Fly"] = 131.14, ["Ride"] = 105, ["Fly|Ride"] = 142.57, ["Neon"] = 553.38, ["Neon|Ride"] = 523.88, ["Neon|Fly|Ride"] = 378, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.61, ["Fly"] = 21, ["Ride"] = 18.38, ["Fly|Ride"] = 39.38, ["Neon"] = 25.56, ["Neon|Fly"] = 106.42, ["Neon|Ride"] = 31.18, ["Neon|Fly|Ride"] = 123.47, ["Mega"] = 105, ["Mega|Ride"] = 284.15, ["Mega|Fly|Ride"] = 230.78}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 23.59, ["Fly"] = 65.63, ["Ride"] = 39.9, ["Fly|Ride"] = 120.75, ["Neon"] = 118.13, ["Neon|Ride"] = 136.5, ["Neon|Fly|Ride"] = 228.48, ["Mega"] = 760.59, ["Mega|Ride"] = 552.28, ["Mega|Fly|Ride"] = 669.38}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 39.35}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 57.75, ["Ride"] = 102.38, ["Neon"] = 255.41, ["Mega"] = 1987.84, ["Mega|Fly|Ride"] = 1274.44}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 9.08, ["Fly"] = 393.75, ["Ride"] = 22.31, ["Fly|Ride"] = 140.47, ["Neon"] = 61.69, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 255.41, ["Neon|Fly|Ride"] = 294, ["Mega"] = 1776.99, ["Mega|Ride"] = 424.61, ["Mega|Fly|Ride"] = 606.59}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 31.94, ["Fly"] = 80.07, ["Ride"] = 39.38, ["Fly|Ride"] = 95.23, ["Neon"] = 162.75, ["Neon|Fly"] = 230.78, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 42.58, ["Fly"] = 59.07, ["Ride"] = 65.63, ["Fly|Ride"] = 196.88, ["Neon"] = 210, ["Neon|Ride"] = 284.15, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1924.7, ["Mega|Ride"] = 4256.62, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 27.57, ["Ride"] = 35.44, ["Fly|Ride"] = 120.1, ["Neon"] = 139.41, ["Neon|Ride"] = 127.72, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 709.8, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1077.74}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 42.58, ["Ride"] = 73.48, ["Fly|Ride"] = 170.28, ["Neon"] = 196.88, ["Neon|Fly"] = 1135.47, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 492.19, ["Mega|Ride"] = 1197.74, ["Mega|Fly|Ride"] = 993.92}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.92, ["Fly"] = 19.94, ["Ride"] = 14.44, ["Fly|Ride"] = 42.58, ["Neon"] = 15.98, ["Neon|Fly"] = 57.47, ["Neon|Ride"] = 34.39, ["Neon|Fly|Ride"] = 76.13, ["Mega"] = 94.5, ["Mega|Fly"] = 206.07, ["Mega|Ride"] = 136.32, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 230.82, ["Ride"] = 283.63, ["Fly|Ride"] = 273, ["Neon"] = 1532.39, ["Neon|Ride"] = 2838.1, ["Neon|Fly|Ride"] = 1419.59, ["Mega"] = 10499.98, ["Mega|Ride"] = 6154.82, ["Mega|Fly|Ride"] = 4873.83}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 9.17, ["Ride"] = 29.27, ["Fly|Ride"] = 121.33, ["Neon"] = 170.28, ["Neon|Ride"] = 262.5, ["Mega|Fly|Ride"] = 935.4}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.93, ["Fly"] = 34.28, ["Ride"] = 20.24, ["Fly|Ride"] = 49.88, ["Neon"] = 37.07, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 123.36, ["Mega"] = 300.24, ["Mega|Ride"] = 923.12, ["Mega|Fly|Ride"] = 387.34}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 65.62, ["Fly"] = 91.06, ["Ride"] = 84.99, ["Fly|Ride"] = 105, ["Neon"] = 284.15, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 301.88, ["Mega"] = 1319.56, ["Mega|Ride"] = 7290.94, ["Mega|Fly|Ride"] = 1064.17}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 7.87, ["Ride"] = 24.49, ["Fly|Ride"] = 115.4, ["Neon"] = 74.5, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 221.82, ["Mega"] = 504.41, ["Mega|Ride"] = 461.56}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 157.5, ["Ride"] = 183.75, ["Fly|Ride"] = 217.88, ["Neon"] = 723.64, ["Neon|Ride"] = 705.55, ["Neon|Fly|Ride"] = 638.07, ["Mega"] = 6384.92, ["Mega|Ride"] = 2769.34, ["Mega|Fly|Ride"] = 2332.32}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 21}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.18, ["Fly"] = 19.69, ["Ride"] = 17.07, ["Fly|Ride"] = 58.68, ["Neon"] = 15.64, ["Neon|Fly"] = 5320.76, ["Neon|Ride"] = 35.79, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 148.95, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 284.15}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 275.63, ["Ride"] = 328.13, ["Fly|Ride"] = 321.24, ["Neon"] = 7875, ["Neon|Ride"] = 2263.47, ["Neon|Fly|Ride"] = 1443.75, ["Mega"] = 12344.16, ["Mega|Ride"] = 51924.71, ["Mega|Fly|Ride"] = 6154.82}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.16, ["Ride"] = 19.67, ["Fly|Ride"] = 74.5, ["Neon"] = 40.69, ["Neon|Ride"] = 98.64, ["Neon|Fly|Ride"] = 177.73, ["Mega"] = 709.8, ["Mega|Ride"] = 510.81, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 79.74, ["Ride"] = 91.88, ["Fly|Ride"] = 125.58, ["Neon"] = 461.86, ["Neon|Ride"] = 446.25, ["Neon|Fly|Ride"] = 568.28, ["Mega|Ride"] = 2114.48, ["Mega|Fly|Ride"] = 1960.07}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 38.06}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 15.33, ["Ride"] = 40.69, ["Fly|Ride"] = 262.5, ["Neon"] = 144.24, ["Neon|Fly|Ride"] = 600.03, ["Mega"] = 568.28, ["Mega|Ride"] = 616.19, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 144.38, ["Ride"] = 210.72, ["Fly|Ride"] = 285.21, ["Neon"] = 563.07, ["Neon|Ride"] = 803.44, ["Neon|Fly|Ride"] = 441.65, ["Mega|Ride"] = 1909.69, ["Mega|Fly|Ride"] = 2352}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 99.75, ["Ride"] = 141.75, ["Fly|Ride"] = 231, ["Neon"] = 393.75, ["Neon|Ride"] = 384.12, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1702.65, ["Mega|Ride"] = 1514.51, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 45.77}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 57.47, ["Fly"] = 85.15, ["Ride"] = 43.32, ["Fly|Ride"] = 105, ["Neon|Ride"] = 1135.47, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 4256.62, ["Mega|Fly|Ride"] = 1325.63}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.89, ["Fly"] = 42.61, ["Ride"] = 28.88, ["Fly|Ride"] = 157.5, ["Neon"] = 39.37, ["Neon|Ride"] = 115.4, ["Neon|Fly|Ride"] = 227.74, ["Mega"] = 318.2, ["Mega|Fly"] = 377.33, ["Mega|Fly|Ride"] = 714}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 325.97, ["Fly"] = 301.88, ["Ride"] = 301.18, ["Fly|Ride"] = 321.57, ["Neon|Ride"] = 1377.03, ["Neon|Fly|Ride"] = 1077.57, ["Mega|Fly|Ride"] = 3806.25}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 52.5, ["Fly"] = 63.87, ["Ride"] = 65.4, ["Fly|Ride"] = 95.17, ["Neon"] = 280.88, ["Neon|Fly"] = 431.55, ["Neon|Ride"] = 284.18, ["Neon|Fly|Ride"] = 369.26, ["Mega|Fly|Ride"] = 1307.25}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2887.5, ["Ride"] = 3150, ["Fly|Ride"] = 2887.5, ["Neon"] = 15385.54}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 35.07, ["Fly"] = 227.74, ["Ride"] = 38.07, ["Fly|Ride"] = 77.34, ["Neon|Ride"] = 229.87, ["Neon|Fly|Ride"] = 308.11, ["Mega"] = 1915.49, ["Mega|Ride"] = 1982.12, ["Mega|Fly|Ride"] = 1164.19}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 59.07, ["Ride"] = 90.03, ["Fly|Ride"] = 90.57, ["Neon"] = 393.75, ["Neon|Ride"] = 298.52, ["Neon|Fly|Ride"] = 738.5, ["Mega"] = 6384.92, ["Mega|Ride"] = 1846.23, ["Mega|Fly|Ride"] = 923.12}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 24.94, ["Fly"] = 36.75, ["Ride"] = 26.25, ["Fly|Ride"] = 98.44, ["Neon"] = 153.25, ["Neon|Fly"] = 276.7, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 573.59}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 8.39}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 46.17, ["Ride"] = 72.19, ["Fly|Ride"] = 154.63, ["Neon|Ride"] = 404.39, ["Neon|Fly|Ride"] = 315, ["Mega|Fly|Ride"] = 1400.43}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 28.74}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 221.39, ["Ride"] = 355.69, ["Fly|Ride"] = 341.24, ["Neon|Fly|Ride"] = 1147.17}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 523.69, ["Ride"] = 525, ["Fly|Ride"] = 551.25, ["Neon|Ride"] = 2411.37, ["Neon|Fly|Ride"] = 1542.12, ["Mega"] = 10641.51, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 9.19}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 25.56, ["Fly"] = 45.02, ["Ride"] = 31.5, ["Fly|Ride"] = 57.75, ["Neon"] = 164.07, ["Neon|Fly"] = 308.1, ["Neon|Ride"] = 142.62, ["Neon|Fly|Ride"] = 142.62, ["Mega|Ride"] = 853.13, ["Mega|Fly|Ride"] = 655.6}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 10.5}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6182.74, ["Fly"] = 6384.92, ["Ride"] = 5389.13, ["Fly|Ride"] = 4593.75, ["Neon|Fly|Ride"] = 10353, ["Mega|Fly|Ride"] = 39019.22}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 8.53, ["Fly"] = 34.08, ["Ride"] = 21.3, ["Fly|Ride"] = 62.92, ["Neon"] = 85.15, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 328.13, ["Mega|Ride"] = 496.97, ["Mega|Fly|Ride"] = 419.99}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.82, ["Fly"] = 79.83, ["Ride"] = 37.8, ["Fly|Ride"] = 112.56, ["Neon"] = 63.7, ["Neon|Ride"] = 169.32, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 308.11, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 469.3}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 85.32, ["Fly"] = 131.25, ["Ride"] = 91.87, ["Fly|Ride"] = 187.69, ["Neon|Ride"] = 1135.47, ["Neon|Fly|Ride"] = 582.11}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 7.83, ["Ride"] = 24.49, ["Fly|Ride"] = 142.62, ["Neon"] = 57.47, ["Neon|Ride"] = 63.87, ["Mega"] = 1135.47, ["Mega|Ride"] = 561.95, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1575, ["Fly"] = 1987.84, ["Ride"] = 1706.25, ["Fly|Ride"] = 1869, ["Neon|Fly|Ride"] = 3215.63, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 25954.69, ["Ride"] = 24806.25, ["Fly|Ride"] = 24675, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 69079.48, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 198641.79}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 12.78, ["Fly"] = 393.75, ["Ride"] = 55.13, ["Fly|Ride"] = 226.68, ["Neon"] = 236.25, ["Neon|Ride"] = 178.38, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 461.56, ["Mega|Ride"] = 743.86, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.63, ["Ride"] = 26.8, ["Fly|Ride"] = 98.44, ["Neon"] = 15.74, ["Neon|Ride"] = 48.97, ["Neon|Fly|Ride"] = 123.64, ["Mega"] = 94.5, ["Mega|Fly"] = 231, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 17.04}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 3.71, ["Ride"] = 26.56, ["Fly|Ride"] = 106.42, ["Neon"] = 30.19, ["Neon|Ride"] = 47.59, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 170.28, ["Mega|Ride"] = 286.13, ["Mega|Fly|Ride"] = 385.59}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 787.5, ["Ride"] = 722.57, ["Fly|Ride"] = 875.91, ["Neon|Fly|Ride"] = 2838.1, ["Mega|Fly|Ride"] = 10893.75}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 918.75, ["Ride"] = 1050, ["Fly|Ride"] = 1168.13, ["Neon|Fly|Ride"] = 4824.88, ["Mega|Fly|Ride"] = 12993.75}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 11.59, ["Fly"] = 50.04, ["Ride"] = 28.74, ["Fly|Ride"] = 71.31, ["Neon"] = 78.77, ["Neon|Ride"] = 105.45, ["Neon|Fly|Ride"] = 182.33, ["Mega"] = 646.2, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 480.37}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 21}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 55.12, ["Fly"] = 73.43, ["Ride"] = 69.14, ["Fly|Ride"] = 131.25, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 351.19, ["Mega|Fly|Ride"] = 1351.88}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 52.5, ["Fly"] = 212.84, ["Ride"] = 73.5, ["Fly|Ride"] = 195.57, ["Neon"] = 425.67, ["Neon|Ride"] = 415.41, ["Neon|Fly|Ride"] = 769.65, ["Mega"] = 2144.5, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.86, ["Fly"] = 28.74, ["Ride"] = 20.24, ["Fly|Ride"] = 52.5, ["Neon"] = 42.5, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 252, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 326.11}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 57.75, ["Fly"] = 85.15, ["Ride"] = 65.63, ["Fly|Ride"] = 101.98, ["Neon"] = 1135.47, ["Neon|Ride"] = 255.41, ["Neon|Fly|Ride"] = 287.44, ["Mega|Fly|Ride"] = 1009.32}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.14, ["Ride"] = 32.82, ["Fly|Ride"] = 85.32, ["Neon"] = 26.71, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 511.92, ["Mega"] = 127.53, ["Mega|Fly"] = 709.8, ["Mega|Ride"] = 292.66, ["Mega|Fly|Ride"] = 461.56}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 15.98, ["Fly"] = 65.63, ["Ride"] = 24.49, ["Fly|Ride"] = 78.75, ["Neon"] = 84, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 315, ["Mega|Fly|Ride"] = 476.76}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 18.9, ["Ride"] = 37.28, ["Fly|Ride"] = 212.84, ["Neon"] = 155.38, ["Neon|Ride"] = 341.56, ["Neon|Fly|Ride"] = 157.5, ["Mega|Ride"] = 1489.82}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 15.75, ["Fly"] = 28.67, ["Ride"] = 15.75, ["Fly|Ride"] = 82.95, ["Neon"] = 100.05, ["Neon|Ride"] = 106.42, ["Neon|Fly|Ride"] = 170.28, ["Mega|Ride"] = 453.34, ["Mega|Fly|Ride"] = 681.08}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 4200, ["Ride"] = 4856.25, ["Fly|Ride"] = 5248.67, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 19687.5, ["Mega|Fly|Ride"] = 156075.77}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 211.32, ["Fly"] = 261.79, ["Ride"] = 198.19, ["Fly|Ride"] = 236.25, ["Neon"] = 525, ["Neon|Ride"] = 610.83, ["Neon|Fly|Ride"] = 518.43, ["Mega|Fly|Ride"] = 1682.63}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 20.98, ["Fly"] = 71.31, ["Ride"] = 45.4, ["Fly|Ride"] = 112.76, ["Neon"] = 47.88, ["Neon|Fly"] = 133.86, ["Neon|Ride"] = 71.31, ["Neon|Fly|Ride"] = 154.14, ["Mega"] = 251.98, ["Mega|Fly"] = 455.46, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 26.56, ["Fly|Ride"] = 84.99, ["Neon"] = 21, ["Neon|Ride"] = 184.64, ["Mega"] = 113.88}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 22.32, ["Fly"] = 120.75, ["Ride"] = 55.71, ["Fly|Ride"] = 134.81, ["Neon"] = 78.75, ["Neon|Fly"] = 308.1, ["Neon|Ride"] = 104.99, ["Neon|Fly|Ride"] = 183.74, ["Mega"] = 313.69, ["Mega|Ride"] = 403.26, ["Mega|Fly|Ride"] = 442.25}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 13976.57, ["Fly|Ride"] = 10893.74, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 106415.05}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 54.29, ["Fly"] = 199.02, ["Ride"] = 94.5, ["Fly|Ride"] = 164.95, ["Neon"] = 471.43, ["Neon|Ride"] = 401.99, ["Neon|Fly|Ride"] = 425.67, ["Mega"] = 2545.47, ["Mega|Fly|Ride"] = 1845.25}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 36.05, ["Fly"] = 99.8, ["Ride"] = 40.69, ["Fly|Ride"] = 100.42, ["Neon|Fly"] = 461.55, ["Neon|Fly|Ride"] = 334.03, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.87, ["Ride"] = 21.76, ["Fly|Ride"] = 74.5, ["Neon"] = 72.19, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 140.47, ["Mega"] = 2553.98, ["Mega|Ride"] = 340.55, ["Mega|Fly|Ride"] = 418.73}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 380.63, ["Fly"] = 851.33, ["Ride"] = 411.84, ["Fly|Ride"] = 505.49, ["Neon"] = 1312.5, ["Neon|Ride"] = 1260, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Ride"] = 4724.98, ["Mega|Fly|Ride"] = 4986.19}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 6.4, ["Ride"] = 34.79, ["Fly|Ride"] = 72.72, ["Neon"] = 22.24, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 73.5, ["Mega"] = 98.44, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 284.15}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 94, ["Fly"] = 143.11, ["Ride"] = 123.38, ["Fly|Ride"] = 183.75, ["Neon"] = 411.84, ["Neon|Ride"] = 327.08, ["Neon|Fly|Ride"] = 369.08, ["Mega"] = 2190.08, ["Mega|Ride"] = 1823.15, ["Mega|Fly|Ride"] = 1566.16}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 11.58, ["Fly"] = 11.54, ["Ride"] = 17.88, ["Fly|Ride"] = 39.38, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 78.73, ["Mega"] = 2553.98, ["Mega|Fly|Ride"] = 408.5}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 4.25}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 55.79, ["Fly"] = 157.49, ["Ride"] = 87.28, ["Fly|Ride"] = 525, ["Neon"] = 196.88, ["Neon|Fly"] = 1702.65, ["Neon|Ride"] = 326.71, ["Neon|Fly|Ride"] = 423.49, ["Mega"] = 1964.44, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 1410.68}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 10.5, ["Ride"] = 34.13, ["Fly|Ride"] = 68.64, ["Neon"] = 78.75, ["Neon|Ride"] = 77.33, ["Neon|Fly|Ride"] = 211.78, ["Mega"] = 380.63, ["Mega|Ride"] = 454.97, ["Mega|Fly|Ride"] = 512.79}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 14.43}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 15.74, ["Fly"] = 210, ["Ride"] = 42.58, ["Fly|Ride"] = 123.47, ["Neon"] = 244.77, ["Neon|Ride"] = 161.44, ["Neon|Fly|Ride"] = 200.8, ["Mega"] = 692.77, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 591.94}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.63, ["Ride"] = 22.32, ["Neon"] = 15.75, ["Neon|Ride"] = 142.62, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 98.44, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 15.75, ["Ride"] = 22.32, ["Fly|Ride"] = 76.39, ["Neon"] = 284.18, ["Neon|Ride"] = 138.35, ["Neon|Fly|Ride"] = 308.44, ["Mega"] = 672.56, ["Mega|Ride"] = 616.19, ["Mega|Fly|Ride"] = 539.44}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 262.5, ["Fly"] = 425.67, ["Ride"] = 203.26, ["Fly|Ride"] = 262.5, ["Neon"] = 1556.86, ["Neon|Fly|Ride"] = 2302.13, ["Mega|Fly|Ride"] = 6418.97}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 36.75, ["Ride"] = 34.72, ["Fly|Ride"] = 127.72, ["Neon"] = 253.32, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 1231.21, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 568.28}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 39.11, ["Ride"] = 57.47, ["Fly|Ride"] = 125.2, ["Neon"] = 177.19, ["Neon|Ride"] = 185.18, ["Neon|Fly|Ride"] = 656.25, ["Mega|Ride"] = 1077.74, ["Mega|Fly|Ride"] = 1204.64}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 22.29, ["Ride"] = 42.58, ["Fly|Ride"] = 154.63, ["Neon"] = 85.15, ["Neon|Fly"] = 241.58, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 339.56, ["Mega"] = 273, ["Mega|Ride"] = 411.84, ["Mega|Fly|Ride"] = 504}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 10771.49, ["Ride"] = 9884.44, ["Fly|Ride"] = 7612.5, ["Neon|Fly|Ride"] = 13860, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1544.82, ["Fly"] = 1617.53, ["Ride"] = 1181.25, ["Fly|Ride"] = 1253.32, ["Neon"] = 7692.78, ["Neon|Ride"] = 4966.41, ["Neon|Fly|Ride"] = 3241.88, ["Mega|Fly|Ride"] = 13821.2}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 355.43, ["Ride"] = 354.38, ["Fly|Ride"] = 425.67, ["Neon"] = 1419.38, ["Neon|Ride"] = 1064.17, ["Neon|Fly|Ride"] = 1419.59, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6101.86}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 12.78, ["Fly"] = 21.3, ["Ride"] = 17.07, ["Fly|Ride"] = 46.17, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 154.19, ["Mega|Ride"] = 566.14, ["Mega|Fly|Ride"] = 582.11}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.89, ["Fly"] = 91.88, ["Ride"] = 28.88, ["Neon"] = 14.44, ["Neon|Ride"] = 78.75, ["Mega"] = 105, ["Mega|Ride"] = 148.99, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 26.59, ["Fly"] = 49.88, ["Ride"] = 38.06, ["Fly|Ride"] = 87.94, ["Neon|Ride"] = 158.79, ["Neon|Fly|Ride"] = 153.41, ["Mega|Ride"] = 631.19, ["Mega|Fly|Ride"] = 551.03}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.6, ["Fly"] = 15.96, ["Ride"] = 11.72, ["Fly|Ride"] = 40.31, ["Neon"] = 21, ["Neon|Ride"] = 62.33, ["Neon|Fly|Ride"] = 83.93, ["Mega"] = 157.22, ["Mega|Ride"] = 207.53, ["Mega|Fly|Ride"] = 504}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 249.38, ["Fly"] = 288.75, ["Ride"] = 262.5, ["Fly|Ride"] = 301.88, ["Neon"] = 1085.44, ["Neon|Ride"] = 1000.13, ["Neon|Fly|Ride"] = 899.07, ["Mega|Fly|Ride"] = 4444.13}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 20, ["Fly"] = 36.2, ["Ride"] = 28.74, ["Fly|Ride"] = 92.32, ["Neon"] = 122.33, ["Neon|Ride"] = 112.82, ["Neon|Fly|Ride"] = 219.26, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 521.07}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 10.5, ["Fly"] = 28.74, ["Ride"] = 20.79, ["Fly|Ride"] = 50.78, ["Neon"] = 100.05, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 73.5, ["Neon|Fly|Ride"] = 102.18, ["Mega"] = 1575, ["Mega|Ride"] = 539.55, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 455.85, ["Fly"] = 525, ["Ride"] = 461.62, ["Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 6401.07}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1299.38, ["Ride"] = 1220.63, ["Fly|Ride"] = 1365, ["Neon"] = 4384.32, ["Neon|Fly|Ride"] = 3538.98, ["Mega|Fly|Ride"] = 14897.06}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 52.9, ["Fly"] = 67.05, ["Ride"] = 51.19, ["Fly|Ride"] = 65.63, ["Neon"] = 506.56, ["Neon|Ride"] = 191.57, ["Neon|Fly|Ride"] = 315.02, ["Mega|Fly|Ride"] = 994.88}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 173.14, ["Fly"] = 221.59, ["Ride"] = 185.07, ["Fly|Ride"] = 234.28, ["Neon"] = 781.11, ["Neon|Fly"] = 738.48, ["Neon|Ride"] = 591.68, ["Neon|Fly|Ride"] = 628.27, ["Mega|Fly|Ride"] = 2887.5}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 28.74, ["Ride"] = 35.44, ["Fly|Ride"] = 74.5, ["Neon"] = 396.1, ["Neon|Ride"] = 174.55, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 924, ["Mega|Ride"] = 922.64, ["Mega|Fly|Ride"] = 909.86}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 154.55, ["Ride"] = 585.3, ["Fly|Ride"] = 597.19, ["Neon"] = 1561.12, ["Neon|Ride"] = 653.4, ["Neon|Fly|Ride"] = 1702.65, ["Mega|Fly|Ride"] = 3848.21}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1509.38, ["Ride"] = 1775.02, ["Fly|Ride"] = 1915.49, ["Mega|Fly|Ride"] = 30462.51}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 67.97, ["Ride"] = 59.07, ["Fly|Ride"] = 142.62, ["Neon"] = 212.87, ["Neon|Ride"] = 424.61, ["Mega"] = 1702.65, ["Mega|Ride"] = 2341.15, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 564.32, ["Fly"] = 738.54, ["Ride"] = 610.32, ["Fly|Ride"] = 616.88, ["Neon|Ride"] = 1508.11, ["Neon|Fly|Ride"] = 1155, ["Mega|Fly|Ride"] = 2880.94}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 28.74, ["Fly"] = 49.88, ["Ride"] = 43.86, ["Fly|Ride"] = 87.81, ["Neon"] = 212.84, ["Neon|Ride"] = 202.2, ["Neon|Fly|Ride"] = 185.18, ["Mega|Fly|Ride"] = 709.8}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 16.06, ["Fly|Ride"] = 40.4, ["Neon"] = 14.44, ["Neon|Fly"] = 154.63, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 94.5, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 214.47}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 31.37, ["Ride"] = 66.94, ["Fly|Ride"] = 244.13, ["Neon"] = 191.56, ["Neon|Ride"] = 510.81, ["Neon|Fly|Ride"] = 904.65, ["Mega"] = 1384.67, ["Mega|Fly|Ride"] = 1060.5}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 461.62, ["Fly"] = 510.81, ["Ride"] = 425.49, ["Fly|Ride"] = 446.96, ["Neon"] = 1561.12, ["Neon|Ride"] = 2756.25, ["Neon|Fly|Ride"] = 1428, ["Mega|Fly|Ride"] = 6461.76}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 393.75, ["Ride"] = 421.19, ["Fly|Ride"] = 498.75}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 8.54, ["Fly"] = 20.16, ["Ride"] = 18.38, ["Fly|Ride"] = 40.45, ["Neon|Ride"] = 100.05, ["Neon|Fly|Ride"] = 112.87, ["Mega|Fly|Ride"] = 468.95}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 9.19, ["Ride"] = 19.26, ["Fly|Ride"] = 42.58, ["Neon"] = 142.62, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 138.49, ["Mega"] = 709.8, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 477.75}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.93, ["Ride"] = 24.94, ["Fly|Ride"] = 94.81, ["Neon"] = 14.2, ["Neon|Fly"] = 71.08, ["Neon|Ride"] = 35.93, ["Neon|Fly|Ride"] = 105.19, ["Mega"] = 108.76, ["Mega|Ride"] = 137.37, ["Mega|Fly|Ride"] = 264.03}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 35.38, ["Fly"] = 39.38, ["Ride"] = 32.82, ["Fly|Ride"] = 77.41, ["Neon|Ride"] = 138.48, ["Neon|Fly|Ride"] = 212.84, ["Mega|Fly|Ride"] = 757.32}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 27.81, ["Ride"] = 72.72, ["Fly|Ride"] = 127.1, ["Neon"] = 270.31, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 319.26, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 10.5, ["Fly"] = 39.38, ["Ride"] = 22.32, ["Fly|Ride"] = 81.47, ["Neon"] = 40.68, ["Neon|Fly"] = 92.93, ["Neon|Ride"] = 71.31, ["Neon|Fly|Ride"] = 154.87, ["Mega|Ride"] = 319.26, ["Mega|Fly|Ride"] = 400.3}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 26.22, ["Fly"] = 42.58, ["Ride"] = 38.03, ["Fly|Ride"] = 75.87, ["Neon|Ride"] = 164.07, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 623.44}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.63, ["Fly"] = 430.5, ["Ride"] = 15.16, ["Fly|Ride"] = 46.83, ["Neon"] = 20.04, ["Neon|Ride"] = 36.93, ["Neon|Fly|Ride"] = 133.76, ["Mega"] = 1699.58, ["Mega|Ride"] = 461.56, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.56, ["Fly"] = 24.29, ["Ride"] = 23.09, ["Fly|Ride"] = 129.94, ["Neon"] = 17.37, ["Neon|Fly"] = 154.63, ["Neon|Ride"] = 46.83, ["Neon|Fly|Ride"] = 163.89, ["Mega"] = 138.54, ["Mega|Fly"] = 1135.47, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 412.13}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 31.18, ["Fly"] = 26.25, ["Ride"] = 28.74, ["Fly|Ride"] = 57.47, ["Neon"] = 223.49, ["Neon|Ride"] = 204.68, ["Neon|Fly|Ride"] = 183.75, ["Mega|Fly|Ride"] = 1000.43}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1312.5, ["Fly"] = 1675, ["Ride"] = 1312.5, ["Fly|Ride"] = 1381.54, ["Neon"] = 4115.08, ["Neon|Ride"] = 4115.08, ["Neon|Fly|Ride"] = 3215.63, ["Mega|Fly|Ride"] = 12767.69}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 487.39, ["Fly"] = 603.39, ["Ride"] = 420, ["Fly|Ride"] = 406.88, ["Neon|Ride"] = 2398.61, ["Neon|Fly|Ride"] = 1680, ["Mega|Fly|Ride"] = 6928.69}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 177.19, ["Fly"] = 346.21, ["Ride"] = 210, ["Fly|Ride"] = 282.19, ["Neon"] = 1702.65, ["Neon|Ride"] = 774.38, ["Neon|Fly|Ride"] = 1224.76, ["Mega|Fly|Ride"] = 4594.96}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 39.38}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 22.32, ["Ride"] = 36.75, ["Fly|Ride"] = 76.11, ["Neon"] = 236.25, ["Neon|Ride"] = 162.96, ["Neon|Fly|Ride"] = 340.55, ["Mega"] = 1153.89, ["Mega|Fly|Ride"] = 922.64}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29796.23, ["Fly"] = 32812.5, ["Ride"] = 34781.25, ["Fly|Ride"] = 15748.69, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 142.37, ["Fly"] = 185.07, ["Ride"] = 142.62, ["Fly|Ride"] = 210, ["Neon"] = 590.63, ["Neon|Fly"] = 1086.95, ["Neon|Ride"] = 504.41, ["Neon|Fly|Ride"] = 491.82, ["Mega"] = 2838.1, ["Mega|Ride"] = 1894.2, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 200.82, ["Fly|Ride"] = 469.3, ["Neon|Fly|Ride"] = 1692.75}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 111.57, ["Fly"] = 425.67, ["Ride"] = 112.88, ["Fly|Ride"] = 157.5, ["Neon|Ride"] = 904.55, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 14189.4, ["Mega|Fly|Ride"] = 5320.76}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 13.13, ["Fly"] = 60.02, ["Ride"] = 26.24, ["Fly|Ride"] = 69.25, ["Neon"] = 83.03, ["Neon|Ride"] = 92.32, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 340.55, ["Mega|Fly|Ride"] = 589.32}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3806.25, ["Ride"] = 4115.08, ["Fly|Ride"] = 3543.75, ["Neon|Ride"] = 15750, ["Neon|Fly|Ride"] = 28377.72, ["Mega|Fly|Ride"] = 56755.42}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 19.74, ["Fly"] = 36.94, ["Ride"] = 26.38, ["Fly|Ride"] = 52.54, ["Neon"] = 151.34, ["Neon|Ride"] = 136.23, ["Neon|Fly|Ride"] = 169.21, ["Mega|Fly|Ride"] = 548.63}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 26.25, ["Fly"] = 100.05, ["Ride"] = 39.25, ["Fly|Ride"] = 89.08, ["Neon|Ride"] = 142.62, ["Neon|Fly|Ride"] = 147.93, ["Mega|Fly|Ride"] = 1561.12}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 483.83, ["Ride"] = 498.26, ["Fly|Ride"] = 571.82, ["Neon"] = 1477.73, ["Neon|Ride"] = 1510.93, ["Neon|Fly|Ride"] = 1233.75, ["Mega"] = 4965.35, ["Mega|Fly|Ride"] = 4305}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 17.05, ["Fly"] = 23.63, ["Ride"] = 18.38, ["Fly|Ride"] = 45.77, ["Neon"] = 85.15, ["Neon|Ride"] = 85.16, ["Neon|Fly|Ride"] = 118.02, ["Mega|Fly|Ride"] = 616.19}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 21, ["Ride"] = 23.63, ["Fly|Ride"] = 138.35, ["Neon"] = 77.33, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 161.56, ["Mega"] = 1106.74, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 87.94, ["Fly"] = 230.82, ["Ride"] = 88.77, ["Fly|Ride"] = 127.72, ["Neon"] = 925.83, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 462.46, ["Mega|Fly|Ride"] = 1981.88}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 14.69, ["Fly"] = 52.5, ["Ride"] = 40.69, ["Fly|Ride"] = 106.42, ["Neon"] = 72.06, ["Neon|Ride"] = 106.15, ["Neon|Fly|Ride"] = 189, ["Mega"] = 229.04, ["Mega|Fly"] = 610.83, ["Mega|Ride"] = 216.57, ["Mega|Fly|Ride"] = 374.07}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3675, ["Ride"] = 3431.21, ["Fly|Ride"] = 3071.25, ["Neon"] = 12308.2, ["Neon|Ride"] = 16924.79, ["Neon|Fly|Ride"] = 7665, ["Mega"] = 63849.03, ["Mega|Fly|Ride"] = 35472.41}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 26.25, ["Fly"] = 209.99, ["Ride"] = 57.47, ["Fly|Ride"] = 220.5, ["Neon"] = 104.9, ["Neon|Ride"] = 203.44, ["Neon|Fly|Ride"] = 236.25, ["Mega|Fly|Ride"] = 1064.17}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7651.88, ["Ride"] = 7540.24, ["Fly|Ride"] = 6037.5, ["Neon|Ride"] = 15608.98, ["Neon|Fly|Ride"] = 15739.5, ["Mega|Fly|Ride"] = 56755.42}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 15.96, ["Fly|Ride"] = 38.32, ["Neon"] = 14.44, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 83.03, ["Mega"] = 118.13, ["Mega|Ride"] = 142.62, ["Mega|Fly|Ride"] = 212.84}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 20.62, ["Fly"] = 27.57, ["Ride"] = 28.74, ["Fly|Ride"] = 52.5, ["Neon"] = 36.2, ["Neon|Fly"] = 420.35, ["Neon|Ride"] = 568.28, ["Neon|Fly|Ride"] = 153.4, ["Mega|Ride"] = 1286.93, ["Mega|Fly|Ride"] = 738.54}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 7.87, ["Ride"] = 26.23, ["Fly|Ride"] = 88.34, ["Neon"] = 50.78, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 191.57, ["Mega"] = 628.83, ["Mega|Ride"] = 483.14, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 17.07, ["Fly"] = 112.27, ["Ride"] = 43.32, ["Fly|Ride"] = 70.88, ["Neon"] = 105, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 266.05, ["Mega"] = 735, ["Mega|Ride"] = 709.8, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 7.85, ["Fly"] = 34.21, ["Ride"] = 18.04, ["Fly|Ride"] = 39.37, ["Neon"] = 57.7, ["Neon|Ride"] = 71.31, ["Neon|Fly|Ride"] = 98.83, ["Mega"] = 1136.54, ["Mega|Ride"] = 535.28, ["Mega|Fly|Ride"] = 616.19}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3510.94}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 11.82}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 230.67, ["Fly"] = 326.71, ["Ride"] = 213.94, ["Fly|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1702.65}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 15.74, ["Fly"] = 42.58, ["Ride"] = 35.44, ["Fly|Ride"] = 142.62, ["Neon"] = 93.66, ["Neon|Ride"] = 138.18, ["Neon|Fly|Ride"] = 185.18, ["Mega"] = 638.51, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 467.25}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 13.13}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 6.57, ["Ride"] = 26.25, ["Neon"] = 142.62, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 840.7, ["Mega|Fly|Ride"] = 851.33}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2546.25}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 84.15, ["Ride"] = 147.93, ["Fly|Ride"] = 289.67, ["Neon"] = 383.12, ["Neon|Ride"] = 656.13, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1218.16}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 59.07, ["Ride"] = 92.67, ["Fly|Ride"] = 157.5, ["Neon"] = 276.19, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 689.59, ["Mega|Fly|Ride"] = 998.82}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 127.72, ["Fly"] = 249.38, ["Ride"] = 169.32, ["Fly|Ride"] = 204.33, ["Neon"] = 920.07, ["Neon|Ride"] = 708.74, ["Neon|Fly|Ride"] = 744.92, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 964.14, ["Fly"] = 2553.98, ["Ride"] = 932.22, ["Fly|Ride"] = 840, ["Neon|Fly|Ride"] = 3777.18, ["Mega|Fly|Ride"] = 22153.4}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 7.87, ["Ride"] = 42.58, ["Fly|Ride"] = 85.15, ["Neon"] = 99.17, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 284.18, ["Mega"] = 923.12, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 923.12}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 367.47, ["Fly"] = 2100, ["Ride"] = 446.96, ["Fly|Ride"] = 849.21, ["Neon"] = 2511.42, ["Neon|Ride"] = 2164.51, ["Neon|Fly|Ride"] = 2553.98, ["Mega|Fly|Ride"] = 9932.79}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 39.35}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 11.72, ["Ride"] = 27.43, ["Fly|Ride"] = 106.17, ["Neon"] = 39.38, ["Neon|Ride"] = 142.62, ["Neon|Fly|Ride"] = 325.65, ["Mega"] = 313.84, ["Mega|Ride"] = 404.39, ["Mega|Fly|Ride"] = 415.91}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 11.82, ["Fly"] = 346.21, ["Ride"] = 25.56, ["Fly|Ride"] = 65.63, ["Neon"] = 42.58, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 127.72, ["Mega"] = 269.07, ["Mega|Ride"] = 246.94, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 65.63}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 18.38, ["Ride"] = 19.67, ["Fly|Ride"] = 45.89, ["Neon"] = 154.63, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 212.84, ["Mega"] = 824.73, ["Mega|Ride"] = 1206.76, ["Mega|Fly|Ride"] = 761.58}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 19.69, ["Fly"] = 32.82, ["Ride"] = 15.98, ["Fly|Ride"] = 46.78, ["Neon"] = 128.09, ["Neon|Fly"] = 140.47, ["Neon|Ride"] = 185.18, ["Neon|Fly|Ride"] = 191.57, ["Mega"] = 979.04, ["Mega|Ride"] = 821.55, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 8076.89, ["Fly"] = 11221.6, ["Ride"] = 5511.19, ["Fly|Ride"] = 4725, ["Neon|Ride"] = 14189.4, ["Neon|Fly|Ride"] = 9579.93, ["Mega|Fly|Ride"] = 27693.19}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.62, ["Fly"] = 154.66, ["Ride"] = 24.88, ["Fly|Ride"] = 101.11, ["Neon"] = 32.82, ["Neon|Fly"] = 136.17, ["Neon|Ride"] = 35.79, ["Neon|Fly|Ride"] = 105, ["Mega"] = 262.5, ["Mega|Ride"] = 297.97, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 23.63}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 88.6, ["Ride"] = 131.25, ["Fly|Ride"] = 243.94, ["Neon"] = 709.8, ["Neon|Ride"] = 418.95, ["Neon|Fly|Ride"] = 731.57, ["Mega|Fly|Ride"] = 1918.63}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 60.38, ["Fly"] = 142.62, ["Ride"] = 85.15, ["Fly|Ride"] = 186.24, ["Neon"] = 311.21, ["Neon|Ride"] = 380.63, ["Neon|Fly|Ride"] = 315, ["Mega|Ride"] = 1106.74, ["Mega|Fly|Ride"] = 1044.62}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 24.49, ["Fly"] = 70.88, ["Ride"] = 26.73, ["Fly|Ride"] = 53.82, ["Neon"] = 91.88, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 154.44, ["Mega"] = 611.9, ["Mega|Fly|Ride"] = 589.83}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 5.25, ["Fly"] = 113.88, ["Ride"] = 21.94, ["Fly|Ride"] = 78.73, ["Neon"] = 14.42, ["Neon|Fly"] = 154.63, ["Neon|Ride"] = 42.57, ["Neon|Fly|Ride"] = 180.87, ["Mega"] = 91.88, ["Mega|Fly"] = 157.52, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 10.66, ["Fly"] = 127.72, ["Ride"] = 27.57, ["Fly|Ride"] = 80.89, ["Neon"] = 56.39, ["Neon|Ride"] = 95.86, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 319.26, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 484.2}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 16.69, ["Fly"] = 27.46, ["Ride"] = 19.69, ["Fly|Ride"] = 47.71, ["Neon"] = 127.72, ["Neon|Fly"] = 142.62, ["Neon|Ride"] = 77.33, ["Neon|Fly|Ride"] = 120.65, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 221.36}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 7.82, ["Ride"] = 170.63, ["Neon"] = 131.25, ["Neon|Fly|Ride"] = 709.8, ["Mega"] = 455.46, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 634.78}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 130.41, ["Ride"] = 425.97, ["Fly|Ride"] = 134.1, ["Neon|Ride"] = 1419.59}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 33, ["Ride"] = 66.83, ["Fly|Ride"] = 288.48, ["Neon"] = 174.57, ["Neon|Ride"] = 282.19, ["Neon|Fly|Ride"] = 326.71, ["Mega"] = 590.58, ["Mega|Ride"] = 880.07, ["Mega|Fly|Ride"] = 850.5}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 525, ["Fly"] = 634.23, ["Ride"] = 543.15, ["Fly|Ride"] = 551.25, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 7080.88}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 169.58, ["Ride"] = 189.4, ["Fly|Ride"] = 275.63, ["Neon"] = 1349.61, ["Neon|Ride"] = 829.17, ["Neon|Fly|Ride"] = 816.22, ["Mega"] = 8371.7, ["Mega|Fly|Ride"] = 4668.44}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 69.57}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 9.28, ["Fly"] = 26.25, ["Ride"] = 21.3, ["Fly|Ride"] = 59.07, ["Neon"] = 45.94, ["Neon|Ride"] = 91.18, ["Neon|Fly|Ride"] = 99.75, ["Mega|Ride"] = 420.35, ["Mega|Fly|Ride"] = 425.67}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 304.5, ["Fly"] = 573.09, ["Ride"] = 316.23, ["Fly|Ride"] = 459.38, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1232.44, ["Mega|Fly|Ride"] = 3622.39}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 11.82}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 55.13, ["Fly"] = 142.62, ["Ride"] = 93.39, ["Fly|Ride"] = 212.56, ["Neon"] = 313.69, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 469.88, ["Mega"] = 1311.19, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1166.97}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 146.87, ["Ride"] = 148.99, ["Fly|Ride"] = 212.84, ["Neon|Ride"] = 2341.15, ["Neon|Fly|Ride"] = 1135.47}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 4.92, ["Fly"] = 106.23, ["Ride"] = 20.24, ["Fly|Ride"] = 91.53, ["Neon"] = 25.72, ["Neon|Ride"] = 63, ["Mega"] = 240.19, ["Mega|Ride"] = 243.34, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 13.6, ["Fly"] = 58.55, ["Ride"] = 19.69, ["Fly|Ride"] = 70.25, ["Neon"] = 91.53, ["Neon|Ride"] = 140.79, ["Neon|Fly|Ride"] = 131.25, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 11.01, ["Ride"] = 39.38, ["Fly|Ride"] = 92.32, ["Neon"] = 164.07, ["Neon|Ride"] = 105.36, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 315, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.94, ["Fly"] = 340.08, ["Ride"] = 30.19, ["Fly|Ride"] = 142.62, ["Neon"] = 17.05, ["Neon|Fly"] = 92.32, ["Neon|Ride"] = 42.58, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 102.27, ["Mega|Fly"] = 308.11, ["Mega|Ride"] = 140.47, ["Mega|Fly|Ride"] = 265.79}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 324.45, ["Fly"] = 420.35, ["Ride"] = 315, ["Fly|Ride"] = 391.13, ["Neon|Ride"] = 1508.11, ["Neon|Fly|Ride"] = 1860.08}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 40.42, ["Fly"] = 142.62, ["Ride"] = 99.11, ["Fly|Ride"] = 170.63, ["Neon"] = 315, ["Neon|Ride"] = 334.16, ["Neon|Fly|Ride"] = 353.07, ["Mega"] = 1048.69, ["Mega|Ride"] = 1375.45, ["Mega|Fly|Ride"] = 1085.44}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 57.75, ["Ride"] = 74.2, ["Fly|Ride"] = 134.1, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 302.33, ["Mega"] = 1600.46, ["Mega|Ride"] = 1646.6, ["Mega|Fly|Ride"] = 3192.47}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 14.95, ["Fly"] = 65.63, ["Ride"] = 34.08, ["Fly|Ride"] = 278.82, ["Neon"] = 113.88, ["Neon|Ride"] = 586.18, ["Mega|Fly|Ride"] = 692.34}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 14.23, ["Ride"] = 45.83, ["Fly|Ride"] = 100.05, ["Neon"] = 83.03, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 313.69, ["Mega|Fly"] = 525, ["Mega|Ride"] = 270.31, ["Mega|Fly|Ride"] = 461.56}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 16.94, ["Fly|Ride"] = 42.58, ["Neon"] = 15.51, ["Neon|Ride"] = 36.2, ["Neon|Fly|Ride"] = 102.89, ["Mega"] = 89.59, ["Mega|Fly"] = 184.64, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 216.41}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 774.38, ["Fly"] = 853.13, ["Ride"] = 845.59, ["Fly|Ride"] = 759.14, ["Neon"] = 3548.96, ["Neon|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 1837.5, ["Mega"] = 7804.5, ["Mega|Fly|Ride"] = 6465.8}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 160.13, ["Fly"] = 255.41, ["Ride"] = 196.88, ["Fly|Ride"] = 220.5, ["Neon"] = 851.33, ["Neon|Ride"] = 928.71, ["Neon|Fly|Ride"] = 892.5, ["Mega"] = 10641.51, ["Mega|Ride"] = 5846.74, ["Mega|Fly|Ride"] = 2926.44}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 65.63, ["Fly"] = 115.41, ["Ride"] = 93.19, ["Fly|Ride"] = 154.63, ["Neon"] = 284.15, ["Neon|Ride"] = 308.1, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 112.54, ["Fly"] = 291.1, ["Ride"] = 121.33, ["Fly|Ride"] = 154.51, ["Neon"] = 766.2, ["Neon|Fly|Ride"] = 584.07, ["Mega"] = 5676.19, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 19.67, ["Ride"] = 26.25, ["Fly|Ride"] = 75.57, ["Neon"] = 95.79, ["Neon|Ride"] = 80.89, ["Neon|Fly|Ride"] = 305.82, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 638.51}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 208.69, ["Ride"] = 275.63, ["Neon"] = 851.44, ["Neon|Ride"] = 922.64, ["Neon|Fly|Ride"] = 1049.99, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 64.32, ["Fly"] = 105, ["Ride"] = 65.63, ["Neon|Ride"] = 288.75, ["Mega|Fly|Ride"] = 1929.38}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1260, ["Ride"] = 1102.48, ["Fly|Ride"] = 1147.13, ["Neon"] = 13125, ["Neon|Fly|Ride"] = 3936.19, ["Mega"] = 51079.24, ["Mega|Fly|Ride"] = 16315.57}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 7.5, ["Fly"] = 45.03, ["Ride"] = 36.69, ["Fly|Ride"] = 81.72, ["Neon"] = 47.57, ["Neon|Fly"] = 107.05, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 157.52, ["Mega"] = 235.2, ["Mega|Ride"] = 258.65, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 35.44, ["Fly"] = 142.62, ["Ride"] = 53.13, ["Fly|Ride"] = 142.3, ["Neon"] = 315, ["Neon|Ride"] = 187.2, ["Neon|Fly|Ride"] = 301.88, ["Mega"] = 1016.59, ["Mega|Fly|Ride"] = 1051.75}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 73.98, ["Fly"] = 57.47, ["Ride"] = 60.64, ["Fly|Ride"] = 69.49, ["Neon|Ride"] = 230.78, ["Neon|Fly|Ride"] = 339.78, ["Mega|Fly|Ride"] = 1273.13}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1928.15, ["Ride"] = 921.06, ["Fly|Ride"] = 917.67, ["Neon|Fly|Ride"] = 4692.85, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 315, ["Ride"] = 421.41, ["Fly|Ride"] = 363.95, ["Neon|Ride"] = 1702.65, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7539.49}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 85.32, ["Fly"] = 209.84, ["Ride"] = 114.12, ["Fly|Ride"] = 215.22, ["Neon|Ride"] = 386.16, ["Neon|Fly|Ride"] = 525, ["Mega"] = 2423.17, ["Mega|Ride"] = 4256.62, ["Mega|Fly|Ride"] = 2128.31}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 7.87, ["Fly"] = 26.25, ["Ride"] = 21, ["Fly|Ride"] = 52.5, ["Neon"] = 71.31, ["Neon|Ride"] = 115.4, ["Neon|Fly|Ride"] = 113.88, ["Mega"] = 695.63, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 41.14, ["Fly"] = 42.03, ["Ride"] = 39.38, ["Fly|Ride"] = 84.09, ["Neon"] = 210, ["Neon|Fly"] = 284.15, ["Neon|Ride"] = 133.02, ["Neon|Fly|Ride"] = 213, ["Mega"] = 2077.69, ["Mega|Ride"] = 1077.74, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 918.75, ["Ride"] = 879.38, ["Fly|Ride"] = 1102.5, ["Neon|Ride"] = 2165.63, ["Neon|Fly|Ride"] = 2923.19, ["Mega|Fly|Ride"] = 13539.67}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 794.93}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3412.5, ["Ride"] = 3838.41, ["Fly|Ride"] = 3566.55, ["Neon|Ride"] = 16924.79, ["Neon|Fly|Ride"] = 18303.41, ["Mega|Fly|Ride"] = 78038.43}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 157.22, ["Fly"] = 210.68, ["Ride"] = 91.88, ["Fly|Ride"] = 379.32, ["Neon"] = 838.69, ["Neon|Ride"] = 1231.17, ["Neon|Fly|Ride"] = 838.69, ["Mega"] = 6384.92, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 69.57, ["Ride"] = 98.44, ["Fly|Ride"] = 85.32, ["Neon"] = 369.28, ["Neon|Ride"] = 308.44, ["Neon|Fly|Ride"] = 392.34, ["Mega|Ride"] = 2259.31, ["Mega|Fly|Ride"] = 3122.23}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 9.08, ["Fly"] = 26.25, ["Ride"] = 27.41, ["Fly|Ride"] = 70.74, ["Neon"] = 60.93, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 207.72, ["Mega"] = 446.25, ["Mega|Ride"] = 483.14, ["Mega|Fly|Ride"] = 616.19}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 12.86, ["Fly"] = 28.74, ["Ride"] = 21.3, ["Fly|Ride"] = 52.5, ["Neon"] = 164.95, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 284.15, ["Mega"] = 1312.5, ["Mega|Ride"] = 677.35, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 14.32, ["Ride"] = 32.82, ["Fly|Ride"] = 85.15, ["Neon"] = 90.48, ["Neon|Ride"] = 122.33, ["Neon|Fly|Ride"] = 178.79, ["Mega|Ride"] = 439.57, ["Mega|Fly|Ride"] = 505.17}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.33, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 65.63, ["Neon"] = 32.82, ["Neon|Fly"] = 154.63, ["Neon|Ride"] = 38.32, ["Neon|Fly|Ride"] = 197.94, ["Mega"] = 308.11, ["Mega|Fly|Ride"] = 305.42}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 19.18, ["Ride"] = 32.81, ["Fly|Ride"] = 170.28, ["Neon"] = 142.62, ["Neon|Ride"] = 163.89, ["Neon|Fly|Ride"] = 180.92, ["Mega"] = 568.28, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 610.83}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 186.61, ["Fly"] = 233.63, ["Ride"] = 210, ["Fly|Ride"] = 262.5, ["Neon"] = 986.49, ["Neon|Ride"] = 867.33, ["Neon|Fly|Ride"] = 681.19, ["Mega"] = 4824.88, ["Mega|Ride"] = 4256.62, ["Mega|Fly|Ride"] = 3018.75}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 15.98, ["Ride"] = 15.74, ["Fly|Ride"] = 36.2, ["Neon"] = 17.05, ["Neon|Fly"] = 31.18, ["Neon|Ride"] = 26.13, ["Neon|Fly|Ride"] = 61.41, ["Mega"] = 156.19, ["Mega|Ride"] = 142.62, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 31.2, ["Fly"] = 109.31, ["Ride"] = 59.07, ["Fly|Ride"] = 105, ["Neon"] = 164.07, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 174.6, ["Neon|Fly|Ride"] = 238.29, ["Mega"] = 504.82, ["Mega|Fly"] = 638.51, ["Mega|Ride"] = 522.38, ["Mega|Fly|Ride"] = 546}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 800.62, ["Ride"] = 787.5, ["Fly|Ride"] = 792.89, ["Neon|Ride"] = 1888.88, ["Neon|Fly|Ride"] = 1502.82, ["Mega|Fly|Ride"] = 3350.1}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 31.5, ["Fly"] = 107.61, ["Ride"] = 34.05, ["Fly|Ride"] = 69.57, ["Neon"] = 212.84, ["Neon|Fly"] = 461.55, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 1575, ["Mega|Ride"] = 895.13, ["Mega|Fly|Ride"] = 923.12}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 196.88, ["Ride"] = 210, ["Fly|Ride"] = 262.5, ["Neon"] = 1419.59, ["Neon|Ride"] = 1231.17, ["Neon|Fly|Ride"] = 994.88, ["Mega|Ride"] = 3974.61}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 92.49, ["Fly"] = 127.32, ["Ride"] = 104.99, ["Fly|Ride"] = 143.06, ["Neon"] = 638.51, ["Neon|Fly"] = 647.03, ["Neon|Ride"] = 616.18, ["Neon|Fly|Ride"] = 439.69, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 525, ["Ride"] = 544.69, ["Fly|Ride"] = 743.86, ["Neon|Ride"] = 2307.73, ["Neon|Fly|Ride"] = 2595.48, ["Mega|Fly|Ride"] = 8460.27}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 14.7, ["Fly"] = 85.41, ["Ride"] = 34.08, ["Neon"] = 71.31, ["Neon|Fly"] = 185.18, ["Neon|Ride"] = 85.15, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 308.25, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3150, ["Fly"] = 3939.31, ["Ride"] = 4068.75, ["Fly|Ride"] = 2953.13, ["Neon"] = 14615.92, ["Neon|Fly|Ride"] = 6168.75, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 49.62, ["Fly"] = 78.68, ["Ride"] = 64.32, ["Fly|Ride"] = 101.11, ["Neon"] = 284.15, ["Neon|Fly"] = 677.33, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 301.88, ["Mega|Ride"] = 2341.15, ["Mega|Fly|Ride"] = 1513.55}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 38.32, ["Ride"] = 18.38, ["Fly|Ride"] = 59.61, ["Neon"] = 15.74, ["Neon|Fly"] = 115.4, ["Neon|Ride"] = 27.83, ["Neon|Fly|Ride"] = 54.29, ["Mega"] = 94.47, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 106.42, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 3.14, ["Ride"] = 27.61, ["Fly|Ride"] = 113.88, ["Neon"] = 17.07, ["Neon|Ride"] = 34.08, ["Neon|Fly|Ride"] = 141.91, ["Mega"] = 91.8, ["Mega|Ride"] = 180.92, ["Mega|Fly|Ride"] = 227.74}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 32.82, ["Fly"] = 38.58, ["Ride"] = 37.01, ["Fly|Ride"] = 54.29, ["Neon|Fly|Ride"] = 154.63, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 458.07, ["Fly"] = 684.84, ["Ride"] = 465.94, ["Fly|Ride"] = 649.69, ["Neon|Ride"] = 4918.52, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 11918.5, ["Mega|Fly|Ride"] = 12769.82}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3281.25, ["Ride"] = 4028.9, ["Fly|Ride"] = 3826.7}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 16.65, ["Fly"] = 50.04, ["Ride"] = 21.3, ["Fly|Ride"] = 39.31, ["Neon|Ride"] = 142.62, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 2553.98, ["Mega|Ride"] = 2126.19, ["Mega|Fly|Ride"] = 591.68}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 13.2, ["Fly"] = 26.56, ["Ride"] = 26.56, ["Fly|Ride"] = 75.57, ["Neon"] = 116.29, ["Neon|Fly"] = 170.28, ["Neon|Ride"] = 57.47, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 709.8, ["Mega|Ride"] = 425.67, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 30.19, ["Fly"] = 62.98, ["Ride"] = 39.38, ["Fly|Ride"] = 76.06, ["Neon"] = 184.84, ["Neon|Ride"] = 213.03, ["Neon|Fly|Ride"] = 215.25, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 170.63, ["Ride"] = 177.19, ["Fly|Ride"] = 236.25, ["Neon"] = 773.66, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 761.25, ["Mega"] = 10641.51, ["Mega|Fly|Ride"] = 2887.5}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.87, ["Ride"] = 23.09, ["Neon"] = 18.38, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 98.44, ["Mega"] = 91.88, ["Mega|Ride"] = 180.92, ["Mega|Fly|Ride"] = 327.48}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 170.63, ["Fly"] = 230.82, ["Ride"] = 170.62, ["Fly|Ride"] = 216.55, ["Neon|Fly"] = 965.2, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 709.8, ["Mega"] = 3462.76, ["Mega|Ride"] = 3235.03, ["Mega|Fly|Ride"] = 2624.99}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 25.4, ["Ride"] = 13.12, ["Fly|Ride"] = 43.55, ["Neon"] = 27.68, ["Neon|Ride"] = 30.01, ["Neon|Fly|Ride"] = 83.1, ["Mega"] = 225.62, ["Mega|Ride"] = 142.62, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 207.74, ["Fly"] = 272.44, ["Ride"] = 210, ["Fly|Ride"] = 274.58, ["Neon"] = 1539.26, ["Neon|Fly|Ride"] = 1101.97, ["Mega"] = 10641.51, ["Mega|Fly|Ride"] = 4256.62}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 8.53, ["Fly"] = 423.94, ["Ride"] = 26.17, ["Fly|Ride"] = 67.98, ["Neon"] = 95.79, ["Neon|Fly"] = 293.09, ["Neon|Ride"] = 100.05, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 369.28, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 524.11}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 103.87, ["Neon"] = 6.56, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 29.66, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 78.48, ["Mega|Fly"] = 425.67, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 284.15}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.58, ["Neon"] = 3.93, ["Mega"] = 17.73}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Fly|Ride"] = 101.07, ["Neon"] = 5.91, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 106.42, ["Mega"] = 52.45, ["Mega|Fly"] = 202329.06, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 46.31, ["Fly"] = 525, ["Ride"] = 85.32, ["Fly|Ride"] = 171.94, ["Neon"] = 284.82, ["Neon|Ride"] = 246.89, ["Neon|Fly|Ride"] = 336, ["Mega|Fly|Ride"] = 1291.89}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.49, ["Fly|Ride"] = 142.62, ["Neon"] = 6.02, ["Neon|Ride"] = 21.94, ["Neon|Fly|Ride"] = 134.1, ["Mega"] = 129.94, ["Mega|Ride"] = 165.38, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 13.13, ["Neon"] = 74.68, ["Neon|Ride"] = 196.88, ["Mega"] = 294.67, ["Mega|Ride"] = 341.25}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 241.58, ["Mega"] = 13.12, ["Mega|Fly"] = 92.59, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 77.33}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.11, ["Ride"] = 15.98, ["Fly|Ride"] = 36.2, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 13.86, ["Neon|Fly|Ride"] = 36.25, ["Mega"] = 8.52, ["Mega|Fly"] = 41.52, ["Mega|Ride"] = 17.07, ["Mega|Fly|Ride"] = 55.35}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Ride"] = 17.33, ["Fly|Ride"] = 44.63, ["Neon"] = 2.1, ["Neon|Fly"] = 15.98, ["Neon|Ride"] = 13.64, ["Neon|Fly|Ride"] = 57.47, ["Mega"] = 28.88, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 42.58, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 13.13, ["Mega|Ride"] = 142.62, ["Mega|Fly|Ride"] = 142.38}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.94, ["Ride"] = 14.44, ["Fly|Ride"] = 106.42, ["Neon"] = 12.89, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 54.29, ["Mega"] = 28.74, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 44.1, ["Mega|Fly|Ride"] = 98.8}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Ride"] = 34.13, ["Neon"] = 3.18, ["Mega"] = 14.12, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 227.74}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 18.38, ["Fly|Ride"] = 48.56, ["Neon"] = 6.34, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 26.55, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 44.63, ["Mega|Fly"] = 78.75, ["Mega|Ride"] = 64.31, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 69.25, ["Mega"] = 11.81, ["Mega|Ride"] = 39.32, ["Mega|Fly|Ride"] = 270.31}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.63, ["Ride"] = 140.44, ["Fly|Ride"] = 283.08, ["Neon"] = 17.33, ["Mega"] = 137.82, ["Mega|Ride"] = 155.38, ["Mega|Fly|Ride"] = 157.52}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.41, ["Neon"] = 28.35, ["Mega"] = 139.13}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Neon"] = 4.61, ["Neon|Fly"] = 53.23, ["Neon|Ride"] = 32.69, ["Mega"] = 20.57, ["Mega|Ride"] = 154.63, ["Mega|Fly|Ride"] = 199.02}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 30.01, ["Ride"] = 17.33, ["Neon"] = 2.1, ["Neon|Fly"] = 34.13, ["Neon|Ride"] = 13.12, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 11.71, ["Mega|Fly"] = 52.47, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 53.82}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Neon"] = 77.46, ["Neon|Fly|Ride"] = 77.33, ["Mega"] = 212.84, ["Mega|Ride"] = 308.11}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 44.62, ["Neon"] = 3.93, ["Neon|Ride"] = 28.7, ["Neon|Fly|Ride"] = 122.39, ["Mega"] = 22.32, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 3.93, ["Ride"] = 58.47, ["Neon"] = 8.74, ["Mega"] = 68.25, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 283.63}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 656.25, ["Ride"] = 20.25, ["Fly|Ride"] = 193.69, ["Neon"] = 17.4, ["Neon|Fly"] = 91.18, ["Neon|Ride"] = 57.47, ["Neon|Fly|Ride"] = 127.32, ["Mega"] = 42, ["Mega|Ride"] = 85.15, ["Mega|Fly|Ride"] = 425.67}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 7.35, ["Ride"] = 28.72, ["Neon"] = 2.1, ["Neon|Fly"] = 21.3, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 30.19, ["Mega"] = 10.49, ["Mega|Fly"] = 21, ["Mega|Ride"] = 24.49, ["Mega|Fly|Ride"] = 45.02}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 25.92, ["Ride"] = 27.57, ["Fly|Ride"] = 142.62, ["Neon"] = 20.19, ["Neon|Ride"] = 102.94, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 106.45, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 199.02}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 5.92, ["Fly"] = 112.88, ["Neon"] = 67.09, ["Neon|Ride"] = 113.88, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 236.25, ["Mega|Ride"] = 283.02, ["Mega|Fly|Ride"] = 705.48}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 45.77, ["Ride"] = 12.9, ["Fly|Ride"] = 39.25, ["Neon"] = 2.1, ["Neon|Fly"] = 57.47, ["Neon|Ride"] = 15.49, ["Neon|Fly|Ride"] = 42, ["Mega"] = 23.63, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 27.71, ["Mega|Fly|Ride"] = 72.16}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 4.2, ["Ride"] = 31.5, ["Neon"] = 7.87, ["Neon|Fly"] = 78.62, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 31.49, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 308.11}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 21.3, ["Fly|Ride"] = 131.25, ["Neon"] = 5.6, ["Neon|Fly"] = 75.57, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 23.63, ["Mega|Ride"] = 40.36, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.47, ["Ride"] = 20.2, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 18.34, ["Neon|Fly|Ride"] = 51.17, ["Mega"] = 11.81, ["Mega|Ride"] = 46.28, ["Mega|Fly|Ride"] = 92.6}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.98, ["Fly|Ride"] = 57.71, ["Neon"] = 8.52, ["Neon|Ride"] = 17.33, ["Neon|Fly|Ride"] = 85.15, ["Mega"] = 122.07, ["Mega|Ride"] = 140.44}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Neon"] = 3.91, ["Neon|Ride"] = 33.48, ["Mega"] = 39.38, ["Mega|Ride"] = 92.75}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 26.17, ["Ride"] = 14.43, ["Fly|Ride"] = 51.1, ["Neon"] = 7.88, ["Neon|Fly"] = 71.31, ["Neon|Ride"] = 17.09, ["Neon|Fly|Ride"] = 71.31, ["Mega"] = 157.52, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 154.63}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 15.96, ["Neon"] = 42, ["Mega"] = 288.75, ["Mega|Fly|Ride"] = 1170.59}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 12.85, ["Fly|Ride"] = 709.8, ["Neon"] = 6.57, ["Neon|Fly"] = 83.16, ["Neon|Ride"] = 28.74, ["Neon|Fly|Ride"] = 70.25, ["Mega"] = 140.44, ["Mega|Ride"] = 267.12, ["Mega|Fly|Ride"] = 272.88}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.63, ["Fly"] = 31.18, ["Ride"] = 17.37, ["Neon"] = 42.61, ["Neon|Fly"] = 32.24, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 31.5, ["Mega"] = 131.25, ["Mega|Fly"] = 230.78, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 194.24}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.63, ["Fly"] = 80.07, ["Ride"] = 65.6, ["Fly|Ride"] = 131.25, ["Neon"] = 35.38, ["Neon|Ride"] = 71.31, ["Mega"] = 308.11, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 3.93, ["Neon"] = 496.97}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 8.53, ["Neon"] = 64.32, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 315.02, ["Mega|Ride"] = 284.18, ["Mega|Fly|Ride"] = 284.15}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 4.59, ["Fly"] = 31.18, ["Ride"] = 65.63, ["Neon"] = 65.84, ["Neon|Ride"] = 120.01, ["Mega"] = 446.57, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 37.26, ["Mega"] = 14.44, ["Mega|Ride"] = 57.52, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 65.68}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.92, ["Fly"] = 26.25, ["Ride"] = 20.19, ["Fly|Ride"] = 43.32, ["Neon"] = 62.33, ["Neon|Ride"] = 63, ["Neon|Fly|Ride"] = 85.81, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 70.81, ["Ride"] = 15.98, ["Fly|Ride"] = 41.99, ["Neon"] = 2.63, ["Neon|Ride"] = 39.25, ["Mega"] = 17, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 157.52}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 18.48, ["Neon"] = 2.86, ["Neon|Ride"] = 26.25, ["Mega"] = 46.83, ["Mega|Ride"] = 52.21, ["Mega|Fly|Ride"] = 419.74}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 36.94, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 45.94, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 2.63, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 261.19, ["Mega|Ride"] = 362.33, ["Mega|Fly|Ride"] = 508.6}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 31.18, ["Neon"] = 2.24, ["Neon|Ride"] = 50.78, ["Mega"] = 12.99, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 37.26, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.83, ["Fly|Ride"] = 57.47, ["Neon"] = 5.73, ["Neon|Fly"] = 40.45, ["Neon|Ride"] = 19.18, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 31.18, ["Mega|Ride"] = 47.25, ["Mega|Fly|Ride"] = 118.19}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 34.13, ["Neon"] = 4.6, ["Neon|Fly"] = 71.31, ["Neon|Ride"] = 20.9, ["Neon|Fly|Ride"] = 51.1, ["Mega"] = 45.94, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 126.04}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 70.81, ["Neon"] = 3.94, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 27.71, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 24.8, ["Mega|Ride"] = 38.93, ["Mega|Fly|Ride"] = 107.63}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Fly"] = 131.23, ["Neon|Ride"] = 71.31, ["Neon|Fly|Ride"] = 127.72, ["Mega"] = 16.42, ["Mega|Fly"] = 72.19, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 123.44}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 28.74, ["Ride"] = 26.56, ["Neon"] = 3.29, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 19.58, ["Neon|Fly|Ride"] = 534.22, ["Mega"] = 17.05, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 142.62}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 18.19, ["Mega|Ride"] = 106.42}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Neon"] = 2.1, ["Neon|Fly"] = 57.47, ["Neon|Ride"] = 92.6, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.69, ["Mega|Ride"] = 262.49, ["Mega|Fly|Ride"] = 212.84}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.75, ["Fly|Ride"] = 105, ["Neon"] = 8.53, ["Neon|Ride"] = 13.86, ["Neon|Fly|Ride"] = 62.43, ["Mega"] = 28.55, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 116.29}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 15.74, ["Ride"] = 42.58, ["Neon"] = 65.63, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 391.13, ["Mega|Ride"] = 454.79, ["Mega|Fly|Ride"] = 610.83}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 54.29, ["Fly|Ride"] = 196.88, ["Neon"] = 69.25, ["Neon|Ride"] = 142.62, ["Mega"] = 308.11, ["Mega|Ride"] = 341.92, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.1, ["Ride"] = 23.09, ["Fly|Ride"] = 422.04, ["Neon"] = 25.35, ["Neon|Ride"] = 196.88, ["Mega"] = 183.75, ["Mega|Ride"] = 210.72, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 15.72, ["Ride"] = 13.13, ["Fly|Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Fly"] = 11.71, ["Neon|Ride"] = 13.86, ["Neon|Fly|Ride"] = 25.72, ["Mega"] = 10.49, ["Mega|Fly"] = 23.14, ["Mega|Ride"] = 19.18, ["Mega|Fly|Ride"] = 39.38}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.63, ["Ride"] = 55.13, ["Neon"] = 6.96, ["Neon|Fly"] = 142.62, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 95.79, ["Mega|Ride"] = 123.47, ["Mega|Fly|Ride"] = 142.62}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 23.42, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 31.18, ["Neon|Ride"] = 21.02, ["Neon|Fly|Ride"] = 78.91, ["Mega"] = 10.5, ["Mega|Ride"] = 45.77, ["Mega|Fly|Ride"] = 135.16}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 57.47, ["Neon"] = 2.1, ["Neon|Fly"] = 42, ["Mega"] = 11.82, ["Mega|Ride"] = 142.62, ["Mega|Fly|Ride"] = 212.84}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 108.94, ["Ride"] = 17.07, ["Fly|Ride"] = 32.82, ["Neon"] = 8.97, ["Neon|Fly"] = 76.91, ["Neon|Ride"] = 21.93, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 106.67, ["Mega|Ride"] = 172.4, ["Mega|Fly|Ride"] = 209.79}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 149.63, ["Fly"] = 284.15, ["Ride"] = 176.81, ["Fly|Ride"] = 321.39, ["Neon"] = 923.09, ["Neon|Ride"] = 849.19, ["Neon|Fly|Ride"] = 1036.5, ["Mega"] = 8513.23, ["Mega|Fly|Ride"] = 3214.13}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 8.53, ["Neon|Ride"] = 84.42, ["Mega"] = 55.13, ["Mega|Fly|Ride"] = 411.91}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 6.4, ["Fly"] = 103.68, ["Ride"] = 42, ["Fly|Ride"] = 140.2, ["Neon"] = 10.5, ["Neon|Ride"] = 167.84, ["Neon|Fly|Ride"] = 106.42, ["Mega"] = 279.88, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 461.56}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 11.8, ["Ride"] = 12.84, ["Fly|Ride"] = 31.26, ["Neon"] = 4.27, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 21.3, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 63.87, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 113.88}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 123.45, ["Neon"] = 8.54, ["Neon|Fly"] = 42.58, ["Neon|Ride"] = 103.52, ["Mega"] = 90.57, ["Mega|Ride"] = 184.64}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.94, ["Fly"] = 19.17, ["Ride"] = 15.96, ["Fly|Ride"] = 34.52, ["Neon"] = 14.44, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 144.38, ["Mega|Ride"] = 129.83, ["Mega|Fly|Ride"] = 207.72}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.63, ["Ride"] = 19.69, ["Fly|Ride"] = 246.75, ["Neon"] = 63, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 632.13, ["Mega"] = 328.13, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 494.17}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.63, ["Fly"] = 17.07, ["Ride"] = 15.43, ["Fly|Ride"] = 35.44, ["Neon"] = 17.35, ["Neon|Fly"] = 35.86, ["Neon|Ride"] = 26.21, ["Neon|Fly|Ride"] = 57.7, ["Mega"] = 233.63, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 425.67, ["Mega|Fly|Ride"] = 206.46}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 57.75, ["Fly"] = 78.75, ["Ride"] = 72.19, ["Fly|Ride"] = 138.48, ["Neon"] = 308.42, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 284.15, ["Neon|Fly|Ride"] = 406.88, ["Mega|Ride"] = 1433.42, ["Mega|Fly|Ride"] = 1271.46}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 206.06, ["Fly"] = 319.26, ["Ride"] = 191.63, ["Fly|Ride"] = 212.84, ["Neon|Ride"] = 984.38, ["Neon|Fly|Ride"] = 978.51, ["Mega"] = 10641.51, ["Mega|Fly|Ride"] = 3123.35}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 66.2, ["Fly"] = 84, ["Ride"] = 59.07, ["Fly|Ride"] = 100.05, ["Neon"] = 274.32, ["Neon|Fly"] = 769.63, ["Neon|Ride"] = 242.82, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1121.64, ["Mega|Ride"] = 1135.47, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 3.93, ["Fly"] = 851.33, ["Ride"] = 26.38, ["Fly|Ride"] = 43.86, ["Neon"] = 13.12, ["Neon|Ride"] = 52.5, ["Mega"] = 157.5, ["Mega|Ride"] = 288.4, ["Mega|Fly|Ride"] = 307.13}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 10.5, ["Ride"] = 23, ["Fly|Ride"] = 78.75, ["Neon"] = 73.5, ["Neon|Ride"] = 75.32, ["Neon|Fly|Ride"] = 185.18, ["Mega"] = 208.95, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 24.94, ["Fly|Ride"] = 42.58, ["Neon"] = 4.64, ["Neon|Ride"] = 15.67, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 24.94, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 4.27, ["Fly"] = 26.25, ["Ride"] = 23.63, ["Fly|Ride"] = 103.69, ["Neon"] = 59.07, ["Neon|Ride"] = 94.42, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 212.84, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 15.98, ["Fly|Ride"] = 45.94, ["Neon"] = 17.07, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 124.69, ["Mega|Ride"] = 138.65, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.63, ["Ride"] = 26.25, ["Fly|Ride"] = 328.13, ["Neon"] = 55.79, ["Neon|Ride"] = 54.28, ["Neon|Fly|Ride"] = 424.61, ["Mega"] = 212.84, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 199.02}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.74, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Fly"] = 28.74, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 71.31, ["Mega"] = 11.59, ["Mega|Ride"] = 27.68, ["Mega|Fly|Ride"] = 93.16}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 50.04, ["Neon"] = 17.33, ["Neon|Fly"] = 71.31, ["Neon|Ride"] = 35.07, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 174.55}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.94, ["Ride"] = 18.15, ["Fly|Ride"] = 113.88, ["Neon"] = 30.19, ["Neon|Fly|Ride"] = 568.28, ["Mega"] = 138.65, ["Mega|Fly|Ride"] = 230.78}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 91.88, ["Fly"] = 127.83, ["Ride"] = 124.68, ["Fly|Ride"] = 183.75, ["Neon"] = 532.09, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 455.46, ["Neon|Fly|Ride"] = 450.12, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 6.56, ["Ride"] = 49.64, ["Neon"] = 45.49, ["Neon|Ride"] = 113.88, ["Neon|Fly|Ride"] = 851.33, ["Mega"] = 287.44, ["Mega|Ride"] = 259.88, ["Mega|Fly|Ride"] = 638.51}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 21.94, ["Fly|Ride"] = 49.29, ["Neon"] = 24.93, ["Neon|Ride"] = 32.82, ["Mega"] = 249.9, ["Mega|Ride"] = 245.83, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 30.87, ["Ride"] = 42.58, ["Fly|Ride"] = 131.25, ["Neon"] = 70.88, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 178.86, ["Mega"] = 439.61, ["Mega|Ride"] = 490.88, ["Mega|Fly|Ride"] = 496.15}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 6.06}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 212.84, ["Neon"] = 36.75, ["Neon|Ride"] = 163.89, ["Neon|Fly|Ride"] = 568.28, ["Mega"] = 273.67, ["Mega|Ride"] = 255.41, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 23.63, ["Fly"] = 31.2, ["Ride"] = 26.25, ["Fly|Ride"] = 45.91, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 115.5, ["Neon|Fly|Ride"] = 168, ["Mega"] = 2128.31, ["Mega|Ride"] = 610.83, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 64.32, ["Neon"] = 2.1, ["Neon|Ride"] = 28.74, ["Neon|Fly|Ride"] = 121.33, ["Mega"] = 18.38, ["Mega|Ride"] = 57.1, ["Mega|Fly|Ride"] = 177.73}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.15, ["Fly"] = 26.25, ["Ride"] = 27.67, ["Neon"] = 13.13, ["Neon|Ride"] = 230.78, ["Neon|Fly|Ride"] = 191.94, ["Mega"] = 246.94, ["Mega|Fly"] = 385.41, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 199.02}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.39, ["Fly|Ride"] = 52.5, ["Neon"] = 15.8, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 104.74, ["Mega|Ride"] = 127.32, ["Mega|Fly|Ride"] = 170.61}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.94, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 26.66, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 130.9}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 22.32, ["Fly"] = 154.66, ["Ride"] = 62.64, ["Fly|Ride"] = 142.62, ["Neon"] = 164.07, ["Neon|Ride"] = 292.69, ["Neon|Fly|Ride"] = 360.94, ["Mega|Ride"] = 922.64, ["Mega|Fly|Ride"] = 720.57}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 6.57, ["Ride"] = 31.7, ["Fly|Ride"] = 170.63, ["Neon"] = 17.36, ["Neon|Ride"] = 48.48, ["Mega"] = 196.28, ["Mega|Ride"] = 263.44, ["Mega|Fly|Ride"] = 993.92}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 3.62, ["Fly"] = 35.86, ["Ride"] = 28.69, ["Fly|Ride"] = 92.99, ["Neon"] = 22.32, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 50.97, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 280.88, ["Mega|Ride"] = 233.07}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 64.1, ["Fly"] = 433.13, ["Ride"] = 105, ["Neon"] = 18316.2, ["Neon|Fly|Ride"] = 709.8, ["Mega|Ride"] = 1770.07, ["Mega|Fly|Ride"] = 1384.67}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 9.19, ["Fly"] = 28.88, ["Ride"] = 27.43, ["Fly|Ride"] = 87.75, ["Neon"] = 52.45, ["Neon|Ride"] = 79.83, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 216.57, ["Mega|Ride"] = 197.14, ["Mega|Fly|Ride"] = 310.28}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 74.74, ["Ride"] = 88.15, ["Fly|Ride"] = 276.94, ["Neon"] = 186.24, ["Neon|Ride"] = 296.91, ["Neon|Fly|Ride"] = 376.69, ["Mega"] = 1000.43, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 838.78}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 15.75, ["Ride"] = 36.2, ["Fly|Ride"] = 120.01, ["Neon"] = 66.94, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 183.1, ["Mega"] = 273, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 364.41}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 4.25, ["Fly"] = 39.38, ["Ride"] = 45.94, ["Fly|Ride"] = 78.75, ["Neon"] = 85.15, ["Neon|Ride"] = 194.24, ["Neon|Fly|Ride"] = 553.88, ["Mega|Ride"] = 1064.17, ["Mega|Fly|Ride"] = 380.98}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 31.95, ["Ride"] = 66.6, ["Fly|Ride"] = 154.63, ["Neon"] = 84, ["Neon|Ride"] = 101.06, ["Neon|Fly|Ride"] = 524.85, ["Mega"] = 355.44, ["Mega|Ride"] = 259.03, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.46, ["Fly"] = 65.63, ["Ride"] = 19.69, ["Neon"] = 35.05, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 284.15, ["Mega"] = 275.96, ["Mega|Ride"] = 270.66, ["Mega|Fly|Ride"] = 481.95}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5392.07, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 11.69, ["Mega|Ride"] = 69.25, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.56, ["Ride"] = 26.25, ["Fly|Ride"] = 68.13, ["Neon"] = 9.14, ["Neon|Fly"] = 106.42, ["Neon|Ride"] = 60.67, ["Mega"] = 98.44, ["Mega|Fly|Ride"] = 276.7}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 63.87, ["Neon"] = 21.46, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 211.78, ["Mega"] = 131.25, ["Mega|Ride"] = 398.02}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 2.63, ["Ride"] = 31.18, ["Neon"] = 18.35, ["Neon|Ride"] = 28.74, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 97.92, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 429.85}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 459.38, ["Fly"] = 638.51, ["Ride"] = 496.13, ["Fly|Ride"] = 669.38, ["Neon|Ride"] = 1620.3, ["Neon|Fly|Ride"] = 1417.5, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 7.63, ["Fly"] = 57.22, ["Ride"] = 21, ["Fly|Ride"] = 62.33, ["Neon"] = 27.68, ["Neon|Ride"] = 63.87, ["Mega"] = 217.1, ["Mega|Ride"] = 241.58, ["Mega|Fly|Ride"] = 325.5}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 9.19, ["Fly"] = 70.88, ["Ride"] = 28.35, ["Fly|Ride"] = 128.09, ["Neon"] = 76.63, ["Neon|Fly"] = 315, ["Neon|Ride"] = 80.79, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 289.46, ["Mega|Ride"] = 217.12, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 3.94, ["Fly"] = 91.88, ["Ride"] = 23.21, ["Fly|Ride"] = 319.26, ["Neon"] = 21.3, ["Mega"] = 154.63, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.94, ["Ride"] = 21, ["Neon"] = 6.45, ["Neon|Fly"] = 41.79, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 129.29, ["Mega"] = 62.33, ["Mega|Ride"] = 87.5, ["Mega|Fly|Ride"] = 191.63}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.18, ["Neon"] = 2.63, ["Neon|Ride"] = 19.04, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 15.74, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 106.51}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1443.75}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 5.25, ["Ride"] = 36.74, ["Neon"] = 75.36, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 195.82, ["Mega"] = 554.54, ["Mega|Ride"] = 411.84, ["Mega|Fly|Ride"] = 1054.71}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 7.87, ["Neon|Ride"] = 53.23, ["Neon|Fly|Ride"] = 123.47, ["Mega"] = 37.17, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 353.73}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.58, ["Ride"] = 15.75, ["Fly|Ride"] = 525, ["Neon"] = 7.87, ["Neon|Fly"] = 42, ["Neon|Ride"] = 23.15, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 148.99, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 229.87}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 400.05, ["Ride"] = 405.57, ["Fly|Ride"] = 531.12, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1539.29, ["Mega|Fly|Ride"] = 7378.84}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.23, ["Fly"] = 196.88, ["Ride"] = 72.19, ["Fly|Ride"] = 142.62, ["Neon"] = 39.38, ["Neon|Ride"] = 130.19, ["Mega"] = 183.75, ["Mega|Ride"] = 227.74, ["Mega|Fly|Ride"] = 425.67}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Fly"] = 42.58, ["Ride"] = 54.25, ["Fly|Ride"] = 100.05, ["Neon"] = 3.82, ["Neon|Ride"] = 24.94, ["Mega"] = 22.32, ["Mega|Fly"] = 189, ["Mega|Ride"] = 65.55, ["Mega|Fly|Ride"] = 162.04}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 196.88, ["Neon"] = 3.51, ["Neon|Ride"] = 48.19, ["Mega"] = 19.69, ["Mega|Ride"] = 59.05, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 6.2, ["Fly"] = 76.13, ["Ride"] = 32.82, ["Fly|Ride"] = 131.25, ["Neon"] = 76.79, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 161.44, ["Mega"] = 313.69, ["Mega|Ride"] = 313.93, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 5.25, ["Neon"] = 70.66, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 843.94, ["Mega"] = 308.11, ["Mega|Ride"] = 568.28, ["Mega|Fly|Ride"] = 616.23}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 5.67, ["Ride"] = 27.57, ["Neon"] = 98.44, ["Mega"] = 582.74, ["Mega|Fly|Ride"] = 1231.21}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 21, ["Ride"] = 65.63, ["Fly|Ride"] = 230.78, ["Neon"] = 74.5, ["Neon|Ride"] = 92.32, ["Neon|Fly|Ride"] = 141.68, ["Mega"] = 385.41, ["Mega|Ride"] = 478.07, ["Mega|Fly|Ride"] = 408.65}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 361.82, ["Ride"] = 341.13, ["Fly|Ride"] = 521.55, ["Neon"] = 1277, ["Neon|Ride"] = 1561.12, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 6.4, ["Fly"] = 39.38, ["Ride"] = 19.67, ["Fly|Ride"] = 236.25, ["Neon"] = 43.31, ["Neon|Ride"] = 100.05, ["Neon|Fly|Ride"] = 284.15, ["Mega"] = 233.07, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 241.58}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.91, ["Ride"] = 52.5, ["Neon"] = 65.63, ["Mega"] = 227.74, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 8.29, ["Ride"] = 40.48, ["Fly|Ride"] = 54.25, ["Neon"] = 19.67, ["Neon|Ride"] = 62.84, ["Neon|Fly|Ride"] = 110.32, ["Mega"] = 157.13, ["Mega|Ride"] = 192.25, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 85.15, ["Neon"] = 6.57, ["Neon|Fly"] = 71.31, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 26.25, ["Mega|Fly"] = 109.62, ["Mega|Ride"] = 70.25, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 30.19, ["Ride"] = 54.16, ["Neon"] = 242.43, ["Neon|Ride"] = 190.32, ["Neon|Fly|Ride"] = 355.44, ["Mega"] = 2493.75, ["Mega|Ride"] = 1020.54, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.63, ["Fly"] = 577.01, ["Ride"] = 22.3, ["Fly|Ride"] = 138.48, ["Neon"] = 7.6, ["Neon|Fly"] = 185.18, ["Neon|Ride"] = 31.6, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 52.32, ["Mega|Ride"] = 66.94, ["Mega|Fly|Ride"] = 137.55}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 46.13, ["Neon"] = 3.93, ["Neon|Ride"] = 23.63, ["Mega"] = 27.57, ["Mega|Fly"] = 46.83, ["Mega|Ride"] = 60.06, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 19.69, ["Fly|Ride"] = 71.31, ["Neon"] = 10.48, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 100.05, ["Mega"] = 58.22, ["Mega|Ride"] = 104.3, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 68.25, ["Fly"] = 110.69, ["Ride"] = 65.63, ["Fly|Ride"] = 110.24, ["Neon"] = 240.77, ["Neon|Ride"] = 465.94, ["Neon|Fly|Ride"] = 424.61, ["Mega|Ride"] = 986.58, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 269.7, ["Ride"] = 315.02, ["Fly|Ride"] = 420.35, ["Neon"] = 1135.47, ["Neon|Ride"] = 1089.38, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12769.82, ["Mega|Fly|Ride"] = 6384.92}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 3.93, ["Neon"] = 19.69, ["Mega"] = 103.69, ["Mega|Fly"] = 215.79, ["Mega|Ride"] = 154.63, ["Mega|Fly|Ride"] = 431.57}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 3.94, ["Ride"] = 78.75, ["Neon"] = 10.5, ["Neon|Ride"] = 115.4, ["Mega"] = 65.63, ["Mega|Ride"] = 183.48, ["Mega|Fly|Ride"] = 308.11}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.72, ["Ride"] = 21.94, ["Neon"] = 32.82, ["Neon|Ride"] = 185.18, ["Mega"] = 288.4, ["Mega|Ride"] = 337.32}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 20.89, ["Neon"] = 6.4, ["Neon|Fly"] = 37.26, ["Neon|Ride"] = 31.18, ["Neon|Fly|Ride"] = 99.25, ["Mega"] = 62.33, ["Mega|Ride"] = 53.96, ["Mega|Fly|Ride"] = 127.47}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Mega"] = 26.25}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Ride"] = 28.74, ["Fly|Ride"] = 45.94, ["Neon"] = 3.44, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 31.49, ["Mega|Fly"] = 88.34, ["Mega|Ride"] = 92.32, ["Mega|Fly|Ride"] = 200.82}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 15.9, ["Fly|Ride"] = 35.79, ["Neon"] = 5.1, ["Neon|Fly"] = 31.18, ["Neon|Ride"] = 27.71, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 113.88, ["Mega|Ride"] = 100.05, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 44.63, ["Fly"] = 70.88, ["Ride"] = 70.88, ["Fly|Ride"] = 87.61, ["Neon"] = 118.13, ["Neon|Ride"] = 206.46, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 508.88, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 491.66}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 64.32, ["Fly"] = 126.66, ["Ride"] = 85.32, ["Fly|Ride"] = 170.28, ["Neon"] = 403.99, ["Neon|Fly"] = 425.67, ["Neon|Ride"] = 284.15, ["Neon|Fly|Ride"] = 633.19, ["Mega"] = 1561.12, ["Mega|Ride"] = 1220.63, ["Mega|Fly|Ride"] = 1298.07}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 11.72, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 230.78, ["Mega"] = 32.82, ["Mega|Ride"] = 54.25, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 34.07, ["Ride"] = 13.13, ["Fly|Ride"] = 39.24, ["Neon"] = 2.63, ["Neon|Ride"] = 20.84, ["Neon|Fly|Ride"] = 69.27, ["Mega"] = 27.55, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 4.25, ["Ride"] = 40.25, ["Neon"] = 71.31, ["Neon|Ride"] = 425.67, ["Mega"] = 378.49, ["Mega|Ride"] = 590.62, ["Mega|Fly|Ride"] = 637.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 251.72, ["Fly"] = 249.38, ["Ride"] = 355.44, ["Fly|Ride"] = 509.75, ["Neon|Ride"] = 1489.82, ["Neon|Fly|Ride"] = 1480.25, ["Mega"] = 6243.39, ["Mega|Fly|Ride"] = 6384.92}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 23.09, ["Fly"] = 209.89, ["Ride"] = 55.13, ["Neon"] = 161.33, ["Neon|Ride"] = 177.73, ["Neon|Fly|Ride"] = 313.69, ["Mega|Ride"] = 671.01, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 15.98, ["Neon"] = 6.41, ["Neon|Ride"] = 30.19, ["Mega"] = 65.63, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 210.25, ["Ride"] = 15.89, ["Neon"] = 42.58, ["Neon|Ride"] = 85.15, ["Mega"] = 211.32, ["Mega|Ride"] = 246.94}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 18.38, ["Ride"] = 39.37, ["Fly|Ride"] = 57.11, ["Neon"] = 274.57, ["Neon|Ride"] = 246.75, ["Neon|Fly|Ride"] = 272.45, ["Mega"] = 2553.98, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 921.57}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 94.37, ["Ride"] = 65.99, ["Fly|Ride"] = 130.2, ["Neon"] = 456.94, ["Neon|Ride"] = 459.24, ["Neon|Fly|Ride"] = 413.44, ["Mega"] = 3122.23, ["Mega|Fly|Ride"] = 1987.84}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 212.84, ["Fly"] = 506.56, ["Ride"] = 254.63, ["Fly|Ride"] = 307.13, ["Neon"] = 922.64, ["Neon|Ride"] = 813.75, ["Neon|Fly|Ride"] = 958.13, ["Mega"] = 4966.41, ["Mega|Fly|Ride"] = 3115.88}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 105, ["Fly"] = 67.06, ["Ride"] = 58.88, ["Fly|Ride"] = 65.63, ["Neon"] = 78.75, ["Neon|Ride"] = 136.5, ["Neon|Fly|Ride"] = 707.47, ["Mega"] = 367.5, ["Mega|Ride"] = 375.77, ["Mega|Fly|Ride"] = 430.5}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.9, ["Fly|Ride"] = 47.25, ["Neon"] = 6.46, ["Neon|Fly"] = 71.31, ["Neon|Ride"] = 21.3, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 156.95, ["Mega|Ride"] = 142.25, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 4.64, ["Fly"] = 38.99, ["Ride"] = 19.18, ["Fly|Ride"] = 84.09, ["Neon"] = 21.95, ["Neon|Ride"] = 39.43, ["Neon|Fly|Ride"] = 96.68, ["Mega"] = 234.63, ["Mega|Ride"] = 181.13, ["Mega|Fly|Ride"] = 240.09}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 262.5, ["Ride"] = 223.13, ["Fly|Ride"] = 411.84, ["Neon"] = 1256.07, ["Neon|Ride"] = 1397.82, ["Neon|Fly|Ride"] = 1561.12, ["Mega|Fly|Ride"] = 6101.86}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 7.87, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 26.25, ["Mega|Ride"] = 118.13}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.63, ["Fly"] = 52.5, ["Ride"] = 14.43, ["Fly|Ride"] = 71.31, ["Neon"] = 18.38, ["Neon|Ride"] = 48.97, ["Neon|Fly|Ride"] = 80.89, ["Mega"] = 168.76, ["Mega|Ride"] = 182.04, ["Mega|Fly|Ride"] = 206.46}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 11.82, ["Ride"] = 140.17, ["Neon"] = 91.88, ["Neon|Fly|Ride"] = 313.93, ["Mega"] = 459.38, ["Mega|Ride"] = 482.84, ["Mega|Fly|Ride"] = 494.82}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 70.88, ["Fly"] = 105, ["Ride"] = 92.33, ["Fly|Ride"] = 108.48, ["Neon"] = 315, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 350.84, ["Mega|Fly|Ride"] = 1374.19}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 22.32, ["Fly"] = 24.94, ["Ride"] = 26.25, ["Fly|Ride"] = 57.33, ["Neon"] = 77.33, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 138.49, ["Mega"] = 709.8, ["Mega|Ride"] = 993.92, ["Mega|Fly|Ride"] = 379.58}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 57.47, ["Fly|Ride"] = 42.58, ["Neon"] = 2.1, ["Neon|Ride"] = 30.15, ["Neon|Fly|Ride"] = 195.54, ["Mega"] = 18.36, ["Mega|Fly|Ride"] = 425.67}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 23.09, ["Ride"] = 20.24, ["Neon"] = 2.1, ["Neon|Ride"] = 18.47, ["Neon|Fly|Ride"] = 67.38, ["Mega"] = 17.07, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 103.36}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 5.25, ["Ride"] = 45.19, ["Neon"] = 18.38, ["Neon|Fly"] = 116.13, ["Neon|Ride"] = 45, ["Neon|Fly|Ride"] = 125.58, ["Mega"] = 110.25, ["Mega|Ride"] = 152.97, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1430.63, ["Ride"] = 1678.66, ["Fly|Ride"] = 1640.63, ["Neon"] = 6810.58, ["Neon|Fly|Ride"] = 5307.88, ["Mega"] = 18303.41, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 448.88, ["Fly"] = 602.33, ["Ride"] = 511.88, ["Fly|Ride"] = 595.41, ["Neon|Ride"] = 2085.03, ["Neon|Fly|Ride"] = 1864.8, ["Mega"] = 13846.61, ["Mega|Fly|Ride"] = 5813.07}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 275.63, ["Fly"] = 390.56, ["Ride"] = 320.17, ["Fly|Ride"] = 409.5, ["Neon"] = 738.54, ["Neon|Ride"] = 748.12, ["Neon|Fly|Ride"] = 738.94, ["Mega|Fly|Ride"] = 2769.34}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 210, ["Fly"] = 308.13, ["Ride"] = 271.05, ["Fly|Ride"] = 333.38, ["Neon"] = 741.82, ["Neon|Fly"] = 3077.34, ["Neon|Ride"] = 630, ["Neon|Fly|Ride"] = 682.5, ["Mega|Fly|Ride"] = 2748.16}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 39.35, ["Ride"] = 16.31, ["Fly|Ride"] = 42.58, ["Neon"] = 3.93, ["Neon|Fly"] = 154.76, ["Neon|Ride"] = 42.58, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 32.82, ["Mega|Ride"] = 63.87, ["Mega|Fly|Ride"] = 181.98}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 142.62, ["Fly"] = 398.02, ["Ride"] = 196.88, ["Fly|Ride"] = 236.25, ["Neon"] = 717.25, ["Neon|Ride"] = 628.69, ["Neon|Fly|Ride"] = 640.5, ["Mega"] = 2625.27, ["Mega|Ride"] = 2268.78, ["Mega|Fly|Ride"] = 2130.19}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 23.09, ["Fly|Ride"] = 77.34, ["Neon"] = 11.82, ["Neon|Ride"] = 33, ["Neon|Fly|Ride"] = 113.88, ["Mega"] = 41.35, ["Mega|Ride"] = 70.26, ["Mega|Fly|Ride"] = 217.23}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 15.98, ["Ride"] = 15.98, ["Fly|Ride"] = 35.95, ["Neon"] = 4.64, ["Neon|Ride"] = 31.18, ["Neon|Fly|Ride"] = 692.34, ["Mega"] = 142.62, ["Mega|Ride"] = 136.23, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Neon"] = 3.91, ["Neon|Ride"] = 86.63, ["Mega"] = 23.63, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 50.04, ["Ride"] = 65.63, ["Fly|Ride"] = 369.28, ["Neon"] = 242.65, ["Neon|Ride"] = 420, ["Mega"] = 461.56, ["Mega|Ride"] = 775.41, ["Mega|Fly|Ride"] = 935.4}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.58, ["Ride"] = 29.54, ["Neon"] = 28.6, ["Neon|Fly|Ride"] = 284.15, ["Mega"] = 139.41, ["Mega|Ride"] = 284.15}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 3.68, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 170.79, ["Mega"] = 17.33, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 19.17, ["Fly|Ride"] = 57.39, ["Neon"] = 6.36, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 24.45, ["Neon|Fly|Ride"] = 62.03, ["Mega"] = 49.88, ["Mega|Fly"] = 100.05, ["Mega|Ride"] = 62.47, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 2.1, ["Fly"] = 57.47, ["Ride"] = 20.79, ["Fly|Ride"] = 55.26, ["Neon"] = 26.81, ["Neon|Fly"] = 42.58, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 284.15}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 9.17, ["Ride"] = 52.41, ["Neon"] = 115.75, ["Mega"] = 391.62, ["Mega|Ride"] = 340.55}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 25.56, ["Fly|Ride"] = 52.5, ["Neon"] = 27.68, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 692.34, ["Mega"] = 262.5, ["Mega|Ride"] = 459.38}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 20.22, ["Fly|Ride"] = 84, ["Neon"] = 3.92, ["Neon|Ride"] = 25.23, ["Neon|Fly|Ride"] = 57.47, ["Mega"] = 38.06, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 141.75, ["Fly"] = 196.88, ["Ride"] = 144.38, ["Fly|Ride"] = 212.84, ["Neon"] = 722.09, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 835.41, ["Neon|Fly|Ride"] = 1255.71, ["Mega"] = 8513.23, ["Mega|Fly|Ride"] = 2270.63}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 15.74, ["Fly|Ride"] = 51.19, ["Neon"] = 3.94, ["Neon|Ride"] = 15.91, ["Neon|Fly|Ride"] = 53.29, ["Mega"] = 21.31, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 82.82}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 4.27, ["Ride"] = 57.75, ["Neon"] = 51.19, ["Neon|Ride"] = 104.41, ["Mega"] = 229.69, ["Mega|Ride"] = 300.24, ["Mega|Fly|Ride"] = 635.25}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 23.14, ["Ride"] = 45.94, ["Fly|Ride"] = 170.63, ["Neon"] = 184.64, ["Neon|Ride"] = 230.78, ["Neon|Fly|Ride"] = 431.57, ["Mega"] = 685.13, ["Mega|Ride"] = 726.96, ["Mega|Fly|Ride"] = 709.8}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 161.44, ["Ride"] = 196.88, ["Fly|Ride"] = 313.93, ["Neon"] = 880.69, ["Neon|Ride"] = 695.63, ["Neon|Fly|Ride"] = 719.25, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 10.28, ["Neon"] = 111.57, ["Neon|Ride"] = 79.83, ["Mega"] = 286.79, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 446.57}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 14.42, ["Ride"] = 114.58, ["Fly|Ride"] = 425.67, ["Neon"] = 142.7, ["Neon|Ride"] = 244.77, ["Neon|Fly|Ride"] = 231, ["Mega"] = 525, ["Mega|Ride"] = 636.38, ["Mega|Fly|Ride"] = 551.24}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 892.5, ["Fly"] = 1439.82, ["Ride"] = 916.13, ["Fly|Ride"] = 1023.75, ["Neon|Ride"] = 4256.62, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 10742.82}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 8.53, ["Fly"] = 27.71, ["Ride"] = 20.24, ["Fly|Ride"] = 42, ["Neon"] = 20.88, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.33, ["Neon|Fly|Ride"] = 183.05, ["Mega"] = 302.54, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 533.4}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.93, ["Fly"] = 39.38, ["Ride"] = 53.1, ["Neon"] = 31.5, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 154.63, ["Mega|Ride"] = 170.28, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Fly"] = 49.64, ["Ride"] = 19.17, ["Fly|Ride"] = 942.38, ["Neon"] = 7.88, ["Neon|Ride"] = 36.74, ["Neon|Fly|Ride"] = 198.65, ["Mega"] = 131.25, ["Mega|Ride"] = 127.72, ["Mega|Fly|Ride"] = 200.8}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 11.82, ["Fly"] = 44.45, ["Ride"] = 36.98, ["Fly|Ride"] = 96.91, ["Neon"] = 69.25, ["Neon|Ride"] = 91.35, ["Neon|Fly|Ride"] = 199.5, ["Mega"] = 341.25, ["Mega|Ride"] = 369.26, ["Mega|Fly|Ride"] = 459.25}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 21, ["Fly|Ride"] = 45.77, ["Neon"] = 27.57, ["Neon|Fly"] = 64.63, ["Neon|Ride"] = 23.13, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 267.12, ["Mega|Fly"] = 157.61, ["Mega|Ride"] = 250.19, ["Mega|Fly|Ride"] = 179.84}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 19.18, ["Neon"] = 8.53, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 31.27, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 55.94, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 159.45, ["Ride"] = 205.43, ["Fly|Ride"] = 383.12, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1166.32, ["Mega|Fly|Ride"] = 2979.63}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 40.45, ["Fly|Ride"] = 52.5, ["Neon"] = 11.54, ["Neon|Fly"] = 77.33, ["Neon|Ride"] = 31.18, ["Neon|Fly|Ride"] = 100.05, ["Mega"] = 44.87, ["Mega|Ride"] = 101.56, ["Mega|Fly|Ride"] = 197.98}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 2.1, ["Fly"] = 42.58, ["Neon"] = 59.07, ["Neon|Ride"] = 72.19, ["Mega"] = 169.32, ["Mega|Ride"] = 130.9}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 4.27, ["Fly"] = 36.9, ["Ride"] = 18.38, ["Neon"] = 14.44, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 91.88, ["Mega|Ride"] = 190.98, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 85.32, ["Fly"] = 252, ["Ride"] = 144.38, ["Fly|Ride"] = 299.25, ["Neon"] = 408.49, ["Neon|Ride"] = 508.78, ["Neon|Fly|Ride"] = 635.92, ["Mega"] = 2660.39, ["Mega|Ride"] = 1680, ["Mega|Fly|Ride"] = 1785}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 23.63, ["Fly"] = 39.38, ["Ride"] = 48.91, ["Fly|Ride"] = 142.62, ["Neon"] = 89.25, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 616.19, ["Mega|Ride"] = 566.56, ["Mega|Fly|Ride"] = 686.25}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 28.74, ["Ride"] = 164.07, ["Neon"] = 100.8, ["Neon|Ride"] = 113.67, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 393.75, ["Mega|Ride"] = 429.87, ["Mega|Fly|Ride"] = 457.42}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Mega"] = 23.16, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 53.62, ["Fly"] = 94.49, ["Ride"] = 81.38, ["Fly|Ride"] = 156.19, ["Neon"] = 273, ["Neon|Fly"] = 262.49, ["Neon|Ride"] = 220.49, ["Neon|Fly|Ride"] = 288.75, ["Mega|Fly|Ride"] = 979.04}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.28, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 588, ["Mega"] = 53.23}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 11.82, ["Fly"] = 142.62, ["Ride"] = 25.56, ["Fly|Ride"] = 73.87, ["Neon"] = 32.82, ["Neon|Ride"] = 62.33, ["Neon|Fly|Ride"] = 191.57, ["Mega"] = 284.15, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 378.67}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 51.19, ["Ride"] = 68.25, ["Fly|Ride"] = 131.25, ["Neon"] = 212.84, ["Neon|Ride"] = 314.22, ["Neon|Fly|Ride"] = 383.12, ["Mega|Fly|Ride"] = 945}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 15.51, ["Ride"] = 14.12, ["Fly|Ride"] = 47.24, ["Neon"] = 2.1, ["Neon|Fly"] = 27.55, ["Neon|Ride"] = 15.96, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 15.72, ["Mega|Ride"] = 36.2, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 23.09, ["Fly|Ride"] = 1345.32, ["Neon"] = 14.44, ["Neon|Ride"] = 92.32, ["Neon|Fly|Ride"] = 134.1, ["Mega"] = 126.77, ["Mega|Ride"] = 203.26, ["Mega|Fly|Ride"] = 239.09}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 14.44, ["Ride"] = 39.38, ["Neon"] = 85.32, ["Neon|Ride"] = 157.52, ["Neon|Fly|Ride"] = 323.12, ["Mega"] = 416.47, ["Mega|Ride"] = 369.32, ["Mega|Fly|Ride"] = 601.43}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 17.97, ["Fly|Ride"] = 212.84, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 77.84, ["Mega"] = 13.13, ["Mega|Ride"] = 86.56, ["Mega|Fly|Ride"] = 331.42}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.94, ["Fly"] = 210, ["Ride"] = 19.94, ["Fly|Ride"] = 78.75, ["Neon"] = 17.84, ["Neon|Ride"] = 62.47, ["Neon|Fly|Ride"] = 284.15, ["Mega"] = 262.5, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 311.57, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 15.98, ["Ride"] = 27.67, ["Fly|Ride"] = 77.33, ["Neon"] = 46.17, ["Neon|Ride"] = 83.03, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 769.65}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.93, ["Ride"] = 42.58, ["Fly|Ride"] = 77.7, ["Neon"] = 19.18, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 45.77, ["Mega"] = 91.88, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 242.45}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 10.4, ["Fly"] = 2128.31, ["Ride"] = 141.75, ["Fly|Ride"] = 398.02, ["Neon"] = 35.44, ["Neon|Ride"] = 120.39, ["Neon|Fly|Ride"] = 6153.67, ["Mega"] = 311.31, ["Mega|Ride"] = 353.31, ["Mega|Fly|Ride"] = 383.33}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.63, ["Ride"] = 18.24, ["Fly|Ride"] = 126.34, ["Neon"] = 3.89, ["Neon|Ride"] = 39.38, ["Mega"] = 71.31, ["Mega|Ride"] = 87.28, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 3.94, ["Mega"] = 21.62, ["Mega|Ride"] = 171.94, ["Mega|Fly|Ride"] = 425.67}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 23.62}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 52.5, ["Fly"] = 78.75, ["Ride"] = 70.32, ["Fly|Ride"] = 113.88, ["Neon"] = 1050, ["Neon|Ride"] = 125.14, ["Neon|Fly|Ride"] = 1064.17, ["Mega|Ride"] = 1135.47, ["Mega|Fly|Ride"] = 880.07}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.59, ["Neon"] = 2.63, ["Neon|Ride"] = 52.5, ["Mega"] = 26.25, ["Mega|Ride"] = 91.18, ["Mega|Fly|Ride"] = 319.26}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 523.69, ["Ride"] = 646.25, ["Fly|Ride"] = 589.32, ["Neon"] = 4256.62, ["Neon|Ride"] = 1702.65, ["Mega"] = 17026.43, ["Mega|Fly|Ride"] = 5840.63}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 2.1, ["Fly"] = 49.88, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon"] = 24.44, ["Neon|Ride"] = 31.18, ["Neon|Fly|Ride"] = 77.33, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 17.33, ["Fly|Ride"] = 59.61, ["Neon"] = 15.74, ["Neon|Ride"] = 27.06, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 127.32, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 261.79}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 19.14, ["Ride"] = 59.07, ["Fly|Ride"] = 106.32, ["Neon"] = 76.92, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 199.02, ["Mega"] = 480.02, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 4.27, ["Fly"] = 34.08, ["Ride"] = 28.74, ["Fly|Ride"] = 131.25, ["Neon"] = 13.13, ["Mega"] = 65.63, ["Mega|Ride"] = 177.72, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 7.09, ["Ride"] = 59.07, ["Fly|Ride"] = 157.5, ["Neon"] = 38.33, ["Neon|Fly"] = 28237.26, ["Neon|Ride"] = 86.18, ["Neon|Fly|Ride"] = 546.98, ["Mega"] = 313.93, ["Mega|Ride"] = 441.65, ["Mega|Fly|Ride"] = 486.29}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 6.57, ["Fly"] = 105, ["Ride"] = 23.42, ["Fly|Ride"] = 59.07, ["Neon"] = 14.43, ["Neon|Ride"] = 77.33, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 141.75, ["Mega|Fly"] = 491.66, ["Mega|Ride"] = 212.84, ["Mega|Fly|Ride"] = 317.63}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 11.72, ["Fly|Ride"] = 34.13, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 15.96, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 11.8, ["Mega|Fly"] = 62.33, ["Mega|Ride"] = 42.58, ["Mega|Fly|Ride"] = 127.72}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 3.89, ["Fly"] = 52.5, ["Ride"] = 52.5, ["Fly|Ride"] = 157.94, ["Neon"] = 44.63, ["Neon|Fly"] = 385.41, ["Neon|Ride"] = 62.79, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 461.56, ["Mega|Ride"] = 308.11, ["Mega|Fly|Ride"] = 313.68}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 262.5, ["Ride"] = 257.25, ["Neon"] = 1480.5, ["Neon|Ride"] = 1419.59, ["Neon|Fly|Ride"] = 1508.14, ["Mega|Fly|Ride"] = 4041.95}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 85.32, ["Ride"] = 91.88, ["Fly|Ride"] = 7803.43, ["Neon"] = 380.63, ["Neon|Ride"] = 800.81, ["Neon|Fly|Ride"] = 624.67, ["Mega"] = 1845.25, ["Mega|Ride"] = 1845.25, ["Mega|Fly|Ride"] = 1843.12}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.4, ["Ride"] = 17.05, ["Fly|Ride"] = 39.37, ["Neon"] = 13.13, ["Neon|Ride"] = 23.09, ["Neon|Fly|Ride"] = 65.63, ["Mega|Fly"] = 211.78, ["Mega|Ride"] = 154.63, ["Mega|Fly|Ride"] = 142.62}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 15.98, ["Ride"] = 14.12, ["Fly|Ride"] = 37.91, ["Neon"] = 3.82, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 21.3, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 55.3, ["Mega|Fly"] = 154.63, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 149.49}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.23, ["Ride"] = 18.88, ["Fly|Ride"] = 98.44, ["Neon"] = 24.49, ["Mega"] = 105, ["Mega|Ride"] = 105}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 210, ["Fly"] = 300.06, ["Ride"] = 262.5, ["Fly|Ride"] = 284.15, ["Neon"] = 1384.64, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 1419.59, ["Mega|Fly|Ride"] = 4682.27}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Ride"] = 15.75, ["Fly|Ride"] = 41.56, ["Neon"] = 13.12, ["Neon|Fly"] = 154.63, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 46.25, ["Mega"] = 200.8, ["Mega|Ride"] = 227.74, ["Mega|Fly|Ride"] = 246.94}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 2.1, ["Ride"] = 108.49, ["Fly|Ride"] = 212.84, ["Neon"] = 15.75, ["Neon|Ride"] = 56.7, ["Mega"] = 108.52, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 212.84}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 75.48, ["Neon"] = 2.97, ["Neon|Ride"] = 65.63, ["Mega"] = 42.58, ["Mega|Ride"] = 63.87, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 8.91, ["Fly"] = 54.95, ["Ride"] = 23.09, ["Fly|Ride"] = 59.07, ["Neon"] = 62.33, ["Neon|Fly"] = 83.03, ["Neon|Ride"] = 103.87, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 508.88, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 616.19}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 45.93, ["Ride"] = 78.75, ["Fly|Ride"] = 210, ["Neon"] = 109.62, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 308.44, ["Mega"] = 392.44, ["Mega|Fly"] = 2234.73, ["Mega|Ride"] = 423.94, ["Mega|Fly|Ride"] = 576.19}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 21.3, ["Fly"] = 154.66, ["Ride"] = 48.97, ["Fly|Ride"] = 85.15, ["Neon"] = 136.58, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 164.59, ["Mega"] = 983.29, ["Mega|Ride"] = 600.03, ["Mega|Fly|Ride"] = 546}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 51.45, ["Neon"] = 2.1, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 17.35, ["Neon|Fly|Ride"] = 37.26, ["Mega"] = 12.71, ["Mega|Ride"] = 33.66, ["Mega|Fly|Ride"] = 92.6}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 175.35, ["Fly"] = 196.87, ["Ride"] = 189, ["Fly|Ride"] = 210, ["Neon"] = 733, ["Neon|Ride"] = 827.31, ["Neon|Fly|Ride"] = 616.88, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 7.87, ["Fly"] = 210, ["Ride"] = 39.38, ["Fly|Ride"] = 105.36, ["Neon"] = 71.7, ["Neon|Ride"] = 100.05, ["Mega"] = 708.74, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 478.48}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 57.75, ["Neon"] = 5.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 61.68, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 149.3}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.74, ["Ride"] = 17.07, ["Fly|Ride"] = 42.47, ["Neon"] = 2.1, ["Neon|Ride"] = 23.61, ["Neon|Fly|Ride"] = 59.16, ["Mega"] = 15.73, ["Mega|Fly"] = 113.88, ["Mega|Ride"] = 37.27, ["Mega|Fly|Ride"] = 105.02}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 3.94, ["Ride"] = 27.57, ["Fly|Ride"] = 100.05, ["Neon"] = 17.05, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 159.26, ["Mega"] = 91.88, ["Mega|Ride"] = 161.78, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 11.82, ["Fly"] = 21, ["Ride"] = 22.32, ["Fly|Ride"] = 57.38, ["Neon"] = 36.93, ["Neon|Ride"] = 44.19, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 261.44, ["Mega|Ride"] = 370.1, ["Mega|Fly|Ride"] = 346.85}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.57, ["Neon"] = 35.44, ["Neon|Ride"] = 123.47, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 227.74, ["Mega|Ride"] = 213.03, ["Mega|Fly|Ride"] = 358.39}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 72.59, ["Mega"] = 19.69, ["Mega|Ride"] = 85.15, ["Mega|Fly|Ride"] = 199.02}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 13.86, ["Ride"] = 21.84, ["Fly|Ride"] = 95.79, ["Neon"] = 15.98, ["Neon|Fly"] = 102.27, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 115.4, ["Mega"] = 78.75, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 266.05}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 28.74, ["Neon"] = 3.87, ["Neon|Ride"] = 53.82, ["Mega"] = 23.42, ["Mega|Ride"] = 38.04, ["Mega|Fly|Ride"] = 154.61}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 24.94, ["Fly|Ride"] = 2838.1, ["Neon"] = 3.94, ["Neon|Ride"] = 18.32, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 27.57, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 113.88}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1347.23, ["Ride"] = 1574.96, ["Fly|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 4986.19, ["Mega|Fly|Ride"] = 14673.75}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.05, ["Fly|Ride"] = 57.47, ["Neon"] = 17.07, ["Neon|Fly"] = 35.44, ["Neon|Ride"] = 41.52, ["Neon|Fly|Ride"] = 85.15, ["Mega"] = 154.63, ["Mega|Ride"] = 142.62, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 57.75, ["Neon"] = 3.92, ["Neon|Ride"] = 69.25, ["Mega"] = 27.68, ["Mega|Fly"] = 212.63, ["Mega|Ride"] = 149.14, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 6.57, ["Ride"] = 19.69, ["Fly|Ride"] = 39.38, ["Neon"] = 36.2, ["Neon|Ride"] = 43.4, ["Neon|Fly|Ride"] = 84, ["Mega|Ride"] = 228.38, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 85.05, ["Ride"] = 15.41, ["Fly|Ride"] = 42.47, ["Neon"] = 4.33, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 20.55, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 45.71, ["Mega|Ride"] = 87.7, ["Mega|Fly|Ride"] = 142.62}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 62.99, ["Fly"] = 142.62, ["Ride"] = 122.39, ["Fly|Ride"] = 369.25, ["Neon"] = 252.72, ["Neon|Ride"] = 341.25, ["Mega"] = 1047.14, ["Mega|Ride"] = 774.38, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Ride"] = 19.18, ["Neon"] = 8.53, ["Neon|Ride"] = 34.08, ["Mega"] = 45.91, ["Mega|Ride"] = 112.88, ["Mega|Fly|Ride"] = 245.93}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 72.76, ["Ride"] = 20.79, ["Fly|Ride"] = 57.52, ["Neon"] = 9.16, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 98.44, ["Mega|Ride"] = 126.66, ["Mega|Fly|Ride"] = 133.88}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 131.24, ["Fly|Ride"] = 65.63, ["Neon"] = 8.43, ["Neon|Fly"] = 62.33, ["Neon|Fly|Ride"] = 105.36, ["Mega"] = 92.32, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 18.47, ["Fly|Ride"] = 52.5, ["Neon"] = 3.92, ["Neon|Ride"] = 21.94, ["Neon|Fly|Ride"] = 65.58, ["Mega"] = 36.74, ["Mega|Fly"] = 422.63, ["Mega|Ride"] = 40.94, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 32.82, ["Fly"] = 21, ["Ride"] = 14.44, ["Fly|Ride"] = 49.58, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 105, ["Mega"] = 377.78, ["Mega|Ride"] = 411.84, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 853.13, ["Ride"] = 892.5, ["Fly|Ride"] = 947.63, ["Neon"] = 2100, ["Neon|Ride"] = 2034.38, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 7094.71, ["Mega|Fly|Ride"] = 5776.32}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 16.86, ["Ride"] = 15.75, ["Fly|Ride"] = 142.62, ["Neon"] = 5.73, ["Neon|Fly"] = 37.26, ["Neon|Ride"] = 15.98, ["Neon|Fly|Ride"] = 57.47, ["Mega"] = 29.54, ["Mega|Ride"] = 50.77, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 15.75, ["Fly|Ride"] = 116.82, ["Neon"] = 308.1, ["Neon|Ride"] = 142.62, ["Neon|Fly|Ride"] = 184.64, ["Mega"] = 251.63, ["Mega|Ride"] = 203.75, ["Mega|Fly|Ride"] = 400}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 65.63, ["Fly"] = 104.05, ["Ride"] = 64.26, ["Fly|Ride"] = 135.23, ["Neon"] = 262.5, ["Neon|Ride"] = 386.55, ["Neon|Fly|Ride"] = 423.55, ["Mega"] = 2923.96, ["Mega|Fly|Ride"] = 1845.25}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 56.6, ["Fly"] = 113.88, ["Ride"] = 308.13, ["Fly|Ride"] = 98.44, ["Neon"] = 122.07, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 902.35, ["Mega"] = 846.97, ["Mega|Ride"] = 744.92, ["Mega|Fly|Ride"] = 732}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 9.97, ["Ride"] = 23.42, ["Fly|Ride"] = 142.37, ["Neon"] = 39.38, ["Neon|Ride"] = 51.48, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 355.69, ["Mega|Ride"] = 337.84, ["Mega|Fly|Ride"] = 441.65}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 13.13, ["Fly"] = 70.25, ["Ride"] = 32.82, ["Fly|Ride"] = 69.26, ["Neon"] = 91.53, ["Neon|Ride"] = 257.38, ["Neon|Fly|Ride"] = 213.03, ["Mega"] = 279.24, ["Mega|Ride"] = 305.42, ["Mega|Fly|Ride"] = 461.56}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 39.38, ["Fly"] = 31.94, ["Neon"] = 227.07, ["Neon|Ride"] = 280.67, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 638.03, ["Mega|Ride"] = 778.28, ["Mega|Fly|Ride"] = 659.78}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 6.57}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 4.59, ["Ride"] = 20.79, ["Neon"] = 50.04, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 157.5, ["Mega|Ride"] = 203.98, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 6.4, ["Ride"] = 30.01, ["Neon"] = 26.25, ["Mega"] = 706.7, ["Mega|Fly|Ride"] = 794.93}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 31.46, ["Fly"] = 106.41, ["Ride"] = 28.74, ["Fly|Ride"] = 91.88, ["Neon"] = 154.63, ["Neon|Ride"] = 142.62, ["Neon|Fly|Ride"] = 242.65, ["Mega|Ride"] = 582.75, ["Mega|Fly|Ride"] = 494.82}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 5.25, ["Fly"] = 15.74, ["Ride"] = 16.65, ["Fly|Ride"] = 40.45, ["Neon"] = 12.74, ["Neon|Fly"] = 26.85, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 284.15, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.78, ["Fly"] = 212.84, ["Ride"] = 22.32, ["Fly|Ride"] = 154.63, ["Neon"] = 15.98, ["Neon|Ride"] = 42, ["Mega"] = 85.15, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 206.61}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 27.57, ["Mega|Ride"] = 136.23}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 86.63, ["Ride"] = 53.82, ["Fly|Ride"] = 96.91, ["Neon"] = 118.13, ["Neon|Ride"] = 118.01, ["Neon|Fly|Ride"] = 196.88, ["Mega|Ride"] = 546.98, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 131.24, ["Ride"] = 23.13, ["Neon"] = 15.75, ["Neon|Fly"] = 145.69, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 71.31, ["Mega|Ride"] = 170.63}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 8.28, ["Ride"] = 41.52, ["Neon"] = 39.38, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 297.97, ["Mega"] = 295.32, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 389.76}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 44.63, ["Neon"] = 27.68, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 57.52, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.94, ["Fly"] = 52.5, ["Ride"] = 16.85, ["Fly|Ride"] = 52.5, ["Neon"] = 57, ["Neon|Ride"] = 71.31, ["Neon|Fly|Ride"] = 260.79, ["Mega"] = 210, ["Mega|Ride"] = 191.57, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.63, ["Ride"] = 26.25, ["Neon"] = 15.74, ["Neon|Ride"] = 111.57, ["Mega"] = 180.7, ["Mega|Ride"] = 261.85, ["Mega|Fly|Ride"] = 308.11}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 23.61, ["Ride"] = 65.8, ["Neon"] = 162, ["Neon|Ride"] = 178.5, ["Mega"] = 653.4, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 751.3}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 11.68, ["Ride"] = 19.69, ["Neon"] = 57.52, ["Neon|Ride"] = 197.94, ["Mega"] = 993.92, ["Mega|Ride"] = 708.75}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 4.64, ["Neon"] = 137.82, ["Mega"] = 334.69, ["Mega|Ride"] = 451.7, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 17.07, ["Ride"] = 105, ["Fly|Ride"] = 210, ["Neon"] = 461.55, ["Neon|Ride"] = 787.5, ["Mega"] = 453.7, ["Mega|Ride"] = 531.41, ["Mega|Fly|Ride"] = 695.97}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.15, ["Ride"] = 127.41, ["Neon"] = 11.59, ["Mega"] = 616.19, ["Mega|Ride"] = 398.02}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.05, ["Fly|Ride"] = 39.37, ["Neon"] = 3.82, ["Neon|Fly"] = 37.26, ["Neon|Ride"] = 35.79, ["Neon|Fly|Ride"] = 137.81, ["Mega"] = 40.69, ["Mega|Ride"] = 61.95, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Fly|Ride"] = 65.63, ["Neon"] = 16.72, ["Neon|Ride"] = 45.02, ["Neon|Fly|Ride"] = 308.11, ["Mega"] = 133.46, ["Mega|Ride"] = 130.18, ["Mega|Fly|Ride"] = 266.23}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 16.42, ["Fly|Ride"] = 56.44, ["Neon"] = 3.93, ["Neon|Ride"] = 22.88, ["Neon|Fly|Ride"] = 105, ["Mega"] = 26.77, ["Mega|Ride"] = 53.82, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Fly"] = 100.05, ["Ride"] = 21, ["Fly|Ride"] = 118.13, ["Neon"] = 14.44, ["Neon|Ride"] = 113.96, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 100.05, ["Mega|Ride"] = 231, ["Mega|Fly|Ride"] = 299.91}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.63, ["Ride"] = 19.5, ["Fly|Ride"] = 141.75, ["Neon"] = 34.28, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 211.78, ["Mega"] = 461.56, ["Mega|Fly|Ride"] = 935.4}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 5.25, ["Ride"] = 23.13, ["Fly|Ride"] = 62.51, ["Neon"] = 17.35, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.59, ["Mega|Ride"] = 353.07, ["Mega|Fly|Ride"] = 342.08}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 17.28, ["Fly|Ride"] = 45.07, ["Neon"] = 17.33, ["Neon|Ride"] = 34.07, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 166.69, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.92, ["Ride"] = 40.4, ["Fly|Ride"] = 84, ["Neon"] = 8.81, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 74.82, ["Neon|Fly|Ride"] = 127.72, ["Mega"] = 55.06, ["Mega|Fly"] = 355.44, ["Mega|Ride"] = 90.57, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 4.27, ["Ride"] = 75.57, ["Fly|Ride"] = 525, ["Neon"] = 52.5, ["Neon|Ride"] = 85.15, ["Neon|Fly|Ride"] = 566.14, ["Mega"] = 275.61, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 49.88, ["Ride"] = 76.73, ["Fly|Ride"] = 132.57, ["Neon"] = 209.99, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 315, ["Mega"] = 1135.47, ["Mega|Ride"] = 826.88, ["Mega|Fly|Ride"] = 889.88}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 28.74, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 31.92, ["Neon|Fly|Ride"] = 85.15, ["Mega"] = 20.83, ["Mega|Fly"] = 85.15, ["Mega|Ride"] = 35.79, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 10.48, ["Neon"] = 70.46, ["Neon|Fly|Ride"] = 105, ["Mega"] = 520.42, ["Mega|Ride"] = 461.56, ["Mega|Fly|Ride"] = 1263.17}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 44.6, ["Ride"] = 78.75, ["Fly|Ride"] = 1041.81, ["Neon"] = 190.31, ["Neon|Ride"] = 356.51, ["Neon|Fly|Ride"] = 744.92, ["Mega|Ride"] = 1035.09, ["Mega|Fly|Ride"] = 1111.34}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 11.55, ["Fly"] = 190.32, ["Ride"] = 28.88, ["Fly|Ride"] = 89.25, ["Neon"] = 36.75, ["Neon|Ride"] = 52.5, ["Mega"] = 156.18, ["Mega|Ride"] = 170.62, ["Mega|Fly|Ride"] = 313.93}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 18, ["Fly|Ride"] = 85.15, ["Neon"] = 3.83, ["Neon|Fly"] = 24.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 26.25, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 31.18, ["Ride"] = 15.96, ["Fly|Ride"] = 48.99, ["Neon"] = 15.98, ["Neon|Fly"] = 71.31, ["Neon|Ride"] = 23.16, ["Neon|Fly|Ride"] = 78.75, ["Mega|Ride"] = 106.42, ["Mega|Fly|Ride"] = 225.8}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 14.7, ["Ride"] = 13.12, ["Fly|Ride"] = 43.19, ["Neon"] = 2.1, ["Neon|Fly"] = 15.94, ["Neon|Ride"] = 19.18, ["Neon|Fly|Ride"] = 36.75, ["Mega"] = 20.48, ["Mega|Ride"] = 69.57}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 15.98, ["Fly|Ride"] = 93.19, ["Neon"] = 2.63, ["Neon|Fly"] = 42.02, ["Neon|Ride"] = 27.03, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 28.88, ["Mega|Fly"] = 168, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.58, ["Neon"] = 2.1, ["Neon|Ride"] = 42.58, ["Mega"] = 17.07, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 3.89, ["Ride"] = 105, ["Fly|Ride"] = 361.82, ["Neon"] = 39.38, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 638.51, ["Mega"] = 174.57, ["Mega|Fly|Ride"] = 902.35}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 7.87, ["Ride"] = 50.38, ["Fly|Ride"] = 155.8, ["Neon"] = 40.25, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 423.97, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 425.67}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 8.53, ["Fly"] = 17.07, ["Ride"] = 17.99, ["Fly|Ride"] = 71.31, ["Neon"] = 32.8, ["Neon|Fly"] = 105, ["Neon|Ride"] = 32.79, ["Neon|Fly|Ride"] = 111.57, ["Mega|Ride"] = 283.7, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 77.18, ["Ride"] = 100.05, ["Fly|Ride"] = 184.86, ["Neon"] = 284.15, ["Neon|Ride"] = 526.77, ["Mega"] = 1318.5, ["Mega|Ride"] = 2021.9, ["Mega|Fly|Ride"] = 1752.68}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 9.19, ["Fly"] = 77.34, ["Ride"] = 65.63, ["Fly|Ride"] = 151.18, ["Neon"] = 77.33, ["Mega"] = 539.17, ["Mega|Fly"] = 653.4, ["Mega|Ride"] = 567.67}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 24.5, ["Ride"] = 19.69, ["Fly|Ride"] = 57.47, ["Neon"] = 2.63, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 18.9, ["Neon|Fly|Ride"] = 59.61, ["Mega|Ride"] = 78.75}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 15.42, ["Ride"] = 15.75, ["Fly|Ride"] = 32.65, ["Neon"] = 3.93, ["Neon|Fly"] = 23.37, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 45.77, ["Mega"] = 27.86, ["Mega|Fly"] = 142.62, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 89.25}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 353.07, ["Ride"] = 372.67, ["Fly|Ride"] = 456.74, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 6953.17}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 7.18, ["Ride"] = 26.23, ["Neon"] = 36.2, ["Neon|Ride"] = 293.09, ["Mega"] = 379.32, ["Mega|Ride"] = 308.11, ["Mega|Fly|Ride"] = 505.49}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.74, ["Fly|Ride"] = 52.5, ["Neon"] = 3.89, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 36.75, ["Mega|Ride"] = 48.88, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 59.17, ["Ride"] = 105, ["Fly|Ride"] = 253.32, ["Neon"] = 196.88, ["Neon|Ride"] = 211.82, ["Neon|Fly|Ride"] = 533.51, ["Mega"] = 807.71, ["Mega|Ride"] = 813.03, ["Mega|Fly|Ride"] = 812.02}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 21.25, ["Ride"] = 15.98, ["Fly|Ride"] = 44.63, ["Neon"] = 13.13, ["Neon|Fly"] = 42.58, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 78.75, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 330.54}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly"] = 42.58, ["Fly|Ride"] = 154.63, ["Neon"] = 2.1, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 270.88, ["Mega"] = 14.44, ["Mega|Ride"] = 131.97, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 36.75, ["Ride"] = 59.07, ["Fly|Ride"] = 109.62, ["Neon"] = 154.88, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1077.74, ["Mega|Ride"] = 851.33, ["Mega|Fly|Ride"] = 923.12}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 28.74, ["Neon"] = 5.25, ["Neon|Ride"] = 21, ["Mega"] = 51, ["Mega|Ride"] = 65.58, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 39.09, ["Ride"] = 49.43, ["Fly|Ride"] = 198.19, ["Neon"] = 398.29, ["Neon|Ride"] = 308.1, ["Mega|Ride"] = 1702.65, ["Mega|Fly|Ride"] = 1075.44}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.63, ["Ride"] = 51.19, ["Neon"] = 36.74, ["Neon|Ride"] = 421.32, ["Mega"] = 190.98, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 521.56}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 71.31, ["Ride"] = 18.94, ["Neon"] = 10.5, ["Neon|Ride"] = 92.32, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 62.33, ["Mega|Ride"] = 569.63, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 17.35, ["Ride"] = 69.88, ["Fly|Ride"] = 393.75, ["Neon"] = 136.6, ["Neon|Ride"] = 196.88, ["Mega"] = 787.5, ["Mega|Ride"] = 2605.32, ["Mega|Fly|Ride"] = 1121.64}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 25.14, ["Ride"] = 18.1, ["Fly|Ride"] = 240.01, ["Neon"] = 3.93, ["Neon|Ride"] = 33.48, ["Neon|Fly|Ride"] = 168, ["Mega"] = 31.49, ["Mega|Ride"] = 73.48, ["Mega|Fly|Ride"] = 148.99}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 57.47, ["Ride"] = 24.15, ["Fly|Ride"] = 39.38, ["Neon"] = 5.25, ["Neon|Ride"] = 65.63, ["Mega"] = 127.72}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 13.86, ["Ride"] = 25.98, ["Neon"] = 48.57, ["Neon|Ride"] = 72.42, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 321.83, ["Mega|Ride"] = 236.51, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 13, ["Ride"] = 60.38, ["Fly|Ride"] = 108.94, ["Neon"] = 94.5, ["Neon|Ride"] = 127.72, ["Neon|Fly|Ride"] = 257.35, ["Mega"] = 379.32, ["Mega|Ride"] = 423.55, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 52.5, ["Fly"] = 77.34, ["Ride"] = 36.75, ["Fly|Ride"] = 36.75, ["Neon"] = 55.13, ["Neon|Ride"] = 80.88, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 270.31, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 307.12}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 59.01, ["Fly"] = 196.88, ["Ride"] = 105, ["Fly|Ride"] = 142.62, ["Neon"] = 230.78, ["Neon|Fly"] = 411.79, ["Neon|Ride"] = 263.92, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 1231.21, ["Mega|Ride"] = 1086.57, ["Mega|Fly|Ride"] = 1118.52}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.63, ["Ride"] = 23.63, ["Fly|Ride"] = 145.69, ["Neon"] = 9.19, ["Neon|Fly"] = 85.15, ["Neon|Ride"] = 28.74, ["Neon|Fly|Ride"] = 319.26, ["Mega"] = 77.32, ["Mega|Ride"] = 116.6, ["Mega|Fly|Ride"] = 198.19}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.89, ["Ride"] = 28.88, ["Fly|Ride"] = 85.15, ["Neon"] = 18.36, ["Neon|Ride"] = 71.14, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 284.15, ["Mega|Fly"] = 284.15, ["Mega|Ride"] = 154.63, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 7.35, ["Ride"] = 44.01, ["Fly|Ride"] = 157.5, ["Neon"] = 42.84, ["Neon|Ride"] = 62.79, ["Neon|Fly|Ride"] = 638.51, ["Mega|Ride"] = 334.26, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 10.66, ["Fly|Ride"] = 34.63, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 11.72, ["Neon|Fly|Ride"] = 46.17, ["Mega"] = 9.19, ["Mega|Fly"] = 77.33, ["Mega|Ride"] = 23.09, ["Mega|Fly|Ride"] = 76.17}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 55.13, ["Fly"] = 113.88, ["Ride"] = 131.25, ["Fly|Ride"] = 209.99, ["Neon"] = 246.94, ["Neon|Fly"] = 2412.45, ["Neon|Ride"] = 294, ["Neon|Fly|Ride"] = 525, ["Mega"] = 948.18, ["Mega|Ride"] = 708.75, ["Mega|Fly|Ride"] = 942.38}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 72.19, ["Neon"] = 9.24, ["Neon|Fly"] = 63.87, ["Neon|Ride"] = 185.18, ["Mega"] = 41.99, ["Mega|Fly"] = 113.88, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 17.05, ["Fly|Ride"] = 63.87, ["Neon"] = 24.94, ["Neon|Ride"] = 101.11, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 192.78, ["Mega|Fly|Ride"] = 215.79}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 68.25, ["Ride"] = 120.11, ["Neon"] = 224.44, ["Neon|Ride"] = 314.45, ["Neon|Fly|Ride"] = 320.24, ["Mega"] = 830.82, ["Mega|Ride"] = 936.92, ["Mega|Fly|Ride"] = 825.57}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 36.75, ["Neon"] = 5.23, ["Neon|Fly"] = 46.17, ["Neon|Ride"] = 1417.21, ["Neon|Fly|Ride"] = 147.71, ["Mega"] = 76.27, ["Mega|Ride"] = 82.64, ["Mega|Fly|Ride"] = 231.14}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 8.53}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 42.58, ["Ride"] = 22.28, ["Fly|Ride"] = 100.12, ["Neon"] = 3.94, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 31.92, ["Mega|Ride"] = 106.77, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 116.64, ["Ride"] = 157.5, ["Fly|Ride"] = 478.88, ["Neon"] = 504, ["Neon|Ride"] = 702.19, ["Mega|Ride"] = 2923.96, ["Mega|Fly|Ride"] = 2540.14}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.1, ["Ride"] = 196.88, ["Neon"] = 23.42, ["Neon|Ride"] = 61.64, ["Mega"] = 118.13, ["Mega|Fly|Ride"] = 359.7}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 212.84, ["Neon"] = 5.25, ["Neon|Ride"] = 27.67, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 24.94, ["Mega|Ride"] = 100.12, ["Mega|Fly|Ride"] = 227.74}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.29, ["Fly"] = 131.24, ["Ride"] = 30.61, ["Neon"] = 34.08, ["Neon|Ride"] = 57.47, ["Mega"] = 350.44, ["Mega|Ride"] = 390.56, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.86, ["Fly"] = 75.17, ["Ride"] = 24.67, ["Fly|Ride"] = 39.38, ["Neon"] = 72.19, ["Neon|Ride"] = 115.4, ["Neon|Fly|Ride"] = 210.72, ["Mega"] = 453.48, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 638.51}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 17.4, ["Ride"] = 51.19, ["Neon"] = 127.72, ["Neon|Ride"] = 120.75, ["Neon|Fly|Ride"] = 295.43, ["Mega"] = 498.75, ["Mega|Ride"] = 442.32, ["Mega|Fly|Ride"] = 568.28}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 118.01, ["Fly"] = 199.7, ["Ride"] = 160.79, ["Fly|Ride"] = 203.43, ["Neon"] = 459.38, ["Neon|Ride"] = 448.88, ["Neon|Fly|Ride"] = 515.75, ["Mega|Fly|Ride"] = 2392.32}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 4.27, ["Fly"] = 23.42, ["Ride"] = 17.05, ["Fly|Ride"] = 42.58, ["Neon"] = 28.62, ["Neon|Ride"] = 33, ["Neon|Fly|Ride"] = 95.09, ["Mega|Ride"] = 328.69, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.63, ["Ride"] = 23.09, ["Neon"] = 18.79, ["Neon|Ride"] = 42, ["Mega"] = 141.74, ["Mega|Fly|Ride"] = 224.79}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 44.63, ["Fly"] = 230.82, ["Ride"] = 65.63, ["Fly|Ride"] = 62.47, ["Neon"] = 84.04, ["Neon|Ride"] = 84, ["Mega"] = 680.81, ["Mega|Ride"] = 439.69, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 31.49, ["Fly"] = 105.36, ["Ride"] = 52.45, ["Fly|Ride"] = 59.07, ["Neon"] = 178.25, ["Neon|Ride"] = 212.84, ["Neon|Fly|Ride"] = 254.35, ["Mega"] = 709.8, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 15.67, ["Ride"] = 65.63, ["Neon"] = 100.12, ["Neon|Ride"] = 157.52, ["Mega"] = 341.25, ["Mega|Ride"] = 523.58, ["Mega|Fly|Ride"] = 532.09}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 213.02, ["Ride"] = 367.5, ["Fly|Ride"] = 459.38, ["Neon"] = 1348.29, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1277, ["Mega|Fly|Ride"] = 4469.45}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 21, ["Ride"] = 31.18, ["Fly|Ride"] = 77.34, ["Neon"] = 127.72, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 348.27, ["Mega"] = 633.19, ["Mega|Ride"] = 561.88, ["Mega|Fly|Ride"] = 689.59}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 18.31, ["Ride"] = 14.96, ["Fly|Ride"] = 35.44, ["Neon"] = 2.1, ["Neon|Fly"] = 51.19, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 42.58, ["Mega"] = 14.23, ["Mega|Ride"] = 40.45, ["Mega|Fly|Ride"] = 108.94}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 3.94, ["Ride"] = 24.94, ["Neon"] = 15.98, ["Neon|Ride"] = 55.35, ["Neon|Fly|Ride"] = 212.84, ["Mega"] = 132.57, ["Mega|Ride"] = 313.93, ["Mega|Fly|Ride"] = 383.92}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.63, ["Ride"] = 39.37, ["Fly|Ride"] = 157.49, ["Neon"] = 15.1, ["Neon|Ride"] = 70.25, ["Neon|Fly|Ride"] = 709.8, ["Mega"] = 88.9, ["Mega|Fly"] = 568.28, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 271.68}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 402.2, ["Fly"] = 577.01, ["Ride"] = 392.44, ["Fly|Ride"] = 544.64, ["Neon"] = 1135.47, ["Neon|Ride"] = 1596.24, ["Neon|Fly|Ride"] = 1651.58, ["Mega|Ride"] = 6384.92, ["Mega|Fly|Ride"] = 4200}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Ride"] = 16.95, ["Fly|Ride"] = 30.19, ["Neon"] = 12.71, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 157.5, ["Mega|Ride"] = 181.47, ["Mega|Fly|Ride"] = 174.25}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.89, ["Fly"] = 21.3, ["Ride"] = 17.07, ["Fly|Ride"] = 58.87, ["Neon|Fly"] = 39.24, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 240.52, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 241.58, ["Mega|Fly|Ride"] = 851.33}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.93, ["Fly"] = 71.31, ["Ride"] = 30.19, ["Fly|Ride"] = 70.26, ["Neon"] = 12.85, ["Neon|Fly"] = 105, ["Neon|Ride"] = 46.17, ["Neon|Fly|Ride"] = 128.1, ["Mega"] = 118.13, ["Mega|Fly"] = 120.26, ["Mega|Ride"] = 127.72, ["Mega|Fly|Ride"] = 251.55}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 27.28, ["Fly"] = 94.5, ["Ride"] = 52.5, ["Fly|Ride"] = 104.89, ["Neon"] = 461.55, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 616.19, ["Mega|Ride"] = 636.38, ["Mega|Fly|Ride"] = 606.38}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 27.46, ["Fly|Ride"] = 100.05, ["Neon"] = 9.28, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 113.54, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 225.62, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 6.57, ["Fly"] = 52.5, ["Ride"] = 23.42, ["Fly|Ride"] = 56.44, ["Neon"] = 30.87, ["Neon|Ride"] = 74.5, ["Mega"] = 709.8, ["Mega|Ride"] = 314.99, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.59, ["Ride"] = 21.94, ["Neon"] = 4.61, ["Neon|Ride"] = 41.67, ["Neon|Fly|Ride"] = 157.49, ["Mega"] = 30.19, ["Mega|Ride"] = 70.14, ["Mega|Fly|Ride"] = 225.75}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 7.88, ["Neon"] = 134.86, ["Mega"] = 274.57}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 11.82, ["Ride"] = 21.3, ["Fly|Ride"] = 100.05, ["Neon"] = 118.44, ["Neon|Ride"] = 142.58, ["Mega"] = 291.6, ["Mega|Ride"] = 532.09, ["Mega|Fly|Ride"] = 568.28}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 10.66, ["Fly"] = 42, ["Ride"] = 19.18, ["Fly|Ride"] = 64.32, ["Neon"] = 40.47, ["Neon|Fly"] = 115.95, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 105, ["Mega"] = 342.67, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 154.88, ["Fly"] = 284.15, ["Ride"] = 185.18, ["Fly|Ride"] = 240.19, ["Neon"] = 706.13, ["Neon|Ride"] = 769.63, ["Neon|Fly|Ride"] = 788.9, ["Mega|Fly|Ride"] = 3018.74}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 57.17, ["Neon"] = 40.45, ["Neon|Ride"] = 40.4, ["Neon|Fly|Ride"] = 135.85, ["Mega"] = 220.5, ["Mega|Ride"] = 343.87, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 5.25, ["Ride"] = 26.25, ["Neon"] = 11.82, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 201.42, ["Mega"] = 137.82, ["Mega|Fly"] = 263.92, ["Mega|Ride"] = 383.92, ["Mega|Fly|Ride"] = 293.35}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 30.19, ["Ride"] = 120.75, ["Fly|Ride"] = 261.84, ["Neon"] = 86.72, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 315, ["Mega"] = 308.11, ["Mega|Ride"] = 323.12, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 52.5, ["Fly"] = 52.5, ["Ride"] = 69.26, ["Fly|Ride"] = 142.62, ["Neon"] = 246.94, ["Neon|Ride"] = 195.57, ["Neon|Fly|Ride"] = 252, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1246.39}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 11.65, ["Fly"] = 64.84, ["Ride"] = 84.09, ["Fly|Ride"] = 141.38, ["Neon"] = 32.82, ["Neon|Ride"] = 105.05, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 190.32, ["Mega|Fly"] = 473.57, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 15.96, ["Fly|Ride"] = 59.07, ["Neon"] = 11.08, ["Neon|Ride"] = 15.98, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 10.03, ["Ride"] = 39.38, ["Fly|Ride"] = 63.87, ["Neon"] = 52.49, ["Neon|Ride"] = 103.68, ["Neon|Fly|Ride"] = 184.64, ["Mega"] = 110.69, ["Mega|Fly"] = 420, ["Mega|Ride"] = 179.82, ["Mega|Fly|Ride"] = 221.82}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 45.94, ["Ride"] = 75.84, ["Fly|Ride"] = 225.12, ["Neon"] = 142.62, ["Neon|Ride"] = 178.59, ["Neon|Fly|Ride"] = 306.49, ["Mega"] = 444.94, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 496.39}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Neon"] = 6.56, ["Neon|Fly"] = 164.07, ["Neon|Ride"] = 32.81, ["Neon|Fly|Ride"] = 105, ["Mega"] = 114.19, ["Mega|Ride"] = 163.8, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 4.27, ["Ride"] = 131.25, ["Fly|Ride"] = 71.31, ["Neon"] = 39.38, ["Neon|Ride"] = 284.15, ["Neon|Fly|Ride"] = 539.55, ["Mega"] = 179.84, ["Mega|Ride"] = 297.97, ["Mega|Fly|Ride"] = 423.55}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1370.25, ["Fly"] = 2128.31, ["Ride"] = 1299.38, ["Fly|Ride"] = 1286.25, ["Neon"] = 3692.35, ["Neon|Ride"] = 3830.96, ["Neon|Fly|Ride"] = 3740.63, ["Mega|Ride"] = 12757.05, ["Mega|Fly|Ride"] = 12061.1}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 15.74, ["Ride"] = 65.61, ["Fly|Ride"] = 202.13, ["Neon"] = 65.61, ["Neon|Ride"] = 170.28, ["Neon|Fly|Ride"] = 212.84, ["Mega"] = 317.14, ["Mega|Ride"] = 383.12, ["Mega|Fly|Ride"] = 395.07}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 3.14, ["Ride"] = 23.21, ["Fly|Ride"] = 68.1, ["Neon"] = 6.55, ["Neon|Fly"] = 157.5, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 77.18, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 137.01}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 14.44, ["Ride"] = 106.18, ["Mega|Ride"] = 317.77, ["Mega|Fly|Ride"] = 425.67}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Fly"] = 30.01, ["Ride"] = 23.42, ["Fly|Ride"] = 425.67, ["Neon"] = 2.1, ["Neon|Ride"] = 21.3, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 18.38, ["Mega|Ride"] = 37.26, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 74.82, ["Ride"] = 132.18, ["Fly|Ride"] = 257.25, ["Neon"] = 275.63, ["Neon|Ride"] = 304.5, ["Neon|Fly|Ride"] = 446.25, ["Mega"] = 1174.69, ["Mega|Ride"] = 1206.76, ["Mega|Fly|Ride"] = 1105.61}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.93, ["Fly"] = 98.44, ["Ride"] = 23.09, ["Fly|Ride"] = 807.81, ["Neon"] = 20.24, ["Neon|Ride"] = 69.25, ["Mega"] = 355.44, ["Mega|Ride"] = 221.17, ["Mega|Fly|Ride"] = 355.44}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 28.69, ["Neon"] = 7.87, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 114.94, ["Mega|Ride"] = 142.62, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 26.25, ["Fly"] = 85.32, ["Ride"] = 62.99, ["Fly|Ride"] = 154.63, ["Neon"] = 85.15, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 350.44, ["Mega"] = 360.94, ["Mega|Ride"] = 460.38, ["Mega|Fly|Ride"] = 425.67}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 7.83, ["Fly"] = 170.63, ["Ride"] = 26.23, ["Fly|Ride"] = 85.32, ["Neon"] = 57.75, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 178.5, ["Neon|Fly|Ride"] = 154.95, ["Mega"] = 261.85, ["Mega|Ride"] = 297.97, ["Mega|Fly|Ride"] = 391.62}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 36.2, ["Neon"] = 568.28, ["Neon|Ride"] = 933.19, ["Neon|Fly|Ride"] = 902.35, ["Mega"] = 1312.5, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1062.74}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 5.23, ["Ride"] = 63, ["Neon"] = 18.38, ["Neon|Ride"] = 89.61, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 80.07, ["Mega|Ride"] = 130.86, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 5.96, ["Fly"] = 65.63, ["Ride"] = 18.38, ["Fly|Ride"] = 65.79, ["Neon"] = 50.07, ["Neon|Ride"] = 43.86, ["Neon|Fly|Ride"] = 113.74, ["Mega"] = 347.82, ["Mega|Ride"] = 349.07, ["Mega|Fly|Ride"] = 374.07}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 113.04, ["Fly"] = 229.69, ["Ride"] = 144.37, ["Fly|Ride"] = 215.42, ["Neon"] = 543.38, ["Neon|Ride"] = 514.5, ["Neon|Fly|Ride"] = 582.75, ["Mega"] = 2155.47, ["Mega|Ride"] = 1867.69, ["Mega|Fly|Ride"] = 2000.85}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Ride"] = 13.86, ["Fly|Ride"] = 52.5, ["Neon"] = 6.39, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 22.42, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 65.62, ["Mega|Ride"] = 142.62, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 5.25, ["Fly"] = 53.82, ["Ride"] = 19.88, ["Fly|Ride"] = 57.75, ["Neon"] = 23.63, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 223.13, ["Mega|Ride"] = 207.24, ["Mega|Fly|Ride"] = 265.13}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Ride"] = 15.98, ["Neon"] = 2.1, ["Neon|Fly"] = 23.15, ["Neon|Ride"] = 15.73, ["Neon|Fly|Ride"] = 45.77, ["Mega"] = 11.73, ["Mega|Fly"] = 113.88, ["Mega|Ride"] = 23.12, ["Mega|Fly|Ride"] = 80.62}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 21.3, ["Neon"] = 2.1, ["Neon|Ride"] = 23.09, ["Neon|Fly|Ride"] = 77.33, ["Mega"] = 15.74, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 154.63}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 133.45, ["Ride"] = 42.58, ["Neon"] = 7.88, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 508.88, ["Mega"] = 154.63, ["Mega|Ride"] = 142.62, ["Mega|Fly|Ride"] = 483.14}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 26.23, ["Ride"] = 132.57, ["Fly|Ride"] = 142.62, ["Neon"] = 108.48, ["Neon|Ride"] = 638.51, ["Neon|Fly|Ride"] = 630, ["Mega"] = 328.13, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 12.78, ["Ride"] = 14.13, ["Fly|Ride"] = 30.19, ["Neon"] = 8.52, ["Neon|Fly"] = 24.93, ["Neon|Ride"] = 22.92, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 116.29, ["Mega|Fly"] = 241.75, ["Mega|Ride"] = 71.31, ["Mega|Fly|Ride"] = 157.52}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 19.18, ["Ride"] = 30.01, ["Fly|Ride"] = 55.13, ["Neon"] = 13.86, ["Neon|Fly"] = 48.48, ["Neon|Ride"] = 33, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 114.18, ["Mega|Fly"] = 185.18, ["Mega|Ride"] = 121.33, ["Mega|Fly|Ride"] = 165.86}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 3.29, ["Fly"] = 129.94, ["Ride"] = 28.62, ["Fly|Ride"] = 115.71, ["Neon"] = 13.13, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 134.1, ["Mega"] = 103.87, ["Mega|Fly"] = 408.19, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 263.92}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 11.58, ["Fly"] = 131.25, ["Ride"] = 131.25, ["Fly|Ride"] = 145.69, ["Neon"] = 32.05, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 267.75, ["Mega"] = 157.5, ["Mega|Ride"] = 273, ["Mega|Fly|Ride"] = 425.67}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 6.57, ["Fly"] = 131.24, ["Neon"] = 19.69, ["Neon|Ride"] = 446.25, ["Mega"] = 154.88, ["Mega|Ride"] = 312.38, ["Mega|Fly|Ride"] = 766.2}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 62.33, ["Ride"] = 19.18, ["Fly|Ride"] = 57.26, ["Neon"] = 16.52, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 59.95, ["Neon|Fly|Ride"] = 93.19, ["Mega"] = 104.9, ["Mega|Ride"] = 131.18, ["Mega|Fly|Ride"] = 402.29}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 15.98, ["Ride"] = 15.75, ["Fly|Ride"] = 38.06, ["Neon"] = 17.33, ["Neon|Fly"] = 53.09, ["Neon|Ride"] = 28.74, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 381.03, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 154.66, ["Fly"] = 223.13, ["Ride"] = 224.44, ["Fly|Ride"] = 425.67, ["Neon"] = 721.88, ["Neon|Ride"] = 877.84, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3149.99}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 6.4, ["Ride"] = 37.26, ["Neon"] = 15.98, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 135.16, ["Mega|Ride"] = 430.5, ["Mega|Fly|Ride"] = 355.44}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.63, ["Ride"] = 17.35, ["Fly|Ride"] = 69.25, ["Neon"] = 15.75, ["Neon|Ride"] = 37.28, ["Neon|Fly|Ride"] = 284.15, ["Mega"] = 113.88, ["Mega|Fly"] = 370.34, ["Mega|Ride"] = 141.31, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.94, ["Fly|Ride"] = 154.63, ["Neon"] = 40.69, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 620.46, ["Mega"] = 368.17, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 944.35}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 12.75, ["Ride"] = 15.72, ["Fly|Ride"] = 34.47, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 15.91, ["Neon|Fly|Ride"] = 48.97, ["Mega"] = 11.82, ["Mega|Ride"] = 35.79, ["Mega|Fly|Ride"] = 95.55}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 3.94, ["Fly"] = 44.71, ["Ride"] = 23.16, ["Fly|Ride"] = 32.82, ["Neon"] = 10.66, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 71.18, ["Mega"] = 65.63, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 6.38, ["Ride"] = 22.32, ["Neon"] = 12.48, ["Neon|Ride"] = 142.62, ["Neon|Fly|Ride"] = 184.64, ["Mega"] = 44.63, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 342.67}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 66.93, ["Fly"] = 142.62, ["Ride"] = 83.34, ["Fly|Ride"] = 170.15, ["Neon|Ride"] = 418.69, ["Neon|Fly|Ride"] = 444.41, ["Mega|Ride"] = 3548.96, ["Mega|Fly|Ride"] = 1461.99}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.94, ["Fly"] = 85.32, ["Ride"] = 15.98, ["Fly|Ride"] = 52.5, ["Neon"] = 20.24, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 106.42, ["Mega"] = 169.32, ["Mega|Ride"] = 170.28, ["Mega|Fly|Ride"] = 284.15}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 100.05, ["Fly|Ride"] = 142.62, ["Neon"] = 15.74, ["Neon|Fly|Ride"] = 518.12, ["Mega"] = 85.32, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 369.28}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 64.63, ["Fly"] = 196.88, ["Ride"] = 89.24, ["Fly|Ride"] = 262.5, ["Neon"] = 124.69, ["Neon|Ride"] = 160.81, ["Neon|Fly|Ride"] = 318.71, ["Mega"] = 413.44, ["Mega|Ride"] = 458.06, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 15.11, ["Fly|Ride"] = 28.88, ["Neon"] = 2.63, ["Neon|Fly"] = 15.98, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 36.2, ["Mega"] = 13.96, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Neon"] = 3.94, ["Neon|Ride"] = 36.93, ["Mega"] = 15.98, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 53.82, ["Mega|Fly|Ride"] = 168.15}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 28.77, ["Neon"] = 7.88, ["Neon|Ride"] = 26.25, ["Mega"] = 40.69, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 5.2, ["Fly"] = 45.42, ["Ride"] = 42.58, ["Fly|Ride"] = 154.66, ["Neon"] = 40.45, ["Neon|Ride"] = 42.58, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 75.33, ["Mega|Fly"] = 184.64, ["Mega|Ride"] = 98.42, ["Mega|Fly|Ride"] = 220.5}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 15.98, ["Ride"] = 9.19, ["Fly|Ride"] = 36.2, ["Neon"] = 2.1, ["Neon|Fly"] = 15.84, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 57.47, ["Mega"] = 15.73, ["Mega|Ride"] = 36.2, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 8.12, ["Ride"] = 42, ["Fly|Ride"] = 91.53, ["Neon"] = 55.13, ["Neon|Fly"] = 183.75, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 272.44, ["Mega"] = 262.24, ["Mega|Ride"] = 355.44, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2362.5, ["Ride"] = 2139.38, ["Fly|Ride"] = 2165.63, ["Neon|Ride"] = 9577.37, ["Neon|Fly|Ride"] = 6956.25}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 57.47, ["Ride"] = 15.98, ["Fly|Ride"] = 35.74, ["Neon"] = 5.91, ["Neon|Fly"] = 62.33, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 60.84, ["Mega"] = 73.4, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 141.43}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 3.93, ["Ride"] = 71.31, ["Neon"] = 11.58, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 246.94, ["Mega"] = 118.13, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 638.51}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 14.37, ["Ride"] = 24.93, ["Fly|Ride"] = 127.72, ["Neon"] = 56.74, ["Neon|Ride"] = 105, ["Mega"] = 433.13, ["Mega|Ride"] = 404.24, ["Mega|Fly|Ride"] = 504.41}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 32.1, ["Ride"] = 157.5, ["Neon"] = 124.69, ["Neon|Fly|Ride"] = 424.61, ["Mega"] = 769.65, ["Mega|Ride"] = 539.55, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 147.08, ["Fly"] = 284.15, ["Ride"] = 188.73, ["Fly|Ride"] = 238.18, ["Neon"] = 900.02, ["Neon|Ride"] = 656.24, ["Neon|Fly|Ride"] = 635.25, ["Mega"] = 6384.92, ["Mega|Ride"] = 3724.54, ["Mega|Fly|Ride"] = 3868.2}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 3.62, ["Ride"] = 39.35, ["Fly|Ride"] = 95.79, ["Neon"] = 21.3, ["Neon|Ride"] = 451.5, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 695.63, ["Mega|Fly"] = 148.99, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 227.74}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 63.87, ["Neon"] = 26.55, ["Mega"] = 97.92, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 92.33, ["Ride"] = 30.19, ["Fly|Ride"] = 106.42, ["Neon"] = 6.57, ["Neon|Ride"] = 27.57, ["Mega"] = 65.63, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 105, ["Neon"] = 284.15, ["Neon|Ride"] = 1561.12, ["Neon|Fly|Ride"] = 284.15, ["Mega"] = 235.19, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 442.98}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 13.64, ["Mega|Ride"] = 96.65, ["Mega|Fly|Ride"] = 255.41}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 85.15, ["Fly"] = 146.57, ["Ride"] = 118.13, ["Fly|Ride"] = 189, ["Neon"] = 523.69, ["Neon|Fly"] = 255.41, ["Neon|Ride"] = 261.19, ["Neon|Fly|Ride"] = 390.91, ["Mega"] = 3122.23, ["Mega|Fly|Ride"] = 1502.6}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Neon"] = 11.64, ["Neon|Ride"] = 154.63, ["Mega"] = 77.44, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 284.15}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 39.38, ["Ride"] = 51.14, ["Fly|Ride"] = 116.82, ["Neon"] = 262.5, ["Neon|Ride"] = 532.09, ["Neon|Fly|Ride"] = 709.8, ["Mega"] = 1574.99, ["Mega|Ride"] = 2838.1, ["Mega|Fly|Ride"] = 961.54}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 36.83, ["Fly|Ride"] = 71.31, ["Neon"] = 3.14, ["Neon|Fly"] = 80.79, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 85.15, ["Mega"] = 30.17, ["Mega|Fly"] = 313.93, ["Mega|Ride"] = 36.2, ["Mega|Fly|Ride"] = 206.73}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.63, ["Ride"] = 2834.68, ["Neon"] = 12.44, ["Mega"] = 63, ["Mega|Ride"] = 181.11, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.93, ["Ride"] = 27.69, ["Fly|Ride"] = 143.07, ["Neon"] = 23.09, ["Neon|Ride"] = 57.47, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 129.94, ["Mega|Ride"] = 230.78, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 378.55, ["Ride"] = 459.38, ["Fly|Ride"] = 553.38, ["Neon"] = 1228.05, ["Neon|Ride"] = 945, ["Neon|Fly|Ride"] = 1257.38, ["Mega"] = 3342.57, ["Mega|Ride"] = 3219.57, ["Mega|Fly|Ride"] = 2814}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 29.93, ["Fly"] = 71.31, ["Ride"] = 40.68, ["Fly|Ride"] = 91.88, ["Neon"] = 183.75, ["Neon|Ride"] = 159.64, ["Neon|Fly|Ride"] = 144.38, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 735}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 33, ["Ride"] = 17.05, ["Fly|Ride"] = 91.88, ["Neon"] = 5.72, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 123.45, ["Mega"] = 32.82, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 769.65}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 8.66, ["Fly"] = 92.71, ["Ride"] = 27.57, ["Fly|Ride"] = 91.88, ["Neon"] = 33.69, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 152.92, ["Mega"] = 212.42, ["Mega|Fly"] = 855.75, ["Mega|Ride"] = 253.32, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 15.75, ["Ride"] = 21.94, ["Fly|Ride"] = 45.94, ["Neon"] = 65.63, ["Neon|Ride"] = 77.33, ["Neon|Fly|Ride"] = 156.19, ["Mega|Ride"] = 326.71, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.93, ["Fly|Ride"] = 284.15, ["Neon"] = 11.58, ["Neon|Ride"] = 57.47, ["Mega"] = 55.13, ["Mega|Ride"] = 122.97, ["Mega|Fly|Ride"] = 212.84}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 17.05, ["Fly|Ride"] = 46.28, ["Neon"] = 11.37, ["Neon|Ride"] = 92.6, ["Mega"] = 143.42, ["Mega|Ride"] = 343.87, ["Mega|Fly|Ride"] = 385.41}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 90.56, ["Ride"] = 101.07, ["Fly|Ride"] = 157.5, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 4256.62}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 38.06, ["Ride"] = 210, ["Neon"] = 150.02, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 525, ["Mega|Ride"] = 693.83, ["Mega|Fly|Ride"] = 693.14}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1811.25, ["Fly"] = 2468.84, ["Ride"] = 1983.19, ["Fly|Ride"] = 1758.75, ["Neon"] = 12769.82, ["Neon|Fly|Ride"] = 5252.66, ["Mega|Fly|Ride"] = 19864.5}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.31, ["Fly|Ride"] = 155.93, ["Neon"] = 8.5, ["Neon|Ride"] = 62.51, ["Neon|Fly|Ride"] = 219.23, ["Mega"] = 54.85, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 84.09, ["Mega|Fly|Ride"] = 284.15}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 10.49, ["Ride"] = 40.69, ["Neon"] = 24.44, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 284.13, ["Mega"] = 103.69, ["Mega|Ride"] = 208.38, ["Mega|Fly|Ride"] = 391.79}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1846.42, ["Ride"] = 1506.85, ["Fly|Ride"] = 1561.88, ["Neon"] = 4098.06, ["Neon|Ride"] = 4098.06, ["Neon|Fly|Ride"] = 3394.13, ["Mega"] = 15385.88, ["Mega|Ride"] = 14616.25, ["Mega|Fly|Ride"] = 14199.86}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 44.71, ["Neon"] = 210, ["Neon|Fly|Ride"] = 531.19, ["Mega"] = 756.62, ["Mega|Ride"] = 654.94, ["Mega|Fly|Ride"] = 689.07}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 3.94, ["Ride"] = 25.4, ["Neon"] = 7.87, ["Neon|Ride"] = 69.39, ["Mega"] = 227.46, ["Mega|Ride"] = 272.33, ["Mega|Fly|Ride"] = 273.67}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Neon"] = 2.9, ["Neon|Fly"] = 60.01, ["Neon|Ride"] = 39.38, ["Mega"] = 19.69, ["Mega|Ride"] = 56.13, ["Mega|Fly|Ride"] = 142.62}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 106.42, ["Ride"] = 104.06, ["Neon|Fly|Ride"] = 1079.07, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2307.78}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 6.55, ["Neon"] = 17.07, ["Neon|Ride"] = 154.63, ["Neon|Fly|Ride"] = 319.26, ["Mega"] = 144.37, ["Mega|Ride"] = 166.69, ["Mega|Fly|Ride"] = 423.55}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 94.42, ["Fly|Ride"] = 210, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 1675}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 6.4, ["Fly"] = 105, ["Fly|Ride"] = 113.88, ["Neon"] = 27.45, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 223.86, ["Mega"] = 210, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 400.41}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 232.32, ["Ride"] = 210, ["Fly|Ride"] = 328.13, ["Neon|Ride"] = 989.15, ["Neon|Fly|Ride"] = 812.06, ["Mega|Fly|Ride"] = 3398.07}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 6.96, ["Fly"] = 32.82, ["Ride"] = 15.81, ["Fly|Ride"] = 588, ["Neon"] = 39.38, ["Neon|Ride"] = 26.55, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 211.98, ["Mega|Ride"] = 225.35, ["Mega|Fly|Ride"] = 333.96}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 15.98, ["Fly|Ride"] = 37.94, ["Neon"] = 3.93, ["Neon|Fly"] = 21, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 63.87, ["Mega"] = 32.75, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 101.8}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 965.2, ["Fly"] = 1064.17, ["Ride"] = 949.31, ["Fly|Ride"] = 1095.94, ["Neon|Fly|Ride"] = 7574.44, ["Mega|Fly|Ride"] = 28377.72}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.91, ["Fly"] = 980.19, ["Ride"] = 53.82, ["Neon"] = 21.3, ["Neon|Ride"] = 92.32, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 85.16, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 9.24, ["Ride"] = 28.74, ["Fly|Ride"] = 91.8, ["Neon"] = 19.46, ["Neon|Fly"] = 31.94, ["Neon|Ride"] = 46.91, ["Neon|Fly|Ride"] = 121.97, ["Mega"] = 142.62, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 308.11}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 63.87, ["Fly"] = 31.81, ["Ride"] = 32.82, ["Fly|Ride"] = 65.63, ["Neon"] = 170.28, ["Neon|Ride"] = 147.11, ["Neon|Fly|Ride"] = 200.11, ["Mega|Fly|Ride"] = 675.94}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 11.82, ["Fly"] = 79.8, ["Ride"] = 23.14, ["Fly|Ride"] = 60.67, ["Neon"] = 54.48, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 221.36, ["Mega"] = 223.13, ["Mega|Ride"] = 425.67, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 23.09, ["Ride"] = 32.82, ["Fly|Ride"] = 509.23, ["Neon"] = 79.12, ["Neon|Ride"] = 142.62, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 284.15, ["Mega|Ride"] = 284.15, ["Mega|Fly|Ride"] = 532.09}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.44, ["Fly|Ride"] = 153.76, ["Neon"] = 2.1, ["Neon|Ride"] = 91.18, ["Mega"] = 15.79, ["Mega|Ride"] = 111.56, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 48.57, ["Fly"] = 47.25, ["Ride"] = 42, ["Fly|Ride"] = 82.24, ["Neon"] = 183.81, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 164.07, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 3405.29, ["Mega|Fly|Ride"] = 915.95}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 748.96, ["Ride"] = 18.52, ["Fly|Ride"] = 105, ["Neon"] = 15.99, ["Neon|Ride"] = 78.78, ["Mega"] = 493.87, ["Mega|Ride"] = 2128.31}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 36.2, ["Ride"] = 18.38, ["Fly|Ride"] = 44.71, ["Neon"] = 50.02, ["Neon|Ride"] = 15.75, ["Mega"] = 708.74, ["Mega|Ride"] = 185.18, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 6.95, ["Ride"] = 61.69, ["Neon"] = 45.5, ["Neon|Fly|Ride"] = 1064.17, ["Mega"] = 262.5, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 18.38, ["Fly"] = 262.49, ["Ride"] = 53.26, ["Fly|Ride"] = 65.63, ["Neon"] = 97.47, ["Neon|Ride"] = 211.32, ["Neon|Fly|Ride"] = 308.11, ["Mega|Ride"] = 600.03, ["Mega|Fly|Ride"] = 529.19}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 10.5, ["Fly"] = 65.63, ["Neon"] = 23.63, ["Neon|Ride"] = 65.63, ["Mega"] = 62.33, ["Mega|Fly|Ride"] = 425.67}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.67, ["Neon"] = 2.1, ["Neon|Ride"] = 113.09, ["Neon|Fly|Ride"] = 206.46, ["Mega"] = 11.61, ["Mega|Ride"] = 46.17, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.64, ["Ride"] = 39.38, ["Fly|Ride"] = 138.48, ["Neon"] = 2.63, ["Neon|Ride"] = 23.13, ["Mega"] = 15.74, ["Mega|Ride"] = 37.37, ["Mega|Fly|Ride"] = 106.32}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.17, ["Ride"] = 18.36, ["Fly|Ride"] = 59.07, ["Neon"] = 4.19, ["Neon|Fly"] = 142.62, ["Neon|Ride"] = 26.98, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 74.44, ["Mega|Ride"] = 78.77, ["Mega|Fly|Ride"] = 126}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 17.33, ["Fly|Ride"] = 5192.37, ["Neon"] = 20.82, ["Mega"] = 138.66, ["Mega|Ride"] = 437.07}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 17.33, ["Ride"] = 14.43, ["Fly|Ride"] = 49.91, ["Neon"] = 15.74, ["Neon|Fly"] = 77.33, ["Neon|Ride"] = 28.74, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 157.5, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 142.62}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 57.88, ["Ride"] = 118.06, ["Fly|Ride"] = 398.02, ["Neon"] = 113.96, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 846.97, ["Mega|Ride"] = 638.51, ["Mega|Fly|Ride"] = 884.33}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 10.66, ["Ride"] = 19.14, ["Fly|Ride"] = 44.63, ["Neon"] = 2.1, ["Neon|Fly"] = 21.3, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 45.02, ["Mega"] = 20.79, ["Mega|Ride"] = 36.2, ["Mega|Fly|Ride"] = 95.81}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 8.53, ["Fly"] = 31.24, ["Ride"] = 28.88, ["Fly|Ride"] = 61.69, ["Neon"] = 51.69, ["Neon|Fly"] = 49.88, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 249.38, ["Mega|Ride"] = 262.53, ["Mega|Fly|Ride"] = 250.95}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 8.53, ["Fly"] = 48.97, ["Ride"] = 22.32, ["Fly|Ride"] = 51.1, ["Neon"] = 60.05, ["Neon|Ride"] = 54.73, ["Neon|Fly|Ride"] = 128.58, ["Mega"] = 461.56, ["Mega|Ride"] = 363.95, ["Mega|Fly|Ride"] = 353.07}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Ride"] = 39.38, ["Neon"] = 11.81, ["Neon|Ride"] = 67.06, ["Mega"] = 177.19, ["Mega|Ride"] = 183.75}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Fly|Ride"] = 38.83, ["Neon"] = 3.65, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 19.18, ["Neon|Fly|Ride"] = 36.2, ["Mega"] = 28.74, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 42.58, ["Mega|Fly|Ride"] = 126}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 23.09, ["Neon"] = 11.63, ["Neon|Ride"] = 45.93, ["Neon|Fly|Ride"] = 212.84, ["Mega"] = 88.05, ["Mega|Fly"] = 735, ["Mega|Ride"] = 125.58, ["Mega|Fly|Ride"] = 204.33}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1023.74, ["Fly"] = 1702.65, ["Ride"] = 1166.82, ["Fly|Ride"] = 1023.75, ["Neon"] = 3008.36, ["Neon|Ride"] = 3000.04, ["Neon|Fly|Ride"] = 2257.5, ["Mega|Fly|Ride"] = 7153.13}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 48.24, ["Ride"] = 84, ["Fly|Ride"] = 240.01, ["Neon"] = 131.25, ["Neon|Ride"] = 241.75, ["Neon|Fly|Ride"] = 441.65, ["Mega"] = 1050, ["Mega|Ride"] = 1231.21, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.98, ["Ride"] = 71.31, ["Neon"] = 4.56, ["Neon|Ride"] = 75.57, ["Neon|Fly|Ride"] = 315, ["Mega"] = 47.25, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 23.63, ["Ride"] = 39.38, ["Fly|Ride"] = 262.5, ["Neon"] = 121.63, ["Neon|Fly"] = 257.33, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 261.19, ["Mega"] = 2033.16, ["Mega|Ride"] = 820.47, ["Mega|Fly|Ride"] = 850.19}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 5.92, ["Ride"] = 50.04, ["Neon"] = 31.18, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 230.78, ["Mega"] = 199.02, ["Mega|Ride"] = 270.31, ["Mega|Fly|Ride"] = 1064.17}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 249.38, ["Fly"] = 923.22, ["Ride"] = 270.98, ["Fly|Ride"] = 315, ["Neon|Ride"] = 1273.13, ["Neon|Fly|Ride"] = 1168.13, ["Mega|Ride"] = 4081.03, ["Mega|Fly|Ride"] = 3722.25}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 202.64, ["Neon"] = 11.73, ["Neon|Fly|Ride"] = 142.62, ["Mega"] = 113.88, ["Mega|Fly"] = 284.15}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 14.44, ["Neon|Ride"] = 140.47, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 12.78, ["Ride"] = 69.57, ["Neon"] = 106.42, ["Neon|Ride"] = 173.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 695.97, ["Mega|Ride"] = 539.44, ["Mega|Fly|Ride"] = 623.44}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 17.33, ["Neon|Ride"] = 131.25, ["Mega"] = 244.63, ["Mega|Ride"] = 461.56, ["Mega|Fly|Ride"] = 313.93}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.81, ["Ride"] = 12.65, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 17.33, ["Neon|Fly|Ride"] = 40.4, ["Mega"] = 21.95, ["Mega|Ride"] = 31.94, ["Mega|Fly|Ride"] = 89.25}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 3675, ["Ride"] = 4593.75, ["Fly|Ride"] = 4462.5, ["Neon"] = 31924.52, ["Neon|Fly|Ride"] = 17718.75, ["Mega|Fly|Ride"] = 56754.34}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 8.72, ["Ride"] = 56.44, ["Neon"] = 127.72, ["Mega"] = 173.46, ["Mega|Ride"] = 313.93, ["Mega|Fly|Ride"] = 425.67}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Ride"] = 20.2, ["Fly|Ride"] = 50.04, ["Neon"] = 11.82, ["Neon|Fly"] = 46.17, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 138.49, ["Mega|Ride"] = 130.4, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 402.94, ["Fly"] = 479.94, ["Ride"] = 436.72, ["Fly|Ride"] = 486.29, ["Neon"] = 3281.25, ["Neon|Ride"] = 1337.44, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 5474}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 3.14, ["Ride"] = 39.38, ["Neon"] = 12.78, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 121.33, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 3.82, ["Ride"] = 26.73, ["Neon"] = 39.38, ["Neon|Ride"] = 142.62, ["Neon|Fly|Ride"] = 276.95, ["Mega"] = 282.19, ["Mega|Ride"] = 360.94}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 39.25, ["Neon"] = 6.57, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 106.42, ["Mega"] = 35.44, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 163.17}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 637.88, ["Fly"] = 1539.45, ["Ride"] = 654.92, ["Fly|Ride"] = 763.12, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8506.83}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 4.64, ["Ride"] = 66.96, ["Neon"] = 23.63, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 138.49, ["Mega"] = 98.44, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 6.57, ["Fly"] = 236.25, ["Ride"] = 59.07, ["Neon"] = 35.44, ["Neon|Ride"] = 66.94, ["Neon|Fly|Ride"] = 92.32, ["Mega"] = 157.5, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.17, ["Neon"] = 11.58, ["Neon|Fly"] = 40.4, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 76.13, ["Mega"] = 137.82, ["Mega|Fly"] = 227.74, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 189.14}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 16.46, ["Fly"] = 100.05, ["Ride"] = 56.44, ["Fly|Ride"] = 122.39, ["Neon"] = 65.63, ["Neon|Fly"] = 355.44, ["Neon|Ride"] = 154.63, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 539.55, ["Mega|Ride"] = 452.82, ["Mega|Fly|Ride"] = 709.8}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 262.5, ["Neon"] = 3.62, ["Neon|Fly|Ride"] = 318.2, ["Mega"] = 21, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 374.07, ["Ride"] = 387.19, ["Fly|Ride"] = 553.38, ["Neon"] = 2966.25, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Ride"] = 9000.29, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 85.41, ["Neon"] = 10.5, ["Neon|Ride"] = 52.5, ["Mega"] = 65.63, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 19.18, ["Neon"] = 3.12, ["Neon|Ride"] = 42.58, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 28.88, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 29.97, ["Neon"] = 2.63, ["Neon|Ride"] = 18.38, ["Mega"] = 28.74, ["Mega|Fly"] = 104.3, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 5.25, ["Ride"] = 26.25, ["Fly|Ride"] = 106.42, ["Neon"] = 14.18, ["Mega|Ride"] = 120.26}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 27.67, ["Ride"] = 47.24, ["Fly|Ride"] = 96.85, ["Neon"] = 76.13, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 340.78, ["Mega"] = 419.63, ["Mega|Ride"] = 456.75, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 23.46, ["Ride"] = 97.44, ["Fly|Ride"] = 276.94, ["Neon"] = 105, ["Neon|Ride"] = 142.62, ["Neon|Fly|Ride"] = 189, ["Mega"] = 390.16, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 30.19, ["Ride"] = 14.44, ["Fly|Ride"] = 40.45, ["Neon"] = 19.52, ["Neon|Ride"] = 23.19, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 265.79, ["Mega|Ride"] = 112.25, ["Mega|Fly|Ride"] = 207.38}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 17.33, ["Ride"] = 42.92, ["Neon"] = 156.19, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 446.57}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 18.38, ["Fly|Ride"] = 362.25, ["Neon"] = 6.2, ["Neon|Ride"] = 39.38, ["Mega"] = 59.07, ["Mega|Ride"] = 97.92, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 17.07, ["Fly"] = 72.19, ["Ride"] = 27.71, ["Fly|Ride"] = 154.63, ["Neon|Ride"] = 377.78, ["Neon|Fly|Ride"] = 181.5, ["Mega"] = 1050, ["Mega|Ride"] = 568.28, ["Mega|Fly|Ride"] = 434.07}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 43.32, ["Fly"] = 874.13, ["Ride"] = 66.93, ["Neon"] = 131.8, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 39.38, ["Fly"] = 118.13, ["Ride"] = 77.58, ["Fly|Ride"] = 115.5, ["Neon"] = 295.32, ["Neon|Fly"] = 369.28, ["Neon|Ride"] = 288.39, ["Neon|Fly|Ride"] = 395.56, ["Mega|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 1384.67}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 52.5, ["Fly"] = 142.62, ["Ride"] = 105, ["Neon"] = 131.25, ["Neon|Ride"] = 231.3, ["Mega"] = 621.44, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 28.35, ["Ride"] = 72.19, ["Neon"] = 77.44, ["Neon|Ride"] = 252, ["Mega"] = 844.95, ["Mega|Fly|Ride"] = 616.19}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 6.57, ["Fly"] = 55.12, ["Ride"] = 27.57, ["Fly|Ride"] = 85.15, ["Neon"] = 49.88, ["Neon|Fly"] = 420, ["Neon|Ride"] = 77.33, ["Neon|Fly|Ride"] = 143.68, ["Mega"] = 397.69, ["Mega|Ride"] = 345.19, ["Mega|Fly|Ride"] = 438.45}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 13.11, ["Fly|Ride"] = 37.63, ["Neon"] = 2.63, ["Neon|Ride"] = 37.26, ["Neon|Fly|Ride"] = 101.07, ["Mega"] = 27.2, ["Mega|Fly"] = 142.62, ["Mega|Ride"] = 54.29, ["Mega|Fly|Ride"] = 125.42}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1165.5}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 19.04, ["Ride"] = 45.94, ["Fly|Ride"] = 85.15, ["Neon"] = 106.77, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 246.94, ["Mega"] = 439.4, ["Mega|Ride"] = 518.44, ["Mega|Fly|Ride"] = 600.03}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 3.94, ["Neon|Ride"] = 113.88, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 22.32, ["Mega|Ride"] = 84.96, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 63.87, ["Ride"] = 769.73, ["Fly|Ride"] = 196.88, ["Neon"] = 330.36, ["Neon|Ride"] = 414.75, ["Mega"] = 704.49, ["Mega|Ride"] = 688.09, ["Mega|Fly|Ride"] = 668.52}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 3.29, ["Mega"] = 21, ["Mega|Ride"] = 138.49}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.81, ["Mega"] = 14.44, ["Mega|Ride"] = 105.02, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 102.38, ["Ride"] = 131.25, ["Fly|Ride"] = 214.97, ["Neon"] = 441.65, ["Neon|Ride"] = 423.87, ["Neon|Fly|Ride"] = 659.78, ["Mega|Ride"] = 2231.62, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 17.64, ["Fly|Ride"] = 154.66, ["Neon"] = 5.97, ["Neon|Ride"] = 23.14, ["Mega"] = 99.25, ["Mega|Ride"] = 138.49, ["Mega|Fly|Ride"] = 568.28}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 31.91, ["Fly|Ride"] = 86.63, ["Neon"] = 4.25, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 106.42, ["Mega"] = 27.44, ["Mega|Ride"] = 111.9, ["Mega|Fly|Ride"] = 166.69}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Mega"] = 23.16, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 75.48, ["Neon"] = 2.97, ["Neon|Ride"] = 65.63, ["Mega"] = 42.58, ["Mega|Ride"] = 63.87, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 27.81, ["Ride"] = 72.72, ["Fly|Ride"] = 127.1, ["Neon"] = 270.31, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 319.26, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.63, ["Ride"] = 26.25, ["Neon"] = 15.74, ["Neon|Ride"] = 111.57, ["Mega"] = 180.7, ["Mega|Ride"] = 261.85, ["Mega|Fly|Ride"] = 308.11}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 361.82, ["Ride"] = 341.13, ["Fly|Ride"] = 521.55, ["Neon"] = 1277, ["Neon|Ride"] = 1561.12, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 69.54}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 40.68}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 23.35}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 21.76}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 183.75}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 72.19}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 15.75}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 14.43}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.19}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 20.98}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 85.15}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 5.25}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 9.19}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 200.08}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 6.3}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 7.87}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 7.87}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 5.25}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 10.16}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 695.63}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 685.86}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 25.51}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1179.94}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.63}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 86.6}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 7.7}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 30.85}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.63}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.63}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 15.94}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 52.5}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 57.47}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 17.16}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 7.86}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 62.48}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 6.57}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 31.94}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.63}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 18.38}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 21.41}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 3.78}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1561.12}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 142.62}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 266.83}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 4.19}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 3.93}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 15.54}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 43.32}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 141.68}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 6.57}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 17.05}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11538.91}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 11.82}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 6.95}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 27.71}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 9.19}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 3.93}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 103.95}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 26.18}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 15.75}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 3.94}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 14.43}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.94}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 15.74}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 112.22}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 216.56}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 6.51}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 35.17}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 26.22}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 63}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 21.98}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 18464.09}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 60.38}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 27.57}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 31.21}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 26.24}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 48.57}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 23.15}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 71.31}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 78.75}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 59.07}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 26.25}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 43.32}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 63.4}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 77.95}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 134.8}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 6.6}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 6.39}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 4.64}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.38}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 16.94}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 32.69}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.63}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.63}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 3.93}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 13.13}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 568.32}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 917.44}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 10.5}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 720.57}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 18.38}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.63}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.63}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 383.12}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 57.75}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 27.57}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 217.88}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 13.12}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 9.19}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 6.41}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.63}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.94}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 4.64}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 552.3}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 26.25}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.94}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 4.19}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 26.25}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 200.68}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 17.07}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 326.82}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 9.19}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 11.54}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 6.57}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 13.13}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 21}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 9.14}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 4.64}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 7.87}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 14.69}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 72.19}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 28.88}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 9.19}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 3.71}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 10.5}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 6.56}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 6.28}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 2.6}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6877.5}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 141.75}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 3.93}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 30.19}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 5.25}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 11.32}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 7.87}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.25}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 39.37}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 7.87}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 6.36}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 6.56}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4214.05}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 210}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.63}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 45.93}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.94}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 43.32}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.93}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 72.19}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 28.88}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 6.4}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.57}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 3.93}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 14.44}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 18.38}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.84}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 10.5}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 7.88}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 4.04}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.91}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.63}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 3.73}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 3.91}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 23.63}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 24.9}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 15.94}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 3.29}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 121.33}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 6.4}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 3.94}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1312.5}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 9.19}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 18.48}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 9.24}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 18.36}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 6.57}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 7.83}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 11.82}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 15.74}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.63}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3.77}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 25.99}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 3.52}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 28.74}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 8.52}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.75}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 6.4}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 19.18}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 2.71}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 6.56}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 33}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 135.19}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 5.25}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 45.94}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 40.4}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.91}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 6.57}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 10.63}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 64.32}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 90.85}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 18.52}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1312.5}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 4.64}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 181.13}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.63}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 6.56}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 5.92}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 59.07}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.63}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 11.72}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.92}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 28.87}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 21.3}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.56}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 15.73}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.37}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 24.49}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.68}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 47.25}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 4.45}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 62.85}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 15.99}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 3.93}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 30.87}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 97.13}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 45.76}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 7.88}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 3.93}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 113.88}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 235.47}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 38.88}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.24}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 78.68}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.41}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 12.86}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 94.84}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 6.54}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 3.15}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 17.05}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 3.94}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 9.17}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.84}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 17.07}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 28.88}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 53.82}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 6.39}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 39.32}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 11.58}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 168.33}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 41.99}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 30.18}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1515.94}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 6.56}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 46.17}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 4.64}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 580.21}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 9.98}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 7.66}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 10.35}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 6.56}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 196.88}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 59.07}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 49.88}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 14.44}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 85.32}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 111.57}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 44.63}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 997.5}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 190.19}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 4.25}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 2197.23}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 603.75}},
    ["rbxassetid://8604215904"] = {name = "RGB Reward Box", prices = {["default"] = 2.1}},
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