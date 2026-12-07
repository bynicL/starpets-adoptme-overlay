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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 695.63, ["Fly"] = 994.89, ["Ride"] = 710.49, ["Fly|Ride"] = 616.88, ["Neon"] = 3281.25, ["Neon|Ride"] = 2840.83, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Fly|Ride"] = 9657.96}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 301.88, ["Ride"] = 432.7, ["Fly|Ride"] = 476.55, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 3174.24}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 7100.47, ["Ride"] = 5865.57, ["Fly|Ride"] = 5906.13, ["Neon|Fly|Ride"] = 20737.5, ["Mega|Fly|Ride"] = 63910.47}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 146.74, ["Ride"] = 161.44, ["Fly|Ride"] = 262.5, ["Neon"] = 1122.71, ["Neon|Ride"] = 991.45, ["Neon|Fly|Ride"] = 1136.56, ["Mega|Fly|Ride"] = 5370.62}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 523.63, ["Fly"] = 667.88, ["Ride"] = 498.75, ["Fly|Ride"] = 525, ["Neon|Ride"] = 2027.88, ["Neon|Fly|Ride"] = 1338.75, ["Mega|Fly|Ride"] = 4711.88}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 8.52, ["Ride"] = 36.23, ["Fly|Ride"] = 91.63, ["Neon"] = 33.7, ["Neon|Ride"] = 100.3, ["Neon|Fly|Ride"] = 148.08, ["Mega"] = 213.05, ["Mega|Ride"] = 467.88, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.1, ["Fly"] = 33, ["Ride"] = 24.94, ["Fly|Ride"] = 59.01, ["Neon"] = 15.74, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 39.9, ["Neon|Fly|Ride"] = 103.47, ["Mega"] = 112.6, ["Mega|Fly"] = 303.19, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 255.66}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 115.49, ["Ride"] = 142.75, ["Fly|Ride"] = 178.96, ["Neon"] = 639.12, ["Neon|Fly"] = 852.15, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 667.9, ["Mega"] = 1871.49, ["Mega|Ride"] = 1917.33, ["Mega|Fly|Ride"] = 2130.37}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 20.22, ["Fly"] = 46.79, ["Ride"] = 39.38, ["Fly|Ride"] = 84.4, ["Neon"] = 212.63, ["Neon|Ride"] = 182.32, ["Neon|Fly|Ride"] = 236.78, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 764.22}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 16, ["Fly"] = 31.98, ["Ride"] = 25.31, ["Fly|Ride"] = 54.33, ["Neon"] = 133.33, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 187.69, ["Mega|Ride"] = 705.16, ["Mega|Fly|Ride"] = 507.02}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 19.67, ["Fly"] = 76.71, ["Ride"] = 45.92, ["Fly|Ride"] = 100.14, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 142.75, ["Mega|Ride"] = 910.74, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 64.32}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 385.88, ["Fly"] = 387.74, ["Ride"] = 340.82, ["Fly|Ride"] = 332.07, ["Neon|Ride"] = 985.69, ["Neon|Fly|Ride"] = 1167.74, ["Mega|Fly|Ride"] = 4007.07}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 97.21, ["Fly"] = 134.23, ["Ride"] = 89.25, ["Fly|Ride"] = 148.34, ["Neon"] = 1420.96, ["Neon|Ride"] = 511.3, ["Neon|Fly|Ride"] = 442.32, ["Mega|Fly|Ride"] = 2051.15}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 31.59, ["Fly|Ride"] = 90.57, ["Neon"] = 13.13, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 80.97, ["Mega"] = 105, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 425.02}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 131.24, ["Fly"] = 124.69, ["Ride"] = 127.78, ["Fly|Ride"] = 131.25, ["Neon"] = 625.28, ["Neon|Ride"] = 527.26, ["Neon|Fly|Ride"] = 488.15, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.49, ["Fly"] = 21, ["Ride"] = 15.16, ["Fly|Ride"] = 36.75, ["Neon"] = 17, ["Neon|Fly"] = 106.54, ["Neon|Ride"] = 46.89, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 138.49, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 422.63}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 26.1, ["Fly"] = 140.44, ["Ride"] = 39.38, ["Fly|Ride"] = 85.23, ["Neon"] = 108.83, ["Neon|Ride"] = 158.85, ["Neon|Fly|Ride"] = 265.53, ["Mega"] = 1056.23, ["Mega|Ride"] = 646.77, ["Mega|Fly|Ride"] = 905.16}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 38.33}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 45.68, ["Ride"] = 100.14, ["Fly|Ride"] = 426.08, ["Neon"] = 390.58, ["Neon|Ride"] = 421.82, ["Mega"] = 1989.77, ["Mega|Fly|Ride"] = 3181.68}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 6.54, ["Fly"] = 42.62, ["Ride"] = 23.62, ["Fly|Ride"] = 115.5, ["Neon"] = 26.25, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 82.15, ["Neon|Fly|Ride"] = 215.23, ["Mega"] = 2356.18, ["Mega|Ride"] = 455.91, ["Mega|Fly|Ride"] = 624.63}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 26.25, ["Fly"] = 99.75, ["Ride"] = 45.87, ["Fly|Ride"] = 100.14, ["Neon"] = 204.52, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 236.24, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 40.53, ["Ride"] = 65.63, ["Fly|Ride"] = 40.49, ["Neon"] = 210, ["Neon|Ride"] = 227.96, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 1951.03, ["Mega|Ride"] = 1059.86, ["Mega|Fly|Ride"] = 1278.38}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 26.23, ["Ride"] = 30.34, ["Fly|Ride"] = 124.04, ["Neon"] = 171.4, ["Neon|Ride"] = 198.14, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 710.49, ["Mega|Ride"] = 752.03, ["Mega|Fly|Ride"] = 696.64}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 31.4, ["Ride"] = 72.49, ["Fly|Ride"] = 78.25, ["Neon"] = 298.26, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 315, ["Mega|Ride"] = 3195.53}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.68, ["Fly"] = 16.78, ["Ride"] = 16.65, ["Fly|Ride"] = 32.79, ["Neon"] = 17.78, ["Neon|Fly"] = 40.48, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 104.9, ["Mega|Fly"] = 28402.4, ["Mega|Ride"] = 164.11, ["Mega|Fly|Ride"] = 206.07}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 254.89, ["Fly"] = 347.26, ["Ride"] = 292.69, ["Fly|Ride"] = 351.75, ["Neon|Ride"] = 1704.3, ["Neon|Fly|Ride"] = 1416.19, ["Mega"] = 10510.08, ["Mega|Fly|Ride"] = 5251.33}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 12.33, ["Ride"] = 21.31, ["Fly|Ride"] = 136.36, ["Neon"] = 241.81, ["Neon|Ride"] = 156.73, ["Mega"] = 710.49, ["Mega|Ride"] = 483.6, ["Mega|Fly|Ride"] = 639.12}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 2.9, ["Fly"] = 31.23, ["Ride"] = 14.05, ["Fly|Ride"] = 41.1, ["Neon"] = 40.36, ["Neon|Ride"] = 46.8, ["Neon|Fly|Ride"] = 104.35, ["Mega"] = 321.7, ["Mega|Ride"] = 935.75, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 45.45, ["Fly"] = 106.21, ["Ride"] = 94.69, ["Fly|Ride"] = 127.4, ["Neon"] = 312.24, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 370.48, ["Mega"] = 1328.29, ["Mega|Ride"] = 3116.86, ["Mega|Fly|Ride"] = 1450.79}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 9.17, ["Ride"] = 27.26, ["Fly|Ride"] = 115.39, ["Neon"] = 59.07, ["Neon|Ride"] = 86.52, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 504.92}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 136.5, ["Ride"] = 189, ["Fly|Ride"] = 272.22, ["Neon"] = 979.13, ["Neon|Ride"] = 639.12, ["Neon|Fly|Ride"] = 702.19, ["Mega"] = 6391.06, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 18.38}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.15, ["Fly"] = 26.92, ["Ride"] = 17.07, ["Fly|Ride"] = 46.68, ["Neon"] = 15.73, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 42.62, ["Neon|Fly|Ride"] = 213.05, ["Mega"] = 155.96, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 355.34, ["Ride"] = 355.79, ["Fly|Ride"] = 511.88, ["Neon"] = 1989.77, ["Neon|Ride"] = 2400.91, ["Neon|Fly|Ride"] = 1942.5, ["Mega"] = 12356.05, ["Mega|Ride"] = 52635.22, ["Mega|Fly|Ride"] = 8690.77}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 9.85, ["Ride"] = 26.21, ["Fly|Ride"] = 65.63, ["Neon"] = 36.23, ["Neon|Ride"] = 59.66, ["Neon|Fly|Ride"] = 210, ["Mega"] = 526.32, ["Mega|Fly"] = 1092.49, ["Mega|Ride"] = 511.3, ["Mega|Fly|Ride"] = 667.88}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 112.87, ["Ride"] = 115.5, ["Fly|Ride"] = 146.99, ["Neon"] = 590.63, ["Neon|Ride"] = 490.88, ["Neon|Fly|Ride"] = 596.51, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2486.13}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 30.17}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 13.9, ["Ride"] = 40.69, ["Fly|Ride"] = 262.5, ["Neon"] = 140.18, ["Neon|Ride"] = 227.96, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 527.27, ["Mega|Ride"] = 624.63, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 152.25, ["Ride"] = 170.6, ["Fly|Ride"] = 233.89, ["Neon"] = 563.06, ["Neon|Ride"] = 446.25, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 98.44, ["Fly"] = 185.36, ["Ride"] = 108.94, ["Fly|Ride"] = 137.66, ["Neon"] = 393.75, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1750.88, ["Mega|Ride"] = 1533.88, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 44.37}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 44.65, ["Fly"] = 112.92, ["Ride"] = 45.56, ["Fly|Ride"] = 89.25, ["Neon"] = 305.72, ["Neon|Ride"] = 305.72, ["Neon|Fly|Ride"] = 246.1, ["Mega"] = 4260.71, ["Mega|Fly|Ride"] = 1216.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.93, ["Fly"] = 100.14, ["Ride"] = 44.26, ["Fly|Ride"] = 157.5, ["Neon"] = 27.55, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 227.96, ["Mega"] = 106.54, ["Mega|Fly"] = 382.5, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 339.56, ["Fly"] = 398.39, ["Ride"] = 328.13, ["Fly|Ride"] = 354.38, ["Neon|Ride"] = 3834.65, ["Neon|Fly|Ride"] = 972.17, ["Mega|Fly|Ride"] = 4324.62}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 51.19, ["Fly"] = 98.24, ["Ride"] = 62.66, ["Fly|Ride"] = 118.25, ["Neon"] = 284.41, ["Neon|Ride"] = 232.15, ["Neon|Fly|Ride"] = 433.41, ["Mega|Fly|Ride"] = 1403.91}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2953.12, ["Ride"] = 3150, ["Fly|Ride"] = 2887.5, ["Neon"] = 15592.53}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 25.96, ["Fly"] = 227.96, ["Ride"] = 36.75, ["Fly|Ride"] = 93.19, ["Neon"] = 155.49, ["Neon|Ride"] = 213.05, ["Neon|Fly|Ride"] = 345.14, ["Mega"] = 1917.33, ["Mega|Ride"] = 1034.24, ["Mega|Fly|Ride"] = 916.13}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 78.33, ["Ride"] = 86.02, ["Fly|Ride"] = 95.88, ["Neon"] = 393.75, ["Neon|Ride"] = 298.52, ["Neon|Fly|Ride"] = 531.04, ["Mega"] = 6391.06, ["Mega|Ride"] = 1871.49, ["Mega|Fly|Ride"] = 3962.44}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 24.66, ["Fly"] = 55.41, ["Ride"] = 42.62, ["Fly|Ride"] = 102.38, ["Neon"] = 170.63, ["Neon|Fly"] = 276.96, ["Neon|Ride"] = 136.45, ["Neon|Fly|Ride"] = 202.28, ["Mega"] = 2598.75, ["Mega|Ride"] = 655.03, ["Mega|Fly|Ride"] = 607.69}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 6.57}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 33.12, ["Ride"] = 42, ["Fly|Ride"] = 105, ["Neon"] = 196.88, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 318.5, ["Mega|Fly|Ride"] = 1416.7}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 22.32}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 255.66, ["Ride"] = 355.69, ["Fly|Ride"] = 341.24, ["Neon|Fly|Ride"] = 1227.19, ["Mega|Fly|Ride"] = 5951.15}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 656.25, ["Ride"] = 597.19, ["Fly|Ride"] = 695.63, ["Neon|Ride"] = 2840.83, ["Neon|Fly|Ride"] = 2269.91, ["Mega"] = 10651.75, ["Mega|Fly|Ride"] = 6431.25}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 7.88}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 17.82, ["Fly"] = 39.32, ["Ride"] = 38.06, ["Fly|Ride"] = 59.07, ["Neon"] = 190.98, ["Neon|Fly"] = 241.81, ["Neon|Ride"] = 166.69, ["Neon|Fly|Ride"] = 173.23, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 12.11}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4734.77, ["Fly"] = 6391.06, ["Ride"] = 5389.11, ["Fly|Ride"] = 4593.75, ["Neon|Fly|Ride"] = 9187.46, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.34, ["Ride"] = 19.69, ["Fly|Ride"] = 46.4, ["Neon"] = 63.16, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 105.27, ["Neon|Fly|Ride"] = 104.9, ["Mega"] = 390.69, ["Mega|Ride"] = 495.97, ["Mega|Fly|Ride"] = 374.9}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.64, ["Fly"] = 79.9, ["Ride"] = 30.15, ["Fly|Ride"] = 77.8, ["Neon"] = 65.97, ["Neon|Ride"] = 69.69, ["Neon|Fly|Ride"] = 168.33, ["Mega"] = 312.32, ["Mega|Ride"] = 284.41, ["Mega|Fly|Ride"] = 568.81}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 118.13, ["Fly"] = 131.25, ["Ride"] = 122.07, ["Fly|Ride"] = 106.54, ["Neon"] = 420.99, ["Neon|Fly|Ride"] = 580.13}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 10.5, ["Ride"] = 36.23, ["Fly|Ride"] = 142.75, ["Neon"] = 105.48, ["Neon|Ride"] = 65.63, ["Mega"] = 1136.56, ["Mega|Ride"] = 518.44, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 2025.19, ["Fly"] = 1506.75, ["Ride"] = 1509.36, ["Fly|Ride"] = 1573.43, ["Neon|Ride"] = 5397.26, ["Neon|Fly|Ride"] = 3150, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 26775, ["Ride"] = 30187.5, ["Fly|Ride"] = 21523.69, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 65331.42, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 198832.93}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 12.46, ["Fly"] = 393.75, ["Ride"] = 42.62, ["Fly|Ride"] = 95.19, ["Neon"] = 91.88, ["Neon|Ride"] = 178.38, ["Neon|Fly|Ride"] = 280.17, ["Mega"] = 918.75, ["Mega|Ride"] = 744.58, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 32.81, ["Ride"] = 61.69, ["Fly|Ride"] = 111.28, ["Neon"] = 14.15, ["Neon|Fly"] = 127.83, ["Neon|Ride"] = 38.21, ["Neon|Fly|Ride"] = 123.64, ["Mega"] = 91.85, ["Mega|Fly"] = 249.38, ["Mega|Ride"] = 170.42, ["Mega|Fly|Ride"] = 238.88}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 17.05}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 3.93, ["Ride"] = 23.62, ["Fly|Ride"] = 106.54, ["Neon"] = 22.25, ["Neon|Ride"] = 49.01, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 239.48, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 384.57}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 733.69, ["Ride"] = 698.24, ["Fly|Ride"] = 684.1, ["Neon"] = 3806.25, ["Neon|Fly|Ride"] = 2554.31, ["Mega"] = 11362.23, ["Mega|Fly|Ride"] = 10510.08}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1115.63, ["Fly"] = 1050, ["Ride"] = 1141.88, ["Fly|Ride"] = 1155, ["Neon|Fly|Ride"] = 3294.38, ["Mega|Fly|Ride"] = 13478.73}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 23.37, ["Fly"] = 74.85, ["Ride"] = 36.75, ["Fly|Ride"] = 83.98, ["Neon"] = 79.99, ["Neon|Ride"] = 109.94, ["Neon|Fly|Ride"] = 198.14, ["Mega"] = 525, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 574.88}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 24.94}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 57.75, ["Fly"] = 65.63, ["Ride"] = 62.99, ["Fly|Ride"] = 98.44, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1311.19}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 55.11, ["Fly"] = 213.05, ["Ride"] = 73.5, ["Fly|Ride"] = 169.15, ["Neon"] = 426.08, ["Neon|Ride"] = 426.08, ["Neon|Fly|Ride"] = 780.19, ["Mega"] = 2146.57, ["Mega|Ride"] = 1704.3, ["Mega|Fly|Ride"] = 2184.96}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 15.74, ["Fly|Ride"] = 49.62, ["Neon"] = 36.27, ["Neon|Fly"] = 31.59, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 208.69, ["Mega"] = 272.7, ["Mega|Ride"] = 284.41, ["Mega|Fly|Ride"] = 281.23}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 55.13, ["Fly"] = 68.14, ["Ride"] = 61.69, ["Fly|Ride"] = 105, ["Neon"] = 1136.56, ["Neon|Ride"] = 248.07, ["Neon|Fly|Ride"] = 236.25, ["Mega|Fly|Ride"] = 905.63}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.63, ["Ride"] = 28.64, ["Fly|Ride"] = 83.61, ["Neon"] = 25.58, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 568.05, ["Mega"] = 118.71, ["Mega|Fly"] = 1136.56, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 440.77}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 9.38, ["Fly"] = 54.33, ["Ride"] = 26.25, ["Fly|Ride"] = 74.23, ["Neon"] = 105, ["Neon|Ride"] = 131.92, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 500.66}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 13.12, ["Ride"] = 44.73, ["Neon"] = 210.72, ["Neon|Ride"] = 186.42, ["Neon|Fly|Ride"] = 553.9, ["Mega|Fly|Ride"] = 708.01}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 15.88, ["Fly"] = 28.76, ["Ride"] = 45.93, ["Fly|Ride"] = 82.6, ["Neon"] = 71.38, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 159.78, ["Mega"] = 1065.2, ["Mega|Ride"] = 455.91, ["Mega|Fly|Ride"] = 396.26}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 4462.5, ["Ride"] = 4856.25, ["Fly|Ride"] = 4593.74, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 19687.5}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 196.88, ["Fly"] = 210, ["Ride"] = 196.88, ["Fly|Ride"] = 257.25, ["Neon"] = 525, ["Neon|Fly|Ride"] = 472.65, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 22.22, ["Fly"] = 66.94, ["Ride"] = 39.34, ["Fly|Ride"] = 137.82, ["Neon"] = 54.95, ["Neon|Fly"] = 149.69, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 251.88, ["Mega|Fly"] = 433.54, ["Mega|Ride"] = 229.94, ["Mega|Fly|Ride"] = 355.52}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 16, ["Fly|Ride"] = 65.63, ["Neon"] = 17.55, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 109.94, ["Mega"] = 284.41}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 23.19, ["Fly"] = 120.75, ["Ride"] = 59.38, ["Fly|Ride"] = 140.34, ["Neon"] = 78.75, ["Neon|Fly"] = 335.63, ["Neon|Ride"] = 124.39, ["Neon|Fly|Ride"] = 208.69, ["Mega"] = 320.77, ["Mega|Fly"] = 710.49, ["Mega|Ride"] = 335.5, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 17042.81, ["Fly|Ride"] = 10893.75, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 113618.97}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 70.88, ["Fly"] = 241.81, ["Ride"] = 156.75, ["Fly|Ride"] = 211.32, ["Neon"] = 1378.35, ["Neon|Ride"] = 994.89, ["Neon|Fly|Ride"] = 479.07, ["Mega"] = 2840.83, ["Mega|Fly|Ride"] = 4678.7}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 45.93, ["Fly"] = 459.38, ["Ride"] = 49.74, ["Fly|Ride"] = 73.5, ["Neon"] = 390.58, ["Neon|Fly"] = 467.81, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 7.34, ["Ride"] = 21.32, ["Fly|Ride"] = 71.38, ["Neon"] = 54.48, ["Neon|Ride"] = 49.81, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 369.63, ["Mega|Ride"] = 339.84, ["Mega|Fly|Ride"] = 420.76}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 350.44, ["Fly"] = 849.7, ["Ride"] = 413.44, ["Fly|Ride"] = 450.56, ["Neon"] = 1312.5, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1443.75, ["Mega"] = 4233.39, ["Mega|Fly|Ride"] = 5088.56}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.66, ["Fly"] = 57.75, ["Ride"] = 28.32, ["Fly|Ride"] = 78.75, ["Neon"] = 15.74, ["Neon|Ride"] = 78.38, ["Mega"] = 103.05, ["Mega|Fly"] = 278.37, ["Mega|Ride"] = 194.63, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 82.6, ["Ride"] = 91.88, ["Fly|Ride"] = 180.48, ["Neon"] = 426.08, ["Neon|Ride"] = 356.65, ["Neon|Fly|Ride"] = 426.08, ["Mega"] = 2105.42, ["Mega|Ride"] = 1746.9, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 9.19, ["Fly"] = 13.11, ["Ride"] = 15.74, ["Fly|Ride"] = 28.88, ["Neon"] = 57.53, ["Neon|Ride"] = 63.92, ["Neon|Fly|Ride"] = 72.39, ["Mega"] = 2556.43, ["Mega|Fly|Ride"] = 414.07}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 6.56}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 59.83, ["Ride"] = 93.57, ["Fly|Ride"] = 525, ["Neon"] = 328.13, ["Neon|Fly"] = 1704.3, ["Neon|Ride"] = 369.63, ["Neon|Fly|Ride"] = 383.48, ["Mega"] = 2130.37, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 1543.98}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 8.69, ["Ride"] = 23.61, ["Fly|Ride"] = 72.19, ["Neon"] = 91.62, ["Neon|Ride"] = 113.98, ["Neon|Fly|Ride"] = 215.23, ["Mega"] = 394.12, ["Mega|Ride"] = 398.39, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 22.19}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 18.32, ["Fly"] = 21.32, ["Ride"] = 39.87, ["Fly|Ride"] = 139.13, ["Neon"] = 203.48, ["Neon|Ride"] = 144.87, ["Neon|Fly|Ride"] = 232.78, ["Mega"] = 1543.5, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 2028.23}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.1, ["Ride"] = 23.4, ["Neon"] = 17.07, ["Neon|Ride"] = 142.75, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 108.94, ["Mega|Ride"] = 254.59, ["Mega|Fly|Ride"] = 396.38}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 11.17, ["Ride"] = 27.56, ["Fly|Ride"] = 76.39, ["Neon"] = 63.92, ["Neon|Ride"] = 198.14, ["Neon|Fly|Ride"] = 211.99, ["Mega"] = 694.52, ["Mega|Ride"] = 426.08, ["Mega|Fly|Ride"] = 518.44}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 242.82, ["Fly"] = 426.08, ["Ride"] = 284.41, ["Fly|Ride"] = 312.14, ["Neon|Fly|Ride"] = 1384.74, ["Mega|Fly|Ride"] = 8032.49}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 30.15, ["Ride"] = 41.97, ["Fly|Ride"] = 129.51, ["Neon"] = 223.13, ["Neon|Ride"] = 231, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 686.91}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 38.06, ["Ride"] = 60.38, ["Fly|Ride"] = 94.5, ["Neon"] = 323.5, ["Neon|Ride"] = 374.25, ["Neon|Fly|Ride"] = 467.88, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 28.04, ["Fly"] = 62.67, ["Ride"] = 80.97, ["Fly|Ride"] = 318.5, ["Neon"] = 98.43, ["Neon|Ride"] = 148.35, ["Neon|Fly|Ride"] = 334.36, ["Mega"] = 361.6, ["Mega|Ride"] = 409.04, ["Mega|Fly|Ride"] = 504}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 9942.36, ["Ride"] = 9942.36, ["Fly|Ride"] = 7875, ["Neon|Fly|Ride"] = 13429.5, ["Mega|Fly|Ride"] = 47250}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1652.02, ["Fly"] = 1804.43, ["Ride"] = 1548.75, ["Fly|Ride"] = 1601.25, ["Neon"] = 7796.27, ["Neon|Fly|Ride"] = 3568.2, ["Mega|Fly|Ride"] = 15298.77}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 334.69, ["Ride"] = 391.13, ["Fly|Ride"] = 498.75, ["Neon"] = 1420.96, ["Neon|Ride"] = 1065.2, ["Neon|Fly|Ride"] = 1361.31, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6107.73}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 9.91, ["Fly"] = 19.11, ["Ride"] = 17.55, ["Fly|Ride"] = 32.71, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 183.87, ["Mega|Ride"] = 779.72, ["Mega|Fly|Ride"] = 568.81}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 2.1, ["Ride"] = 22.24, ["Fly|Ride"] = 147.02, ["Neon"] = 15.73, ["Neon|Ride"] = 42.62, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 113.69, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 24.08, ["Fly"] = 39.38, ["Ride"] = 32.8, ["Fly|Ride"] = 83.93, ["Neon"] = 142.75, ["Neon|Ride"] = 176.84, ["Neon|Fly|Ride"] = 142.75, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Ride"] = 13.13, ["Fly|Ride"] = 36.23, ["Neon"] = 15.74, ["Neon|Fly"] = 58.49, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 84, ["Mega"] = 164.05, ["Mega|Ride"] = 241.81, ["Mega|Fly|Ride"] = 240.19}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 249.38, ["Fly"] = 288.75, ["Ride"] = 254.63, ["Fly|Ride"] = 280.44, ["Neon|Ride"] = 1023.75, ["Neon|Fly|Ride"] = 899.07, ["Mega"] = 4971.19, ["Mega|Fly|Ride"] = 4450.68}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 13.96, ["Fly"] = 32.8, ["Ride"] = 27.99, ["Fly|Ride"] = 40.94, ["Neon"] = 157.66, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 127.32, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 753.1}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 10.66, ["Fly"] = 21.32, ["Ride"] = 21, ["Fly|Ride"] = 32.66, ["Neon"] = 85.23, ["Neon|Fly"] = 113.25, ["Neon|Ride"] = 85.23, ["Neon|Fly|Ride"] = 136.5, ["Mega"] = 1575, ["Mega|Ride"] = 540.06, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.62, ["Fly"] = 656.25, ["Ride"] = 484.32, ["Fly|Ride"] = 355.79, ["Neon|Ride"] = 2196.28, ["Mega|Ride"] = 17624.62, ["Mega|Fly|Ride"] = 7300.73}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1299.38, ["Ride"] = 1246.88, ["Fly|Ride"] = 1271.81, ["Neon"] = 4985.03, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 54.08, ["Fly"] = 100.14, ["Ride"] = 52.5, ["Fly|Ride"] = 72.19, ["Neon"] = 507.04, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 284.41, ["Mega|Fly|Ride"] = 1395.39}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 131.25, ["Fly"] = 240.75, ["Ride"] = 203.46, ["Fly|Ride"] = 208.69, ["Neon"] = 577.5, ["Neon|Fly"] = 748.48, ["Neon|Ride"] = 624.51, ["Neon|Fly|Ride"] = 615.96, ["Mega|Fly|Ride"] = 2982.5}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 22.98, ["Fly"] = 156.71, ["Ride"] = 55.41, ["Fly|Ride"] = 233.89, ["Neon"] = 284.41, ["Neon|Ride"] = 148.08, ["Neon|Fly|Ride"] = 254.52, ["Mega|Ride"] = 935.75, ["Mega|Fly|Ride"] = 994.89}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 105, ["Ride"] = 585.86, ["Fly|Ride"] = 597.19, ["Neon"] = 1562.63, ["Neon|Fly|Ride"] = 852.15}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1509.38, ["Ride"] = 1890.7, ["Fly|Ride"] = 1601.25, ["Mega|Fly|Ride"] = 31505.12}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 49.86, ["Ride"] = 59.07, ["Fly|Ride"] = 199.2, ["Neon"] = 284.81, ["Neon|Ride"] = 255.66, ["Mega"] = 1989.77, ["Mega|Ride"] = 2343.41, ["Mega|Fly|Ride"] = 1789.51}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 620.76, ["Fly"] = 675.94, ["Ride"] = 577.5, ["Fly|Ride"] = 603.74, ["Neon|Ride"] = 1447.59, ["Neon|Fly|Ride"] = 1113, ["Mega|Fly|Ride"] = 2884.88}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 34.38, ["Fly"] = 45.94, ["Ride"] = 45.83, ["Fly|Ride"] = 100.14, ["Neon"] = 206.67, ["Neon|Ride"] = 185.36, ["Neon|Fly|Ride"] = 254.94, ["Mega|Fly|Ride"] = 781.86}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17.55, ["Fly|Ride"] = 39.38, ["Neon"] = 10.5, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 31.59, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 104.96, ["Mega|Ride"] = 173.92, ["Mega|Fly|Ride"] = 191.61}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 39.77, ["Ride"] = 46.79, ["Fly|Ride"] = 244.13, ["Neon"] = 383.48, ["Neon|Ride"] = 773.31, ["Neon|Fly|Ride"] = 917.03, ["Mega"] = 1403.62, ["Mega|Fly|Ride"] = 1052.34}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 514.49, ["Fly"] = 568.81, ["Ride"] = 522.38, ["Fly|Ride"] = 511.88, ["Neon"] = 1755.43, ["Neon|Ride"] = 2027.88, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 6245.13}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 469.76, ["Ride"] = 553.88, ["Fly|Ride"] = 721.88, ["Neon"] = 3552.38, ["Mega|Fly|Ride"] = 9782.58}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 11.75, ["Fly"] = 19.69, ["Ride"] = 17.53, ["Fly|Ride"] = 38.07, ["Neon"] = 100.14, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 126, ["Mega|Fly|Ride"] = 429.28}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.55, ["Ride"] = 15.44, ["Fly|Ride"] = 49.01, ["Neon"] = 84.16, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 170.45, ["Mega"] = 710.49, ["Mega|Ride"] = 455.91, ["Mega|Fly|Ride"] = 284.41}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 19.59, ["Fly|Ride"] = 68.18, ["Neon"] = 10.9, ["Neon|Fly"] = 71.38, ["Neon|Ride"] = 38.36, ["Neon|Fly|Ride"] = 120.75, ["Mega"] = 105, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 24.94, ["Fly"] = 43.32, ["Ride"] = 34.13, ["Fly|Ride"] = 101.88, ["Neon|Ride"] = 191.63, ["Neon|Fly|Ride"] = 232.59, ["Mega|Fly|Ride"] = 776.24}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 24.86, ["Ride"] = 44.46, ["Fly|Ride"] = 624.47, ["Neon"] = 184.54, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1403.62, ["Mega|Ride"] = 992.76, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 8.53, ["Fly"] = 52.5, ["Ride"] = 27.54, ["Fly|Ride"] = 82.43, ["Neon"] = 65.62, ["Neon|Fly"] = 93.57, ["Neon|Ride"] = 62.99, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 393.75, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 414.06}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 28.65, ["Fly"] = 113.48, ["Ride"] = 34.84, ["Fly|Ride"] = 86.63, ["Neon"] = 248.35, ["Neon|Ride"] = 233.83, ["Neon|Fly|Ride"] = 232.89, ["Mega"] = 2100, ["Mega|Ride"] = 1216.47, ["Mega|Fly|Ride"] = 769.69}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.61, ["Fly"] = 16.8, ["Ride"] = 14.44, ["Fly|Ride"] = 42.03, ["Neon"] = 16.34, ["Neon|Ride"] = 27.08, ["Neon|Fly|Ride"] = 105, ["Mega"] = 241.04, ["Mega|Ride"] = 467.88, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.49, ["Fly"] = 41.56, ["Ride"] = 22.32, ["Fly|Ride"] = 33.12, ["Neon"] = 24.18, ["Neon|Fly"] = 156.73, ["Neon|Ride"] = 41.99, ["Neon|Fly|Ride"] = 144.37, ["Mega"] = 199.2, ["Mega|Fly"] = 1136.56, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 661.55}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 36.79, ["Fly"] = 39.37, ["Ride"] = 41.22, ["Fly|Ride"] = 72.96, ["Neon"] = 252.61, ["Neon|Ride"] = 213.39, ["Neon|Fly|Ride"] = 190.31, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1811.25, ["Fly"] = 1862.44, ["Ride"] = 1837.5, ["Fly|Ride"] = 1769.25, ["Neon|Fly|Ride"] = 3932.25, ["Mega|Fly|Ride"] = 14003.07}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 418.69, ["Fly"] = 624.46, ["Ride"] = 439.69, ["Fly|Ride"] = 456.59, ["Neon"] = 3118.76, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 1844.9, ["Mega|Fly|Ride"] = 6955.6}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 204.75, ["Ride"] = 241.77, ["Fly|Ride"] = 288.75, ["Neon"] = 1704.3, ["Neon|Ride"] = 885.94, ["Neon|Fly|Ride"] = 958.13, ["Mega|Fly|Ride"] = 3622.5}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 32.69}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 22.18, ["Fly"] = 65.63, ["Ride"] = 29.51, ["Fly|Ride"] = 109.94, ["Neon"] = 540.06, ["Neon|Ride"] = 900.89, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1232.85, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29824.9, ["Fly"] = 20998.69, ["Ride"] = 34781.25, ["Fly|Ride"] = 15743.36, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 164.07, ["Fly"] = 227.96, ["Ride"] = 177.19, ["Fly|Ride"] = 262.5, ["Neon"] = 639.12, ["Neon|Fly"] = 1101.58, ["Neon|Ride"] = 593.24, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 3125.24, ["Mega|Ride"] = 3125.24, ["Mega|Fly|Ride"] = 2132.82}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 284.41, ["Ride"] = 355.79, ["Fly|Ride"] = 469.76, ["Neon|Fly|Ride"] = 1704.3}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 94.5, ["Fly"] = 426.08, ["Ride"] = 100.14, ["Fly|Ride"] = 208.79, ["Neon|Ride"] = 406.87, ["Neon|Fly|Ride"] = 462.3, ["Mega"] = 1946.97, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 9.4, ["Fly"] = 57.53, ["Ride"] = 26.25, ["Fly|Ride"] = 85.23, ["Neon"] = 85.22, ["Neon|Ride"] = 108.21, ["Neon|Fly|Ride"] = 210, ["Mega"] = 622.13, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3929.51, ["Ride"] = 3346.88, ["Fly|Ride"] = 3675, ["Neon|Ride"] = 13208.18, ["Neon|Fly|Ride"] = 13492.58}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 20.9, ["Fly"] = 56.44, ["Ride"] = 23.63, ["Fly|Ride"] = 42, ["Neon"] = 235.43, ["Neon|Ride"] = 181.1, ["Neon|Fly|Ride"] = 150.94, ["Mega|Ride"] = 639.12, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 19.69, ["Fly"] = 53.03, ["Ride"] = 42, ["Fly|Ride"] = 78.75, ["Neon"] = 568.81, ["Neon|Fly|Ride"] = 170.45, ["Mega|Fly|Ride"] = 1402.43}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 525, ["Fly"] = 535.5, ["Ride"] = 577.5, ["Fly|Ride"] = 633.31, ["Neon"] = 1491.26, ["Neon|Fly"] = 1491.26, ["Neon|Ride"] = 1258.67, ["Neon|Fly|Ride"] = 1311.18, ["Mega|Ride"] = 6103.47, ["Mega|Fly|Ride"] = 4722.38}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 7.87, ["Fly"] = 23.57, ["Ride"] = 19.69, ["Fly|Ride"] = 31.5, ["Neon"] = 100.14, ["Neon|Ride"] = 78.38, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 605.04, ["Mega|Fly|Ride"] = 524.88}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 11.27, ["Ride"] = 28.67, ["Fly|Ride"] = 138.49, ["Neon"] = 67.12, ["Neon|Ride"] = 111.57, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 85.05, ["Fly"] = 233.89, ["Ride"] = 91.88, ["Fly|Ride"] = 165.38, ["Neon"] = 624.47, ["Neon|Ride"] = 568.81, ["Neon|Fly|Ride"] = 577.5, ["Mega|Fly|Ride"] = 1983.19}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 16.17, ["Fly"] = 92.92, ["Ride"] = 39.35, ["Fly|Ride"] = 143.73, ["Neon"] = 62.2, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 204.89, ["Mega|Fly"] = 523.69, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 346.5}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 4053, ["Ride"] = 3570.63, ["Fly|Ride"] = 3474.65, ["Neon"] = 12473.79, ["Neon|Ride"] = 17153.88, ["Neon|Fly|Ride"] = 7743.75, ["Mega"] = 63910.47, ["Mega|Fly|Ride"] = 31497.25}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 21, ["Fly"] = 49.01, ["Ride"] = 45.75, ["Fly|Ride"] = 88.48, ["Neon"] = 190.32, ["Neon|Ride"] = 233.18, ["Neon|Fly|Ride"] = 312.27, ["Mega|Fly|Ride"] = 1824.69}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7684.04, ["Fly"] = 5978.44, ["Ride"] = 7951.81, ["Fly|Ride"] = 6125.44, ["Neon|Fly|Ride"] = 15093.75, ["Mega|Fly|Ride"] = 57750}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.63, ["Fly"] = 17.06, ["Ride"] = 13, ["Fly|Ride"] = 31.59, ["Neon"] = 11.47, ["Neon|Fly"] = 71.38, ["Neon|Ride"] = 34.1, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 157.66, ["Mega|Ride"] = 142.75, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 15.64, ["Fly"] = 28.77, ["Ride"] = 17.49, ["Fly|Ride"] = 39.38, ["Neon"] = 142.75, ["Neon|Fly"] = 420.76, ["Neon|Ride"] = 568.81, ["Neon|Fly|Ride"] = 177.09, ["Mega|Ride"] = 1296.11, ["Mega|Fly|Ride"] = 391.13}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 12.26, ["Ride"] = 31.5, ["Fly|Ride"] = 94.5, ["Neon"] = 65.62, ["Neon|Ride"] = 105.27, ["Neon|Fly|Ride"] = 183.52, ["Mega|Ride"] = 624.63, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 25.36, ["Fly"] = 112.27, ["Ride"] = 30.09, ["Fly|Ride"] = 98.43, ["Neon"] = 105, ["Neon|Ride"] = 163.21, ["Neon|Fly|Ride"] = 309.8, ["Mega"] = 735, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 8.47, ["Fly"] = 21.19, ["Ride"] = 15.73, ["Fly|Ride"] = 32.82, ["Neon"] = 116.38, ["Neon|Ride"] = 92.69, ["Neon|Fly|Ride"] = 113.98, ["Mega"] = 1137.62, ["Mega|Ride"] = 617.81, ["Mega|Fly|Ride"] = 624.63}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3600.31}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 18.36}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 182.44, ["Fly"] = 327.03, ["Ride"] = 295.31, ["Fly|Ride"] = 288.67, ["Neon|Ride"] = 1704.3, ["Neon|Fly|Ride"] = 1560.36}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 11.54, ["Fly"] = 132.09, ["Ride"] = 32.81, ["Fly|Ride"] = 140.35, ["Neon"] = 107.16, ["Neon|Ride"] = 142.04, ["Neon|Fly|Ride"] = 296.65, ["Mega"] = 455.91, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 8.71}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 7.88, ["Ride"] = 26.24, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 852.15, ["Mega|Fly|Ride"] = 852.15}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2304.75}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 85.31, ["Ride"] = 146.85, ["Fly|Ride"] = 249.38, ["Neon"] = 706.13, ["Neon|Ride"] = 656.13, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1349.6}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 42, ["Ride"] = 85.23, ["Fly|Ride"] = 362.25, ["Neon"] = 328.13, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 706.22, ["Mega|Fly|Ride"] = 1252.39}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 159.97, ["Ride"] = 194.25, ["Fly|Ride"] = 269.64, ["Neon"] = 920.07, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 971.39, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 932.65, ["Fly"] = 2556.43, ["Ride"] = 976.5, ["Fly|Ride"] = 1076.25, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 21303.5}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 11.71, ["Fly"] = 28.77, ["Ride"] = 32.82, ["Fly|Ride"] = 86.63, ["Neon"] = 113.98, ["Neon|Ride"] = 156.73, ["Neon|Fly|Ride"] = 207.73, ["Mega"] = 935.75, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 568.81}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 391.12, ["Fly"] = 2100, ["Ride"] = 446.25, ["Fly|Ride"] = 479.07, ["Neon"] = 2513.83, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 2699.17, ["Mega|Fly|Ride"] = 9942.36}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 32.23}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 9.93, ["Ride"] = 27.4, ["Fly|Ride"] = 133.33, ["Neon"] = 49.48, ["Neon|Ride"] = 155.44, ["Neon|Fly|Ride"] = 496.39, ["Mega"] = 338.29, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 418.69}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 5.24, ["Fly"] = 350.82, ["Ride"] = 26.24, ["Fly|Ride"] = 65.63, ["Neon"] = 42.62, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 265.53, ["Mega|Ride"] = 280.74, ["Mega|Fly|Ride"] = 390.69}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 63.55}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 21.29, ["Ride"] = 25.55, ["Fly|Ride"] = 45.94, ["Neon"] = 142.75, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 199.2, ["Mega"] = 825.53, ["Mega|Ride"] = 1052.41, ["Mega|Fly|Ride"] = 1026.38}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 19.19, ["Fly"] = 26.25, ["Ride"] = 33.5, ["Fly|Ride"] = 59.07, ["Neon"] = 127.83, ["Neon|Fly"] = 142.75, ["Neon|Ride"] = 253.53, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 994.89, ["Mega|Ride"] = 824.46, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5196.45, ["Fly"] = 12993.75, ["Ride"] = 5512.49, ["Fly|Ride"] = 4725, ["Neon|Fly|Ride"] = 9579.94, ["Mega|Fly|Ride"] = 35437.5}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 6.57, ["Fly"] = 156.71, ["Ride"] = 24.61, ["Fly|Ride"] = 57.75, ["Neon"] = 28.71, ["Neon|Fly"] = 138.02, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 213.05, ["Mega|Ride"] = 220.5, ["Mega|Fly|Ride"] = 382.65}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 17.05}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 105, ["Fly"] = 377.09, ["Ride"] = 92.59, ["Fly|Ride"] = 210, ["Neon"] = 417.38, ["Neon|Ride"] = 395.07, ["Neon|Fly|Ride"] = 546, ["Mega"] = 2231.25, ["Mega|Fly|Ride"] = 2343.41}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 52.5, ["Fly"] = 157.5, ["Ride"] = 97.13, ["Fly|Ride"] = 218.69, ["Neon"] = 274.05, ["Neon|Ride"] = 220.49, ["Neon|Fly|Ride"] = 355.79, ["Mega"] = 1122.71, ["Mega|Ride"] = 1132.29, ["Mega|Fly|Ride"] = 1020.83}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 20.98, ["Fly"] = 54.42, ["Ride"] = 22.32, ["Fly|Ride"] = 62.2, ["Neon"] = 113.12, ["Neon|Ride"] = 102.27, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 590.63, ["Mega|Fly|Ride"] = 624.39}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.68, ["Fly"] = 26.23, ["Ride"] = 28.77, ["Fly|Ride"] = 65.62, ["Neon"] = 23.6, ["Neon|Fly"] = 156.73, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 105, ["Mega"] = 124.99, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 169.83, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 9.17, ["Fly"] = 127.83, ["Ride"] = 26.25, ["Fly|Ride"] = 68.13, ["Neon"] = 68.25, ["Neon|Ride"] = 63.77, ["Neon|Fly|Ride"] = 129.45, ["Mega"] = 467.88, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 505.64}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 13.99, ["Fly"] = 19.69, ["Ride"] = 23.56, ["Fly|Ride"] = 44.62, ["Neon"] = 142.74, ["Neon|Fly"] = 170.45, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 123.38, ["Mega|Fly|Ride"] = 511.3}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 199.5}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 7.04, ["Ride"] = 126, ["Fly|Ride"] = 710.49, ["Neon"] = 87.36, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 935.75, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 709.42}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 128.63, ["Ride"] = 133.33, ["Fly|Ride"] = 213.05, ["Neon|Ride"] = 1420.96}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 32.82, ["Ride"] = 51.44, ["Fly|Ride"] = 159.78, ["Neon"] = 229.69, ["Neon|Ride"] = 312.77, ["Neon|Fly|Ride"] = 302.27, ["Mega"] = 787.49, ["Mega|Ride"] = 977.84, ["Mega|Fly|Ride"] = 846.57}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 616.88, ["Fly"] = 731.07, ["Ride"] = 640.5, ["Fly|Ride"] = 630, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1745.63, ["Mega|Fly|Ride"] = 7306.35}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 214.2, ["Ride"] = 210, ["Fly|Ride"] = 210, ["Neon"] = 969.26, ["Neon|Ride"] = 967.17, ["Neon|Fly|Ride"] = 1150.41, ["Mega"] = 8379.75, ["Mega|Fly|Ride"] = 4685.71}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 74.82}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 7.61, ["Fly"] = 26.25, ["Ride"] = 21.32, ["Fly|Ride"] = 48.57, ["Neon"] = 92.69, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 92.3, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 351.75}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 339.94, ["Fly"] = 643.29, ["Ride"] = 326.82, ["Fly|Ride"] = 577.5, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 977.95, ["Mega|Fly|Ride"] = 4005.2}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 11.81}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 41.56, ["Fly"] = 459.38, ["Ride"] = 112.88, ["Fly|Ride"] = 210, ["Neon"] = 354.38, ["Neon|Fly"] = 1204.73, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 420, ["Mega"] = 1443.75, ["Mega|Ride"] = 1776.72, ["Mega|Fly|Ride"] = 1245.64}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 141.09, ["Ride"] = 170.63, ["Fly|Ride"] = 211.98, ["Neon|Ride"] = 994.89}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.93, ["Ride"] = 26.25, ["Fly|Ride"] = 70.22, ["Neon"] = 40.69, ["Neon|Ride"] = 62.86, ["Mega"] = 233.96, ["Mega|Ride"] = 226.7, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 13.75, ["Fly"] = 23.63, ["Ride"] = 26.93, ["Fly|Ride"] = 99.6, ["Neon"] = 92.69, ["Neon|Ride"] = 125.15, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 412.13, ["Mega|Ride"] = 583.73, ["Mega|Fly|Ride"] = 621.11}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 13.69, ["Ride"] = 53.81, ["Fly|Ride"] = 143.07, ["Neon"] = 108.55, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 194.25, ["Mega"] = 315, ["Mega|Ride"] = 421.1, ["Mega|Fly|Ride"] = 710.49}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.93, ["Fly"] = 340.46, ["Ride"] = 43.32, ["Fly|Ride"] = 124.35, ["Neon"] = 11.71, ["Neon|Fly"] = 100.11, ["Neon|Ride"] = 45.81, ["Neon|Fly|Ride"] = 129.89, ["Mega"] = 104.9, ["Mega|Fly"] = 188.99, ["Mega|Ride"] = 126.73, ["Mega|Fly|Ride"] = 238.33}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 313.69, ["Fly"] = 425.02, ["Ride"] = 291.38, ["Fly|Ride"] = 357, ["Neon|Ride"] = 1745.63, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 5645.43}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 40.49, ["Fly"] = 1050, ["Ride"] = 91.61, ["Fly|Ride"] = 183.75, ["Neon"] = 301.88, ["Neon|Ride"] = 325.5, ["Neon|Fly|Ride"] = 525, ["Mega"] = 1246.88, ["Mega|Ride"] = 1576.47, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 56.44, ["Ride"] = 73.41, ["Fly|Ride"] = 72.19, ["Neon"] = 469.76, ["Neon|Ride"] = 465.76, ["Neon|Fly|Ride"] = 388.5, ["Mega"] = 1622.35, ["Mega|Ride"] = 1669.14, ["Mega|Fly|Ride"] = 1414.58}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 17.06, ["Ride"] = 26.25, ["Fly|Ride"] = 71.38, ["Neon|Ride"] = 594.12, ["Neon|Fly|Ride"] = 481.47, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 15.44, ["Ride"] = 39.51, ["Fly|Ride"] = 65.63, ["Neon"] = 86.56, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 154.45, ["Mega"] = 353.07, ["Mega|Fly"] = 525, ["Mega|Ride"] = 379.72, ["Mega|Fly|Ride"] = 466.07}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.37, ["Fly"] = 53.18, ["Ride"] = 18.73, ["Fly|Ride"] = 46.03, ["Neon"] = 11.82, ["Neon|Ride"] = 30.37, ["Neon|Fly|Ride"] = 124.68, ["Mega"] = 103.76, ["Mega|Fly"] = 142.75, ["Mega|Ride"] = 125.9, ["Mega|Fly|Ride"] = 249.2}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 853.13, ["Fly"] = 1019.1, ["Ride"] = 868.17, ["Fly|Ride"] = 748.13, ["Neon"] = 3552.38, ["Neon|Ride"] = 2625, ["Neon|Fly|Ride"] = 1968.75, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 182.44, ["Fly"] = 500.5, ["Ride"] = 187.95, ["Fly|Ride"] = 189.25, ["Neon|Ride"] = 848.65, ["Neon|Fly|Ride"] = 892.5, ["Mega"] = 10651.75, ["Mega|Ride"] = 5926.75, ["Mega|Fly|Ride"] = 2571.35}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 78.33, ["Ride"] = 118.12, ["Fly|Ride"] = 142.12, ["Neon"] = 292.93, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1640.63, ["Mega|Ride"] = 1342.14, ["Mega|Fly|Ride"] = 1293.13}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 150.76, ["Fly"] = 314.24, ["Ride"] = 155.53, ["Fly|Ride"] = 202.12, ["Neon"] = 515.71, ["Neon|Ride"] = 728.59, ["Neon|Fly|Ride"] = 780.19, ["Mega"] = 5681.66, ["Mega|Fly|Ride"] = 2201.73}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 21.72, ["Ride"] = 24.62, ["Fly|Ride"] = 64.05, ["Neon"] = 109.72, ["Neon|Ride"] = 126.77, ["Neon|Fly|Ride"] = 170.63, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 227.07, ["Ride"] = 232.31, ["Fly|Ride"] = 409.04, ["Neon"] = 710.48, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 4127.82, ["Mega|Fly|Ride"] = 3052.81}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 66.94, ["Fly"] = 105, ["Ride"] = 95.11, ["Fly|Ride"] = 157.49, ["Neon|Ride"] = 419.86, ["Neon|Fly|Ride"] = 515.84}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1260, ["Ride"] = 1246.88, ["Fly|Ride"] = 1114.31, ["Neon"] = 13125, ["Neon|Fly|Ride"] = 4795.67, ["Mega"] = 51128.39, ["Mega|Fly|Ride"] = 19883.62}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 7.03, ["Fly"] = 57.44, ["Ride"] = 26.5, ["Fly|Ride"] = 87.97, ["Neon"] = 28.62, ["Neon|Fly"] = 122.48, ["Neon|Ride"] = 76.63, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 212.42, ["Mega|Ride"] = 261.18, ["Mega|Fly|Ride"] = 359.12}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 36.23, ["Ride"] = 53.62, ["Fly|Ride"] = 101.75, ["Neon"] = 315, ["Neon|Ride"] = 196.75, ["Neon|Fly|Ride"] = 291.38, ["Mega"] = 710.49, ["Mega|Ride"] = 903.28, ["Mega|Fly|Ride"] = 891.08}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 52.71, ["Fly"] = 56.43, ["Ride"] = 61.67, ["Fly|Ride"] = 69.21, ["Neon|Ride"] = 410.82, ["Neon|Fly|Ride"] = 283.82, ["Mega|Fly|Ride"] = 1378.07}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2369.59, ["Ride"] = 783.57, ["Fly|Ride"] = 784.88, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 525, ["Fly"] = 426.08, ["Ride"] = 451.65, ["Fly|Ride"] = 367.42, ["Neon|Ride"] = 1847.03, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7798.22}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 91.88, ["Fly"] = 142.75, ["Ride"] = 91.86, ["Fly|Ride"] = 170.45, ["Neon"] = 487.87, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 4231.88, ["Mega|Ride"] = 2103.74, ["Mega|Fly|Ride"] = 1783.69}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.98, ["Fly"] = 71.38, ["Ride"] = 20.98, ["Fly|Ride"] = 43.32, ["Neon"] = 75.55, ["Neon|Ride"] = 78.38, ["Neon|Fly|Ride"] = 142.54, ["Mega"] = 695.63, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 568.81}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 36.27, ["Fly"] = 55.2, ["Ride"] = 39.79, ["Fly|Ride"] = 84.99, ["Neon"] = 210, ["Neon|Fly"] = 284.41, ["Neon|Ride"] = 149.63, ["Neon|Fly|Ride"] = 217.31, ["Mega"] = 2077.69, ["Mega|Ride"] = 1214.32, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 845.25, ["Ride"] = 822.7, ["Fly|Ride"] = 906.93, ["Neon|Ride"] = 2939.99, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Fly|Ride"] = 13724.93}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 945}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4593.75, ["Ride"] = 4191.47, ["Fly|Ride"] = 3281.25, ["Neon|Ride"] = 30528.98, ["Neon|Fly|Ride"] = 22721.25, ["Mega|Fly|Ride"] = 90895.61}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 132.06, ["Fly"] = 210.71, ["Ride"] = 426.08, ["Fly|Ride"] = 380.63, ["Neon"] = 851.82, ["Neon|Ride"] = 1136.56, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 6391.06, ["Mega|Fly|Ride"] = 2840.83}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 65.56, ["Ride"] = 122.07, ["Fly|Ride"] = 157.5, ["Neon"] = 994.89, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 426.08, ["Mega|Ride"] = 2128.23, ["Mega|Fly|Ride"] = 3119.52}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 7.39, ["Fly"] = 46.65, ["Ride"] = 24.47, ["Fly|Ride"] = 57.7, ["Neon"] = 49.88, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 112.22, ["Neon|Fly|Ride"] = 147, ["Mega"] = 568.81, ["Mega|Ride"] = 568.81, ["Mega|Fly|Ride"] = 622.12}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 16.64, ["Fly"] = 33.04, ["Ride"] = 27.57, ["Fly|Ride"] = 52.5, ["Neon"] = 92.69, ["Neon|Ride"] = 185.36, ["Neon|Fly|Ride"] = 284.41, ["Mega"] = 1312.5, ["Mega|Ride"] = 681.73, ["Mega|Fly|Ride"] = 659.35}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 12.79, ["Fly"] = 142.75, ["Ride"] = 31.59, ["Fly|Ride"] = 104.81, ["Neon"] = 105.48, ["Neon|Ride"] = 108.57, ["Neon|Fly|Ride"] = 137.44, ["Mega|Ride"] = 469.76, ["Mega|Fly|Ride"] = 615.57}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 2.61, ["Fly"] = 39.38, ["Ride"] = 19.69, ["Fly|Ride"] = 85.23, ["Neon"] = 31.81, ["Neon|Ride"] = 40.47, ["Neon|Fly|Ride"] = 155.81, ["Mega"] = 210, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 22.44, ["Ride"] = 28.7, ["Fly|Ride"] = 97.07, ["Neon"] = 132.09, ["Neon|Ride"] = 286.5, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 590.63, ["Mega|Ride"] = 749.9, ["Mega|Fly|Ride"] = 739.24}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 187.95, ["Fly"] = 236.25, ["Ride"] = 211.32, ["Fly|Ride"] = 273, ["Neon"] = 728.1, ["Neon|Fly"] = 669.38, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 885.34, ["Mega"] = 5681.66, ["Mega|Ride"] = 4260.71, ["Mega|Fly|Ride"] = 2901.54}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 14.34, ["Ride"] = 11.82, ["Fly|Ride"] = 35.1, ["Neon"] = 15.26, ["Neon|Fly"] = 63.92, ["Neon|Ride"] = 31.59, ["Neon|Fly|Ride"] = 63, ["Mega"] = 157.5, ["Mega|Ride"] = 214.07, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 30.75, ["Fly"] = 106.74, ["Ride"] = 57.25, ["Fly|Ride"] = 102.27, ["Neon"] = 195.57, ["Neon|Ride"] = 167.98, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 523.16, ["Mega|Ride"] = 523.68, ["Mega|Fly|Ride"] = 574.59}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 761.25, ["Ride"] = 766.5, ["Fly|Ride"] = 728.44, ["Neon|Ride"] = 1786.32, ["Neon|Fly|Ride"] = 1463.1, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 20.57, ["Fly"] = 71.38, ["Ride"] = 32.11, ["Fly|Ride"] = 52.49, ["Neon"] = 212.38, ["Neon|Fly"] = 467.81, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 196.86, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 643.1}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 240.19, ["Fly"] = 258.57, ["Ride"] = 223.12, ["Fly|Ride"] = 264.92, ["Neon"] = 1420.96, ["Neon|Fly|Ride"] = 997.5}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 123.44, ["Fly"] = 116.8, ["Ride"] = 124.69, ["Fly|Ride"] = 137.66, ["Neon"] = 630.03, ["Neon|Fly"] = 647.64, ["Neon|Ride"] = 527.27, ["Neon|Fly|Ride"] = 511.88, ["Mega|Fly|Ride"] = 1942.5}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 524.99, ["Ride"] = 577.5, ["Fly|Ride"] = 651.91, ["Neon"] = 2074.97, ["Neon|Fly|Ride"] = 1987.62, ["Mega|Fly|Ride"] = 9357.38}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 16.1, ["Ride"] = 31.59, ["Neon"] = 78.84, ["Neon|Fly"] = 280.69, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 319.56, ["Mega|Ride"] = 360.05, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3478.13, ["Fly"] = 3939.31, ["Ride"] = 4200, ["Fly|Ride"] = 2884.61, ["Neon"] = 14812.55, ["Neon|Fly|Ride"] = 5040.79, ["Mega|Fly|Ride"] = 25402.13}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 57.75, ["Fly"] = 113.49, ["Ride"] = 78.75, ["Fly|Ride"] = 127.83, ["Neon"] = 394.78, ["Neon|Fly"] = 420.99, ["Neon|Ride"] = 381.27, ["Neon|Fly|Ride"] = 432.66, ["Mega|Fly|Ride"] = 1351.88}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 38.36, ["Ride"] = 20.9, ["Fly|Ride"] = 56.37, ["Neon"] = 13.11, ["Neon|Fly"] = 45.25, ["Neon|Ride"] = 28.69, ["Neon|Fly|Ride"] = 80.97, ["Mega"] = 102.64, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 152.57, ["Mega|Fly|Ride"] = 197.03}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 28.77, ["Fly|Ride"] = 148.08, ["Neon"] = 13.11, ["Neon|Ride"] = 63.92, ["Neon|Fly|Ride"] = 168.31, ["Mega"] = 124.58, ["Mega|Ride"] = 181.1, ["Mega|Fly|Ride"] = 318.5}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 40.49, ["Fly"] = 40.36, ["Ride"] = 35.44, ["Fly|Ride"] = 39.62, ["Neon|Ride"] = 242.87, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 988.5}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 390.94, ["Fly"] = 737.62, ["Ride"] = 656.25, ["Fly|Ride"] = 630, ["Neon"] = 5250, ["Neon|Ride"] = 3195.53, ["Neon|Fly|Ride"] = 3488.46, ["Mega"] = 15759.28, ["Mega|Fly|Ride"] = 8125.17}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3659.25, ["Ride"] = 4401.31, ["Fly|Ride"] = 4003.13}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 14.42, ["Fly"] = 26.66, ["Ride"] = 21.27, ["Fly|Ride"] = 47.22, ["Neon"] = 106.54, ["Neon|Ride"] = 139.2, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 2556.43, ["Mega|Ride"] = 2049.28, ["Mega|Fly|Ride"] = 617.59}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 12.57, ["Fly"] = 41.56, ["Ride"] = 26.25, ["Fly|Ride"] = 80.79, ["Neon"] = 101.16, ["Neon|Ride"] = 69.98, ["Neon|Fly|Ride"] = 144.09, ["Mega"] = 420.74, ["Mega|Ride"] = 421.82, ["Mega|Fly|Ride"] = 402.94}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 36.27, ["Fly"] = 62.99, ["Ride"] = 36.04, ["Fly|Ride"] = 63, ["Neon"] = 295.73, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 265.13, ["Mega|Fly|Ride"] = 826.06}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 157.66, ["Ride"] = 182.53, ["Fly|Ride"] = 233.4, ["Neon"] = 824.46, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 800.63, ["Mega"] = 10651.75, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.94, ["Ride"] = 28.77, ["Neon"] = 18.35, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 57.53, ["Mega"] = 110.83, ["Mega|Ride"] = 148.65, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 149.25, ["Fly"] = 240.75, ["Ride"] = 189.67, ["Fly|Ride"] = 203.44, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 795.39, ["Mega"] = 3505.5, ["Mega|Ride"] = 3263.71, ["Mega|Fly|Ride"] = 2493.74}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 19.83, ["Ride"] = 13.86, ["Fly|Ride"] = 32.82, ["Neon"] = 11.81, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 105, ["Mega"] = 210, ["Mega|Ride"] = 255.13, ["Mega|Fly|Ride"] = 282.18}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 258.44, ["Fly"] = 322.22, ["Ride"] = 223.37, ["Fly|Ride"] = 220.5, ["Neon"] = 1559.97, ["Neon|Fly|Ride"] = 1302, ["Mega"] = 10651.75, ["Mega|Fly|Ride"] = 4041.98}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 7.86, ["Fly"] = 28.77, ["Ride"] = 22.88, ["Fly|Ride"] = 71.38, ["Neon"] = 65.63, ["Neon|Fly"] = 297.04, ["Neon|Ride"] = 142.75, ["Neon|Fly|Ride"] = 157.66, ["Mega|Ride"] = 596.51, ["Mega|Fly|Ride"] = 507.04}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 18.17, ["Fly|Ride"] = 52.5, ["Neon"] = 6.57, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 44.2, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 80.97, ["Mega|Fly"] = 426.08, ["Mega|Ride"] = 95.88, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.62, ["Neon"] = 3.76, ["Mega"] = 26.25, ["Mega|Ride"] = 105.48, ["Mega|Fly|Ride"] = 134.23}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 3.94, ["Fly"] = 19.69, ["Ride"] = 23.63, ["Fly|Ride"] = 141.03, ["Neon"] = 4.46, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 63.17, ["Mega"] = 57.75, ["Mega|Fly"] = 155956.99, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 163.95}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 53.97, ["Fly"] = 100.14, ["Ride"] = 72.19, ["Fly|Ride"] = 131.25, ["Neon"] = 249.37, ["Neon|Ride"] = 275.26, ["Neon|Fly|Ride"] = 314.85, ["Mega|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 1135.32}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.51, ["Fly|Ride"] = 40.49, ["Neon"] = 8.52, ["Neon|Ride"] = 20.33, ["Neon|Fly|Ride"] = 133.96, ["Mega"] = 129.84, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 10.48, ["Ride"] = 76.27, ["Fly|Ride"] = 213.05, ["Neon"] = 57.32, ["Neon|Ride"] = 122.07, ["Mega"] = 353.73, ["Mega|Ride"] = 212.55, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.52, ["Neon|Ride"] = 30.9, ["Neon|Fly|Ride"] = 241.81, ["Mega"] = 15.75, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 170.09}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.05, ["Fly"] = 15.32, ["Ride"] = 10.49, ["Fly|Ride"] = 36.23, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 11.46, ["Neon|Fly|Ride"] = 65.61, ["Mega"] = 9.19, ["Mega|Fly"] = 41.56, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 48.57}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 21.32, ["Ride"] = 11.82, ["Fly|Ride"] = 41.56, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 12.99, ["Neon|Fly|Ride"] = 37.7, ["Mega"] = 21.32, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 44.58, ["Mega|Fly|Ride"] = 117.9}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 13.12, ["Mega|Fly"] = 85.23, ["Mega|Ride"] = 75.65, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.79, ["Ride"] = 13.96, ["Fly|Ride"] = 107.63, ["Neon"] = 6.38, ["Neon|Ride"] = 48.55, ["Neon|Fly|Ride"] = 70.46, ["Mega"] = 18.38, ["Mega|Fly"] = 91.87, ["Mega|Ride"] = 57.53, ["Mega|Fly|Ride"] = 107.89}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Ride"] = 27.71, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 14.44, ["Mega|Ride"] = 86.63, ["Mega|Fly|Ride"] = 213.05}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 21.32, ["Fly|Ride"] = 45.06, ["Neon"] = 3.94, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 20.82, ["Neon|Fly|Ride"] = 66.86, ["Mega"] = 37.23, ["Mega|Fly"] = 82.3, ["Mega|Ride"] = 52.97, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 16.25, ["Neon|Fly|Ride"] = 312.32, ["Mega"] = 11.81, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Fly|Ride"] = 283.35, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 140.44, ["Mega|Ride"] = 170.45, ["Mega|Fly|Ride"] = 199.2}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 3.82, ["Ride"] = 56.43, ["Neon"] = 31.98}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 28.77, ["Neon"] = 2.1, ["Neon|Ride"] = 34.07, ["Mega"] = 28.77, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 280.17}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.05, ["Fly"] = 15.7, ["Ride"] = 13.13, ["Neon"] = 2.1, ["Neon|Fly"] = 31.43, ["Neon|Ride"] = 15.7, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 7.69, ["Mega|Fly"] = 53.27, ["Mega|Ride"] = 18.73, ["Mega|Fly|Ride"] = 62.91}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.72, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Fly|Ride"] = 45.94, ["Neon"] = 17.55, ["Neon|Ride"] = 57.53, ["Mega"] = 157.5, ["Mega|Ride"] = 491.28}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 23.45, ["Fly|Ride"] = 55.41, ["Neon"] = 3.93, ["Neon|Ride"] = 42, ["Mega"] = 32.82, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 5.25, ["Ride"] = 59.07, ["Neon"] = 7.87, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 66.81, ["Mega|Ride"] = 127.83, ["Mega|Fly|Ride"] = 335.07}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 22.16, ["Fly|Ride"] = 193.88, ["Neon"] = 8.81, ["Neon|Fly"] = 92.39, ["Neon|Ride"] = 42.62, ["Neon|Fly|Ride"] = 213.05, ["Mega"] = 42.62, ["Mega|Fly|Ride"] = 426.08}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.05, ["Fly"] = 11.82, ["Ride"] = 12.16, ["Fly|Ride"] = 17.07, ["Neon"] = 2.1, ["Neon|Fly"] = 12.24, ["Neon|Ride"] = 11.73, ["Neon|Fly|Ride"] = 25.72, ["Mega"] = 12.99, ["Mega|Fly"] = 23.45, ["Mega|Ride"] = 14.44, ["Mega|Fly|Ride"] = 42.66}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.17, ["Ride"] = 27.57, ["Fly|Ride"] = 40.69, ["Neon"] = 9.13, ["Neon|Ride"] = 106.5, ["Mega"] = 140.38, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 127.83}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.1, ["Fly"] = 112.88, ["Ride"] = 18.38, ["Neon"] = 28.77, ["Neon|Ride"] = 91.23, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 277.39, ["Mega|Ride"] = 269, ["Mega|Fly|Ride"] = 521.73}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 14.26, ["Ride"] = 10.63, ["Fly|Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 15.99, ["Neon|Fly|Ride"] = 42, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 36.09, ["Mega|Fly|Ride"] = 72.33}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.63, ["Ride"] = 31.5, ["Neon"] = 3.97, ["Neon|Fly"] = 78.72, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 105, ["Mega"] = 28.76, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 7.76, ["Neon|Fly"] = 75.65, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 311.26, ["Mega"] = 23.63, ["Mega|Ride"] = 43.6, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 34.05, ["Neon"] = 2.1, ["Neon|Fly"] = 42.62, ["Neon|Ride"] = 26.17, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 10.47, ["Mega|Fly"] = 42.62, ["Mega|Ride"] = 36.41, ["Mega|Fly|Ride"] = 142.75}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Ride"] = 12.77, ["Fly|Ride"] = 78.84, ["Neon"] = 7.87, ["Neon|Fly"] = 42.62, ["Neon|Ride"] = 15.91, ["Neon|Fly|Ride"] = 88.91, ["Mega"] = 72.44, ["Mega|Fly"] = 75.65, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 500.63}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 14.96, ["Fly|Ride"] = 142.75, ["Neon"] = 7.88, ["Neon|Ride"] = 31.17, ["Mega"] = 37.7, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 187.16}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 15.68, ["Ride"] = 13.21, ["Fly|Ride"] = 46.79, ["Neon"] = 4.76, ["Neon|Fly"] = 71.38, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 61.8, ["Mega|Fly"] = 113.98, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 5.16, ["Ride"] = 112.92, ["Neon"] = 39.37, ["Mega"] = 296.63, ["Mega|Ride"] = 369.01, ["Mega|Fly|Ride"] = 1171.71}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 11.82, ["Fly|Ride"] = 56.44, ["Neon"] = 6.23, ["Neon|Fly"] = 83.1, ["Neon|Ride"] = 16, ["Neon|Fly|Ride"] = 139.72, ["Mega"] = 141.75, ["Mega|Ride"] = 113.6, ["Mega|Fly|Ride"] = 301.77}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.49, ["Fly"] = 28.08, ["Ride"] = 30.87, ["Fly|Ride"] = 39.77, ["Neon"] = 16, ["Neon|Fly"] = 23.4, ["Neon|Ride"] = 27.71, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 161.44, ["Mega|Ride"] = 273, ["Mega|Fly|Ride"] = 194.24}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Fly|Ride"] = 105, ["Neon"] = 39.16, ["Neon|Fly"] = 185.36, ["Mega"] = 284.41, ["Mega|Ride"] = 104.99}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 7.87, ["Neon"] = 156.71, ["Mega|Ride"] = 347.26, ["Mega|Fly|Ride"] = 423.95}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 13.02, ["Mega"] = 302.52, ["Mega|Ride"] = 369.63}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 15.75, ["Fly"] = 17.55, ["Ride"] = 61.8, ["Neon"] = 57.53, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 140.38, ["Mega"] = 236.25, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 305.82}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.62, ["Neon"] = 2.1, ["Neon|Ride"] = 34.13, ["Mega"] = 14.33, ["Mega|Fly"] = 142.75, ["Mega|Ride"] = 84.16, ["Mega|Fly|Ride"] = 710.07}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 52.56}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.92, ["Fly"] = 19.69, ["Ride"] = 23.63, ["Fly|Ride"] = 42, ["Neon"] = 19.69, ["Neon|Ride"] = 37.17, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 340.88, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 311.03}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 16, ["Fly|Ride"] = 42.62, ["Neon"] = 2.5, ["Neon|Ride"] = 39.17, ["Neon|Fly|Ride"] = 78.39, ["Mega"] = 22.3, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 126}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Fly|Ride"] = 388.59, ["Neon"] = 4.68, ["Neon|Ride"] = 34.06, ["Mega"] = 33.49, ["Mega|Ride"] = 42.58, ["Mega|Fly|Ride"] = 116.45}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 14.37, ["Neon|Ride"] = 21.06, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 106.54, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 6.03, ["Neon|Fly|Ride"] = 173.25, ["Mega"] = 261.85}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 35.44, ["Mega"] = 13.49, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.96, ["Fly|Ride"] = 57.53, ["Neon"] = 2.91, ["Neon|Fly"] = 29.29, ["Neon|Ride"] = 28.08, ["Neon|Fly|Ride"] = 66.15, ["Mega"] = 38.04, ["Mega|Fly"] = 46.8, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 91.77}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 12.79, ["Fly|Ride"] = 42.62, ["Neon"] = 6.34, ["Neon|Fly"] = 71.38, ["Neon|Ride"] = 19.4, ["Neon|Fly|Ride"] = 44.08, ["Mega"] = 68.18, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 106.54, ["Neon"] = 3.94, ["Neon|Ride"] = 23.45, ["Neon|Fly|Ride"] = 63.9, ["Mega"] = 19.67, ["Mega|Fly"] = 36.23, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 106.32}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Ride"] = 71.38, ["Neon|Fly|Ride"] = 127.83, ["Mega"] = 26.25, ["Mega|Fly"] = 72.44, ["Mega|Ride"] = 37.44, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 19.65, ["Ride"] = 19.19, ["Fly|Ride"] = 36.74, ["Neon"] = 4.87, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.45, ["Neon|Fly|Ride"] = 51.1, ["Mega"] = 20.9, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 86.63}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 18.77, ["Mega|Fly"] = 52.5, ["Mega|Ride"] = 254.59}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.72, ["Neon|Fly"] = 63.92, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 420, ["Mega"] = 21, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 22.52, ["Ride"] = 17.55, ["Fly|Ride"] = 85.23, ["Neon"] = 3.93, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 53.27, ["Mega"] = 26.25, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 93.19}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 4.88, ["Ride"] = 59.07, ["Fly|Ride"] = 156.71, ["Neon"] = 84.97, ["Neon|Ride"] = 52.5, ["Mega"] = 393.75, ["Mega|Ride"] = 460.04, ["Mega|Fly|Ride"] = 611.43}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 54.33, ["Fly|Ride"] = 196.88, ["Neon"] = 93.35, ["Mega"] = 426.08, ["Mega|Ride"] = 343.23, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.41, ["Ride"] = 19.69, ["Fly|Ride"] = 426.05, ["Neon"] = 18.38, ["Neon|Ride"] = 46.8, ["Mega"] = 249.38, ["Mega|Ride"] = 155.4, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.05, ["Fly"] = 9.19, ["Ride"] = 15.75, ["Fly|Ride"] = 24.93, ["Neon"] = 2.1, ["Neon|Fly"] = 9.85, ["Neon|Ride"] = 9.45, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 10.5, ["Mega|Fly"] = 24.57, ["Mega|Ride"] = 15.75, ["Mega|Fly|Ride"] = 44.09}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Ride"] = 55.13, ["Neon"] = 2.61, ["Neon|Fly"] = 142.75, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.18, ["Mega|Ride"] = 156.76}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 22.24, ["Neon|Ride"] = 31.98, ["Neon|Fly|Ride"] = 78.94, ["Mega"] = 11.8, ["Mega|Ride"] = 45.83, ["Mega|Fly|Ride"] = 205.2}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 2.24, ["Neon|Fly"] = 60.9, ["Mega"] = 10.5, ["Mega|Fly"] = 37.3, ["Mega|Ride"] = 45.34, ["Mega|Fly|Ride"] = 213.05}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 17.14, ["Fly|Ride"] = 54.97, ["Neon"] = 8.66, ["Neon|Fly"] = 77.62, ["Neon|Ride"] = 22.23, ["Neon|Fly|Ride"] = 57.73, ["Mega"] = 111.41, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 213.21}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 141.72, ["Fly"] = 284.41, ["Ride"] = 218.67, ["Fly|Ride"] = 268.44, ["Neon"] = 1306.98, ["Neon|Ride"] = 994.89, ["Neon|Fly|Ride"] = 1065.2, ["Mega"] = 8521.41, ["Mega|Fly|Ride"] = 2556.43}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 52.5, ["Neon"] = 11.17, ["Neon|Ride"] = 49.01, ["Mega"] = 72.53, ["Mega|Ride"] = 92.69, ["Mega|Fly|Ride"] = 393.65}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 6.57, ["Fly"] = 103.68, ["Ride"] = 24.04, ["Fly|Ride"] = 71.38, ["Neon"] = 28.69, ["Neon|Ride"] = 168, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 369.63, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.65, ["Fly|Ride"] = 34.1, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 40.49, ["Mega|Ride"] = 71.38, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 123.57, ["Neon"] = 7.82, ["Neon|Fly"] = 42.62, ["Neon|Ride"] = 103.52, ["Mega"] = 90.57, ["Mega|Ride"] = 187.16}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.5, ["Fly"] = 22.32, ["Ride"] = 17.55, ["Fly|Ride"] = 39.34, ["Neon"] = 31.4, ["Neon|Ride"] = 23, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 144.38, ["Mega|Ride"] = 280.05, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.63, ["Ride"] = 26.17, ["Fly|Ride"] = 97.68, ["Neon"] = 46.23, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 632.72, ["Mega"] = 328.13, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.11, ["Fly|Ride"] = 30.19, ["Neon"] = 21.32, ["Neon|Fly"] = 57.53, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 233.96, ["Mega|Fly"] = 211.99, ["Mega|Ride"] = 398.5, ["Mega|Fly|Ride"] = 157.35}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 52.5, ["Fly"] = 78.75, ["Ride"] = 83.92, ["Fly|Ride"] = 131.24, ["Neon"] = 266.26, ["Neon|Fly"] = 357.87, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 341.23, ["Mega|Ride"] = 1562.63, ["Mega|Fly|Ride"] = 1354.5}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 199.5, ["Fly"] = 261.19, ["Ride"] = 207.64, ["Fly|Ride"] = 273.53, ["Neon"] = 1136.56, ["Neon|Ride"] = 1136.56, ["Neon|Fly|Ride"] = 994.89, ["Mega"] = 10651.75, ["Mega|Fly|Ride"] = 3549.18}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 57.75, ["Fly"] = 90.57, ["Ride"] = 72.19, ["Fly|Ride"] = 89.25, ["Neon"] = 282.97, ["Neon|Ride"] = 271.68, ["Neon|Fly|Ride"] = 278.25, ["Mega"] = 1163.18, ["Mega|Fly|Ride"] = 1057.08}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 8.53, ["Fly"] = 19.66, ["Ride"] = 19.19, ["Neon"] = 11.8, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 113.98, ["Mega"] = 142.58, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 233.96}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 7.54, ["Ride"] = 23.08, ["Fly|Ride"] = 78.75, ["Neon"] = 63.93, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 199.2, ["Mega"] = 275.63, ["Mega|Ride"] = 283.12, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 17.55, ["Fly|Ride"] = 50.09, ["Neon"] = 2.61, ["Neon|Ride"] = 15.96, ["Neon|Fly|Ride"] = 105, ["Mega"] = 26.25, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 63.17, ["Mega|Fly|Ride"] = 156.59}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 5.58, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 103.69, ["Neon"] = 105, ["Neon|Ride"] = 146.82, ["Neon|Fly|Ride"] = 112.92, ["Mega"] = 359.1, ["Mega|Ride"] = 259.68, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.63, ["Fly"] = 16, ["Ride"] = 16.89, ["Fly|Ride"] = 28.77, ["Neon"] = 10.5, ["Neon|Ride"] = 31.98, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 124.69, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 6.41, ["Ride"] = 21, ["Fly|Ride"] = 328.13, ["Neon"] = 13.12, ["Neon|Ride"] = 54.28, ["Neon|Fly|Ride"] = 426.08, ["Mega|Ride"] = 197.7, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.77, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 71.38, ["Mega"] = 12.79, ["Mega|Ride"] = 28.77, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 56.44, ["Ride"] = 19.19, ["Fly|Ride"] = 57.53, ["Neon"] = 6.39, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 69.09, ["Mega"] = 133.88, ["Mega|Ride"] = 91.39, ["Mega|Fly|Ride"] = 142.75}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.92, ["Ride"] = 18.25, ["Fly|Ride"] = 42.62, ["Neon"] = 31.34, ["Neon|Ride"] = 57.53, ["Neon|Fly|Ride"] = 57.53, ["Mega"] = 85.23, ["Mega|Fly|Ride"] = 177.06}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 98.41, ["Fly"] = 144.41, ["Ride"] = 162.75, ["Fly|Ride"] = 182.7, ["Neon"] = 516.88, ["Neon|Ride"] = 465.94, ["Neon|Fly|Ride"] = 510.56, ["Mega"] = 1992.96, ["Mega|Fly|Ride"] = 1824.38}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 5.54, ["Ride"] = 36.12, ["Fly|Ride"] = 206.07, ["Neon"] = 56.43, ["Neon|Ride"] = 106.54, ["Neon|Fly|Ride"] = 284.41, ["Mega"] = 262.49, ["Mega|Ride"] = 369.63, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Fly|Ride"] = 63.89, ["Neon"] = 25.53, ["Neon|Ride"] = 43.89, ["Neon|Fly|Ride"] = 63, ["Mega"] = 249.9, ["Mega|Ride"] = 249.26, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 17.38, ["Ride"] = 49.13, ["Fly|Ride"] = 156.19, ["Neon"] = 39.38, ["Neon|Ride"] = 91.77, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 421.82, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 567.14}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 5.25}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 3.94, ["Ride"] = 21.32, ["Fly|Ride"] = 71.38, ["Neon"] = 27.34, ["Neon|Ride"] = 426.08, ["Neon|Fly|Ride"] = 568.81, ["Mega"] = 275.63, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 586.04}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 21.57, ["Fly"] = 32.82, ["Ride"] = 25.38, ["Fly|Ride"] = 45.94, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 105.48, ["Neon|Fly|Ride"] = 126.36, ["Mega"] = 2130.37, ["Mega|Ride"] = 696.64, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 57.53, ["Neon"] = 3.56, ["Neon|Ride"] = 36.23, ["Neon|Fly|Ride"] = 93.64, ["Mega"] = 19.5, ["Mega|Ride"] = 48.56, ["Mega|Fly|Ride"] = 151.28}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 7.88, ["Fly"] = 31.98, ["Ride"] = 28.5, ["Neon"] = 70.18, ["Neon|Ride"] = 233.91, ["Neon|Fly|Ride"] = 233.96, ["Mega"] = 233.5, ["Mega|Fly"] = 390.69, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 362.17}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.41, ["Fly|Ride"] = 52.5, ["Neon"] = 11.71, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 104.77, ["Mega|Ride"] = 128.63, ["Mega|Fly|Ride"] = 166.95}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 2.97, ["Neon|Ride"] = 24.98, ["Mega"] = 26.17, ["Mega|Ride"] = 60.29, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 20.98, ["Fly"] = 156.71, ["Ride"] = 69.57, ["Fly|Ride"] = 218.69, ["Neon"] = 173.34, ["Neon|Ride"] = 280.88, ["Mega"] = 710.49, ["Mega|Ride"] = 692.64, ["Mega|Fly|Ride"] = 817.57}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.35, ["Ride"] = 49.01, ["Fly|Ride"] = 209.99, ["Neon"] = 42.62, ["Neon|Ride"] = 79.9, ["Mega"] = 192.47, ["Mega|Ride"] = 309.69, ["Mega|Fly|Ride"] = 994.89}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 3.56, ["Fly"] = 74.82, ["Ride"] = 42.55, ["Fly|Ride"] = 84.15, ["Neon"] = 42.9, ["Neon|Fly"] = 109.94, ["Neon|Ride"] = 57.47, ["Neon|Fly|Ride"] = 93.59, ["Mega"] = 321.57, ["Mega|Ride"] = 293.35, ["Mega|Fly|Ride"] = 415.31}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 49.88, ["Fly"] = 210.93, ["Ride"] = 84, ["Fly|Ride"] = 178.96, ["Neon"] = 420.99, ["Neon|Ride"] = 426.08, ["Mega|Ride"] = 1794.3, ["Mega|Fly|Ride"] = 1690.45}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 14.41, ["Fly"] = 91.88, ["Ride"] = 45.94, ["Fly|Ride"] = 88.91, ["Neon"] = 77.44, ["Neon|Ride"] = 95.82, ["Neon|Fly|Ride"] = 154.56, ["Mega"] = 291.37, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 59.01, ["Fly"] = 116.95, ["Ride"] = 95.18, ["Fly|Ride"] = 141.74, ["Neon"] = 210, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 330.75, ["Mega"] = 852.15, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 842.63}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 15.73, ["Fly"] = 79.9, ["Ride"] = 45.62, ["Fly|Ride"] = 152.03, ["Neon"] = 68.25, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 95.88, ["Neon|Fly|Ride"] = 125.16, ["Mega"] = 314.99, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 7.86, ["Fly"] = 28.88, ["Ride"] = 45.94, ["Fly|Ride"] = 105, ["Neon"] = 26.25, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 561.46, ["Mega"] = 630.47, ["Mega|Ride"] = 1065.2, ["Mega|Fly|Ride"] = 397.7}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 8.54, ["Fly"] = 42, ["Ride"] = 53.82, ["Fly|Ride"] = 142.75, ["Neon"] = 49.87, ["Neon|Ride"] = 108.94, ["Neon|Fly|Ride"] = 524.93, ["Mega"] = 288.14, ["Mega|Ride"] = 261.42, ["Mega|Fly|Ride"] = 313.93}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.4, ["Ride"] = 31.77, ["Fly|Ride"] = 59.07, ["Neon"] = 50.09, ["Neon|Ride"] = 78.38, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 210, ["Mega|Fly"] = 568.81, ["Mega|Ride"] = 283.63, ["Mega|Fly|Ride"] = 483}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5397.26, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 12.48, ["Mega|Fly"] = 86.58, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.52, ["Ride"] = 45.94, ["Neon"] = 9.19, ["Neon|Fly"] = 36.23, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 91.86, ["Mega"] = 109.96, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 276.96}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 63.92, ["Neon"] = 23.26, ["Neon|Ride"] = 70.91, ["Neon|Fly|Ride"] = 211.99, ["Mega"] = 187.16, ["Mega|Ride"] = 398.39}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.93, ["Ride"] = 31.59, ["Neon"] = 13.13, ["Neon|Ride"] = 57.28, ["Neon|Fly|Ride"] = 283.35, ["Mega"] = 97.13, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 199.2}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 448.88, ["Ride"] = 484.32, ["Fly|Ride"] = 577.5, ["Neon|Ride"] = 1548.75, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 4.94, ["Fly"] = 56.26, ["Ride"] = 21, ["Fly|Ride"] = 63.16, ["Neon"] = 19.66, ["Neon|Ride"] = 63.82, ["Neon|Fly|Ride"] = 85.23, ["Mega"] = 140.62, ["Mega|Ride"] = 284.41, ["Mega|Fly|Ride"] = 325.5}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 6.29, ["Fly"] = 70.79, ["Ride"] = 28.35, ["Fly|Ride"] = 85.23, ["Neon"] = 65.63, ["Neon|Fly"] = 315, ["Neon|Ride"] = 83.05, ["Neon|Fly|Ride"] = 108.84, ["Mega"] = 262.5, ["Mega|Ride"] = 297.11, ["Mega|Fly|Ride"] = 328.2}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.63, ["Fly"] = 91.88, ["Ride"] = 23.23, ["Fly|Ride"] = 319.56, ["Neon"] = 12.86, ["Neon|Ride"] = 121.45, ["Mega"] = 113.98, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.95, ["Ride"] = 21.62, ["Fly|Ride"] = 142.75, ["Neon"] = 3.94, ["Neon|Fly"] = 42.57, ["Neon|Ride"] = 25.55, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 45.91, ["Mega|Fly"] = 202.4, ["Mega|Ride"] = 91.61, ["Mega|Fly|Ride"] = 190.82}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 22.18, ["Neon"] = 3.78, ["Neon|Ride"] = 23.41, ["Neon|Fly|Ride"] = 116.66, ["Mega"] = 17.07, ["Mega|Ride"] = 39.17, ["Mega|Fly|Ride"] = 185.35}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1603.88}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 11.73, ["Ride"] = 31.49, ["Neon"] = 85.25, ["Neon|Fly"] = 142.75, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 142.25, ["Mega"] = 561.1, ["Mega|Ride"] = 401.26, ["Mega|Fly|Ride"] = 270.58}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 5.92, ["Neon|Ride"] = 57.53, ["Neon|Fly|Ride"] = 125.16, ["Mega"] = 32.43, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 223.79}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.62, ["Ride"] = 18.47, ["Fly|Ride"] = 525, ["Neon"] = 4.72, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 84, ["Mega"] = 39.38, ["Mega|Ride"] = 140.43, ["Mega|Fly|Ride"] = 230.03}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 401.63, ["Ride"] = 434.11, ["Fly|Ride"] = 469.67, ["Neon"] = 1331.49, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1420.96, ["Mega|Fly|Ride"] = 7655.43}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 4.7, ["Fly"] = 196.88, ["Ride"] = 59.07, ["Fly|Ride"] = 142.75, ["Neon"] = 23.08, ["Neon|Ride"] = 131.25, ["Mega"] = 241.5, ["Mega|Ride"] = 258.56}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 28.77, ["Neon"] = 3.72, ["Neon|Fly"] = 233.89, ["Neon|Ride"] = 22.04, ["Neon|Fly|Ride"] = 98.01, ["Mega"] = 23.63, ["Mega|Fly"] = 189, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.05, ["Ride"] = 852.15, ["Neon"] = 3.15, ["Neon|Ride"] = 50.3, ["Mega"] = 18.27, ["Mega|Ride"] = 123.37, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 12.45, ["Fly"] = 78.7, ["Ride"] = 36.99, ["Fly|Ride"] = 142.75, ["Neon"] = 19.11, ["Neon|Ride"] = 110.8, ["Neon|Fly|Ride"] = 234.94, ["Mega"] = 211.32, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 309.7}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 11.82, ["Neon"] = 64.45, ["Neon|Fly|Ride"] = 852.15, ["Mega"] = 390.69, ["Mega|Ride"] = 568.81, ["Mega|Fly|Ride"] = 621.02}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 4.27, ["Neon"] = 106.53, ["Mega"] = 568.81, ["Mega|Ride"] = 359.55, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 6.36, ["Ride"] = 21.31, ["Fly|Ride"] = 233.55, ["Neon"] = 39.38, ["Neon|Ride"] = 109.87, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 566.69, ["Mega|Ride"] = 478.07, ["Mega|Fly|Ride"] = 509.16}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 568.81, ["Neon"] = 1312.5, ["Neon|Ride"] = 1231.36, ["Neon|Fly|Ride"] = 1360.12, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.1, ["Ride"] = 19.67, ["Fly|Ride"] = 35.44, ["Neon"] = 23.63, ["Neon|Ride"] = 39.77, ["Neon|Fly|Ride"] = 212.63, ["Mega"] = 700.66, ["Mega|Ride"] = 142.75, ["Mega|Fly|Ride"] = 251.4}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 6.57, ["Ride"] = 52.08, ["Fly|Ride"] = 100.14, ["Mega"] = 240.75, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 5.07, ["Ride"] = 30.19, ["Fly|Ride"] = 100.14, ["Neon"] = 22.3, ["Neon|Ride"] = 51.14, ["Mega"] = 133.07, ["Mega|Ride"] = 142.74, ["Mega|Fly|Ride"] = 258.56}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.43, ["Ride"] = 30.24, ["Fly|Ride"] = 99.75, ["Neon"] = 7.82, ["Neon|Fly"] = 140.62, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 35.44, ["Mega|Fly"] = 125.71, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 136.36}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 23.61, ["Ride"] = 80.96, ["Neon"] = 180.95, ["Neon|Ride"] = 196.75, ["Neon|Fly|Ride"] = 273, ["Mega"] = 2493.75, ["Mega|Ride"] = 935.75, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 584.7, ["Ride"] = 21.2, ["Fly|Ride"] = 72.08, ["Neon"] = 7.87, ["Neon|Fly"] = 185.36, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 93.14, ["Mega"] = 43.29, ["Mega|Ride"] = 79.2, ["Mega|Fly|Ride"] = 127.81}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 16.09, ["Neon"] = 3.29, ["Neon|Fly"] = 137.82, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 155.76, ["Mega"] = 29.77, ["Mega|Fly"] = 71.22, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 61.69, ["Ride"] = 28.72, ["Fly|Ride"] = 262.5, ["Neon"] = 7.09, ["Neon|Ride"] = 26.22, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 39.38, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 57.64, ["Fly"] = 121.45, ["Ride"] = 83.99, ["Fly|Ride"] = 110.14, ["Neon"] = 240.77, ["Neon|Ride"] = 225.84, ["Neon|Fly|Ride"] = 718.6, ["Mega|Ride"] = 958.67, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 266.97, ["Ride"] = 288.44, ["Fly|Ride"] = 355.79, ["Neon"] = 1144.01, ["Neon|Ride"] = 935.6, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12782.11, ["Mega|Fly|Ride"] = 5458.87}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.24, ["Neon"] = 15.75, ["Neon|Ride"] = 85.23, ["Mega"] = 117.36, ["Mega|Fly"] = 312.32, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 4.81, ["Neon"] = 14.43, ["Neon|Ride"] = 114.9, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 77.44, ["Mega|Ride"] = 201.12, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.14, ["Fly"] = 155.19, ["Ride"] = 55.13, ["Neon"] = 28.77, ["Mega"] = 475.79, ["Mega|Ride"] = 337.84}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 52.5, ["Neon"] = 5.25, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 84.84, ["Mega"] = 31.05, ["Mega|Ride"] = 55.64, ["Mega|Fly|Ride"] = 224.2}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 3.67, ["Mega"] = 32.82, ["Mega|Ride"] = 142.75, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Ride"] = 16.65, ["Fly|Ride"] = 45.85, ["Neon"] = 3.68, ["Neon|Ride"] = 44.24, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 31.59, ["Mega|Fly"] = 91.63, ["Mega|Ride"] = 45.91, ["Mega|Fly|Ride"] = 254.84}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 15.88, ["Fly|Ride"] = 56.02, ["Neon"] = 7.61, ["Neon|Fly"] = 31.59, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 84.15, ["Mega"] = 127.83, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 24.94, ["Fly"] = 100.14, ["Ride"] = 39.77, ["Fly|Ride"] = 84.27, ["Neon"] = 125.16, ["Neon|Ride"] = 127.83, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 360.93, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 67.78, ["Fly"] = 100.14, ["Ride"] = 89.15, ["Fly|Ride"] = 127.32, ["Neon"] = 426.08, ["Neon|Ride"] = 334.69, ["Neon|Fly|Ride"] = 341.25, ["Mega|Ride"] = 1562.63, ["Mega|Fly|Ride"] = 1299.38}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 3.6, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 264.36, ["Mega"] = 39.38, ["Mega|Ride"] = 91.35, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 22.01, ["Ride"] = 11.65, ["Fly|Ride"] = 39.26, ["Neon"] = 3.76, ["Neon|Fly"] = 10.5, ["Neon|Ride"] = 15.78, ["Neon|Fly|Ride"] = 38, ["Mega"] = 30.15, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.1, ["Ride"] = 41.76, ["Fly|Ride"] = 131.25, ["Neon"] = 26.25, ["Neon|Ride"] = 36.23, ["Mega"] = 581.44, ["Mega|Ride"] = 624.63, ["Mega|Fly|Ride"] = 490.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 170.45, ["Fly"] = 312.38, ["Ride"] = 206.38, ["Fly|Ride"] = 340.88, ["Neon|Ride"] = 1491.26, ["Mega"] = 6249.39, ["Mega|Fly|Ride"] = 6817.13}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 19.11, ["Fly"] = 209.89, ["Ride"] = 52.5, ["Fly|Ride"] = 144.25, ["Neon"] = 227.96, ["Neon|Ride"] = 189, ["Neon|Fly|Ride"] = 313.69, ["Mega|Ride"] = 690.93, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.05, ["Ride"] = 19.28, ["Fly|Ride"] = 57.53, ["Neon"] = 6.45, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 113.98, ["Mega"] = 73.35, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 215.82}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.63, ["Fly"] = 212.66, ["Ride"] = 15.96, ["Neon"] = 15.64, ["Neon|Ride"] = 85.23, ["Mega"] = 211.32, ["Mega|Ride"] = 437.48}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 18, ["Fly"] = 259.92, ["Ride"] = 27.57, ["Fly|Ride"] = 59.07, ["Neon"] = 322.76, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 284.41, ["Mega"] = 2556.43, ["Mega|Ride"] = 535.5, ["Mega|Fly|Ride"] = 897.16}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 77.44, ["Fly"] = 467.77, ["Ride"] = 54.15, ["Fly|Ride"] = 155.09, ["Neon"] = 425.97, ["Neon|Ride"] = 465.47, ["Neon|Fly|Ride"] = 431.82, ["Mega"] = 3125.24, ["Mega|Fly|Ride"] = 2184.96}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 247.11, ["Fly"] = 507.04, ["Ride"] = 273, ["Fly|Ride"] = 341.25, ["Neon"] = 967.1, ["Neon|Ride"] = 973.59, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 3742.97}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 8.9, ["Fly"] = 39.38, ["Ride"] = 48.09, ["Neon"] = 76.33, ["Neon|Fly"] = 71.38, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 780.19, ["Mega"] = 367.5, ["Mega|Ride"] = 467.92, ["Mega|Fly|Ride"] = 442.67}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 18.38, ["Fly|Ride"] = 40.42, ["Neon"] = 4.64, ["Neon|Fly"] = 71.38, ["Neon|Ride"] = 12.8, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 63.89, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.63, ["Fly"] = 33.48, ["Ride"] = 16.96, ["Fly|Ride"] = 46.52, ["Neon"] = 16.35, ["Neon|Ride"] = 26.78, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 170.46, ["Mega|Ride"] = 183.58, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 270.38, ["Fly"] = 396.26, ["Ride"] = 301.88, ["Fly|Ride"] = 437.36, ["Neon"] = 1610.56, ["Neon|Ride"] = 1551.38, ["Mega|Fly|Ride"] = 6078.96}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Ride"] = 203.51, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 23.61, ["Mega|Ride"] = 131.23}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 14.44, ["Fly|Ride"] = 55.13, ["Neon"] = 21.07, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 249.38, ["Mega|Ride"] = 168.82, ["Mega|Fly|Ride"] = 238.52}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 13.13, ["Ride"] = 141.64, ["Neon"] = 104.98, ["Neon|Ride"] = 79.9, ["Neon|Fly|Ride"] = 105, ["Mega"] = 494.74, ["Mega|Ride"] = 483.89, ["Mega|Fly|Ride"] = 562.58}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 77.43, ["Fly"] = 126.76, ["Ride"] = 78.75, ["Fly|Ride"] = 137.82, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1244.15}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 18.35, ["Fly"] = 25.45, ["Ride"] = 19.48, ["Fly|Ride"] = 57.53, ["Neon"] = 66.94, ["Neon|Ride"] = 61.8, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 710.49, ["Mega|Ride"] = 375.06, ["Mega|Fly|Ride"] = 392.7}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 42.62, ["Neon"] = 2.1, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 197.3, ["Mega"] = 23.12, ["Mega|Fly|Ride"] = 426.08}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 2.63, ["Neon|Ride"] = 20.26, ["Neon|Fly|Ride"] = 68.06, ["Mega"] = 19.34, ["Mega|Ride"] = 37.3, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 4.65, ["Ride"] = 32.82, ["Fly|Ride"] = 131.25, ["Neon"] = 17.07, ["Neon|Fly"] = 116.13, ["Neon|Ride"] = 53.82, ["Neon|Fly|Ride"] = 169.83, ["Mega"] = 110.45, ["Mega|Ride"] = 152.25, ["Mega|Fly|Ride"] = 247.11}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1338.75, ["Ride"] = 1338.75, ["Fly|Ride"] = 1703.22, ["Neon"] = 3959.79, ["Neon|Ride"] = 4260.71, ["Neon|Fly|Ride"] = 4203.94, ["Mega"] = 18321.02, ["Mega|Fly|Ride"] = 11550}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 420, ["Ride"] = 447.57, ["Fly|Ride"] = 540.32, ["Neon|Ride"] = 2338.96, ["Neon|Fly|Ride"] = 1874.25, ["Mega"] = 14036.08, ["Mega|Fly|Ride"] = 6211.69}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 312.24, ["Ride"] = 326.68, ["Fly|Ride"] = 380.63, ["Neon"] = 577.5, ["Neon|Ride"] = 763.24, ["Neon|Fly|Ride"] = 738.94, ["Mega|Fly|Ride"] = 2428.13}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 236.25, ["Fly"] = 389.88, ["Ride"] = 318.94, ["Fly|Ride"] = 393.75, ["Neon"] = 853.12, ["Neon|Fly"] = 3118.76, ["Neon|Ride"] = 813.75, ["Neon|Fly|Ride"] = 813.75, ["Mega"] = 5681.66, ["Mega|Fly|Ride"] = 2745.7}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.5, ["Ride"] = 16, ["Fly|Ride"] = 32.66, ["Neon"] = 5.25, ["Neon|Fly"] = 156.73, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 54.64, ["Mega"] = 66.7, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 108.66}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 208.95, ["Fly"] = 284.41, ["Ride"] = 210, ["Fly|Ride"] = 257.25, ["Neon"] = 839.37, ["Neon|Ride"] = 739.24, ["Neon|Fly|Ride"] = 914.17, ["Mega"] = 2954.81, ["Mega|Ride"] = 4545.11, ["Mega|Fly|Ride"] = 2400.57}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 78.66, ["Ride"] = 17.46, ["Fly|Ride"] = 156.71, ["Neon"] = 6.4, ["Neon|Ride"] = 24.68, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 46.23, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 231.67}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.59, ["Fly|Ride"] = 49.79, ["Neon"] = 8.52, ["Neon|Ride"] = 52.98, ["Neon|Fly|Ride"] = 71.38, ["Mega"] = 125.71, ["Mega|Ride"] = 134.23, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 3.94, ["Mega"] = 26.25, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 32.81, ["Ride"] = 66.94, ["Fly|Ride"] = 383.48, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 2130.37, ["Mega|Ride"] = 897.75, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 14.44, ["Neon"] = 40.48, ["Neon|Fly|Ride"] = 284.41, ["Mega"] = 142.75, ["Mega|Ride"] = 298.26}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 3.33, ["Neon|Fly"] = 45.83, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 22.24, ["Mega|Fly"] = 106.54, ["Mega|Ride"] = 142.75, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 17.07, ["Fly|Ride"] = 32.82, ["Neon"] = 6.4, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 23.26, ["Neon|Fly|Ride"] = 53.76, ["Mega"] = 51.96, ["Mega|Fly"] = 157.66, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 147}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 2.61, ["Fly"] = 56.21, ["Ride"] = 30.49, ["Fly|Ride"] = 52.5, ["Neon"] = 26.29, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 251.79, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 426.08}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 10.5, ["Ride"] = 42.58, ["Neon"] = 116.95, ["Neon|Ride"] = 63.16, ["Mega"] = 288.75, ["Mega|Ride"] = 340.88, ["Mega|Fly|Ride"] = 568.81}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 52.5, ["Neon"] = 21.04, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 701.82, ["Mega"] = 309.75, ["Mega|Ride"] = 452.68, ["Mega|Fly|Ride"] = 426.08}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 20.25, ["Fly|Ride"] = 84, ["Neon"] = 3.94, ["Neon|Ride"] = 25.58, ["Neon|Fly|Ride"] = 170.45, ["Mega"] = 38.06, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 319.56}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 142.58, ["Fly"] = 202.86, ["Ride"] = 177.19, ["Fly|Ride"] = 213.23, ["Neon"] = 1231.32, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 603.75, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 8521.41, ["Mega|Fly|Ride"] = 3263.71}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 13.11, ["Fly|Ride"] = 48.93, ["Neon"] = 3.44, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 31.5, ["Mega|Ride"] = 36.3, ["Mega|Fly|Ride"] = 115.06}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 5.2, ["Fly"] = 78.37, ["Ride"] = 69.57, ["Fly|Ride"] = 142.75, ["Neon"] = 49.23, ["Neon|Ride"] = 104.41, ["Neon|Fly|Ride"] = 284.41, ["Mega"] = 272.88, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 23.63, ["Ride"] = 65.79, ["Fly|Ride"] = 170.63, ["Neon"] = 262.5, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 430.35, ["Mega"] = 696.89, ["Mega|Ride"] = 812.44, ["Mega|Fly|Ride"] = 779.72}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 152.32, ["Ride"] = 207.38, ["Fly|Ride"] = 288.75, ["Neon"] = 975.72, ["Neon|Ride"] = 834.75, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 3018.75}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 11.73, ["Neon"] = 50.09, ["Neon|Ride"] = 100.14, ["Mega"] = 288.75, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 710.49}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 15.74, ["Fly"] = 85.23, ["Ride"] = 28.77, ["Fly|Ride"] = 638.05, ["Neon"] = 104.9, ["Neon|Ride"] = 199.2, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 598.49, ["Mega|Ride"] = 901.83, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 918.75, ["Fly"] = 1439.82, ["Ride"] = 918.75, ["Fly|Ride"] = 1172.06, ["Neon|Ride"] = 4260.71, ["Neon|Fly|Ride"] = 3279.94, ["Mega|Fly|Ride"] = 13125}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 6.56, ["Fly"] = 16.52, ["Ride"] = 23.55, ["Fly|Ride"] = 45.94, ["Neon"] = 24.44, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 78.11, ["Neon|Fly|Ride"] = 193.88, ["Mega"] = 127.83, ["Mega|Fly"] = 568.81, ["Mega|Ride"] = 160.13, ["Mega|Fly|Ride"] = 327.03}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 4.13, ["Fly"] = 14060.32, ["Ride"] = 35.43, ["Neon"] = 36.22, ["Neon|Ride"] = 63.81, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 213.05, ["Mega|Ride"] = 216.51, ["Mega|Fly|Ride"] = 227.96}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Fly"] = 91.23, ["Ride"] = 18.8, ["Fly|Ride"] = 942.38, ["Neon"] = 9.56, ["Neon|Ride"] = 30.54, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 52.5, ["Mega|Ride"] = 139.92, ["Mega|Fly|Ride"] = 312.32}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 8.34, ["Ride"] = 28.6, ["Fly|Ride"] = 127.26, ["Neon"] = 58.98, ["Neon|Ride"] = 76.59, ["Neon|Fly|Ride"] = 164.06, ["Mega"] = 326.71, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 24.51, ["Ride"] = 18.21, ["Fly|Ride"] = 38.99, ["Neon"] = 15.75, ["Neon|Fly"] = 196.87, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 140.33, ["Mega|Ride"] = 284.41, ["Mega|Fly|Ride"] = 212.03}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 17.41, ["Neon"] = 6.9, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 26.17, ["Neon|Fly|Ride"] = 31.6, ["Mega"] = 61.66, ["Mega|Ride"] = 87.36, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 144.38, ["Ride"] = 149.14, ["Fly|Ride"] = 264.17, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1337.87, ["Mega|Fly|Ride"] = 2618.22}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 9.52, ["Neon|Fly"] = 78.37, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 138.49, ["Mega"] = 77.44, ["Mega|Fly"] = 142.75, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 213.05}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 6.41, ["Fly"] = 408.19, ["Neon"] = 59.07, ["Neon|Ride"] = 313.38, ["Neon|Fly|Ride"] = 109.96, ["Mega"] = 177.19, ["Mega|Ride"] = 169.67, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.93, ["Fly"] = 48.81, ["Ride"] = 24.94, ["Neon"] = 14.79, ["Neon|Ride"] = 39.38, ["Mega"] = 117.36, ["Mega|Ride"] = 127.83, ["Mega|Fly|Ride"] = 325.17}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 99.74, ["Fly"] = 174.7, ["Ride"] = 137.69, ["Fly|Ride"] = 308.44, ["Neon"] = 311.27, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 546, ["Mega"] = 1704.3, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 24.92, ["Ride"] = 39.38, ["Fly|Ride"] = 530.25, ["Neon"] = 98.44, ["Neon|Ride"] = 79.9, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 710.49, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 552.57}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 15.36, ["Ride"] = 32.45, ["Fly|Ride"] = 61.8, ["Neon"] = 71.35, ["Neon|Ride"] = 100.14, ["Neon|Fly|Ride"] = 160.13, ["Mega"] = 435.75, ["Mega|Ride"] = 351.75, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.59, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.72, ["Mega"] = 31.42, ["Mega|Ride"] = 74.52}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 60.38, ["Fly"] = 106.16, ["Ride"] = 116.95, ["Fly|Ride"] = 231, ["Neon"] = 262.5, ["Neon|Fly"] = 427.28, ["Neon|Ride"] = 339.6, ["Neon|Fly|Ride"] = 334.36, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.16, ["Neon"] = 3.94, ["Neon|Fly|Ride"] = 588, ["Mega"] = 57.53}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 8.6, ["Fly"] = 133.33, ["Ride"] = 24.94, ["Fly|Ride"] = 57.52, ["Neon"] = 63.92, ["Neon|Ride"] = 71.38, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 380.63, ["Mega|Ride"] = 142.74, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 28.18, ["Ride"] = 72.19, ["Fly|Ride"] = 131.25, ["Neon"] = 211.76, ["Neon|Ride"] = 241.13, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 918.75, ["Mega|Fly|Ride"] = 1038.56}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.05, ["Fly"] = 11.82, ["Ride"] = 14.44, ["Fly|Ride"] = 25.56, ["Neon"] = 2.1, ["Neon|Fly"] = 27.55, ["Neon|Ride"] = 16, ["Neon|Fly|Ride"] = 30.06, ["Mega"] = 18.61, ["Mega|Fly"] = 33.04, ["Mega|Ride"] = 23.41, ["Mega|Fly|Ride"] = 57.75}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.63, ["Ride"] = 24.93, ["Fly|Ride"] = 98.65, ["Neon"] = 15.74, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 96.5, ["Mega"] = 124.69, ["Mega|Ride"] = 264.17, ["Mega|Fly|Ride"] = 249.26}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 11.8, ["Ride"] = 39.38, ["Neon"] = 119.44, ["Neon|Ride"] = 156.73, ["Neon|Fly|Ride"] = 623.15, ["Mega"] = 393.75, ["Mega|Ride"] = 507.55, ["Mega|Fly|Ride"] = 568.32}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 23.09, ["Fly|Ride"] = 213.05, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 78.39, ["Mega"] = 17.41, ["Mega|Ride"] = 38.22, ["Mega|Fly|Ride"] = 331.73}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 4.27, ["Fly"] = 210, ["Ride"] = 20.78, ["Fly|Ride"] = 78.75, ["Neon"] = 21, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 381.4, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 425.02}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 9.19, ["Fly"] = 42.68, ["Ride"] = 15.74, ["Fly|Ride"] = 107.63, ["Neon"] = 49.88, ["Neon|Ride"] = 96.95, ["Neon|Fly|Ride"] = 113.98, ["Mega|Fly|Ride"] = 420.37}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 6.57, ["Ride"] = 27.71, ["Fly|Ride"] = 78.48, ["Neon"] = 15.42, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 39.22, ["Mega"] = 157.47, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 245.44}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 17.54, ["Fly"] = 2130.37, ["Ride"] = 109.94, ["Neon"] = 76.65, ["Neon|Ride"] = 189.58, ["Neon|Fly|Ride"] = 6237.87, ["Mega"] = 340.78, ["Mega|Ride"] = 374.73, ["Mega|Fly|Ride"] = 348.16}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 17.71, ["Fly|Ride"] = 126.29, ["Neon"] = 5.23, ["Neon|Ride"] = 39.38, ["Mega"] = 72.19, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.05, ["Ride"] = 39.38, ["Neon"] = 4.7, ["Mega"] = 23.41, ["Mega|Ride"] = 173.1, ["Mega|Fly|Ride"] = 425.02}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 29.82}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 43.3, ["Fly"] = 91.88, ["Ride"] = 67.12, ["Fly|Ride"] = 110.25, ["Neon"] = 210, ["Neon|Ride"] = 157.66, ["Neon|Fly|Ride"] = 1065.2, ["Mega|Ride"] = 1133.35, ["Mega|Fly|Ride"] = 750.75}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.59, ["Neon"] = 2.1, ["Neon|Ride"] = 28.86, ["Mega"] = 15.75, ["Mega|Ride"] = 57.28, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 425.55, ["Ride"] = 510.56, ["Fly|Ride"] = 589.32, ["Neon"] = 1562.63, ["Neon|Ride"] = 2273.1, ["Neon|Fly|Ride"] = 1562.63, ["Mega"] = 17042.81, ["Mega|Fly|Ride"] = 5674.19}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 3.75, ["Fly"] = 14.44, ["Ride"] = 26.25, ["Fly|Ride"] = 78.84, ["Neon"] = 19.59, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 109.96, ["Mega"] = 196.88, ["Mega|Fly|Ride"] = 520.42}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 3.82, ["Fly"] = 91.88, ["Ride"] = 17.48, ["Fly|Ride"] = 31.49, ["Neon"] = 18.72, ["Neon|Ride"] = 37.28, ["Neon|Fly|Ride"] = 78.38, ["Mega"] = 141.75, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 15.15, ["Ride"] = 59.07, ["Fly|Ride"] = 59.07, ["Neon"] = 57.86, ["Neon|Ride"] = 84.96, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 795.71, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 518.43}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 31.49, ["Fly|Ride"] = 393.75, ["Neon"] = 19.67, ["Neon|Ride"] = 65.63, ["Mega"] = 210, ["Mega|Ride"] = 144.87, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 10.21, ["Ride"] = 57.38, ["Fly|Ride"] = 125.14, ["Neon"] = 54.66, ["Neon|Fly"] = 108.94, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 547.52, ["Mega"] = 398.39, ["Mega|Ride"] = 328, ["Mega|Fly|Ride"] = 487.6}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.91, ["Fly"] = 105, ["Ride"] = 22.19, ["Fly|Ride"] = 59.07, ["Neon"] = 11.7, ["Neon|Ride"] = 63.16, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 170.61, ["Mega|Fly"] = 492.13, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 312.32}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.05, ["Fly"] = 8.53, ["Ride"] = 15.88, ["Fly|Ride"] = 76.71, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 11.63, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 12.79, ["Mega|Fly"] = 37.09, ["Mega|Ride"] = 34.1, ["Mega|Fly|Ride"] = 113.98}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 12.5, ["Fly"] = 52.5, ["Ride"] = 38.74, ["Fly|Ride"] = 157.94, ["Neon"] = 28.65, ["Neon|Fly"] = 390.63, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 112.22, ["Mega|Ride"] = 223.7, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 260.93, ["Ride"] = 313.95, ["Fly|Ride"] = 351.52, ["Neon"] = 1480.5, ["Neon|Ride"] = 989.63, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 4073.71}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 74.24, ["Ride"] = 110.25, ["Fly|Ride"] = 7810.94, ["Neon"] = 360.94, ["Neon|Ride"] = 341.25, ["Neon|Fly|Ride"] = 469.76, ["Mega"] = 2840.83, ["Mega|Ride"] = 3360, ["Mega|Fly|Ride"] = 1526.46}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 11.82, ["Fly|Ride"] = 39.34, ["Neon"] = 13.12, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 42, ["Mega"] = 57.53, ["Mega|Fly"] = 211.99, ["Mega|Ride"] = 92.69, ["Mega|Fly|Ride"] = 157.66}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 16.27, ["Ride"] = 10.58, ["Fly|Ride"] = 31.65, ["Neon"] = 4.47, ["Neon|Fly"] = 10.66, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 46.71, ["Mega"] = 60.38, ["Mega|Fly"] = 142.75, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 150.68}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 98.44, ["Neon"] = 14.04, ["Neon|Fly|Ride"] = 213.05, ["Mega"] = 131.25, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 173.13}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 255.66, ["Fly"] = 350.82, ["Ride"] = 275.63, ["Fly|Ride"] = 344.46, ["Neon"] = 1403.27, ["Neon|Ride"] = 1064.12, ["Neon|Fly|Ride"] = 1103.82, ["Mega|Fly|Ride"] = 3906}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 16.3, ["Ride"] = 12.85, ["Fly|Ride"] = 32.82, ["Neon"] = 15.3, ["Neon|Fly"] = 156.71, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 60.38, ["Mega"] = 213.05, ["Mega|Ride"] = 267.38, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.92, ["Fly|Ride"] = 213.05, ["Neon"] = 15.64, ["Neon|Ride"] = 49.01, ["Neon|Fly|Ride"] = 213.05, ["Mega"] = 197.39, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 233.96}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 78.37, ["Neon"] = 5.13, ["Neon|Ride"] = 26.52, ["Mega"] = 39.38, ["Mega|Ride"] = 70.32, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 14.44, ["Fly"] = 46.36, ["Ride"] = 18.73, ["Fly|Ride"] = 55.13, ["Neon"] = 74.85, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 125.69, ["Mega"] = 741.46, ["Mega|Ride"] = 426.08, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 31.49, ["Ride"] = 73.5, ["Fly|Ride"] = 169.15, ["Neon"] = 98.34, ["Neon|Ride"] = 185.1, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 368.27, ["Mega|Fly"] = 2236.88, ["Mega|Ride"] = 341.56, ["Mega|Fly|Ride"] = 517.1}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 19.05, ["Fly"] = 156.71, ["Ride"] = 43.32, ["Fly|Ride"] = 57.75, ["Neon"] = 380.63, ["Neon|Ride"] = 165.52, ["Neon|Fly|Ride"] = 199.37, ["Mega"] = 1050.28, ["Mega|Ride"] = 945, ["Mega|Fly|Ride"] = 710.49}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.05, ["Fly"] = 12.71, ["Ride"] = 12.52, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 32.8, ["Mega"] = 16, ["Mega|Ride"] = 39.67, ["Mega|Fly|Ride"] = 77.44}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 155.16, ["Fly"] = 236.24, ["Ride"] = 194.25, ["Fly|Ride"] = 242.82, ["Neon"] = 779.05, ["Neon|Ride"] = 589.32, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3266.9}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 7.69, ["Fly"] = 31.5, ["Ride"] = 36.01, ["Fly|Ride"] = 102.27, ["Neon"] = 63.53, ["Neon|Ride"] = 52.5, ["Mega"] = 710.49, ["Mega|Ride"] = 452.29, ["Mega|Fly|Ride"] = 490}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 15.88, ["Ride"] = 12.78, ["Fly|Ride"] = 59.07, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 71.38, ["Mega"] = 61.69, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 146.22}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.77, ["Ride"] = 15.54, ["Fly|Ride"] = 42.62, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 20.11, ["Neon|Fly|Ride"] = 69.65, ["Mega"] = 15.96, ["Mega|Fly"] = 139.55, ["Mega|Ride"] = 37.28, ["Mega|Fly|Ride"] = 104.4}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 27.62, ["Fly|Ride"] = 141.91, ["Neon"] = 14.13, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 105.48, ["Mega"] = 143.11, ["Mega|Ride"] = 144.27, ["Mega|Fly|Ride"] = 444.49}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 5.65, ["Fly"] = 18.41, ["Ride"] = 24.5, ["Fly|Ride"] = 64.37, ["Neon"] = 31.84, ["Neon|Ride"] = 54.97, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 383.48, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 3.94, ["Ride"] = 39.38, ["Neon"] = 28.77, ["Neon|Ride"] = 142.75, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 275.63, ["Mega|Ride"] = 203.54, ["Mega|Fly|Ride"] = 292.9}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 31.98, ["Neon|Fly|Ride"] = 85.23, ["Mega"] = 20.77, ["Mega|Fly|Ride"] = 117.84}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 5.67, ["Ride"] = 24.75, ["Fly|Ride"] = 95.88, ["Neon"] = 17.1, ["Neon|Fly"] = 102.27, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 113.59, ["Mega"] = 113.98, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 225.84}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 31.59, ["Neon"] = 3.29, ["Neon|Ride"] = 63.55, ["Mega"] = 19.69, ["Mega|Ride"] = 56.42, ["Mega|Fly|Ride"] = 127.83}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 39.97, ["Ride"] = 21.32, ["Neon"] = 2.63, ["Neon|Ride"] = 20.6, ["Neon|Fly|Ride"] = 67.12, ["Mega"] = 46.45, ["Mega|Ride"] = 56.1, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1088.07, ["Ride"] = 1035.57, ["Fly|Ride"] = 1278.22, ["Neon|Ride"] = 2625, ["Neon|Fly|Ride"] = 4647.38, ["Mega|Fly|Ride"] = 15623.99}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 14.15, ["Ride"] = 13, ["Fly|Ride"] = 28.88, ["Neon"] = 16.7, ["Neon|Fly"] = 35.44, ["Neon|Ride"] = 28.39, ["Neon|Fly|Ride"] = 70.88, ["Mega|Ride"] = 191.75, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.62, ["Neon"] = 3.94, ["Neon|Ride"] = 52.5, ["Mega"] = 27.71, ["Mega|Fly"] = 315, ["Mega|Ride"] = 143.11, ["Mega|Fly|Ride"] = 303.19}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 4.99, ["Ride"] = 14.44, ["Fly|Ride"] = 51.19, ["Neon"] = 23.61, ["Neon|Ride"] = 34.05, ["Neon|Fly|Ride"] = 101.14, ["Mega"] = 382.41, ["Mega|Ride"] = 228.38, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.05, ["Fly"] = 18.47, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 4.7, ["Neon|Fly"] = 25.74, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 56.43, ["Mega"] = 56.22, ["Mega|Fly"] = 149.14, ["Mega|Ride"] = 61.8, ["Mega|Fly|Ride"] = 143.07}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 39.87, ["Fly"] = 142.75, ["Ride"] = 83.1, ["Fly|Ride"] = 374.21, ["Neon"] = 170.63, ["Neon|Ride"] = 341.25, ["Mega"] = 769.13, ["Mega|Ride"] = 733.69, ["Mega|Fly|Ride"] = 891.08}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 28.77, ["Ride"] = 15.74, ["Neon"] = 6.41, ["Neon|Ride"] = 26.25, ["Mega"] = 55.13, ["Mega|Ride"] = 155.47, ["Mega|Fly|Ride"] = 269.06}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 6.3, ["Fly"] = 73.41, ["Ride"] = 38.36, ["Fly|Ride"] = 131.25, ["Neon"] = 15.75, ["Neon|Fly"] = 46.79, ["Neon|Ride"] = 41.56, ["Neon|Fly|Ride"] = 120.91, ["Mega"] = 131.25, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 131.24, ["Fly|Ride"] = 65.63, ["Neon"] = 16.84, ["Neon|Fly"] = 63.16, ["Neon|Ride"] = 284.41, ["Mega"] = 83.1, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.75, ["Neon"] = 2.1, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 27.19, ["Mega|Fly"] = 426.08, ["Mega|Ride"] = 45.93, ["Mega|Fly|Ride"] = 160.29}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 14.26, ["Fly"] = 22.32, ["Ride"] = 15.74, ["Fly|Ride"] = 34.5, ["Neon"] = 72.44, ["Neon|Ride"] = 106.4, ["Neon|Fly|Ride"] = 119.43, ["Mega"] = 368.57, ["Mega|Ride"] = 284.41, ["Mega|Fly|Ride"] = 394.98}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 800.63, ["Ride"] = 899.07, ["Fly|Ride"] = 984.38, ["Neon"] = 1904.44, ["Neon|Ride"] = 1703.62, ["Neon|Fly|Ride"] = 1962.85, ["Mega"] = 7812, ["Mega|Ride"] = 5250, ["Mega|Fly|Ride"] = 4714.5}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.05, ["Fly"] = 17.28, ["Ride"] = 17.55, ["Fly|Ride"] = 44.75, ["Neon"] = 3.63, ["Neon|Fly"] = 28.77, ["Neon|Ride"] = 17.52, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 47.25, ["Mega|Ride"] = 50.93, ["Mega|Fly|Ride"] = 127.84}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 4.5, ["Ride"] = 39.38, ["Fly|Ride"] = 116.82, ["Neon"] = 26.23, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 161.91, ["Mega"] = 144.38, ["Mega|Ride"] = 195.44, ["Mega|Fly|Ride"] = 199.2}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 47.77, ["Fly"] = 118.23, ["Ride"] = 78.75, ["Fly|Ride"] = 110.8, ["Neon"] = 459.38, ["Neon|Ride"] = 236.24, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 2963.97, ["Mega|Fly|Ride"] = 2040.94}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 36.75, ["Ride"] = 36.75, ["Fly|Ride"] = 98.44, ["Neon"] = 142.75, ["Neon|Ride"] = 150.48, ["Neon|Fly|Ride"] = 710.49, ["Mega"] = 638.51, ["Mega|Ride"] = 710.49, ["Mega|Fly|Ride"] = 754.64}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 9.06, ["Ride"] = 42.62, ["Fly|Ride"] = 198.96, ["Neon"] = 54.9, ["Neon|Ride"] = 100.14, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 262.5, ["Mega|Ride"] = 452.61, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 29.59, ["Fly"] = 113.84, ["Ride"] = 112.35, ["Neon"] = 65.58, ["Neon|Ride"] = 359.05, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 306.48, ["Mega|Ride"] = 312.32, ["Mega|Fly|Ride"] = 532.23}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 26.17, ["Neon"] = 207.61, ["Neon|Ride"] = 283.4, ["Neon|Fly|Ride"] = 349.39, ["Mega"] = 652.98, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 730.99}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 8.32}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 3.07, ["Ride"] = 26.25, ["Neon"] = 39.3, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 31.59, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 210, ["Mega|Ride"] = 195.08, ["Mega|Fly|Ride"] = 279.57}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 5.16, ["Neon"] = 28.88, ["Mega"] = 568.81}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 39.37, ["Fly"] = 106.53, ["Ride"] = 52.5, ["Fly|Ride"] = 125.15, ["Neon"] = 229.69, ["Neon|Ride"] = 191.75, ["Neon|Fly|Ride"] = 294, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 603.17}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.47, ["Fly"] = 15.74, ["Ride"] = 14.43, ["Fly|Ride"] = 31.2, ["Neon"] = 28.07, ["Neon|Fly"] = 39.72, ["Neon|Ride"] = 24.92, ["Neon|Fly|Ride"] = 60.37, ["Mega"] = 327.52, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.72, ["Fly"] = 213.05, ["Ride"] = 21.29, ["Fly|Ride"] = 91.88, ["Neon"] = 14.05, ["Neon|Fly"] = 2338.79, ["Neon|Ride"] = 35.35, ["Neon|Fly|Ride"] = 121.45, ["Mega"] = 121.19, ["Mega|Ride"] = 145.69, ["Mega|Fly|Ride"] = 213.05}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.19, ["Neon|Ride"] = 42.62, ["Mega"] = 30.19}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 24.92, ["Fly"] = 148.32, ["Ride"] = 53.2, ["Fly|Ride"] = 104.4, ["Neon"] = 144.87, ["Neon|Ride"] = 184.89, ["Neon|Fly|Ride"] = 213.05, ["Mega|Ride"] = 664.69, ["Mega|Fly|Ride"] = 576.19}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 28.74, ["Neon"] = 8.53, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 84}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 3.87, ["Ride"] = 156.71, ["Neon"] = 62.99, ["Neon|Ride"] = 142.75, ["Neon|Fly|Ride"] = 298.26, ["Mega"] = 320.25, ["Mega|Ride"] = 248.07, ["Mega|Fly|Ride"] = 846.83}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.74, ["Fly|Ride"] = 52.5, ["Neon"] = 7.87, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 58.98, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 245.01}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.93, ["Fly"] = 52.5, ["Ride"] = 18.36, ["Neon"] = 78.37, ["Neon|Fly"] = 36.23, ["Neon|Ride"] = 127.83, ["Mega"] = 288.75, ["Mega|Ride"] = 327.03, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 3.51, ["Ride"] = 23.45, ["Neon"] = 24.51, ["Neon|Ride"] = 103.01, ["Neon|Fly|Ride"] = 213.05, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 314.24}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 27.55, ["Ride"] = 105.26, ["Fly|Ride"] = 283.35, ["Neon"] = 199.2, ["Neon|Ride"] = 210.93, ["Mega"] = 1022.58, ["Mega|Ride"] = 930.98, ["Mega|Fly|Ride"] = 735}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 19.52, ["Ride"] = 38.96, ["Neon"] = 102.38, ["Neon|Ride"] = 142.74, ["Mega"] = 994.89, ["Mega|Ride"] = 769.13, ["Mega|Fly|Ride"] = 451.5}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 4.7, ["Ride"] = 105, ["Neon"] = 22.3, ["Mega"] = 408.19, ["Mega|Ride"] = 423.95, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 12.48, ["Ride"] = 105, ["Fly|Ride"] = 210, ["Neon"] = 156.71, ["Neon|Ride"] = 852.15, ["Neon|Fly|Ride"] = 306.47, ["Mega"] = 477.74, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 568.32}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 5.16, ["Ride"] = 127.83, ["Neon"] = 54.97, ["Mega"] = 710.49, ["Mega|Fly|Ride"] = 568.81}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 22.87, ["Ride"] = 14.44, ["Fly|Ride"] = 58.16, ["Neon"] = 8.03, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 21.31, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 31.49, ["Mega|Ride"] = 42.37, ["Mega|Fly|Ride"] = 144.37}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 5.07, ["Ride"] = 31.17, ["Neon"] = 15.72, ["Neon|Fly"] = 467.77, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 145.69, ["Mega"] = 144.08, ["Mega|Ride"] = 187.16, ["Mega|Fly|Ride"] = 369.63}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.05, ["Fly"] = 15.91, ["Ride"] = 15.94, ["Fly|Ride"] = 50.93, ["Neon"] = 3.93, ["Neon|Fly"] = 33.93, ["Neon|Ride"] = 23.41, ["Neon|Fly|Ride"] = 65.86, ["Mega"] = 31.49, ["Mega|Ride"] = 44.63, ["Mega|Fly|Ride"] = 142.85}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.52, ["Fly"] = 59.07, ["Ride"] = 23.09, ["Fly|Ride"] = 65.63, ["Neon"] = 15.02, ["Neon|Ride"] = 113.98, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 348.85, ["Mega|Ride"] = 243.31, ["Mega|Fly|Ride"] = 284.41}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 4.03, ["Ride"] = 27.71, ["Fly|Ride"] = 142.58, ["Neon"] = 37.3, ["Neon|Ride"] = 113.98, ["Mega"] = 426.08, ["Mega|Fly|Ride"] = 935.75}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 6.57, ["Ride"] = 17.54, ["Neon"] = 25.5, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 34.83, ["Neon|Fly|Ride"] = 78.84, ["Mega"] = 185.07, ["Mega|Ride"] = 244.58, ["Mega|Fly|Ride"] = 250.46}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 13.9, ["Fly|Ride"] = 59.07, ["Neon"] = 14.44, ["Neon|Ride"] = 79.9, ["Neon|Fly|Ride"] = 147.39, ["Mega"] = 79.3, ["Mega|Ride"] = 417.56, ["Mega|Fly|Ride"] = 421.82}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 4.98, ["Fly"] = 131.25, ["Ride"] = 23.63, ["Fly|Ride"] = 145.69, ["Neon"] = 11.82, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 42.55, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 78.66, ["Mega|Ride"] = 133.07, ["Mega|Fly|Ride"] = 278.78}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 3.94, ["Ride"] = 54.46, ["Fly|Ride"] = 71.38, ["Neon"] = 51.19, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 274.78, ["Mega|Ride"] = 372.09, ["Mega|Fly|Ride"] = 406.43}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 52.5, ["Fly"] = 100.14, ["Ride"] = 73.5, ["Fly|Ride"] = 139.55, ["Neon"] = 195.81, ["Neon|Ride"] = 242.42, ["Neon|Fly|Ride"] = 284.41, ["Mega"] = 1136.56, ["Mega|Ride"] = 988.5, ["Mega|Fly|Ride"] = 894.89}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 28.77, ["Mega"] = 27.41, ["Mega|Fly"] = 85.23, ["Mega|Ride"] = 45.83, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 12.79, ["Ride"] = 131.25, ["Neon"] = 85.29, ["Mega"] = 523.04, ["Mega|Fly|Ride"] = 852.15}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 33.03, ["Ride"] = 95.88, ["Fly|Ride"] = 1042.82, ["Neon"] = 196.87, ["Neon|Ride"] = 227.96, ["Mega|Ride"] = 1136.56, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 5.24, ["Fly"] = 190.32, ["Ride"] = 23.63, ["Fly|Ride"] = 89.18, ["Neon"] = 23.12, ["Neon|Ride"] = 46.8, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 156.19, ["Mega|Ride"] = 213.62, ["Mega|Fly|Ride"] = 281.23}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 18.38, ["Neon"] = 3.29, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 53.27, ["Mega"] = 21.32, ["Mega|Ride"] = 36.23, ["Mega|Fly|Ride"] = 101.07}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 18.51, ["Ride"] = 16, ["Fly|Ride"] = 46.79, ["Neon"] = 15.73, ["Neon|Fly"] = 74.85, ["Neon|Ride"] = 22.03, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 280.74, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 211.03}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 10.45, ["Fly|Ride"] = 48.2, ["Neon"] = 2.1, ["Neon|Fly"] = 77.49, ["Neon|Ride"] = 31.59, ["Neon|Fly|Ride"] = 86.6, ["Mega"] = 17.3, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Ride"] = 15.63, ["Fly|Ride"] = 93.19, ["Neon"] = 2.61, ["Neon|Fly"] = 56.9, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 105, ["Mega"] = 32.96, ["Mega|Fly"] = 168, ["Mega|Ride"] = 37.16, ["Mega|Fly|Ride"] = 154.87}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.05, ["Ride"] = 19.69, ["Neon"] = 2.24, ["Neon|Ride"] = 39.38, ["Mega"] = 21.32, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 3.94, ["Ride"] = 157.5, ["Fly|Ride"] = 362.17, ["Neon"] = 23.41, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 639.12, ["Mega"] = 174.57, ["Mega|Ride"] = 159.78, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 4.92, ["Ride"] = 37.3, ["Fly|Ride"] = 40.49, ["Neon"] = 40.36, ["Neon|Fly"] = 71.38, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 429.29, ["Mega|Ride"] = 369.63, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 4.7, ["Fly"] = 17.07, ["Ride"] = 21.2, ["Fly|Ride"] = 57.74, ["Neon"] = 44.63, ["Neon|Fly"] = 105.77, ["Neon|Ride"] = 33.83, ["Neon|Fly|Ride"] = 85.32, ["Mega|Ride"] = 304.18, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 108.94, ["Ride"] = 98.88, ["Fly|Ride"] = 196.87, ["Neon"] = 390.58, ["Neon|Ride"] = 527.27, ["Mega"] = 1335.74, ["Mega|Ride"] = 1506.18, ["Mega|Fly|Ride"] = 1389.01}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 8.44, ["Fly"] = 93.57, ["Ride"] = 46.55, ["Fly|Ride"] = 156.71, ["Neon"] = 49.83, ["Neon|Fly"] = 127.83, ["Mega"] = 571.7, ["Mega|Fly"] = 654.03, ["Mega|Ride"] = 572.92}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 12.08, ["Ride"] = 15.64, ["Fly|Ride"] = 26.24, ["Neon"] = 2.63, ["Neon|Fly"] = 42.57, ["Neon|Ride"] = 25.56, ["Neon|Fly|Ride"] = 56.7, ["Mega"] = 26.25, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 10.37, ["Fly|Ride"] = 39.38, ["Neon"] = 3.67, ["Neon|Fly"] = 21.24, ["Neon|Ride"] = 17.55, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 31.37, ["Mega|Fly"] = 142.75, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 397.68, ["Ride"] = 482.99, ["Fly|Ride"] = 446.25, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 7183.32}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 7.43, ["Ride"] = 87.9, ["Fly|Ride"] = 100.02, ["Neon"] = 55.39, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 297.07, ["Mega"] = 283.66, ["Mega|Ride"] = 504, ["Mega|Fly|Ride"] = 709.42}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 13.12, ["Fly|Ride"] = 32.38, ["Neon"] = 5.25, ["Neon|Ride"] = 16, ["Neon|Fly|Ride"] = 36.26, ["Mega"] = 26.25, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 63.47, ["Ride"] = 91.88, ["Fly|Ride"] = 191.75, ["Neon"] = 196.67, ["Neon|Ride"] = 259.25, ["Neon|Fly|Ride"] = 568.81, ["Mega"] = 843.94, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 842.9}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 13.13, ["Fly|Ride"] = 44.61, ["Neon"] = 8.07, ["Neon|Fly"] = 53.81, ["Neon|Ride"] = 24.68, ["Neon|Fly|Ride"] = 91.6, ["Mega"] = 77.57, ["Mega|Fly"] = 142.51, ["Mega|Ride"] = 105.34, ["Mega|Fly|Ride"] = 180.94}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly"] = 42.62, ["Ride"] = 21.32, ["Fly|Ride"] = 156.71, ["Neon"] = 2.1, ["Neon|Ride"] = 19.15, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 12.49, ["Mega|Ride"] = 47.25, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 38.03, ["Fly"] = 131.25, ["Ride"] = 66.2, ["Neon"] = 157.5, ["Neon|Fly"] = 459.1, ["Neon|Ride"] = 213.05, ["Neon|Fly|Ride"] = 262.4, ["Mega"] = 1092.49, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 40.31, ["Neon"] = 4.2, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 54.89, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 24.35, ["Fly"] = 106.38, ["Ride"] = 52.36, ["Fly|Ride"] = 210, ["Neon"] = 144.38, ["Neon|Ride"] = 213.05, ["Neon|Fly|Ride"] = 284.41, ["Mega|Ride"] = 1702.16, ["Mega|Fly|Ride"] = 935.75}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 21.56, ["Neon|Ride"] = 426.08, ["Mega"] = 131.25, ["Mega|Ride"] = 269.84, ["Mega|Fly|Ride"] = 528.7}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 71.38, ["Ride"] = 71.38, ["Neon"] = 17.55, ["Neon|Ride"] = 39.19, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 91.88, ["Mega|Ride"] = 185.36, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 17.05, ["Fly"] = 57.53, ["Ride"] = 37.28, ["Fly|Ride"] = 393.75, ["Neon"] = 142.31, ["Neon|Fly|Ride"] = 426.08, ["Mega"] = 1989.77, ["Mega|Ride"] = 2605.32, ["Mega|Fly|Ride"] = 1278.22}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 99, ["Ride"] = 19.14, ["Fly|Ride"] = 241.57, ["Neon"] = 3.93, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 98.43, ["Mega"] = 31.54, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 17.55, ["Ride"] = 14.11, ["Fly|Ride"] = 32.82, ["Neon"] = 4.7, ["Neon|Ride"] = 42.62, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 308.8, ["Mega|Fly|Ride"] = 142.75}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 8.27, ["Ride"] = 42.62, ["Neon"] = 55.12, ["Neon|Ride"] = 106.97, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 309.75, ["Mega|Ride"] = 259.67, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 21.87, ["Ride"] = 59.07, ["Fly|Ride"] = 142.75, ["Neon"] = 118.01, ["Neon|Fly"] = 284.41, ["Neon|Ride"] = 156.73, ["Neon|Fly|Ride"] = 236.24, ["Mega"] = 490.87, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 19.19, ["Fly"] = 74.58, ["Ride"] = 28.68, ["Fly|Ride"] = 36.75, ["Neon"] = 57.53, ["Neon|Ride"] = 100.14, ["Neon|Fly|Ride"] = 126, ["Mega"] = 383.48, ["Mega|Ride"] = 546.25, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 52.5, ["Fly"] = 196.88, ["Ride"] = 127.44, ["Fly|Ride"] = 314.24, ["Neon"] = 271.69, ["Neon|Fly"] = 412.23, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 1264.38, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1039.5}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 4.59, ["Ride"] = 17.07, ["Fly|Ride"] = 262.5, ["Neon"] = 11.21, ["Neon|Ride"] = 63.92, ["Neon|Fly|Ride"] = 319.56, ["Mega"] = 93.17, ["Mega|Ride"] = 137.7, ["Mega|Fly|Ride"] = 211.99}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.86, ["Ride"] = 28.88, ["Fly|Ride"] = 118.13, ["Neon"] = 16.64, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 133.35, ["Mega|Fly"] = 284.41, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 7.88, ["Fly"] = 65.62, ["Ride"] = 44.46, ["Fly|Ride"] = 157.5, ["Neon"] = 50.58, ["Neon|Ride"] = 76.6, ["Neon|Fly|Ride"] = 637.27, ["Mega|Ride"] = 355.79, ["Mega|Fly|Ride"] = 212.6}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.05, ["Fly"] = 15.74, ["Ride"] = 13.13, ["Fly|Ride"] = 35.1, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 13.1, ["Mega|Fly"] = 17.06, ["Mega|Ride"] = 19.52, ["Mega|Fly|Ride"] = 93.18}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 50.7, ["Ride"] = 106.54, ["Fly|Ride"] = 267.74, ["Neon"] = 258.45, ["Neon|Fly"] = 2414.76, ["Neon|Ride"] = 208.69, ["Neon|Fly|Ride"] = 525, ["Mega"] = 935.75, ["Mega|Ride"] = 787.4, ["Mega|Fly|Ride"] = 906.34}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21.32, ["Ride"] = 15.75, ["Fly|Ride"] = 84.79, ["Neon"] = 4.7, ["Neon|Ride"] = 26.25, ["Mega"] = 62.42, ["Mega|Fly"] = 113.98, ["Mega|Ride"] = 63.08, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 14.83, ["Fly|Ride"] = 132.3, ["Neon"] = 13.12, ["Neon|Ride"] = 116.96, ["Neon|Fly|Ride"] = 91.88, ["Mega|Ride"] = 189, ["Mega|Fly|Ride"] = 419.9}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 61.05, ["Ride"] = 77.7, ["Fly|Ride"] = 210, ["Neon"] = 231.72, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 362.25, ["Mega"] = 840, ["Mega|Ride"] = 754.69, ["Mega|Fly|Ride"] = 994.89}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 27.29, ["Neon"] = 4.7, ["Neon|Ride"] = 28.6, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 20.97, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 238.87}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 8.49}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.05, ["Ride"] = 31.98, ["Fly|Ride"] = 262.47, ["Neon"] = 3.84, ["Neon|Ride"] = 31.59, ["Neon|Fly|Ride"] = 150.21, ["Mega"] = 31, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 253.98}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 111.57, ["Ride"] = 191.75, ["Fly|Ride"] = 214.17, ["Neon"] = 497.45, ["Neon|Ride"] = 531.51, ["Neon|Fly|Ride"] = 577.49, ["Mega|Ride"] = 2128.88, ["Mega|Fly|Ride"] = 2756.69}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.94, ["Ride"] = 18.38, ["Neon"] = 7.87, ["Neon|Ride"] = 61.69, ["Mega"] = 114.19, ["Mega|Ride"] = 144.87, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Neon"] = 6.39, ["Neon|Fly"] = 18.38, ["Neon|Ride"] = 23.45, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 32.23, ["Mega|Ride"] = 77.38, ["Mega|Fly|Ride"] = 233.28}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.21, ["Fly"] = 131.24, ["Ride"] = 35.43, ["Neon"] = 49.79, ["Neon|Ride"] = 57.53, ["Mega"] = 350.44, ["Mega|Ride"] = 253.53, ["Mega|Fly|Ride"] = 549.62}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 4.72, ["Fly"] = 75.65, ["Ride"] = 21.18, ["Fly|Ride"] = 39.37, ["Neon"] = 72.19, ["Neon|Ride"] = 233.91, ["Neon|Fly|Ride"] = 253.53, ["Mega"] = 246.54, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 425.02}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 11.81, ["Ride"] = 49.88, ["Fly|Ride"] = 104.81, ["Neon"] = 80.07, ["Neon|Ride"] = 131.18, ["Neon|Fly|Ride"] = 308.91, ["Mega"] = 498.75, ["Mega|Ride"] = 484.87, ["Mega|Fly|Ride"] = 523}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 95.19, ["Fly"] = 207.75, ["Ride"] = 150.78, ["Fly|Ride"] = 181.05, ["Neon"] = 582.66, ["Neon|Ride"] = 559.02, ["Neon|Fly|Ride"] = 523.69, ["Mega|Fly|Ride"] = 3083.07}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 5.38, ["Fly"] = 14.47, ["Ride"] = 16.3, ["Fly|Ride"] = 34.73, ["Neon"] = 35.35, ["Neon|Ride"] = 38.06, ["Neon|Fly|Ride"] = 57.33, ["Mega|Ride"] = 336.53, ["Mega|Fly|Ride"] = 250.98}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.63, ["Ride"] = 19.69, ["Neon"] = 11.39, ["Neon|Ride"] = 41.91, ["Neon|Fly|Ride"] = 192.95, ["Mega"] = 132.03, ["Mega|Ride"] = 132.56, ["Mega|Fly|Ride"] = 225.84}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 5.18, ["Fly"] = 233.89, ["Ride"] = 50.24, ["Fly|Ride"] = 270.58, ["Neon"] = 78.72, ["Neon|Fly|Ride"] = 290.1, ["Mega"] = 724.04, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 28.88, ["Ride"] = 62.85, ["Fly|Ride"] = 123.97, ["Neon"] = 126.27, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 332.35, ["Mega"] = 840, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 715.32}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 12.65, ["Ride"] = 73.84, ["Neon"] = 63.66, ["Neon|Ride"] = 131.25, ["Mega"] = 419.99, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 483.6}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 169.73, ["Ride"] = 255.66, ["Fly|Ride"] = 459.38, ["Neon"] = 1420.96, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1278.22, ["Mega|Fly|Ride"] = 5746.63}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 23.61, ["Fly"] = 85.23, ["Ride"] = 34.62, ["Fly|Ride"] = 59.07, ["Neon"] = 160.55, ["Neon|Ride"] = 106.53, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 1064.12, ["Mega|Ride"] = 697.25, ["Mega|Fly|Ride"] = 714.95}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 12.47, ["Fly|Ride"] = 31.91, ["Neon"] = 2.1, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 41.56, ["Mega"] = 13.13, ["Mega|Ride"] = 32.81, ["Mega|Fly|Ride"] = 96.08}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.35, ["Ride"] = 2.63, ["Neon"] = 15.89, ["Neon|Ride"] = 27.2, ["Neon|Fly|Ride"] = 213.05, ["Mega"] = 107.63, ["Mega|Ride"] = 327.03, ["Mega|Fly|Ride"] = 390.69}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.83, ["Ride"] = 39.38, ["Neon"] = 12.95, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 710.49, ["Mega"] = 59.07, ["Mega|Fly"] = 568.81, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 397.69, ["Fly"] = 584.71, ["Ride"] = 392.44, ["Fly|Ride"] = 446.25, ["Neon"] = 1704.3, ["Neon|Ride"] = 1681.72, ["Neon|Fly|Ride"] = 1623.34, ["Mega|Ride"] = 6391.06, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 41.25, ["Ride"] = 15.65, ["Fly|Ride"] = 34.1, ["Neon"] = 20.15, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 157.5, ["Mega|Ride"] = 229.68, ["Mega|Fly|Ride"] = 347.17}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 2.1, ["Fly"] = 19.19, ["Ride"] = 16, ["Fly|Ride"] = 42, ["Neon"] = 19.69, ["Neon|Ride"] = 57.53, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 305.72, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 710.49, ["Mega|Fly|Ride"] = 308.91}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 2.1, ["Fly"] = 71.38, ["Ride"] = 18.17, ["Fly|Ride"] = 104.3, ["Neon"] = 13.12, ["Neon|Fly"] = 71.38, ["Neon|Ride"] = 32.92, ["Neon|Fly|Ride"] = 105.48, ["Mega"] = 52.45, ["Mega|Fly"] = 154.42, ["Mega|Ride"] = 138.29, ["Mega|Fly|Ride"] = 265.53}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 38.59, ["Fly"] = 210, ["Ride"] = 52.5, ["Fly|Ride"] = 105, ["Neon"] = 100.58, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 958.67, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 593.42}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 12.77, ["Ride"] = 17.85, ["Fly|Ride"] = 60.74, ["Neon"] = 11.61, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 122.73, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 241.81, ["Mega|Fly|Ride"] = 919.42}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.44, ["Fly"] = 22.98, ["Ride"] = 15.1, ["Fly|Ride"] = 61.8, ["Neon"] = 3.93, ["Neon|Ride"] = 60.33, ["Mega"] = 710.49, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 17.53, ["Fly|Ride"] = 61.69, ["Neon"] = 3.24, ["Neon|Ride"] = 41.62, ["Neon|Fly|Ride"] = 157.46, ["Mega"] = 27.82, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 225.05}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 7.88, ["Neon"] = 129.82, ["Neon|Fly|Ride"] = 284.41}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 10.03, ["Ride"] = 105.48, ["Fly|Ride"] = 142.75, ["Neon"] = 139.91, ["Neon|Ride"] = 142.58, ["Mega"] = 343.83, ["Mega|Ride"] = 574.32, ["Mega|Fly|Ride"] = 994.89}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 6.56, ["Fly"] = 16.94, ["Ride"] = 19.55, ["Fly|Ride"] = 52.74, ["Neon"] = 46.49, ["Neon|Fly"] = 568.81, ["Neon|Ride"] = 36.99, ["Neon|Fly|Ride"] = 114.19, ["Mega"] = 591.94, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 312.38}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 169.37, ["Fly"] = 216.57, ["Ride"] = 164.07, ["Fly|Ride"] = 255.76, ["Neon"] = 778.32, ["Neon|Fly"] = 897, ["Neon|Ride"] = 780.05, ["Neon|Fly|Ride"] = 774.38, ["Mega|Fly|Ride"] = 3366.33}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 33.04, ["Ride"] = 14.21, ["Fly|Ride"] = 62.42, ["Neon"] = 17.05, ["Neon|Ride"] = 40.94, ["Neon|Fly|Ride"] = 136.76, ["Mega"] = 220.5, ["Mega|Ride"] = 348.58, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 22.98, ["Fly|Ride"] = 38.38, ["Neon"] = 10.22, ["Neon|Ride"] = 30.42, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 164.07, ["Mega|Fly"] = 340.88, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 31, ["Ride"] = 106.54, ["Fly|Ride"] = 532.61, ["Neon"] = 107.63, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 262.5, ["Mega|Ride"] = 338.63, ["Mega|Fly|Ride"] = 408.86}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 35.43, ["Fly"] = 79.9, ["Ride"] = 72.19, ["Fly|Ride"] = 131.25, ["Neon"] = 212.36, ["Neon|Ride"] = 270.58, ["Neon|Fly|Ride"] = 425.62, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1361.31}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 11.64, ["Fly"] = 68.25, ["Ride"] = 66.03, ["Fly|Ride"] = 157.07, ["Neon"] = 41.14, ["Neon|Ride"] = 93.19, ["Neon|Fly|Ride"] = 200.37, ["Mega"] = 164.07, ["Mega|Fly"] = 474.02, ["Mega|Ride"] = 234.93, ["Mega|Fly|Ride"] = 375.9}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.19, ["Ride"] = 13.13, ["Fly|Ride"] = 59.07, ["Neon"] = 11.8, ["Neon|Ride"] = 19.69, ["Mega"] = 126, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 6.41, ["Fly"] = 63.92, ["Ride"] = 56.39, ["Fly|Ride"] = 426.08, ["Neon"] = 52.5, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 352.58, ["Mega"] = 179.38, ["Mega|Fly"] = 525, ["Mega|Ride"] = 251.95, ["Mega|Fly|Ride"] = 363.56}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 57.75, ["Ride"] = 102.89, ["Fly|Ride"] = 209.99, ["Neon"] = 120.74, ["Neon|Ride"] = 203.33, ["Neon|Fly|Ride"] = 170.42, ["Mega"] = 448.41, ["Mega|Ride"] = 442.67, ["Mega|Fly|Ride"] = 526.92}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 92.69, ["Ride"] = 72.19, ["Neon"] = 3.94, ["Neon|Fly"] = 183.75, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 30.19, ["Mega|Ride"] = 104.97, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.94, ["Fly|Ride"] = 71.38, ["Neon"] = 40.69, ["Neon|Ride"] = 654.03, ["Mega"] = 208.69, ["Mega|Ride"] = 334.47, ["Mega|Fly|Ride"] = 497.45}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1181.25, ["Fly"] = 2130.37, ["Ride"] = 1258.69, ["Fly|Ride"] = 1317.75, ["Neon"] = 3621.6, ["Neon|Fly|Ride"] = 2887.5, ["Mega|Fly|Ride"] = 12398.53}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 17.99, ["Ride"] = 155.5, ["Fly|Ride"] = 210, ["Neon"] = 104.9, ["Neon|Ride"] = 157.66, ["Neon|Fly|Ride"] = 355.79, ["Mega"] = 380.63, ["Mega|Ride"] = 412.27, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 5.09, ["Fly"] = 45.42, ["Ride"] = 34.65, ["Fly|Ride"] = 63.92, ["Neon"] = 9.55, ["Neon|Ride"] = 35.06, ["Neon|Fly|Ride"] = 120.39, ["Mega"] = 86.83, ["Mega|Ride"] = 98.36, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 13.13, ["Ride"] = 109.94, ["Neon"] = 91.77, ["Neon|Fly"] = 127.83, ["Mega"] = 334.69, ["Mega|Ride"] = 369.63, ["Mega|Fly|Ride"] = 364.3}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 27.71, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Ride"] = 30.91, ["Mega"] = 14.43, ["Mega|Ride"] = 33.91, ["Mega|Fly|Ride"] = 86.63}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 76.13, ["Ride"] = 140.27, ["Fly|Ride"] = 265.47, ["Neon"] = 262.5, ["Neon|Ride"] = 325.5, ["Neon|Fly|Ride"] = 482.16, ["Mega"] = 1170.65, ["Mega|Ride"] = 891.19, ["Mega|Fly|Ride"] = 1022.44}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.68, ["Fly"] = 98.44, ["Ride"] = 16.05, ["Fly|Ride"] = 818.58, ["Neon"] = 27.46, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 106.54, ["Mega"] = 156.76, ["Mega|Ride"] = 203.46, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.61, ["Ride"] = 30.87, ["Neon"] = 11.46, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 126, ["Mega"] = 85.23, ["Mega|Ride"] = 190.68, ["Mega|Fly|Ride"] = 199.2}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 44.92, ["Fly"] = 142.75, ["Ride"] = 58.49, ["Fly|Ride"] = 193.6, ["Neon"] = 157.5, ["Neon|Ride"] = 186.38, ["Neon|Fly|Ride"] = 326.63, ["Mega"] = 409.45, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 7.09, ["Fly"] = 170.63, ["Ride"] = 45.91, ["Neon"] = 65.63, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 124.9, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 357.67, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 433.54}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 41.99, ["Neon"] = 160.38, ["Neon|Ride"] = 933.19, ["Neon|Fly|Ride"] = 906.29, ["Mega"] = 930.98, ["Mega|Ride"] = 1403.62, ["Mega|Fly|Ride"] = 1136.56}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 5.25, ["Ride"] = 71.38, ["Neon"] = 12.86, ["Neon|Ride"] = 52.45, ["Neon|Fly|Ride"] = 170.62, ["Mega"] = 83.02, ["Mega|Ride"] = 124.99, ["Mega|Fly|Ride"] = 223.26}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 6.56, ["Fly"] = 28.88, ["Ride"] = 17.05, ["Fly|Ride"] = 91.88, ["Neon"] = 64.29, ["Neon|Ride"] = 57.99, ["Neon|Fly|Ride"] = 280.88, ["Mega"] = 354.37, ["Mega|Ride"] = 339.71, ["Mega|Fly|Ride"] = 421.82}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 111.57, ["Fly"] = 198.19, ["Ride"] = 139.91, ["Fly|Ride"] = 233.28, ["Neon"] = 515.82, ["Neon|Ride"] = 538.31, ["Neon|Fly|Ride"] = 577.5, ["Mega|Ride"] = 2198.44, ["Mega|Fly|Ride"] = 2017.45}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 17.03, ["Ride"] = 17.07, ["Fly|Ride"] = 34.26, ["Neon"] = 12.7, ["Neon|Fly"] = 42.62, ["Neon|Ride"] = 22.44, ["Neon|Fly|Ride"] = 57.22, ["Mega"] = 78.68, ["Mega|Ride"] = 103.08, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.29, ["Fly"] = 54.97, ["Ride"] = 18.73, ["Fly|Ride"] = 57.53, ["Neon"] = 23.14, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 106.54, ["Mega"] = 305.72, ["Mega|Ride"] = 150.81, ["Mega|Fly|Ride"] = 240.19}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.05, ["Fly"] = 10.5, ["Ride"] = 11.7, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 19.16, ["Neon|Ride"] = 13.02, ["Neon|Fly|Ride"] = 39.79, ["Mega"] = 12.59, ["Mega|Ride"] = 22.05, ["Mega|Fly|Ride"] = 74.43}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 26.21, ["Neon"] = 3.15, ["Neon|Fly"] = 42.62, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.39, ["Mega"] = 16.8, ["Mega|Fly"] = 85.23, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 156.76}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 133.58, ["Ride"] = 19.69, ["Neon"] = 11.7, ["Neon|Ride"] = 33.93, ["Mega"] = 255.94, ["Mega|Ride"] = 139.84, ["Mega|Fly|Ride"] = 483.6}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 31.5, ["Ride"] = 124.72, ["Fly|Ride"] = 170.45, ["Neon"] = 164.07, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 355.69, ["Mega|Ride"] = 535.8, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 14.69, ["Ride"] = 13.38, ["Fly|Ride"] = 39.38, ["Neon"] = 6.56, ["Neon|Fly"] = 22.3, ["Neon|Ride"] = 19.2, ["Neon|Fly|Ride"] = 51.54, ["Mega"] = 89.18, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 18.36, ["Ride"] = 13.13, ["Fly|Ride"] = 63.16, ["Neon"] = 6.27, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 23.41, ["Neon|Fly|Ride"] = 74.76, ["Mega"] = 127.32, ["Mega|Fly"] = 177.9, ["Mega|Ride"] = 115.81, ["Mega|Fly|Ride"] = 158.81}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 4.7, ["Fly"] = 129.94, ["Ride"] = 28.77, ["Fly|Ride"] = 42.63, ["Neon"] = 9.09, ["Neon|Fly"] = 95.49, ["Neon|Ride"] = 31.26, ["Neon|Fly|Ride"] = 92.69, ["Mega"] = 49.87, ["Mega|Fly"] = 284.41, ["Mega|Ride"] = 82.69, ["Mega|Fly|Ride"] = 174.97}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 8.35, ["Ride"] = 19.15, ["Fly|Ride"] = 109.94, ["Neon"] = 38.11, ["Neon|Ride"] = 106.61, ["Neon|Fly|Ride"] = 267.75, ["Mega"] = 213.05, ["Mega|Ride"] = 254.59, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 3.93, ["Fly"] = 160.63, ["Neon"] = 72.14, ["Neon|Ride"] = 262.5, ["Mega"] = 169.32, ["Mega|Ride"] = 283.4, ["Mega|Fly|Ride"] = 744.58}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.93, ["Fly"] = 63.16, ["Ride"] = 17.07, ["Fly|Ride"] = 53.85, ["Neon"] = 16.54, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 27.98, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 131.25, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 131.22, ["Mega|Fly|Ride"] = 425.02}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.59, ["Ride"] = 15.74, ["Fly|Ride"] = 37.41, ["Neon"] = 7.64, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 38.32, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 213.05, ["Mega|Ride"] = 212.2, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 187.69, ["Fly"] = 393.75, ["Ride"] = 262.5, ["Fly|Ride"] = 393.75, ["Neon"] = 826.71, ["Neon|Ride"] = 1113, ["Neon|Fly|Ride"] = 897.75, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 4.68, ["Ride"] = 15.74, ["Neon"] = 20.94, ["Neon|Fly|Ride"] = 140.38, ["Mega"] = 157.5, ["Mega|Ride"] = 311.26, ["Mega|Fly|Ride"] = 426.08}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 20.88, ["Fly|Ride"] = 105, ["Neon"] = 13.05, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 139.13, ["Mega"] = 144.38, ["Mega|Fly"] = 370.7, ["Mega|Ride"] = 292.68, ["Mega|Fly|Ride"] = 363.57}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.89, ["Ride"] = 53.81, ["Fly|Ride"] = 156.71, ["Neon"] = 40.69, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 451.19, ["Mega"] = 395.73, ["Mega|Fly"] = 210, ["Mega|Ride"] = 187.16, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 11.82, ["Fly|Ride"] = 35.1, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 14.42, ["Neon|Fly|Ride"] = 30.19, ["Mega"] = 11.71, ["Mega|Fly"] = 85.23, ["Mega|Ride"] = 26.17, ["Mega|Fly|Ride"] = 59.7}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 50.97, ["Ride"] = 21.07, ["Fly|Ride"] = 54.69, ["Neon"] = 11.15, ["Neon|Ride"] = 36.23, ["Neon|Fly|Ride"] = 86.19, ["Mega"] = 91.88, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 3.59, ["Ride"] = 52.5, ["Neon"] = 12.5, ["Neon|Ride"] = 78.38, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 60.3, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 49.81, ["Fly"] = 88.43, ["Ride"] = 68.22, ["Fly|Ride"] = 133.69, ["Neon"] = 338.73, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 310.36, ["Neon|Fly|Ride"] = 337.32, ["Mega|Ride"] = 1412.43, ["Mega|Fly|Ride"] = 1585.61}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.8, ["Fly"] = 65.63, ["Ride"] = 18.36, ["Fly|Ride"] = 65.63, ["Neon"] = 19.04, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 142.74, ["Mega"] = 126.21, ["Mega|Fly|Ride"] = 284.41}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 100.14, ["Fly|Ride"] = 142.75, ["Neon"] = 9.17, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 101.21, ["Mega"] = 88.43, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 314.24}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 47.25, ["Fly"] = 196.76, ["Ride"] = 83.93, ["Fly|Ride"] = 157.5, ["Neon"] = 105, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 245.59, ["Mega"] = 459.38, ["Mega|Ride"] = 491.7, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 15.65, ["Ride"] = 12.46, ["Fly|Ride"] = 28.96, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 12.44, ["Neon|Fly|Ride"] = 32.96, ["Mega"] = 15.94, ["Mega|Ride"] = 28.77, ["Mega|Fly|Ride"] = 65.4}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 57.53, ["Neon"] = 2.63, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 170.45, ["Mega"] = 18.38, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 57.22, ["Mega|Fly|Ride"] = 386.46}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 3.93, ["Ride"] = 99.42, ["Neon"] = 6.56, ["Neon|Ride"] = 96.95, ["Mega"] = 37.98, ["Mega|Ride"] = 104.89, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 4.73, ["Fly"] = 72.19, ["Ride"] = 31.49, ["Fly|Ride"] = 94.68, ["Neon"] = 14.44, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 48.62, ["Neon|Fly|Ride"] = 140.59, ["Mega"] = 78.75, ["Mega|Fly"] = 133.5, ["Mega|Ride"] = 122.13, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 11.73, ["Fly|Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Fly"] = 16, ["Neon|Ride"] = 17.55, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 23.63, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 35.94, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 7.4, ["Ride"] = 42.52, ["Fly|Ride"] = 65.63, ["Neon"] = 38.62, ["Neon|Fly"] = 187.11, ["Neon|Ride"] = 183.74, ["Mega|Ride"] = 467.88}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2231.25, ["Ride"] = 2034.38, ["Fly|Ride"] = 2362.49, ["Neon|Fly|Ride"] = 8521.41, ["Mega|Fly|Ride"] = 26512.96}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 19.19, ["Ride"] = 12.31, ["Fly|Ride"] = 48.93, ["Neon"] = 4.25, ["Neon|Fly"] = 37.01, ["Neon|Ride"] = 17.75, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 49.63, ["Mega|Ride"] = 70.61, ["Mega|Fly|Ride"] = 151.7}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 35.1, ["Neon"] = 4.11, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 71.38, ["Mega"] = 118.13, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 157.66}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 18.27, ["Ride"] = 20.94, ["Fly|Ride"] = 98.38, ["Neon"] = 106.54, ["Neon|Ride"] = 75.07, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 1065.2, ["Mega|Ride"] = 515.84, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 39.15, ["Ride"] = 74.58, ["Neon"] = 125, ["Neon|Fly|Ride"] = 155.44, ["Mega"] = 1278.22, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 887.25}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 131.25, ["Fly"] = 284.41, ["Ride"] = 164.04, ["Fly|Ride"] = 220.5, ["Neon"] = 851.09, ["Neon|Ride"] = 523.69, ["Neon|Fly|Ride"] = 822.77, ["Mega"] = 6391.06, ["Mega|Ride"] = 3265.84, ["Mega|Fly|Ride"] = 4106.81}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 6.15, ["Fly"] = 127.83, ["Ride"] = 21.26, ["Fly|Ride"] = 109.72, ["Neon"] = 13.09, ["Neon|Fly"] = 85.23, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 752.03, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 21.21, ["Neon"] = 3.19, ["Neon|Fly"] = 92.69, ["Neon|Ride"] = 34.13, ["Mega"] = 100.02, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 284.41}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 101.75, ["Ride"] = 32.78, ["Neon"] = 6.56, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 36.68, ["Mega"] = 72.19, ["Mega|Ride"] = 103.53, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 11.47, ["Ride"] = 65.63, ["Neon"] = 28.87, ["Neon|Ride"] = 1562.63, ["Neon|Fly|Ride"] = 298.26, ["Mega"] = 367.5, ["Mega|Ride"] = 465.55, ["Mega|Fly|Ride"] = 475.09}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 42.62, ["Mega"] = 16.41, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 213.05}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 78.75, ["Fly"] = 233.89, ["Ride"] = 118.13, ["Fly|Ride"] = 188.9, ["Neon"] = 369.63, ["Neon|Fly"] = 284.41, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1420.96, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 2028.23}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 284.41, ["Mega"] = 65.63, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 30.19, ["Fly"] = 41.56, ["Ride"] = 47.25, ["Fly|Ride"] = 140.96, ["Neon"] = 196.8, ["Neon|Ride"] = 241.81, ["Mega"] = 1575, ["Mega|Ride"] = 1762.7, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.49, ["Ride"] = 39.43, ["Fly|Ride"] = 71.08, ["Neon"] = 3.63, ["Neon|Fly"] = 81.87, ["Neon|Ride"] = 18.38, ["Mega"] = 32.8, ["Mega|Ride"] = 138.04, ["Mega|Fly|Ride"] = 203.54}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2834.68, ["Neon"] = 13, ["Neon|Fly|Ride"] = 425.02, ["Mega"] = 78.25, ["Mega|Ride"] = 142.75, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 6.48, ["Ride"] = 139.9, ["Fly|Ride"] = 143.07, ["Neon"] = 31.59, ["Neon|Ride"] = 114.62, ["Neon|Fly|Ride"] = 410.28, ["Mega"] = 168, ["Mega|Ride"] = 297.11, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 378.94, ["Ride"] = 406.88, ["Fly|Ride"] = 484.32, ["Neon"] = 895.13, ["Neon|Ride"] = 918.74, ["Neon|Fly|Ride"] = 1144.5, ["Mega"] = 4100.94, ["Mega|Ride"] = 3169.69, ["Mega|Fly|Ride"] = 2715.17}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 24.94, ["Fly"] = 71.38, ["Ride"] = 34.91, ["Fly|Ride"] = 95.39, ["Neon"] = 148.53, ["Neon|Ride"] = 115.5, ["Neon|Fly|Ride"] = 199.19, ["Mega|Ride"] = 775.46, ["Mega|Fly|Ride"] = 779.72}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.08, ["Ride"] = 16.78, ["Fly|Ride"] = 39.38, ["Neon"] = 3.94, ["Neon|Fly"] = 138.49, ["Neon|Ride"] = 18.02, ["Neon|Fly|Ride"] = 75.7, ["Mega"] = 39.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 284.41}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 7.83, ["Fly"] = 94.68, ["Ride"] = 23.63, ["Fly|Ride"] = 73.5, ["Neon"] = 26.21, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 52.74, ["Neon|Fly|Ride"] = 178.5, ["Mega"] = 189, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 215.18, ["Mega|Fly|Ride"] = 304.5}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.54, ["Ride"] = 21, ["Fly|Ride"] = 47.12, ["Neon"] = 65.63, ["Neon|Ride"] = 63.16, ["Neon|Fly|Ride"] = 142.75, ["Mega|Ride"] = 467.88, ["Mega|Fly|Ride"] = 311.15}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.78, ["Fly|Ride"] = 284.41, ["Neon"] = 7.62, ["Mega"] = 43.62, ["Mega|Ride"] = 109.96, ["Mega|Fly|Ride"] = 583.73}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 15.43, ["Fly|Ride"] = 78.73, ["Neon"] = 11.73, ["Neon|Ride"] = 78.21, ["Neon|Fly|Ride"] = 191.75, ["Mega"] = 223.13, ["Mega|Ride"] = 345.77, ["Mega|Fly|Ride"] = 390.69}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 79.33, ["Ride"] = 101.07, ["Fly|Ride"] = 140.62, ["Neon"] = 531.54, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 530.2, ["Mega|Ride"] = 2339.36, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 34.73, ["Ride"] = 52.27, ["Neon"] = 199.2, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 263.82, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 609.65, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1903.12, ["Fly"] = 3408.57, ["Ride"] = 1968.75, ["Fly|Ride"] = 1901.82, ["Neon"] = 12782.11, ["Neon|Fly|Ride"] = 6239.04, ["Mega|Fly|Ride"] = 21870.18}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.23, ["Fly|Ride"] = 157.5, ["Neon"] = 5.8, ["Neon|Ride"] = 33.23, ["Neon|Fly|Ride"] = 219.43, ["Mega"] = 63.14, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 3.94, ["Ride"] = 37.77, ["Fly|Ride"] = 52.5, ["Neon"] = 25.71, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 121.54, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 370.13}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 997.5, ["Fly"] = 1414.88, ["Ride"] = 971.25, ["Fly|Ride"] = 1029, ["Neon"] = 3290.15, ["Neon|Ride"] = 3408.58, ["Neon|Fly|Ride"] = 2622.38, ["Mega"] = 15596.42, ["Mega|Ride"] = 16129.95, ["Mega|Fly|Ride"] = 11644.5}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 26.25, ["Ride"] = 59.07, ["Neon"] = 153.14, ["Neon|Fly|Ride"] = 710.49, ["Mega"] = 763.88, ["Mega|Ride"] = 669.38, ["Mega|Fly|Ride"] = 671.08}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 23.45, ["Neon"] = 7.88, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 249.27, ["Mega|Ride"] = 255.66, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Neon"] = 3.36, ["Neon|Ride"] = 21.32, ["Mega"] = 28.77, ["Mega|Ride"] = 57.53}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 78.75, ["Ride"] = 156.19, ["Fly|Ride"] = 656.25, ["Neon"] = 467.77, ["Neon|Ride"] = 425.02, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2413.7}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.63, ["Ride"] = 26.23, ["Neon"] = 17.22, ["Neon|Ride"] = 42, ["Mega"] = 133.35, ["Mega|Ride"] = 203.47, ["Mega|Fly|Ride"] = 467.88}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 86.6, ["Ride"] = 170.44, ["Fly|Ride"] = 318.15, ["Mega"] = 3017.44, ["Mega|Fly|Ride"] = 2145.28}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 8.53, ["Fly"] = 105, ["Ride"] = 52.5, ["Fly|Ride"] = 113.98, ["Neon"] = 28.58, ["Neon|Ride"] = 71.27, ["Mega"] = 210, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 405.88}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 223.1, ["Ride"] = 258.57, ["Fly|Ride"] = 274.32, ["Neon|Ride"] = 780.07, ["Neon|Fly|Ride"] = 761.33, ["Mega|Fly|Ride"] = 2871.75}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 9.24, ["Fly"] = 12.79, ["Ride"] = 21.29, ["Fly|Ride"] = 59.07, ["Neon"] = 16, ["Neon|Ride"] = 31.28, ["Neon|Fly|Ride"] = 106.54, ["Mega"] = 212.1, ["Mega|Ride"] = 249.33, ["Mega|Fly|Ride"] = 349.02}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 19.56, ["Ride"] = 11.07, ["Fly|Ride"] = 32.82, ["Neon"] = 3.56, ["Neon|Fly"] = 19.19, ["Neon|Ride"] = 19.59, ["Neon|Fly|Ride"] = 46.8, ["Mega"] = 31.49, ["Mega|Ride"] = 70.65, ["Mega|Fly|Ride"] = 120.99}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 1065.2, ["Ride"] = 1050, ["Fly|Ride"] = 1186.94, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 27694.55, ["Mega|Fly|Ride"] = 28405.02}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 4.59, ["Fly"] = 980.19, ["Ride"] = 54.94, ["Neon"] = 28.77, ["Mega"] = 142.75, ["Mega|Ride"] = 204.18, ["Mega|Fly|Ride"] = 419.35}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 5.18, ["Fly"] = 35.44, ["Ride"] = 31.91, ["Fly|Ride"] = 131.03, ["Neon"] = 16.67, ["Neon|Fly"] = 127.83, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 117.73, ["Mega"] = 152.78, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 217.88}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 29.58, ["Fly"] = 41.15, ["Ride"] = 32.8, ["Fly|Ride"] = 62.93, ["Neon|Ride"] = 191.75, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 2130.37, ["Mega|Fly|Ride"] = 627.77}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 12.52, ["Fly"] = 79.9, ["Ride"] = 32.78, ["Fly|Ride"] = 68.25, ["Neon"] = 57.7, ["Neon|Ride"] = 50.06, ["Neon|Fly|Ride"] = 140.38, ["Mega"] = 259.88, ["Mega|Ride"] = 332.35, ["Mega|Fly|Ride"] = 437.48}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 23.63, ["Ride"] = 50.85, ["Fly|Ride"] = 509.25, ["Neon"] = 76.01, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 366.71, ["Mega|Ride"] = 361.11, ["Mega|Fly|Ride"] = 455.91}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.44, ["Fly|Ride"] = 155.42, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 82.94, ["Mega"] = 17.04, ["Mega|Fly"] = 127.83, ["Mega|Ride"] = 111.56}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 26.12, ["Fly"] = 40.49, ["Ride"] = 28.76, ["Fly|Ride"] = 98.47, ["Neon"] = 191.75, ["Neon|Fly"] = 310.21, ["Neon|Ride"] = 170.46, ["Neon|Fly|Ride"] = 209.92, ["Mega"] = 3408.58, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 14.25, ["Fly|Ride"] = 112.88, ["Neon"] = 39.32, ["Neon|Fly|Ride"] = 127.83, ["Mega"] = 656.25}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 36.23, ["Ride"] = 12.24, ["Fly|Ride"] = 68.25, ["Neon"] = 39.77, ["Neon|Fly"] = 63.92, ["Neon|Ride"] = 64.32, ["Mega"] = 852.15, ["Mega|Ride"] = 204.52, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.63, ["Ride"] = 61.69, ["Neon"] = 36.25, ["Neon|Ride"] = 78.75, ["Mega"] = 65.63, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 17, ["Fly"] = 262.49, ["Ride"] = 54.33, ["Fly|Ride"] = 511.3, ["Neon"] = 98.04, ["Neon|Ride"] = 93.59, ["Neon|Fly|Ride"] = 177.59, ["Mega|Ride"] = 568.81, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 6.28, ["Neon"] = 8.88, ["Neon|Ride"] = 78.75, ["Mega"] = 58.69, ["Mega|Fly|Ride"] = 312.32}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 15.49, ["Neon|Fly|Ride"] = 206.67, ["Mega"] = 11.74, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 186.74}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.05, ["Ride"] = 20.25, ["Neon"] = 2.1, ["Neon|Ride"] = 14.44, ["Mega"] = 10.48, ["Mega|Ride"] = 42.56, ["Mega|Fly|Ride"] = 108.29}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 1492.12, ["Ride"] = 18.38, ["Fly|Ride"] = 58.97, ["Neon"] = 4.2, ["Neon|Fly"] = 142.75, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 105, ["Mega"] = 85.93, ["Mega|Fly"] = 156.76, ["Mega|Ride"] = 142.75, ["Mega|Fly|Ride"] = 142.75}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Fly|Ride"] = 5252.41, ["Neon"] = 142.75, ["Mega"] = 140.44, ["Mega|Ride"] = 113.98}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 15.91, ["Ride"] = 11.81, ["Fly|Ride"] = 39.77, ["Neon"] = 19.05, ["Neon|Ride"] = 39.31, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 157.5, ["Mega|Ride"] = 185.36, ["Mega|Fly|Ride"] = 199.2}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 65.63, ["Fly|Ride"] = 394.02, ["Neon"] = 183.74, ["Neon|Ride"] = 284.41, ["Neon|Fly|Ride"] = 313.69, ["Mega"] = 616.88, ["Mega|Ride"] = 679.88, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.05, ["Fly"] = 23.61, ["Ride"] = 11.73, ["Fly|Ride"] = 133.88, ["Neon"] = 2.1, ["Neon|Fly"] = 21.32, ["Neon|Ride"] = 14.23, ["Neon|Fly|Ride"] = 40.25, ["Mega"] = 15.96, ["Mega|Fly"] = 27.57, ["Mega|Ride"] = 42.35, ["Mega|Fly|Ride"] = 63.92}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 4.7, ["Fly"] = 32.61, ["Ride"] = 25.2, ["Fly|Ride"] = 72.17, ["Neon"] = 27.55, ["Neon|Fly"] = 55.13, ["Neon|Ride"] = 45.93, ["Neon|Fly|Ride"] = 103.57, ["Mega"] = 249.38, ["Mega|Ride"] = 312.32, ["Mega|Fly|Ride"] = 287.68}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 11.71, ["Fly"] = 23.63, ["Ride"] = 17.43, ["Fly|Ride"] = 70.18, ["Neon"] = 40.49, ["Neon|Ride"] = 53.82, ["Neon|Fly|Ride"] = 63.16, ["Mega"] = 455.91, ["Mega|Ride"] = 447.57, ["Mega|Fly|Ride"] = 369.63}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Ride"] = 39.38, ["Neon"] = 11.82, ["Neon|Ride"] = 67.12, ["Mega"] = 213.05, ["Mega|Ride"] = 183.75}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Ride"] = 12.79, ["Fly|Ride"] = 35.32, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 46.8, ["Mega"] = 26.25, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 51.65, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.57, ["Ride"] = 27.57, ["Fly|Ride"] = 93.63, ["Neon"] = 7.87, ["Neon|Ride"] = 46.82, ["Neon|Fly|Ride"] = 213.05, ["Mega"] = 103.69, ["Mega|Fly"] = 735, ["Mega|Ride"] = 125.71, ["Mega|Fly|Ride"] = 260.54}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 984.38, ["Ride"] = 1049.88, ["Fly|Ride"] = 1089.38, ["Neon|Ride"] = 2229.94, ["Neon|Fly|Ride"] = 2336.25, ["Mega|Fly|Ride"] = 7398.57}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 52.38, ["Ride"] = 78.36, ["Fly|Ride"] = 190.32, ["Neon"] = 249.19, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 381.35, ["Mega"] = 1267.55, ["Mega|Ride"] = 1213.25, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.69, ["Ride"] = 71.24, ["Neon"] = 5.25, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 39.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 852.15}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 23.35, ["Ride"] = 36.75, ["Fly|Ride"] = 262.5, ["Neon"] = 131.25, ["Neon|Ride"] = 142.75, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 640.5, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 876.77}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 8.52, ["Ride"] = 57.53, ["Neon"] = 37.3, ["Neon|Ride"] = 127.83, ["Neon|Fly|Ride"] = 156.76, ["Mega"] = 238.88, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 568.81}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 257.25, ["Fly"] = 935.49, ["Ride"] = 282.09, ["Fly|Ride"] = 343.01, ["Neon"] = 1136.56, ["Neon|Ride"] = 931.88, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 4109.01}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 22.32, ["Neon"] = 8.61, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 113.98, ["Mega|Fly"] = 284.41, ["Mega|Ride"] = 156.76}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 14.44, ["Neon|Ride"] = 142.75, ["Mega"] = 318.5, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 15.75, ["Fly"] = 125.14, ["Ride"] = 106.5, ["Fly|Ride"] = 156.63, ["Neon"] = 85.23, ["Neon|Ride"] = 199.5, ["Mega"] = 701.82, ["Mega|Ride"] = 580.13, ["Mega|Fly|Ride"] = 709.42}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 16.95, ["Fly|Ride"] = 140.62, ["Neon"] = 16, ["Neon|Ride"] = 63.16, ["Mega"] = 227.96, ["Mega|Ride"] = 467.88, ["Mega|Fly|Ride"] = 396.26}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 12.65, ["Fly|Ride"] = 22.32, ["Neon"] = 2.63, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 14.79, ["Neon|Fly|Ride"] = 42.4, ["Mega"] = 23.41, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 41.56, ["Mega|Fly|Ride"] = 95.93}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5381.24, ["Ride"] = 4986.19, ["Fly|Ride"] = 5240.82, ["Neon"] = 25564.2, ["Neon|Fly|Ride"] = 16406.25, ["Mega|Fly|Ride"] = 79530.2}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 5.92, ["Ride"] = 52.5, ["Neon"] = 41.25, ["Neon|Ride"] = 85.32, ["Mega"] = 228.26, ["Mega|Ride"] = 254.59, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 20.79, ["Fly|Ride"] = 42.3, ["Neon"] = 11.06, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.69, ["Mega"] = 139.55, ["Mega|Ride"] = 148.08, ["Mega|Fly|Ride"] = 170.1}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 406.88, ["Fly"] = 547.32, ["Ride"] = 393.75, ["Fly|Ride"] = 514.5, ["Neon"] = 3281.25, ["Neon|Ride"] = 1399.44, ["Neon|Fly|Ride"] = 1261.37, ["Mega|Fly|Ride"] = 5417.49}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 3.92, ["Ride"] = 52.5, ["Neon"] = 21, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 284.41, ["Mega"] = 105, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 582.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 6.45, ["Fly"] = 31.59, ["Ride"] = 28.17, ["Neon"] = 22.57, ["Neon|Ride"] = 140.62, ["Neon|Fly|Ride"] = 14203.05, ["Mega"] = 288.75, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1169.69}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Fly|Ride"] = 52.5, ["Neon"] = 5.25, ["Neon|Ride"] = 23.42, ["Neon|Fly|Ride"] = 75.69, ["Mega"] = 51.15, ["Mega|Fly"] = 127.32, ["Mega|Ride"] = 78.58, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 585.15, ["Fly"] = 1461.59, ["Ride"] = 619.5, ["Fly|Ride"] = 645.75, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 4.7, ["Neon"] = 20.05, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 114.4, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 6.22, ["Fly"] = 236.25, ["Ride"] = 33.59, ["Fly|Ride"] = 131.25, ["Neon"] = 36.75, ["Neon|Ride"] = 91.62, ["Neon|Fly|Ride"] = 113.35, ["Mega"] = 198.18, ["Mega|Fly"] = 355.79, ["Mega|Ride"] = 194.25, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13.86, ["Fly|Ride"] = 36.75, ["Neon"] = 13.06, ["Neon|Ride"] = 26.72, ["Neon|Fly|Ride"] = 57.59, ["Mega"] = 137.82, ["Mega|Fly"] = 227.96, ["Mega|Ride"] = 142.75, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 18.38, ["Fly"] = 100.14, ["Ride"] = 42.53, ["Fly|Ride"] = 118.52, ["Neon"] = 115.5, ["Neon|Fly|Ride"] = 525, ["Mega"] = 391.13, ["Mega|Ride"] = 305.72, ["Mega|Fly|Ride"] = 526.32}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Ride"] = 57.41, ["Neon"] = 3.56, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 318.08, ["Mega"] = 22.3, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 235.66}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 387.19, ["Ride"] = 417.38, ["Fly|Ride"] = 497.44, ["Neon"] = 2966.25, ["Neon|Ride"] = 1661.68, ["Neon|Fly|Ride"] = 1844.89, ["Mega|Ride"] = 9123.45, ["Mega|Fly|Ride"] = 7051.47}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 55.94, ["Neon"] = 12.58, ["Neon|Ride"] = 46.8, ["Neon|Fly|Ride"] = 187.16, ["Mega"] = 61.42, ["Mega|Ride"] = 158.39, ["Mega|Fly|Ride"] = 296.72}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 24.45, ["Neon"] = 3.15, ["Neon|Fly"] = 113.98, ["Neon|Ride"] = 51.19, ["Mega"] = 32.82, ["Mega|Ride"] = 155.94, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.05, ["Ride"] = 31.63, ["Neon"] = 2.93, ["Neon|Ride"] = 59.07, ["Mega"] = 31.46, ["Mega|Fly"] = 142.75, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 225.81}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 106.54, ["Neon"] = 14.48, ["Mega|Ride"] = 125.71}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 30.01, ["Fly"] = 100.14, ["Ride"] = 61.8, ["Fly|Ride"] = 81, ["Neon"] = 82.2, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 297.11, ["Mega"] = 601.13, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 14.43, ["Ride"] = 52.5, ["Fly|Ride"] = 242.82, ["Neon"] = 85.32, ["Neon|Ride"] = 87.92, ["Neon|Fly|Ride"] = 199.2, ["Mega"] = 288.75, ["Mega|Ride"] = 318.94, ["Mega|Fly|Ride"] = 488.17}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 34.64, ["Ride"] = 11.58, ["Fly|Ride"] = 32.82, ["Neon"] = 19.52, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 31.98, ["Neon|Fly|Ride"] = 46.8, ["Mega"] = 142.75, ["Mega|Ride"] = 132.09, ["Mega|Fly|Ride"] = 207.38}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 3.94, ["Neon"] = 212.55, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 284.41, ["Mega|Fly|Ride"] = 421.1}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 19.67, ["Fly|Ride"] = 52.5, ["Neon"] = 7.88, ["Neon|Ride"] = 83.87, ["Neon|Fly|Ride"] = 142.75, ["Mega"] = 59.06, ["Mega|Fly"] = 118.25, ["Mega|Ride"] = 123.57, ["Mega|Fly|Ride"] = 199.2}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 19.69, ["Fly"] = 65.55, ["Ride"] = 17.36, ["Fly|Ride"] = 67.83, ["Neon"] = 170.45, ["Neon|Ride"] = 77.73, ["Neon|Fly|Ride"] = 183.22, ["Mega"] = 1050, ["Mega|Ride"] = 780.19, ["Mega|Fly|Ride"] = 529.61}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 39.08, ["Fly"] = 874.13, ["Ride"] = 66.93, ["Neon"] = 117.13, ["Mega"] = 402.65, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 42, ["Fly"] = 118.12, ["Ride"] = 72.17, ["Fly|Ride"] = 105, ["Neon"] = 288.75, ["Neon|Fly"] = 355.79, ["Neon|Ride"] = 268.98, ["Neon|Fly|Ride"] = 387.74, ["Mega|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 1420.96}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 49.88, ["Fly"] = 142.75, ["Ride"] = 93.19, ["Fly|Ride"] = 212.63, ["Neon"] = 131.14, ["Neon|Ride"] = 234.94, ["Mega"] = 1188.01, ["Mega|Ride"] = 549.76, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 23.63, ["Ride"] = 46.79, ["Neon"] = 97.13, ["Neon|Ride"] = 252, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 1050, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 624.2}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 6.77, ["Fly"] = 54.75, ["Ride"] = 21, ["Fly|Ride"] = 91.63, ["Neon"] = 38.85, ["Neon|Fly"] = 420, ["Neon|Ride"] = 62.86, ["Neon|Fly|Ride"] = 163.77, ["Mega"] = 426.08, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 10.16, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Ride"] = 19.19, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 30.07, ["Mega|Fly"] = 142.75, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 126.77}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1443.75}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 17.07, ["Ride"] = 59.07, ["Fly|Ride"] = 210, ["Neon"] = 98.44, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 412.23, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 624.63}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 55.55, ["Neon"] = 3.89, ["Neon|Ride"] = 59.56, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 23.66, ["Mega|Ride"] = 83.1, ["Mega|Fly|Ride"] = 182.16}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 22.19, ["Ride"] = 30.18, ["Fly|Ride"] = 118.02, ["Neon"] = 82.69, ["Neon|Fly"] = 157.5, ["Neon|Ride"] = 139.68, ["Neon|Fly|Ride"] = 453.77, ["Mega"] = 568.81, ["Mega|Ride"] = 582.75, ["Mega|Fly|Ride"] = 705.16}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 21, ["Mega|Ride"] = 142.75}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Mega"] = 23.61, ["Mega|Ride"] = 83.93, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 102.26, ["Ride"] = 140.7, ["Fly|Ride"] = 195.29, ["Neon"] = 515.57, ["Neon|Ride"] = 568.81, ["Neon|Fly|Ride"] = 675.94, ["Mega|Ride"] = 2116.51, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 16.53, ["Fly|Ride"] = 156.71, ["Neon"] = 7.87, ["Neon|Fly"] = 21.32, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 85.23, ["Mega"] = 78.84, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 23.68, ["Fly|Ride"] = 86.63, ["Neon"] = 3.93, ["Neon|Fly"] = 31.59, ["Neon|Ride"] = 28.35, ["Neon|Fly|Ride"] = 106.54, ["Mega"] = 30.17, ["Mega|Ride"] = 125.16, ["Mega|Fly|Ride"] = 166.19}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.59, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.72, ["Mega"] = 31.42, ["Mega|Ride"] = 74.52}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 78.37, ["Neon"] = 5.13, ["Neon|Ride"] = 26.52, ["Mega"] = 39.38, ["Mega|Ride"] = 70.32, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 24.86, ["Ride"] = 44.46, ["Fly|Ride"] = 624.47, ["Neon"] = 184.54, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1403.62, ["Mega|Ride"] = 992.76, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 3.51, ["Ride"] = 23.45, ["Neon"] = 24.51, ["Neon|Ride"] = 103.01, ["Neon|Fly|Ride"] = 213.05, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 314.24}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 568.81, ["Neon"] = 1312.5, ["Neon|Ride"] = 1231.36, ["Neon|Fly|Ride"] = 1360.12, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 69.57}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 40.68}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 28.77}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 19.69}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 39.38}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 131.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 12.86}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 4.87}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 196.88}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 20.88}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 52.5}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 6.56}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.77}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 196.88}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 3.75}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 5.08}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 6.88}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 8.53}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 12.22}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 590.56}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 697.7}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 13.13}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1353.19}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.63}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 104.87}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 10.5}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 11.28}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 3.84}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 13.15}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 26.23}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 40.72}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 13.13}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 9.19}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 14.31}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 9.19}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 210}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 5.25}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 213.05}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 20.98}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 3.94}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.63}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1437.19}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 92.69}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 425.63}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 7.88}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.63}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.91}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 6.56}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 133.87}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 150.41}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 5.25}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 19.69}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 709.42}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 183.75}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 22.42}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.94}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 23.63}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 5.15}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 157.5}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 15.74}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 11.71}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 6.41}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.05}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 17.78}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 5.25}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.52}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 656.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 9.37}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 26.25}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 112.22}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 129.41}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 3.71}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 13.1}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 71.35}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 23.63}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 63}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 21.06}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 22216.06}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 52.5}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 53.82}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 37.3}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 23.63}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 39.38}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 25.74}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 28.88}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 89.49}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 67.65}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 28.44}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 68.25}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 63.4}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 131.03}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 34.13}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 210}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 6.64}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.57}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 46.31}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 47.25}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 4.19}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 13.13}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.63}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1275.75}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 8.66}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 590.63}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 26.22}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.63}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 183.75}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 29.56}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 19.69}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 26.25}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 56.43}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 20.88}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 6.91}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 7.88}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 4.55}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 4.87}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 6.38}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 5.25}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.63}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 6.04}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 11.82}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 389.85}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 18.38}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.63}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 599.82}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 8.23}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 7.24}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 13.55}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 12.64}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 38.59}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 9}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 4.7}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 17.55}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 42.45}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 91.87}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 45.91}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.14}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 5.91}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.88}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 3.84}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 6.41}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 9.19}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.5}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 6.08}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.05}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.34}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 3.87}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 4.3}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 5775}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 20.84}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 3.92}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 6.14}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 23.63}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 4.5}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 4.41}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 2.45}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 40.4}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 4.99}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 2.5}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.44}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4439.64}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 2.37}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.49}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 26.23}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.4}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 65.63}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 4.87}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 86.13}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 2.1}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 3.6}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 4.87}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.5}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 6.56}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 23.61}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 3.72}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 7.12}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.29}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.81}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.49}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 3.75}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 4.27}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 23.92}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 5.97}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 341.25}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 15.72}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 997.5}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.05}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 7.86}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.84}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 11.82}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 5.25}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 7.88}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.52}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 19.06}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 17.06}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.63}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 4.99}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 7.67}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 17.07}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 4.27}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 13.43}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 15.75}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.03}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 2.1}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 24.86}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.05}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 3.08}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 14.32}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 21.17}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 32.81}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.78}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 78.75}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 3.92}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 6.23}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.62}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 8.53}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 6.41}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 13.42}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 66.65}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 3.94}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.26}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 99.75}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 4.91}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1102.5}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 4.51}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 168}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 3.28}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 38.15}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.49}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 6.41}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 69.43}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 6.56}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.89}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 6.56}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.46}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 37.79}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.16}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 52.49}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 2.37}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.05}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 6.57}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.29}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 9.19}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 87.86}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.52}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 50.16}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.94}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 32.82}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 44.41}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 15.96}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 51.77}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 313.37}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 28.88}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 107.51}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.86}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 10.49}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 175.88}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 12.93}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 49.88}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 4.61}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 3.94}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 6.91}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 11.7}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 5.8}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 2.05}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 153.57}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 65.71}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 21.32}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 39.9}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 8.5}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 50.43}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 39.37}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 28.77}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1698.98}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 18.73}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 6.27}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 24.04}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 282.97}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 14.42}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 4.99}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 11.81}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.64}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 208.59}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 64.32}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 52.45}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 7.48}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 3.84}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 77.73}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 100.95}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 47.25}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1102.5}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 199.5}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 6.57}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1378.13}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 765.87}},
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