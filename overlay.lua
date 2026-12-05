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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 654.94, ["Fly"] = 995.6, ["Ride"] = 773.07, ["Fly|Ride"] = 826.12, ["Neon"] = 5250, ["Neon|Ride"] = 2842.89, ["Neon|Fly|Ride"] = 2625, ["Mega|Fly|Ride"] = 9171.69}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 354.32, ["Fly"] = 505.93, ["Ride"] = 423.36, ["Fly|Ride"] = 406.88, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 2361.19}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 7106.44, ["Ride"] = 5865.57, ["Fly|Ride"] = 5512.5, ["Neon"] = 26293.61, ["Neon|Fly|Ride"] = 23167.2, ["Mega|Fly|Ride"] = 63964.23}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 131.25, ["Ride"] = 183.75, ["Fly|Ride"] = 262.5, ["Neon"] = 1065.95, ["Neon|Ride"] = 990.84, ["Neon|Fly|Ride"] = 1137.51, ["Mega|Fly|Ride"] = 6218.62}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 523.68, ["Fly"] = 668.36, ["Ride"] = 445.82, ["Fly|Ride"] = 525, ["Neon|Ride"] = 2136.17, ["Neon|Fly|Ride"] = 1404.38, ["Mega|Fly|Ride"] = 4718.44}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.87, ["Ride"] = 41.58, ["Fly|Ride"] = 100.22, ["Neon"] = 33.06, ["Neon|Ride"] = 139.9, ["Neon|Fly|Ride"] = 284.65, ["Mega"] = 213.23, ["Mega|Ride"] = 217.47, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.1, ["Fly"] = 30.19, ["Ride"] = 21, ["Fly|Ride"] = 52.5, ["Neon"] = 15.75, ["Neon|Fly"] = 92.76, ["Neon|Ride"] = 32.81, ["Neon|Fly|Ride"] = 102.82, ["Mega"] = 122.24, ["Mega|Fly"] = 236.25, ["Mega|Ride"] = 142.91, ["Mega|Fly|Ride"] = 225.54}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 100.14, ["Ride"] = 124.74, ["Fly|Ride"] = 165.23, ["Neon"] = 566.03, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 1865.37, ["Mega|Ride"] = 1918.94, ["Mega|Fly|Ride"] = 1515.62}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 23.63, ["Fly"] = 105.82, ["Ride"] = 42, ["Fly|Ride"] = 90.92, ["Neon"] = 212.63, ["Neon|Ride"] = 182.44, ["Neon|Fly|Ride"] = 200.44, ["Mega"] = 2100, ["Mega|Ride"] = 637.52, ["Mega|Fly|Ride"] = 670.3}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 13.1, ["Fly"] = 40.52, ["Ride"] = 27.53, ["Fly|Ride"] = 60.77, ["Neon"] = 132.9, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 142.87, ["Mega|Ride"] = 710.01, ["Mega|Fly|Ride"] = 517.37}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 22.32, ["Fly"] = 58.95, ["Ride"] = 45.91, ["Fly|Ride"] = 78.75, ["Neon"] = 262.5, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 167.84, ["Mega|Ride"] = 947.76, ["Mega|Fly|Ride"] = 912.19}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 60.05}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 257.25, ["Fly"] = 412.68, ["Ride"] = 262.5, ["Fly|Ride"] = 339.26, ["Neon|Ride"] = 951.97, ["Neon|Fly|Ride"] = 938.44, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 104.99, ["Fly"] = 148.19, ["Ride"] = 89.25, ["Fly|Ride"] = 127.94, ["Neon"] = 1421.99, ["Neon|Fly|Ride"] = 509.25, ["Mega|Fly|Ride"] = 2061.8}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 53.64, ["Fly|Ride"] = 92.76, ["Neon"] = 17.05, ["Neon|Ride"] = 57.59, ["Neon|Fly|Ride"] = 81.03, ["Mega"] = 140.05, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 425.38}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 123.38, ["Fly"] = 123.38, ["Ride"] = 115.21, ["Fly|Ride"] = 173.25, ["Neon"] = 625.72, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 355.68, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 21.74, ["Ride"] = 15.18, ["Fly|Ride"] = 36.75, ["Neon"] = 24.05, ["Neon|Fly"] = 106.61, ["Neon|Ride"] = 50.12, ["Neon|Fly|Ride"] = 114.09, ["Mega"] = 142.87, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 31.35, ["Fly"] = 140.44, ["Ride"] = 59.21, ["Fly|Ride"] = 104.74, ["Neon"] = 142.73, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 267.61, ["Mega"] = 1052.77, ["Mega|Ride"] = 673.39, ["Mega|Fly|Ride"] = 902.2}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 36.41}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 54.38, ["Ride"] = 170.57, ["Fly|Ride"] = 291.38, ["Neon"] = 399.84, ["Neon|Ride"] = 493.55, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 1598.05, ["Mega|Fly|Ride"] = 3109.32}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 6.76, ["Fly"] = 42.66, ["Ride"] = 23.62, ["Fly|Ride"] = 142.86, ["Neon"] = 62.97, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 60.77, ["Neon|Fly|Ride"] = 127.37, ["Mega"] = 2358.16, ["Mega|Ride"] = 469.09, ["Mega|Fly|Ride"] = 622.57}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 27.99, ["Fly"] = 99.75, ["Ride"] = 49.8, ["Fly|Ride"] = 90.57, ["Neon"] = 231.27, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 234.94, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 798}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 41.3, ["Ride"] = 65.54, ["Fly|Ride"] = 124.2, ["Neon"] = 210, ["Neon|Ride"] = 426.39, ["Neon|Fly|Ride"] = 204.11, ["Mega"] = 1671.94, ["Mega|Ride"] = 1060.75, ["Mega|Fly|Ride"] = 1278.38}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 42.66, ["Ride"] = 31.4, ["Fly|Ride"] = 57.58, ["Neon"] = 171.4, ["Neon|Ride"] = 235.59, ["Neon|Fly|Ride"] = 284.65, ["Mega"] = 711.09, ["Mega|Ride"] = 752.57, ["Mega|Fly|Ride"] = 639.64}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 26.25, ["Ride"] = 39.38, ["Fly|Ride"] = 72.19, ["Neon"] = 317.63, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 1137.51, ["Mega|Ride"] = 3198.23, ["Mega|Fly|Ride"] = 1305.76}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.94, ["Fly"] = 14.43, ["Ride"] = 16.37, ["Fly|Ride"] = 39.62, ["Neon"] = 27.43, ["Neon|Fly"] = 46.61, ["Neon|Ride"] = 28.76, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 113.5, ["Mega|Fly"] = 28460.58, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 206.38}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 236.25, ["Ride"] = 293.15, ["Fly|Ride"] = 367.19, ["Neon|Ride"] = 1243.82, ["Neon|Fly|Ride"] = 1416.19, ["Mega"] = 10518.93, ["Mega|Fly|Ride"] = 5325.04}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 11.6, ["Ride"] = 28.71, ["Fly|Ride"] = 136.45, ["Neon"] = 241.98, ["Neon|Ride"] = 139.9, ["Mega"] = 711.09, ["Mega|Fly|Ride"] = 639.65}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 4.56, ["Fly"] = 31.39, ["Ride"] = 13.13, ["Fly|Ride"] = 38.29, ["Neon"] = 33.06, ["Neon|Fly"] = 89.25, ["Neon|Ride"] = 33.79, ["Neon|Fly|Ride"] = 91.24, ["Mega"] = 327.3, ["Mega|Fly"] = 349.77, ["Mega|Ride"] = 284.65, ["Mega|Fly|Ride"] = 296.02}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 78.68, ["Fly"] = 72.19, ["Ride"] = 104.48, ["Fly|Ride"] = 118.13, ["Neon"] = 249.38, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 262.37, ["Mega"] = 1294.22, ["Mega|Ride"] = 3090.33, ["Mega|Fly|Ride"] = 1249.44}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 12.74, ["Ride"] = 27.56, ["Fly|Ride"] = 115.39, ["Neon"] = 74.63, ["Neon|Ride"] = 92.69, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 497.87}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 183.74, ["Fly"] = 245.44, ["Ride"] = 216.57, ["Fly|Ride"] = 265.13, ["Neon"] = 777.54, ["Neon|Ride"] = 639.59, ["Neon|Fly|Ride"] = 707.88, ["Mega"] = 6396.44, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 28.85}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.93, ["Fly"] = 18.38, ["Ride"] = 24.94, ["Fly|Ride"] = 45.85, ["Neon"] = 20.98, ["Neon|Fly"] = 77.37, ["Neon|Ride"] = 28.38, ["Neon|Fly|Ride"] = 213.23, ["Mega"] = 157.4, ["Mega|Fly"] = 224.33, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 393.75, ["Ride"] = 456.75, ["Fly|Ride"] = 498.75, ["Neon"] = 2131.9, ["Neon|Ride"] = 2413.3, ["Neon|Fly|Ride"] = 1942.5, ["Mega"] = 12366.43, ["Mega|Ride"] = 52462.93, ["Mega|Fly|Ride"] = 9451.5}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 6.51, ["Ride"] = 26.23, ["Fly|Ride"] = 70.88, ["Neon"] = 36.26, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 42.39, ["Neon|Fly|Ride"] = 210, ["Mega"] = 526.32, ["Mega|Fly"] = 1088.91, ["Mega|Ride"] = 527.72, ["Mega|Fly|Ride"] = 668.36}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 78.75, ["Ride"] = 98.44, ["Fly|Ride"] = 156.12, ["Neon"] = 697.15, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 673.31, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2485.3}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 32.11}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 17.49, ["Ride"] = 40.69, ["Fly|Ride"] = 105, ["Neon"] = 155.35, ["Neon|Ride"] = 249.44, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 554.37, ["Mega|Ride"] = 622.57, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 129.94, ["Ride"] = 170.63, ["Fly|Ride"] = 233.16, ["Neon"] = 562.93, ["Neon|Ride"] = 446.25, ["Neon|Fly|Ride"] = 622.57, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 98.44, ["Fly"] = 185.52, ["Ride"] = 136.5, ["Fly|Ride"] = 212.78, ["Neon"] = 393.74, ["Neon|Ride"] = 307.85, ["Neon|Fly|Ride"] = 361.59, ["Mega"] = 1705.72, ["Mega|Ride"] = 1748.37, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 44.88}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 39.38, ["Fly"] = 57.31, ["Ride"] = 45.63, ["Fly|Ride"] = 59.07, ["Neon"] = 383.75, ["Neon|Ride"] = 356.04, ["Neon|Fly|Ride"] = 294, ["Mega"] = 4264.3, ["Mega|Fly|Ride"] = 1216.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.93, ["Fly"] = 100.22, ["Ride"] = 24.94, ["Fly|Ride"] = 131.25, ["Neon"] = 22.28, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 228.16, ["Mega"] = 124.69, ["Mega|Fly"] = 381.24, ["Mega|Ride"] = 288.91, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 339.56, ["Fly"] = 288.73, ["Ride"] = 297.93, ["Fly|Ride"] = 308.13, ["Neon|Fly"] = 1065.95, ["Neon|Ride"] = 1227.28, ["Neon|Fly|Ride"] = 1044.6, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 49.66, ["Fly"] = 78.48, ["Ride"] = 51.19, ["Fly|Ride"] = 124.13, ["Neon"] = 229.68, ["Neon|Fly"] = 223.13, ["Neon|Ride"] = 296.09, ["Neon|Fly|Ride"] = 356.08, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 3497.54, ["Ride"] = 3150, ["Fly|Ride"] = 3084.38, ["Neon"] = 15543.49, ["Neon|Fly|Ride"] = 13324.83}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 25.99, ["Fly"] = 57.23, ["Ride"] = 50.93, ["Fly|Ride"] = 106.32, ["Neon"] = 216.61, ["Neon|Ride"] = 213.21, ["Neon|Fly|Ride"] = 349.69, ["Mega"] = 1918.94, ["Mega|Ride"] = 1038.36, ["Mega|Fly|Ride"] = 916.13}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 80.95, ["Ride"] = 90.57, ["Fly|Ride"] = 91.88, ["Neon"] = 309.22, ["Neon|Ride"] = 298.48, ["Neon|Fly|Ride"] = 529.31, ["Mega"] = 6396.44, ["Mega|Ride"] = 1865.37, ["Mega|Fly|Ride"] = 1865.37}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 22.14, ["Fly"] = 52.49, ["Ride"] = 42.63, ["Fly|Ride"] = 91.88, ["Neon"] = 124.69, ["Neon|Ride"] = 136.45, ["Neon|Fly|Ride"] = 198.98, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 589.46}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 8.65}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 42.53, ["Ride"] = 42, ["Fly|Ride"] = 105, ["Neon"] = 196.88, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 279.33, ["Mega|Fly|Ride"] = 1710.3}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 32.82}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 225.75, ["Ride"] = 242.49, ["Fly|Ride"] = 341.24, ["Mega|Fly|Ride"] = 6396.44}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 721.88, ["Ride"] = 597.19, ["Fly|Ride"] = 590.63, ["Neon|Ride"] = 2842.89, ["Neon|Fly|Ride"] = 2275.01, ["Mega"] = 10660.72, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 3.94}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 19.11, ["Fly"] = 39.32, ["Ride"] = 33.23, ["Fly|Ride"] = 60.38, ["Neon"] = 187.92, ["Neon|Fly"] = 284.62, ["Neon|Ride"] = 142.85, ["Neon|Fly|Ride"] = 173.24, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 13.13}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4593.74, ["Fly"] = 6395.67, ["Ride"] = 5389.13, ["Fly|Ride"] = 4410, ["Neon|Fly|Ride"] = 9948.74, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 8.22, ["Fly"] = 25.92, ["Ride"] = 21, ["Fly|Ride"] = 63.03, ["Neon"] = 57.29, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 105, ["Mega"] = 424.31, ["Mega|Ride"] = 497.7, ["Mega|Fly|Ride"] = 404.25}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 9.17, ["Fly"] = 79.96, ["Ride"] = 23.55, ["Fly|Ride"] = 39.38, ["Neon"] = 66.1, ["Neon|Ride"] = 69.69, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 311.29, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 622.57}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 142.87, ["Fly"] = 131.25, ["Ride"] = 128.61, ["Fly|Ride"] = 164.17, ["Neon|Fly|Ride"] = 583.16}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 9.19, ["Ride"] = 37.32, ["Fly|Ride"] = 142.86, ["Neon"] = 100.01, ["Neon|Ride"] = 166.41, ["Neon|Fly|Ride"] = 132.49, ["Mega"] = 1137.51, ["Mega|Ride"] = 527.58, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1610.94, ["Fly"] = 2165.63, ["Ride"] = 2006.53, ["Fly|Ride"] = 1559.25, ["Neon|Ride"] = 5401.14, ["Neon|Fly|Ride"] = 3346.88, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 27680.63, ["Ride"] = 24806.25, ["Fly|Ride"] = 20868.75, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 76125, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 199000.17}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 17.07, ["Fly"] = 393.75, ["Ride"] = 42.66, ["Fly|Ride"] = 100.22, ["Neon"] = 113.25, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 225.75, ["Mega"] = 1137.51, ["Mega|Ride"] = 745.19, ["Mega|Fly|Ride"] = 1023.75}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 68.23, ["Ride"] = 26.24, ["Fly|Ride"] = 137.57, ["Neon"] = 15.64, ["Neon|Fly"] = 56.43, ["Neon|Ride"] = 36.26, ["Neon|Fly|Ride"] = 108.23, ["Mega"] = 105, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 165.38, ["Mega|Fly|Ride"] = 238.88}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 19.56}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 3.94, ["Fly"] = 52.5, ["Ride"] = 24.92, ["Fly|Ride"] = 63, ["Neon"] = 44.21, ["Neon|Ride"] = 106.18, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 229.69, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 389.41}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 708.75, ["Ride"] = 700.77, ["Fly|Ride"] = 689.32, ["Neon"] = 3806.25, ["Neon|Fly|Ride"] = 2493.75, ["Mega"] = 11371.79, ["Mega|Fly|Ride"] = 10477.36}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1233.75, ["Ride"] = 1069.93, ["Fly|Ride"] = 1161.57, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 13490.07}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 23.55, ["Fly"] = 74.63, ["Ride"] = 42, ["Fly|Ride"] = 88.49, ["Neon"] = 59.07, ["Neon|Ride"] = 114.21, ["Neon|Fly|Ride"] = 271.83, ["Mega"] = 1243.96, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 26.25}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 47.25, ["Fly"] = 67.34, ["Ride"] = 65.21, ["Fly|Ride"] = 118.13, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 341.15, ["Mega|Fly|Ride"] = 1417.89}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 67.78, ["Fly"] = 213.23, ["Ride"] = 73.5, ["Fly|Ride"] = 169.15, ["Neon"] = 336, ["Neon|Ride"] = 466.3, ["Neon|Fly|Ride"] = 777.53, ["Mega"] = 2148.38, ["Mega|Ride"] = 1705.72, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 15.75, ["Fly|Ride"] = 38.04, ["Neon"] = 39.38, ["Neon|Fly"] = 311.26, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 283.59, ["Mega|Ride"] = 357.93, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 64.32, ["Fly"] = 90.64, ["Ride"] = 71.32, ["Fly|Ride"] = 97.26, ["Neon"] = 1137.38, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 257.25, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Fly"] = 36.75, ["Ride"] = 28.64, ["Fly|Ride"] = 92.76, ["Neon"] = 20.98, ["Neon|Ride"] = 74.82, ["Neon|Fly|Ride"] = 569.02, ["Mega"] = 116.51, ["Mega|Fly"] = 1137.51, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 833.26}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.68, ["Fly"] = 31.49, ["Ride"] = 28.44, ["Fly|Ride"] = 74.63, ["Neon"] = 52.5, ["Neon|Ride"] = 138.58, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 631.14}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 28.48, ["Ride"] = 112.88, ["Fly|Ride"] = 115.14, ["Neon"] = 211.32, ["Neon|Ride"] = 284.61, ["Neon|Fly|Ride"] = 567.16, ["Mega|Fly|Ride"] = 708.01}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 17.46, ["Fly"] = 31.71, ["Ride"] = 37.34, ["Fly|Ride"] = 52.01, ["Neon"] = 103.69, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 1066.09, ["Mega|Ride"] = 463.81, ["Mega|Fly|Ride"] = 456.3}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 4593.75, ["Ride"] = 4593.75, ["Fly|Ride"] = 4555.08, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 19687.5}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 209.99, ["Fly"] = 237.57, ["Ride"] = 183.75, ["Fly|Ride"] = 247.15, ["Neon"] = 525, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 573.57, ["Mega|Fly|Ride"] = 1831.38}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 20.9, ["Fly"] = 67.17, ["Ride"] = 39.34, ["Fly|Ride"] = 91.27, ["Neon"] = 51.19, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 66.94, ["Neon|Fly|Ride"] = 158.51, ["Mega"] = 229.69, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 408.12}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 85.3, ["Neon"] = 22.32, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 52.5, ["Mega"] = 141.75}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 23.34, ["Fly"] = 121.27, ["Ride"] = 56.44, ["Fly|Ride"] = 109.59, ["Neon"] = 116.82, ["Neon|Fly"] = 334.58, ["Neon|Ride"] = 124.4, ["Neon|Fly|Ride"] = 261.14, ["Mega"] = 320.77, ["Mega|Ride"] = 397.22, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 14213.29, ["Fly|Ride"] = 10893.75, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 127.3, ["Ride"] = 131.24, ["Fly|Ride"] = 199.35, ["Neon"] = 1398.87, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 875, ["Mega"] = 2985.01, ["Mega|Fly|Ride"] = 4663.39}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 41.99, ["Fly"] = 459.38, ["Ride"] = 49.76, ["Fly|Ride"] = 100.31, ["Neon|Fly"] = 466.3, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 5.25, ["Ride"] = 21, ["Fly|Ride"] = 71.31, ["Neon"] = 62.93, ["Neon|Ride"] = 82.57, ["Neon|Fly|Ride"] = 99.46, ["Mega"] = 369.94, ["Mega|Ride"] = 284.45, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 328.01, ["Fly"] = 852.5, ["Ride"] = 364.88, ["Fly|Ride"] = 433.13, ["Neon"] = 1312.5, ["Neon|Ride"] = 1115.63, ["Neon|Fly|Ride"] = 1323.56, ["Mega"] = 4233.39, ["Mega|Fly|Ride"] = 5117.89}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 4.87, ["Fly"] = 57.75, ["Ride"] = 33.47, ["Fly|Ride"] = 78.75, ["Neon"] = 32.17, ["Neon|Ride"] = 111.92, ["Mega"] = 105.05, ["Mega|Fly"] = 278.37, ["Mega|Ride"] = 186.21, ["Mega|Fly|Ride"] = 359.04}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 101.06, ["Fly"] = 97.1, ["Ride"] = 100.93, ["Fly|Ride"] = 183.75, ["Neon"] = 426.39, ["Neon|Ride"] = 356.65, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 2177.81, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 7.46, ["Fly"] = 14.44, ["Ride"] = 15.85, ["Fly|Ride"] = 34.04, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 77.12, ["Mega"] = 2558.58, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 8.71}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 59.37, ["Ride"] = 97.02, ["Fly|Ride"] = 525, ["Neon"] = 426.39, ["Neon|Fly"] = 1705.52, ["Neon|Ride"] = 311.26, ["Neon|Fly|Ride"] = 569.29, ["Mega|Ride"] = 1470.13, ["Mega|Fly|Ride"] = 1538.94}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.71, ["Ride"] = 23.68, ["Fly|Ride"] = 85.3, ["Neon"] = 59.64, ["Neon|Ride"] = 58.97, ["Neon|Fly|Ride"] = 214.53, ["Mega"] = 392.33, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 472.03}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 22.03}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 18.38, ["Fly"] = 210, ["Ride"] = 44.31, ["Fly|Ride"] = 139.9, ["Neon"] = 202.84, ["Neon|Ride"] = 156.22, ["Neon|Fly|Ride"] = 200.44, ["Mega"] = 1543.5, ["Mega|Ride"] = 711.09, ["Mega|Fly|Ride"] = 597.18}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.82, ["Ride"] = 31.49, ["Neon"] = 19.69, ["Neon|Ride"] = 142.86, ["Neon|Fly|Ride"] = 213.23, ["Mega"] = 108.94, ["Mega|Ride"] = 254.81, ["Mega|Fly|Ride"] = 396.38}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 13.73, ["Ride"] = 26.25, ["Fly|Ride"] = 76.39, ["Neon"] = 50.03, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 311.29, ["Mega"] = 701.5, ["Mega|Ride"] = 622.57, ["Mega|Fly|Ride"] = 468.57}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 216.57, ["Ride"] = 288.74, ["Fly|Ride"] = 321.48, ["Neon|Fly|Ride"] = 1385.91, ["Mega"] = 6396.44, ["Mega|Fly|Ride"] = 8955.01}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 26.24, ["Ride"] = 23.63, ["Fly|Ride"] = 129.51, ["Neon"] = 253.32, ["Neon|Ride"] = 183.72, ["Mega"] = 851.81, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 43.72, ["Ride"] = 60.38, ["Fly|Ride"] = 94.5, ["Neon"] = 323.5, ["Neon|Fly"] = 199.35, ["Neon|Ride"] = 209.84, ["Neon|Fly|Ride"] = 183.75, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 769.48}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 21.33, ["Ride"] = 65.63, ["Fly|Ride"] = 132.57, ["Neon"] = 106.32, ["Neon|Ride"] = 142.86, ["Neon|Fly|Ride"] = 233.19, ["Mega"] = 363.46, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 9950.72, ["Ride"] = 11089.32, ["Fly|Ride"] = 7560, ["Neon|Fly|Ride"] = 13429.5, ["Mega|Fly|Ride"] = 47250}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1652.02, ["Fly"] = 2331.71, ["Ride"] = 1560.02, ["Fly|Ride"] = 1420.99, ["Neon"] = 5751.59, ["Neon|Fly|Ride"] = 3278.52, ["Mega|Fly|Ride"] = 15277.26}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 334.69, ["Ride"] = 262.5, ["Fly|Ride"] = 498.75, ["Neon"] = 1420.58, ["Neon|Ride"] = 1065.95, ["Neon|Fly|Ride"] = 1362.45, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6112.85}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 10.49, ["Fly"] = 22.02, ["Ride"] = 22.73, ["Fly|Ride"] = 39.38, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 197.4, ["Mega|Fly|Ride"] = 569.29}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 4.85, ["Ride"] = 21, ["Fly|Ride"] = 147.12, ["Neon"] = 19.3, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 199.37, ["Mega"] = 130.01, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 25.41, ["Fly"] = 31.47, ["Ride"] = 28.87, ["Fly|Ride"] = 72.81, ["Neon"] = 142.86, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 162.53, ["Mega|Fly|Ride"] = 523.26}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Ride"] = 14.85, ["Fly|Ride"] = 26.25, ["Neon"] = 18.38, ["Neon|Fly"] = 57.58, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 84, ["Mega"] = 166.31, ["Mega|Ride"] = 233.19, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 262.5, ["Fly"] = 317.62, ["Ride"] = 254.63, ["Fly|Ride"] = 315, ["Neon|Ride"] = 699.44, ["Neon|Fly|Ride"] = 905.63, ["Mega"] = 4975.37, ["Mega|Fly|Ride"] = 4407.15}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 17.07, ["Fly"] = 32.82, ["Ride"] = 29.07, ["Fly|Ride"] = 59.07, ["Neon"] = 164.17, ["Neon|Ride"] = 82.55, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 838.69}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 7.8, ["Fly"] = 21.33, ["Ride"] = 15.75, ["Fly|Ride"] = 32.66, ["Neon|Fly"] = 113.25, ["Neon|Ride"] = 100.22, ["Neon|Fly|Ride"] = 137.58, ["Mega"] = 1575, ["Mega|Ride"] = 540.51, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 656.25, ["Ride"] = 484.32, ["Fly|Ride"] = 531.92, ["Neon|Ride"] = 2189.2, ["Mega|Ride"] = 17566.92, ["Mega|Fly|Ride"] = 7381.48}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1155, ["Ride"] = 1279.15, ["Fly|Ride"] = 1370.25, ["Neon"] = 4988.63, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 12600}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 51.19, ["Fly"] = 100.23, ["Ride"] = 59.53, ["Fly|Ride"] = 78.75, ["Neon"] = 507.4, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 311.29, ["Mega|Fly|Ride"] = 1399.04}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 150.94, ["Fly"] = 241.97, ["Ride"] = 159.97, ["Fly|Ride"] = 208.58, ["Neon"] = 587.2, ["Neon|Fly"] = 746.06, ["Neon|Ride"] = 622.5, ["Neon|Fly|Ride"] = 615.34, ["Mega|Fly|Ride"] = 3253.67}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 22.98, ["Ride"] = 50.12, ["Fly|Ride"] = 233.16, ["Neon"] = 284.61, ["Neon|Ride"] = 212.15, ["Mega|Ride"] = 932.7, ["Mega|Fly|Ride"] = 995.73}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 105, ["Ride"] = 127.32, ["Fly|Ride"] = 597.19, ["Neon"] = 1038.24, ["Neon|Fly|Ride"] = 1038.36}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Ride"] = 1394.14, ["Fly|Ride"] = 1601.25, ["Mega|Fly|Ride"] = 31401.98}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 53.32, ["Ride"] = 59.07, ["Fly|Ride"] = 270.77, ["Neon"] = 284.81, ["Neon|Ride"] = 319.8, ["Neon|Fly|Ride"] = 531.99, ["Mega"] = 1991.43, ["Mega|Ride"] = 2345.37, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 514.5, ["Fly"] = 675.94, ["Ride"] = 590.63, ["Fly|Ride"] = 568.32, ["Neon|Ride"] = 1555.07, ["Neon|Fly|Ride"] = 1109.07, ["Mega|Fly|Ride"] = 2884.88}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 30.56, ["Fly"] = 49.04, ["Ride"] = 37.14, ["Fly|Ride"] = 88.36, ["Neon"] = 213.21, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 267.75, ["Mega|Fly|Ride"] = 850.75}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 19.43, ["Ride"] = 17.07, ["Fly|Ride"] = 36.15, ["Neon"] = 15.1, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 65.58, ["Mega"] = 126.73, ["Mega|Ride"] = 162.33, ["Mega|Fly|Ride"] = 246.37}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 52.5, ["Ride"] = 56.44, ["Fly|Ride"] = 252, ["Neon"] = 598.5, ["Neon|Ride"] = 780.28, ["Neon|Fly|Ride"] = 851.81, ["Mega"] = 1399.04, ["Mega|Fly|Ride"] = 1065.02}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 477.43, ["Fly"] = 569.29, ["Ride"] = 472.5, ["Fly|Ride"] = 498.75, ["Neon|Ride"] = 1778, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 6251.45}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 482.87, ["Ride"] = 553.88, ["Fly|Ride"] = 711, ["Neon"] = 3554.94, ["Neon|Fly|Ride"] = 2843.23, ["Mega|Fly|Ride"] = 9950.72}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 6.56, ["Fly"] = 19.69, ["Ride"] = 20.47, ["Fly|Ride"] = 34.13, ["Neon"] = 100.22, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 131.25, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 7.39, ["Ride"] = 21.95, ["Fly|Ride"] = 32.82, ["Neon"] = 100.27, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 426.44, ["Mega"] = 711.09, ["Mega|Ride"] = 453.22, ["Mega|Fly|Ride"] = 477.75}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 17.14, ["Fly|Ride"] = 49.88, ["Neon"] = 14.44, ["Neon|Fly"] = 71.37, ["Neon|Ride"] = 35.6, ["Neon|Fly|Ride"] = 188.99, ["Mega"] = 109.78, ["Mega|Ride"] = 157.31, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 24.6, ["Fly"] = 55.44, ["Ride"] = 41.58, ["Fly|Ride"] = 85.32, ["Neon"] = 311.26, ["Neon|Ride"] = 191.63, ["Neon|Fly|Ride"] = 229.17, ["Mega|Fly|Ride"] = 777}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 26.17, ["Ride"] = 51.19, ["Fly|Ride"] = 622.5, ["Neon"] = 185.5, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 638.59, ["Mega"] = 1399.04, ["Mega|Ride"] = 992.53, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 9.19, ["Fly"] = 52.5, ["Ride"] = 27.56, ["Fly|Ride"] = 82.35, ["Neon"] = 70.88, ["Neon|Fly"] = 93.28, ["Neon|Ride"] = 62.92, ["Neon|Fly|Ride"] = 171.39, ["Mega"] = 426.44, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 423.95}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 26.22, ["Fly"] = 71.44, ["Ride"] = 33.9, ["Fly|Ride"] = 84, ["Neon"] = 249.47, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 232.32, ["Mega"] = 2100, ["Mega|Ride"] = 1212.49, ["Mega|Fly|Ride"] = 774.93}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16, ["Fly|Ride"] = 40.69, ["Neon"] = 14.44, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 249.47, ["Mega|Ride"] = 466.36, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 2.1, ["Fly"] = 57.58, ["Ride"] = 22.32, ["Fly|Ride"] = 42.66, ["Neon"] = 22.97, ["Neon|Fly"] = 156.22, ["Neon|Ride"] = 41.96, ["Neon|Fly|Ride"] = 144.37, ["Mega"] = 232.32, ["Mega|Fly"] = 1137.51, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 711.09}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 32.06, ["Fly"] = 39.37, ["Ride"] = 39.99, ["Fly|Ride"] = 78.75, ["Neon"] = 328.13, ["Neon|Ride"] = 213.39, ["Neon|Fly|Ride"] = 190.32, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1711.07, ["Fly"] = 1575, ["Ride"] = 1575, ["Fly|Ride"] = 1496.25, ["Neon"] = 4819.03, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Ride"] = 20694.89, ["Mega|Fly|Ride"] = 14003.07}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 405.57, ["Fly"] = 537.21, ["Ride"] = 367.5, ["Fly|Ride"] = 405.03, ["Neon"] = 3108.95, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 1704.94, ["Mega|Fly|Ride"] = 7460.25}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 222.87, ["Ride"] = 262.5, ["Fly|Ride"] = 367.5, ["Neon"] = 905.63, ["Neon|Ride"] = 840, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 3937.5}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 39.19}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 21.05, ["Fly"] = 65.63, ["Ride"] = 31.19, ["Fly|Ride"] = 109.59, ["Neon|Ride"] = 426.39, ["Neon|Fly|Ride"] = 418.98, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 29849.99, ["Fly"] = 20998.69, ["Ride"] = 34781.25, ["Fly|Ride"] = 15743.44, ["Neon|Fly|Ride"] = 35752.9, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 203.63, ["Fly"] = 223.13, ["Ride"] = 190.04, ["Fly|Ride"] = 236.25, ["Neon"] = 746.18, ["Neon|Fly"] = 1098.11, ["Neon|Ride"] = 593.25, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 3482.87, ["Mega|Ride"] = 3127.87, ["Mega|Fly|Ride"] = 2199.94}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 5250, ["Ride"] = 356.04, ["Neon|Fly|Ride"] = 1705.72}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 97.76, ["Fly"] = 426.44, ["Ride"] = 122.07, ["Fly|Ride"] = 199.28, ["Neon"] = 483.95, ["Neon|Ride"] = 314.9, ["Neon|Fly|Ride"] = 540.51, ["Mega"] = 1946.97, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 9.19, ["Fly"] = 57.59, ["Ride"] = 26.23, ["Fly|Ride"] = 85.3, ["Neon"] = 91.66, ["Neon|Ride"] = 108.21, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 622.13, ["Mega|Fly|Ride"] = 501.38}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3933.45, ["Ride"] = 3543.75, ["Fly|Ride"] = 3675, ["Neon|Ride"] = 13217.7, ["Neon|Fly|Ride"] = 9843.75}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 20.97, ["Fly"] = 56.44, ["Ride"] = 23.63, ["Fly|Ride"] = 46.88, ["Neon"] = 439.19, ["Neon|Ride"] = 186.54, ["Neon|Fly|Ride"] = 150.94, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 21.81, ["Fly"] = 142.87, ["Ride"] = 38.38, ["Fly|Ride"] = 94.5, ["Neon|Ride"] = 143.92, ["Neon|Fly|Ride"] = 426.44, ["Mega|Fly|Ride"] = 1398.87}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 507.94, ["Fly"] = 535.5, ["Ride"] = 519.3, ["Fly|Ride"] = 576.19, ["Neon"] = 1312.5, ["Neon|Ride"] = 1375.39, ["Neon|Fly|Ride"] = 1351.88, ["Mega|Ride"] = 5823.97, ["Mega|Fly|Ride"] = 5596.06}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 11.82, ["Fly"] = 23.14, ["Ride"] = 21.32, ["Fly|Ride"] = 39.35, ["Neon|Ride"] = 100.22, ["Neon|Fly|Ride"] = 104.71, ["Mega|Fly|Ride"] = 496.53}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 3.94, ["Ride"] = 49.04, ["Fly|Ride"] = 50.86, ["Neon"] = 75.7, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 157.5, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 65.46, ["Fly"] = 233.19, ["Ride"] = 124.67, ["Fly|Ride"] = 144.38, ["Neon"] = 652.81, ["Neon|Ride"] = 622.5, ["Neon|Fly|Ride"] = 577.5, ["Mega|Fly|Ride"] = 2125.76}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 15.73, ["Fly"] = 106.62, ["Ride"] = 49.87, ["Fly|Ride"] = 143.58, ["Neon"] = 86.34, ["Neon|Ride"] = 132.27, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 205.94, ["Mega|Fly"] = 523.69, ["Mega|Ride"] = 221.82, ["Mega|Fly|Ride"] = 334.69}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3412.5, ["Ride"] = 3591.65, ["Fly|Ride"] = 3543.75, ["Neon"] = 10659.44, ["Neon|Ride"] = 17098.54, ["Neon|Fly|Ride"] = 8006.25, ["Mega"] = 63964.23, ["Mega|Fly|Ride"] = 37311.41}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 31.48, ["Fly"] = 54.38, ["Ride"] = 44.63, ["Fly|Ride"] = 88.6, ["Neon"] = 190.32, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 311.76, ["Mega|Fly|Ride"] = 852.87}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7684.04, ["Fly"] = 6562.5, ["Ride"] = 7926.79, ["Fly|Ride"] = 6024.38, ["Neon|Fly|Ride"] = 13909.88, ["Mega|Fly|Ride"] = 41970.34}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.63, ["Fly"] = 16.85, ["Ride"] = 12.99, ["Fly|Ride"] = 28.8, ["Neon"] = 15.28, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 28.04, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 142.87, ["Mega|Ride"] = 164.19, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 15.65, ["Fly"] = 15.75, ["Ride"] = 19.69, ["Fly|Ride"] = 50.14, ["Neon"] = 142.86, ["Neon|Fly"] = 421.07, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 177.09, ["Mega|Ride"] = 1296.11, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 8.22, ["Ride"] = 27.72, ["Fly|Ride"] = 114.07, ["Neon"] = 65.63, ["Neon|Ride"] = 153.57, ["Neon|Fly|Ride"] = 190, ["Mega"] = 683.43, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 28.8, ["Fly"] = 112.27, ["Ride"] = 30.19, ["Fly|Ride"] = 78.75, ["Neon"] = 105, ["Neon|Ride"] = 163.22, ["Neon|Fly|Ride"] = 184.35, ["Mega"] = 735, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 9.19, ["Fly"] = 17.22, ["Ride"] = 18.84, ["Fly|Ride"] = 32.71, ["Neon"] = 116.59, ["Neon|Ride"] = 98.09, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 1138.57, ["Mega|Fly|Ride"] = 622.57}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7875}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 2623.69}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 17.07}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 182.24, ["Fly"] = 327.3, ["Ride"] = 301.88, ["Fly|Ride"] = 211.32, ["Neon|Ride"] = 1705.52, ["Neon|Fly|Ride"] = 1555.24}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 15.49, ["Fly"] = 132.2, ["Ride"] = 42, ["Fly|Ride"] = 98.44, ["Neon"] = 107.55, ["Neon|Ride"] = 85.3, ["Neon|Fly|Ride"] = 296.65, ["Mega"] = 520.26, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 6.57}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 2.63, ["Ride"] = 26.25, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 852.87}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2334.82}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 100.23, ["Ride"] = 142.91, ["Fly|Ride"] = 257.25, ["Neon"] = 706.13, ["Neon|Ride"] = 656.13, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1393.37}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 78.75, ["Ride"] = 108.94, ["Fly|Ride"] = 381.63, ["Neon"] = 392.44, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 810.23, ["Mega|Ride"] = 1137.51, ["Mega|Fly|Ride"] = 1108.72}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 165.47, ["Ride"] = 196.88, ["Fly|Ride"] = 244.41, ["Neon"] = 820.32, ["Neon|Ride"] = 735, ["Neon|Fly|Ride"] = 782.25, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 932.65, ["Fly"] = 2558.28, ["Ride"] = 1036.88, ["Fly|Ride"] = 1102.5, ["Neon"] = 5401.14, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 21321.42}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 14.3, ["Fly"] = 45.94, ["Ride"] = 32.82, ["Fly|Ride"] = 86.63, ["Neon"] = 118.33, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 156.27, ["Mega"] = 932.7, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 597.01}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 393.74, ["Fly"] = 2100, ["Ride"] = 380.63, ["Fly|Ride"] = 616.88, ["Neon"] = 2515.65, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 2843.23, ["Mega|Fly|Ride"] = 9950.72}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 41.6}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 11.68, ["Fly"] = 144.38, ["Ride"] = 36.26, ["Fly|Ride"] = 138.74, ["Neon"] = 46.65, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 497.87, ["Mega"] = 338.66, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 455.76}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 6.38, ["Fly"] = 349.77, ["Ride"] = 24.94, ["Fly|Ride"] = 85.3, ["Neon"] = 49.05, ["Neon|Ride"] = 45.85, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 269.07, ["Mega|Ride"] = 373.09, ["Mega|Fly|Ride"] = 425.38}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 68.03}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 23.33, ["Ride"] = 27.46, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 284.65, ["Mega"] = 826.22, ["Mega|Ride"] = 1208.93, ["Mega|Fly|Ride"] = 1170.56}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 23.63, ["Fly"] = 26.23, ["Ride"] = 39.29, ["Fly|Ride"] = 42.49, ["Neon"] = 142.86, ["Neon|Fly"] = 242.49, ["Neon|Ride"] = 253.71, ["Neon|Fly|Ride"] = 229.69, ["Mega"] = 995.73, ["Mega|Ride"] = 932.7, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5196.45, ["Fly"] = 12993.75, ["Ride"] = 5620.13, ["Fly|Ride"] = 4818.09, ["Neon|Fly|Ride"] = 9624.57, ["Mega|Fly|Ride"] = 35437.5}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 10.01, ["Fly"] = 42.63, ["Ride"] = 21.99, ["Fly|Ride"] = 60.38, ["Neon"] = 39.37, ["Neon|Fly"] = 137.57, ["Neon|Ride"] = 54.76, ["Neon|Fly|Ride"] = 105, ["Mega"] = 281.46, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 382.65}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 23.34}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 94.5, ["Fly"] = 377.35, ["Ride"] = 130.71, ["Fly|Ride"] = 270.77, ["Neon"] = 417.38, ["Neon|Ride"] = 395.07, ["Neon|Fly|Ride"] = 605.09, ["Mega|Fly|Ride"] = 2331.71}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 56.73, ["Fly"] = 183.75, ["Ride"] = 65.63, ["Fly|Ride"] = 105, ["Neon"] = 245.18, ["Neon|Fly"] = 270.77, ["Neon|Ride"] = 283.5, ["Neon|Fly|Ride"] = 318.76, ["Mega"] = 1123.65, ["Mega|Ride"] = 1133.25, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 20.26, ["Fly"] = 60.22, ["Ride"] = 23.68, ["Fly|Ride"] = 70.88, ["Neon"] = 142.86, ["Neon|Ride"] = 84.62, ["Neon|Fly|Ride"] = 162.74, ["Mega|Fly|Ride"] = 484.32}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.94, ["Fly"] = 31.44, ["Ride"] = 17.07, ["Fly|Ride"] = 65.63, ["Neon"] = 17.07, ["Neon|Fly"] = 156.22, ["Neon|Ride"] = 37.37, ["Neon|Fly|Ride"] = 105.51, ["Mega"] = 110.25, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 262.6}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 6.57, ["Fly"] = 127.95, ["Ride"] = 24.19, ["Fly|Ride"] = 57.11, ["Neon"] = 68.25, ["Neon|Ride"] = 63.82, ["Neon|Fly|Ride"] = 129.65, ["Mega"] = 315, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 561.75}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 15.99, ["Fly"] = 18.38, ["Ride"] = 22.28, ["Fly|Ride"] = 42.56, ["Neon"] = 156.19, ["Neon|Fly"] = 170.57, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 104.98, ["Mega|Fly|Ride"] = 511.72}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 183.75}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 21, ["Ride"] = 126, ["Neon"] = 87.75, ["Mega"] = 932.7, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 128.63, ["Ride"] = 133.33, ["Fly|Ride"] = 366.71}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 46.65, ["Ride"] = 71.34, ["Fly|Ride"] = 181.23, ["Neon"] = 242.82, ["Neon|Ride"] = 261.19, ["Neon|Fly|Ride"] = 396.96, ["Mega"] = 918.75, ["Mega|Ride"] = 1134.31, ["Mega|Fly|Ride"] = 850.5}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 590.63, ["Fly"] = 731.07, ["Ride"] = 649.69, ["Fly|Ride"] = 652.71, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1745.63, ["Mega|Fly|Ride"] = 7306.35}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 194.25, ["Ride"] = 183.75, ["Fly|Ride"] = 251.99, ["Neon"] = 994.88, ["Neon|Ride"] = 1023.2, ["Neon|Fly|Ride"] = 1163.1, ["Mega"] = 8386.79, ["Mega|Fly|Ride"] = 4689.66}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 79.26}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 6.57, ["Fly"] = 23, ["Ride"] = 18.2, ["Fly|Ride"] = 48.57, ["Neon"] = 71.44, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 105.54, ["Neon|Fly|Ride"] = 111.57, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 370.13}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 304.24, ["Fly"] = 489.62, ["Ride"] = 347.69, ["Fly|Ride"] = 410.24, ["Neon"] = 1176.81, ["Neon|Ride"] = 1047.9, ["Neon|Fly|Ride"] = 1401.75, ["Mega|Fly|Ride"] = 4081.88}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 9.19}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 63.98, ["Fly"] = 459.38, ["Ride"] = 105, ["Fly|Ride"] = 229.15, ["Neon"] = 410.53, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 519.65, ["Mega"] = 1706.25, ["Mega|Fly|Ride"] = 1560.33}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 104.72, ["Ride"] = 111.57, ["Fly|Ride"] = 194.25, ["Neon|Ride"] = 997.5, ["Neon|Fly|Ride"] = 1137.51}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.93, ["Ride"] = 28.8, ["Fly|Ride"] = 70.22, ["Neon"] = 36.84, ["Neon|Ride"] = 31.21, ["Mega"] = 240.19, ["Mega|Ride"] = 424.83, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 10.49, ["Fly"] = 23.63, ["Ride"] = 28.8, ["Fly|Ride"] = 100.22, ["Neon"] = 142.86, ["Neon|Ride"] = 124.74, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 424.31, ["Mega|Ride"] = 569.29, ["Mega|Fly|Ride"] = 466.36}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 19.69, ["Ride"] = 51.56, ["Fly|Ride"] = 144.38, ["Neon"] = 105, ["Neon|Ride"] = 164.07, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 328.13, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 569.29}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 2.1, ["Fly"] = 71.1, ["Ride"] = 19.69, ["Fly|Ride"] = 132.98, ["Neon"] = 19.19, ["Neon|Fly"] = 100.21, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 108.6, ["Mega|Fly"] = 188.99, ["Mega|Ride"] = 141.07, ["Mega|Fly|Ride"] = 246.75}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 262.5, ["Fly"] = 426.44, ["Ride"] = 301.88, ["Fly|Ride"] = 357, ["Neon"] = 1718.32, ["Neon|Ride"] = 1745.63, ["Neon|Fly|Ride"] = 1771.88, ["Mega|Fly|Ride"] = 5970.01}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 59.07, ["Fly"] = 1050, ["Ride"] = 105, ["Fly|Ride"] = 183.58, ["Neon"] = 426.39, ["Neon|Ride"] = 284.65, ["Neon|Fly|Ride"] = 466.36, ["Mega"] = 1563.94, ["Mega|Ride"] = 1599.12, ["Mega|Fly|Ride"] = 1313.86}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 52.5, ["Ride"] = 62.99, ["Fly|Ride"] = 103.68, ["Neon"] = 540.45, ["Neon|Ride"] = 362.44, ["Neon|Fly|Ride"] = 388.5, ["Mega|Ride"] = 1663.67, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 33.06, ["Fly"] = 52.5, ["Ride"] = 39.38, ["Fly|Ride"] = 114.07, ["Neon|Ride"] = 592.19, ["Neon|Fly|Ride"] = 481.87, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 18.38, ["Ride"] = 45.94, ["Fly|Ride"] = 84.92, ["Neon"] = 92.06, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 262.5, ["Mega|Fly"] = 525, ["Mega|Ride"] = 381.94, ["Mega|Fly|Ride"] = 465.84}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 54.38, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 14.44, ["Neon|Ride"] = 28.76, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 107.24, ["Mega|Ride"] = 132.03, ["Mega|Fly|Ride"] = 257.93}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 853.13, ["Fly"] = 954.03, ["Ride"] = 787.5, ["Fly|Ride"] = 848.79, ["Neon"] = 3554.94, ["Neon|Ride"] = 2274.72, ["Neon|Fly|Ride"] = 1943.07, ["Mega|Fly|Ride"] = 6561.19}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 189, ["Fly"] = 264.41, ["Ride"] = 183.75, ["Fly|Ride"] = 236.25, ["Neon"] = 826.88, ["Neon|Ride"] = 895.4, ["Neon|Fly|Ride"] = 813.75, ["Mega"] = 10660.72, ["Mega|Ride"] = 5907.34, ["Mega|Fly|Ride"] = 2073.75}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 78.7, ["Ride"] = 114.07, ["Fly|Ride"] = 157.77, ["Neon"] = 296.35, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 356.08, ["Mega"] = 1640.63, ["Mega|Ride"] = 1551.15, ["Mega|Fly|Ride"] = 1449.87}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 169.57, ["Fly"] = 314.47, ["Ride"] = 157.49, ["Fly|Ride"] = 212.63, ["Neon"] = 782.42, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 5686.43, ["Mega|Fly|Ride"] = 2425.5}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 21, ["Ride"] = 26.25, ["Fly|Ride"] = 64.05, ["Neon"] = 157.5, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 213.23, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 682.29}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 196.87, ["Ride"] = 223.13, ["Fly|Ride"] = 426.39, ["Neon"] = 1222.66, ["Neon|Ride"] = 1171.49, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 70.75, ["Ride"] = 104.9, ["Fly|Ride"] = 157.49, ["Neon|Ride"] = 483.84}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1260, ["Ride"] = 1258.57, ["Fly|Ride"] = 1023.75, ["Neon"] = 13125, ["Neon|Ride"] = 3837.41, ["Neon|Fly|Ride"] = 4535.08, ["Mega"] = 51171.4, ["Mega|Fly|Ride"] = 19900.35}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 9.18, ["Fly"] = 47.25, ["Ride"] = 27.57, ["Fly|Ride"] = 85.32, ["Neon"] = 26.25, ["Neon|Fly"] = 106.6, ["Neon|Ride"] = 57.52, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 208.69, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 39.38, ["Ride"] = 53.64, ["Fly|Ride"] = 284.62, ["Neon"] = 315, ["Neon|Ride"] = 196.75, ["Neon|Fly|Ride"] = 291.38, ["Mega"] = 954.15, ["Mega|Ride"] = 924.3, ["Mega|Fly|Ride"] = 989.33}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 59.07, ["Fly"] = 76.13, ["Ride"] = 73.48, ["Fly|Ride"] = 69.21, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1384.69}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2707.1, ["Ride"] = 734.99, ["Fly|Ride"] = 784.88, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 364.87, ["Fly"] = 426.39, ["Ride"] = 451.98, ["Fly|Ride"] = 275.63, ["Neon|Ride"] = 1705.52, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7772.68}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 103.58, ["Fly"] = 212.14, ["Ride"] = 105, ["Fly|Ride"] = 199.35, ["Neon"] = 631.04, ["Neon|Ride"] = 421.32, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 2022.78, ["Mega|Ride"] = 2117.22, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.55, ["Fly"] = 71.45, ["Ride"] = 17.89, ["Fly|Ride"] = 71.44, ["Neon"] = 90.95, ["Neon|Ride"] = 77.74, ["Neon|Fly|Ride"] = 142.85, ["Mega"] = 695.63, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 711.09}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 39.48, ["Fly"] = 57.11, ["Ride"] = 41.91, ["Fly|Ride"] = 68.25, ["Neon"] = 210, ["Neon|Fly"] = 284.62, ["Neon|Ride"] = 166.99, ["Neon|Fly|Ride"] = 217.49, ["Mega"] = 763.32, ["Mega|Ride"] = 1215.34, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 771.75, ["Ride"] = 682.5, ["Fly|Ride"] = 787.5, ["Neon|Ride"] = 2939.99, ["Neon|Fly|Ride"] = 3038.44, ["Mega|Fly|Ride"] = 12792.86}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 761.96}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4593.75, ["Ride"] = 4194.5, ["Fly|Ride"] = 3228.75, ["Neon|Ride"] = 30550.99, ["Neon|Fly|Ride"] = 22743.56, ["Mega|Fly|Ride"] = 90972.06}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 138.73, ["Fly"] = 210.72, ["Ride"] = 426.39, ["Fly|Ride"] = 380.63, ["Neon"] = 851.82, ["Neon|Ride"] = 1137.38, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 5970.01, ["Mega|Fly|Ride"] = 3341.07}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 62.91, ["Ride"] = 121.95, ["Fly|Ride"] = 157.5, ["Neon"] = 995.6, ["Neon|Ride"] = 426.39, ["Neon|Fly|Ride"] = 380.63, ["Mega|Ride"] = 2130.02, ["Mega|Fly|Ride"] = 3268.86}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 9.17, ["Fly"] = 46.65, ["Ride"] = 24.94, ["Fly|Ride"] = 45.94, ["Neon"] = 68.25, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 569.29, ["Mega|Ride"] = 597.01, ["Mega|Fly|Ride"] = 622.13}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 11.82, ["Fly"] = 40.52, ["Ride"] = 21, ["Fly|Ride"] = 39.38, ["Neon"] = 426.39, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 284.65, ["Mega"] = 1312.5, ["Mega|Ride"] = 682.29, ["Mega|Fly|Ride"] = 639.65}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 14.44, ["Fly"] = 142.87, ["Ride"] = 28.86, ["Fly|Ride"] = 104.81, ["Neon"] = 116.59, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 137.64, ["Mega|Ride"] = 466.95, ["Mega|Fly|Ride"] = 648.18}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.14, ["Fly"] = 39.38, ["Ride"] = 19.69, ["Fly|Ride"] = 71.44, ["Neon"] = 32.82, ["Neon|Ride"] = 42.42, ["Neon|Fly|Ride"] = 155.81, ["Mega"] = 210, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 15.74, ["Ride"] = 24.71, ["Fly|Ride"] = 91.88, ["Neon"] = 202.84, ["Neon|Ride"] = 283.55, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 656.25, ["Mega|Ride"] = 750.53, ["Mega|Fly|Ride"] = 746.27}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 185.25, ["Fly"] = 236.25, ["Ride"] = 178.4, ["Fly|Ride"] = 266.44, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 5686.43, ["Mega|Ride"] = 4264.3, ["Mega|Fly|Ride"] = 3310.13}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 14.96, ["Ride"] = 13.11, ["Fly|Ride"] = 39.38, ["Neon"] = 17.07, ["Neon|Fly"] = 85.3, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 74.8, ["Mega"] = 202.86, ["Mega|Ride"] = 197.03, ["Mega|Fly|Ride"] = 255.33}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 30.19, ["Fly"] = 85.3, ["Ride"] = 52.5, ["Fly|Ride"] = 102.33, ["Neon"] = 168.24, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 218.12, ["Mega"] = 511.88, ["Mega|Ride"] = 574.33, ["Mega|Fly|Ride"] = 574.88}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 815.07, ["Ride"] = 708.75, ["Fly|Ride"] = 741.57, ["Neon|Ride"] = 1786.32, ["Neon|Fly|Ride"] = 1410.94, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 22.2, ["Fly"] = 74.01, ["Ride"] = 32.82, ["Fly|Ride"] = 70.88, ["Neon"] = 196.88, ["Neon|Fly"] = 466.3, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1575, ["Mega|Ride"] = 852.87, ["Mega|Fly|Ride"] = 643}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 245.97, ["Fly"] = 299.2, ["Ride"] = 209.9, ["Fly|Ride"] = 254.63, ["Neon"] = 1421.99, ["Neon|Fly|Ride"] = 997.5}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 104.9, ["Fly"] = 116.81, ["Ride"] = 102.38, ["Fly|Ride"] = 129.94, ["Neon"] = 639.59, ["Neon|Fly"] = 648.11, ["Neon|Ride"] = 527.66, ["Neon|Fly|Ride"] = 367.5, ["Mega|Fly|Ride"] = 1995}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 576.94, ["Ride"] = 590.5, ["Fly|Ride"] = 590.63, ["Neon|Fly|Ride"] = 2130.02, ["Mega|Fly|Ride"] = 8528.58}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 11.82, ["Ride"] = 40.58, ["Neon"] = 52.5, ["Neon|Fly"] = 185.5, ["Neon|Ride"] = 72.12, ["Neon|Fly|Ride"] = 178.04, ["Mega"] = 357.93, ["Mega|Ride"] = 408.3, ["Mega|Fly|Ride"] = 385.77}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 2756.25, ["Fly"] = 3939.31, ["Ride"] = 3768.12, ["Fly|Ride"] = 2821.88, ["Neon"] = 14765.98, ["Neon|Fly|Ride"] = 5248.69, ["Mega|Fly|Ride"] = 25402.13}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 60.38, ["Fly"] = 102.16, ["Ride"] = 74.82, ["Fly|Ride"] = 127.32, ["Neon"] = 239.71, ["Neon|Fly"] = 419.67, ["Neon|Ride"] = 343.89, ["Neon|Fly|Ride"] = 400.32, ["Mega|Fly|Ride"] = 1351.88}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 38.38, ["Ride"] = 20.89, ["Fly|Ride"] = 34.12, ["Neon"] = 18.36, ["Neon|Fly"] = 36.26, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 111.56, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 188.89}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.1, ["Ride"] = 28.8, ["Fly|Ride"] = 156.22, ["Neon"] = 16.49, ["Neon|Ride"] = 62.97, ["Neon|Fly|Ride"] = 293.77, ["Mega"] = 127.95, ["Mega|Ride"] = 180.43, ["Mega|Fly|Ride"] = 426.44}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 28.86, ["Fly"] = 40.31, ["Ride"] = 27.57, ["Fly|Ride"] = 39.38, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 1260}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 469.88, ["Ride"] = 563.07, ["Fly|Ride"] = 627.38, ["Neon"] = 3157.88, ["Neon|Ride"] = 4548.39, ["Neon|Fly|Ride"] = 3833.61, ["Mega"] = 15777.86, ["Mega|Fly|Ride"] = 13125}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3937.5, ["Ride"] = 4662.82, ["Fly|Ride"] = 4505.76}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 13.43, ["Fly"] = 26.66, ["Ride"] = 21.33, ["Fly|Ride"] = 40.69, ["Neon"] = 452.12, ["Neon|Ride"] = 78.12, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 2558.58, ["Mega|Ride"] = 2042.57, ["Mega|Fly|Ride"] = 619.08}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 11.82, ["Fly"] = 44.79, ["Ride"] = 30.33, ["Fly|Ride"] = 78.75, ["Neon"] = 52.49, ["Neon|Fly"] = 213.21, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 420.76, ["Mega|Ride"] = 421.12, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 34.13, ["Fly"] = 65.62, ["Ride"] = 37.7, ["Fly|Ride"] = 65.54, ["Neon"] = 294.02, ["Neon|Ride"] = 231, ["Neon|Fly|Ride"] = 237.69, ["Mega|Fly|Ride"] = 839.16}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 191.63, ["Ride"] = 199.5, ["Fly|Ride"] = 249.38, ["Neon"] = 825.06, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 807.19, ["Mega"] = 10660.72, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 30.19, ["Fly|Ride"] = 105, ["Neon"] = 21.27, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 156.23, ["Mega"] = 111.57, ["Mega|Ride"] = 127.82, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 140.32, ["Fly"] = 212.15, ["Ride"] = 150.94, ["Fly|Ride"] = 223.13, ["Neon|Fly"] = 767.49, ["Neon|Ride"] = 711.38, ["Neon|Fly|Ride"] = 745.19, ["Mega"] = 3509.52, ["Mega|Ride"] = 3269.65, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 20.26, ["Ride"] = 14.6, ["Fly|Ride"] = 33.48, ["Neon"] = 18.15, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 213.23, ["Mega|Ride"] = 298.52, ["Mega|Fly|Ride"] = 314.99}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 251.13, ["Fly"] = 322.22, ["Ride"] = 203.44, ["Fly|Ride"] = 183.75, ["Neon"] = 1555.07, ["Neon|Fly|Ride"] = 1302, ["Mega"] = 10660.72, ["Mega|Fly|Ride"] = 4041.98}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.67, ["Fly"] = 28.8, ["Ride"] = 24.05, ["Fly|Ride"] = 83.15, ["Neon"] = 92.76, ["Neon|Fly"] = 296.1, ["Neon|Ride"] = 140.72, ["Neon|Fly|Ride"] = 157.8, ["Mega|Ride"] = 597.01, ["Mega|Fly|Ride"] = 510.6}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 18.36, ["Fly|Ride"] = 52.5, ["Neon"] = 8.76, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 65.5, ["Mega"] = 62.34, ["Mega|Fly"] = 426.44, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 221.63}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.66, ["Neon"] = 2.63, ["Mega"] = 24.53, ["Mega|Fly|Ride"] = 136.47}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.63, ["Ride"] = 23.13, ["Fly|Ride"] = 141.03, ["Neon"] = 6.88, ["Neon|Ride"] = 44.54, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 65.62, ["Mega|Fly"] = 155446.46, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 177.09}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 62.88, ["Fly"] = 525, ["Ride"] = 85.32, ["Fly|Ride"] = 169.32, ["Neon"] = 249.38, ["Neon|Ride"] = 275.42, ["Neon|Fly|Ride"] = 275.63, ["Mega|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 997.5}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 18.38, ["Fly|Ride"] = 40.52, ["Neon"] = 4.2, ["Neon|Ride"] = 25.12, ["Neon|Fly|Ride"] = 127.16, ["Mega"] = 129.84, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 4.6, ["Ride"] = 49.85, ["Neon"] = 68.4, ["Neon|Ride"] = 122.07, ["Mega"] = 382.74, ["Mega|Ride"] = 162.75, ["Mega|Fly|Ride"] = 637.52}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 357.89, ["Neon|Fly|Ride"] = 241.98, ["Mega"] = 12.46, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.59, ["Ride"] = 15.85, ["Fly|Ride"] = 36.26, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 10.5, ["Neon|Fly|Ride"] = 65.61, ["Mega"] = 6.57, ["Mega|Fly"] = 41.6, ["Mega|Ride"] = 23.46, ["Mega|Fly|Ride"] = 52.5}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 21.33, ["Ride"] = 9.19, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 14.91, ["Neon|Fly|Ride"] = 40.58, ["Mega"] = 19.69, ["Mega|Ride"] = 36.54, ["Mega|Fly|Ride"] = 91.9}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 14.44, ["Mega|Fly"] = 91.69, ["Mega|Ride"] = 54.03, ["Mega|Fly|Ride"] = 213.23}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 32, ["Ride"] = 14, ["Fly|Ride"] = 107.63, ["Neon"] = 2.63, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 73.43, ["Mega"] = 24.77, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 57.59, ["Mega|Fly|Ride"] = 74.82}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 14.44, ["Mega|Ride"] = 86.61}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 14.6, ["Fly|Ride"] = 45.09, ["Neon"] = 3.92, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 20.87, ["Neon|Fly|Ride"] = 66.86, ["Mega"] = 35.44, ["Mega|Fly"] = 84.83, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 16.25, ["Neon|Fly|Ride"] = 311.29, ["Mega"] = 11.69, ["Mega|Ride"] = 41.6, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Fly|Ride"] = 283.56, ["Neon"] = 21.33, ["Mega"] = 140.44, ["Mega|Ride"] = 170.58, ["Mega|Fly|Ride"] = 199.37}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.43, ["Neon"] = 14.99, ["Mega"] = 71.45}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 28.8, ["Neon"] = 2.1, ["Neon|Ride"] = 34.37, ["Mega"] = 21.21, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 280.39}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.02, ["Neon"] = 2.1, ["Neon|Fly"] = 33.07, ["Neon|Ride"] = 16.01, ["Neon|Fly|Ride"] = 37.32, ["Mega"] = 12.6, ["Mega|Fly"] = 17.07, ["Mega|Ride"] = 19.21, ["Mega|Fly|Ride"] = 62.99}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Fly|Ride"] = 98.44, ["Neon"] = 77.46, ["Mega"] = 142.87, ["Mega|Fly"] = 284.65, ["Mega|Ride"] = 489.67}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 21.33, ["Fly|Ride"] = 78.73, ["Neon"] = 2.63, ["Neon|Ride"] = 42.63, ["Mega"] = 17.07, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 84}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.1, ["Ride"] = 59.07, ["Neon"] = 14.44, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 66.85, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 335.78}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 22.16, ["Fly|Ride"] = 194.02, ["Neon"] = 18.38, ["Neon|Fly"] = 92.11, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 275.06, ["Mega"] = 42.66, ["Mega|Fly|Ride"] = 426.44}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.37, ["Ride"] = 9.18, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 13.02, ["Neon|Ride"] = 11.59, ["Neon|Fly|Ride"] = 26.17, ["Mega"] = 9.09, ["Mega|Fly"] = 21, ["Mega|Ride"] = 17.07, ["Mega|Fly|Ride"] = 44.63}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 27.57, ["Fly|Ride"] = 40.69, ["Neon"] = 13.92, ["Neon|Ride"] = 106.6, ["Neon|Fly|Ride"] = 63.98, ["Mega"] = 156.23, ["Mega|Ride"] = 70.93, ["Mega|Fly|Ride"] = 142.87}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.1, ["Fly"] = 48.76, ["Neon"] = 77.33, ["Neon|Ride"] = 91.68, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 279.55, ["Mega|Ride"] = 298.73, ["Mega|Fly|Ride"] = 521.73}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 10.08, ["Ride"] = 11.15, ["Fly|Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 11.29, ["Neon|Fly|Ride"] = 48.57, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 28.48, ["Mega|Fly|Ride"] = 72.92}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 7.82, ["Neon|Fly"] = 78.89, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 105, ["Mega"] = 34.55, ["Mega|Ride"] = 52.47, ["Mega|Fly|Ride"] = 311.29}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 3.94, ["Neon|Fly"] = 157.77, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 311.29, ["Mega"] = 25.59, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 121.53, ["Ride"] = 16, ["Fly|Ride"] = 34.12, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 26.17, ["Neon|Fly|Ride"] = 45.48, ["Mega"] = 12.48, ["Mega|Ride"] = 36.58, ["Mega|Fly|Ride"] = 65.63}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 14.99, ["Fly|Ride"] = 77.44, ["Neon"] = 5.61, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 100.23, ["Mega"] = 90.57, ["Mega|Fly"] = 75.71, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 499}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 19.67, ["Neon"] = 5.24, ["Neon|Ride"] = 36.26, ["Mega"] = 49.69, ["Mega|Ride"] = 60.38, ["Mega|Fly|Ride"] = 186.56}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 12.47, ["Fly|Ride"] = 31.49, ["Neon"] = 4.68, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 63.98, ["Mega|Fly"] = 114.09, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.63, ["Ride"] = 111.43, ["Neon"] = 9.34, ["Mega"] = 296.63, ["Mega|Ride"] = 639.65, ["Mega|Fly|Ride"] = 1172.7}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 14.26, ["Fly|Ride"] = 56.44, ["Neon"] = 8.09, ["Neon|Fly"] = 81.52, ["Neon|Ride"] = 19.09, ["Neon|Fly|Ride"] = 139.72, ["Mega"] = 141.75, ["Mega|Ride"] = 118.31, ["Mega|Fly|Ride"] = 313.59}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 21.33, ["Ride"] = 30.94, ["Fly|Ride"] = 48.75, ["Neon"] = 57.58, ["Neon|Fly"] = 19.67, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 108.21, ["Mega"] = 139.93, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Fly"] = 79.47, ["Ride"] = 26.25, ["Neon"] = 39.53, ["Neon|Fly"] = 185.5, ["Neon|Ride"] = 22.32, ["Mega"] = 284.65, ["Mega|Ride"] = 105}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 16.01, ["Neon"] = 156.22, ["Mega"] = 643.92, ["Mega|Ride"] = 347.55, ["Mega|Fly|Ride"] = 533.05}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17.07, ["Neon"] = 19.65, ["Neon|Ride"] = 105, ["Mega"] = 203.44, ["Mega|Ride"] = 369.94, ["Mega|Fly|Ride"] = 569.29}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 3.93, ["Ride"] = 43.32, ["Fly|Ride"] = 65.63, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 311.29, ["Mega|Ride"] = 191.45, ["Mega|Fly|Ride"] = 379.54}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 34.13, ["Mega"] = 14.43, ["Mega|Fly"] = 142.87, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 52.5}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 2.63, ["Fly"] = 18.52, ["Ride"] = 23.47, ["Fly|Ride"] = 48.56, ["Neon"] = 36.04, ["Neon|Ride"] = 37.17, ["Neon|Fly|Ride"] = 82.67, ["Mega|Ride"] = 242.02, ["Mega|Fly|Ride"] = 267.32}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 16.01, ["Fly|Ride"] = 42.66, ["Neon"] = 2.61, ["Neon|Ride"] = 39.25, ["Neon|Fly|Ride"] = 109.6, ["Mega"] = 23.3, ["Mega|Ride"] = 60.38, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 157.5, ["Fly|Ride"] = 389.36, ["Neon"] = 3.29, ["Neon|Ride"] = 26.22, ["Neon|Fly|Ride"] = 71.45, ["Mega"] = 34.01, ["Mega|Ride"] = 56.37, ["Mega|Fly|Ride"] = 116.82}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 14.43, ["Neon|Ride"] = 21.32, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 85.25, ["Mega|Ride"] = 127.95, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 2.1, ["Neon"] = 22.5, ["Neon|Fly|Ride"] = 172.6, ["Mega"] = 261.85}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 18.66, ["Mega"] = 14.22, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 43.09, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 57.58, ["Neon"] = 2.1, ["Neon|Fly"] = 29.29, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 31.49, ["Mega|Fly"] = 156.23, ["Mega|Ride"] = 40.68, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.83, ["Fly|Ride"] = 44.63, ["Neon"] = 3.86, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 23.41, ["Neon|Fly|Ride"] = 44.3, ["Mega"] = 52.5, ["Mega|Ride"] = 62.97, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 105.81, ["Neon"] = 2.63, ["Neon|Ride"] = 23.47, ["Neon|Fly|Ride"] = 71.39, ["Mega"] = 14.44, ["Mega|Fly"] = 42.66, ["Mega|Ride"] = 28.8, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 3.81, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 127.95, ["Mega"] = 18.38, ["Mega|Fly"] = 52.5, ["Mega|Ride"] = 85.3, ["Mega|Fly|Ride"] = 154.88}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 60.33, ["Ride"] = 20.94, ["Fly|Ride"] = 52.41, ["Neon"] = 2.9, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 51.1, ["Mega"] = 21, ["Mega|Ride"] = 39.41, ["Mega|Fly|Ride"] = 65.62}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 18.38, ["Mega|Ride"] = 255.84, ["Mega|Fly|Ride"] = 86.28}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.28, ["Neon|Fly"] = 63.97, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.67, ["Mega|Ride"] = 262.5}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 23.28, ["Ride"] = 10.48, ["Fly|Ride"] = 106.61, ["Neon"] = 4.29, ["Neon|Ride"] = 16.14, ["Neon|Fly|Ride"] = 74.67, ["Mega"] = 31.84, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 93.19}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 4.87, ["Ride"] = 59.07, ["Neon"] = 106.61, ["Mega"] = 393.75, ["Mega|Ride"] = 460.04, ["Mega|Fly|Ride"] = 622.59}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Fly"] = 42.66, ["Ride"] = 54.38, ["Fly|Ride"] = 157.5, ["Neon"] = 94.5, ["Mega"] = 1623.64, ["Mega|Ride"] = 343.23, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 379.5, ["Neon"] = 21.19, ["Neon|Ride"] = 65.63, ["Mega"] = 284.29, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 472.4}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 12.8, ["Fly|Ride"] = 23.63, ["Neon"] = 2.1, ["Neon|Fly"] = 10.5, ["Neon|Ride"] = 11.78, ["Neon|Fly|Ride"] = 22.32, ["Mega"] = 13.13, ["Mega|Fly"] = 24.64, ["Mega|Ride"] = 22.84, ["Mega|Fly|Ride"] = 52.13}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Ride"] = 55.13, ["Neon"] = 28.8, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.19, ["Mega|Ride"] = 85.3}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 22.17, ["Neon|Ride"] = 32, ["Neon|Fly|Ride"] = 78.95, ["Mega"] = 12.89, ["Mega|Ride"] = 45.86, ["Mega|Fly|Ride"] = 205.42}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Mega"] = 11.79, ["Mega|Fly"] = 49.06, ["Mega|Ride"] = 74.46, ["Mega|Fly|Ride"] = 212.17}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 17.07, ["Fly|Ride"] = 40.8, ["Neon"] = 7.88, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 61.45, ["Mega"] = 111.45, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 191.45}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 144.38, ["Ride"] = 131.25, ["Fly|Ride"] = 262.5, ["Neon"] = 1421.99, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1279.29, ["Mega"] = 8528.58, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 11.46, ["Neon|Ride"] = 49.05, ["Mega"] = 55.98, ["Mega|Ride"] = 93.83, ["Mega|Fly|Ride"] = 393.65}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 3.94, ["Fly"] = 103.68, ["Ride"] = 24.07, ["Fly|Ride"] = 28.88, ["Neon"] = 55.22, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 369.9, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 1066.09}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.65, ["Fly|Ride"] = 46.81, ["Neon"] = 3.93, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 23.28, ["Neon|Fly|Ride"] = 43.22, ["Mega"] = 33.76, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 123.67, ["Neon"] = 8.59, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 103.52, ["Neon|Fly|Ride"] = 63.98, ["Mega"] = 90.57, ["Mega|Ride"] = 138.6}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.1, ["Fly"] = 22.89, ["Ride"] = 11.81, ["Fly|Ride"] = 38.38, ["Neon"] = 13.12, ["Neon|Ride"] = 34.99, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 160.13, ["Mega|Ride"] = 218.16, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 98.09, ["Neon"] = 51.21, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 633.26, ["Mega"] = 273.67, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13, ["Fly|Ride"] = 22.32, ["Neon"] = 25.18, ["Neon|Fly"] = 31.38, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 170.63, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 398.65, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 62.42, ["Fly"] = 106.62, ["Ride"] = 83.92, ["Fly|Ride"] = 173.24, ["Neon"] = 266.37, ["Neon|Fly"] = 358.18, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 341.15, ["Mega|Ride"] = 1563.94, ["Mega|Fly|Ride"] = 1354.5}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 196.88, ["Fly"] = 248.07, ["Ride"] = 220.5, ["Fly|Ride"] = 248.57, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 801.94, ["Mega"] = 10660.72, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 47.25, ["Fly"] = 91.86, ["Ride"] = 67.13, ["Fly|Ride"] = 115.28, ["Neon"] = 288.75, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 306.85, ["Mega|Ride"] = 1136.45, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 2.1, ["Fly"] = 28.8, ["Ride"] = 65.63, ["Neon"] = 10.49, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 208.69, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 9.01, ["Ride"] = 23.24, ["Fly|Ride"] = 81.38, ["Neon"] = 64.98, ["Neon|Ride"] = 81.36, ["Neon|Fly|Ride"] = 199.37, ["Mega"] = 275.63, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 10.5, ["Fly|Ride"] = 43.72, ["Neon"] = 3.93, ["Neon|Fly"] = 31.5, ["Neon|Ride"] = 15.99, ["Neon|Fly|Ride"] = 95.92, ["Mega"] = 23.47, ["Mega|Fly"] = 93.29, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 187.64}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 2.1, ["Fly"] = 18.93, ["Ride"] = 22.92, ["Fly|Ride"] = 103.69, ["Neon"] = 46.65, ["Neon|Ride"] = 147.13, ["Neon|Fly|Ride"] = 113.02, ["Mega"] = 357.93, ["Mega|Ride"] = 258.84, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 14, ["Fly|Ride"] = 23.3, ["Neon"] = 15.94, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 22.28, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 124.69, ["Mega|Ride"] = 126.89, ["Mega|Fly|Ride"] = 184.62}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Fly|Ride"] = 328.13, ["Neon"] = 13.09, ["Neon|Ride"] = 54.33, ["Neon|Fly|Ride"] = 426.44, ["Mega"] = 179.81, ["Mega|Ride"] = 197.88, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.8, ["Ride"] = 15.91, ["Neon"] = 2.1, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 71.45, ["Mega"] = 15.28, ["Mega|Ride"] = 27.74, ["Mega|Fly|Ride"] = 131.29}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 56.44, ["Ride"] = 23.63, ["Fly|Ride"] = 57.58, ["Neon"] = 8.55, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 69.09, ["Mega"] = 64.32, ["Mega|Ride"] = 91.69, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 32, ["Ride"] = 18.38, ["Fly|Ride"] = 42.66, ["Neon"] = 31.49, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 71.45, ["Mega"] = 114.09, ["Mega|Fly|Ride"] = 177.06}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 107.63, ["Fly"] = 144.38, ["Ride"] = 153.57, ["Fly|Ride"] = 190.73, ["Neon"] = 525, ["Neon|Ride"] = 395.07, ["Neon|Fly|Ride"] = 542.06, ["Mega|Fly|Ride"] = 1831.38}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 5.25, ["Ride"] = 57.58, ["Fly|Ride"] = 206.07, ["Neon"] = 59.07, ["Neon|Ride"] = 106.61, ["Neon|Fly|Ride"] = 852.87, ["Mega"] = 282.19, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 447.49}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 17.77, ["Ride"] = 16.22, ["Fly|Ride"] = 63.97, ["Neon"] = 25.59, ["Neon|Ride"] = 36.15, ["Neon|Fly|Ride"] = 62.97, ["Mega"] = 85.3, ["Mega|Fly|Ride"] = 196.77}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 22.3, ["Ride"] = 42.35, ["Fly|Ride"] = 156.19, ["Neon"] = 39.37, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 523.46, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 622.57}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 2.1}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 16.93, ["Neon"] = 71.9, ["Neon|Fly|Ride"] = 569.29, ["Mega"] = 280.88, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 27.88, ["Fly"] = 32.82, ["Ride"] = 26.25, ["Fly|Ride"] = 45.94, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 121.42, ["Neon|Fly|Ride"] = 126.36, ["Mega"] = 2132.16, ["Mega|Ride"] = 697.22, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 63.97, ["Neon"] = 2.1, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 18.38, ["Mega|Ride"] = 45.8, ["Mega|Fly|Ride"] = 151.55}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 6.57, ["Fly"] = 23.47, ["Ride"] = 28.62, ["Neon"] = 15.74, ["Neon|Ride"] = 233.16, ["Neon|Fly|Ride"] = 233.19, ["Mega"] = 228.1, ["Mega|Fly"] = 389.41, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 426.44}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 14.96, ["Fly|Ride"] = 39.37, ["Neon"] = 7.76, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 78.75, ["Mega|Ride"] = 103.41, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 17.51, ["Neon"] = 3.63, ["Neon|Ride"] = 24.99, ["Neon|Fly|Ride"] = 71.44, ["Mega"] = 26.17, ["Mega|Ride"] = 60, ["Mega|Fly|Ride"] = 156.23}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 23.61, ["Fly"] = 156.22, ["Ride"] = 69.47, ["Fly|Ride"] = 78.12, ["Neon"] = 177.59, ["Neon|Ride"] = 213.21, ["Mega"] = 703.54, ["Mega|Ride"] = 650.32, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Ride"] = 59.07, ["Fly|Ride"] = 209.99, ["Neon"] = 47.16, ["Neon|Ride"] = 79.96, ["Mega"] = 192.47, ["Mega|Ride"] = 311.21, ["Mega|Fly|Ride"] = 995.73}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 3.56, ["Fly"] = 29.55, ["Ride"] = 30.19, ["Fly|Ride"] = 85.3, ["Neon"] = 42.66, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 257.66, ["Mega"] = 328.13, ["Mega|Ride"] = 240.03, ["Mega|Fly|Ride"] = 415.31}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 53.12, ["Fly"] = 211.1, ["Ride"] = 84, ["Fly|Ride"] = 356.04, ["Neon"] = 164.07, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 426.44, ["Mega|Fly|Ride"] = 1704.66}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 10.5, ["Fly"] = 91.88, ["Ride"] = 42, ["Fly|Ride"] = 84.62, ["Neon"] = 81.95, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 153.5, ["Mega"] = 308.44, ["Mega|Ride"] = 353.07, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 60.38, ["Fly"] = 262.5, ["Ride"] = 72.17, ["Fly|Ride"] = 154.88, ["Neon"] = 183.1, ["Neon|Ride"] = 156.06, ["Neon|Fly|Ride"] = 330.75, ["Mega"] = 988.65, ["Mega|Ride"] = 755.99, ["Mega|Fly|Ride"] = 756}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 18.36, ["Fly"] = 100.23, ["Ride"] = 32.82, ["Fly|Ride"] = 109.59, ["Neon"] = 65.35, ["Neon|Ride"] = 112.88, ["Neon|Fly|Ride"] = 202.84, ["Mega"] = 229.69, ["Mega|Ride"] = 319.46, ["Mega|Fly|Ride"] = 359.03}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 28.39, ["Ride"] = 23, ["Fly|Ride"] = 105, ["Neon"] = 19.98, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 559.62, ["Mega"] = 628.41, ["Mega|Ride"] = 1066.09, ["Mega|Fly|Ride"] = 396.41}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 10.5, ["Fly"] = 77.7, ["Ride"] = 61.85, ["Fly|Ride"] = 156.22, ["Neon"] = 45.94, ["Neon|Ride"] = 139.9, ["Neon|Fly|Ride"] = 525, ["Mega"] = 265.16, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 314.99}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 6.56, ["Ride"] = 32, ["Fly|Ride"] = 78.75, ["Neon"] = 28.88, ["Neon|Ride"] = 36.66, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 223.13, ["Mega|Fly"] = 711.09, ["Mega|Ride"] = 301.43, ["Mega|Fly|Ride"] = 483}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5401.14, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 14.97, ["Mega|Fly"] = 142.87, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 210, ["Fly|Ride"] = 65.63, ["Neon"] = 8.55, ["Neon|Fly"] = 100.22, ["Neon|Ride"] = 78.89, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 112.29, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 277.19}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Ride"] = 63.97, ["Neon"] = 23.47, ["Neon|Ride"] = 70.91, ["Mega"] = 186.56, ["Mega|Ride"] = 191.9}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.94, ["Ride"] = 31.49, ["Neon"] = 17.88, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 283.59, ["Mega"] = 97.13, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 228.16}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 476.44, ["Ride"] = 484, ["Fly|Ride"] = 567.12, ["Neon|Ride"] = 1548.75, ["Neon|Fly|Ride"] = 1483.13, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 2.63, ["Fly"] = 57.59, ["Ride"] = 21.32, ["Fly|Ride"] = 62.53, ["Neon"] = 26.17, ["Neon|Ride"] = 63.97, ["Mega"] = 103.69, ["Mega|Ride"] = 284.65, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 3.94, ["Fly"] = 70.79, ["Ride"] = 28.33, ["Fly|Ride"] = 70.88, ["Neon"] = 71.44, ["Neon|Fly"] = 315, ["Neon|Ride"] = 142.86, ["Neon|Fly|Ride"] = 108.84, ["Mega"] = 266.53, ["Mega|Ride"] = 296.14, ["Mega|Fly|Ride"] = 264.64}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 319.8, ["Neon"] = 16.01, ["Neon|Ride"] = 156.23, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 101.06, ["Ride"] = 22.25, ["Neon"] = 3.94, ["Neon|Fly"] = 42.47, ["Neon|Ride"] = 26.1, ["Neon|Fly|Ride"] = 106.51, ["Mega"] = 47.25, ["Mega|Fly"] = 223.9, ["Mega|Ride"] = 95.49, ["Mega|Fly|Ride"] = 153.57}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Neon"] = 2.1, ["Neon|Ride"] = 21.32, ["Neon|Fly|Ride"] = 116.61, ["Mega"] = 15.27, ["Mega|Ride"] = 41.58, ["Mega|Fly|Ride"] = 185.36}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1603.88}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 4.6, ["Ride"] = 31.4, ["Fly|Ride"] = 323.64, ["Neon"] = 114.06, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 170.58, ["Mega"] = 531.99, ["Mega|Ride"] = 383.35, ["Mega|Fly|Ride"] = 310.24}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 5.93, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 124.76, ["Mega"] = 32.71, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 121.27}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.66, ["Ride"] = 17.57, ["Fly|Ride"] = 525, ["Neon"] = 6.57, ["Neon|Ride"] = 46.65, ["Neon|Fly|Ride"] = 71.45, ["Mega"] = 52.5, ["Mega|Ride"] = 140.43, ["Mega|Fly|Ride"] = 230.25}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 381.54, ["Ride"] = 380.63, ["Fly|Ride"] = 469.67, ["Neon|Ride"] = 1563.76, ["Neon|Fly|Ride"] = 1312.19, ["Mega|Fly|Ride"] = 7675.73}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 3.93, ["Fly"] = 196.88, ["Ride"] = 72.19, ["Fly|Ride"] = 142.86, ["Neon"] = 27.23, ["Neon|Ride"] = 131.25, ["Mega"] = 284.61}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 21, ["Neon"] = 3.93, ["Neon|Fly"] = 233.16, ["Neon|Ride"] = 23.61, ["Neon|Fly|Ride"] = 74.65, ["Mega"] = 24.66, ["Mega|Fly"] = 189, ["Mega|Ride"] = 63.03, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 852.77, ["Fly|Ride"] = 241.98, ["Neon"] = 2.1, ["Neon|Ride"] = 52.5, ["Mega"] = 18.35, ["Mega|Ride"] = 123.79, ["Mega|Fly|Ride"] = 156.23}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 7.23, ["Fly"] = 74.82, ["Ride"] = 36.26, ["Fly|Ride"] = 46.92, ["Neon"] = 34.17, ["Neon|Ride"] = 59.47, ["Neon|Fly|Ride"] = 122.62, ["Mega"] = 211.32, ["Mega|Ride"] = 314.5, ["Mega|Fly|Ride"] = 311.29}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 6.56, ["Ride"] = 52.5, ["Neon"] = 83.43, ["Neon|Fly|Ride"] = 114.09, ["Mega"] = 389.41, ["Mega|Ride"] = 569.29, ["Mega|Fly|Ride"] = 1024.42}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 3.28, ["Ride"] = 28.77, ["Neon"] = 78.3, ["Mega"] = 579.96, ["Mega|Ride"] = 359.5, ["Mega|Fly|Ride"] = 479.07}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 15.74, ["Ride"] = 36.26, ["Fly|Ride"] = 232.93, ["Neon|Ride"] = 108.67, ["Neon|Fly|Ride"] = 398.72, ["Mega"] = 567.16, ["Mega|Ride"] = 479.75, ["Mega|Fly|Ride"] = 624.73}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 402.08, ["Neon"] = 1312.5, ["Neon|Ride"] = 2131.9, ["Neon|Fly|Ride"] = 1360.12, ["Mega|Ride"] = 4050.01, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 4.28, ["Ride"] = 21.19, ["Fly|Ride"] = 45.94, ["Neon"] = 51.31, ["Neon|Ride"] = 39.65, ["Neon|Fly|Ride"] = 211.74, ["Mega"] = 529.77, ["Mega|Ride"] = 213.23, ["Mega|Fly|Ride"] = 255.87}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 2.1, ["Ride"] = 52.24, ["Fly|Ride"] = 100.22, ["Neon"] = 28.67, ["Mega"] = 283.59, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.43, ["Ride"] = 31.47, ["Fly|Ride"] = 157.5, ["Neon"] = 27.57, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 162.33, ["Mega|Ride"] = 189, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Fly|Ride"] = 100.22, ["Neon"] = 9.09, ["Neon|Fly"] = 140.72, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 35.44, ["Mega|Fly"] = 125.81, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 136.47}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 31.48, ["Ride"] = 57.58, ["Neon"] = 181.83, ["Neon|Ride"] = 196.75, ["Neon|Fly|Ride"] = 319.85, ["Mega"] = 2493.75, ["Mega|Ride"] = 932.7, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 15.49, ["Ride"] = 24.94, ["Fly|Ride"] = 72.08, ["Neon"] = 7.76, ["Neon|Fly"] = 42.67, ["Neon|Ride"] = 33.06, ["Neon|Fly|Ride"] = 103.59, ["Mega"] = 47.24, ["Mega|Ride"] = 78.31, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 31.01, ["Neon"] = 5.24, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 155.76, ["Mega"] = 30.79, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 141.58}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 61.69, ["Ride"] = 27.62, ["Fly|Ride"] = 262.5, ["Neon"] = 22.32, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 85.3, ["Mega|Ride"] = 105.98, ["Mega|Fly|Ride"] = 284.65}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 57.68, ["Fly"] = 121.53, ["Ride"] = 105, ["Fly|Ride"] = 110.14, ["Neon"] = 284.62, ["Neon|Ride"] = 367.5, ["Neon|Fly|Ride"] = 718.6, ["Mega|Fly|Ride"] = 820.32}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 262.5, ["Ride"] = 282.63, ["Fly|Ride"] = 356.04, ["Neon"] = 1144.84, ["Neon|Ride"] = 1019.82, ["Neon|Fly|Ride"] = 1018.5, ["Mega"] = 12792.86, ["Mega|Fly|Ride"] = 5440.32}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.1, ["Neon"] = 10.4, ["Neon|Ride"] = 93.28, ["Mega"] = 76.13, ["Mega|Ride"] = 152.78, ["Mega|Fly|Ride"] = 399.79}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 3.93, ["Neon"] = 15.74, ["Neon|Fly|Ride"] = 1746.42, ["Mega"] = 101.07, ["Mega|Ride"] = 201.12, ["Mega|Fly|Ride"] = 412.59}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.1, ["Fly"] = 155.19, ["Ride"] = 91.88, ["Neon"] = 28.77, ["Mega"] = 475.79, ["Mega|Ride"] = 341.25}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 52.5, ["Neon"] = 6.41, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 84.96, ["Mega"] = 41.5, ["Mega|Ride"] = 61.72, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 6.57, ["Neon|Ride"] = 19.69, ["Mega"] = 53.32, ["Mega|Fly"] = 127.95}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Ride"] = 17.07, ["Fly|Ride"] = 45.4, ["Neon"] = 3.81, ["Neon|Ride"] = 44.01, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 29.01, ["Mega|Fly"] = 100.23, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 284.45}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 93.82, ["Ride"] = 15.9, ["Fly|Ride"] = 56.02, ["Neon"] = 8.5, ["Neon|Fly"] = 31.49, ["Neon|Ride"] = 29.29, ["Neon|Fly|Ride"] = 28.88, ["Mega"] = 127.95, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 31.86, ["Ride"] = 30.19, ["Fly|Ride"] = 138.58, ["Neon"] = 96.66, ["Neon|Fly|Ride"] = 114.09, ["Mega"] = 360.93, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 62.32, ["Fly"] = 582.75, ["Ride"] = 98.44, ["Fly|Ride"] = 91.88, ["Neon"] = 509.54, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 3109.32, ["Mega|Ride"] = 1562.88, ["Mega|Fly|Ride"] = 1365}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 131.25, ["Neon"] = 3.82, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 272.82, ["Mega"] = 42.56, ["Mega|Ride"] = 91.35}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 22.11, ["Ride"] = 11.94, ["Fly|Ride"] = 39.31, ["Neon"] = 3.89, ["Neon|Ride"] = 15.81, ["Neon|Fly|Ride"] = 38.04, ["Mega"] = 30.15, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.1, ["Ride"] = 42.66, ["Fly|Ride"] = 131.25, ["Neon"] = 26.25, ["Neon|Ride"] = 151.38, ["Mega"] = 581.44, ["Mega|Ride"] = 622.57, ["Mega|Fly|Ride"] = 490.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 251.73, ["Fly"] = 312.38, ["Ride"] = 282.08, ["Fly|Ride"] = 236.25, ["Neon|Ride"] = 1585.37, ["Mega"] = 6254.66, ["Mega|Fly|Ride"] = 6822.86}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 19.69, ["Fly"] = 209.89, ["Ride"] = 59.07, ["Fly|Ride"] = 126.66, ["Neon"] = 186.54, ["Neon|Ride"] = 327.3, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 609, ["Mega|Fly|Ride"] = 719.96}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 25.59, ["Fly|Ride"] = 57.58, ["Neon"] = 8.11, ["Neon|Ride"] = 28.8, ["Mega"] = 74.49, ["Mega|Ride"] = 104.9, ["Mega|Fly|Ride"] = 223.47}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 213.11, ["Ride"] = 16.01, ["Fly|Ride"] = 291.1, ["Neon"] = 15.73, ["Neon|Ride"] = 85.3, ["Mega"] = 211.32, ["Mega|Ride"] = 436.04}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 19.69, ["Fly"] = 260.14, ["Ride"] = 33.06, ["Fly|Ride"] = 59.07, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 295.68, ["Mega"] = 2558.58, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 77.44, ["Fly"] = 466.3, ["Ride"] = 98.44, ["Fly|Ride"] = 131.25, ["Neon"] = 424.26, ["Neon|Ride"] = 466.3, ["Neon|Fly|Ride"] = 431.82, ["Mega"] = 1399.04, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 221.87, ["Fly"] = 507.46, ["Ride"] = 249.38, ["Fly|Ride"] = 301.88, ["Neon"] = 979.2, ["Neon|Ride"] = 989.21, ["Neon|Fly|Ride"] = 1043.7, ["Mega|Fly|Ride"] = 4259.07}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 9.19, ["Fly"] = 39.38, ["Ride"] = 48.61, ["Fly|Ride"] = 199.35, ["Neon"] = 59.07, ["Neon|Ride"] = 112.76, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 350.44, ["Mega|Ride"] = 366.68, ["Mega|Fly|Ride"] = 444.96}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 24.92, ["Ride"] = 13.13, ["Fly|Ride"] = 40.51, ["Neon"] = 7.82, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 76.39, ["Mega"] = 63.98, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 139.93}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 33.48, ["Ride"] = 16.96, ["Fly|Ride"] = 48.98, ["Neon"] = 30.06, ["Neon|Ride"] = 38.83, ["Neon|Fly|Ride"] = 64.29, ["Mega"] = 170.46, ["Mega|Ride"] = 183.58, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 311.29, ["Ride"] = 288.75, ["Fly|Ride"] = 435.99, ["Neon"] = 1611.72, ["Neon|Ride"] = 1551.38, ["Mega|Fly|Ride"] = 6084.08}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 46.92, ["Neon"] = 3.94, ["Neon|Ride"] = 202.84, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 24.3, ["Mega|Ride"] = 118.12}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 13.01, ["Fly|Ride"] = 78.75, ["Neon"] = 16.69, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 249.38, ["Mega|Ride"] = 139.76, ["Mega|Fly|Ride"] = 231.42}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 12.47, ["Ride"] = 141.64, ["Fly|Ride"] = 65.63, ["Neon"] = 91.88, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 509.25, ["Mega"] = 367.49, ["Mega|Ride"] = 488.9, ["Mega|Fly|Ride"] = 562.58}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 61.51, ["Fly"] = 283.56, ["Ride"] = 65.63, ["Fly|Ride"] = 93.34, ["Neon|Ride"] = 465.93, ["Neon|Fly|Ride"] = 393.65, ["Mega|Fly|Ride"] = 1466.93}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 11.82, ["Fly"] = 25.45, ["Ride"] = 21.95, ["Fly|Ride"] = 57.58, ["Neon"] = 59.07, ["Neon|Ride"] = 61.43, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 711.09, ["Mega|Ride"] = 733.69, ["Mega|Fly|Ride"] = 388.5}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 42.66, ["Neon"] = 2.1, ["Neon|Ride"] = 71.44, ["Neon|Fly|Ride"] = 181.15, ["Mega"] = 18.36, ["Mega|Fly|Ride"] = 426.44}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.16, ["Ride"] = 17.05, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 68.11, ["Mega"] = 14.32, ["Mega|Ride"] = 31.5, ["Mega|Fly|Ride"] = 89.88}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 7.88, ["Ride"] = 47.44, ["Fly|Ride"] = 213.21, ["Neon"] = 21.32, ["Neon|Fly"] = 116.13, ["Neon|Ride"] = 50.75, ["Neon|Fly|Ride"] = 142.73, ["Mega"] = 124.27, ["Mega|Ride"] = 153.57, ["Mega|Fly|Ride"] = 225.75}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1244.24, ["Ride"] = 1307.25, ["Fly|Ride"] = 1365, ["Neon"] = 3959.79, ["Neon|Ride"] = 5543.58, ["Neon|Fly|Ride"] = 3412.5, ["Mega"] = 18336.43, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 446.25, ["Ride"] = 465.94, ["Fly|Ride"] = 525, ["Neon|Ride"] = 1833.44, ["Neon|Fly|Ride"] = 1874.25, ["Mega"] = 13990.13, ["Mega|Fly|Ride"] = 6211.69}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 246.75, ["Fly"] = 353.95, ["Ride"] = 293.35, ["Fly|Ride"] = 328.13, ["Neon"] = 577.5, ["Neon|Fly"] = 761.1, ["Neon|Ride"] = 782.42, ["Neon|Fly|Ride"] = 630, ["Mega|Fly|Ride"] = 2362.5}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 269, ["Fly"] = 408.28, ["Ride"] = 318.94, ["Fly|Ride"] = 406.77, ["Neon"] = 818.99, ["Neon|Fly"] = 3108.95, ["Neon|Ride"] = 708.75, ["Neon|Fly|Ride"] = 813.51, ["Mega"] = 5686.43, ["Mega|Fly|Ride"] = 2756.6}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.52, ["Ride"] = 12.8, ["Fly|Ride"] = 32.69, ["Neon"] = 4.55, ["Neon|Fly"] = 156.22, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 54.64, ["Mega"] = 51.85, ["Mega|Ride"] = 78.73, ["Mega|Fly|Ride"] = 114.09}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 229.69, ["Ride"] = 269.07, ["Fly|Ride"] = 341.25, ["Neon"] = 945, ["Neon|Ride"] = 852.77, ["Neon|Fly|Ride"] = 885.94, ["Mega"] = 2980.74, ["Mega|Ride"] = 4548.39, ["Mega|Fly|Ride"] = 2774.63}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 78.66, ["Ride"] = 17.07, ["Fly|Ride"] = 156.22, ["Neon"] = 6.54, ["Neon|Ride"] = 24.68, ["Mega"] = 65.63, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 231.67}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.12, ["Fly|Ride"] = 49.79, ["Neon"] = 8.54, ["Neon|Ride"] = 52.98, ["Neon|Fly|Ride"] = 71.45, ["Mega"] = 125.81, ["Mega|Ride"] = 132.56, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Neon"] = 2.63, ["Neon|Ride"] = 28.88, ["Mega"] = 31.49, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 41.93, ["Ride"] = 66.94, ["Fly|Ride"] = 425.33, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 2132.16, ["Mega|Ride"] = 638.59, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 14.44, ["Neon"] = 42.63, ["Neon|Fly|Ride"] = 284.65, ["Mega"] = 142.87, ["Mega|Ride"] = 327.3}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 45.85, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 17.05, ["Mega|Fly"] = 107.63, ["Mega|Ride"] = 142.87, ["Mega|Fly|Ride"] = 356.04}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.75, ["Fly|Ride"] = 32.82, ["Neon"] = 3.94, ["Neon|Fly"] = 86.44, ["Neon|Ride"] = 23.3, ["Neon|Fly|Ride"] = 53.32, ["Mega"] = 39.25, ["Mega|Fly"] = 157.8, ["Mega|Ride"] = 74.62, ["Mega|Fly|Ride"] = 147}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 2.1, ["Fly"] = 57.59, ["Ride"] = 30.49, ["Fly|Ride"] = 52.5, ["Neon"] = 26.29, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 251.69, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 426.44}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 10.13, ["Ride"] = 23.89, ["Neon"] = 131.25, ["Neon|Ride"] = 142.86, ["Neon|Fly|Ride"] = 137.58, ["Mega"] = 288.75, ["Mega|Ride"] = 341.15, ["Mega|Fly|Ride"] = 314.5}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 19.69, ["Fly|Ride"] = 52.5, ["Neon"] = 22.57, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 309.75, ["Mega|Ride"] = 426.44, ["Mega|Fly|Ride"] = 426.44}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 17.3, ["Fly|Ride"] = 84, ["Neon"] = 2.1, ["Neon|Ride"] = 25.59, ["Neon|Fly|Ride"] = 170.58, ["Mega"] = 44.63, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 185.52}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 146.87, ["Fly"] = 202.86, ["Ride"] = 166.69, ["Fly|Ride"] = 249.38, ["Neon"] = 1231.17, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 801.98, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 4264.3, ["Mega|Fly|Ride"] = 3269.65}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 13.13, ["Fly|Ride"] = 48.69, ["Neon"] = 2.1, ["Neon|Ride"] = 19.63, ["Neon|Fly|Ride"] = 62.97, ["Mega"] = 25.59, ["Mega|Ride"] = 31.5, ["Mega|Fly|Ride"] = 84.69}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 3.93, ["Fly"] = 93.28, ["Ride"] = 87.45, ["Fly|Ride"] = 94.5, ["Neon"] = 53.82, ["Neon|Ride"] = 115.14, ["Mega"] = 293.19, ["Mega|Ride"] = 318.76, ["Mega|Fly|Ride"] = 343.94}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 24.07, ["Ride"] = 69.25, ["Fly|Ride"] = 170.63, ["Neon"] = 159.45, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 430.71, ["Mega"] = 696.94, ["Mega|Ride"] = 711.09, ["Mega|Fly|Ride"] = 812.36}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 161.14, ["Fly"] = 206.07, ["Ride"] = 196.8, ["Fly|Ride"] = 274.02, ["Neon"] = 656.25, ["Neon|Ride"] = 531.49, ["Neon|Fly|Ride"] = 746.27, ["Mega|Ride"] = 2940.24, ["Mega|Fly|Ride"] = 2985.01}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 8.93, ["Neon"] = 42.66, ["Neon|Ride"] = 100.22, ["Mega"] = 326.17, ["Mega|Ride"] = 347.55, ["Mega|Fly|Ride"] = 711.09}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 10.5, ["Ride"] = 141, ["Fly|Ride"] = 638.51, ["Neon"] = 156.06, ["Neon|Ride"] = 338.58, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 614.25, ["Mega|Ride"] = 898.89, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 971.25, ["Fly"] = 1439.82, ["Ride"] = 984.38, ["Fly|Ride"] = 1089.38, ["Neon|Ride"] = 6395.67, ["Neon|Fly|Ride"] = 3279.94, ["Mega"] = 17057.14, ["Mega|Fly|Ride"] = 14583.19}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 5.24, ["Fly"] = 15.69, ["Ride"] = 23.63, ["Fly|Ride"] = 45.94, ["Neon"] = 26.17, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 78.11, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 134.34, ["Mega|Fly"] = 569.29, ["Mega|Ride"] = 160.13, ["Mega|Fly|Ride"] = 332.62}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 2.1, ["Fly"] = 14072.15, ["Ride"] = 35.55, ["Neon"] = 33.06, ["Neon|Ride"] = 63.95, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 284.65, ["Mega|Ride"] = 223.9, ["Mega|Fly|Ride"] = 426.44}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Fly"] = 93.19, ["Ride"] = 16.42, ["Fly|Ride"] = 942.38, ["Neon"] = 6.56, ["Neon|Ride"] = 30.87, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 57.75, ["Mega|Ride"] = 202.54, ["Mega|Fly|Ride"] = 327.3}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 7.88, ["Ride"] = 33.08, ["Fly|Ride"] = 125.79, ["Neon"] = 76.13, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 139.93, ["Mega"] = 341.16, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 380.04}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 16.49, ["Ride"] = 15.74, ["Fly|Ride"] = 38.99, ["Neon"] = 10.02, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 27.74, ["Neon|Fly|Ride"] = 78.31, ["Mega"] = 198.12, ["Mega|Fly|Ride"] = 219.08}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 17.49, ["Neon"] = 78.75, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 69.86, ["Mega"] = 65.78, ["Mega|Ride"] = 88.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 94.65, ["Ride"] = 213.21, ["Fly|Ride"] = 264.36, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 782.51, ["Mega|Fly|Ride"] = 3083.1}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 26.22, ["Neon"] = 9.64, ["Neon|Fly"] = 57.58, ["Neon|Ride"] = 20.9, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 57.75, ["Mega|Fly"] = 142.87, ["Mega|Ride"] = 100.23, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 2.1, ["Fly"] = 408.19, ["Ride"] = 24.53, ["Neon"] = 26.25, ["Neon|Ride"] = 313.38, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 177.19, ["Mega|Ride"] = 170.4, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.1, ["Fly"] = 51.42, ["Ride"] = 24.93, ["Neon"] = 30.19, ["Neon|Ride"] = 49.05, ["Neon|Fly|Ride"] = 203.03, ["Mega"] = 78.66, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 325.18}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 91.88, ["Fly"] = 262.5, ["Ride"] = 157.4, ["Fly|Ride"] = 310.07, ["Neon"] = 388.49, ["Neon|Ride"] = 426.39, ["Neon|Fly|Ride"] = 546, ["Mega"] = 1491.46, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1439.82}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 19.67, ["Ride"] = 98.09, ["Fly|Ride"] = 530.25, ["Neon"] = 97.01, ["Neon|Ride"] = 204.02, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 575.36, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 22.31, ["Ride"] = 17.07, ["Neon"] = 78.69, ["Neon|Ride"] = 132.57, ["Neon|Fly|Ride"] = 191.9, ["Mega"] = 393.74, ["Mega|Ride"] = 351.75, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.48, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.33, ["Mega"] = 18.37, ["Mega|Ride"] = 74.65}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 65.63, ["Fly"] = 142.86, ["Ride"] = 98.88, ["Fly|Ride"] = 196.88, ["Neon"] = 308.44, ["Neon|Fly"] = 353.91, ["Neon|Ride"] = 339.62, ["Neon|Fly|Ride"] = 334.15, ["Mega|Fly|Ride"] = 1269.19}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.25, ["Neon"] = 4.69, ["Neon|Fly|Ride"] = 588, ["Mega"] = 57.59}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 14.26, ["Fly"] = 26.25, ["Ride"] = 20.96, ["Fly|Ride"] = 69.28, ["Neon"] = 44.83, ["Neon|Ride"] = 62.97, ["Neon|Fly|Ride"] = 242.51, ["Mega"] = 296.63, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 36.91, ["Ride"] = 52.5, ["Fly|Ride"] = 97.21, ["Neon"] = 211.76, ["Neon|Ride"] = 188.99, ["Neon|Fly|Ride"] = 232.51, ["Mega"] = 840, ["Mega|Ride"] = 1021.31, ["Mega|Fly|Ride"] = 1053.15}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 10.64, ["Ride"] = 14.32, ["Fly|Ride"] = 25.59, ["Neon"] = 2.1, ["Neon|Fly"] = 31.47, ["Neon|Ride"] = 10.5, ["Neon|Fly|Ride"] = 36.4, ["Mega"] = 19.69, ["Mega|Fly"] = 33.06, ["Mega|Ride"] = 21.11, ["Mega|Fly|Ride"] = 57.7}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 24.94, ["Fly|Ride"] = 98.65, ["Neon"] = 13.01, ["Neon|Ride"] = 21.06, ["Neon|Fly|Ride"] = 96.93, ["Mega"] = 156.23, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 409.4}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 14.43, ["Ride"] = 26.25, ["Fly|Ride"] = 71.44, ["Neon"] = 103.94, ["Neon|Ride"] = 311.26, ["Neon|Fly|Ride"] = 622.42, ["Mega"] = 505.71, ["Mega|Ride"] = 507.98, ["Mega|Fly|Ride"] = 590.62}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 213.21, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 15.44, ["Mega|Ride"] = 38.27, ["Mega|Fly|Ride"] = 332.4}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.1, ["Fly"] = 210, ["Ride"] = 20.98, ["Fly|Ride"] = 59.07, ["Neon"] = 16.99, ["Neon|Ride"] = 68.25, ["Neon|Fly|Ride"] = 170.57, ["Mega"] = 382.74, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 282.19, ["Mega|Fly|Ride"] = 425.38}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 8.74, ["Fly"] = 42.56, ["Ride"] = 17.43, ["Fly|Ride"] = 36.26, ["Neon"] = 49.79, ["Neon|Ride"] = 76.89, ["Neon|Fly|Ride"] = 114.09, ["Mega|Fly|Ride"] = 336.84}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 23.33, ["Fly|Ride"] = 78.89, ["Neon"] = 15.58, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 39.2, ["Mega"] = 157.5, ["Mega|Ride"] = 216.57, ["Mega|Fly|Ride"] = 236.65}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 11.82, ["Fly"] = 2132.16, ["Ride"] = 30.19, ["Fly|Ride"] = 311.26, ["Neon"] = 92.17, ["Neon|Ride"] = 194.69, ["Neon|Fly|Ride"] = 425.38, ["Mega"] = 314.47, ["Mega|Ride"] = 374.73, ["Mega|Fly|Ride"] = 348.16}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 17.71, ["Fly|Ride"] = 126.3, ["Neon"] = 5.52, ["Neon|Ride"] = 32.82, ["Mega"] = 75.45, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 237.92}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Mega"] = 17.9, ["Mega|Ride"] = 114.18, ["Mega|Fly|Ride"] = 426.44}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 31.42}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 45.87, ["Fly"] = 91.88, ["Ride"] = 67.17, ["Fly|Ride"] = 207.87, ["Neon"] = 218, ["Neon|Ride"] = 255.61, ["Neon|Fly|Ride"] = 1066.09, ["Mega|Ride"] = 1137.51, ["Mega|Fly|Ride"] = 750.75}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.59, ["Neon"] = 2.1, ["Neon|Ride"] = 65.63, ["Mega"] = 21, ["Mega|Ride"] = 71.44, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 453.85, ["Fly"] = 466.3, ["Ride"] = 511.88, ["Fly|Ride"] = 654.94, ["Neon"] = 1606.4, ["Neon|Ride"] = 2345.09, ["Neon|Fly|Ride"] = 2196.12, ["Mega"] = 17057.14, ["Mega|Fly|Ride"] = 5678.97}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 2.1, ["Fly"] = 49.88, ["Ride"] = 38.96, ["Fly|Ride"] = 78.89, ["Neon"] = 22.93, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 202.86, ["Mega|Fly|Ride"] = 520.42}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 19.69, ["Fly|Ride"] = 42, ["Neon"] = 22.86, ["Neon|Ride"] = 35.47, ["Neon|Fly|Ride"] = 86.26, ["Mega"] = 151.1, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 15.7, ["Ride"] = 59.06, ["Fly|Ride"] = 85.32, ["Neon"] = 84.06, ["Neon|Ride"] = 85.2, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 796.37, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 518.44}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 31.49, ["Fly|Ride"] = 393.75, ["Neon"] = 26.24, ["Neon|Ride"] = 71.44, ["Mega"] = 210, ["Mega|Ride"] = 145.01, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 10.49, ["Ride"] = 50.11, ["Fly|Ride"] = 156.22, ["Neon"] = 75.28, ["Neon|Fly"] = 108.94, ["Neon|Ride"] = 115.59, ["Neon|Fly|Ride"] = 547.97, ["Mega"] = 454.16, ["Mega|Ride"] = 311.29, ["Mega|Fly|Ride"] = 488.92}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.92, ["Fly"] = 105, ["Ride"] = 25.03, ["Fly|Ride"] = 131.25, ["Neon"] = 15.51, ["Neon|Ride"] = 56.81, ["Neon|Fly|Ride"] = 186.56, ["Mega"] = 157.5, ["Mega|Fly"] = 492.54, ["Mega|Ride"] = 275.63}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 28.8, ["Ride"] = 14, ["Fly|Ride"] = 76.76, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 11.64, ["Neon|Fly|Ride"] = 59.76, ["Mega"] = 12.99, ["Mega|Fly"] = 37.22, ["Mega|Ride"] = 28.77, ["Mega|Fly|Ride"] = 84}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 4.66, ["Fly"] = 52.5, ["Ride"] = 31.4, ["Fly|Ride"] = 157.94, ["Neon"] = 16.01, ["Neon|Fly"] = 389.36, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 112.22, ["Mega|Ride"] = 223.9, ["Mega|Fly|Ride"] = 366.19}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 247.58, ["Ride"] = 284.62, ["Fly|Ride"] = 359.63, ["Neon"] = 1480.5, ["Neon|Ride"] = 989.63, ["Neon|Fly|Ride"] = 1082.82, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 74.38, ["Ride"] = 101.4, ["Fly|Ride"] = 7816.57, ["Neon"] = 383.75, ["Neon|Ride"] = 405.07, ["Neon|Fly|Ride"] = 639.65, ["Mega"] = 4264.3, ["Mega|Ride"] = 1705.72, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 28.81, ["Ride"] = 11.63, ["Fly|Ride"] = 22.16, ["Neon"] = 16.01, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 59.07, ["Mega|Fly"] = 212.17, ["Mega|Ride"] = 92.77, ["Mega|Fly|Ride"] = 157.8}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 12.79, ["Ride"] = 12.8, ["Fly|Ride"] = 34.99, ["Neon"] = 4.5, ["Neon|Fly"] = 19.69, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 52.76, ["Mega"] = 59.72, ["Mega|Fly"] = 142.87, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 150.81}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 17.04, ["Fly|Ride"] = 98.44, ["Neon"] = 12.42, ["Neon|Fly|Ride"] = 213.23, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 202.86}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 223.13, ["Fly"] = 131.25, ["Ride"] = 258.8, ["Fly|Ride"] = 312.31, ["Neon"] = 2177.55, ["Neon|Ride"] = 1108.59, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 3938.08}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 16.67, ["Ride"] = 13.96, ["Fly|Ride"] = 27.57, ["Neon"] = 15.52, ["Neon|Fly"] = 156.22, ["Neon|Ride"] = 24.43, ["Neon|Fly|Ride"] = 83.1, ["Mega"] = 264.66, ["Mega|Ride"] = 213.23, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Fly|Ride"] = 213.21, ["Neon"] = 16.01, ["Neon|Ride"] = 75.7, ["Mega"] = 143.07, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 255.87}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 16.01, ["Neon"] = 6.98, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 85.24, ["Mega"] = 26.25, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 10.5, ["Fly"] = 54.6, ["Ride"] = 19.88, ["Fly|Ride"] = 55.13, ["Neon"] = 148.16, ["Neon|Ride"] = 74.82, ["Neon|Fly|Ride"] = 314.46, ["Mega"] = 576.95, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 436.41}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 40.5, ["Fly"] = 85.3, ["Ride"] = 67.55, ["Fly|Ride"] = 169.15, ["Neon"] = 90.86, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 263.55, ["Mega"] = 402.95, ["Mega|Fly"] = 2238.76, ["Mega|Ride"] = 324.19, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 21, ["Fly"] = 156.23, ["Ride"] = 39.38, ["Fly|Ride"] = 94.54, ["Neon"] = 90.57, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 208.38, ["Mega|Ride"] = 783.12, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 12.07, ["Ride"] = 12.52, ["Fly|Ride"] = 29.98, ["Neon"] = 2.1, ["Neon|Fly"] = 22.91, ["Neon|Ride"] = 12.5, ["Neon|Fly|Ride"] = 46.34, ["Mega"] = 17.03, ["Mega|Ride"] = 38.07, ["Mega|Fly|Ride"] = 73.5}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 184.07, ["Fly"] = 262.5, ["Ride"] = 199.32, ["Fly|Ride"] = 242.82, ["Neon"] = 872.55, ["Neon|Ride"] = 786.19, ["Neon|Fly|Ride"] = 954.15, ["Mega|Fly|Ride"] = 2972.82}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 6.57, ["Fly"] = 65.63, ["Ride"] = 36.01, ["Fly|Ride"] = 106.61, ["Neon"] = 78.88, ["Neon|Ride"] = 114.07, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 250.55, ["Mega|Ride"] = 311.26, ["Mega|Fly|Ride"] = 387.19}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 21.2, ["Ride"] = 19.69, ["Fly|Ride"] = 59.07, ["Neon"] = 7.88, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 57.59, ["Mega"] = 61.69, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 146.22}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.8, ["Ride"] = 15.74, ["Fly|Ride"] = 42.53, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 20.11, ["Neon|Fly|Ride"] = 96.42, ["Mega"] = 14.43, ["Mega|Fly"] = 127.95, ["Mega|Ride"] = 33.92, ["Mega|Fly|Ride"] = 99.8}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 141.91, ["Neon"] = 14.83, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 284.61, ["Mega"] = 167.99, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 8.52, ["Fly"] = 18.67, ["Ride"] = 27.44, ["Fly|Ride"] = 48.98, ["Neon"] = 31.49, ["Neon|Ride"] = 53.48, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 388.06, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 5.25, ["Ride"] = 39.38, ["Neon"] = 53.64, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 275.63, ["Mega|Ride"] = 185.21, ["Mega|Fly|Ride"] = 311.29}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 19.06, ["Neon"] = 2.1, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 19.2, ["Mega"] = 18.9, ["Mega|Ride"] = 57.58, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 6.06, ["Ride"] = 24.75, ["Fly|Ride"] = 95.94, ["Neon"] = 23.45, ["Neon|Fly"] = 102.27, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 114.06, ["Mega"] = 118.13, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 254.81}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Ride"] = 70.46, ["Mega"] = 18.15, ["Mega|Ride"] = 56.66, ["Mega|Fly|Ride"] = 127.95}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40, ["Ride"] = 15.9, ["Fly|Ride"] = 44.58, ["Neon"] = 3.94, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 106.32, ["Mega"] = 48.96, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1102.5, ["Ride"] = 1042.13, ["Fly|Ride"] = 1457.16, ["Neon"] = 4507.79, ["Neon|Fly|Ride"] = 3806.25, ["Mega|Fly|Ride"] = 15456.97}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13, ["Fly|Ride"] = 28.88, ["Neon"] = 17.07, ["Neon|Fly"] = 35.44, ["Neon|Ride"] = 28.77, ["Neon|Fly|Ride"] = 68.23, ["Mega|Ride"] = 213.23, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 78.12, ["Neon"] = 4.87, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 27.74, ["Mega|Fly"] = 315, ["Mega|Ride"] = 103.37, ["Mega|Fly|Ride"] = 244.13}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 4.87, ["Ride"] = 17.49, ["Fly|Ride"] = 39.29, ["Neon"] = 34.78, ["Neon|Ride"] = 37.09, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 362.48, ["Mega|Ride"] = 228.16, ["Mega|Fly|Ride"] = 280.09}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 12.84, ["Fly|Ride"] = 28.88, ["Neon"] = 7.88, ["Neon|Fly"] = 24.45, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 40.8, ["Mega"] = 61.68, ["Mega|Fly"] = 185.52, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 140.44}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 46.65, ["Ride"] = 83.15, ["Fly|Ride"] = 373.04, ["Neon"] = 241.98, ["Neon|Ride"] = 341.25, ["Mega"] = 1060.75, ["Mega|Ride"] = 740.25, ["Mega|Fly|Ride"] = 976.54}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 28.7, ["Ride"] = 15.65, ["Fly|Ride"] = 59.07, ["Neon"] = 3.94, ["Neon|Ride"] = 17.16, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 55.99, ["Mega|Ride"] = 125.78, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 73.41, ["Ride"] = 16.49, ["Fly|Ride"] = 39.38, ["Neon"] = 25.41, ["Neon|Fly"] = 46.65, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 122.58, ["Mega"] = 104.99, ["Mega|Ride"] = 140.74, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 131.24, ["Fly|Ride"] = 65.85, ["Neon"] = 3.93, ["Neon|Fly"] = 62.97, ["Neon|Ride"] = 284.65, ["Mega"] = 78.75}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.52, ["Neon"] = 3.65, ["Neon|Ride"] = 19.57, ["Neon|Fly|Ride"] = 90.2, ["Mega"] = 32.28, ["Mega|Fly"] = 108.94, ["Mega|Ride"] = 57.52, ["Mega|Fly|Ride"] = 171.94}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 13.13, ["Fly"] = 14.42, ["Ride"] = 15.74, ["Fly|Ride"] = 31.63, ["Neon|Ride"] = 118.92, ["Neon|Fly|Ride"] = 91.88, ["Mega|Ride"] = 527.72, ["Mega|Fly|Ride"] = 394}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 759.94, ["Ride"] = 735, ["Fly|Ride"] = 937.13, ["Neon"] = 1904.44, ["Neon|Ride"] = 1764, ["Neon|Fly|Ride"] = 1903.13, ["Mega"] = 7818.57, ["Mega|Fly|Ride"] = 4725}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 21.17, ["Ride"] = 12.8, ["Fly|Ride"] = 142.86, ["Neon"] = 3.63, ["Neon|Fly"] = 28.23, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 59.07, ["Mega|Ride"] = 41.42, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 3.94, ["Fly"] = 19.69, ["Ride"] = 17.43, ["Fly|Ride"] = 116.82, ["Neon"] = 28.71, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 144.38, ["Mega|Ride"] = 195.44, ["Mega|Fly|Ride"] = 332.62}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 48.44, ["Fly"] = 127.94, ["Ride"] = 67.33, ["Fly|Ride"] = 142.86, ["Neon"] = 466.3, ["Neon|Ride"] = 307.13, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 2954.25, ["Mega|Fly|Ride"] = 1349.65}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 26.25, ["Ride"] = 44.61, ["Fly|Ride"] = 102.38, ["Neon"] = 142.86, ["Neon|Ride"] = 159.91, ["Neon|Fly|Ride"] = 597.01, ["Mega"] = 638.59, ["Mega|Ride"] = 715.84, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 13.13, ["Ride"] = 28.8, ["Fly|Ride"] = 212.19, ["Neon"] = 65.58, ["Neon|Ride"] = 127.94, ["Neon|Fly|Ride"] = 142.85, ["Mega"] = 341.15, ["Mega|Ride"] = 367.4, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 31.4, ["Fly"] = 114.02, ["Ride"] = 91.68, ["Neon"] = 65.58, ["Neon|Ride"] = 357.89, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 306.48, ["Mega|Ride"] = 357.93, ["Mega|Fly|Ride"] = 532.23}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 16.01, ["Neon"] = 177.85, ["Neon|Ride"] = 284.45, ["Neon|Fly|Ride"] = 525, ["Mega"] = 652.98, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 733.62}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 14.44}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 3.94, ["Ride"] = 16.37, ["Neon"] = 40.35, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 36.15, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 210, ["Mega|Ride"] = 195.08, ["Mega|Fly|Ride"] = 236.67}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Neon"] = 31.82, ["Mega"] = 424.26}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 49.22, ["Fly"] = 106.6, ["Ride"] = 66.93, ["Fly|Ride"] = 125.15, ["Neon"] = 210, ["Neon|Ride"] = 236.04, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 582.75, ["Mega|Fly|Ride"] = 603.17}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.1, ["Fly"] = 15.53, ["Ride"] = 14.43, ["Fly|Ride"] = 33.34, ["Neon"] = 14.99, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 78.1, ["Mega"] = 142.87, ["Mega|Ride"] = 142.87, ["Mega|Fly|Ride"] = 223.02}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 2.63, ["Fly"] = 213.21, ["Ride"] = 23.61, ["Fly|Ride"] = 83.94, ["Neon"] = 13.13, ["Neon|Fly"] = 2331.41, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 122.62, ["Mega"] = 114.09, ["Mega|Ride"] = 145.69, ["Mega|Fly|Ride"] = 242.93}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.82, ["Neon|Ride"] = 42.66, ["Mega"] = 30.19, ["Mega|Ride"] = 156.23}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 39.37, ["Fly"] = 148.32, ["Ride"] = 48.61, ["Fly|Ride"] = 106.51, ["Neon"] = 105, ["Neon|Ride"] = 185.69, ["Neon|Fly|Ride"] = 356.08, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Ride"] = 28.81, ["Fly|Ride"] = 71.44, ["Neon"] = 5.25, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 84}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 3.92, ["Ride"] = 186.54, ["Neon"] = 62.99, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 298.52, ["Mega"] = 262.26, ["Mega|Ride"] = 248.07, ["Mega|Fly|Ride"] = 984}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 15.74, ["Fly|Ride"] = 57.58, ["Neon"] = 10.43, ["Neon|Ride"] = 33.06, ["Neon|Fly|Ride"] = 59.07, ["Mega|Ride"] = 164.73, ["Mega|Fly|Ride"] = 233.19}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 21.31, ["Neon"] = 78.12, ["Neon|Ride"] = 127.94, ["Mega"] = 288.75, ["Mega|Ride"] = 327.3, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 18.35, ["Neon|Ride"] = 109.59, ["Neon|Fly|Ride"] = 213.23, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 314.5}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 32.8, ["Ride"] = 137.82, ["Neon"] = 161.43, ["Neon|Ride"] = 368.33, ["Mega"] = 1038.36, ["Mega|Ride"] = 954.15, ["Mega|Fly|Ride"] = 735}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 13.13, ["Ride"] = 38.96, ["Neon"] = 39.38, ["Neon|Ride"] = 590.63, ["Mega"] = 301.82, ["Mega|Ride"] = 769.13, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 3.56, ["Ride"] = 105, ["Neon"] = 22.3, ["Neon|Ride"] = 393.75, ["Mega"] = 408.19, ["Mega|Ride"] = 424.31, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 13.13, ["Ride"] = 105, ["Fly|Ride"] = 210, ["Neon"] = 213.21, ["Neon|Ride"] = 852.77, ["Mega"] = 367.5, ["Mega|Ride"] = 511.72, ["Mega|Fly|Ride"] = 583.16}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.94, ["Ride"] = 52.5, ["Neon"] = 46.65, ["Mega"] = 711.09, ["Mega|Fly|Ride"] = 569.29}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 22.94, ["Ride"] = 14.44, ["Fly|Ride"] = 58.17, ["Neon"] = 6.39, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 55.12, ["Mega"] = 28.88, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 147.13}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 3.93, ["Ride"] = 14.44, ["Neon"] = 15.72, ["Neon|Fly"] = 466.3, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 205.09, ["Mega"] = 147.06, ["Mega|Ride"] = 189.78, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 17.05, ["Fly|Ride"] = 44.56, ["Neon"] = 4.24, ["Neon|Fly"] = 33.06, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 64.56, ["Mega"] = 30.18, ["Mega|Ride"] = 47.25, ["Mega|Fly|Ride"] = 142.85}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Fly"] = 59.07, ["Ride"] = 23.05, ["Fly|Ride"] = 65.63, ["Neon"] = 12.85, ["Neon|Ride"] = 121.53, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 359.85, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 377.41}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 142.85, ["Neon"] = 32.82, ["Neon|Ride"] = 135.39, ["Neon|Fly|Ride"] = 243.08, ["Mega"] = 426.44, ["Mega|Fly|Ride"] = 932.7}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 21.17, ["Fly|Ride"] = 45.93, ["Neon"] = 13.12, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 28.61, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 185.07, ["Mega|Ride"] = 426.44, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 14.44, ["Fly|Ride"] = 59.36, ["Neon"] = 7.88, ["Neon|Ride"] = 79.96, ["Mega"] = 97.39, ["Mega|Ride"] = 493.61, ["Mega|Fly|Ride"] = 497.87}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 2.1, ["Fly"] = 131.24, ["Ride"] = 22.62, ["Neon"] = 12.46, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 54.38, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 89.15, ["Mega|Ride"] = 190.08, ["Mega|Fly|Ride"] = 284.65}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 8.55, ["Ride"] = 60.38, ["Fly|Ride"] = 281.43, ["Neon"] = 52.5, ["Neon|Ride"] = 132.65, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 261.19, ["Mega|Ride"] = 368.58, ["Mega|Fly|Ride"] = 426.02}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 56.44, ["Fly"] = 100.22, ["Ride"] = 88.51, ["Fly|Ride"] = 118.13, ["Neon"] = 212.63, ["Neon|Ride"] = 231, ["Neon|Fly|Ride"] = 311.29, ["Mega"] = 959.6, ["Mega|Ride"] = 1009.59, ["Mega|Fly|Ride"] = 912.19}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 28.8, ["Mega"] = 27.3, ["Mega|Fly"] = 85.3, ["Mega|Ride"] = 71.14, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 14.44, ["Ride"] = 131.25, ["Neon"] = 85.29, ["Mega"] = 312.38, ["Mega|Ride"] = 466.36, ["Mega|Fly|Ride"] = 852.87}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 39.11, ["Ride"] = 73.5, ["Fly|Ride"] = 1043.57, ["Neon"] = 210, ["Neon|Ride"] = 279.79, ["Neon|Fly|Ride"] = 626.85, ["Mega|Ride"] = 1265.15, ["Mega|Fly|Ride"] = 1251.58}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 3.94, ["Fly"] = 190.32, ["Ride"] = 23.63, ["Fly|Ride"] = 93.18, ["Neon"] = 16.68, ["Neon|Ride"] = 135.71, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 141.75, ["Mega|Ride"] = 217.67, ["Mega|Fly|Ride"] = 277.19}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 18.38, ["Fly|Ride"] = 79.19, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Mega"] = 15.72, ["Mega|Ride"] = 39.25, ["Mega|Fly|Ride"] = 122.07}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 19.66, ["Ride"] = 16.01, ["Fly|Ride"] = 49.05, ["Neon"] = 6.56, ["Neon|Fly"] = 74.62, ["Neon|Ride"] = 23.23, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 260.01, ["Mega|Fly"] = 213.23, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 211.03}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 16.79, ["Ride"] = 16.83, ["Fly|Ride"] = 48.47, ["Neon"] = 2.1, ["Neon|Fly"] = 78.01, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 17.52, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Ride"] = 10.5, ["Fly|Ride"] = 92.76, ["Neon"] = 2.1, ["Neon|Fly"] = 56.9, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 28.88, ["Mega|Fly"] = 168, ["Mega|Ride"] = 42.62, ["Mega|Fly|Ride"] = 168.19}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 63.98, ["Mega"] = 21, ["Mega|Ride"] = 98.84, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 5.25, ["Ride"] = 157.5, ["Fly|Ride"] = 362.44, ["Neon"] = 31.49, ["Neon|Ride"] = 40.43, ["Neon|Fly|Ride"] = 639.65, ["Mega"] = 131.25, ["Mega|Ride"] = 213.19, ["Mega|Fly|Ride"] = 915.48}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 5.25, ["Ride"] = 37.32, ["Fly|Ride"] = 70.38, ["Neon"] = 40.66, ["Neon|Fly"] = 76.76, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 212.17, ["Mega"] = 470.15, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 4.6, ["Fly"] = 17.07, ["Ride"] = 25.59, ["Fly|Ride"] = 40.47, ["Neon"] = 21.19, ["Neon|Fly"] = 105.77, ["Neon|Ride"] = 33.84, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 195.57, ["Mega|Ride"] = 305.67, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 105.99, ["Ride"] = 98.9, ["Fly|Ride"] = 196.87, ["Neon"] = 212.63, ["Neon|Ride"] = 531.92, ["Mega"] = 1336.86, ["Mega|Ride"] = 1507.44, ["Mega|Fly|Ride"] = 1447.74}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 11.79, ["Ride"] = 42, ["Fly|Ride"] = 100.22, ["Neon"] = 49.83, ["Neon|Fly"] = 127.94, ["Mega"] = 571.7, ["Mega|Fly"] = 654.59, ["Mega|Ride"] = 572.92}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 12.64, ["Fly|Ride"] = 46.91, ["Neon"] = 2.1, ["Neon|Fly"] = 42.61, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 45.57, ["Mega"] = 28.8, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 9.19, ["Ride"] = 14.43, ["Fly|Ride"] = 28.8, ["Neon"] = 3.94, ["Neon|Fly"] = 20.25, ["Neon|Ride"] = 15.68, ["Neon|Fly|Ride"] = 31.49, ["Mega"] = 31.95, ["Mega|Ride"] = 52.41, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 397.69, ["Ride"] = 482.37, ["Fly|Ride"] = 417.38, ["Neon|Fly|Ride"] = 1760.96, ["Mega|Fly|Ride"] = 6965.72}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 11.81, ["Ride"] = 87.93, ["Fly|Ride"] = 131.25, ["Neon"] = 26.25, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 284.65, ["Mega"] = 505.21, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 326.82}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.89, ["Ride"] = 15.74, ["Fly|Ride"] = 44.77, ["Neon"] = 4.69, ["Neon|Ride"] = 15.54, ["Neon|Fly|Ride"] = 30.19, ["Mega"] = 26.84, ["Mega|Ride"] = 46.66, ["Mega|Fly|Ride"] = 101.22}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 52.5, ["Ride"] = 117.5, ["Fly|Ride"] = 185.5, ["Neon"] = 204.75, ["Neon|Ride"] = 259.7, ["Neon|Fly|Ride"] = 351.75, ["Mega"] = 848.75, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 855.75}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 16.94, ["Ride"] = 16.01, ["Fly|Ride"] = 44.61, ["Neon"] = 8.38, ["Neon|Fly"] = 69.57, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 77.52, ["Mega|Fly"] = 142.85, ["Mega|Ride"] = 106.52, ["Mega|Fly|Ride"] = 182.44}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly"] = 42.66, ["Ride"] = 31.91, ["Fly|Ride"] = 156.22, ["Neon"] = 2.1, ["Neon|Ride"] = 17, ["Neon|Fly|Ride"] = 55.44, ["Mega"] = 12.48, ["Mega|Ride"] = 46.92, ["Mega|Fly|Ride"] = 237.71}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 39.29, ["Fly"] = 144.24, ["Ride"] = 70.88, ["Neon"] = 157.5, ["Neon|Fly"] = 459.44, ["Neon|Ride"] = 144.98, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1088.91, ["Mega|Ride"] = 631.14, ["Mega|Fly|Ride"] = 701.81}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 42.45, ["Neon"] = 7.43, ["Neon|Ride"] = 55.44, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 56.58, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 26.98, ["Fly"] = 106.61, ["Ride"] = 52.5, ["Fly|Ride"] = 208.57, ["Neon"] = 142.85, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 284.65, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 895.52}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.1, ["Ride"] = 45.85, ["Neon"] = 24.94, ["Neon|Ride"] = 426.39, ["Mega"] = 104.81, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 71.44, ["Ride"] = 71.44, ["Neon"] = 13.12, ["Neon|Ride"] = 39.3, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 185.52, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 21.25, ["Fly"] = 57.59, ["Ride"] = 37.32, ["Fly|Ride"] = 52.5, ["Neon"] = 399.26, ["Mega"] = 2046.86, ["Mega|Ride"] = 2798.04, ["Mega|Fly|Ride"] = 1279.29}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 99.01, ["Ride"] = 19.52, ["Fly|Ride"] = 242.49, ["Neon"] = 3.29, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 100.22, ["Mega"] = 31.49, ["Mega|Ride"] = 90.17, ["Mega|Fly|Ride"] = 304.49}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 17.49, ["Ride"] = 15.01, ["Fly|Ride"] = 39.38, ["Neon"] = 6.41, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 226.02, ["Mega|Ride"] = 213.23, ["Mega|Fly|Ride"] = 284.65}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 8.28, ["Fly"] = 14.44, ["Ride"] = 141.74, ["Neon"] = 70.66, ["Neon|Ride"] = 108.89, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 324.64, ["Mega|Ride"] = 260.19, ["Mega|Fly|Ride"] = 442.43}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 22.31, ["Ride"] = 59.47, ["Fly|Ride"] = 93.82, ["Neon"] = 105, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 497.27, ["Mega|Ride"] = 493.5, ["Mega|Fly|Ride"] = 546}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 20.98, ["Fly"] = 52.5, ["Ride"] = 32.82, ["Fly|Ride"] = 50.12, ["Neon"] = 71.44, ["Neon|Ride"] = 100.21, ["Neon|Fly|Ride"] = 116.61, ["Mega"] = 389.82, ["Mega|Ride"] = 254.81, ["Mega|Fly|Ride"] = 301.77}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 52.5, ["Fly"] = 105, ["Ride"] = 82.69, ["Fly|Ride"] = 651.65, ["Neon"] = 288.75, ["Neon|Fly"] = 412.13, ["Neon|Ride"] = 304.5, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 1351.09, ["Mega|Ride"] = 1126.28, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 262.5, ["Neon"] = 34.12, ["Neon|Ride"] = 63.97, ["Neon|Fly|Ride"] = 316.05, ["Mega"] = 93.19, ["Mega|Ride"] = 138.48, ["Mega|Fly|Ride"] = 277.19}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.94, ["Ride"] = 28.88, ["Fly|Ride"] = 118.13, ["Neon"] = 15.86, ["Neon|Ride"] = 54.32, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 118.13, ["Mega|Fly"] = 284.65, ["Mega|Ride"] = 157.5}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 5.25, ["Fly"] = 65.63, ["Ride"] = 32.8, ["Fly|Ride"] = 157.5, ["Neon"] = 69.83, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 639.65, ["Mega"] = 305.97, ["Mega|Ride"] = 398.68, ["Mega|Fly|Ride"] = 380.25}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 9.08, ["Fly|Ride"] = 45.85, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 11.64, ["Neon|Fly|Ride"] = 55.43, ["Mega"] = 13.11, ["Mega|Fly"] = 27.74, ["Mega|Ride"] = 26.4, ["Mega|Fly|Ride"] = 94.49}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 61.51, ["Fly"] = 142.86, ["Ride"] = 106.61, ["Fly|Ride"] = 267.74, ["Neon"] = 210, ["Neon|Fly"] = 2416.51, ["Neon|Ride"] = 292.69, ["Neon|Fly|Ride"] = 525, ["Mega"] = 847.54, ["Mega|Ride"] = 785.47, ["Mega|Fly|Ride"] = 957.17}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21.33, ["Ride"] = 15.75, ["Fly|Ride"] = 89.25, ["Neon"] = 2.1, ["Neon|Ride"] = 43.32, ["Mega"] = 62.42, ["Mega|Fly"] = 114.09, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.23, ["Ride"] = 14.97, ["Fly|Ride"] = 132.3, ["Neon"] = 9.22, ["Neon|Ride"] = 33.06, ["Neon|Fly|Ride"] = 142.85, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 419.9}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 72.19, ["Fly"] = 114.09, ["Ride"] = 101.07, ["Fly|Ride"] = 199.22, ["Neon"] = 210, ["Neon|Ride"] = 306.97, ["Neon|Fly|Ride"] = 569.29, ["Mega"] = 840, ["Mega|Ride"] = 754.69, ["Mega|Fly|Ride"] = 926.2}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 27.4, ["Neon"] = 6.41, ["Neon|Ride"] = 41.99, ["Mega"] = 25.93, ["Mega|Ride"] = 108.86, ["Mega|Fly|Ride"] = 238.09}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 4.97}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Ride"] = 42.66, ["Fly|Ride"] = 52.5, ["Neon"] = 6.57, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 39.17, ["Mega|Ride"] = 106.83, ["Mega|Fly|Ride"] = 186.38}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 91.87, ["Ride"] = 198.28, ["Fly|Ride"] = 211.95, ["Neon"] = 504, ["Neon|Ride"] = 524.99, ["Neon|Fly|Ride"] = 708.75, ["Mega"] = 2177.81, ["Mega|Ride"] = 2128.88, ["Mega|Fly|Ride"] = 2290.65}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Neon"] = 17.18, ["Neon|Ride"] = 61.69, ["Mega"] = 114.59, ["Mega|Ride"] = 79.95, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Fly"] = 21, ["Neon|Ride"] = 23.46, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 32.43, ["Mega|Ride"] = 77.42, ["Mega|Fly|Ride"] = 255.87}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.68, ["Fly"] = 131.24, ["Ride"] = 35.43, ["Neon"] = 24.86, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 353.95, ["Mega|Ride"] = 253.74, ["Mega|Fly|Ride"] = 549.62}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 9.08, ["Fly"] = 74.21, ["Ride"] = 21.33, ["Fly|Ride"] = 39.38, ["Neon"] = 78.12, ["Neon|Ride"] = 233.16, ["Neon|Fly|Ride"] = 253.74, ["Mega"] = 455.44, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 382.74}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 15.37, ["Ride"] = 52.5, ["Fly|Ride"] = 104.91, ["Neon"] = 77.44, ["Neon|Ride"] = 154.34, ["Neon|Fly|Ride"] = 343.88, ["Mega"] = 434.98, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 105.05, ["Fly"] = 207.78, ["Ride"] = 150.94, ["Fly|Ride"] = 170.51, ["Neon"] = 433.85, ["Neon|Ride"] = 577.77, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 2331.71}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 3.94, ["Fly"] = 14.15, ["Ride"] = 14.44, ["Fly|Ride"] = 39.38, ["Neon"] = 35.44, ["Neon|Ride"] = 36.15, ["Neon|Fly|Ride"] = 55.06, ["Mega|Ride"] = 338.23, ["Mega|Fly|Ride"] = 250.98}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.1, ["Ride"] = 21.18, ["Neon"] = 11.03, ["Neon|Ride"] = 41.91, ["Neon|Fly|Ride"] = 53.32, ["Mega"] = 132.74, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 466.1}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 7.87, ["Fly"] = 233.16, ["Ride"] = 51.18, ["Fly|Ride"] = 65.63, ["Neon"] = 78.75, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 276.13, ["Mega"] = 434.44, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 31.4, ["Fly"] = 71.45, ["Ride"] = 62.97, ["Fly|Ride"] = 124.69, ["Neon"] = 137.82, ["Neon|Ride"] = 157.4, ["Neon|Fly|Ride"] = 292.69, ["Mega"] = 932.82, ["Mega|Ride"] = 742.88, ["Mega|Fly|Ride"] = 766.5}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 10.5, ["Fly"] = 52.5, ["Ride"] = 73.84, ["Neon"] = 65.63, ["Neon|Ride"] = 208.92, ["Mega"] = 420, ["Mega|Ride"] = 386.53, ["Mega|Fly|Ride"] = 484.01}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 169.73, ["Ride"] = 255.85, ["Fly|Ride"] = 459.38, ["Neon"] = 1421.99, ["Neon|Ride"] = 1137.38, ["Neon|Fly|Ride"] = 1279.29}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 23.63, ["Fly"] = 142.87, ["Ride"] = 37.32, ["Fly|Ride"] = 57.78, ["Neon"] = 156.08, ["Neon|Ride"] = 169.32, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1236.66, ["Mega|Ride"] = 702.56, ["Mega|Fly|Ride"] = 714.95}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 16.12, ["Ride"] = 12.47, ["Fly|Ride"] = 31.97, ["Neon"] = 2.1, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 49.06, ["Mega"] = 15.74, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 52.41, ["Neon"] = 19.2, ["Neon|Ride"] = 21.69, ["Neon|Fly|Ride"] = 213.23, ["Mega"] = 39.26, ["Mega|Ride"] = 327.3, ["Mega|Fly|Ride"] = 455.44}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.1, ["Ride"] = 65.61, ["Neon"] = 14.6, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 710.91, ["Mega"] = 72.19, ["Mega|Fly"] = 554.37, ["Mega|Ride"] = 127.95, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 387.72, ["Fly"] = 393.75, ["Ride"] = 383.25, ["Fly|Ride"] = 472.5, ["Neon"] = 1705.52, ["Neon|Ride"] = 1563.76, ["Neon|Fly|Ride"] = 1696.32, ["Mega|Ride"] = 6396.44, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 41.37, ["Ride"] = 11.82, ["Fly|Ride"] = 28.77, ["Neon"] = 24.52, ["Neon|Ride"] = 31.22, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 183.75, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 419.72}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 4.47, ["Fly"] = 19.19, ["Ride"] = 14.36, ["Fly|Ride"] = 42, ["Neon"] = 21.33, ["Neon|Fly"] = 39.65, ["Neon|Ride"] = 57.58, ["Neon|Fly|Ride"] = 105, ["Mega"] = 307.05, ["Mega|Fly"] = 320.25, ["Mega|Ride"] = 711.09, ["Mega|Fly|Ride"] = 309.15}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 2.1, ["Fly"] = 71.44, ["Ride"] = 18.38, ["Fly|Ride"] = 104.11, ["Neon"] = 11.81, ["Neon|Fly"] = 71.44, ["Neon|Ride"] = 46.65, ["Neon|Fly|Ride"] = 100.21, ["Mega"] = 121.54, ["Mega|Fly"] = 156.23, ["Mega|Ride"] = 138.6, ["Mega|Fly|Ride"] = 144.24}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 19.69, ["Fly"] = 210, ["Ride"] = 22.17, ["Fly|Ride"] = 104.9, ["Neon"] = 78.75, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 622.57, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 606.38}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 17.93, ["Fly|Ride"] = 42, ["Neon"] = 5.52, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 123.68, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 157.8, ["Mega|Fly|Ride"] = 919.42}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 2.1, ["Fly"] = 22.99, ["Ride"] = 21.32, ["Fly|Ride"] = 71.44, ["Neon"] = 233.15, ["Neon|Ride"] = 118.13, ["Mega"] = 711.09, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 16.01, ["Fly|Ride"] = 61.69, ["Neon"] = 6.57, ["Neon|Ride"] = 42.98, ["Neon|Fly|Ride"] = 157.46, ["Mega"] = 30.87, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 225.25}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 4.87, ["Neon"] = 24.53, ["Neon|Fly|Ride"] = 284.65}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 14.44, ["Ride"] = 105.54, ["Fly|Ride"] = 142.86, ["Neon"] = 26.25, ["Neon|Ride"] = 59.07, ["Mega"] = 343.83, ["Mega|Ride"] = 572.45, ["Mega|Fly|Ride"] = 777.62}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 9.17, ["Fly"] = 22.88, ["Ride"] = 14.44, ["Fly|Ride"] = 45.94, ["Neon"] = 37.58, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 38.22, ["Neon|Fly|Ride"] = 102.26, ["Mega"] = 591.94, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 177.19, ["Fly"] = 216.57, ["Ride"] = 176.98, ["Fly|Ride"] = 269.07, ["Neon"] = 782.42, ["Neon|Fly"] = 894.11, ["Neon|Ride"] = 932.57, ["Neon|Fly|Ride"] = 800.63, ["Mega|Fly|Ride"] = 3127.87}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 33.06, ["Ride"] = 11.82, ["Fly|Ride"] = 62.51, ["Neon"] = 17.05, ["Neon|Ride"] = 40.81, ["Neon|Fly|Ride"] = 136.76, ["Mega"] = 220.5, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 22.98, ["Fly|Ride"] = 57.58, ["Neon"] = 10.96, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 190.32, ["Mega"] = 123.38, ["Mega|Fly"] = 341.15, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 28.85, ["Ride"] = 65.63, ["Fly|Ride"] = 288.75, ["Neon"] = 108.94, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 441.87, ["Mega"] = 301.88, ["Mega|Ride"] = 305.82, ["Mega|Fly|Ride"] = 404.25}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 49.88, ["Fly"] = 142.86, ["Ride"] = 77.41, ["Fly|Ride"] = 185.5, ["Neon"] = 277.06, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 19.67, ["Fly"] = 77.44, ["Ride"] = 54.92, ["Fly|Ride"] = 142.85, ["Neon"] = 46.68, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 208.69, ["Mega|Fly"] = 474.42, ["Mega|Ride"] = 234.71, ["Mega|Fly|Ride"] = 364.75}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.22, ["Ride"] = 14.94, ["Fly|Ride"] = 39.38, ["Neon"] = 11.82, ["Mega"] = 126, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 11.74, ["Fly"] = 85.3, ["Ride"] = 57.75, ["Fly|Ride"] = 65.58, ["Neon"] = 48.43, ["Neon|Ride"] = 114.06, ["Neon|Fly|Ride"] = 420, ["Mega"] = 157.5, ["Mega|Fly"] = 525, ["Mega|Ride"] = 251.99, ["Mega|Fly|Ride"] = 381.88}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 60.33, ["Fly"] = 131.25, ["Ride"] = 117.32, ["Fly|Ride"] = 236.25, ["Neon"] = 131.15, ["Neon|Ride"] = 177.01, ["Neon|Fly|Ride"] = 366.19, ["Mega"] = 393.75, ["Mega|Ride"] = 492.19, ["Mega|Fly|Ride"] = 602.44}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 92.77, ["Neon"] = 3.94, ["Neon|Fly"] = 199.35, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 28.8, ["Mega|Ride"] = 104.97, ["Mega|Fly|Ride"] = 325.43}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Neon"] = 39.38, ["Neon|Ride"] = 71.44, ["Mega"] = 262.5, ["Mega|Ride"] = 466.36, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1208.82, ["Fly"] = 2132.16, ["Ride"] = 1115.63, ["Fly|Ride"] = 1115.63, ["Neon"] = 4973.7, ["Neon|Ride"] = 3079.92, ["Neon|Fly|Ride"] = 4898.25, ["Mega|Fly|Ride"] = 11187.36}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 19.43, ["Ride"] = 85.32, ["Fly|Ride"] = 210, ["Neon"] = 121.95, ["Neon|Ride"] = 162.29, ["Neon|Fly|Ride"] = 394.47, ["Mega"] = 356.08, ["Mega|Ride"] = 362.25, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 3.93, ["Fly"] = 45.42, ["Ride"] = 26.25, ["Fly|Ride"] = 68.78, ["Neon"] = 11.79, ["Neon|Ride"] = 39.22, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 83.89, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 203.58}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 10.21, ["Ride"] = 131.22, ["Neon"] = 72.12, ["Neon|Fly"] = 127.94, ["Neon|Ride"] = 142.86, ["Mega|Ride"] = 327.68, ["Mega|Fly|Ride"] = 569.29}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 27.72, ["Fly|Ride"] = 319.8, ["Neon"] = 2.1, ["Neon|Ride"] = 22.32, ["Mega"] = 11.82, ["Mega|Ride"] = 32.06, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 76.34, ["Ride"] = 142.86, ["Fly|Ride"] = 240.92, ["Neon"] = 283.4, ["Neon|Ride"] = 326.82, ["Neon|Fly|Ride"] = 473.24, ["Mega"] = 1207.49, ["Mega|Ride"] = 891.19, ["Mega|Fly|Ride"] = 997.5}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 2.1, ["Fly"] = 98.44, ["Ride"] = 17.3, ["Fly|Ride"] = 816, ["Neon"] = 31.4, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 106.62, ["Mega"] = 310.24, ["Mega|Ride"] = 232.32, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 25.49, ["Neon"] = 12.84, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 65.63, ["Mega|Ride"] = 275.89, ["Mega|Fly|Ride"] = 421.98}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 47.49, ["Fly"] = 152.06, ["Ride"] = 91.88, ["Neon"] = 177.19, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 344.51, ["Mega"] = 409.48, ["Mega|Ride"] = 436.96, ["Mega|Fly|Ride"] = 493.5}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 9.19, ["Fly"] = 39.38, ["Ride"] = 45.74, ["Neon"] = 85.3, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 93.28, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 393.75, ["Mega|Ride"] = 370.13, ["Mega|Fly|Ride"] = 461.34}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 34.8, ["Neon"] = 160.38, ["Neon|Ride"] = 569.22, ["Neon|Fly|Ride"] = 906.29, ["Mega"] = 907.24, ["Mega|Ride"] = 1464.8, ["Mega|Fly|Ride"] = 1137.51}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.94, ["Ride"] = 28.76, ["Neon"] = 17.07, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 78.66, ["Mega|Ride"] = 125.09, ["Mega|Fly|Ride"] = 234.9}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 4.87, ["Fly"] = 28.88, ["Ride"] = 19.19, ["Fly|Ride"] = 106.32, ["Neon"] = 42.66, ["Neon|Ride"] = 59.83, ["Neon|Fly|Ride"] = 280.88, ["Mega"] = 354.37, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 424.31}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 128.63, ["Fly"] = 198.19, ["Ride"] = 131.25, ["Fly|Ride"] = 237.71, ["Neon"] = 459.38, ["Neon|Ride"] = 558.59, ["Neon|Fly|Ride"] = 590.63, ["Mega"] = 2098.69, ["Mega|Ride"] = 2198.44, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 18.04, ["Ride"] = 13.13, ["Fly|Ride"] = 32.17, ["Neon"] = 16.01, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 23.55, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 84.14, ["Mega|Ride"] = 103.31, ["Mega|Fly|Ride"] = 190.98}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.94, ["Fly"] = 54.8, ["Ride"] = 15.75, ["Fly|Ride"] = 50.53, ["Neon"] = 15.74, ["Neon|Ride"] = 34.01, ["Neon|Fly|Ride"] = 84, ["Mega"] = 138.91, ["Mega|Ride"] = 188.76, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 12.74, ["Ride"] = 11.68, ["Fly|Ride"] = 30.71, ["Neon"] = 2.1, ["Neon|Fly"] = 19.38, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 39.65, ["Mega"] = 11.68, ["Mega|Ride"] = 13.13, ["Mega|Fly|Ride"] = 72.19}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 3.15, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 78.12, ["Mega"] = 17.05, ["Mega|Fly"] = 85.3, ["Mega|Ride"] = 61.69, ["Mega|Fly|Ride"] = 139.93}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 133.69, ["Ride"] = 19.69, ["Neon"] = 12.22, ["Neon|Ride"] = 66.29, ["Mega"] = 131.25, ["Mega|Ride"] = 142.7}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 44.31, ["Ride"] = 124.72, ["Fly|Ride"] = 213.21, ["Neon"] = 147, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 356.08, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 14.44, ["Fly|Ride"] = 40.31, ["Neon"] = 6.57, ["Neon|Fly"] = 22.32, ["Neon|Ride"] = 20.93, ["Neon|Fly|Ride"] = 39.37, ["Mega"] = 52.5, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 157.31}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 16.01, ["Fly|Ride"] = 57.75, ["Neon"] = 12.48, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 24.52, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 129.94, ["Mega|Fly"] = 190.84, ["Mega|Ride"] = 114.06, ["Mega|Fly|Ride"] = 147.06}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.1, ["Fly"] = 129.94, ["Ride"] = 24.93, ["Fly|Ride"] = 42.63, ["Neon"] = 12.8, ["Neon|Fly"] = 95.49, ["Neon|Ride"] = 31.28, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 65.63, ["Mega|Fly"] = 408.19, ["Mega|Ride"] = 82.69, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 9.08, ["Fly"] = 43.32, ["Ride"] = 50.12, ["Neon"] = 37.49, ["Neon|Ride"] = 106.61, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 237.76, ["Mega|Ride"] = 298.52, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 2.1, ["Fly"] = 160.68, ["Neon"] = 72.16, ["Neon|Ride"] = 42.66, ["Mega"] = 105, ["Mega|Ride"] = 284.45, ["Mega|Fly|Ride"] = 753.73}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 62.97, ["Ride"] = 14.44, ["Fly|Ride"] = 57.26, ["Neon"] = 15.72, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 27.74, ["Neon|Fly|Ride"] = 66.94, ["Mega"] = 183.75, ["Mega|Ride"] = 157.5}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 20.22, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 131.25, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 40.74, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 425.38, ["Mega|Ride"] = 154.74, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 187.69, ["Fly"] = 393.75, ["Ride"] = 275.63, ["Fly|Ride"] = 280.88, ["Neon"] = 903, ["Neon|Ride"] = 1113, ["Neon|Fly|Ride"] = 897.75, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 3.94, ["Ride"] = 26.25, ["Neon"] = 21.32, ["Neon|Fly|Ride"] = 139.93, ["Mega"] = 157.5, ["Mega|Ride"] = 311.26, ["Mega|Fly|Ride"] = 426.44}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 18.36, ["Fly|Ride"] = 101.85, ["Neon"] = 10.44, ["Neon|Fly"] = 47.25, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 139.65, ["Mega"] = 144.38, ["Mega|Fly"] = 371.01, ["Mega|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 4.99, ["Ride"] = 53.64, ["Fly|Ride"] = 156.22, ["Neon"] = 40.68, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 451.19, ["Mega"] = 398.72, ["Mega|Fly"] = 210, ["Mega|Ride"] = 284.65, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 11.82, ["Fly|Ride"] = 35.66, ["Neon"] = 2.1, ["Neon|Fly"] = 10.5, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 11.82, ["Mega|Fly"] = 85.3, ["Mega|Ride"] = 39.65, ["Mega|Fly|Ride"] = 59.7}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 51.18, ["Ride"] = 20.99, ["Fly|Ride"] = 76.16, ["Neon"] = 13.11, ["Neon|Ride"] = 20.97, ["Neon|Fly|Ride"] = 86.19, ["Mega"] = 115.5, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 2.1, ["Ride"] = 61.69, ["Neon"] = 7.75, ["Neon|Ride"] = 78.12, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 62.91, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 61.69, ["Fly"] = 83.18, ["Ride"] = 67.02, ["Fly|Ride"] = 144.38, ["Neon"] = 338.99, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 334.68, ["Mega|Ride"] = 1413.63, ["Mega|Fly|Ride"] = 1436.02}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 23.63, ["Fly|Ride"] = 62.34, ["Neon"] = 19.04, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 142.85, ["Mega"] = 122.62, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 242.02}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 57.58, ["Fly|Ride"] = 142.86, ["Neon"] = 7.01, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 169.44, ["Mega"] = 89.57, ["Mega|Fly"] = 415.78, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 383.8}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 49.49, ["Fly"] = 114.09, ["Ride"] = 66.94, ["Fly|Ride"] = 255.94, ["Neon"] = 105, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 272.15, ["Mega"] = 459.38, ["Mega|Ride"] = 393.74, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 15.65, ["Ride"] = 12.77, ["Fly|Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 16.01, ["Neon|Ride"] = 12.32, ["Neon|Fly|Ride"] = 35.26, ["Mega"] = 17.05, ["Mega|Ride"] = 32, ["Mega|Fly|Ride"] = 78.58}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 170.46, ["Mega"] = 13.13, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 56.33, ["Mega|Fly|Ride"] = 191.9}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 99.43, ["Neon"] = 4.87, ["Neon|Ride"] = 69.57, ["Mega"] = 43.97, ["Mega|Ride"] = 139.94, ["Mega|Fly|Ride"] = 255.87}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.94, ["Fly"] = 59.71, ["Ride"] = 43.03, ["Fly|Ride"] = 94.68, ["Neon"] = 18.38, ["Neon|Fly"] = 64.78, ["Neon|Ride"] = 56.37, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 75.95, ["Mega|Fly"] = 133.5, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 217.55}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 11.78, ["Fly|Ride"] = 36.12, ["Neon"] = 2.1, ["Neon|Fly"] = 16.01, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 39.9, ["Mega"] = 15.65, ["Mega|Fly"] = 28.88, ["Mega|Ride"] = 34.99, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 7.88, ["Ride"] = 43.32, ["Fly|Ride"] = 65.63, ["Neon"] = 40.69, ["Neon|Fly"] = 186.54, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 200.17, ["Mega"] = 349.69, ["Mega|Ride"] = 426.44}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2231.25, ["Ride"] = 2034.38, ["Fly|Ride"] = 1968.75, ["Neon|Fly|Ride"] = 8813.21, ["Mega|Fly|Ride"] = 28428.92}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 25.59, ["Ride"] = 10.5, ["Fly|Ride"] = 39.38, ["Neon"] = 7.46, ["Neon|Fly"] = 38.36, ["Neon|Ride"] = 17.82, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 49.83, ["Mega|Ride"] = 70.68, ["Mega|Fly|Ride"] = 148.01}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 34.99, ["Neon"] = 6.96, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 71.45, ["Mega"] = 42.62, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 255.87}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 11.82, ["Fly"] = 42.66, ["Ride"] = 29.7, ["Fly|Ride"] = 131.24, ["Neon"] = 57.18, ["Neon|Ride"] = 75.07, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 1066.09, ["Mega|Ride"] = 326.46, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 13.13, ["Ride"] = 175.88, ["Neon"] = 125, ["Neon|Fly|Ride"] = 424.86, ["Mega"] = 481.69, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 1620.44}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 131.14, ["Fly"] = 284.61, ["Ride"] = 166.69, ["Fly|Ride"] = 220.5, ["Neon"] = 851.71, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 995.72, ["Mega"] = 6396.44, ["Mega|Ride"] = 3287.78, ["Mega|Fly|Ride"] = 2972.1}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 3.94, ["Fly"] = 127.95, ["Ride"] = 21.31, ["Fly|Ride"] = 109.8, ["Neon"] = 13.12, ["Neon|Fly"] = 85.3, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 816.11, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 21.33, ["Neon"] = 4.46, ["Neon|Fly"] = 92.76, ["Neon|Ride"] = 34.13, ["Mega"] = 100.23, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Ride"] = 32.81, ["Neon"] = 4.87, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 23.6, ["Mega"] = 84, ["Mega|Ride"] = 106.63, ["Mega|Fly|Ride"] = 286.13}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 10.5, ["Ride"] = 65.63, ["Neon"] = 28.88, ["Neon|Ride"] = 1563.76, ["Neon|Fly|Ride"] = 298.52, ["Mega"] = 367.5, ["Mega|Ride"] = 466.36, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 70.55, ["Neon"] = 2.1, ["Neon|Ride"] = 42.66, ["Mega"] = 16.01, ["Mega|Ride"] = 124.78, ["Mega|Fly|Ride"] = 255.87}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 73.5, ["Fly"] = 172.54, ["Ride"] = 78.75, ["Fly|Ride"] = 188.9, ["Neon"] = 357.89, ["Neon|Fly"] = 356.04, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 420, ["Mega"] = 1563.94, ["Mega|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 284.65, ["Mega"] = 73.5, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 30.19, ["Fly"] = 156.23, ["Ride"] = 49.66, ["Fly|Ride"] = 137.82, ["Neon"] = 157.5, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 278.25, ["Mega"] = 1575, ["Mega|Ride"] = 1756.95, ["Mega|Fly|Ride"] = 1047.38}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.49, ["Ride"] = 39.64, ["Fly|Ride"] = 71.31, ["Neon"] = 3.86, ["Neon|Fly"] = 81.61, ["Neon|Ride"] = 28.8, ["Mega"] = 45.91, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 233.19}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2842.89, ["Neon"] = 6.23, ["Neon|Fly|Ride"] = 425.38, ["Mega"] = 63.99, ["Mega|Ride"] = 108.74, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 2.63, ["Ride"] = 32.82, ["Fly|Ride"] = 142.86, ["Neon"] = 36.75, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 114.26, ["Neon|Fly|Ride"] = 410.28, ["Mega"] = 141.75, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 351.75, ["Ride"] = 362.96, ["Fly|Ride"] = 476.41, ["Neon"] = 893.81, ["Neon|Ride"] = 930.57, ["Neon|Fly|Ride"] = 1004.07, ["Mega"] = 3981.79, ["Mega|Ride"] = 3169.69, ["Mega|Fly|Ride"] = 2814}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 24.36, ["Fly"] = 42.63, ["Ride"] = 40.69, ["Fly|Ride"] = 95.12, ["Neon"] = 131.25, ["Neon|Ride"] = 127.94, ["Neon|Fly|Ride"] = 209.9, ["Mega|Ride"] = 776.12, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.31, ["Ride"] = 16.79, ["Fly|Ride"] = 50.45, ["Neon"] = 4.56, ["Neon|Fly"] = 138.58, ["Neon|Ride"] = 20.19, ["Neon|Fly|Ride"] = 75.71, ["Mega"] = 39.9, ["Mega|Ride"] = 57.59, ["Mega|Fly|Ride"] = 266.6}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 7.87, ["Fly"] = 59.59, ["Ride"] = 31.32, ["Fly|Ride"] = 73.5, ["Neon"] = 32.4, ["Neon|Fly"] = 108.55, ["Neon|Ride"] = 42.66, ["Neon|Fly|Ride"] = 105, ["Mega"] = 197.34, ["Mega|Fly"] = 959.51, ["Mega|Ride"] = 230.85, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 3.93, ["Ride"] = 23.81, ["Fly|Ride"] = 49.66, ["Neon"] = 53.65, ["Neon|Ride"] = 62.97, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 314.5, ["Mega|Ride"] = 251.61, ["Mega|Fly|Ride"] = 362.48}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.1, ["Fly|Ride"] = 284.62, ["Neon"] = 8.55, ["Mega"] = 40.13, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 584.22}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 23.63, ["Fly|Ride"] = 26.25, ["Neon"] = 10.66, ["Neon|Ride"] = 78.05, ["Neon|Fly|Ride"] = 191.9, ["Mega"] = 223.13, ["Mega|Ride"] = 344.5, ["Mega|Fly|Ride"] = 389.41}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 84.18, ["Fly"] = 84, ["Ride"] = 105, ["Fly|Ride"] = 183.74, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 530.2, ["Mega|Ride"] = 2487.92, ["Mega|Fly|Ride"] = 2097.38}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 28.88, ["Ride"] = 85.24, ["Neon"] = 284.62, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 213.21, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 647.12, ["Mega|Ride"] = 625.79, ["Mega|Fly|Ride"] = 693}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1798.02, ["Fly"] = 3411.43, ["Ride"] = 2136.51, ["Fly|Ride"] = 1640.63, ["Neon"] = 12791.33, ["Neon|Fly|Ride"] = 7249.3, ["Mega|Fly|Ride"] = 22174.27}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 157.5, ["Neon"] = 3.92, ["Neon|Ride"] = 33.24, ["Neon|Fly|Ride"] = 219.63, ["Mega"] = 63.98, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 126.83, ["Mega|Fly|Ride"] = 412.59}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 5.25, ["Ride"] = 42.77, ["Fly|Ride"] = 159.91, ["Neon"] = 28.87, ["Neon|Ride"] = 116.82, ["Neon|Fly|Ride"] = 296.65, ["Mega"] = 114.59, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 287.44}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 917.44, ["Fly"] = 1229.82, ["Ride"] = 984.38, ["Fly|Ride"] = 1102.5, ["Neon"] = 3290.15, ["Neon|Ride"] = 3388.51, ["Neon|Fly|Ride"] = 2625, ["Mega"] = 15545.36, ["Mega|Ride"] = 16143.52, ["Mega|Fly|Ride"] = 11406.4}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 36.15, ["Ride"] = 39.38, ["Fly|Ride"] = 52.5, ["Neon"] = 155.86, ["Neon|Fly|Ride"] = 711.09, ["Mega"] = 731.34, ["Mega|Ride"] = 669.38, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 18.31, ["Neon"] = 9.17, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 179.54, ["Mega"] = 249.27, ["Mega|Ride"] = 270.79, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Neon"] = 3.5, ["Mega"] = 15.75, ["Mega|Ride"] = 57.58}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 45.94, ["Ride"] = 156.19, ["Fly|Ride"] = 656.25, ["Neon"] = 462.63, ["Neon|Ride"] = 561.77, ["Neon|Fly|Ride"] = 918.75, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2459.44}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Ride"] = 157.5, ["Neon"] = 18.61, ["Neon|Ride"] = 60.38, ["Mega"] = 105, ["Mega|Ride"] = 146.95, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 99.07, ["Neon"] = 590.63, ["Mega"] = 3017.44, ["Mega|Fly|Ride"] = 2238.76}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 2.57, ["Fly"] = 105, ["Fly|Ride"] = 114.07, ["Neon"] = 42.62, ["Neon|Ride"] = 262.22, ["Mega"] = 210, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 404.56}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 231, ["Fly"] = 249.38, ["Ride"] = 260.51, ["Fly|Ride"] = 297.89, ["Neon"] = 966.83, ["Neon|Ride"] = 1193.88, ["Neon|Fly|Ride"] = 710.07, ["Mega|Fly|Ride"] = 3062.07}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 2.1, ["Fly"] = 28.8, ["Ride"] = 23.33, ["Fly|Ride"] = 63.55, ["Neon"] = 28.8, ["Neon|Ride"] = 20.9, ["Neon|Fly|Ride"] = 116.61, ["Mega"] = 213.23, ["Mega|Ride"] = 249.37, ["Mega|Fly|Ride"] = 348.62}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 23.18, ["Ride"] = 14.41, ["Fly|Ride"] = 33.59, ["Neon"] = 2.1, ["Neon|Fly"] = 28.8, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 31.06, ["Mega|Ride"] = 38.06, ["Mega|Fly|Ride"] = 106.62}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 1200.84, ["Ride"] = 1050, ["Fly|Ride"] = 1279.15, ["Neon|Fly|Ride"] = 7574.44, ["Mega"] = 27717.84, ["Mega|Fly|Ride"] = 28428.92}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.77, ["Fly"] = 980.19, ["Ride"] = 54.8, ["Neon"] = 21, ["Neon|Ride"] = 105, ["Mega"] = 150.94, ["Mega|Ride"] = 202.57, ["Mega|Fly|Ride"] = 419.35}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.56, ["Fly"] = 35.44, ["Ride"] = 27.74, ["Fly|Ride"] = 284.61, ["Neon"] = 23.12, ["Neon|Fly"] = 127.94, ["Neon|Ride"] = 44.3, ["Neon|Fly|Ride"] = 118.34, ["Mega"] = 152.78, ["Mega|Fly"] = 221.75, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 219.09}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 32.82, ["Fly"] = 28.61, ["Ride"] = 34.13, ["Fly|Ride"] = 67.55, ["Neon"] = 132.9, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 2132.16, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 11.81, ["Fly"] = 44.78, ["Ride"] = 30.94, ["Fly|Ride"] = 68.02, ["Neon"] = 68.23, ["Neon|Ride"] = 83.15, ["Neon|Fly|Ride"] = 100.22, ["Mega"] = 259.88, ["Mega|Ride"] = 339.03, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 18.45, ["Ride"] = 52.5, ["Fly|Ride"] = 625.94, ["Neon"] = 62.99, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 366.71, ["Mega|Ride"] = 361.41, ["Mega|Fly|Ride"] = 470.15}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.43, ["Fly|Ride"] = 155.71, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 84.23, ["Mega"] = 17.07, ["Mega|Fly"] = 127.95, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 186.58}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 23.63, ["Fly"] = 49.88, ["Ride"] = 39.43, ["Fly|Ride"] = 81.03, ["Neon"] = 159.59, ["Neon|Fly"] = 310.21, ["Neon|Ride"] = 179.09, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 3407.61, ["Mega|Fly|Ride"] = 2167.32}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 756.66, ["Ride"] = 14.41, ["Fly|Ride"] = 112.88, ["Neon"] = 39.38, ["Neon|Ride"] = 63.97, ["Neon|Fly|Ride"] = 127.95, ["Mega"] = 218.03}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 13.91, ["Ride"] = 17.54, ["Fly|Ride"] = 68.25, ["Neon"] = 62.91, ["Neon|Fly"] = 63.97, ["Neon|Ride"] = 64.32, ["Mega"] = 852.87, ["Mega|Ride"] = 204.7, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 61.69, ["Neon"] = 36.26, ["Mega"] = 105, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 16.63, ["Fly"] = 262.49, ["Ride"] = 39.38, ["Fly|Ride"] = 137.82, ["Neon"] = 100.93, ["Neon|Ride"] = 111.99, ["Neon|Fly|Ride"] = 177.91, ["Mega"] = 1422.16, ["Mega|Ride"] = 625.79, ["Mega|Fly|Ride"] = 530.25}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 3.92, ["Neon"] = 8.54, ["Neon|Ride"] = 78.75, ["Mega"] = 62.34, ["Mega|Fly|Ride"] = 311.29}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 206.83, ["Mega"] = 13.12, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 186.74}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Ride"] = 21.21, ["Neon"] = 2.1, ["Neon|Fly"] = 21.33, ["Neon|Ride"] = 22.17, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 16, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 109.6}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 10.5, ["Fly|Ride"] = 59.07, ["Neon"] = 3.94, ["Neon|Fly"] = 142.86, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 105, ["Mega"] = 34.12, ["Mega|Fly"] = 156.23, ["Mega|Ride"] = 57.7, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 5210.7, ["Neon"] = 142.86, ["Mega"] = 140.44, ["Mega|Ride"] = 284.65}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 13.11, ["Ride"] = 12.8, ["Fly|Ride"] = 72.19, ["Neon"] = 19.05, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 84.62, ["Mega"] = 170.63, ["Mega|Ride"] = 185.52, ["Mega|Fly|Ride"] = 199.37}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 66.94, ["Fly|Ride"] = 398.68, ["Neon"] = 183.62, ["Neon|Fly"] = 255.85, ["Neon|Ride"] = 356.04, ["Neon|Fly|Ride"] = 313.69, ["Mega"] = 616.88, ["Mega|Ride"] = 679.88, ["Mega|Fly|Ride"] = 851.81}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 12.47, ["Fly|Ride"] = 50.14, ["Neon"] = 2.1, ["Neon|Fly"] = 11.73, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 13.13, ["Mega|Ride"] = 42.56, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 7.88, ["Fly"] = 36.15, ["Ride"] = 27.57, ["Fly|Ride"] = 77.87, ["Neon"] = 27.57, ["Neon|Fly"] = 68.23, ["Neon|Ride"] = 32.71, ["Neon|Fly|Ride"] = 78.67, ["Mega"] = 261.19, ["Mega|Ride"] = 277.57, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 9.19, ["Fly"] = 25.4, ["Ride"] = 23.47, ["Fly|Ride"] = 53.76, ["Neon"] = 82.79, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 853.13, ["Mega|Ride"] = 456.3, ["Mega|Fly|Ride"] = 422.18}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Ride"] = 39.38, ["Neon"] = 12.37, ["Neon|Ride"] = 67.17, ["Mega"] = 142.87, ["Mega|Ride"] = 195.11}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Ride"] = 12.8, ["Fly|Ride"] = 35.32, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 31.5, ["Mega"] = 28.86, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 116.45}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 93.82, ["Neon"] = 6.46, ["Neon|Ride"] = 46.91, ["Neon|Fly|Ride"] = 213.23, ["Mega"] = 109.6, ["Mega|Fly"] = 735, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 270.79}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 922.74, ["Ride"] = 1017.19, ["Fly|Ride"] = 1063.12, ["Neon|Ride"] = 2229.94, ["Neon|Fly|Ride"] = 2359.35, ["Mega|Fly|Ride"] = 7153.13}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 51.1, ["Ride"] = 85.32, ["Neon"] = 249.43, ["Neon|Ride"] = 367.5, ["Neon|Fly|Ride"] = 382.74, ["Mega"] = 1050, ["Mega|Ride"] = 1384.84, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.89, ["Ride"] = 71.43, ["Neon"] = 3.94, ["Neon|Ride"] = 75.51, ["Neon|Fly|Ride"] = 315, ["Mega"] = 39.38, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 852.87}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 33.55, ["Ride"] = 36.75, ["Fly|Ride"] = 262.5, ["Neon"] = 212.05, ["Neon|Ride"] = 159.45, ["Neon|Fly|Ride"] = 294.21, ["Mega"] = 656.24, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 865.09}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.93, ["Ride"] = 62.91, ["Neon"] = 30.19, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 233.19, ["Mega"] = 238.88, ["Mega|Ride"] = 318.76, ["Mega|Fly|Ride"] = 885.92}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 230.87, ["Fly"] = 932.7, ["Ride"] = 284.62, ["Fly|Ride"] = 328.13, ["Neon"] = 1236.52, ["Neon|Ride"] = 931.88, ["Neon|Fly|Ride"] = 1155, ["Mega|Fly|Ride"] = 4036.73}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Fly"] = 102.38, ["Ride"] = 22.32, ["Neon"] = 9.09, ["Neon|Ride"] = 73.5, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 121.54, ["Mega|Fly"] = 284.65, ["Mega|Ride"] = 105.56}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 18.35, ["Neon|Ride"] = 53.31, ["Mega"] = 318.76, ["Mega|Ride"] = 333.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 24.26, ["Ride"] = 91.87, ["Fly|Ride"] = 156.63, ["Neon"] = 126.05, ["Neon|Ride"] = 199.5, ["Mega"] = 681.23, ["Mega|Ride"] = 580.79, ["Mega|Fly|Ride"] = 732.41}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 17.84, ["Fly|Ride"] = 140.72, ["Neon"] = 156.19, ["Neon|Ride"] = 93.28, ["Mega"] = 228.16, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 426.44}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 10.5, ["Fly|Ride"] = 26.25, ["Neon"] = 2.63, ["Neon|Fly"] = 31.2, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 42.66, ["Mega"] = 23.34, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 42.66, ["Mega|Fly|Ride"] = 75.6}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5381.25, ["Ride"] = 5446.88, ["Fly|Ride"] = 5460.98, ["Neon"] = 25582.64, ["Neon|Fly|Ride"] = 17062.5, ["Mega|Fly|Ride"] = 79599.23}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 7.85, ["Ride"] = 52.5, ["Fly|Ride"] = 26.25, ["Neon"] = 46.65, ["Neon|Ride"] = 85.32, ["Mega"] = 228.38, ["Mega|Ride"] = 309.75, ["Mega|Fly|Ride"] = 347.43}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 14.44, ["Fly|Ride"] = 42.63, ["Neon"] = 11.82, ["Neon|Fly"] = 46.65, ["Neon|Ride"] = 22.19, ["Neon|Fly|Ride"] = 78.9, ["Mega"] = 118.13, ["Mega|Ride"] = 164.19, ["Mega|Fly|Ride"] = 183.68}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 389.82, ["Fly"] = 490.86, ["Ride"] = 387.19, ["Fly|Ride"] = 465.94, ["Neon"] = 3281.25, ["Neon|Ride"] = 1321.79, ["Neon|Fly|Ride"] = 1128.75, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 3.45, ["Ride"] = 30.19, ["Neon"] = 20.98, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 284.65, ["Mega"] = 118.13, ["Mega|Fly|Ride"] = 582.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 2.1, ["Fly"] = 104.74, ["Ride"] = 77.38, ["Neon"] = 23.47, ["Neon|Ride"] = 283.56, ["Neon|Fly|Ride"] = 14215, ["Mega"] = 288.75, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 1165.86}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 3.94, ["Neon|Ride"] = 29.65, ["Neon|Fly|Ride"] = 75.69, ["Mega"] = 46.92, ["Mega|Fly"] = 127.95, ["Mega|Ride"] = 82.85, ["Mega|Fly|Ride"] = 185.31}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 570.94, ["Fly"] = 1457.88, ["Ride"] = 590.63, ["Fly|Ride"] = 682.5, ["Neon|Fly|Ride"] = 2100, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 2.1, ["Ride"] = 58.1, ["Neon"] = 27.74, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 303.81, ["Mega"] = 111.9, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 284.33}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 9.19, ["Fly"] = 236.25, ["Ride"] = 51.31, ["Fly|Ride"] = 131.25, ["Neon"] = 32, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 222.92, ["Mega|Fly"] = 356.08, ["Mega|Ride"] = 189, ["Mega|Fly|Ride"] = 322.87}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 14.44, ["Fly|Ride"] = 34.13, ["Neon"] = 10.5, ["Neon|Fly"] = 42.66, ["Neon|Ride"] = 28.02, ["Neon|Fly|Ride"] = 57.59, ["Mega"] = 129.39, ["Mega|Fly"] = 228.16, ["Mega|Ride"] = 226.02, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 25.76, ["Fly"] = 100.23, ["Ride"] = 54.37, ["Fly|Ride"] = 118.92, ["Neon"] = 129.93, ["Neon|Fly|Ride"] = 311.29, ["Mega"] = 391.13, ["Mega|Ride"] = 305.97, ["Mega|Fly|Ride"] = 526.32}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 318.76, ["Mega"] = 22.32, ["Mega|Fly"] = 89.54, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 353.41, ["Ride"] = 396.51, ["Fly|Ride"] = 525, ["Neon"] = 2966.25, ["Neon|Ride"] = 1662.88, ["Neon|Fly|Ride"] = 1903.12, ["Mega|Ride"] = 9093.58, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 15.74, ["Neon|Ride"] = 59.07, ["Mega"] = 64.32, ["Mega|Ride"] = 174.85, ["Mega|Fly|Ride"] = 261.09}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.59, ["Neon"] = 3.93, ["Neon|Fly"] = 114.07, ["Neon|Ride"] = 51.19, ["Mega"] = 32.82, ["Mega|Ride"] = 156.23, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 31.98, ["Neon"] = 3.46, ["Neon|Ride"] = 62.64, ["Mega"] = 32.58, ["Mega|Fly"] = 71.45, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 225.81}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 106.61, ["Neon"] = 7.65, ["Mega"] = 127.95, ["Mega|Ride"] = 125.81}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 29.8, ["Fly"] = 100.23, ["Ride"] = 63, ["Fly|Ride"] = 106.61, ["Neon"] = 158.71, ["Neon|Ride"] = 211.98, ["Neon|Fly|Ride"] = 365.54, ["Mega"] = 601.13, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 11.81, ["Ride"] = 65.63, ["Fly|Ride"] = 66.71, ["Neon"] = 90.46, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 213.23, ["Mega"] = 379.54, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 488.19}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 34.64, ["Ride"] = 14.37, ["Fly|Ride"] = 30.19, ["Neon"] = 19.52, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 21.09, ["Neon|Fly|Ride"] = 68.23, ["Mega"] = 142.87, ["Mega|Ride"] = 221.55, ["Mega|Fly|Ride"] = 185.07}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 36.74, ["Ride"] = 45.2, ["Neon"] = 282.39, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 283.59, ["Mega|Fly|Ride"] = 466.36}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 19.69, ["Fly|Ride"] = 115.48, ["Neon"] = 6.56, ["Neon|Ride"] = 83.87, ["Neon|Fly|Ride"] = 142.87, ["Mega"] = 62.91, ["Mega|Fly"] = 127.95, ["Mega|Ride"] = 89.57, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 11.82, ["Fly"] = 65.63, ["Ride"] = 21, ["Fly|Ride"] = 52.45, ["Neon"] = 182.3, ["Neon|Ride"] = 68.08, ["Neon|Fly|Ride"] = 210, ["Mega"] = 958.41, ["Mega|Ride"] = 932.7, ["Mega|Fly|Ride"] = 522.87}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 41.46, ["Fly"] = 874.13, ["Ride"] = 53.82, ["Neon"] = 117.5, ["Mega"] = 402.98, ["Mega|Ride"] = 425.38, ["Mega|Fly|Ride"] = 767.21}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 41.18, ["Fly"] = 118.13, ["Ride"] = 65.63, ["Fly|Ride"] = 129.94, ["Neon"] = 297.88, ["Neon|Fly"] = 356.04, ["Neon|Ride"] = 269.09, ["Neon|Fly|Ride"] = 396.38, ["Mega|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 53.82, ["Fly"] = 142.87, ["Ride"] = 78.59, ["Neon"] = 167.84, ["Neon|Ride"] = 181.25, ["Neon|Fly|Ride"] = 352.89, ["Mega"] = 577.5, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 576.19}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 18.43, ["Ride"] = 78.12, ["Neon"] = 99.75, ["Neon|Ride"] = 141.96, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 1050, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 477.61}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 3.93, ["Fly"] = 57.72, ["Ride"] = 23.33, ["Fly|Ride"] = 69.96, ["Neon"] = 40.22, ["Neon|Fly"] = 420, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 122.85, ["Mega"] = 475.13, ["Mega|Ride"] = 318.76, ["Mega|Fly|Ride"] = 387.19}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 12.79, ["Fly|Ride"] = 32, ["Neon"] = 2.1, ["Neon|Ride"] = 41.97, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 30.94, ["Mega|Fly"] = 142.87, ["Mega|Ride"] = 83.01, ["Mega|Fly|Ride"] = 135.4}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1515.94}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 18.38, ["Ride"] = 59.07, ["Fly|Ride"] = 85.3, ["Neon"] = 124.74, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 136.5, ["Mega"] = 499, ["Mega|Ride"] = 374.07, ["Mega|Fly|Ride"] = 932.7}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 55.65, ["Neon"] = 2.1, ["Neon|Ride"] = 59.7, ["Neon|Fly|Ride"] = 292.58, ["Mega"] = 23.24, ["Mega|Ride"] = 57.59, ["Mega|Fly|Ride"] = 135.4}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 25.65, ["Ride"] = 61.09, ["Fly|Ride"] = 118.02, ["Neon"] = 105, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 114.07, ["Neon|Fly|Ride"] = 454.16, ["Mega"] = 569.29, ["Mega|Ride"] = 509.24, ["Mega|Fly|Ride"] = 689.4}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 18.38}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 26.25, ["Mega|Ride"] = 85.24, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 107.52, ["Ride"] = 126, ["Fly|Ride"] = 191.88, ["Neon"] = 524.46, ["Neon|Ride"] = 602.44, ["Neon|Fly|Ride"] = 656.25, ["Mega|Ride"] = 2245.17, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 14.44, ["Fly|Ride"] = 156.22, ["Neon"] = 7.86, ["Neon|Fly"] = 21.33, ["Neon|Ride"] = 36.26, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 60.38, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 213.23}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 20.14, ["Fly|Ride"] = 86.63, ["Neon"] = 5.25, ["Neon|Fly"] = 31.49, ["Neon|Ride"] = 28.35, ["Neon|Fly|Ride"] = 106.62, ["Mega"] = 19.69, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 142.87}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 31.48, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.33, ["Mega"] = 18.37, ["Mega|Ride"] = 74.65}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 16.01, ["Neon"] = 6.98, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 85.24, ["Mega"] = 26.25, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 26.17, ["Ride"] = 51.19, ["Fly|Ride"] = 622.5, ["Neon"] = 185.5, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 638.59, ["Mega"] = 1399.04, ["Mega|Ride"] = 992.53, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 18.35, ["Neon|Ride"] = 109.59, ["Neon|Fly|Ride"] = 213.23, ["Mega"] = 196.88, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 314.5}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 1.74}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 360.94, ["Fly|Ride"] = 402.08, ["Neon"] = 1312.5, ["Neon|Ride"] = 2131.9, ["Neon|Fly|Ride"] = 1360.12, ["Mega|Ride"] = 4050.01, ["Mega|Fly|Ride"] = 3148.69}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 66.09}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 37.77}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 17.51}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 14.44}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 44.63}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 131.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 7.34}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 3.14}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 196.88}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 20.88}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 48.57}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 5.92}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.65}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 210}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 2.1}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 7.85}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 2.1}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 12.99}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 590.63}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 737.73}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 11.81}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1353.19}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 104.98}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 6.86}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 11.61}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 24.94}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 40.51}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 48.09}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 19.21}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 7.34}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 14.31}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 16.62}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 61.69}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 14.44}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 2.63}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1311.19}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 36.74}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 300.02}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 3.34}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 6.56}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 138.5}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 194.25}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 7.38}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 196.88}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 183.75}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 22.32}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 4.66}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 17.07}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 7.87}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 118.13}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 21}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 6.57}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 13.64}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 4.86}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 656.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.1}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 9}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 126.87}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 112.87}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.95}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 11.37}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 26.25}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 52.36}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 11.82}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 22151.01}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 72.19}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 48.49}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 28.88}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 26.23}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 106.62}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 19.69}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 20.98}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 64.32}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 78.75}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 19.69}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 64.84}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 64.32}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 34.13}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 40.66}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 205.73}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 4.87}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 6.35}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 3.94}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 17.07}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 65.63}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 2.63}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 706.13}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1318.62}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 16.01}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 531.56}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 35.43}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.63}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.63}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 236.25}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.63}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 27.57}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 130.08}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 19.51}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 26.75}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 66.47}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 20.93}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 3.93}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 11.48}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 4.87}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 2.1}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.1}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.1}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 3.93}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 8.39}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 608.68}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 22.32}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 1048.69}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 7.45}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 3.94}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 14.44}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 24.94}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 59.06}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 11.82}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 7.87}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 13}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 16.54}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 78.75}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 78.88}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.45}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 5.91}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.45}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 3.94}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 6.57}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.42}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 6.46}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 2.72}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 4987.5}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 13.11}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.61}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 3.92}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 8.55}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 4.29}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 8.75}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 3.13}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 2.45}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 52.06}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 7.86}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.73}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 4.38}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.44}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4439.61}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.63}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 34.65}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.92}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 109.82}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 3.4}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 91.86}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 2.1}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 6.6}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 21}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 7.25}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 4.59}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.57}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 5.29}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 5.25}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 24.05}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 5.16}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 160.99}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 14.21}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1017.19}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 10.5}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 14.43}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 4.85}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 9.19}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 9.19}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 3.61}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 21.33}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 9.19}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.35}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 2.1}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 10.5}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 27.56}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 14.84}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 2.76}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 3.93}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 102.22}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 4.46}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 2.63}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 20.03}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 33.06}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 86.63}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 155.97}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.62}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.68}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 11.81}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 86.24}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 100.36}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1109.07}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 181.13}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 3.28}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 26.25}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.49}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 27.57}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 3.94}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.87}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 3.94}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 6.57}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 42}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 6.64}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 55.5}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 6.41}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 4.2}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 11.07}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 82.69}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 52.41}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.63}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 44.5}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 14.43}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 52.5}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 354.38}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 23.23}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 113.08}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.87}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 19.69}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 12.59}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 21}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 4.87}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 6.12}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 7.18}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.49}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 9.18}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.15}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 3.92}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 18.38}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 721.88}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.5}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 63}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 4.92}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 39.35}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 31.5}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 19.69}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2034.38}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 3.94}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 27.46}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 288.75}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 15.75}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 22.32}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 9.19}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 6.55}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 222.5}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 63.03}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 63}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 69.34}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 106.32}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 50.93}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 707.42}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 167.97}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 19.69}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1399.04}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 556.49}},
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