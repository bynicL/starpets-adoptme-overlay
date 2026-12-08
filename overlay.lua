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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 695.63, ["Fly"] = 525, ["Ride"] = 675.18, ["Fly|Ride"] = 616.88, ["Neon"] = 3281.25, ["Neon|Ride"] = 2840.5, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Fly|Ride"] = 9656.78}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 301.6, ["Ride"] = 432.7, ["Fly|Ride"] = 459.38, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 3173.85}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6549.1, ["Ride"] = 5865.57, ["Fly|Ride"] = 5906.13, ["Neon|Fly|Ride"] = 20343.75, ["Mega|Fly|Ride"] = 63902.79}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 129.94, ["Ride"] = 161.44, ["Fly|Ride"] = 262.5, ["Neon"] = 779.47, ["Neon|Ride"] = 973.47, ["Neon|Fly|Ride"] = 1136.42, ["Mega|Fly|Ride"] = 4762.91}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 523.63, ["Fly"] = 459.38, ["Ride"] = 498.75, ["Fly|Ride"] = 546, ["Neon|Ride"] = 1871.04, ["Neon|Fly|Ride"] = 1338.75, ["Mega|Fly|Ride"] = 4593.75}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 8.54, ["Ride"] = 36.22, ["Fly|Ride"] = 91.6, ["Neon"] = 42.04, ["Neon|Ride"] = 100.3, ["Neon|Fly|Ride"] = 148.07, ["Mega"] = 213.03, ["Mega|Ride"] = 467.69, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.63, ["Fly"] = 33, ["Ride"] = 21.31, ["Fly|Ride"] = 46.75, ["Neon"] = 13.12, ["Neon|Fly"] = 72.17, ["Neon|Ride"] = 39.9, ["Neon|Fly|Ride"] = 103.49, ["Mega"] = 112.32, ["Mega|Fly"] = 303.19, ["Mega|Ride"] = 141.6, ["Mega|Fly|Ride"] = 255.66}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 115.49, ["Ride"] = 142.71, ["Fly|Ride"] = 176.78, ["Neon"] = 638.97, ["Neon|Fly"] = 852.06, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 622.13, ["Mega"] = 1870.68, ["Mega|Ride"] = 1917.09, ["Mega|Fly|Ride"] = 2130.11}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 26.66, ["Fly"] = 46.73, ["Ride"] = 31.5, ["Fly|Ride"] = 85.31, ["Neon"] = 236.25, ["Neon|Ride"] = 182.32, ["Neon|Fly|Ride"] = 216.57, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 764.22}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 17.55, ["Fly"] = 28.77, ["Ride"] = 25.31, ["Fly|Ride"] = 54.32, ["Neon"] = 132.08, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 187.69, ["Mega|Ride"] = 705.08, ["Mega|Fly|Ride"] = 507.02}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 26.25, ["Fly"] = 75.63, ["Ride"] = 31.56, ["Fly|Ride"] = 97.99, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 300.49, ["Mega|Ride"] = 910.64, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 61.04}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 338.66, ["Fly"] = 425.98, ["Ride"] = 301.08, ["Fly|Ride"] = 332.07, ["Neon|Ride"] = 985.69, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 4007.07}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 97.19, ["Fly"] = 134.19, ["Ride"] = 89.25, ["Fly|Ride"] = 144.98, ["Neon"] = 1420.79, ["Neon|Ride"] = 511.24, ["Neon|Fly|Ride"] = 442.32, ["Mega|Fly|Ride"] = 2051.15}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 31.6, ["Fly|Ride"] = 90.57, ["Neon"] = 13.12, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 80.96, ["Mega"] = 105, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 424.96}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 131.24, ["Fly"] = 124.69, ["Ride"] = 134.28, ["Fly|Ride"] = 163.89, ["Neon"] = 625.2, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 339.94, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 15.16, ["Fly|Ride"] = 36.75, ["Neon"] = 16.28, ["Neon|Fly"] = 106.53, ["Neon|Ride"] = 45.81, ["Neon|Fly|Ride"] = 105, ["Mega"] = 142.73, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 422.63}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 19.67, ["Fly"] = 140.44, ["Ride"] = 51.12, ["Fly|Ride"] = 70.18, ["Neon"] = 108.81, ["Neon|Ride"] = 153.67, ["Neon|Fly|Ride"] = 265.41, ["Mega"] = 1055.78, ["Mega|Ride"] = 646.77, ["Mega|Fly|Ride"] = 904.77}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 36.75}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 45.68, ["Ride"] = 100.12, ["Fly|Ride"] = 425.98, ["Neon"] = 390.7, ["Neon|Ride"] = 421.78, ["Mega"] = 1989.52, ["Mega|Fly|Ride"] = 3181.32}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 6.54, ["Fly"] = 42.61, ["Ride"] = 22.32, ["Fly|Ride"] = 115.5, ["Neon"] = 62.99, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 82.15, ["Neon|Fly|Ride"] = 215.18, ["Mega"] = 1695.57, ["Mega|Ride"] = 455.85, ["Mega|Fly|Ride"] = 624.35}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 24.92, ["Fly"] = 99.75, ["Ride"] = 43.5, ["Fly|Ride"] = 95.82, ["Neon"] = 199.14, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 236.02, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 787.49}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 40.47, ["Ride"] = 65.63, ["Fly|Ride"] = 124.2, ["Neon"] = 210, ["Neon|Ride"] = 227.91, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 1950.19, ["Mega|Ride"] = 1058.55, ["Mega|Fly|Ride"] = 1278.38}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 26.23, ["Ride"] = 30.34, ["Fly|Ride"] = 124.04, ["Neon"] = 171.39, ["Neon|Ride"] = 198.11, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 710.4, ["Mega|Ride"] = 751.94, ["Mega|Fly|Ride"] = 696.55}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 40.68, ["Fly"] = 89.48, ["Ride"] = 80.69, ["Fly|Ride"] = 78.3, ["Neon"] = 298.23, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 223.37, ["Mega|Ride"] = 3195.15}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 2.68, ["Fly"] = 16.78, ["Ride"] = 14.44, ["Fly|Ride"] = 31.14, ["Neon"] = 23.63, ["Neon|Fly"] = 40.48, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 94.42, ["Mega"] = 99.75, ["Mega|Fly"] = 28402.4, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 212.37}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 254.89, ["Fly"] = 347.18, ["Ride"] = 292.69, ["Fly|Ride"] = 341.25, ["Neon|Ride"] = 1704.09, ["Neon|Fly|Ride"] = 1416.19, ["Mega"] = 10508.84, ["Mega|Fly|Ride"] = 5250.69}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 9.17, ["Ride"] = 25.56, ["Fly|Ride"] = 136.33, ["Neon"] = 241.78, ["Neon|Ride"] = 281.18, ["Mega"] = 710.4, ["Mega|Ride"] = 483.54, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.71, ["Fly"] = 31.23, ["Ride"] = 18.38, ["Fly|Ride"] = 31.16, ["Neon"] = 35.05, ["Neon|Fly"] = 118.23, ["Neon|Ride"] = 59.01, ["Neon|Fly|Ride"] = 104.35, ["Mega"] = 326.99, ["Mega|Fly"] = 350.77, ["Mega|Ride"] = 935.36, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 59.01, ["Fly"] = 64.32, ["Ride"] = 60.68, ["Fly|Ride"] = 127.4, ["Neon"] = 312.33, ["Neon|Fly"] = 298.23, ["Neon|Ride"] = 269.07, ["Neon|Fly|Ride"] = 370.48, ["Mega"] = 1328.13, ["Mega|Ride"] = 3116.86, ["Mega|Fly|Ride"] = 1450.6}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 10.49, ["Ride"] = 27.26, ["Fly|Ride"] = 115.39, ["Neon"] = 37.3, ["Neon|Ride"] = 86.56, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 505.32}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 131.25, ["Ride"] = 183.75, ["Fly|Ride"] = 264.87, ["Neon"] = 979.13, ["Neon|Ride"] = 728.44, ["Neon|Fly|Ride"] = 638.07, ["Mega"] = 6390.29, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 17.46}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.81, ["Fly"] = 26.88, ["Ride"] = 17.07, ["Fly|Ride"] = 46.68, ["Neon"] = 23.24, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 42.62, ["Neon|Fly|Ride"] = 213.03, ["Mega"] = 155.96, ["Mega|Fly"] = 224.11, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 354.62, ["Fly"] = 420.66, ["Ride"] = 446.25, ["Fly|Ride"] = 425.98, ["Neon"] = 1989.52, ["Neon|Ride"] = 2400.63, ["Neon|Fly|Ride"] = 1895.8, ["Mega"] = 12354.56, ["Mega|Ride"] = 52612.62, ["Mega|Fly|Ride"] = 8689.73}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 9.85, ["Fly"] = 32.82, ["Ride"] = 26.18, ["Fly|Ride"] = 65.63, ["Neon"] = 41.99, ["Neon|Ride"] = 59.68, ["Neon|Fly|Ride"] = 210, ["Mega"] = 526.32, ["Mega|Fly"] = 1092.03, ["Mega|Ride"] = 511.24, ["Mega|Fly|Ride"] = 667.71}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 112.87, ["Ride"] = 100.12, ["Fly|Ride"] = 146.99, ["Neon"] = 590.63, ["Neon|Ride"] = 490.88, ["Neon|Fly|Ride"] = 594.32, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2482.65}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 28.67}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 17.55, ["Ride"] = 40.69, ["Fly|Ride"] = 262.5, ["Neon"] = 140.18, ["Neon|Ride"] = 227.94, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 426.04, ["Mega|Ride"] = 624.35, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 138.86, ["Ride"] = 170.6, ["Fly|Ride"] = 210.88, ["Neon"] = 509.03, ["Neon|Ride"] = 446.25, ["Neon|Fly|Ride"] = 514.5, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 78.75, ["Fly"] = 185.31, ["Ride"] = 108.84, ["Fly|Ride"] = 284.36, ["Neon"] = 393.75, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 478.22, ["Mega"] = 1750.88, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 41.97}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 44.65, ["Fly"] = 57.75, ["Ride"] = 45.56, ["Fly|Ride"] = 78.75, ["Neon"] = 305.69, ["Neon|Ride"] = 305.65, ["Neon|Fly|Ride"] = 233.78, ["Mega"] = 4260.2, ["Mega|Fly|Ride"] = 1216.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.91, ["Fly"] = 100.12, ["Ride"] = 44.26, ["Fly|Ride"] = 157.5, ["Neon"] = 27.53, ["Neon|Ride"] = 116.92, ["Neon|Fly|Ride"] = 227.94, ["Mega"] = 114.19, ["Mega|Fly"] = 382.33, ["Mega|Ride"] = 218.66, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 339.56, ["Fly"] = 398.29, ["Ride"] = 318.66, ["Fly|Ride"] = 321.57, ["Neon|Ride"] = 3834.18, ["Neon|Fly|Ride"] = 1049.84, ["Mega|Fly|Ride"] = 4324.1}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 51.14, ["Fly"] = 98.12, ["Ride"] = 60.38, ["Fly|Ride"] = 118.22, ["Neon"] = 284.34, ["Neon|Ride"] = 264.16, ["Neon|Fly|Ride"] = 327.38, ["Mega|Fly|Ride"] = 1595.46}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2887.5, ["Ride"] = 3150, ["Fly|Ride"] = 2887.5, ["Neon"] = 15597.04}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 33.03, ["Fly"] = 227.92, ["Ride"] = 36.74, ["Fly|Ride"] = 93.19, ["Neon"] = 155.49, ["Neon|Ride"] = 251.36, ["Neon|Fly|Ride"] = 345.09, ["Mega"] = 1917.09, ["Mega|Ride"] = 1029.91, ["Mega|Fly|Ride"] = 916.13}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 70.12, ["Ride"] = 86.01, ["Fly|Ride"] = 135.27, ["Neon"] = 393.75, ["Neon|Ride"] = 298.52, ["Neon|Fly|Ride"] = 530.81, ["Mega"] = 6390.29, ["Mega|Ride"] = 1870.68, ["Mega|Fly|Ride"] = 3962.44}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 19.66, ["Fly"] = 48.57, ["Ride"] = 39.35, ["Fly|Ride"] = 102.38, ["Neon"] = 170.63, ["Neon|Fly"] = 276.92, ["Neon|Ride"] = 136.33, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 2598.75, ["Mega|Ride"] = 654.75, ["Mega|Fly|Ride"] = 607.69}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 8.4}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 42.53, ["Ride"] = 42, ["Fly|Ride"] = 105, ["Neon"] = 196.88, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 318.46, ["Mega|Fly|Ride"] = 1416.53}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 33.93}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 249.92, ["Ride"] = 339.15, ["Fly|Ride"] = 341.24, ["Neon|Fly|Ride"] = 1226.95, ["Mega|Fly|Ride"] = 5950.43}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 650.68, ["Ride"] = 597.19, ["Fly|Ride"] = 684.84, ["Neon|Ride"] = 2840.5, ["Neon|Fly|Ride"] = 2130.11, ["Mega"] = 10650.47, ["Mega|Fly|Ride"] = 6431.25}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 3.94}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 16.93, ["Fly"] = 39.32, ["Ride"] = 33.9, ["Fly|Ride"] = 59.06, ["Neon"] = 190.98, ["Neon|Fly"] = 241.78, ["Neon|Ride"] = 156.23, ["Neon|Fly|Ride"] = 165.37, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 11.01}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4734.77, ["Fly"] = 6389.52, ["Ride"] = 5389.11, ["Fly|Ride"] = 4593.75, ["Neon|Fly|Ride"] = 9187.46, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.33, ["Fly"] = 26.23, ["Ride"] = 19.69, ["Fly|Ride"] = 46.76, ["Neon"] = 63.18, ["Neon|Ride"] = 93.74, ["Neon|Fly|Ride"] = 131.93, ["Mega"] = 390.51, ["Mega|Ride"] = 495.97, ["Mega|Fly|Ride"] = 374.07}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.64, ["Fly"] = 79.89, ["Ride"] = 30.15, ["Fly|Ride"] = 77.8, ["Neon"] = 57.52, ["Neon|Ride"] = 69.69, ["Neon|Fly|Ride"] = 168.33, ["Mega"] = 312.18, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 624.35}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 118.13, ["Fly"] = 131.25, ["Ride"] = 122.07, ["Fly|Ride"] = 101.18, ["Neon"] = 421.12, ["Neon|Fly|Ride"] = 580.13}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 7.88, ["Ride"] = 36.22, ["Fly|Ride"] = 142.71, ["Neon"] = 105.46, ["Neon|Ride"] = 65.63, ["Mega"] = 1136.42, ["Mega|Ride"] = 469.7, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1981.1, ["Fly"] = 1506.75, ["Ride"] = 1509.33, ["Fly|Ride"] = 1572.12, ["Neon|Ride"] = 5396.61, ["Neon|Fly|Ride"] = 3150, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 26775, ["Ride"] = 24806.25, ["Fly|Ride"] = 21523.69, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 59642.61, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 198809.03}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 12.46, ["Fly"] = 393.75, ["Ride"] = 48.57, ["Fly|Ride"] = 85.21, ["Neon"] = 125.18, ["Neon|Ride"] = 178.38, ["Neon|Fly|Ride"] = 280.12, ["Mega"] = 1207.78, ["Mega|Ride"] = 744.49, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 32.8, ["Ride"] = 42.61, ["Fly|Ride"] = 111.27, ["Neon"] = 14.12, ["Neon|Fly"] = 127.82, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 123.64, ["Mega"] = 104.89, ["Mega|Fly"] = 249.37, ["Mega|Ride"] = 170.42, ["Mega|Fly|Ride"] = 238.88}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 18.67}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 5.25, ["Ride"] = 23.61, ["Fly|Ride"] = 106.51, ["Neon"] = 22.24, ["Neon|Ride"] = 45.8, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 239.45, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 384.57}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 733.69, ["Ride"] = 698.24, ["Fly|Ride"] = 735, ["Neon"] = 3806.25, ["Neon|Ride"] = 3834.18, ["Neon|Fly|Ride"] = 2806.02, ["Mega|Fly|Ride"] = 9656.78}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1115.63, ["Fly"] = 1050, ["Ride"] = 1141.88, ["Fly|Ride"] = 1155, ["Neon|Fly|Ride"] = 3294.38, ["Mega|Fly|Ride"] = 13477.11}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 17.55, ["Fly"] = 78.38, ["Ride"] = 36.75, ["Fly|Ride"] = 85.21, ["Neon"] = 79.99, ["Neon|Ride"] = 104.39, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 525, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 574.88}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 27.44}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 52.48, ["Fly"] = 65.62, ["Ride"] = 65.63, ["Fly|Ride"] = 105, ["Neon"] = 426.04, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1311.19}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 52.34, ["Fly"] = 213, ["Ride"] = 71.36, ["Fly|Ride"] = 169.15, ["Neon"] = 426.04, ["Neon|Ride"] = 426.04, ["Neon|Fly|Ride"] = 779.37, ["Mega"] = 2146.31, ["Mega|Fly|Ride"] = 2184.03}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.74, ["Fly|Ride"] = 35.66, ["Neon"] = 36.28, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 208.69, ["Mega"] = 274.8, ["Mega|Ride"] = 358.95, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 49.87, ["Fly"] = 68.14, ["Ride"] = 62.99, ["Fly|Ride"] = 105, ["Neon"] = 1136.42, ["Neon|Ride"] = 248.07, ["Neon|Fly|Ride"] = 236.25, ["Mega|Fly|Ride"] = 905.63}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Ride"] = 28.64, ["Fly|Ride"] = 83.61, ["Neon"] = 18.88, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 568.67, ["Mega"] = 229.61, ["Mega|Fly"] = 1136.42, ["Mega|Ride"] = 262.69, ["Mega|Fly|Ride"] = 833.26}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.81, ["Fly"] = 54.32, ["Ride"] = 26.25, ["Fly|Ride"] = 95.81, ["Neon"] = 105, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 500.59}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 12.47, ["Ride"] = 44.73, ["Fly|Ride"] = 213, ["Neon"] = 177.87, ["Neon|Ride"] = 186.4, ["Neon|Fly|Ride"] = 553.84, ["Mega|Fly|Ride"] = 708.01}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 15.08, ["Fly"] = 28.74, ["Ride"] = 45.92, ["Fly|Ride"] = 82.6, ["Neon"] = 71.37, ["Neon|Ride"] = 79.9, ["Neon|Fly|Ride"] = 125.69, ["Mega"] = 1065.06, ["Mega|Ride"] = 455.85, ["Mega|Fly|Ride"] = 382.36}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 4462.5, ["Ride"] = 4830, ["Fly|Ride"] = 4593.74, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 19687.5}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 205.33, ["Fly"] = 209.98, ["Ride"] = 160.13, ["Fly|Ride"] = 251.73, ["Neon"] = 525, ["Neon|Ride"] = 653.96, ["Neon|Fly|Ride"] = 557.82, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 19.67, ["Fly"] = 66.94, ["Ride"] = 39.34, ["Fly|Ride"] = 95.11, ["Neon"] = 60.38, ["Neon|Fly"] = 149.6, ["Neon|Ride"] = 66.94, ["Neon|Fly|Ride"] = 169.15, ["Mega"] = 266.43, ["Mega|Fly"] = 433.49, ["Mega|Ride"] = 229.94, ["Mega|Fly|Ride"] = 422.82}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 17.55, ["Fly|Ride"] = 65.63, ["Neon"] = 17.07, ["Neon|Ride"] = 109.94, ["Mega"] = 276.92}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 22.2, ["Fly"] = 120.74, ["Ride"] = 50.07, ["Fly|Ride"] = 140.22, ["Neon"] = 120.75, ["Neon|Fly"] = 335.73, ["Neon|Ride"] = 124.38, ["Neon|Fly|Ride"] = 208.69, ["Mega"] = 320.77, ["Mega|Fly"] = 710.4, ["Mega|Ride"] = 343.88, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 15620.25, ["Ride"] = 14199.64, ["Fly|Ride"] = 10893.75, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 113605.32}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 69.57, ["Fly"] = 241.75, ["Ride"] = 143.77, ["Fly|Ride"] = 211.32, ["Neon"] = 1378.19, ["Neon|Ride"] = 994.77, ["Neon|Fly|Ride"] = 479.07, ["Mega"] = 2840.5, ["Mega|Fly|Ride"] = 4676.69}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 45.92, ["Fly"] = 459.38, ["Ride"] = 48.51, ["Fly|Ride"] = 73.5, ["Neon"] = 390.7, ["Neon|Fly"] = 467.91, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 6.2, ["Ride"] = 21.32, ["Fly|Ride"] = 68.17, ["Neon"] = 54.33, ["Neon|Ride"] = 49.8, ["Neon|Fly|Ride"] = 120.75, ["Mega"] = 369.59, ["Mega|Ride"] = 339.84, ["Mega|Fly|Ride"] = 420.72}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 350.44, ["Fly"] = 849.7, ["Ride"] = 413.44, ["Fly|Ride"] = 450.16, ["Neon"] = 1312.5, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 4987.5}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.63, ["Fly"] = 57.75, ["Ride"] = 28.32, ["Fly|Ride"] = 78.75, ["Neon"] = 22.37, ["Neon|Ride"] = 78.37, ["Mega"] = 98.36, ["Mega|Fly"] = 278.37, ["Mega|Ride"] = 190.59, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 82.51, ["Fly"] = 149.1, ["Ride"] = 91.8, ["Fly|Ride"] = 171.94, ["Neon"] = 299.25, ["Neon|Ride"] = 354.2, ["Neon|Fly|Ride"] = 426.56, ["Mega"] = 2104.53, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 12.79, ["Fly"] = 13.11, ["Ride"] = 15.72, ["Fly|Ride"] = 27.34, ["Neon"] = 50.07, ["Neon|Ride"] = 61.78, ["Neon|Fly|Ride"] = 77.42, ["Mega"] = 2556.14, ["Mega|Fly|Ride"] = 336.57}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 6.57}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 59.82, ["Ride"] = 93.58, ["Fly|Ride"] = 525, ["Neon"] = 328.13, ["Neon|Fly"] = 1704.09, ["Neon|Ride"] = 369.59, ["Neon|Fly|Ride"] = 383.42, ["Mega"] = 2130.11, ["Mega|Ride"] = 2231.25, ["Mega|Fly|Ride"] = 1543.32}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 8.65, ["Fly"] = 42.61, ["Ride"] = 22.4, ["Fly|Ride"] = 70.19, ["Neon"] = 91.62, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 391.95, ["Mega|Ride"] = 383.42, ["Mega|Fly|Ride"] = 419.58}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 24.94}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 17.38, ["Fly"] = 210, ["Ride"] = 32.29, ["Fly|Ride"] = 140.36, ["Neon"] = 203.55, ["Neon|Ride"] = 144.87, ["Neon|Fly|Ride"] = 232.72, ["Mega"] = 1543.5, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 2027.36}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.59, ["Ride"] = 23.41, ["Neon"] = 17.07, ["Neon|Ride"] = 142.73, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 108.94, ["Mega|Ride"] = 254.57, ["Mega|Fly|Ride"] = 396.38}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 9.35, ["Ride"] = 27.56, ["Fly|Ride"] = 76.39, ["Neon"] = 50.03, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 211.96, ["Mega"] = 694.43, ["Mega|Ride"] = 426.04, ["Mega|Fly|Ride"] = 518.44}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 242.82, ["Fly"] = 425.98, ["Ride"] = 284.41, ["Fly|Ride"] = 312.14, ["Neon|Fly|Ride"] = 1384.58, ["Mega|Fly|Ride"] = 8031.53}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 19.69, ["Ride"] = 40.48, ["Fly|Ride"] = 129.51, ["Neon"] = 223.13, ["Neon|Ride"] = 231, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 686.83}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 38.06, ["Fly"] = 71.36, ["Ride"] = 60.38, ["Fly|Ride"] = 94.5, ["Neon"] = 323.5, ["Neon|Ride"] = 350.84, ["Neon|Fly|Ride"] = 452.48, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 38.95, ["Fly"] = 62.84, ["Ride"] = 57.47, ["Fly|Ride"] = 125.15, ["Neon"] = 98.43, ["Neon|Ride"] = 100.13, ["Neon|Fly|Ride"] = 323.87, ["Mega"] = 361.6, ["Mega|Fly"] = 568.76, ["Mega|Ride"] = 837.93, ["Mega|Fly|Ride"] = 504}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 9939.97, ["Ride"] = 9939.97, ["Fly|Ride"] = 7743.75, ["Neon|Fly|Ride"] = 13429.5, ["Mega|Fly|Ride"] = 47250}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1652.02, ["Fly"] = 1803.99, ["Ride"] = 1661.62, ["Fly|Ride"] = 1588.13, ["Neon"] = 7798.52, ["Neon|Fly|Ride"] = 3471.86, ["Mega|Fly|Ride"] = 14344.05}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 334.69, ["Ride"] = 391.13, ["Fly|Ride"] = 498.75, ["Neon"] = 1419.22, ["Neon|Ride"] = 1065.06, ["Neon|Fly|Ride"] = 1361.14, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6106.99}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 8.7, ["Fly"] = 19.09, ["Ride"] = 18.21, ["Fly|Ride"] = 32.82, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 183.87, ["Mega|Ride"] = 779.63, ["Mega|Fly|Ride"] = 569.29}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.59, ["Ride"] = 17.07, ["Fly|Ride"] = 146.97, ["Neon"] = 8.53, ["Neon|Ride"] = 42.62, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 113.69, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 26.14, ["Fly"] = 39.38, ["Ride"] = 32.78, ["Fly|Ride"] = 75.28, ["Neon"] = 142.73, ["Neon|Ride"] = 118.12, ["Neon|Fly|Ride"] = 151.25, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 19.13, ["Ride"] = 12.44, ["Fly|Ride"] = 36.27, ["Neon"] = 15.73, ["Neon|Fly"] = 58.5, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 84, ["Mega"] = 164.04, ["Mega|Ride"] = 233.85, ["Mega|Fly|Ride"] = 240.19}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 249.38, ["Fly"] = 288.75, ["Ride"] = 254.63, ["Fly|Ride"] = 280.44, ["Neon|Ride"] = 1023.75, ["Neon|Fly|Ride"] = 899.07, ["Mega"] = 4970.59, ["Mega|Fly|Ride"] = 4450.68}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 19.67, ["Fly"] = 32.8, ["Ride"] = 27.99, ["Fly|Ride"] = 66.94, ["Neon"] = 157.61, ["Neon|Ride"] = 87.72, ["Neon|Fly|Ride"] = 127.32, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 733.08}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 10.12, ["Fly"] = 27.69, ["Ride"] = 21, ["Fly|Ride"] = 32.66, ["Neon"] = 85.22, ["Neon|Fly"] = 113.25, ["Neon|Ride"] = 85.2, ["Neon|Fly|Ride"] = 136.5, ["Mega"] = 1575, ["Mega|Ride"] = 539.99, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 340.79, ["Fly"] = 656.25, ["Ride"] = 484.32, ["Fly|Ride"] = 355.79, ["Neon|Ride"] = 2196.14, ["Mega|Ride"] = 17617.06, ["Mega|Fly|Ride"] = 7292.39}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1299.38, ["Ride"] = 1246.88, ["Fly|Ride"] = 1271.82, ["Neon"] = 4984.44, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 52.5, ["Fly"] = 100.12, ["Ride"] = 56.05, ["Fly|Ride"] = 72.19, ["Neon"] = 506.98, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 413.25, ["Mega|Fly|Ride"] = 1395.22}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 126, ["Fly"] = 240.69, ["Ride"] = 159.33, ["Fly|Ride"] = 208.69, ["Neon"] = 577.5, ["Neon|Fly"] = 748.43, ["Neon|Ride"] = 624.25, ["Neon|Fly|Ride"] = 603.74, ["Mega|Fly|Ride"] = 2982.15}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 17.55, ["Fly"] = 156.73, ["Ride"] = 66.04, ["Fly|Ride"] = 68.17, ["Neon"] = 284.34, ["Neon|Ride"] = 147.88, ["Neon|Fly|Ride"] = 254.52, ["Mega|Ride"] = 935.36, ["Mega|Fly|Ride"] = 994.77}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 164.01, ["Ride"] = 585.72, ["Fly|Ride"] = 597.19, ["Neon"] = 426.04, ["Neon|Fly|Ride"] = 426.04}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1509.38, ["Ride"] = 1505.6, ["Fly|Ride"] = 1601.25, ["Mega|Fly|Ride"] = 31491.58}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 49.85, ["Ride"] = 59.07, ["Fly|Ride"] = 142.71, ["Neon"] = 284.81, ["Neon|Ride"] = 255.63, ["Neon|Fly|Ride"] = 531.48, ["Mega"] = 1989.52, ["Mega|Ride"] = 2343.11, ["Mega|Fly|Ride"] = 1787.16}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 620.73, ["Fly"] = 675.94, ["Ride"] = 576.37, ["Fly|Ride"] = 603.12, ["Neon|Ride"] = 1447.42, ["Neon|Fly|Ride"] = 1111.88, ["Mega|Fly|Ride"] = 2884.88}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 38.43, ["Fly"] = 50.07, ["Ride"] = 42.61, ["Fly|Ride"] = 100.12, ["Neon"] = 206.63, ["Neon|Ride"] = 185.34, ["Neon|Fly|Ride"] = 254.94, ["Mega|Fly|Ride"] = 781.76}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16.65, ["Fly|Ride"] = 39.38, ["Neon"] = 10.5, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 31.61, ["Neon|Fly|Ride"] = 79.02, ["Mega"] = 104.9, ["Mega|Ride"] = 173.79, ["Mega|Fly|Ride"] = 191.61}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 39.69, ["Ride"] = 66.94, ["Fly|Ride"] = 244.13, ["Neon"] = 383.42, ["Neon|Ride"] = 426.04, ["Neon|Fly|Ride"] = 850.99, ["Mega"] = 1403.01, ["Mega|Fly|Ride"] = 1052.34}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 514.49, ["Fly"] = 899.07, ["Ride"] = 508.14, ["Fly|Ride"] = 511.88, ["Neon|Ride"] = 2027.74, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 6244.38}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 472.5, ["Ride"] = 553.88, ["Fly|Ride"] = 721.88, ["Neon"] = 3551.94, ["Mega|Fly|Ride"] = 9779.27}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 17.55, ["Fly"] = 28.77, ["Ride"] = 17, ["Fly|Ride"] = 38.06, ["Neon"] = 100.13, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 126, ["Mega|Fly|Ride"] = 408.99}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 5.25, ["Ride"] = 19.69, ["Fly|Ride"] = 49, ["Neon"] = 80.96, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 170.42, ["Mega"] = 710.4, ["Mega|Ride"] = 455.85, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.46, ["Fly"] = 39.38, ["Ride"] = 17.07, ["Fly|Ride"] = 67.11, ["Neon"] = 9.96, ["Neon|Fly"] = 71.31, ["Neon|Ride"] = 38.36, ["Neon|Fly|Ride"] = 120.74, ["Mega"] = 109.89, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 23.6, ["Fly"] = 43.31, ["Ride"] = 34.13, ["Fly|Ride"] = 101.05, ["Neon|Ride"] = 191.63, ["Neon|Fly|Ride"] = 196.88, ["Mega|Fly|Ride"] = 776.24}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 24.86, ["Ride"] = 44.41, ["Fly|Ride"] = 624.54, ["Neon"] = 184.54, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 637.98, ["Mega"] = 1403.01, ["Mega|Ride"] = 992.63, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 7.96, ["Fly"] = 52.5, ["Ride"] = 27.54, ["Fly|Ride"] = 82.37, ["Neon"] = 65.61, ["Neon|Fly"] = 93.5, ["Neon|Ride"] = 62.99, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 393.75, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 414.01}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 31.79, ["Fly"] = 113.48, ["Ride"] = 34.84, ["Fly|Ride"] = 74.86, ["Neon"] = 249.57, ["Neon|Ride"] = 230.03, ["Neon|Fly|Ride"] = 232.89, ["Mega"] = 2100, ["Mega|Ride"] = 1215.95, ["Mega|Fly|Ride"] = 769.69}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.1, ["Fly"] = 16.79, ["Ride"] = 14.42, ["Fly|Ride"] = 42, ["Neon"] = 14.42, ["Neon|Ride"] = 26.43, ["Neon|Fly|Ride"] = 105, ["Mega"] = 241.74, ["Mega|Ride"] = 467.69, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.51, ["Fly"] = 41.54, ["Ride"] = 21.34, ["Fly|Ride"] = 142.71, ["Neon"] = 24.18, ["Neon|Fly"] = 156.72, ["Neon|Ride"] = 46.6, ["Neon|Fly|Ride"] = 144.37, ["Mega"] = 199.07, ["Mega|Fly"] = 1136.42, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 661.55}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 37.38, ["Fly"] = 39.37, ["Ride"] = 40.48, ["Fly|Ride"] = 72.96, ["Neon"] = 252.58, ["Neon|Ride"] = 224.6, ["Neon|Fly|Ride"] = 180.76, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1811.25, ["Fly"] = 1862.44, ["Ride"] = 1837.5, ["Fly|Ride"] = 1719.38, ["Neon|Fly|Ride"] = 3868.02, ["Mega|Fly|Ride"] = 14003.07}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 418.69, ["Fly"] = 624.54, ["Ride"] = 439.69, ["Fly|Ride"] = 456.52, ["Neon"] = 3119.66, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 1840.42, ["Mega|Fly|Ride"] = 6954.76}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 204.32, ["Fly"] = 314.16, ["Ride"] = 241.76, ["Fly|Ride"] = 288.75, ["Neon"] = 852.06, ["Neon|Ride"] = 885.94, ["Neon|Fly|Ride"] = 1311.19, ["Mega|Fly|Ride"] = 3622.5}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 32.68}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 22.18, ["Fly"] = 65.63, ["Ride"] = 29.49, ["Fly|Ride"] = 109.95, ["Neon"] = 539.99, ["Neon|Ride"] = 900.89, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1232.33, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29817.73, ["Fly"] = 20998.69, ["Ride"] = 21298.37, ["Fly|Ride"] = 15742.1, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 163.9, ["Fly"] = 223.65, ["Ride"] = 177.19, ["Fly|Ride"] = 249.99, ["Neon"] = 617.74, ["Neon|Fly"] = 1101.89, ["Neon|Ride"] = 593.24, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 3124.87, ["Mega|Ride"] = 3124.87, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 284.36, ["Ride"] = 355.7, ["Fly|Ride"] = 469.64, ["Neon|Fly|Ride"] = 1704.09}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 89.76, ["Fly"] = 425.98, ["Ride"] = 93.58, ["Fly|Ride"] = 196.69, ["Neon|Ride"] = 406.87, ["Neon|Fly|Ride"] = 462.24, ["Mega"] = 1946.97, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 13.13, ["Fly"] = 57.52, ["Ride"] = 26.25, ["Fly|Ride"] = 85.21, ["Neon"] = 85.2, ["Neon|Ride"] = 113.92, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 622.13, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3929.51, ["Ride"] = 3346.88, ["Fly|Ride"] = 3675, ["Neon|Ride"] = 13206.59, ["Neon|Fly|Ride"] = 28401.6}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 20.48, ["Fly"] = 35.1, ["Ride"] = 25.57, ["Fly|Ride"] = 52, ["Neon"] = 235.38, ["Neon|Ride"] = 181.08, ["Neon|Fly|Ride"] = 150.94, ["Mega|Ride"] = 632.65, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 18.35, ["Fly"] = 53.03, ["Ride"] = 33.87, ["Fly|Ride"] = 78.75, ["Neon"] = 355.73, ["Neon|Fly|Ride"] = 362.53, ["Mega|Fly|Ride"] = 1402.43}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 522.38, ["Fly"] = 535.5, ["Ride"] = 576.94, ["Fly|Ride"] = 633.31, ["Neon"] = 1512.38, ["Neon|Fly"] = 1491.08, ["Neon|Ride"] = 1257.36, ["Neon|Fly|Ride"] = 1311.18, ["Mega|Ride"] = 5857.78, ["Mega|Fly|Ride"] = 4721.06}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 7.87, ["Fly"] = 23.56, ["Ride"] = 19.69, ["Fly|Ride"] = 31.49, ["Neon"] = 100.13, ["Neon|Ride"] = 78.33, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 604.96, ["Mega|Fly|Ride"] = 412.19}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 9.37, ["Ride"] = 28.67, ["Fly|Ride"] = 138.45, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 134.22, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 84.97, ["Fly"] = 233.91, ["Ride"] = 91.7, ["Fly|Ride"] = 165.38, ["Neon"] = 743.96, ["Neon|Ride"] = 568.76, ["Neon|Fly|Ride"] = 575.4, ["Mega|Fly|Ride"] = 1983.19}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 15.73, ["Fly"] = 136.33, ["Ride"] = 39.31, ["Fly|Ride"] = 142.49, ["Neon"] = 86.62, ["Neon|Ride"] = 127.4, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 203.84, ["Mega|Fly"] = 523.69, ["Mega|Ride"] = 221.82, ["Mega|Fly|Ride"] = 346.5}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 4200, ["Ride"] = 3570.63, ["Fly|Ride"] = 3474.65, ["Neon"] = 12477.41, ["Neon|Ride"] = 17152.67, ["Neon|Fly|Ride"] = 7743.75, ["Mega"] = 63902.79, ["Mega|Fly|Ride"] = 29922.25}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 20.97, ["Fly"] = 48.99, ["Ride"] = 45.75, ["Fly|Ride"] = 88.48, ["Neon"] = 190.14, ["Neon|Ride"] = 208.32, ["Neon|Fly|Ride"] = 312.27, ["Mega|Fly|Ride"] = 1823.92}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7484.68, ["Fly"] = 5978.44, ["Ride"] = 7875, ["Fly|Ride"] = 6122.82, ["Neon|Fly|Ride"] = 15093.75, ["Mega|Fly|Ride"] = 57750}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.63, ["Fly"] = 17.06, ["Ride"] = 10.5, ["Fly|Ride"] = 27.57, ["Neon"] = 11.47, ["Neon|Fly"] = 71.37, ["Neon|Ride"] = 38.36, ["Neon|Fly|Ride"] = 79.9, ["Mega"] = 157.64, ["Mega|Ride"] = 142.73, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 15.65, ["Fly"] = 28.75, ["Ride"] = 17.48, ["Fly|Ride"] = 39.38, ["Neon"] = 199.18, ["Neon|Fly"] = 420.72, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 177.09, ["Mega|Ride"] = 1296.11, ["Mega|Fly|Ride"] = 910.64}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 12.26, ["Ride"] = 27.71, ["Fly|Ride"] = 94.5, ["Neon"] = 42.62, ["Neon|Ride"] = 105.26, ["Neon|Fly|Ride"] = 183.52, ["Mega|Ride"] = 624.35, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 28.77, ["Fly"] = 112.27, ["Ride"] = 26.25, ["Fly|Ride"] = 98.43, ["Neon"] = 105, ["Neon|Ride"] = 163.21, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 735, ["Mega|Ride"] = 1704.09, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 7.98, ["Fly"] = 22.32, ["Ride"] = 15.7, ["Fly|Ride"] = 32.82, ["Neon"] = 16, ["Neon|Ride"] = 92.68, ["Neon|Fly|Ride"] = 113.97, ["Mega"] = 1137.49, ["Mega|Ride"] = 617.74, ["Mega|Fly|Ride"] = 624.35}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3235.29}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 14.75}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 182.44, ["Fly"] = 326.94, ["Ride"] = 295.31, ["Fly|Ride"] = 288.62, ["Neon|Ride"] = 1704.09, ["Neon|Fly|Ride"] = 1559.99}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 11.53, ["Fly"] = 132.06, ["Ride"] = 26.25, ["Fly|Ride"] = 140.36, ["Neon"] = 107.16, ["Neon|Ride"] = 142.25, ["Neon|Fly|Ride"] = 296.65, ["Mega"] = 455.85, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 8.54}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 7.87, ["Ride"] = 26.23, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 849.92, ["Mega|Fly|Ride"] = 852.06}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2304.75}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 85.31, ["Ride"] = 140.36, ["Fly|Ride"] = 249.38, ["Neon"] = 706.13, ["Neon|Ride"] = 656.13, ["Neon|Fly|Ride"] = 693.35, ["Mega|Fly|Ride"] = 1349.42}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 44.63, ["Ride"] = 112.88, ["Fly|Ride"] = 362.25, ["Neon"] = 328.13, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 706.14, ["Mega|Fly|Ride"] = 1252.39}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 170.46, ["Ride"] = 181.05, ["Fly|Ride"] = 269.64, ["Neon"] = 920.07, ["Neon|Ride"] = 864.94, ["Neon|Fly|Ride"] = 962.82, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 932.65, ["Fly"] = 2555.82, ["Ride"] = 976.5, ["Fly|Ride"] = 1076.25, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 21300.93}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 14.44, ["Fly"] = 78.38, ["Ride"] = 32.82, ["Fly|Ride"] = 42.61, ["Neon"] = 113.93, ["Neon|Ride"] = 156.72, ["Neon|Fly|Ride"] = 207.69, ["Mega"] = 935.36, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 568.76}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 359.08, ["Fly"] = 2100, ["Ride"] = 446.25, ["Fly|Ride"] = 492.19, ["Neon"] = 2513.53, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 2698.84, ["Mega|Fly|Ride"] = 9941.16}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 32.22}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 7.88, ["Ride"] = 33.01, ["Fly|Ride"] = 133.34, ["Neon"] = 49.48, ["Neon|Ride"] = 149.13, ["Neon|Fly|Ride"] = 496.33, ["Mega"] = 338.29, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 457.15}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 4.97, ["Fly"] = 350.87, ["Ride"] = 26.24, ["Fly|Ride"] = 65.63, ["Neon"] = 42.62, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 233.85, ["Mega|Ride"] = 273.6, ["Mega|Fly|Ride"] = 390.51}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 60.42}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 21.27, ["Ride"] = 25.55, ["Fly|Ride"] = 45.94, ["Neon"] = 142.73, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 199.18, ["Mega"] = 825.43, ["Mega|Ride"] = 1052.28, ["Mega|Fly|Ride"] = 992.63}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 19.19, ["Fly"] = 26.25, ["Ride"] = 35.37, ["Fly|Ride"] = 59.07, ["Neon"] = 127.82, ["Neon|Fly"] = 142.73, ["Neon|Ride"] = 253.5, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 994.77, ["Mega|Ride"] = 824.36, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5196.45, ["Fly"] = 12993.75, ["Ride"] = 5512.49, ["Fly|Ride"] = 5091.19, ["Neon|Fly|Ride"] = 9579.94, ["Mega|Fly|Ride"] = 35437.5}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 6.54, ["Fly"] = 156.73, ["Ride"] = 24.67, ["Fly|Ride"] = 57.75, ["Neon"] = 24.97, ["Neon|Fly"] = 138.04, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 156.18, ["Mega"] = 210.9, ["Mega|Ride"] = 220.5, ["Mega|Fly|Ride"] = 382.65}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 16.1}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 99.75, ["Fly"] = 376.99, ["Ride"] = 92.58, ["Fly|Ride"] = 230.04, ["Neon"] = 417.38, ["Neon|Ride"] = 395.07, ["Neon|Fly|Ride"] = 546.13, ["Mega"] = 2231.25, ["Mega|Fly|Ride"] = 2230.23}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 52.45, ["Fly"] = 157.5, ["Ride"] = 97.3, ["Fly|Ride"] = 87.66, ["Neon"] = 266.38, ["Neon|Ride"] = 220.47, ["Neon|Fly|Ride"] = 355.69, ["Mega"] = 1122.57, ["Mega|Ride"] = 1132.16, ["Mega|Fly|Ride"] = 1020.7}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 17.54, ["Fly"] = 54.39, ["Ride"] = 22.32, ["Fly|Ride"] = 62.2, ["Neon"] = 113.12, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 590.63, ["Mega|Fly|Ride"] = 624.14}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.68, ["Fly"] = 23.61, ["Ride"] = 28.77, ["Fly|Ride"] = 65.62, ["Neon"] = 22.16, ["Neon|Fly"] = 27.57, ["Neon|Ride"] = 39.37, ["Neon|Fly|Ride"] = 105, ["Mega"] = 134.01, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 138.48, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 9.74, ["Fly"] = 127.81, ["Ride"] = 26.25, ["Fly|Ride"] = 67.55, ["Neon"] = 68.23, ["Neon|Fly"] = 85.22, ["Neon|Ride"] = 63.77, ["Neon|Fly|Ride"] = 129.45, ["Mega"] = 467.69, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 505.59}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 9.19, ["Fly"] = 19.69, ["Ride"] = 21, ["Fly|Ride"] = 32.81, ["Neon"] = 142.73, ["Neon|Fly"] = 126.76, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 123.38, ["Mega|Fly|Ride"] = 511.24}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 196.88}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 8.48, ["Ride"] = 140.44, ["Fly|Ride"] = 710.32, ["Neon"] = 78.17, ["Neon|Fly|Ride"] = 710.4, ["Mega"] = 511.24, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 709.33}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 128.63, ["Ride"] = 133.33, ["Fly|Ride"] = 213, ["Neon|Ride"] = 1420.79}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 39.38, ["Ride"] = 65.55, ["Fly|Ride"] = 63.91, ["Neon"] = 213.03, ["Neon|Ride"] = 312.77, ["Neon|Fly|Ride"] = 412.13, ["Mega"] = 787.49, ["Mega|Ride"] = 977.72, ["Mega|Fly|Ride"] = 846.57}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 616.88, ["Fly"] = 731.07, ["Ride"] = 640.49, ["Fly|Ride"] = 630, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1745.63, ["Mega|Fly|Ride"] = 7306.35}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 185.31, ["Ride"] = 210, ["Fly|Ride"] = 210, ["Neon"] = 969.26, ["Neon|Ride"] = 967.11, ["Neon|Fly|Ride"] = 1165.18, ["Mega"] = 8378.73, ["Mega|Fly|Ride"] = 4685.16}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 75.87}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 7.45, ["Fly"] = 26.25, ["Ride"] = 13.13, ["Fly|Ride"] = 59.07, ["Neon"] = 65.63, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 92.3, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 353.07}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 367.5, ["Fly"] = 676.22, ["Ride"] = 367.96, ["Fly|Ride"] = 383.76, ["Neon|Ride"] = 1420.79, ["Neon|Fly|Ride"] = 1248.06, ["Mega|Fly|Ride"] = 3871.88}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 8.27}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 42.61, ["Fly"] = 459.38, ["Ride"] = 105.45, ["Fly|Ride"] = 215.25, ["Neon"] = 354.37, ["Neon|Fly"] = 1050, ["Neon|Ride"] = 387.69, ["Neon|Fly|Ride"] = 418.69, ["Mega"] = 1443.75, ["Mega|Ride"] = 1704.09, ["Mega|Fly|Ride"] = 1490.26}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 140.16, ["Ride"] = 170.63, ["Fly|Ride"] = 211.98, ["Neon|Ride"] = 994.77}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 5.51, ["Ride"] = 26.25, ["Fly|Ride"] = 70.22, ["Neon"] = 40.69, ["Neon|Ride"] = 62.91, ["Mega"] = 191.72, ["Mega|Ride"] = 226.7, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 14.04, ["Fly"] = 23.63, ["Ride"] = 26.25, ["Fly|Ride"] = 99.58, ["Neon"] = 85.31, ["Neon|Ride"] = 125.22, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 412.13, ["Mega|Ride"] = 583.67, ["Mega|Fly|Ride"] = 620.85}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 12.96, ["Ride"] = 53.82, ["Fly|Ride"] = 144.38, ["Neon"] = 142.21, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 194.25, ["Mega"] = 315, ["Mega|Ride"] = 420.92, ["Mega|Fly|Ride"] = 710.4}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.87, ["Fly"] = 340.79, ["Ride"] = 43.98, ["Fly|Ride"] = 112.9, ["Neon"] = 14.11, ["Neon|Fly"] = 100.11, ["Neon|Ride"] = 45.76, ["Neon|Fly|Ride"] = 180.17, ["Mega"] = 98.44, ["Mega|Fly"] = 188.99, ["Mega|Ride"] = 133.3, ["Mega|Fly|Ride"] = 238.07}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 313.69, ["Fly"] = 424.92, ["Ride"] = 334.69, ["Fly|Ride"] = 357, ["Neon|Ride"] = 1745.63, ["Neon|Fly|Ride"] = 1704.94, ["Mega|Fly|Ride"] = 5676.7}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 37.29, ["Fly"] = 199.15, ["Ride"] = 91.61, ["Fly|Ride"] = 183.75, ["Neon"] = 312.06, ["Neon|Ride"] = 325.5, ["Neon|Fly|Ride"] = 525, ["Mega"] = 1214.07, ["Mega|Ride"] = 1576.28, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 56.44, ["Ride"] = 73.39, ["Fly|Ride"] = 129.83, ["Neon"] = 284.39, ["Neon|Ride"] = 284.39, ["Neon|Fly|Ride"] = 284.39, ["Mega"] = 1621.66, ["Mega|Ride"] = 1668.42, ["Mega|Fly|Ride"] = 1417.42}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 15.99, ["Ride"] = 26.24, ["Fly|Ride"] = 71.36, ["Neon|Ride"] = 594.06, ["Neon|Fly|Ride"] = 483.54, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 15.44, ["Ride"] = 39.51, ["Fly|Ride"] = 65.63, ["Neon"] = 85.22, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 154.45, ["Mega"] = 353.07, ["Mega|Fly"] = 525, ["Mega|Ride"] = 379.67, ["Mega|Fly|Ride"] = 466.07}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.05, ["Fly"] = 53.17, ["Ride"] = 18.72, ["Fly|Ride"] = 46.03, ["Neon"] = 10.49, ["Neon|Ride"] = 29.17, ["Neon|Fly|Ride"] = 78.36, ["Mega"] = 103.59, ["Mega|Ride"] = 125.89, ["Mega|Fly|Ride"] = 249.2}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 853.13, ["Fly"] = 1019.1, ["Ride"] = 856.86, ["Fly|Ride"] = 819, ["Neon"] = 3551.94, ["Neon|Ride"] = 2625, ["Neon|Fly|Ride"] = 1968.75, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 182.44, ["Fly"] = 264.11, ["Ride"] = 187.95, ["Fly|Ride"] = 236.24, ["Neon"] = 781.76, ["Neon|Ride"] = 848.65, ["Neon|Fly|Ride"] = 847.86, ["Mega"] = 10650.47, ["Mega|Ride"] = 5924.2, ["Mega|Fly|Ride"] = 2602.28}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 71.34, ["Fly"] = 126.74, ["Ride"] = 85.21, ["Fly|Ride"] = 142.12, ["Neon"] = 292.9, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1640.63, ["Mega|Ride"] = 1341.98, ["Mega|Fly|Ride"] = 1292.97}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 150.76, ["Fly"] = 314.16, ["Ride"] = 155.71, ["Fly|Ride"] = 190.78, ["Neon"] = 781.76, ["Neon|Ride"] = 701.66, ["Neon|Fly|Ride"] = 624.47, ["Mega"] = 5680.97, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 16.14, ["Ride"] = 24.62, ["Fly|Ride"] = 64.05, ["Neon"] = 109.71, ["Neon|Ride"] = 126.74, ["Neon|Fly|Ride"] = 305.82, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 215.71, ["Ride"] = 231, ["Neon"] = 1042.54, ["Neon|Ride"] = 947.91, ["Neon|Fly|Ride"] = 962.82, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3052.07}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 66.94, ["Fly"] = 105, ["Ride"] = 95.11, ["Fly|Ride"] = 78.38, ["Neon|Ride"] = 416.32, ["Neon|Fly|Ride"] = 515.63}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1260, ["Ride"] = 1181.25, ["Fly|Ride"] = 1114.31, ["Neon"] = 13125, ["Neon|Ride"] = 12780.57, ["Neon|Fly|Ride"] = 4793.6, ["Mega"] = 51122.24, ["Mega|Fly|Ride"] = 19881.23}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 5.92, ["Fly"] = 57.43, ["Ride"] = 26.5, ["Fly|Ride"] = 80.07, ["Neon"] = 30.24, ["Neon|Fly"] = 122.48, ["Neon|Ride"] = 71.37, ["Neon|Fly|Ride"] = 148.53, ["Mega"] = 212.63, ["Mega|Ride"] = 261.17, ["Mega|Fly|Ride"] = 359.12}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 36.33, ["Ride"] = 53.54, ["Fly|Ride"] = 86.57, ["Neon"] = 315, ["Neon|Ride"] = 1136.42, ["Neon|Fly|Ride"] = 291.38, ["Mega"] = 710.4, ["Mega|Ride"] = 914.9, ["Mega|Fly|Ride"] = 890.97}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 50.09, ["Fly"] = 37.28, ["Ride"] = 58.52, ["Fly|Ride"] = 82.67, ["Neon|Ride"] = 233.68, ["Neon|Fly|Ride"] = 283.82, ["Mega|Fly|Ride"] = 1379.44}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2369.59, ["Ride"] = 783.56, ["Fly|Ride"] = 784.88, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 525, ["Fly"] = 425.98, ["Ride"] = 451.55, ["Fly|Ride"] = 367.42, ["Neon|Ride"] = 1846.81, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7794.87}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 87.07, ["Fly"] = 191.7, ["Ride"] = 91.86, ["Fly|Ride"] = 189.56, ["Neon"] = 630.52, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 4226.7, ["Mega|Ride"] = 2103.49, ["Mega|Fly|Ride"] = 1783.69}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.51, ["Fly"] = 46.8, ["Ride"] = 21, ["Fly|Ride"] = 71.35, ["Neon"] = 75.55, ["Neon|Ride"] = 70.18, ["Neon|Fly|Ride"] = 142.54, ["Mega"] = 695.63, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 568.76}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 36.41, ["Fly"] = 54.32, ["Ride"] = 39.79, ["Fly|Ride"] = 84.99, ["Neon"] = 210, ["Neon|Fly"] = 284.39, ["Neon|Ride"] = 149.62, ["Neon|Fly|Ride"] = 255.63, ["Mega"] = 2077.69, ["Mega|Ride"] = 1214.16, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 845.25, ["Ride"] = 822.7, ["Fly|Ride"] = 866.07, ["Neon|Ride"] = 2939.99, ["Neon|Fly|Ride"] = 2985.39, ["Mega|Fly|Ride"] = 13719.04}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 721.88}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4593.75, ["Ride"] = 4444.99, ["Fly|Ride"] = 3787.54, ["Neon|Ride"] = 30525.31, ["Neon|Fly|Ride"] = 22718.52, ["Mega|Fly|Ride"] = 90884.69}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 132.06, ["Fly"] = 210.71, ["Ride"] = 425.98, ["Fly|Ride"] = 380.63, ["Neon"] = 851.82, ["Neon|Ride"] = 1136.42, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 6390.29, ["Mega|Fly|Ride"] = 3337.87}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 65.55, ["Ride"] = 122.07, ["Fly|Ride"] = 157.5, ["Neon"] = 994.77, ["Neon|Ride"] = 393.37, ["Neon|Fly|Ride"] = 398.34, ["Mega|Ride"] = 2127.98, ["Mega|Fly|Ride"] = 3118.19}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 6.92, ["Fly"] = 46.65, ["Ride"] = 19.69, ["Fly|Ride"] = 44.63, ["Neon"] = 49.88, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 112.22, ["Neon|Fly|Ride"] = 147, ["Mega"] = 568.76, ["Mega|Ride"] = 568.76, ["Mega|Fly|Ride"] = 622.12}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 16.65, ["Fly"] = 33.03, ["Ride"] = 27.57, ["Fly|Ride"] = 39.38, ["Neon"] = 92.68, ["Neon|Ride"] = 185.34, ["Neon|Fly|Ride"] = 284.39, ["Mega"] = 1312.5, ["Mega|Ride"] = 681.64, ["Mega|Fly|Ride"] = 659.28}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 12.79, ["Fly"] = 142.71, ["Ride"] = 25.03, ["Fly|Ride"] = 104.81, ["Neon"] = 112.14, ["Neon|Ride"] = 108.57, ["Neon|Fly|Ride"] = 137.44, ["Mega|Ride"] = 469.7, ["Mega|Fly|Ride"] = 469.7}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 2.61, ["Fly"] = 39.38, ["Ride"] = 19.69, ["Fly|Ride"] = 136.54, ["Neon"] = 31.81, ["Neon|Ride"] = 40.47, ["Neon|Fly|Ride"] = 155.81, ["Mega"] = 210, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 22.44, ["Ride"] = 28.7, ["Fly|Ride"] = 97.08, ["Neon"] = 132.08, ["Neon|Ride"] = 304.05, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 590.63, ["Mega|Ride"] = 749.81, ["Mega|Fly|Ride"] = 739.15}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 187.78, ["Fly"] = 170.63, ["Ride"] = 211.32, ["Fly|Ride"] = 269.07, ["Neon"] = 728.1, ["Neon|Fly"] = 669.38, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 885.25, ["Mega"] = 5680.97, ["Mega|Ride"] = 4260.2, ["Mega|Fly|Ride"] = 2777.65}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 14.33, ["Ride"] = 11.82, ["Fly|Ride"] = 35.1, ["Neon"] = 13.11, ["Neon|Fly"] = 63.92, ["Neon|Ride"] = 31.59, ["Neon|Fly|Ride"] = 63, ["Mega"] = 157.5, ["Mega|Ride"] = 213.97, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 30.68, ["Fly"] = 94.5, ["Ride"] = 57.21, ["Fly|Ride"] = 108.94, ["Neon"] = 195.57, ["Neon|Fly"] = 78.83, ["Neon|Ride"] = 179.81, ["Neon|Fly|Ride"] = 213.03, ["Mega"] = 566.1, ["Mega|Fly"] = 2130.11, ["Mega|Ride"] = 523.69, ["Mega|Fly|Ride"] = 568.76}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 715.32, ["Ride"] = 656.25, ["Fly|Ride"] = 754.69, ["Neon|Ride"] = 1786.32, ["Neon|Fly|Ride"] = 1470, ["Mega|Fly|Ride"] = 3542.44}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 24.94, ["Fly"] = 71.35, ["Ride"] = 32.07, ["Fly|Ride"] = 69.55, ["Neon"] = 174.65, ["Neon|Fly"] = 467.91, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 194.25, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 643.1}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 240.19, ["Fly"] = 258.56, ["Ride"] = 223.12, ["Fly|Ride"] = 264.92, ["Neon"] = 1420.79, ["Neon|Fly|Ride"] = 1043.44}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 123.44, ["Fly"] = 116.8, ["Ride"] = 124.69, ["Fly|Ride"] = 137.82, ["Neon"] = 630.03, ["Neon|Fly"] = 647.57, ["Neon|Ride"] = 527.22, ["Neon|Fly|Ride"] = 421.78, ["Mega|Fly|Ride"] = 1942.5}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 524.46, ["Ride"] = 577.5, ["Fly|Ride"] = 649.62, ["Neon"] = 2074.72, ["Neon|Fly|Ride"] = 1987.4, ["Mega|Fly|Ride"] = 9353.36}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 15.27, ["Ride"] = 31.56, ["Fly|Ride"] = 66.04, ["Neon"] = 75.64, ["Neon|Fly"] = 280.75, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 271.6, ["Mega|Ride"] = 360, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3478.13, ["Fly"] = 3939.31, ["Ride"] = 4068.75, ["Fly|Ride"] = 3015.74, ["Neon"] = 14816.85, ["Neon|Fly|Ride"] = 5143.69, ["Mega|Fly|Ride"] = 25402.13}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 68.25, ["Fly"] = 113.48, ["Ride"] = 78.75, ["Fly|Ride"] = 127.81, ["Neon"] = 394.78, ["Neon|Fly"] = 421.12, ["Neon|Ride"] = 350.84, ["Neon|Fly|Ride"] = 432.66, ["Mega|Fly|Ride"] = 1351.88}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 20.9, ["Fly|Ride"] = 56.37, ["Neon"] = 12.15, ["Neon|Fly"] = 45.25, ["Neon|Ride"] = 28.69, ["Neon|Fly|Ride"] = 80.96, ["Mega"] = 98.42, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 152.57, ["Mega|Fly|Ride"] = 197.03}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 28.77, ["Fly|Ride"] = 148.03, ["Neon"] = 17.03, ["Neon|Ride"] = 63.16, ["Neon|Fly|Ride"] = 168.27, ["Mega"] = 122.05, ["Mega|Ride"] = 181.08, ["Mega|Fly|Ride"] = 426.04}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 38.35, ["Fly"] = 40.32, ["Ride"] = 38.15, ["Fly|Ride"] = 39.62, ["Neon|Ride"] = 237.53, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 994.77}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 416.4, ["Fly"] = 737.62, ["Ride"] = 656.25, ["Fly|Ride"] = 630, ["Neon"] = 5250, ["Neon|Ride"] = 3195.15, ["Neon|Fly|Ride"] = 3408.17, ["Mega"] = 15757.38, ["Mega|Fly|Ride"] = 8518.26}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3659.25, ["Ride"] = 4400.26, ["Fly|Ride"] = 4003.13}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 11.82, ["Fly"] = 17.55, ["Ride"] = 19.69, ["Fly|Ride"] = 44.75, ["Neon"] = 452.12, ["Neon|Ride"] = 139.2, ["Neon|Fly|Ride"] = 101.19, ["Mega"] = 2556.14, ["Mega|Ride"] = 2048.4, ["Mega|Fly|Ride"] = 607.99}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 11.9, ["Fly"] = 45.8, ["Ride"] = 26.23, ["Fly|Ride"] = 70.14, ["Neon"] = 101.16, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 140.32, ["Mega"] = 420.74, ["Mega|Ride"] = 421.78, ["Mega|Fly|Ride"] = 402.94}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 36.8, ["Fly"] = 62.99, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 296.06, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 259.48, ["Mega|Fly|Ride"] = 826.06}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 193.2, ["Ride"] = 182.7, ["Fly|Ride"] = 233.4, ["Neon"] = 824.36, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 800.63, ["Mega"] = 10650.47, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.93, ["Ride"] = 28.77, ["Neon"] = 8.53, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 57.52, ["Mega"] = 110.82, ["Mega|Ride"] = 148.65, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 149.56, ["Fly"] = 240.69, ["Ride"] = 163.36, ["Fly|Ride"] = 203.44, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 795.05, ["Mega"] = 3505.08, ["Mega|Ride"] = 3263.31, ["Mega|Fly|Ride"] = 2493.74}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 19.83, ["Ride"] = 13.11, ["Fly|Ride"] = 37.36, ["Neon"] = 11.82, ["Neon|Ride"] = 33.04, ["Neon|Fly|Ride"] = 100.13, ["Mega"] = 210, ["Mega|Ride"] = 255.13, ["Mega|Fly|Ride"] = 282.18}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 258.47, ["Fly"] = 322.22, ["Ride"] = 223.29, ["Fly|Ride"] = 216.57, ["Neon"] = 1560.43, ["Neon|Fly|Ride"] = 1302, ["Mega"] = 10650.47, ["Mega|Fly|Ride"] = 4041.98}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 7.85, ["Fly"] = 28.77, ["Ride"] = 22.88, ["Fly|Ride"] = 68.17, ["Neon"] = 65.63, ["Neon|Fly"] = 297.12, ["Neon|Ride"] = 140.6, ["Neon|Fly|Ride"] = 157.64, ["Mega|Ride"] = 596.45, ["Mega|Fly|Ride"] = 510.09}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.63, ["Ride"] = 15.88, ["Fly|Ride"] = 52.5, ["Neon"] = 9.17, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 44.62, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 83.08, ["Mega|Fly"] = 426.04, ["Mega|Ride"] = 95.88, ["Mega|Fly|Ride"] = 164.01}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.61, ["Neon"] = 3.44, ["Mega"] = 20.98, ["Mega|Ride"] = 105.46, ["Mega|Fly|Ride"] = 134.22}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 3.66, ["Fly"] = 19.69, ["Ride"] = 23.63, ["Fly|Ride"] = 141.03, ["Neon"] = 4.68, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 63.16, ["Mega"] = 32.82, ["Mega|Fly"] = 155890.01, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 163.95}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 53.94, ["Fly"] = 100.12, ["Ride"] = 72.19, ["Fly|Ride"] = 131.25, ["Neon"] = 249.36, ["Neon|Ride"] = 275.26, ["Neon|Fly|Ride"] = 314.77, ["Mega|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 1135.32}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.51, ["Fly|Ride"] = 28.67, ["Neon"] = 4.25, ["Neon|Ride"] = 20.29, ["Neon|Fly|Ride"] = 133.96, ["Mega"] = 129.84, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 10.66, ["Ride"] = 76.27, ["Fly|Ride"] = 213, ["Neon"] = 57.32, ["Neon|Ride"] = 122.07, ["Mega"] = 353.61, ["Mega|Ride"] = 417.52, ["Mega|Fly|Ride"] = 568.76}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.52, ["Neon|Ride"] = 30.9, ["Neon|Fly|Ride"] = 241.75, ["Mega"] = 15.74, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 170.09}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.05, ["Fly"] = 15.27, ["Ride"] = 10.49, ["Fly|Ride"] = 36.22, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 11.46, ["Neon|Fly|Ride"] = 65.61, ["Mega"] = 9.16, ["Mega|Fly"] = 41.54, ["Mega|Ride"] = 19.69, ["Mega|Fly|Ride"] = 48.57}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.05, ["Fly"] = 21.31, ["Ride"] = 11.82, ["Fly|Ride"] = 41.53, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 12.94, ["Neon|Fly|Ride"] = 38.48, ["Mega"] = 21.27, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 117.9}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.05, ["Neon"] = 2.37, ["Neon|Ride"] = 42.62, ["Mega"] = 11.69, ["Mega|Fly"] = 85.22, ["Mega|Ride"] = 75.64, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.96, ["Ride"] = 10.48, ["Fly|Ride"] = 107.63, ["Neon"] = 6.38, ["Neon|Ride"] = 48.55, ["Neon|Fly|Ride"] = 70.45, ["Mega"] = 18.35, ["Mega|Fly"] = 91.87, ["Mega|Ride"] = 57.52, ["Mega|Fly|Ride"] = 107.63}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.05, ["Ride"] = 27.69, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 14.44, ["Mega|Ride"] = 86.63, ["Mega|Fly|Ride"] = 213.03}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.05, ["Fly"] = 21, ["Ride"] = 14.44, ["Fly|Ride"] = 44.62, ["Neon"] = 3.93, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 20.82, ["Neon|Fly|Ride"] = 66.85, ["Mega"] = 43.56, ["Mega|Fly"] = 82.3, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 312.18, ["Mega"] = 11.8, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Fly|Ride"] = 283.28, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 140.44, ["Mega|Ride"] = 170.42, ["Mega|Fly|Ride"] = 213.03}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.79, ["Ride"] = 56.43, ["Neon"] = 31.91, ["Mega"] = 70.88}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 28.77, ["Neon"] = 2.1, ["Neon|Ride"] = 34.06, ["Mega"] = 28.77, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 280.88}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.05, ["Fly"] = 15.67, ["Ride"] = 13.13, ["Neon"] = 2.1, ["Neon|Fly"] = 31.43, ["Neon|Ride"] = 9.19, ["Neon|Fly|Ride"] = 31.59, ["Mega"] = 12.53, ["Mega|Fly"] = 53.23, ["Mega|Ride"] = 20.98, ["Mega|Fly|Ride"] = 62.91}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Neon"] = 77.46, ["Neon|Ride"] = 57.52, ["Mega"] = 157.5, ["Mega|Ride"] = 491.07}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 55.37, ["Neon"] = 4.36, ["Neon|Ride"] = 42, ["Mega"] = 32.82, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 83.79}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 5.25, ["Ride"] = 59.07, ["Neon"] = 7.87, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 66.81, ["Mega|Ride"] = 127.81, ["Mega|Fly|Ride"] = 335.06}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.05, ["Fly"] = 21, ["Ride"] = 22.16, ["Fly|Ride"] = 193.82, ["Neon"] = 8.81, ["Neon|Fly"] = 92.42, ["Neon|Ride"] = 57.52, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 42.62, ["Mega|Fly|Ride"] = 426.04}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.05, ["Fly"] = 13.05, ["Ride"] = 12.15, ["Fly|Ride"] = 17.07, ["Neon"] = 2.1, ["Neon|Fly"] = 12.24, ["Neon|Ride"] = 11.71, ["Neon|Fly|Ride"] = 25.71, ["Mega"] = 12.99, ["Mega|Fly"] = 23.45, ["Mega|Ride"] = 13.13, ["Mega|Fly|Ride"] = 42.63}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 27.57, ["Fly|Ride"] = 40.69, ["Neon"] = 9.13, ["Neon|Ride"] = 106.5, ["Mega"] = 140.32, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 199.18}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.1, ["Fly"] = 112.88, ["Ride"] = 18.38, ["Neon"] = 73.5, ["Neon|Ride"] = 91.23, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 277.39, ["Mega|Ride"] = 268.96, ["Mega|Fly|Ride"] = 521.73}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.05, ["Fly"] = 14.26, ["Ride"] = 10.58, ["Fly|Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 15.96, ["Neon|Fly|Ride"] = 42, ["Mega"] = 21, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 36.09, ["Mega|Fly|Ride"] = 72.32}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 6.57, ["Neon|Fly"] = 78.82, ["Neon|Ride"] = 19.63, ["Neon|Fly|Ride"] = 105, ["Mega"] = 28.76, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.63, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 7.72, ["Neon|Fly"] = 75.64, ["Neon|Ride"] = 81.31, ["Neon|Fly|Ride"] = 311.26, ["Mega"] = 22.58, ["Mega|Ride"] = 43.6, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Ride"] = 16, ["Fly|Ride"] = 34.09, ["Neon"] = 2.1, ["Neon|Fly"] = 42.62, ["Neon|Ride"] = 26.17, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 10.43, ["Mega|Fly"] = 42.62, ["Mega|Ride"] = 36.41, ["Mega|Fly|Ride"] = 142.73}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.05, ["Fly"] = 26.25, ["Ride"] = 12.77, ["Fly|Ride"] = 78.75, ["Neon"] = 7.86, ["Neon|Fly"] = 42.62, ["Neon|Ride"] = 15.91, ["Neon|Fly|Ride"] = 91.61, ["Mega"] = 72.43, ["Mega|Fly"] = 75.64, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 500.42}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Neon"] = 7.71, ["Neon|Ride"] = 31.17, ["Mega"] = 46.97, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 187.08}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 15.68, ["Ride"] = 12.92, ["Fly|Ride"] = 46.8, ["Neon"] = 4.76, ["Neon|Fly"] = 71.37, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 61.79, ["Mega|Fly"] = 113.97, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 87.28}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 5.15, ["Ride"] = 112.9, ["Neon"] = 39.37, ["Mega"] = 296.63, ["Mega|Ride"] = 369.01, ["Mega|Fly|Ride"] = 1171.56}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.05, ["Fly"] = 15.99, ["Ride"] = 11.82, ["Fly|Ride"] = 56.44, ["Neon"] = 6.2, ["Neon|Fly"] = 83.08, ["Neon|Ride"] = 18.51, ["Neon|Fly|Ride"] = 139.72, ["Mega"] = 141.75, ["Mega|Ride"] = 113.6, ["Mega|Fly|Ride"] = 301.77}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 3.93, ["Fly"] = 28.08, ["Ride"] = 14.44, ["Fly|Ride"] = 39.79, ["Neon"] = 57.52, ["Neon|Fly"] = 23.37, ["Neon|Ride"] = 27.71, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 161.44, ["Mega|Ride"] = 273, ["Mega|Fly|Ride"] = 194.24}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.05, ["Fly"] = 80.07, ["Ride"] = 65.63, ["Fly|Ride"] = 105, ["Neon"] = 39.16, ["Neon|Fly"] = 185.34, ["Mega"] = 284.39, ["Mega|Ride"] = 142.7}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 14.25, ["Neon"] = 156.76, ["Mega|Ride"] = 347.23, ["Mega|Fly|Ride"] = 423.9}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 26.23, ["Mega"] = 302.46, ["Mega|Ride"] = 369.59}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 14.43, ["Fly"] = 17.55, ["Ride"] = 61.79, ["Neon"] = 57.52, ["Neon|Ride"] = 53.27, ["Neon|Fly|Ride"] = 140.35, ["Mega"] = 236.25, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 305.82}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.61, ["Neon"] = 2.1, ["Neon|Ride"] = 34.13, ["Mega"] = 18.38, ["Mega|Fly"] = 142.73, ["Mega|Ride"] = 84.16, ["Mega|Fly|Ride"] = 710.07}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 52.5}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 2.72, ["Fly"] = 19.69, ["Ride"] = 23.62, ["Fly|Ride"] = 42, ["Neon"] = 19.69, ["Neon|Ride"] = 37.17, ["Neon|Fly|Ride"] = 89.25, ["Mega"] = 340.82, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 310.99}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 15.99, ["Ride"] = 15.99, ["Fly|Ride"] = 42, ["Neon"] = 2.1, ["Neon|Ride"] = 39.17, ["Neon|Fly|Ride"] = 78.37, ["Mega"] = 22.3, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 126}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.05, ["Ride"] = 39.38, ["Fly|Ride"] = 390.64, ["Neon"] = 5.24, ["Neon|Ride"] = 34.06, ["Mega"] = 27.55, ["Mega|Ride"] = 53.22, ["Mega|Fly|Ride"] = 116.45}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 14.42, ["Neon"] = 3.94, ["Neon|Ride"] = 21.05, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 106.53, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 6.02, ["Neon|Fly|Ride"] = 172.6, ["Mega"] = 261.85, ["Mega|Ride"] = 284.39}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 35.44, ["Mega"] = 14.22, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.91, ["Fly|Ride"] = 57.52, ["Neon"] = 2.91, ["Neon|Fly"] = 29.29, ["Neon|Ride"] = 24.51, ["Neon|Fly|Ride"] = 66.15, ["Mega"] = 37.97, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 91.77}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 12.75, ["Fly|Ride"] = 42.61, ["Neon"] = 6.3, ["Neon|Fly"] = 71.37, ["Neon|Ride"] = 21.25, ["Neon|Fly|Ride"] = 44.04, ["Mega"] = 68.17, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 106.51, ["Neon"] = 3.94, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 63.89, ["Mega"] = 19.59, ["Mega|Fly"] = 36.22, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 106.32}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 3.92, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 71.37, ["Neon|Fly|Ride"] = 127.82, ["Mega"] = 26.25, ["Mega|Fly"] = 71.37, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 19.63, ["Ride"] = 19.69, ["Fly|Ride"] = 31.49, ["Neon"] = 4.87, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.45, ["Neon|Fly|Ride"] = 51.1, ["Mega"] = 21, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 86.63}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Mega"] = 16.93, ["Mega|Fly"] = 52.5, ["Mega|Ride"] = 254.57}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.82, ["Neon|Fly"] = 63.92, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 420, ["Mega"] = 20.98, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.05, ["Fly"] = 22.52, ["Ride"] = 17.55, ["Fly|Ride"] = 85.21, ["Neon"] = 3.92, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 53.25, ["Mega"] = 26.24, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 93.19}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 4.6, ["Ride"] = 59.07, ["Fly|Ride"] = 156.73, ["Neon"] = 84.97, ["Mega"] = 393.75, ["Mega|Ride"] = 460.04, ["Mega|Fly|Ride"] = 611.36}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 54.31, ["Fly|Ride"] = 196.88, ["Neon"] = 42.6, ["Mega"] = 355.73, ["Mega|Ride"] = 343.23, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.41, ["Ride"] = 19.69, ["Fly|Ride"] = 425.98, ["Neon"] = 18.38, ["Neon|Ride"] = 85.22, ["Mega"] = 308.44, ["Mega|Ride"] = 162.74, ["Mega|Fly|Ride"] = 418.69}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.05, ["Fly"] = 9.18, ["Ride"] = 15.75, ["Fly|Ride"] = 24.93, ["Neon"] = 2.1, ["Neon|Fly"] = 9.35, ["Neon|Ride"] = 9.45, ["Neon|Fly|Ride"] = 26.23, ["Mega"] = 10.43, ["Mega|Fly"] = 24.55, ["Mega|Ride"] = 15.73, ["Mega|Fly|Ride"] = 32.82}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Ride"] = 55.13, ["Neon"] = 2.63, ["Neon|Fly"] = 142.73, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.16, ["Mega|Ride"] = 156.69}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.05, ["Fly"] = 15.99, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 22.24, ["Neon|Ride"] = 31.98, ["Neon|Fly|Ride"] = 78.94, ["Mega"] = 11.8, ["Mega|Ride"] = 45.81, ["Mega|Fly|Ride"] = 205.2}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 2.24, ["Neon|Fly"] = 60.9, ["Mega"] = 13.94, ["Mega|Ride"] = 45.34, ["Mega|Fly|Ride"] = 213.03}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 19.19, ["Fly|Ride"] = 54.98, ["Neon"] = 8.19, ["Neon|Fly"] = 77.62, ["Neon|Ride"] = 22.23, ["Neon|Fly|Ride"] = 57.73, ["Mega"] = 111.28, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 210.25}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 141.61, ["Fly"] = 284.36, ["Ride"] = 218.67, ["Fly|Ride"] = 268.37, ["Neon"] = 1306.82, ["Neon|Ride"] = 994.77, ["Neon|Fly|Ride"] = 1065.06, ["Mega"] = 8520.39, ["Mega|Fly|Ride"] = 2172.72}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 52.5, ["Neon"] = 11.17, ["Neon|Ride"] = 48.96, ["Mega"] = 72.51, ["Mega|Ride"] = 93.74, ["Mega|Fly|Ride"] = 393.65}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 3.94, ["Fly"] = 103.68, ["Ride"] = 24.04, ["Fly|Ride"] = 71.36, ["Neon"] = 28.66, ["Neon|Ride"] = 167.84, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 369.59, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.05, ["Fly"] = 15.74, ["Ride"] = 12.65, ["Fly|Ride"] = 34.1, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 40.48, ["Mega|Ride"] = 71.37, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 123.55, ["Neon"] = 6.56, ["Neon|Fly"] = 42.62, ["Neon|Ride"] = 103.52, ["Mega"] = 90.57, ["Mega|Ride"] = 187.08}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.93, ["Fly"] = 22.31, ["Ride"] = 17.55, ["Fly|Ride"] = 34.53, ["Neon"] = 31.6, ["Neon|Ride"] = 23, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 144.38, ["Mega|Ride"] = 280.62, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.1, ["Ride"] = 26.17, ["Fly|Ride"] = 97.68, ["Neon"] = 46.23, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 632.65, ["Mega"] = 328.13, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.05, ["Fly"] = 15.74, ["Ride"] = 10.5, ["Fly|Ride"] = 39.38, ["Neon"] = 19.69, ["Neon|Fly"] = 39.61, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 69.57, ["Mega"] = 233.63, ["Mega|Fly"] = 211.96, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 218.66}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 52.47, ["Fly"] = 75.63, ["Ride"] = 83.92, ["Fly|Ride"] = 129.88, ["Neon"] = 266.26, ["Neon|Fly"] = 394.41, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 334.69, ["Mega|Ride"] = 1562.45, ["Mega|Fly|Ride"] = 1354.5}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 200.82, ["Fly"] = 261.19, ["Ride"] = 207.63, ["Fly|Ride"] = 272.64, ["Neon|Ride"] = 1136.42, ["Neon|Fly|Ride"] = 902.1, ["Mega"] = 10650.47, ["Mega|Fly|Ride"] = 3548.75}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 52.45, ["Fly"] = 90.57, ["Ride"] = 72.18, ["Fly|Ride"] = 85.21, ["Neon"] = 282.97, ["Neon|Ride"] = 271.68, ["Neon|Fly|Ride"] = 276.94, ["Mega"] = 1163.05, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 8.4, ["Fly"] = 19.66, ["Ride"] = 19.17, ["Neon"] = 11.8, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 113.97, ["Mega"] = 142.58, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 7.5, ["Ride"] = 23.08, ["Fly|Ride"] = 78.75, ["Neon"] = 64.97, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 199.18, ["Mega"] = 275.63, ["Mega|Ride"] = 283.12, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.05, ["Fly"] = 31.5, ["Ride"] = 17.55, ["Fly|Ride"] = 50.07, ["Neon"] = 2.63, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 105, ["Mega"] = 24.94, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 31.59, ["Mega|Fly|Ride"] = 162.94}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.82, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 72.19, ["Neon"] = 23.45, ["Neon|Ride"] = 146.82, ["Neon|Fly|Ride"] = 112.91, ["Mega"] = 358.95, ["Mega|Ride"] = 259.58, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.05, ["Fly"] = 15.99, ["Ride"] = 16.89, ["Fly|Ride"] = 39.38, ["Neon"] = 10.5, ["Neon|Ride"] = 28.06, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 124.69, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.05, ["Ride"] = 15.75, ["Fly|Ride"] = 328.13, ["Neon"] = 13.12, ["Neon|Ride"] = 54.28, ["Neon|Fly|Ride"] = 426.04, ["Mega|Ride"] = 197.7, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.77, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 71.37, ["Mega"] = 12.78, ["Mega|Ride"] = 28.77, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.05, ["Fly"] = 56.44, ["Ride"] = 19.19, ["Fly|Ride"] = 57.46, ["Neon"] = 6.39, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 69.09, ["Mega"] = 113.97, ["Mega|Ride"] = 91.39, ["Mega|Fly|Ride"] = 142.73}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.96, ["Ride"] = 18.23, ["Fly|Ride"] = 42.61, ["Neon"] = 31.34, ["Neon|Ride"] = 57.52, ["Neon|Fly|Ride"] = 57.52, ["Mega"] = 79.9, ["Mega|Fly|Ride"] = 186.37}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 104.99, ["Fly"] = 144.41, ["Ride"] = 157.6, ["Fly|Ride"] = 182.12, ["Neon"] = 516.92, ["Neon|Ride"] = 465.93, ["Neon|Fly|Ride"] = 542.06, ["Mega|Fly|Ride"] = 1824.38}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 9.37, ["Ride"] = 36.12, ["Fly|Ride"] = 206.07, ["Neon"] = 56.42, ["Neon|Ride"] = 106.4, ["Neon|Fly|Ride"] = 284.39, ["Mega"] = 262.49, ["Mega|Ride"] = 360, ["Mega|Fly|Ride"] = 511.24}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.05, ["Ride"] = 11.7, ["Fly|Ride"] = 53.73, ["Neon"] = 24.94, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 63, ["Mega"] = 249.9, ["Mega|Ride"] = 246.04, ["Mega|Fly|Ride"] = 284.39}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 16.49, ["Ride"] = 49.13, ["Fly|Ride"] = 156.19, ["Neon"] = 39.38, ["Neon|Ride"] = 91.76, ["Neon|Fly|Ride"] = 246.75, ["Mega"] = 408.93, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 566.62}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 4.99}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 21.31, ["Fly|Ride"] = 71.36, ["Neon"] = 17.04, ["Neon|Ride"] = 426.04, ["Neon|Fly|Ride"] = 568.76, ["Mega"] = 275.63, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 586.04}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 19.69, ["Fly"] = 32.82, ["Ride"] = 24.1, ["Fly|Ride"] = 45.94, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 105.45, ["Neon|Fly|Ride"] = 149.13, ["Mega"] = 2130.11, ["Mega|Ride"] = 696.55, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.05, ["Ride"] = 57.52, ["Neon"] = 3.54, ["Neon|Ride"] = 28.71, ["Neon|Fly|Ride"] = 93.64, ["Mega"] = 19.48, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 151.28}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 7.87, ["Fly"] = 31.96, ["Ride"] = 28.5, ["Fly|Ride"] = 568.68, ["Neon"] = 70.2, ["Neon|Ride"] = 233.89, ["Neon|Fly|Ride"] = 219.86, ["Mega"] = 233.5, ["Mega|Fly"] = 390.51, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 360}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.05, ["Fly"] = 39.38, ["Ride"] = 13.13, ["Fly|Ride"] = 52.5, ["Neon"] = 11.7, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 104.77, ["Mega|Ride"] = 127.32, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 2.63, ["Neon|Ride"] = 24.93, ["Mega"] = 23.61, ["Mega|Ride"] = 60.29, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 21.15, ["Fly"] = 156.73, ["Ride"] = 656.25, ["Fly|Ride"] = 218.71, ["Neon"] = 171.72, ["Neon|Ride"] = 141.75, ["Mega"] = 710.4, ["Mega|Ride"] = 692.56, ["Mega|Fly|Ride"] = 817.57}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Ride"] = 49, ["Fly|Ride"] = 209.99, ["Neon"] = 42.6, ["Neon|Ride"] = 79.9, ["Mega"] = 212.99, ["Mega|Ride"] = 309.69, ["Mega|Fly|Ride"] = 994.77}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 3.93, ["Fly"] = 74.82, ["Ride"] = 42.53, ["Fly|Ride"] = 85.2, ["Neon"] = 42.88, ["Neon|Fly"] = 109.96, ["Neon|Ride"] = 57.46, ["Neon|Fly|Ride"] = 93.56, ["Mega"] = 312.18, ["Mega|Ride"] = 283.32, ["Mega|Fly|Ride"] = 415.31}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 57.47, ["Fly"] = 210.88, ["Ride"] = 84, ["Fly|Ride"] = 178.92, ["Neon"] = 421.12, ["Neon|Ride"] = 426.04, ["Mega|Ride"] = 1793.52, ["Mega|Fly|Ride"] = 1562.45}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 9.17, ["Fly"] = 50.07, ["Ride"] = 45.94, ["Fly|Ride"] = 88.92, ["Neon"] = 78.75, ["Neon|Ride"] = 95.82, ["Neon|Fly|Ride"] = 191.72, ["Mega"] = 291.37, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 65.42, ["Fly"] = 116.96, ["Ride"] = 95.18, ["Fly|Ride"] = 141.74, ["Neon"] = 210, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 330.75, ["Mega"] = 852.15, ["Mega|Ride"] = 761.25, ["Mega|Fly|Ride"] = 841.79}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 11.46, ["Fly"] = 79.89, ["Ride"] = 45.63, ["Fly|Ride"] = 152.06, ["Neon"] = 68.25, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 95.86, ["Neon|Fly|Ride"] = 125.22, ["Mega"] = 314.99, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 7.86, ["Fly"] = 28.88, ["Ride"] = 45.94, ["Fly|Ride"] = 105, ["Neon"] = 62.99, ["Neon|Ride"] = 42.6, ["Neon|Fly|Ride"] = 561.32, ["Mega"] = 630.19, ["Mega|Ride"] = 1065.06, ["Mega|Fly|Ride"] = 397.53}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 8.52, ["Fly"] = 42, ["Ride"] = 53.82, ["Fly|Ride"] = 142.71, ["Neon"] = 52.49, ["Neon|Ride"] = 108.94, ["Neon|Fly|Ride"] = 524.99, ["Mega"] = 260.93, ["Mega|Ride"] = 261.42, ["Mega|Fly|Ride"] = 312.18}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.35, ["Ride"] = 31.75, ["Fly|Ride"] = 59.07, ["Neon"] = 52.45, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 210, ["Mega|Fly"] = 568.76, ["Mega|Ride"] = 283.63, ["Mega|Fly|Ride"] = 483}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5395.95, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 11.82, ["Mega|Fly"] = 86.54, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.4, ["Ride"] = 34.1, ["Fly|Ride"] = 89.48, ["Neon"] = 9.18, ["Neon|Fly"] = 36.22, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 108.31, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 276.92}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 63.91, ["Neon"] = 23.63, ["Neon|Ride"] = 50.07, ["Neon|Fly|Ride"] = 211.96, ["Mega"] = 187.08, ["Mega|Ride"] = 398.34}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.94, ["Ride"] = 31.6, ["Neon"] = 13.13, ["Neon|Ride"] = 50.07, ["Neon|Fly|Ride"] = 283.32, ["Mega"] = 92.68, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 209.98}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 459.37, ["Ride"] = 485.63, ["Fly|Ride"] = 574.31, ["Neon|Ride"] = 1548.75, ["Neon|Fly|Ride"] = 1441.13, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 6.39, ["Fly"] = 56.26, ["Ride"] = 21, ["Fly|Ride"] = 63.17, ["Neon"] = 19.62, ["Neon|Ride"] = 63.82, ["Mega"] = 140.6, ["Mega|Ride"] = 284.39, ["Mega|Fly|Ride"] = 325.5}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 6.3, ["Fly"] = 70.79, ["Ride"] = 28.33, ["Fly|Ride"] = 85.21, ["Neon"] = 63.92, ["Neon|Fly"] = 315, ["Neon|Ride"] = 83.04, ["Neon|Fly|Ride"] = 108.84, ["Mega"] = 262.5, ["Mega|Ride"] = 296.63, ["Mega|Fly|Ride"] = 328.16}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Ride"] = 23.23, ["Fly|Ride"] = 319.49, ["Neon"] = 12.85, ["Neon|Ride"] = 121.44, ["Mega"] = 113.97, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.95, ["Ride"] = 21.36, ["Fly|Ride"] = 127.81, ["Neon"] = 3.92, ["Neon|Fly"] = 42.62, ["Neon|Ride"] = 25.55, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 45.91, ["Mega|Fly"] = 202.37, ["Mega|Ride"] = 91.6, ["Mega|Fly|Ride"] = 190.8}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.05, ["Ride"] = 22.18, ["Neon"] = 3.78, ["Neon|Ride"] = 21.31, ["Neon|Fly|Ride"] = 109.92, ["Mega"] = 14.44, ["Mega|Ride"] = 39.15, ["Mega|Fly|Ride"] = 185.35}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1603.88}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 22.32, ["Ride"] = 31.5, ["Neon"] = 85.25, ["Neon|Fly"] = 142.73, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 142.25, ["Mega"] = 561.1, ["Mega|Ride"] = 400.74, ["Mega|Fly|Ride"] = 390.51}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 5.92, ["Neon|Ride"] = 57.52, ["Neon|Fly|Ride"] = 125.14, ["Mega"] = 19.69, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 223.79}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.05, ["Fly"] = 42.61, ["Ride"] = 18.47, ["Fly|Ride"] = 524.99, ["Neon"] = 5.84, ["Neon|Ride"] = 70.71, ["Neon|Fly|Ride"] = 84, ["Mega"] = 52.5, ["Mega|Ride"] = 139.54, ["Mega|Fly|Ride"] = 136.34}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 387.75, ["Ride"] = 433.99, ["Fly|Ride"] = 447.57, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1420.79, ["Mega|Fly|Ride"] = 7654.5}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 5.25, ["Fly"] = 196.88, ["Ride"] = 59.07, ["Fly|Ride"] = 142.71, ["Neon"] = 23.08, ["Neon|Ride"] = 131.25, ["Mega"] = 241.5, ["Mega|Ride"] = 258.55}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.05, ["Ride"] = 28.77, ["Neon"] = 2.1, ["Neon|Fly"] = 233.97, ["Neon|Ride"] = 22.03, ["Neon|Fly|Ride"] = 63.16, ["Mega"] = 23.39, ["Mega|Fly"] = 63, ["Mega|Ride"] = 58.99, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.05, ["Ride"] = 851.95, ["Neon"] = 3.15, ["Neon|Ride"] = 50.3, ["Mega"] = 19.52, ["Mega|Ride"] = 123.37, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 11.79, ["Fly"] = 78.7, ["Ride"] = 37.16, ["Fly|Ride"] = 142.71, ["Neon"] = 19.11, ["Neon|Ride"] = 110.78, ["Neon|Fly|Ride"] = 234.94, ["Mega"] = 211.32, ["Mega|Ride"] = 241.5, ["Mega|Fly|Ride"] = 309.7}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 11.82, ["Neon"] = 64.42, ["Neon|Fly|Ride"] = 852.06, ["Mega"] = 390.51, ["Mega|Ride"] = 568.76, ["Mega|Fly|Ride"] = 620.94}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 4.25, ["Neon"] = 106.5, ["Neon|Ride"] = 284.39, ["Mega"] = 568.68, ["Mega|Ride"] = 359.55, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 6.36, ["Ride"] = 21.31, ["Fly|Ride"] = 233.6, ["Neon"] = 39.38, ["Neon|Ride"] = 109.87, ["Neon|Fly|Ride"] = 284.39, ["Mega"] = 566.62, ["Mega|Ride"] = 478.07, ["Mega|Fly|Ride"] = 509.11}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 566.55, ["Neon"] = 1312.5, ["Neon|Ride"] = 2130.11, ["Neon|Fly|Ride"] = 1360.12, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.1, ["Ride"] = 13.12, ["Fly|Ride"] = 32.82, ["Neon"] = 23.63, ["Neon|Ride"] = 39.77, ["Neon|Fly|Ride"] = 212.63, ["Mega"] = 700.66, ["Mega|Ride"] = 142.73, ["Mega|Fly|Ride"] = 251.36}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 6.56, ["Ride"] = 52.08, ["Fly|Ride"] = 100.12, ["Mega"] = 240.72, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 4.87, ["Ride"] = 30.42, ["Fly|Ride"] = 100.12, ["Neon"] = 19.66, ["Neon|Ride"] = 51.19, ["Mega"] = 152.91, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 258.53}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 30.24, ["Fly|Ride"] = 99.75, ["Neon"] = 7.82, ["Neon|Fly"] = 140.6, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 31.59, ["Mega|Fly"] = 125.69, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 136.34}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 23.59, ["Ride"] = 45.81, ["Neon"] = 180.95, ["Neon|Ride"] = 196.75, ["Neon|Fly|Ride"] = 273, ["Mega"] = 2493.75, ["Mega|Ride"] = 935.36, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 584.78, ["Ride"] = 21, ["Fly|Ride"] = 72.08, ["Neon"] = 6.57, ["Neon|Fly"] = 185.34, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 55.13, ["Mega|Ride"] = 84.36, ["Mega|Fly|Ride"] = 127.81}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 16.1, ["Neon"] = 3.28, ["Neon|Fly"] = 137.82, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 155.76, ["Mega"] = 31.6, ["Mega|Fly"] = 71.36, ["Mega|Ride"] = 52.48, ["Mega|Fly|Ride"] = 104.87}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 61.69, ["Ride"] = 28.72, ["Fly|Ride"] = 262.5, ["Neon"] = 17.06, ["Neon|Ride"] = 26.22, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 71.35, ["Mega|Ride"] = 85.31, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 57.67, ["Fly"] = 121.42, ["Ride"] = 83.97, ["Fly|Ride"] = 110.14, ["Neon"] = 240.72, ["Neon|Ride"] = 225.8, ["Neon|Fly|Ride"] = 718.6, ["Mega|Ride"] = 958.56, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 273, ["Ride"] = 233.91, ["Fly|Ride"] = 436.36, ["Neon"] = 1143.87, ["Neon|Ride"] = 935.53, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12780.57, ["Mega|Fly|Ride"] = 5456.53}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 3.7, ["Neon"] = 15.74, ["Neon|Ride"] = 85.22, ["Mega"] = 87.94, ["Mega|Fly"] = 312.18, ["Mega|Ride"] = 142.73, ["Mega|Fly|Ride"] = 354.37}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 3.71, ["Neon"] = 18.35, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 78.75, ["Mega|Ride"] = 201.12, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.13, ["Fly"] = 155.19, ["Ride"] = 78.38, ["Neon"] = 28.74, ["Mega"] = 475.79, ["Mega|Ride"] = 337.84}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.05, ["Ride"] = 21, ["Fly|Ride"] = 52.5, ["Neon"] = 5.23, ["Neon|Ride"] = 20.89, ["Neon|Fly|Ride"] = 84.83, ["Mega"] = 41.89, ["Mega|Ride"] = 55.63, ["Mega|Fly|Ride"] = 224.11}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 3.67, ["Mega"] = 30.19, ["Mega|Ride"] = 142.73, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Ride"] = 16.31, ["Fly|Ride"] = 45.85, ["Neon"] = 2.1, ["Neon|Ride"] = 44.24, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 28.77, ["Mega|Fly"] = 91.61, ["Mega|Ride"] = 45.91, ["Mega|Fly|Ride"] = 254.84}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.05, ["Fly"] = 65.63, ["Ride"] = 15.86, ["Fly|Ride"] = 56.02, ["Neon"] = 7.56, ["Neon|Fly"] = 31.6, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 84.15, ["Mega"] = 127.82, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 26.23, ["Fly"] = 100.12, ["Ride"] = 37.29, ["Fly|Ride"] = 84.27, ["Neon"] = 125.16, ["Neon|Ride"] = 127.82, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 360.93, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 67.78, ["Fly"] = 100.12, ["Ride"] = 89.15, ["Fly|Ride"] = 142.71, ["Neon"] = 426.04, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 341.25, ["Mega|Ride"] = 1562.45, ["Mega|Fly|Ride"] = 1299.38}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 3.6, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 264.36, ["Mega"] = 39.35, ["Mega|Ride"] = 91.27, ["Mega|Fly|Ride"] = 228.38}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.05, ["Fly"] = 22.11, ["Ride"] = 11.65, ["Fly|Ride"] = 39.25, ["Neon"] = 3.76, ["Neon|Ride"] = 15.78, ["Neon|Fly|Ride"] = 37.99, ["Mega"] = 30.15, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.63, ["Ride"] = 41.76, ["Fly|Ride"] = 131.25, ["Neon"] = 26.25, ["Neon|Ride"] = 36.22, ["Mega"] = 581.44, ["Mega|Ride"] = 624.35, ["Mega|Fly|Ride"] = 490.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 238.88, ["Fly"] = 312.38, ["Ride"] = 206.38, ["Fly|Ride"] = 340.78, ["Neon|Ride"] = 1491.08, ["Mega"] = 6248.64, ["Mega|Fly|Ride"] = 6816.31}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 16.15, ["Fly"] = 209.88, ["Ride"] = 52.43, ["Fly|Ride"] = 144.25, ["Neon"] = 227.91, ["Neon|Ride"] = 188.98, ["Neon|Fly|Ride"] = 313.69, ["Mega|Ride"] = 639.05, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.05, ["Ride"] = 19.24, ["Fly|Ride"] = 57.52, ["Neon"] = 6.45, ["Neon|Ride"] = 23.4, ["Neon|Fly|Ride"] = 113.97, ["Mega"] = 31.59, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 212.66, ["Ride"] = 15.99, ["Neon"] = 15.64, ["Neon|Ride"] = 85.2, ["Mega"] = 211.32, ["Mega|Ride"] = 437.28}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 23.66, ["Fly"] = 259.85, ["Ride"] = 27.57, ["Fly|Ride"] = 59.07, ["Neon"] = 322.72, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 314.99, ["Mega"] = 2556.14, ["Mega|Ride"] = 535.5, ["Mega|Fly|Ride"] = 896.77}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 77.44, ["Fly"] = 467.82, ["Ride"] = 57.75, ["Fly|Ride"] = 155.09, ["Neon"] = 519.74, ["Neon|Ride"] = 465.43, ["Neon|Fly|Ride"] = 431.82, ["Mega"] = 3124.87, ["Mega|Fly|Ride"] = 2184.03}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 240.32, ["Fly"] = 506.91, ["Ride"] = 266.13, ["Fly|Ride"] = 341.25, ["Neon"] = 923.41, ["Neon|Ride"] = 923.41, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 3050.62}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 7.86, ["Fly"] = 39.38, ["Ride"] = 45.81, ["Neon"] = 78.44, ["Neon|Fly"] = 71.37, ["Neon|Ride"] = 66.93, ["Neon|Fly|Ride"] = 772.14, ["Mega"] = 367.5, ["Mega|Ride"] = 467.92, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.05, ["Fly"] = 26.25, ["Ride"] = 18.38, ["Fly|Ride"] = 40.42, ["Neon"] = 4.6, ["Neon|Fly"] = 71.37, ["Neon|Ride"] = 12.81, ["Neon|Fly|Ride"] = 74.11, ["Mega"] = 159.03, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.63, ["Fly"] = 33.48, ["Ride"] = 16.95, ["Fly|Ride"] = 48.98, ["Neon"] = 16.35, ["Neon|Ride"] = 26.78, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 170.46, ["Mega|Ride"] = 183.58, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 319.54, ["Fly"] = 425.98, ["Ride"] = 301.88, ["Fly|Ride"] = 437.41, ["Neon"] = 1610.37, ["Neon|Ride"] = 1551.37, ["Mega|Fly|Ride"] = 6077.17}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 46.88, ["Neon"] = 3.94, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 23.61, ["Mega|Ride"] = 131.24}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.05, ["Fly"] = 52.5, ["Ride"] = 14.44, ["Fly|Ride"] = 55.13, ["Neon"] = 20.98, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 76.68, ["Mega"] = 249.38, ["Mega|Ride"] = 168.82, ["Mega|Fly|Ride"] = 238.49}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 11.82, ["Ride"] = 141.64, ["Neon"] = 103.69, ["Neon|Ride"] = 156.72, ["Neon|Fly|Ride"] = 143.8, ["Mega"] = 494.74, ["Mega|Ride"] = 483.89, ["Mega|Fly|Ride"] = 562.58}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 77.42, ["Fly"] = 126.74, ["Ride"] = 78.75, ["Fly|Ride"] = 137.82, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1248.26}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 18.38, ["Fly"] = 25.45, ["Ride"] = 21.92, ["Fly|Ride"] = 61.79, ["Neon"] = 50.07, ["Neon|Ride"] = 73.69, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 710.4, ["Mega|Ride"] = 733.69, ["Mega|Fly|Ride"] = 392.7}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 42.61, ["Neon"] = 2.1, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 197.3, ["Mega"] = 17.07, ["Mega|Fly|Ride"] = 426.04}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 20.25, ["Neon|Fly|Ride"] = 68.06, ["Mega"] = 16.28, ["Mega|Ride"] = 31.58, ["Mega|Fly|Ride"] = 78.53}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 4.66, ["Ride"] = 32.8, ["Fly|Ride"] = 131.25, ["Neon"] = 13.13, ["Neon|Fly"] = 116.13, ["Neon|Ride"] = 50.72, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 112.88, ["Mega|Ride"] = 142.73, ["Mega|Fly|Ride"] = 242.59}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1338.75, ["Ride"] = 1338.75, ["Fly|Ride"] = 1703.89, ["Neon"] = 3959.79, ["Neon|Ride"] = 4260.2, ["Neon|Fly|Ride"] = 4203.94, ["Mega"] = 18318.81, ["Mega|Fly|Ride"] = 11550}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 419.58, ["Ride"] = 447.57, ["Fly|Ride"] = 550.99, ["Neon|Ride"] = 1673.48, ["Neon|Fly|Ride"] = 1874.25, ["Mega"] = 14030.05, ["Mega|Fly|Ride"] = 6211.69}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 311.93, ["Ride"] = 326.68, ["Fly|Ride"] = 367.49, ["Neon"] = 568.76, ["Neon|Ride"] = 739.46, ["Neon|Fly|Ride"] = 738.94, ["Mega|Fly|Ride"] = 2428.13}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 236.25, ["Fly"] = 326.94, ["Ride"] = 269.01, ["Fly|Ride"] = 393.75, ["Neon"] = 846.81, ["Neon|Fly"] = 3119.66, ["Neon|Ride"] = 813.75, ["Neon|Fly|Ride"] = 813.75, ["Mega"] = 5680.97, ["Mega|Fly|Ride"] = 2745.04}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.5, ["Ride"] = 18.64, ["Fly|Ride"] = 30.17, ["Neon"] = 5.07, ["Neon|Fly"] = 156.76, ["Neon|Ride"] = 23.45, ["Neon|Fly|Ride"] = 54.64, ["Mega"] = 63.9, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 100.13}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 204.75, ["Fly"] = 284.36, ["Ride"] = 241.27, ["Fly|Ride"] = 257.25, ["Neon"] = 927.94, ["Neon|Ride"] = 740.55, ["Neon|Fly|Ride"] = 912.59, ["Mega"] = 2954.46, ["Mega|Ride"] = 4544.57, ["Mega|Fly|Ride"] = 2400.57}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 78.66, ["Ride"] = 16.96, ["Fly|Ride"] = 156.73, ["Neon"] = 6.4, ["Neon|Ride"] = 24.68, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 46.23, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 231.67}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.05, ["Fly"] = 15.74, ["Ride"] = 12.58, ["Fly|Ride"] = 49.79, ["Neon"] = 6.4, ["Neon|Ride"] = 52.98, ["Neon|Fly|Ride"] = 71.37, ["Mega"] = 125.69, ["Mega|Ride"] = 40.48, ["Mega|Fly|Ride"] = 144.24}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.05, ["Fly"] = 39.38, ["Neon"] = 3.62, ["Mega"] = 31.49, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 32.8, ["Ride"] = 66.94, ["Fly|Ride"] = 383.39, ["Neon"] = 273, ["Neon|Ride"] = 284.39, ["Mega"] = 1169.18, ["Mega|Ride"] = 779.85, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 14.44, ["Neon"] = 40.48, ["Neon|Fly|Ride"] = 284.39, ["Mega"] = 142.73, ["Mega|Ride"] = 273.6}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 3.33, ["Neon|Fly"] = 45.81, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 21.32, ["Mega|Fly"] = 106.53, ["Mega|Ride"] = 142.7, ["Mega|Fly|Ride"] = 46.79}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 17.07, ["Fly|Ride"] = 32.82, ["Neon"] = 6.4, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 23.25, ["Neon|Fly|Ride"] = 39.35, ["Mega"] = 52.45, ["Mega|Fly"] = 157.61, ["Mega|Ride"] = 56.14, ["Mega|Fly|Ride"] = 142.73}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 2.61, ["Fly"] = 55.08, ["Ride"] = 30.48, ["Fly|Ride"] = 52.5, ["Neon"] = 26.29, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 251.79, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 426.04}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 10.5, ["Ride"] = 42.58, ["Neon"] = 117, ["Neon|Ride"] = 142.73, ["Mega"] = 288.75, ["Mega|Ride"] = 340.82, ["Mega|Fly|Ride"] = 568.76}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.05, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 52.5, ["Neon"] = 21.04, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 701.66, ["Mega"] = 309.75, ["Mega|Ride"] = 452.48}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 20.24, ["Fly|Ride"] = 84, ["Neon"] = 3.94, ["Neon|Ride"] = 25.57, ["Neon|Fly|Ride"] = 170.42, ["Mega"] = 36.75, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 319.53}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 142.58, ["Fly"] = 202.86, ["Ride"] = 170.63, ["Fly|Ride"] = 199.15, ["Neon"] = 1231.32, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 603.75, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 8520.39, ["Mega|Fly|Ride"] = 3263.31}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.05, ["Fly"] = 13.13, ["Ride"] = 13.09, ["Fly|Ride"] = 48.93, ["Neon"] = 2.1, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 31.49, ["Mega|Ride"] = 36.11, ["Mega|Fly|Ride"] = 114.98}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 8.53, ["Fly"] = 78.38, ["Ride"] = 69.57, ["Fly|Ride"] = 142.71, ["Neon"] = 49.23, ["Neon|Ride"] = 104.41, ["Neon|Fly|Ride"] = 284.39, ["Mega"] = 272.88, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 26.25, ["Ride"] = 65.72, ["Fly|Ride"] = 170.63, ["Neon"] = 262.5, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 423.9, ["Mega"] = 696.89, ["Mega|Ride"] = 812.44, ["Mega|Fly|Ride"] = 764.72}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 155.43, ["Fly"] = 213, ["Ride"] = 207.38, ["Fly|Ride"] = 288.47, ["Neon"] = 975.48, ["Neon|Ride"] = 834.74, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 3018.75}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 14.96, ["Neon"] = 50.07, ["Neon|Ride"] = 100.13, ["Mega"] = 288.75, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 710.4}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 15.73, ["Fly"] = 63.17, ["Ride"] = 141, ["Fly|Ride"] = 637.91, ["Neon"] = 105, ["Neon|Ride"] = 185.31, ["Neon|Fly|Ride"] = 233.89, ["Mega"] = 598.49, ["Mega|Ride"] = 901.44, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 918.75, ["Fly"] = 1439.82, ["Ride"] = 1018.26, ["Fly|Ride"] = 1165.56, ["Neon|Ride"] = 4260.2, ["Neon|Fly|Ride"] = 3279.94, ["Mega|Fly|Ride"] = 12993.75}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 3.93, ["Fly"] = 16.51, ["Ride"] = 15.74, ["Fly|Ride"] = 45.94, ["Neon"] = 24.39, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 78.11, ["Neon|Fly|Ride"] = 193.85, ["Mega"] = 126.29, ["Mega|Fly"] = 568.76, ["Mega|Ride"] = 160.13, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.92, ["Fly"] = 14056.94, ["Ride"] = 28.77, ["Neon"] = 36.22, ["Neon|Ride"] = 63.81, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 212.63, ["Mega|Ride"] = 216.51, ["Mega|Fly|Ride"] = 289.71}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Fly"] = 91.24, ["Ride"] = 18.8, ["Fly|Ride"] = 42.61, ["Neon"] = 9.49, ["Neon|Ride"] = 30.54, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 32.82, ["Mega|Ride"] = 145, ["Mega|Fly|Ride"] = 311.01}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 7.86, ["Ride"] = 28.6, ["Fly|Ride"] = 127.25, ["Neon"] = 58.93, ["Neon|Ride"] = 76.59, ["Neon|Fly|Ride"] = 164.06, ["Mega"] = 312.18, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 24.51, ["Ride"] = 11.81, ["Fly|Ride"] = 38.99, ["Neon"] = 27.57, ["Neon|Fly"] = 196.87, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 140.18, ["Mega|Ride"] = 284.39, ["Mega|Fly|Ride"] = 217.64}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.05, ["Ride"] = 17.41, ["Neon"] = 78.32, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 23.4, ["Neon|Fly|Ride"] = 62.79, ["Mega"] = 61.66, ["Mega|Ride"] = 88.39}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 127.81, ["Ride"] = 213, ["Fly|Ride"] = 264.11, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1337.72, ["Mega|Fly|Ride"] = 2617.9}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Neon"] = 6.23, ["Neon|Fly"] = 78.39, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 138.48, ["Mega"] = 77.41, ["Mega|Fly"] = 142.73, ["Mega|Ride"] = 91.82, ["Mega|Fly|Ride"] = 213}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 2.1, ["Fly"] = 408.19, ["Neon"] = 59.07, ["Neon|Ride"] = 313.38, ["Neon|Fly|Ride"] = 109.94, ["Mega"] = 177.19, ["Mega|Ride"] = 165.99, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.93, ["Fly"] = 48.8, ["Ride"] = 26.25, ["Neon"] = 14.75, ["Neon|Ride"] = 37.41, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 117.34, ["Mega|Ride"] = 174.56, ["Mega|Fly|Ride"] = 325.17}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 96.36, ["Fly"] = 174.66, ["Ride"] = 157.5, ["Fly|Ride"] = 308.44, ["Neon"] = 311.27, ["Neon|Ride"] = 418.95, ["Neon|Fly|Ride"] = 546, ["Mega"] = 1704.09, ["Mega|Ride"] = 1704.09, ["Mega|Fly|Ride"] = 1516.65}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 17.73, ["Ride"] = 39.38, ["Fly|Ride"] = 530.25, ["Neon"] = 93.96, ["Neon|Ride"] = 169.41, ["Neon|Fly|Ride"] = 355.73, ["Mega"] = 666.85, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 552.57}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 15.32, ["Ride"] = 32.43, ["Fly|Ride"] = 61.79, ["Neon"] = 71.34, ["Neon|Ride"] = 85.22, ["Neon|Fly|Ride"] = 160.13, ["Mega"] = 435.75, ["Mega|Ride"] = 467.06, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.6, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.72, ["Mega"] = 31.42, ["Mega|Ride"] = 74.42}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 57.33, ["Fly"] = 106.16, ["Ride"] = 108.94, ["Fly|Ride"] = 196.88, ["Neon"] = 262.5, ["Neon|Fly"] = 405.9, ["Neon|Ride"] = 284.34, ["Neon|Fly|Ride"] = 333.38, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.05, ["Ride"] = 19.15, ["Neon"] = 3.94, ["Neon|Fly|Ride"] = 588, ["Mega"] = 57.52}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 8.59, ["Fly"] = 133.34, ["Ride"] = 20.94, ["Fly|Ride"] = 57.52, ["Neon"] = 63.9, ["Neon|Ride"] = 71.37, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 380.63, ["Mega|Ride"] = 246.75, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 38.32, ["Ride"] = 72.19, ["Fly|Ride"] = 131.24, ["Neon"] = 201.15, ["Neon|Ride"] = 295.68, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 918.75, ["Mega|Ride"] = 1038.43, ["Mega|Fly|Ride"] = 1037.37}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.05, ["Fly"] = 11.81, ["Ride"] = 14.42, ["Fly|Ride"] = 25.55, ["Neon"] = 2.1, ["Neon|Fly"] = 27.55, ["Neon|Ride"] = 14.05, ["Neon|Fly|Ride"] = 23.63, ["Mega"] = 18.61, ["Mega|Fly"] = 33.04, ["Mega|Ride"] = 21.32, ["Mega|Fly|Ride"] = 57.75}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 24.93, ["Fly|Ride"] = 98.65, ["Neon"] = 15.74, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 96.5, ["Mega"] = 184.63, ["Mega|Ride"] = 264.15, ["Mega|Fly|Ride"] = 249.23}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 11.15, ["Ride"] = 39.38, ["Neon"] = 124.94, ["Neon|Ride"] = 156.72, ["Neon|Fly|Ride"] = 623.15, ["Mega"] = 393.75, ["Mega|Ride"] = 560.68, ["Mega|Fly|Ride"] = 568.32}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.05, ["Ride"] = 23.09, ["Fly|Ride"] = 213, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 78.37, ["Mega"] = 17.41, ["Mega|Ride"] = 38.19, ["Mega|Fly|Ride"] = 331.73}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.09, ["Fly"] = 210, ["Ride"] = 20.76, ["Fly|Ride"] = 78.75, ["Neon"] = 21.18, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 284.34, ["Mega"] = 381.4, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 448.98}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 8.7, ["Fly"] = 42.68, ["Ride"] = 18.38, ["Fly|Ride"] = 107.63, ["Neon"] = 52.5, ["Neon|Ride"] = 96.94, ["Neon|Fly|Ride"] = 113.97, ["Mega|Fly|Ride"] = 420.37}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.36, ["Ride"] = 27.69, ["Fly|Ride"] = 78.48, ["Neon"] = 15.38, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 28.76, ["Mega"] = 157.47, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 245.44}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 14.36, ["Fly"] = 2129.85, ["Ride"] = 78.38, ["Fly|Ride"] = 309.75, ["Neon"] = 76.63, ["Neon|Ride"] = 189.52, ["Neon|Fly|Ride"] = 6235.19, ["Mega"] = 340.78, ["Mega|Ride"] = 374.73, ["Mega|Fly|Ride"] = 348.16}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 17.71, ["Fly|Ride"] = 126.29, ["Neon"] = 5.24, ["Neon|Ride"] = 39.38, ["Mega"] = 72.19, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 221.49}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.05, ["Ride"] = 39.38, ["Neon"] = 3.94, ["Mega"] = 23.45, ["Mega|Ride"] = 172.94, ["Mega|Fly|Ride"] = 424.96}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 26.24}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 43.26, ["Fly"] = 100.12, ["Ride"] = 67.1, ["Fly|Ride"] = 110.25, ["Neon"] = 210, ["Neon|Ride"] = 157.64, ["Neon|Fly|Ride"] = 1065.06, ["Mega|Ride"] = 1133.23, ["Mega|Fly|Ride"] = 750.75}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.59, ["Neon"] = 2.1, ["Neon|Ride"] = 28.86, ["Mega"] = 15.72, ["Mega|Ride"] = 63.9, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 451.53, ["Ride"] = 510.56, ["Fly|Ride"] = 589.32, ["Neon"] = 1562.45, ["Neon|Ride"] = 2130.11, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 17040.76, ["Mega|Fly|Ride"] = 5673.52}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 3.73, ["Fly"] = 14.44, ["Ride"] = 26.25, ["Fly|Ride"] = 78.83, ["Neon"] = 24.94, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 109.92, ["Mega"] = 196.88, ["Mega|Ride"] = 284.39, ["Mega|Fly|Ride"] = 520.42}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 17.05, ["Fly|Ride"] = 31.48, ["Neon"] = 15.75, ["Neon|Ride"] = 37.27, ["Neon|Fly|Ride"] = 78.32, ["Mega"] = 137.82, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 13.64, ["Ride"] = 59.07, ["Fly|Ride"] = 59.07, ["Neon"] = 60.93, ["Neon|Ride"] = 84.96, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 478.22, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 518.43}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 3.24, ["Fly"] = 23.63, ["Ride"] = 31.48, ["Fly|Ride"] = 393.75, ["Neon"] = 19.67, ["Neon|Ride"] = 65.63, ["Mega"] = 210, ["Mega|Ride"] = 144.86, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 6.08, ["Ride"] = 57.38, ["Fly|Ride"] = 125.15, ["Neon"] = 72.19, ["Neon|Fly"] = 108.94, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 547.45, ["Mega"] = 404.3, ["Mega|Ride"] = 311.06, ["Mega|Fly|Ride"] = 453.73}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 2.1, ["Fly"] = 105, ["Ride"] = 22.19, ["Fly|Ride"] = 59.07, ["Neon"] = 11.7, ["Neon|Ride"] = 61.79, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 169.32, ["Mega|Fly"] = 492.07, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 312.18}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.05, ["Fly"] = 28.77, ["Ride"] = 15.79, ["Fly|Ride"] = 76.69, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 11.63, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 11.73, ["Mega|Fly"] = 37.09, ["Mega|Ride"] = 33.04, ["Mega|Fly|Ride"] = 82.69}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 7.64, ["Fly"] = 52.5, ["Ride"] = 38.74, ["Fly|Ride"] = 157.94, ["Neon"] = 28.77, ["Neon|Fly"] = 390.58, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 118.12, ["Mega|Ride"] = 225.8, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 262.5, ["Ride"] = 288.74, ["Fly|Ride"] = 345.06, ["Neon"] = 1480.5, ["Neon|Ride"] = 989.63, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 4073.22}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 66.86, ["Ride"] = 142.71, ["Fly|Ride"] = 7809.05, ["Neon"] = 360.93, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 469.7, ["Mega"] = 2840.5, ["Mega|Ride"] = 3360, ["Mega|Fly|Ride"] = 1526.27}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.05, ["Fly"] = 28.81, ["Ride"] = 11.82, ["Fly|Ride"] = 39.32, ["Neon"] = 13.12, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 42, ["Mega"] = 57.52, ["Mega|Fly"] = 211.96, ["Mega|Ride"] = 92.68, ["Mega|Fly|Ride"] = 157.64}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.05, ["Fly"] = 10.5, ["Ride"] = 10.58, ["Fly|Ride"] = 33.86, ["Neon"] = 6.17, ["Neon|Fly"] = 28.76, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 30.19, ["Mega"] = 60.38, ["Mega|Fly"] = 142.73, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 142.73}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.05, ["Ride"] = 17.05, ["Fly|Ride"] = 98.44, ["Neon"] = 14.01, ["Neon|Fly|Ride"] = 213.03, ["Mega"] = 131.25, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 173.06}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 224.23, ["Fly"] = 350.87, ["Ride"] = 268.67, ["Fly|Ride"] = 343.65, ["Neon"] = 1403.68, ["Neon|Ride"] = 1107.66, ["Neon|Fly|Ride"] = 1103.82, ["Mega|Fly|Ride"] = 3938.08}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.05, ["Fly"] = 16.28, ["Ride"] = 10.5, ["Fly|Ride"] = 32.82, ["Neon"] = 15.26, ["Neon|Fly"] = 156.76, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 60.38, ["Mega"] = 199.18, ["Mega|Ride"] = 267.33, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.92, ["Fly|Ride"] = 213, ["Neon"] = 15.63, ["Neon|Ride"] = 46.79, ["Neon|Fly|Ride"] = 213.03, ["Mega"] = 116.93, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 233.75}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.05, ["Fly"] = 196.88, ["Ride"] = 78.38, ["Neon"] = 5.1, ["Neon|Ride"] = 65.63, ["Mega"] = 39.38, ["Mega|Ride"] = 66.05, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 11.71, ["Fly"] = 39.72, ["Ride"] = 21.3, ["Fly|Ride"] = 55.13, ["Neon"] = 74.87, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 125.64, ["Mega"] = 741.46, ["Mega|Ride"] = 326.99, ["Mega|Fly|Ride"] = 406.87}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 47.22, ["Ride"] = 73.5, ["Fly|Ride"] = 160.13, ["Neon"] = 93.19, ["Neon|Ride"] = 175.19, ["Neon|Fly|Ride"] = 236.02, ["Mega"] = 382.88, ["Mega|Fly"] = 2236.61, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 12.46, ["Fly"] = 156.73, ["Ride"] = 43.32, ["Fly|Ride"] = 62.85, ["Neon"] = 380.63, ["Neon|Ride"] = 165.52, ["Neon|Fly|Ride"] = 199.37, ["Mega"] = 1050.15, ["Mega|Ride"] = 945, ["Mega|Fly|Ride"] = 602.83}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.05, ["Fly"] = 12.71, ["Ride"] = 10.5, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 32.79, ["Mega"] = 16, ["Mega|Ride"] = 39.67, ["Mega|Fly|Ride"] = 81.85}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 139.64, ["Fly"] = 236.23, ["Ride"] = 199.5, ["Fly|Ride"] = 242.82, ["Neon"] = 779.04, ["Neon|Ride"] = 589.32, ["Neon|Fly|Ride"] = 783.57, ["Mega|Fly|Ride"] = 3266.51}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 7.28, ["Fly"] = 31.5, ["Ride"] = 36.01, ["Fly|Ride"] = 102.25, ["Neon"] = 67.65, ["Neon|Ride"] = 113.97, ["Mega"] = 709.33, ["Mega|Ride"] = 452.29, ["Mega|Fly|Ride"] = 489.95}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 15.85, ["Ride"] = 12.78, ["Fly|Ride"] = 59.07, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 71.37, ["Mega"] = 61.69, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 153.9}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.77, ["Ride"] = 15.65, ["Fly|Ride"] = 42.62, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 20.11, ["Neon|Fly|Ride"] = 69.65, ["Mega"] = 14.43, ["Mega|Fly"] = 139.54, ["Mega|Ride"] = 37.28, ["Mega|Fly|Ride"] = 105.46}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 141.91, ["Neon"] = 14.13, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 105.46, ["Mega"] = 143.1, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 481.71}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 6.4, ["Fly"] = 28.77, ["Ride"] = 24.5, ["Fly|Ride"] = 64.24, ["Neon"] = 28.77, ["Neon|Ride"] = 54.95, ["Neon|Fly|Ride"] = 94.49, ["Mega"] = 383.42, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.76, ["Ride"] = 39.38, ["Neon"] = 15.75, ["Neon|Ride"] = 142.73, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 275.63, ["Mega|Ride"] = 203.45, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 31.96, ["Neon|Fly|Ride"] = 71.37, ["Mega"] = 20.71, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 117.84}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 5.25, ["Ride"] = 24.75, ["Fly|Ride"] = 95.86, ["Neon"] = 17.1, ["Neon|Fly"] = 102.38, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 113.59, ["Mega"] = 113.97, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 249.23}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 31.59, ["Neon"] = 3.28, ["Neon|Ride"] = 63.9, ["Mega"] = 19.67, ["Mega|Ride"] = 56.41, ["Mega|Fly|Ride"] = 101.17}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 39.95, ["Ride"] = 21.31, ["Neon"] = 6.06, ["Neon|Ride"] = 20.6, ["Neon|Fly|Ride"] = 67.11, ["Mega"] = 41.51, ["Mega|Ride"] = 56.1, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1088.07, ["Ride"] = 1050, ["Fly|Ride"] = 1245.97, ["Neon|Fly|Ride"] = 5048.34, ["Mega|Fly|Ride"] = 15336.68}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.05, ["Fly"] = 14.15, ["Ride"] = 13.13, ["Fly|Ride"] = 28.88, ["Neon"] = 16.69, ["Neon|Fly"] = 35.44, ["Neon|Ride"] = 28.39, ["Neon|Fly|Ride"] = 70.88, ["Mega|Ride"] = 191.72, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 106.32, ["Neon"] = 4.41, ["Neon|Ride"] = 52.5, ["Mega"] = 27.71, ["Mega|Fly"] = 315, ["Mega|Ride"] = 213.03, ["Mega|Fly|Ride"] = 303.19}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 4.99, ["Ride"] = 13.13, ["Fly|Ride"] = 45.81, ["Neon"] = 23.59, ["Neon|Ride"] = 28.08, ["Neon|Fly|Ride"] = 101.06, ["Mega"] = 382.36, ["Mega|Ride"] = 228.38, ["Mega|Fly|Ride"] = 339.94}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.05, ["Fly"] = 18.47, ["Ride"] = 12.08, ["Fly|Ride"] = 23.26, ["Neon"] = 4.44, ["Neon|Fly"] = 24.94, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 56.43, ["Mega"] = 56.2, ["Mega|Fly"] = 149.13, ["Mega|Ride"] = 62.91, ["Mega|Fly|Ride"] = 143.07}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 30.19, ["Fly"] = 142.71, ["Ride"] = 83.07, ["Fly|Ride"] = 374.27, ["Neon"] = 233.26, ["Neon|Ride"] = 341.25, ["Mega"] = 769.13, ["Mega|Ride"] = 733.69, ["Mega|Fly|Ride"] = 890.97}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 28.77, ["Ride"] = 11.82, ["Fly|Ride"] = 710.32, ["Neon"] = 6.39, ["Neon|Ride"] = 26.25, ["Mega"] = 55.13, ["Mega|Ride"] = 155.47, ["Mega|Fly|Ride"] = 227.94}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 4.87, ["Fly"] = 73.41, ["Ride"] = 22.24, ["Fly|Ride"] = 131.25, ["Neon"] = 15.75, ["Neon|Fly"] = 46.8, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 120.91, ["Mega"] = 131.25, ["Mega|Ride"] = 83.08, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 131.24, ["Fly|Ride"] = 65.63, ["Neon"] = 16.79, ["Neon|Fly"] = 63.18, ["Neon|Ride"] = 284.39, ["Mega"] = 113.97, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 15.74, ["Fly|Ride"] = 50.07, ["Neon"] = 2.1, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 36.16, ["Mega|Fly"] = 426.04, ["Mega|Ride"] = 45.91, ["Mega|Fly|Ride"] = 160.28}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 14.04, ["Fly"] = 15.75, ["Ride"] = 15.74, ["Fly|Ride"] = 34.5, ["Neon"] = 71.37, ["Neon|Ride"] = 85.2, ["Neon|Fly|Ride"] = 119.43, ["Mega|Ride"] = 284.39, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 774.37, ["Ride"] = 859.69, ["Fly|Ride"] = 984.38, ["Neon"] = 1904.44, ["Neon|Ride"] = 1704.93, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 7811.06, ["Mega|Ride"] = 5250, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.05, ["Fly"] = 17.28, ["Ride"] = 12.78, ["Fly|Ride"] = 44.75, ["Neon"] = 2.63, ["Neon|Fly"] = 28.77, ["Neon|Ride"] = 16.9, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 44.63, ["Mega|Ride"] = 50.93, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 3.73, ["Ride"] = 39.38, ["Fly|Ride"] = 116.82, ["Neon"] = 23.63, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 145.69, ["Mega"] = 144.38, ["Mega|Ride"] = 196.87, ["Mega|Fly|Ride"] = 199.18}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 47.77, ["Fly"] = 118.22, ["Ride"] = 78.75, ["Fly|Ride"] = 110.8, ["Neon"] = 459.38, ["Neon|Ride"] = 236.24, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 2962.7, ["Mega|Fly|Ride"] = 2040.94}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 27.54, ["Ride"] = 36.74, ["Fly|Ride"] = 98.44, ["Neon"] = 142.73, ["Neon|Ride"] = 140.35, ["Neon|Fly|Ride"] = 710.4, ["Mega"] = 638.51, ["Mega|Ride"] = 710.4, ["Mega|Fly|Ride"] = 754.64}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 9.06, ["Ride"] = 42.61, ["Fly|Ride"] = 198.95, ["Neon"] = 54.98, ["Neon|Ride"] = 99.06, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 262.5, ["Mega|Ride"] = 452.61, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 29.56, ["Ride"] = 112.35, ["Neon"] = 59.07, ["Neon|Ride"] = 359.02, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 306.48, ["Mega|Ride"] = 312.18, ["Mega|Fly|Ride"] = 532.23}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 26.12, ["Fly|Ride"] = 131.25, ["Neon"] = 207.61, ["Neon|Ride"] = 283.4, ["Neon|Fly|Ride"] = 349.35, ["Mega"] = 652.98, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 730.99}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 5.24}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 4.7, ["Ride"] = 26.25, ["Neon"] = 38.04, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 31.59, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 210, ["Mega|Ride"] = 195.08, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 5.15, ["Neon"] = 28.88, ["Mega"] = 568.81}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 27.56, ["Fly"] = 106.51, ["Ride"] = 52.49, ["Fly|Ride"] = 125.15, ["Neon"] = 229.69, ["Neon|Ride"] = 191.72, ["Neon|Fly|Ride"] = 284.39, ["Mega"] = 568.76, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.65, ["Fly|Ride"] = 35.47, ["Neon"] = 28.07, ["Neon|Fly"] = 39.72, ["Neon|Ride"] = 24.92, ["Neon|Fly|Ride"] = 60.37, ["Mega"] = 284.39, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.72, ["Fly"] = 213, ["Ride"] = 21.29, ["Fly|Ride"] = 91.88, ["Neon"] = 12.46, ["Neon|Fly"] = 2339.46, ["Neon|Ride"] = 35.35, ["Neon|Fly|Ride"] = 99.21, ["Mega"] = 132.56, ["Mega|Ride"] = 145.68, ["Mega|Fly|Ride"] = 148.5}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 30.19, ["Mega|Ride"] = 170.42}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 20.98, ["Fly"] = 148.32, ["Ride"] = 39.35, ["Fly|Ride"] = 104.37, ["Neon"] = 140.38, ["Neon|Ride"] = 184.89, ["Neon|Fly|Ride"] = 213.03, ["Mega|Ride"] = 664.6, ["Mega|Fly|Ride"] = 576.19}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 28.72, ["Neon"] = 15.75, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 84}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 4.99, ["Ride"] = 156.63, ["Neon"] = 85.2, ["Neon|Ride"] = 142.73, ["Neon|Fly|Ride"] = 298.23, ["Mega"] = 320.25, ["Mega|Ride"] = 248.07, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.05, ["Fly"] = 13.13, ["Ride"] = 10.5, ["Fly|Ride"] = 52.5, ["Neon"] = 7.87, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 58.97, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 244.98}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 2.05, ["Fly"] = 52.5, ["Ride"] = 18.32, ["Neon"] = 78.28, ["Neon|Fly"] = 36.22, ["Neon|Ride"] = 127.82, ["Mega"] = 288.75, ["Mega|Ride"] = 326.99, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.61, ["Ride"] = 17.55, ["Neon"] = 24.51, ["Neon|Ride"] = 103.1, ["Neon|Fly|Ride"] = 213.03, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 314.2}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 26.14, ["Ride"] = 105.27, ["Fly|Ride"] = 283.28, ["Neon"] = 178.95, ["Neon|Ride"] = 156.53, ["Neon|Fly|Ride"] = 274.32, ["Mega"] = 994.77, ["Mega|Ride"] = 930.87, ["Mega|Fly|Ride"] = 735}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 17.54, ["Ride"] = 38.96, ["Neon"] = 99.75, ["Neon|Ride"] = 142.73, ["Mega"] = 994.77, ["Mega|Ride"] = 769.13, ["Mega|Fly|Ride"] = 450.19}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 3.94, ["Ride"] = 105, ["Neon"] = 22.3, ["Mega"] = 408.19, ["Mega|Ride"] = 423.9, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 12.48, ["Ride"] = 105, ["Fly|Ride"] = 210, ["Neon"] = 156.72, ["Neon|Ride"] = 852.06, ["Neon|Fly|Ride"] = 306.41, ["Mega"] = 477.74, ["Mega|Ride"] = 531.48, ["Mega|Fly|Ride"] = 568.32}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 5.16, ["Ride"] = 127.81, ["Neon"] = 55.13, ["Mega"] = 710.4, ["Mega|Fly|Ride"] = 568.76}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.05, ["Fly"] = 22.88, ["Ride"] = 14.43, ["Fly|Ride"] = 50.27, ["Neon"] = 7.62, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 21.3, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 31.49, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 118.23}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 4.57, ["Ride"] = 31.17, ["Neon"] = 15.7, ["Neon|Fly"] = 467.91, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 145.69, ["Mega"] = 144.05, ["Mega|Ride"] = 184.74, ["Mega|Fly|Ride"] = 369.59}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.05, ["Fly"] = 15.91, ["Ride"] = 15.91, ["Fly|Ride"] = 50.93, ["Neon"] = 4.57, ["Neon|Fly"] = 33.94, ["Neon|Ride"] = 23.4, ["Neon|Fly|Ride"] = 63.92, ["Mega"] = 31.49, ["Mega|Ride"] = 44.63, ["Mega|Fly|Ride"] = 142.85}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Fly"] = 59.07, ["Ride"] = 23.09, ["Fly|Ride"] = 65.63, ["Neon"] = 15.02, ["Neon|Ride"] = 113.97, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 348.85, ["Mega|Ride"] = 242.69, ["Mega|Fly|Ride"] = 284.39}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.92, ["Ride"] = 27.71, ["Fly|Ride"] = 142.58, ["Neon"] = 37.3, ["Neon|Ride"] = 100.13, ["Mega"] = 426.04, ["Mega|Fly|Ride"] = 935.36}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 6.57, ["Ride"] = 17.07, ["Neon"] = 25.39, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 31.59, ["Neon|Fly|Ride"] = 78.83, ["Mega|Ride"] = 244.11, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.05, ["Fly"] = 33.71, ["Ride"] = 17.73, ["Fly|Ride"] = 59.07, ["Neon"] = 9.17, ["Neon|Ride"] = 79.9, ["Neon|Fly|Ride"] = 147.34, ["Mega"] = 102.53, ["Mega|Ride"] = 417.52, ["Mega|Fly|Ride"] = 421.78}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 4.98, ["Fly"] = 131.25, ["Ride"] = 23.63, ["Fly|Ride"] = 145.69, ["Neon"] = 15.74, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 42.6, ["Neon|Fly|Ride"] = 174.57, ["Mega"] = 78.75, ["Mega|Fly"] = 355.73, ["Mega|Ride"] = 141.47, ["Mega|Fly|Ride"] = 278.78}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 3.93, ["Ride"] = 54.41, ["Fly|Ride"] = 71.36, ["Neon"] = 40.69, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 236.24, ["Mega"] = 249.38, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 49.88, ["Fly"] = 100.12, ["Ride"] = 73.5, ["Fly|Ride"] = 195.57, ["Neon"] = 196.87, ["Neon|Ride"] = 241.38, ["Neon|Fly|Ride"] = 420, ["Mega"] = 1136.42, ["Mega|Ride"] = 988.38, ["Mega|Fly|Ride"] = 900.38}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 17.48, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Mega"] = 27.41, ["Mega|Fly"] = 85.22, ["Mega|Ride"] = 45.81, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 12.79, ["Ride"] = 131.25, ["Neon"] = 85.26, ["Mega"] = 523.04, ["Mega|Fly|Ride"] = 852.06}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 43.09, ["Ride"] = 92.66, ["Fly|Ride"] = 1042.56, ["Neon"] = 196.87, ["Neon|Ride"] = 227.94, ["Neon|Fly|Ride"] = 426.04, ["Mega|Ride"] = 1133.23, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 4.96, ["Fly"] = 190.32, ["Ride"] = 23.63, ["Fly|Ride"] = 89.18, ["Neon"] = 23.12, ["Neon|Ride"] = 45.62, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 156.19, ["Mega|Ride"] = 221.55, ["Mega|Fly|Ride"] = 233.67}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 18.38, ["Neon"] = 3.39, ["Neon|Ride"] = 17.54, ["Mega"] = 19.2, ["Mega|Ride"] = 38.36, ["Mega|Fly|Ride"] = 101.07}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.05, ["Fly"] = 11.82, ["Ride"] = 11.82, ["Fly|Ride"] = 46.8, ["Neon"] = 15.73, ["Neon|Fly"] = 170.42, ["Neon|Ride"] = 22.03, ["Neon|Fly|Ride"] = 74.58, ["Mega"] = 142.73, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 211.03}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.05, ["Fly"] = 15.74, ["Ride"] = 17.05, ["Fly|Ride"] = 48.2, ["Neon"] = 2.63, ["Neon|Fly"] = 77.49, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 86.61, ["Mega"] = 18.47, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Ride"] = 10.5, ["Fly|Ride"] = 93.19, ["Neon"] = 3.41, ["Neon|Fly"] = 56.9, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 105, ["Mega"] = 31.08, ["Mega|Fly"] = 168, ["Mega|Ride"] = 37.12, ["Mega|Fly|Ride"] = 154.87}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.05, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 39.38, ["Mega"] = 17.07, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 5.1, ["Ride"] = 157.5, ["Fly|Ride"] = 362.09, ["Neon"] = 24.94, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 639.05, ["Mega"] = 174.57, ["Mega|Ride"] = 159.77, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 12.88, ["Ride"] = 36.75, ["Fly|Ride"] = 157.9, ["Neon"] = 40.32, ["Neon|Fly"] = 71.37, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 429.1, ["Mega|Ride"] = 284.39, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 6.02, ["Fly"] = 15.75, ["Ride"] = 19.69, ["Fly|Ride"] = 48.56, ["Neon"] = 39.79, ["Neon|Fly"] = 31.59, ["Neon|Ride"] = 40.68, ["Neon|Fly|Ride"] = 85.32, ["Mega|Ride"] = 304.18, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 108.94, ["Ride"] = 98.86, ["Fly|Ride"] = 196.87, ["Neon"] = 390.7, ["Neon|Ride"] = 527.22, ["Mega"] = 3118.19, ["Mega|Ride"] = 1505.99, ["Mega|Fly|Ride"] = 1388.84}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 8.43, ["Fly"] = 93.58, ["Ride"] = 46.55, ["Fly|Ride"] = 156.73, ["Neon"] = 49.83, ["Neon|Fly"] = 127.82, ["Mega"] = 578.75, ["Mega|Fly"] = 653.96, ["Mega|Ride"] = 572.92}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.05, ["Fly"] = 11.47, ["Ride"] = 15.64, ["Fly|Ride"] = 46.88, ["Neon"] = 2.63, ["Neon|Fly"] = 42.57, ["Neon|Ride"] = 20.97, ["Neon|Fly|Ride"] = 56.7, ["Mega"] = 26.25, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.05, ["Fly"] = 11.82, ["Ride"] = 9.81, ["Fly|Ride"] = 25.86, ["Neon"] = 3.67, ["Neon|Fly"] = 21.3, ["Neon|Ride"] = 17.55, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 31.34, ["Mega|Fly"] = 142.73, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 397.62, ["Ride"] = 464.51, ["Fly|Ride"] = 446.25, ["Neon|Fly|Ride"] = 1559.34}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 7.18, ["Ride"] = 87.9, ["Fly|Ride"] = 100.02, ["Neon"] = 67.11, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 297.04, ["Mega"] = 283.32, ["Mega|Ride"] = 455.85, ["Mega|Fly|Ride"] = 709.33}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.05, ["Fly"] = 15.89, ["Ride"] = 13.09, ["Fly|Ride"] = 32.33, ["Neon"] = 5.24, ["Neon|Ride"] = 15.84, ["Neon|Fly|Ride"] = 28.75, ["Mega"] = 26.25, ["Mega|Ride"] = 40.48, ["Mega|Fly|Ride"] = 92.29}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 60.26, ["Ride"] = 91.87, ["Fly|Ride"] = 191.68, ["Neon"] = 196.48, ["Neon|Ride"] = 259.25, ["Neon|Fly|Ride"] = 568.68, ["Mega"] = 843.94, ["Mega|Ride"] = 815.61, ["Mega|Fly|Ride"] = 842.9}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.05, ["Fly"] = 14.44, ["Ride"] = 10.49, ["Fly|Ride"] = 44.61, ["Neon"] = 7.45, ["Neon|Fly"] = 53.81, ["Neon|Ride"] = 12.88, ["Neon|Fly|Ride"] = 84, ["Mega"] = 102.38, ["Mega|Fly"] = 142.51, ["Mega|Ride"] = 105.34, ["Mega|Fly|Ride"] = 180.94}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.05, ["Fly"] = 42.61, ["Ride"] = 21.31, ["Fly|Ride"] = 156.73, ["Neon"] = 2.1, ["Neon|Ride"] = 19.15, ["Neon|Fly|Ride"] = 282.61, ["Mega"] = 12.46, ["Mega|Ride"] = 47.25, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 36.09, ["Fly"] = 131.25, ["Ride"] = 65.63, ["Neon"] = 156.45, ["Neon|Fly"] = 459.05, ["Neon|Ride"] = 199.14, ["Neon|Fly|Ride"] = 262.4, ["Mega"] = 1092.03, ["Mega|Ride"] = 611.36, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 11.82, ["Neon"] = 4.2, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 54.89, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 32.81, ["Fly"] = 106.5, ["Ride"] = 52.27, ["Fly|Ride"] = 210, ["Neon"] = 144.38, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 284.39, ["Mega|Ride"] = 741.27, ["Mega|Fly|Ride"] = 935.36}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.63, ["Ride"] = 52.5, ["Neon"] = 21.32, ["Neon|Ride"] = 46.56, ["Mega"] = 131.25, ["Mega|Ride"] = 269.84, ["Mega|Fly|Ride"] = 528.48}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 71.36, ["Ride"] = 71.36, ["Fly|Ride"] = 284.36, ["Neon"] = 12.86, ["Neon|Ride"] = 39.19, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 91.88, ["Mega|Ride"] = 185.34, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 16.4, ["Fly"] = 57.52, ["Ride"] = 37.28, ["Fly|Ride"] = 393.75, ["Neon"] = 142.31, ["Neon|Fly|Ride"] = 426.04, ["Mega"] = 1989.52, ["Mega|Ride"] = 2605.32, ["Mega|Fly|Ride"] = 1278.08}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 98.99, ["Ride"] = 19.14, ["Fly|Ride"] = 243.27, ["Neon"] = 3.89, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 98.43, ["Mega"] = 36.22, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.05, ["Fly"] = 17.55, ["Ride"] = 14.06, ["Fly|Ride"] = 32.82, ["Neon"] = 6.57, ["Neon|Ride"] = 42.62, ["Mega"] = 308.67, ["Mega|Fly|Ride"] = 142.73}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 6.07, ["Ride"] = 42.6, ["Neon"] = 52.34, ["Neon|Ride"] = 106.97, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 309.75, ["Mega|Ride"] = 259.41, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 16.14, ["Ride"] = 71.36, ["Fly|Ride"] = 125.11, ["Neon"] = 116.82, ["Neon|Fly"] = 284.39, ["Neon|Ride"] = 156.03, ["Neon|Fly|Ride"] = 236.24, ["Mega"] = 490.85, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 522.38}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 18.36, ["Fly"] = 74.57, ["Ride"] = 32.8, ["Fly|Ride"] = 42.61, ["Neon"] = 103.69, ["Neon|Ride"] = 102.93, ["Neon|Fly|Ride"] = 126, ["Mega"] = 383.42, ["Mega|Ride"] = 546.02, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 59.07, ["Fly"] = 196.88, ["Ride"] = 109.35, ["Fly|Ride"] = 274.71, ["Neon"] = 270.89, ["Neon|Fly"] = 319.53, ["Neon|Ride"] = 288.74, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 1207.78, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1036.88}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 4.57, ["Ride"] = 17.07, ["Fly|Ride"] = 262.5, ["Neon"] = 11.21, ["Neon|Ride"] = 63.92, ["Neon|Fly|Ride"] = 319.47, ["Mega"] = 85.32, ["Mega|Ride"] = 137.7, ["Mega|Fly|Ride"] = 142.73}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.86, ["Ride"] = 27.57, ["Fly|Ride"] = 118.13, ["Neon"] = 19.69, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 130.18, ["Mega|Fly"] = 284.39, ["Mega|Ride"] = 157.35, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 6.02, ["Fly"] = 65.62, ["Ride"] = 52.5, ["Fly|Ride"] = 157.5, ["Neon"] = 50.59, ["Neon|Ride"] = 76.6, ["Neon|Fly|Ride"] = 638.96, ["Mega|Ride"] = 355.69, ["Mega|Fly|Ride"] = 212.6}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.05, ["Fly"] = 15.74, ["Ride"] = 13.13, ["Fly|Ride"] = 35.1, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 13.1, ["Mega|Fly"] = 21.32, ["Mega|Ride"] = 19.48, ["Mega|Fly|Ride"] = 93.18}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 56.78, ["Ride"] = 106.51, ["Fly|Ride"] = 267.74, ["Neon"] = 262.5, ["Neon|Fly"] = 2414.48, ["Neon|Ride"] = 292.69, ["Neon|Fly|Ride"] = 525, ["Mega"] = 935.36, ["Mega|Ride"] = 787.4, ["Mega|Fly|Ride"] = 906.23}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21.31, ["Ride"] = 15.75, ["Fly|Ride"] = 89.25, ["Neon"] = 4.7, ["Neon|Ride"] = 26.25, ["Mega"] = 62.98, ["Mega|Fly"] = 113.97, ["Mega|Ride"] = 63.08, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 14.83, ["Fly|Ride"] = 132.3, ["Neon"] = 13.12, ["Neon|Ride"] = 116.95, ["Neon|Fly|Ride"] = 91.88, ["Mega|Ride"] = 175.88, ["Mega|Fly|Ride"] = 419.9}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 64.26, ["Ride"] = 78.75, ["Fly|Ride"] = 196.88, ["Neon"] = 231.39, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 362.25, ["Mega"] = 840, ["Mega|Ride"] = 754.68, ["Mega|Fly|Ride"] = 994.64}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 27.29, ["Fly|Ride"] = 34.13, ["Neon"] = 8.53, ["Neon|Ride"] = 23.4, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 26.13, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 238.77}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 8.56}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.05, ["Ride"] = 42.61, ["Fly|Ride"] = 262.47, ["Neon"] = 3.56, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 150.21, ["Mega"] = 34.05, ["Mega|Ride"] = 91.79, ["Mega|Fly|Ride"] = 253.98}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 118.11, ["Ride"] = 155.5, ["Fly|Ride"] = 214.17, ["Neon"] = 497.39, ["Neon|Ride"] = 506.98, ["Neon|Fly|Ride"] = 523.69, ["Mega|Ride"] = 2128.88, ["Mega|Fly|Ride"] = 2835}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.93, ["Ride"] = 18.38, ["Neon"] = 7.34, ["Neon|Ride"] = 61.64, ["Mega"] = 114.16, ["Mega|Ride"] = 144.86, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Neon"] = 6.39, ["Neon|Fly"] = 18.38, ["Neon|Ride"] = 23.44, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 32.22, ["Mega|Ride"] = 77.38, ["Mega|Fly|Ride"] = 233.26}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.07, ["Fly"] = 131.24, ["Ride"] = 35.43, ["Neon"] = 45.94, ["Neon|Ride"] = 52.5, ["Mega"] = 350.44, ["Mega|Ride"] = 253.5, ["Mega|Fly|Ride"] = 549.61}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 4.57, ["Fly"] = 75.63, ["Ride"] = 21.18, ["Fly|Ride"] = 39.37, ["Neon"] = 71.37, ["Neon|Ride"] = 233.77, ["Neon|Fly|Ride"] = 253.5, ["Mega"] = 246.54, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 423.9}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 11.75, ["Ride"] = 39.38, ["Fly|Ride"] = 104.79, ["Neon"] = 82.69, ["Neon|Ride"] = 131.15, ["Neon|Fly|Ride"] = 308.87, ["Mega"] = 498.75, ["Mega|Ride"] = 484.87, ["Mega|Fly|Ride"] = 496.33}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 97.11, ["Fly"] = 207.74, ["Ride"] = 150.78, ["Fly|Ride"] = 221.51, ["Neon"] = 582.6, ["Neon|Ride"] = 483.48, ["Neon|Fly|Ride"] = 523.69, ["Mega|Fly|Ride"] = 3083.07}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 5.38, ["Fly"] = 26.25, ["Ride"] = 14.76, ["Fly|Ride"] = 30.74, ["Neon"] = 35.35, ["Neon|Ride"] = 28.05, ["Neon|Fly|Ride"] = 57.33, ["Mega|Ride"] = 344.92, ["Mega|Fly|Ride"] = 243.2}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.05, ["Ride"] = 19.69, ["Neon"] = 24.51, ["Neon|Ride"] = 41.91, ["Neon|Fly|Ride"] = 192.95, ["Mega"] = 132.03, ["Mega|Ride"] = 132.56, ["Mega|Fly|Ride"] = 225.77}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 2.73, ["Fly"] = 233.78, ["Ride"] = 50.24, ["Fly|Ride"] = 270.51, ["Neon"] = 78.75, ["Neon|Fly|Ride"] = 290.03, ["Mega"] = 723.74, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 527.22}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 28.88, ["Ride"] = 62.85, ["Fly|Ride"] = 109.95, ["Neon"] = 126.27, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 326.97, ["Mega"] = 840, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 715.32}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 12.64, ["Ride"] = 76.13, ["Neon"] = 63.66, ["Neon|Ride"] = 131.25, ["Mega"] = 419.99, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 483.54}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 169.73, ["Ride"] = 255.61, ["Fly|Ride"] = 459.38, ["Neon"] = 1420.79, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1278.08}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 21.15, ["Fly"] = 71.36, ["Ride"] = 32.85, ["Fly|Ride"] = 67.85, ["Neon"] = 160.55, ["Neon|Ride"] = 106.53, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 1064, ["Mega|Ride"] = 697.25, ["Mega|Fly|Ride"] = 665.84}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.05, ["Fly"] = 18.35, ["Ride"] = 12.47, ["Fly|Ride"] = 31.91, ["Neon"] = 2.1, ["Neon|Ride"] = 13.1, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 15.75, ["Mega|Ride"] = 32.81, ["Mega|Fly|Ride"] = 97.13}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.37, ["Ride"] = 52.41, ["Neon"] = 15.89, ["Neon|Ride"] = 27.19, ["Neon|Fly|Ride"] = 213, ["Mega"] = 107.63, ["Mega|Ride"] = 325.91, ["Mega|Fly|Ride"] = 390.42}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.1, ["Ride"] = 39.37, ["Neon"] = 12.95, ["Neon|Ride"] = 77.42, ["Neon|Fly|Ride"] = 710.4, ["Mega"] = 59.07, ["Mega|Fly"] = 568.76, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 390.85, ["Fly"] = 584.78, ["Ride"] = 392.43, ["Fly|Ride"] = 446.25, ["Neon"] = 1704.09, ["Neon|Ride"] = 1618.88, ["Neon|Fly|Ride"] = 1614.63, ["Mega|Ride"] = 6390.29, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 41.25, ["Ride"] = 15.65, ["Fly|Ride"] = 34.1, ["Neon"] = 20.1, ["Neon|Ride"] = 28.76, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 157.5, ["Mega|Ride"] = 229.68, ["Mega|Fly|Ride"] = 347.17}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.29, ["Fly"] = 19.19, ["Ride"] = 15.99, ["Fly|Ride"] = 42, ["Neon"] = 19.69, ["Neon|Fly"] = 39.79, ["Neon|Ride"] = 57.52, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 302.49, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 710.4, ["Mega|Fly|Ride"] = 308.87}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 2.1, ["Fly"] = 71.36, ["Ride"] = 17.07, ["Fly|Ride"] = 104.3, ["Neon"] = 11.82, ["Neon|Fly"] = 71.37, ["Neon|Ride"] = 32.92, ["Neon|Fly|Ride"] = 105.46, ["Mega"] = 52.5, ["Mega|Fly"] = 154.34, ["Mega|Ride"] = 138.44, ["Mega|Fly|Ride"] = 265.41}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 38.58, ["Fly"] = 210, ["Ride"] = 52.5, ["Fly|Ride"] = 105, ["Neon"] = 100.61, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 958.56, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 606.38}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.05, ["Fly"] = 12.77, ["Ride"] = 17.85, ["Fly|Ride"] = 60.72, ["Neon"] = 11.61, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 42.62, ["Mega"] = 113.97, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 241.78, ["Mega|Fly|Ride"] = 919.42}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 4.73, ["Fly"] = 787.5, ["Ride"] = 17.07, ["Fly|Ride"] = 61.79, ["Neon"] = 183.65, ["Neon|Ride"] = 60.33, ["Mega"] = 710.4, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.05, ["Fly"] = 28.88, ["Ride"] = 17.48, ["Fly|Ride"] = 61.69, ["Neon"] = 3.19, ["Neon|Ride"] = 41.62, ["Neon|Fly|Ride"] = 157.46, ["Mega"] = 23.63, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 225.05}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 31.6, ["Neon"] = 129.85, ["Neon|Fly|Ride"] = 284.39}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 10.02, ["Ride"] = 105.45, ["Fly|Ride"] = 142.71, ["Neon"] = 139.91, ["Neon|Ride"] = 142.58, ["Mega"] = 343.83, ["Mega|Ride"] = 574.08, ["Mega|Fly|Ride"] = 994.77}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 4.98, ["Fly"] = 16.95, ["Ride"] = 19.55, ["Fly|Ride"] = 52.74, ["Neon"] = 42.62, ["Neon|Fly"] = 568.76, ["Neon|Ride"] = 36.99, ["Neon|Fly|Ride"] = 111.56, ["Mega"] = 591.94, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 312.38}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 177.19, ["Fly"] = 216.57, ["Ride"] = 164.07, ["Fly|Ride"] = 249.14, ["Neon"] = 778.32, ["Neon|Fly"] = 897.2, ["Neon|Ride"] = 780.01, ["Neon|Fly|Ride"] = 735, ["Mega|Fly|Ride"] = 3364.89}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.05, ["Fly"] = 33.03, ["Ride"] = 14.21, ["Fly|Ride"] = 62.42, ["Neon"] = 17.05, ["Neon|Ride"] = 40.92, ["Neon|Fly|Ride"] = 136.76, ["Mega"] = 220.5, ["Mega|Ride"] = 348.44, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.05, ["Fly"] = 45.94, ["Ride"] = 21.2, ["Fly|Ride"] = 31.6, ["Neon"] = 10.22, ["Neon|Ride"] = 30.4, ["Neon|Fly|Ride"] = 203.25, ["Mega"] = 164.07, ["Mega|Fly"] = 340.82, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 26.88, ["Ride"] = 106.51, ["Fly|Ride"] = 142.69, ["Neon"] = 107.63, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 326.25, ["Mega|Ride"] = 338.63, ["Mega|Fly|Ride"] = 408.86}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 35.41, ["Fly"] = 79.89, ["Ride"] = 72.16, ["Fly|Ride"] = 131.25, ["Neon"] = 212.36, ["Neon|Ride"] = 270.51, ["Neon|Fly|Ride"] = 425.62, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1361.14}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 7.76, ["Fly"] = 68.25, ["Ride"] = 54.28, ["Fly|Ride"] = 157.07, ["Neon"] = 41.14, ["Neon|Ride"] = 93.19, ["Neon|Fly|Ride"] = 497.39, ["Mega"] = 105, ["Mega|Fly"] = 473.96, ["Mega|Ride"] = 234.89, ["Mega|Fly|Ride"] = 408.85}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.18, ["Ride"] = 13.13, ["Fly|Ride"] = 59.01, ["Neon"] = 11.8, ["Neon|Ride"] = 28.77, ["Mega"] = 126, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 3.93, ["Fly"] = 57.52, ["Ride"] = 56.39, ["Fly|Ride"] = 425.98, ["Neon"] = 52.5, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 352.55, ["Mega"] = 156.72, ["Mega|Fly"] = 525, ["Mega|Ride"] = 251.95, ["Mega|Fly|Ride"] = 363.56}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 57.7, ["Ride"] = 102.24, ["Fly|Ride"] = 209.99, ["Neon"] = 131.25, ["Neon|Ride"] = 182.88, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 541.42, ["Mega|Ride"] = 442.3, ["Mega|Fly|Ride"] = 526.92}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 92.66, ["Ride"] = 72.19, ["Neon"] = 3.93, ["Neon|Fly"] = 183.75, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 30.19, ["Mega|Ride"] = 104.97, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.91, ["Ride"] = 63.17, ["Fly|Ride"] = 71.36, ["Neon"] = 43.32, ["Neon|Ride"] = 710.4, ["Mega"] = 194.93, ["Mega|Ride"] = 284.39, ["Mega|Fly|Ride"] = 497.39}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1181.24, ["Fly"] = 2129.85, ["Ride"] = 1223.25, ["Fly|Ride"] = 1317.75, ["Neon"] = 3621.17, ["Neon|Fly|Ride"] = 3543.75, ["Mega|Fly|Ride"] = 12393.21}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 25.71, ["Ride"] = 155.48, ["Neon"] = 104.9, ["Neon|Ride"] = 162.29, ["Neon|Fly|Ride"] = 355.73, ["Mega"] = 380.63, ["Mega|Ride"] = 412.27, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.63, ["Fly"] = 45.42, ["Ride"] = 34.65, ["Fly|Ride"] = 63.84, ["Neon"] = 9.19, ["Neon|Ride"] = 35.02, ["Neon|Fly|Ride"] = 84.15, ["Mega"] = 98, ["Mega|Ride"] = 98.36, ["Mega|Fly|Ride"] = 142.73}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 13.12, ["Ride"] = 109.95, ["Neon"] = 91.77, ["Neon|Fly"] = 127.82, ["Mega"] = 334.69, ["Mega|Ride"] = 369.59, ["Mega|Fly|Ride"] = 364.26}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.05, ["Ride"] = 27.69, ["Fly|Ride"] = 319.49, ["Neon"] = 2.1, ["Neon|Ride"] = 30.9, ["Mega"] = 14.39, ["Mega|Ride"] = 33.9, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 72.11, ["Ride"] = 143.07, ["Fly|Ride"] = 265.13, ["Neon"] = 283.29, ["Neon|Ride"] = 325.5, ["Neon|Fly|Ride"] = 482.16, ["Mega"] = 1170.33, ["Mega|Ride"] = 891.19, ["Mega|Fly|Ride"] = 1022.44}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.68, ["Fly"] = 98.44, ["Ride"] = 16.02, ["Fly|Ride"] = 818.68, ["Neon"] = 19.66, ["Neon|Ride"] = 84, ["Mega"] = 156.69, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 30.86, ["Neon"] = 11.46, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 126, ["Mega"] = 63.15, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 199.18}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 35.68, ["Fly"] = 142.71, ["Ride"] = 78.26, ["Fly|Ride"] = 193.6, ["Neon"] = 157.49, ["Neon|Ride"] = 186.38, ["Neon|Fly|Ride"] = 326.59, ["Mega"] = 409.45, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 5.24, ["Fly"] = 170.63, ["Ride"] = 45.91, ["Neon"] = 65.63, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 93.57, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 357.67, ["Mega|Ride"] = 383.25, ["Mega|Fly|Ride"] = 412.19}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 36.72, ["Neon"] = 160.38, ["Neon|Ride"] = 199.18, ["Neon|Fly|Ride"] = 906.29, ["Mega"] = 923.41, ["Mega|Ride"] = 1403.01, ["Mega|Fly|Ride"] = 994.77}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.94, ["Ride"] = 50.07, ["Neon"] = 12.18, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 170.62, ["Mega"] = 87.94, ["Mega|Ride"] = 127.82, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 8.14, ["Fly"] = 28.88, ["Ride"] = 17.05, ["Fly|Ride"] = 91.88, ["Neon"] = 64.26, ["Neon|Ride"] = 57.99, ["Neon|Fly|Ride"] = 280.88, ["Mega"] = 354.37, ["Mega|Ride"] = 340.78, ["Mega|Fly|Ride"] = 423.94}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 116.06, ["Fly"] = 198.19, ["Ride"] = 170.63, ["Fly|Ride"] = 228.37, ["Neon"] = 515.82, ["Neon|Ride"] = 594.32, ["Neon|Fly|Ride"] = 590.63, ["Mega|Ride"] = 2198.44, ["Mega|Fly|Ride"] = 2016.15}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.05, ["Fly"] = 17, ["Ride"] = 11.82, ["Fly|Ride"] = 34.23, ["Neon"] = 12.66, ["Neon|Fly"] = 42.62, ["Neon|Ride"] = 22.36, ["Neon|Fly|Ride"] = 57.22, ["Mega"] = 78.68, ["Mega|Ride"] = 67.11, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 2.86, ["Fly"] = 54.98, ["Ride"] = 14.43, ["Fly|Ride"] = 57.5, ["Neon"] = 20.5, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 106.53, ["Mega"] = 305.69, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 237.53}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.05, ["Fly"] = 10.5, ["Ride"] = 11.7, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 19.16, ["Neon|Ride"] = 13.01, ["Neon|Fly|Ride"] = 40.69, ["Mega"] = 12.84, ["Mega|Ride"] = 23.63, ["Mega|Fly|Ride"] = 74.4}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 26.17, ["Neon"] = 3.15, ["Neon|Fly"] = 42.62, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.37, ["Mega"] = 16.79, ["Mega|Fly"] = 85.2, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 156.69}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 133.54, ["Ride"] = 19.69, ["Neon"] = 11.7, ["Neon|Ride"] = 33.93, ["Mega"] = 255.94, ["Mega|Ride"] = 139.84, ["Mega|Fly|Ride"] = 483.54}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 31.49, ["Ride"] = 124.72, ["Fly|Ride"] = 170.4, ["Neon"] = 164.07, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 355.69, ["Mega|Ride"] = 535.73, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 14.38, ["Ride"] = 12.42, ["Fly|Ride"] = 42.03, ["Neon"] = 6.56, ["Neon|Fly"] = 22.28, ["Neon|Ride"] = 17.53, ["Neon|Fly|Ride"] = 51.14, ["Mega"] = 89.18, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 118.44}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 17.38, ["Ride"] = 13.13, ["Fly|Ride"] = 45.92, ["Neon"] = 6.25, ["Neon|Fly"] = 39.3, ["Neon|Ride"] = 25.07, ["Neon|Fly|Ride"] = 74.76, ["Mega"] = 127.29, ["Mega|Fly"] = 170.42, ["Mega|Ride"] = 114.59, ["Mega|Fly|Ride"] = 156.6}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 3.92, ["Fly"] = 129.94, ["Ride"] = 26.25, ["Fly|Ride"] = 42.63, ["Neon"] = 6.57, ["Neon|Fly"] = 95.49, ["Neon|Ride"] = 31.26, ["Neon|Fly|Ride"] = 92.68, ["Mega"] = 48.57, ["Mega|Fly"] = 284.34, ["Mega|Ride"] = 82.69, ["Mega|Fly|Ride"] = 174.89}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 8.33, ["Ride"] = 19.15, ["Neon"] = 44.34, ["Neon|Ride"] = 142.7, ["Neon|Fly|Ride"] = 267.75, ["Mega"] = 213.03, ["Mega|Ride"] = 190.66, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 2.86, ["Fly"] = 160.6, ["Neon"] = 72.11, ["Neon|Ride"] = 262.5, ["Mega"] = 169.32, ["Mega|Ride"] = 283.4, ["Mega|Fly|Ride"] = 744.49}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 62.4, ["Ride"] = 17.07, ["Fly|Ride"] = 57.26, ["Neon"] = 16.54, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 27.98, ["Neon|Fly|Ride"] = 93.57, ["Mega"] = 131.25, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 131.2, ["Mega|Fly|Ride"] = 424.96}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.05, ["Fly"] = 19.69, ["Ride"] = 15.74, ["Fly|Ride"] = 37.41, ["Neon"] = 7.64, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 37.43, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 213.03, ["Mega|Ride"] = 212.2, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 178.29, ["Fly"] = 393.75, ["Ride"] = 262.5, ["Fly|Ride"] = 393.75, ["Neon"] = 826.71, ["Neon|Ride"] = 1113, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 3.73, ["Ride"] = 21.07, ["Neon"] = 20.43, ["Neon|Fly|Ride"] = 140.35, ["Mega"] = 131.25, ["Mega|Ride"] = 311.26, ["Mega|Fly|Ride"] = 426.04}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 20.88, ["Fly|Ride"] = 101.85, ["Neon"] = 10.43, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 139.13, ["Mega"] = 144.38, ["Mega|Fly"] = 370.65, ["Mega|Ride"] = 291.84, ["Mega|Fly|Ride"] = 363.57}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.89, ["Ride"] = 53.82, ["Fly|Ride"] = 156.73, ["Neon"] = 40.69, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 451.19, ["Mega"] = 395.73, ["Mega|Fly"] = 210, ["Mega|Ride"] = 187.08, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.05, ["Fly"] = 13.13, ["Ride"] = 11.82, ["Fly|Ride"] = 35.07, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 14.42, ["Neon|Fly|Ride"] = 30.19, ["Mega"] = 11.71, ["Mega|Fly"] = 85.22, ["Mega|Ride"] = 39.77, ["Mega|Fly|Ride"] = 95.55}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.5, ["Fly"] = 51.18, ["Ride"] = 17.06, ["Fly|Ride"] = 54.69, ["Neon"] = 10.53, ["Neon|Ride"] = 23.39, ["Neon|Fly|Ride"] = 86.19, ["Mega"] = 91.88, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 3.56, ["Ride"] = 52.5, ["Neon"] = 12.48, ["Neon|Ride"] = 78.37, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 60.21, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 46.74, ["Fly"] = 88.39, ["Ride"] = 77.44, ["Fly|Ride"] = 131.25, ["Neon"] = 340.82, ["Neon|Ride"] = 310.36, ["Neon|Fly|Ride"] = 337.32, ["Mega|Ride"] = 1412.27, ["Mega|Fly|Ride"] = 1585.41}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.78, ["Fly"] = 65.63, ["Ride"] = 18.36, ["Fly|Ride"] = 65.63, ["Neon"] = 19.04, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 142.69, ["Mega"] = 126.21, ["Mega|Fly|Ride"] = 281.18}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 100.12, ["Fly|Ride"] = 142.71, ["Neon"] = 9.14, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 101.19, ["Mega"] = 156.57, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 314.2}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 47.09, ["Fly"] = 196.76, ["Ride"] = 83.92, ["Fly|Ride"] = 157.5, ["Neon"] = 105, ["Neon|Ride"] = 140.35, ["Neon|Fly|Ride"] = 245.58, ["Mega"] = 459.38, ["Mega|Ride"] = 492.19, ["Mega|Fly|Ride"] = 599.82}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.05, ["Fly"] = 15.65, ["Ride"] = 10.45, ["Fly|Ride"] = 28.93, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 11.81, ["Neon|Fly|Ride"] = 32.96, ["Mega"] = 15.22, ["Mega|Ride"] = 28.77, ["Mega|Fly|Ride"] = 65.4}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.05, ["Ride"] = 57.52, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 170.42, ["Mega"] = 23.62, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 57.14, ["Mega|Fly|Ride"] = 386.46}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 99.42, ["Neon"] = 6.56, ["Neon|Ride"] = 57.52, ["Mega"] = 44.62, ["Mega|Ride"] = 104.89, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.92, ["Fly"] = 72.19, ["Ride"] = 33.05, ["Fly|Ride"] = 94.68, ["Neon"] = 14.44, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 48.62, ["Neon|Fly|Ride"] = 140.59, ["Mega"] = 78.75, ["Mega|Fly"] = 133.5, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.05, ["Fly"] = 15.99, ["Ride"] = 11.78, ["Fly|Ride"] = 26.24, ["Neon"] = 2.1, ["Neon|Fly"] = 16, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 15.75, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 35.94, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 7.4, ["Ride"] = 42.51, ["Fly|Ride"] = 65.63, ["Neon"] = 36.67, ["Neon|Fly"] = 187.17, ["Neon|Ride"] = 183.74, ["Mega|Ride"] = 467.25, ["Mega|Fly|Ride"] = 444.3}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2231.25, ["Ride"] = 2034.38, ["Fly|Ride"] = 2362.49, ["Neon|Fly|Ride"] = 8520.39, ["Mega|Fly|Ride"] = 24943.07}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.05, ["Fly"] = 19.19, ["Ride"] = 17.55, ["Fly|Ride"] = 39.38, ["Neon"] = 3.92, ["Neon|Fly"] = 37.01, ["Neon|Ride"] = 17.52, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 46.75, ["Mega|Ride"] = 79.35, ["Mega|Fly|Ride"] = 142.73}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 35.1, ["Neon"] = 4.11, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 71.37, ["Mega"] = 118.13, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 157.64}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 8.48, ["Ride"] = 20.89, ["Fly|Ride"] = 98.38, ["Neon"] = 127.82, ["Neon|Ride"] = 46.79, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 1065.06, ["Mega|Ride"] = 516.78, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 42, ["Ride"] = 74.55, ["Neon"] = 125, ["Neon|Fly|Ride"] = 155.44, ["Mega"] = 1278.08, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 887.25}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 131.23, ["Fly"] = 284.36, ["Ride"] = 164.04, ["Fly|Ride"] = 218.98, ["Neon"] = 912.39, ["Neon|Ride"] = 523.68, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 6390.29, ["Mega|Ride"] = 3265.45, ["Mega|Fly|Ride"] = 4106.81}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 5.67, ["Fly"] = 127.81, ["Ride"] = 21.3, ["Fly|Ride"] = 106.51, ["Neon"] = 13.09, ["Neon|Fly"] = 85.22, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 751.94, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 21.21, ["Neon"] = 3.19, ["Neon|Fly"] = 92.68, ["Neon|Ride"] = 34.13, ["Mega"] = 100.02, ["Mega|Ride"] = 249.14, ["Mega|Fly|Ride"] = 284.39}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 101.77, ["Ride"] = 32.74, ["Neon"] = 6.5, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 36.68, ["Mega"] = 72.12, ["Mega|Ride"] = 110.97, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 10.87, ["Ride"] = 65.63, ["Neon"] = 28.87, ["Neon|Ride"] = 1562.45, ["Neon|Fly|Ride"] = 298.23, ["Mega"] = 367.5, ["Mega|Ride"] = 465.34, ["Mega|Fly|Ride"] = 475.02}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.05, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 42.62, ["Mega"] = 15.62, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 213.03}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 78.73, ["Fly"] = 233.91, ["Ride"] = 118.13, ["Fly|Ride"] = 188.9, ["Neon"] = 369.59, ["Neon|Fly"] = 284.39, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1392.03, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 2027.36}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 284.39, ["Mega"] = 65.63, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 36.72, ["Fly"] = 156.73, ["Ride"] = 52.5, ["Fly|Ride"] = 140.95, ["Neon"] = 196.6, ["Neon|Ride"] = 241.78, ["Neon|Fly|Ride"] = 437.28, ["Mega"] = 1575, ["Mega|Ride"] = 1761.96, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.49, ["Ride"] = 39.43, ["Fly|Ride"] = 71.08, ["Neon"] = 3.42, ["Neon|Fly"] = 81.89, ["Neon|Ride"] = 18.38, ["Mega"] = 32.8, ["Mega|Ride"] = 137.97, ["Mega|Fly|Ride"] = 203.45}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2840.16, ["Neon"] = 28.88, ["Neon|Fly|Ride"] = 426.04, ["Mega"] = 78.25, ["Mega|Ride"] = 142.7, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 6.39, ["Ride"] = 139.9, ["Fly|Ride"] = 143.07, ["Neon"] = 31.56, ["Neon|Ride"] = 114.61, ["Neon|Fly|Ride"] = 410.28, ["Mega"] = 162.75, ["Mega|Ride"] = 296.99, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 378.94, ["Ride"] = 387.18, ["Fly|Ride"] = 472.5, ["Neon"] = 895.13, ["Neon|Ride"] = 917.84, ["Neon|Fly|Ride"] = 655.6, ["Mega"] = 3408.17, ["Mega|Ride"] = 3169.69, ["Mega|Fly|Ride"] = 2812.69}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 24.14, ["Fly"] = 71.36, ["Ride"] = 32.81, ["Fly|Ride"] = 95.39, ["Neon"] = 148.57, ["Neon|Ride"] = 115.5, ["Neon|Fly|Ride"] = 160.83, ["Mega|Ride"] = 775.37, ["Mega|Fly|Ride"] = 745.55}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.04, ["Ride"] = 17.05, ["Fly|Ride"] = 39.38, ["Neon"] = 3.92, ["Neon|Fly"] = 138.48, ["Neon|Ride"] = 18.12, ["Neon|Fly|Ride"] = 75.7, ["Mega"] = 39.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 284.34}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 7.82, ["Fly"] = 94.68, ["Ride"] = 23.62, ["Fly|Ride"] = 73.5, ["Neon"] = 26.21, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 52.74, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 189, ["Mega|Fly"] = 855.75, ["Mega|Ride"] = 215.15, ["Mega|Fly|Ride"] = 304.5}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 3.91, ["Ride"] = 20.99, ["Fly|Ride"] = 47.12, ["Neon"] = 65.63, ["Neon|Ride"] = 59.94, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 305.69, ["Mega|Ride"] = 467.69, ["Mega|Fly|Ride"] = 309.94}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.76, ["Fly|Ride"] = 284.36, ["Neon"] = 7.6, ["Mega"] = 45.42, ["Mega|Ride"] = 109.92, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 15.42, ["Fly|Ride"] = 78.73, ["Neon"] = 11.71, ["Neon|Ride"] = 78.21, ["Neon|Fly|Ride"] = 191.72, ["Mega"] = 223.13, ["Mega|Ride"] = 345.77, ["Mega|Fly|Ride"] = 390.51}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 91.88, ["Ride"] = 101.07, ["Fly|Ride"] = 140.59, ["Neon"] = 531.48, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 530.2, ["Mega|Ride"] = 2338.35, ["Mega|Fly|Ride"] = 2099.99}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 34.12, ["Ride"] = 52.27, ["Neon"] = 199.18, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 263.82, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 609.56, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1903.12, ["Fly"] = 3407.76, ["Ride"] = 1968.74, ["Fly|Ride"] = 1887.38, ["Neon"] = 12780.57, ["Neon|Fly|Ride"] = 6237.56, ["Mega|Fly|Ride"] = 21298.81}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 157.5, ["Neon"] = 5.25, ["Neon|Ride"] = 33.21, ["Neon|Fly|Ride"] = 219.41, ["Mega"] = 62.97, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 3.92, ["Ride"] = 46.7, ["Fly|Ride"] = 61.79, ["Neon"] = 26.22, ["Neon|Ride"] = 111.56, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 154.23, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 370.13}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 997.5, ["Fly"] = 1414.88, ["Ride"] = 971.25, ["Fly|Ride"] = 1029, ["Neon"] = 3290.15, ["Neon|Ride"] = 3266.51, ["Neon|Fly|Ride"] = 2622.38, ["Mega"] = 15589.71, ["Mega|Ride"] = 16128, ["Mega|Fly|Ride"] = 12124.5}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 26.18, ["Ride"] = 59.07, ["Neon"] = 183.75, ["Neon|Fly|Ride"] = 710.4, ["Mega"] = 763.88, ["Mega|Ride"] = 669.38, ["Mega|Fly|Ride"] = 656.08}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 23.45, ["Neon"] = 9.18, ["Neon|Ride"] = 93.51, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 249.27, ["Mega|Ride"] = 255.66, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Neon"] = 3.49, ["Neon|Ride"] = 21.32, ["Mega"] = 31.5, ["Mega|Ride"] = 57.52}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 77.41, ["Ride"] = 156.19, ["Fly|Ride"] = 312.29, ["Neon|Ride"] = 424.96, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2413.42}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 3.91, ["Ride"] = 26.23, ["Neon"] = 17.05, ["Neon|Ride"] = 36.75, ["Mega"] = 131.01, ["Mega|Ride"] = 207.69, ["Mega|Fly|Ride"] = 467.69}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 86.6, ["Ride"] = 151.24, ["Fly|Ride"] = 262.5, ["Mega"] = 3017.44, ["Mega|Fly|Ride"] = 2145.03}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 8.53, ["Fly"] = 105, ["Ride"] = 52.5, ["Fly|Ride"] = 113.96, ["Neon"] = 28.75, ["Neon|Ride"] = 71.27, ["Mega"] = 210, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 405.71}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 223.1, ["Ride"] = 258.56, ["Fly|Ride"] = 274.25, ["Neon|Ride"] = 780.07, ["Neon|Fly|Ride"] = 953.24, ["Mega|Fly|Ride"] = 2871.75}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 2.1, ["Fly"] = 28.76, ["Ride"] = 21.31, ["Fly|Ride"] = 59.07, ["Neon"] = 23.63, ["Neon|Ride"] = 31.28, ["Neon|Fly|Ride"] = 71.37, ["Mega"] = 212.1, ["Mega|Ride"] = 249.32, ["Mega|Fly|Ride"] = 349.02}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.05, ["Fly"] = 21, ["Ride"] = 10.39, ["Fly|Ride"] = 32.82, ["Neon"] = 3.56, ["Neon|Fly"] = 28.77, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 31.58, ["Mega"] = 31.49, ["Mega|Ride"] = 70.65, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 1064.93, ["Fly"] = 1064.93, ["Ride"] = 994.65, ["Fly|Ride"] = 1187.08, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 27691.22, ["Mega|Fly|Ride"] = 28401.6}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.73, ["Fly"] = 980.19, ["Ride"] = 54.94, ["Neon"] = 27.57, ["Mega"] = 142.73, ["Mega|Ride"] = 204.47, ["Mega|Fly|Ride"] = 419.35}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 4.61, ["Fly"] = 35.44, ["Ride"] = 23.63, ["Fly|Ride"] = 131, ["Neon"] = 16.64, ["Neon|Fly"] = 127.82, ["Neon|Ride"] = 44.3, ["Neon|Fly|Ride"] = 117.73, ["Mega"] = 152.78, ["Mega|Ride"] = 142.73, ["Mega|Fly|Ride"] = 217.88}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 30.18, ["Fly"] = 38.19, ["Ride"] = 31.13, ["Fly|Ride"] = 77.2, ["Neon|Ride"] = 144.84, ["Neon|Fly|Ride"] = 170.62, ["Mega"] = 2130.11, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 11.27, ["Fly"] = 44.75, ["Ride"] = 17.07, ["Fly|Ride"] = 68.25, ["Neon"] = 60.75, ["Neon|Ride"] = 50.06, ["Neon|Fly|Ride"] = 140.35, ["Mega"] = 259.88, ["Mega|Ride"] = 327.15, ["Mega|Fly|Ride"] = 437.28}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 19.69, ["Ride"] = 50.85, ["Fly|Ride"] = 509.25, ["Neon"] = 75.63, ["Neon|Ride"] = 142.73, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 366.71, ["Mega|Ride"] = 361.07, ["Mega|Fly|Ride"] = 455.85}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.05, ["Ride"] = 98.44, ["Fly|Ride"] = 155.38, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 82.94, ["Mega"] = 14.02, ["Mega|Fly"] = 127.82, ["Mega|Ride"] = 111.56}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 26.09, ["Fly"] = 52.5, ["Ride"] = 28.74, ["Fly|Ride"] = 98.44, ["Neon"] = 241.78, ["Neon|Fly"] = 310.21, ["Neon|Ride"] = 170.46, ["Neon|Fly|Ride"] = 195.83, ["Mega"] = 3404.36, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 759.03, ["Ride"] = 10.5, ["Fly|Ride"] = 112.88, ["Neon"] = 39.32, ["Neon|Fly|Ride"] = 127.82, ["Mega"] = 656.25}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 36.22, ["Ride"] = 12.24, ["Fly|Ride"] = 68.25, ["Neon"] = 39.79, ["Neon|Fly"] = 63.92, ["Neon|Ride"] = 64.32, ["Mega"] = 852.06, ["Mega|Ride"] = 204.5, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 4.27, ["Ride"] = 61.69, ["Neon"] = 36.25, ["Neon|Ride"] = 78.75, ["Mega"] = 138.48, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 20.41, ["Fly"] = 262.49, ["Ride"] = 51.14, ["Fly|Ride"] = 511.18, ["Neon"] = 101.07, ["Neon|Ride"] = 98.36, ["Neon|Fly|Ride"] = 177.59, ["Mega|Ride"] = 568.76, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 18.36, ["Fly"] = 65.63, ["Neon"] = 8.88, ["Neon|Ride"] = 78.75, ["Mega"] = 58.68, ["Mega|Fly|Ride"] = 312.18}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 15.49, ["Neon|Fly|Ride"] = 206.63, ["Mega"] = 11.7, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 276.29}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.05, ["Ride"] = 20.24, ["Neon"] = 2.1, ["Neon|Ride"] = 14.44, ["Mega"] = 14.04, ["Mega|Ride"] = 43.73, ["Mega|Fly|Ride"] = 93.82}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 1492.33, ["Ride"] = 12.79, ["Fly|Ride"] = 59.07, ["Neon"] = 6.45, ["Neon|Fly"] = 142.73, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 105, ["Mega"] = 85.93, ["Mega|Fly"] = 156.69, ["Mega|Ride"] = 142.73, ["Mega|Fly|Ride"] = 142.73}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Fly|Ride"] = 5259.82, ["Neon"] = 142.7, ["Mega"] = 140.44, ["Mega|Ride"] = 113.97}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.05, ["Fly"] = 15.91, ["Ride"] = 11.78, ["Fly|Ride"] = 39.75, ["Neon"] = 19.05, ["Neon|Ride"] = 39.31, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 157.5, ["Mega|Ride"] = 185.34, ["Mega|Fly|Ride"] = 199.14}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 62.34, ["Fly|Ride"] = 394.02, ["Neon"] = 182.43, ["Neon|Ride"] = 284.39, ["Neon|Fly|Ride"] = 313.69, ["Mega"] = 911.7, ["Mega|Ride"] = 679.88, ["Mega|Fly|Ride"] = 852.77}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.05, ["Fly"] = 23.6, ["Ride"] = 11.82, ["Fly|Ride"] = 133.88, ["Neon"] = 2.1, ["Neon|Fly"] = 13.12, ["Neon|Ride"] = 14.22, ["Neon|Fly|Ride"] = 40.22, ["Mega"] = 15.86, ["Mega|Fly"] = 27.57, ["Mega|Ride"] = 42.35, ["Mega|Fly|Ride"] = 65.63}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 4.66, ["Fly"] = 32.61, ["Ride"] = 25.2, ["Fly|Ride"] = 72.17, ["Neon"] = 27.55, ["Neon|Fly"] = 55.13, ["Neon|Ride"] = 45.92, ["Neon|Fly|Ride"] = 103.56, ["Mega"] = 249.38, ["Mega|Ride"] = 325.87, ["Mega|Fly|Ride"] = 287.68}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 9.37, ["Fly"] = 21, ["Ride"] = 17.05, ["Fly|Ride"] = 56.63, ["Neon"] = 78.75, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 119.44, ["Mega"] = 455.85, ["Mega|Ride"] = 447.57, ["Mega|Fly|Ride"] = 404.73}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.05, ["Fly"] = 140.38, ["Ride"] = 39.38, ["Neon"] = 11.79, ["Neon|Ride"] = 67.11, ["Mega"] = 213.03, ["Mega|Ride"] = 183.75}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 23.41, ["Ride"] = 12.79, ["Fly|Ride"] = 35.32, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 46.82, ["Mega"] = 26.24, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 51.69, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 3.94, ["Ride"] = 27.57, ["Fly|Ride"] = 93.72, ["Neon"] = 10.33, ["Neon|Ride"] = 46.82, ["Neon|Fly|Ride"] = 213.03, ["Mega"] = 103.69, ["Mega|Fly"] = 735, ["Mega|Ride"] = 125.69, ["Mega|Fly|Ride"] = 260.5}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1006.99, ["Fly"] = 1068.38, ["Ride"] = 1049.88, ["Fly|Ride"] = 1101.69, ["Neon|Ride"] = 2755.3, ["Neon|Fly|Ride"] = 2336.25, ["Mega|Fly|Ride"] = 7398.57}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 42.62, ["Ride"] = 75.63, ["Fly|Ride"] = 190.32, ["Neon"] = 249.19, ["Neon|Ride"] = 284.39, ["Neon|Fly|Ride"] = 381.3, ["Mega"] = 1267.55, ["Mega|Ride"] = 1217.36, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.84, ["Ride"] = 71.24, ["Neon"] = 5.25, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 56.14, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 852.06}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 19.67, ["Ride"] = 36.72, ["Fly|Ride"] = 262.5, ["Neon"] = 131.24, ["Neon|Ride"] = 142.73, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 640.5, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 876.66}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.92, ["Ride"] = 17.54, ["Fly|Ride"] = 71.36, ["Neon"] = 62.99, ["Neon|Ride"] = 127.81, ["Neon|Fly|Ride"] = 156.69, ["Mega"] = 238.88, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 340.82}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 257.25, ["Fly"] = 935.63, ["Ride"] = 280.88, ["Fly|Ride"] = 338.42, ["Neon|Ride"] = 931.88, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 3905.08}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 22.32, ["Neon"] = 9.09, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 113.97, ["Mega|Fly"] = 284.39, ["Mega|Ride"] = 156.69}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.05, ["Neon"] = 14.44, ["Neon|Ride"] = 142.73, ["Mega"] = 318.46, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 15.81, ["Fly"] = 125.15, ["Ride"] = 106.5, ["Fly|Ride"] = 156.63, ["Neon"] = 128.89, ["Neon|Ride"] = 199.5, ["Neon|Fly|Ride"] = 426.04, ["Mega"] = 701.52, ["Mega|Ride"] = 580.79, ["Mega|Fly|Ride"] = 707.21}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 17.84, ["Fly|Ride"] = 140.59, ["Neon"] = 16, ["Neon|Ride"] = 63.16, ["Mega"] = 227.94, ["Mega|Ride"] = 467.69, ["Mega|Fly|Ride"] = 396.21}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 11.44, ["Fly|Ride"] = 22.31, ["Neon"] = 2.63, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 14.74, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 21.32, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 41.54, ["Mega|Fly|Ride"] = 95.86}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5381.24, ["Ride"] = 4984.88, ["Fly|Ride"] = 5236.88, ["Neon"] = 25561.13, ["Neon|Fly|Ride"] = 16406.25, ["Mega|Fly|Ride"] = 79520.63}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 5.24, ["Ride"] = 52.5, ["Neon"] = 77.74, ["Neon|Ride"] = 85.32, ["Mega"] = 228.24, ["Mega|Ride"] = 254.57, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 20.16, ["Fly|Ride"] = 42.3, ["Neon"] = 15.65, ["Neon|Ride"] = 22.03, ["Neon|Fly|Ride"] = 78.69, ["Mega"] = 142.73, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 170.1}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 406.88, ["Fly"] = 545.3, ["Ride"] = 446.25, ["Fly|Ride"] = 514.5, ["Neon"] = 3281.25, ["Neon|Ride"] = 1399.44, ["Neon|Fly|Ride"] = 1261.37, ["Mega|Fly|Ride"] = 5503.32}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 2.57, ["Ride"] = 52.5, ["Neon"] = 21, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 284.39, ["Mega"] = 105, ["Mega|Ride"] = 142.73, ["Mega|Fly|Ride"] = 582.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 3.29, ["Fly"] = 31.6, ["Ride"] = 28.17, ["Neon"] = 22.57, ["Neon|Ride"] = 140.6, ["Neon|Fly|Ride"] = 14201.35, ["Mega"] = 288.75, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1169.18}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Fly|Ride"] = 52.5, ["Neon"] = 6.18, ["Neon|Ride"] = 23.45, ["Mega"] = 51.14, ["Mega|Fly"] = 127.32, ["Mega|Ride"] = 78.56, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 587.34, ["Fly"] = 1463, ["Ride"] = 619.49, ["Fly|Ride"] = 645.11, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.92, ["Neon"] = 19.69, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 114.4, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 5.87, ["Fly"] = 236.25, ["Ride"] = 21, ["Fly|Ride"] = 131.25, ["Neon"] = 36.22, ["Neon|Ride"] = 91.59, ["Neon|Fly|Ride"] = 107.41, ["Mega"] = 198.18, ["Mega|Fly"] = 355.73, ["Mega|Ride"] = 194.24, ["Mega|Fly|Ride"] = 314.99}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 12.86, ["Fly|Ride"] = 36.75, ["Neon"] = 12.91, ["Neon|Ride"] = 26.7, ["Neon|Fly|Ride"] = 57.59, ["Mega"] = 137.82, ["Mega|Fly"] = 227.94, ["Mega|Ride"] = 142.73, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 18.36, ["Fly"] = 100.12, ["Ride"] = 42.56, ["Fly|Ride"] = 118.52, ["Neon"] = 115.5, ["Neon|Fly|Ride"] = 525, ["Mega"] = 391.13, ["Mega|Ride"] = 305.69, ["Mega|Fly|Ride"] = 526.32}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 3.56, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 318.08, ["Mega"] = 22.28, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 235.64}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 386.8, ["Ride"] = 416.07, ["Fly|Ride"] = 497.44, ["Neon"] = 2966.25, ["Neon|Fly|Ride"] = 1844.43, ["Mega|Ride"] = 9119.53, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 45.07, ["Neon"] = 4.87, ["Neon|Ride"] = 46.79, ["Neon|Fly|Ride"] = 148.5, ["Mega"] = 59.07, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 296.68}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 24.45, ["Neon"] = 2.61, ["Neon|Fly"] = 113.97, ["Neon|Ride"] = 51.19, ["Mega"] = 32.82, ["Mega|Ride"] = 156.69, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 31.6, ["Neon"] = 2.93, ["Neon|Ride"] = 59.06, ["Mega"] = 24.92, ["Mega|Fly"] = 142.73, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 225.81}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 106.51, ["Neon"] = 14.48, ["Mega|Ride"] = 122.5}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 28.44, ["Fly"] = 100.12, ["Ride"] = 61.79, ["Fly|Ride"] = 80.93, ["Neon"] = 82.1, ["Neon|Ride"] = 126, ["Neon|Fly|Ride"] = 265.41, ["Mega"] = 601.13, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 15.78, ["Ride"] = 66.09, ["Fly|Ride"] = 242.82, ["Neon"] = 85.32, ["Neon|Ride"] = 87.92, ["Neon|Fly|Ride"] = 199.14, ["Mega"] = 288.75, ["Mega|Ride"] = 318.94, ["Mega|Fly|Ride"] = 488.16}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.05, ["Fly"] = 34.64, ["Ride"] = 11.53, ["Fly|Ride"] = 26.25, ["Neon"] = 19.52, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 31.95, ["Neon|Fly|Ride"] = 68.17, ["Mega"] = 142.73, ["Mega|Ride"] = 221.55, ["Mega|Fly|Ride"] = 207.38}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 3.93, ["Ride"] = 64.32, ["Neon"] = 212.55, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 284.39, ["Mega|Fly|Ride"] = 420.92}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 19.67, ["Fly|Ride"] = 362.25, ["Neon"] = 7.69, ["Neon|Ride"] = 83.87, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 59.06, ["Mega|Fly"] = 118.23, ["Mega|Ride"] = 123.56, ["Mega|Fly|Ride"] = 312.18}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 14.32, ["Fly"] = 65.51, ["Ride"] = 17.19, ["Fly|Ride"] = 67.78, ["Neon"] = 170.42, ["Neon|Ride"] = 77.73, ["Neon|Fly|Ride"] = 183.2, ["Mega"] = 1050, ["Mega|Ride"] = 624.35, ["Mega|Fly|Ride"] = 529.61}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 37.09, ["Fly"] = 874.13, ["Ride"] = 66.93, ["Neon"] = 117.15, ["Mega"] = 400.47, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 45.81, ["Fly"] = 118.12, ["Ride"] = 59.01, ["Fly|Ride"] = 105, ["Neon"] = 262.5, ["Neon|Fly"] = 314.2, ["Neon|Ride"] = 268.98, ["Neon|Fly|Ride"] = 387.28, ["Mega|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 1418.65}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 48.57, ["Fly"] = 142.71, ["Ride"] = 93.19, ["Fly|Ride"] = 212.63, ["Neon"] = 156.03, ["Neon|Ride"] = 234.94, ["Mega"] = 731.71, ["Mega|Ride"] = 549.35, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 23.63, ["Ride"] = 46.8, ["Neon"] = 99.74, ["Neon|Ride"] = 252, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 1050, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 624.14}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 5.25, ["Fly"] = 55.12, ["Ride"] = 20.98, ["Fly|Ride"] = 70.35, ["Neon"] = 38.84, ["Neon|Fly"] = 420, ["Neon|Ride"] = 71.37, ["Neon|Fly|Ride"] = 259.89, ["Mega"] = 475.13, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.05, ["Fly"] = 13.13, ["Ride"] = 10.16, ["Fly|Ride"] = 32.82, ["Neon"] = 3.66, ["Neon|Ride"] = 19.19, ["Neon|Fly|Ride"] = 49.87, ["Mega"] = 30.17, ["Mega|Fly"] = 142.73, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 127.82}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1443.75}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 17.05, ["Ride"] = 59.07, ["Fly|Ride"] = 85.21, ["Neon"] = 64.32, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 412.19, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 624.35}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 55.55, ["Neon"] = 3.89, ["Neon|Ride"] = 59.56, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 23.63, ["Mega|Ride"] = 83.08, ["Mega|Fly|Ride"] = 109.92}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 21.04, ["Ride"] = 30.18, ["Fly|Ride"] = 118.02, ["Neon"] = 82.69, ["Neon|Fly"] = 157.5, ["Neon|Ride"] = 319.53, ["Neon|Fly|Ride"] = 453.73, ["Mega"] = 711.38, ["Mega|Ride"] = 582.75, ["Mega|Fly|Ride"] = 704.95}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.05, ["Neon"] = 2.63, ["Mega"] = 20.98, ["Mega|Ride"] = 142.73}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.82, ["Mega"] = 25.35, ["Mega|Ride"] = 83.93, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 95.51, ["Ride"] = 140.7, ["Neon"] = 497.39, ["Neon|Ride"] = 563.82, ["Neon|Fly|Ride"] = 674.9, ["Mega|Ride"] = 2115.75, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.05, ["Fly"] = 65.63, ["Ride"] = 16.53, ["Fly|Ride"] = 156.73, ["Neon"] = 7.87, ["Neon|Fly"] = 21.32, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 85.22, ["Mega"] = 78.83, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 23.67, ["Fly|Ride"] = 86.63, ["Neon"] = 3.92, ["Neon|Fly"] = 31.6, ["Neon|Ride"] = 28.35, ["Neon|Fly|Ride"] = 106.53, ["Mega"] = 30.18, ["Mega|Ride"] = 125.12, ["Mega|Fly|Ride"] = 101.19}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.6, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 30.72, ["Mega"] = 31.42, ["Mega|Ride"] = 74.42}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.05, ["Fly"] = 196.88, ["Ride"] = 78.38, ["Neon"] = 5.1, ["Neon|Ride"] = 65.63, ["Mega"] = 39.38, ["Mega|Ride"] = 66.05, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 24.86, ["Ride"] = 44.41, ["Fly|Ride"] = 624.54, ["Neon"] = 184.54, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 637.98, ["Mega"] = 1403.01, ["Mega|Ride"] = 992.63, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.61, ["Ride"] = 17.55, ["Neon"] = 24.51, ["Neon|Ride"] = 103.1, ["Neon|Fly|Ride"] = 213.03, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 314.2}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 566.55, ["Neon"] = 1312.5, ["Neon|Ride"] = 2130.11, ["Neon|Fly|Ride"] = 1360.12, ["Mega|Fly|Ride"] = 3726.19}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 68.65}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 42}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 28.77}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 19.69}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 40.69}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 97.53}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 3.92}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 3.72}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 196.88}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 20.88}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 42.6}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 6.3}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.16}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 196.88}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 2.1}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 4.93}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 6.54}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 12.78}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 11.59}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 590.55}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 710.32}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 10.48}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1353.19}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 131.24}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 4.85}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 11.44}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 25.67}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 40.69}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 13.11}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 9.17}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 14.31}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 5.2}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 15.99}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 26.25}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 20.96}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 3.94}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1365.32}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 92.65}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 467.81}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 6.57}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 4.87}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 133.87}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 142.44}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 8.53}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 19.69}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 709.25}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11693.62}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 26.25}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.93}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 18.36}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 3.73}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 157.5}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 15.75}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 10.5}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 17.75}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 4.87}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 656.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.1}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 13.13}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 112.22}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 112.18}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 13.06}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 71.35}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 23.63}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 63}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 21}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 22181.25}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 52.5}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 53.82}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 44.62}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 23.62}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 118.13}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 25.6}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 28.88}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 65.01}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 66.87}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 24.97}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 68.25}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 63.4}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 155.71}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 34.13}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 210}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 6.41}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.57}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 29.14}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 47.22}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 3.92}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.63}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1273.17}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 8.67}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 590.63}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 19.92}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.63}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 383.39}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 29.54}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 17.07}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 26.25}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 49.88}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 19.69}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 7.88}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 4.87}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 6.38}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 24.94}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.63}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.63}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.72}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 13.1}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 389.8}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 13.13}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 599.82}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 10.13}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 6.55}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 13.55}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 12.6}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 38.03}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 8.72}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 9.18}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 17.73}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 91.87}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 28.88}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.14}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 5.91}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.61}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 2.63}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 6.7}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.05}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.05}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.51}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.05}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 5.96}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.05}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.29}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 3.87}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 4.39}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 5775}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 13.1}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 4.5}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 6.12}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 28.88}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.05}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 3.39}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 10.13}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 4.41}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.05}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 2.45}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.05}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 40.39}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 4.99}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 2.2}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.44}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4439.64}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.05}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.49}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 23.6}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.93}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 65.63}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.6}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 2.47}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 80.76}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 105}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 4.87}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.05}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 6.55}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 21}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 3.52}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.05}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.05}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 7.23}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.28}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.82}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.05}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.05}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.37}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 3.51}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.05}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 2.61}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 4.27}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 24.34}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.05}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 5.84}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 341.24}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 54.73}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 997.5}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.05}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 10.5}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 1.74}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.93}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.05}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 11.82}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 7.45}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.51}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 19.03}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 14.59}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.61}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 4.73}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 7.65}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 14.41}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.37}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.05}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 15.31}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 17.05}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.94}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.05}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 2.1}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 23.29}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.05}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.05}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 3.08}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 14.32}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 21.17}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 32.81}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 93.12}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 4.14}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 3.92}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 8.53}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 6.4}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.05}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 11.31}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 68.72}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.05}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.05}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 98.44}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1102.5}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 4.67}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 167.99}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 3.28}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.05}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 35.44}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.49}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.05}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 42.6}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 6.23}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.87}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.05}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.05}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 6.22}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.44}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 36.64}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.16}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 45.93}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 3.92}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.29}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 59.07}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 87.87}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.05}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 50.16}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 7.88}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 41.99}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 45.91}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.05}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 19.11}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 72.45}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 313.03}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 32.81}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 126.4}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.86}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 4.64}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 9.17}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 12.91}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 20.08}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 4.38}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 3.93}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 6.56}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 12.85}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 6.23}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 2.05}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 154.88}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 58.51}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 37.76}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 5.25}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 49.35}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 41.98}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 36.23}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1647.19}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 23.63}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 6.25}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 23.82}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 282.97}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 14.41}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 11.79}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.07}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 222.5}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 64.32}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 52.45}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 6.17}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 73.21}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 101.43}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.05}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 49.73}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1102.5}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 199.5}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 6.24}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1378.13}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 707.44}},
    ["rbxassetid://8604215904"] = {name = "RGB Reward Box", prices = {["default"] = 2.05}},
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