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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 435.75, ["Fly"] = 630.98, ["Ride"] = 525, ["Fly|Ride"] = 525, ["Neon"] = 9187.5, ["Neon|Fly|Ride"] = 3530.89, ["Mega|Fly|Ride"] = 7800.74}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 399.31, ["Fly"] = 397.69, ["Ride"] = 383.85, ["Fly|Ride"] = 458.47, ["Neon|Ride"] = 2047.5, ["Neon|Fly|Ride"] = 2035.82, ["Mega|Fly|Ride"] = 7091.3}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 5694.63, ["Ride"] = 5487.51, ["Fly|Ride"] = 4331.24, ["Neon|Fly|Ride"] = 19313.55, ["Mega|Fly|Ride"] = 63804.49}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 101.07, ["Ride"] = 154.88, ["Fly|Ride"] = 301.88, ["Neon"] = 1116.97, ["Neon|Ride"] = 666.91, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3476.79}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 472.5, ["Fly"] = 669.4, ["Ride"] = 459.37, ["Fly|Ride"] = 521.07, ["Neon|Ride"] = 1797.21, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 6466.93}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 6.48, ["Ride"] = 31.8, ["Fly|Ride"] = 82.69, ["Neon"] = 31.92, ["Neon|Ride"] = 90.81, ["Neon|Fly|Ride"] = 284, ["Mega"] = 210, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 3.15, ["Fly"] = 36.3, ["Ride"] = 20.26, ["Fly|Ride"] = 45.76, ["Neon"] = 15.98, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 38.41, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 101.05, ["Mega|Ride"] = 163.3, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 108.64, ["Ride"] = 140.59, ["Fly|Ride"] = 168.09, ["Neon"] = 544.69, ["Neon|Fly"] = 851.03, ["Neon|Ride"] = 425.52, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 1873.08, ["Mega|Ride"] = 1914.56, ["Mega|Fly|Ride"] = 1535.78}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 26.5, ["Fly"] = 106.32, ["Ride"] = 39.38, ["Fly|Ride"] = 82.99, ["Neon"] = 170.61, ["Neon|Ride"] = 149.81, ["Neon|Fly|Ride"] = 226.52, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 15.74, ["Fly"] = 52.5, ["Ride"] = 33.79, ["Fly|Ride"] = 63.83, ["Neon"] = 131.25, ["Neon|Ride"] = 130.85, ["Neon|Fly|Ride"] = 182.05, ["Mega|Ride"] = 709.47, ["Mega|Fly|Ride"] = 679.68}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 23.63, ["Fly"] = 138.44, ["Ride"] = 45.86, ["Fly|Ride"] = 99.75, ["Neon"] = 223.41, ["Neon|Ride"] = 138.26, ["Neon|Fly|Ride"] = 184.22, ["Mega"] = 874.96, ["Mega|Ride"] = 872.2, ["Mega|Fly|Ride"] = 749.88}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 52.5}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 315, ["Fly"] = 421.72, ["Ride"] = 330.74, ["Fly|Ride"] = 366.19, ["Neon|Ride"] = 1278.38, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 104.95, ["Fly"] = 105, ["Ride"] = 87.28, ["Fly|Ride"] = 120.75, ["Neon"] = 1419.08, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 471.19, ["Mega|Fly|Ride"] = 1914.93}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Fly|Ride"] = 52.5, ["Neon"] = 14.43, ["Neon|Ride"] = 74.48, ["Mega"] = 91.7, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 236.73}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 114.26, ["Fly"] = 131.25, ["Ride"] = 119.73, ["Fly|Ride"] = 128.43, ["Neon"] = 515.88, ["Neon|Ride"] = 524.31, ["Neon|Fly|Ride"] = 406.88, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 16.21, ["Fly|Ride"] = 39.38, ["Neon"] = 21, ["Neon|Fly"] = 106.39, ["Neon|Ride"] = 53.2, ["Neon|Fly|Ride"] = 123.2, ["Mega"] = 180.84, ["Mega|Ride"] = 284, ["Mega|Fly|Ride"] = 276.32}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 25.47, ["Fly"] = 52.5, ["Ride"] = 51.19, ["Fly|Ride"] = 104.89, ["Neon"] = 118.13, ["Neon|Ride"] = 127.66, ["Neon|Fly|Ride"] = 217, ["Mega"] = 760.23, ["Mega|Ride"] = 540.23, ["Mega|Fly|Ride"] = 824.92}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 38.07}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 53.4, ["Ride"] = 65.63, ["Fly|Ride"] = 113.85, ["Neon"] = 638.27, ["Neon|Ride"] = 421.28, ["Mega"] = 1986.89, ["Mega|Fly|Ride"] = 1781}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 5.25, ["Fly"] = 393.75, ["Ride"] = 26.21, ["Fly|Ride"] = 133.74, ["Neon"] = 61.68, ["Neon|Ride"] = 100.01, ["Neon|Fly|Ride"] = 313.69, ["Mega"] = 1665.67, ["Mega|Ride"] = 284, ["Mega|Fly|Ride"] = 645.65}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 34.95, ["Fly"] = 70.48, ["Ride"] = 38.32, ["Fly|Ride"] = 78.68, ["Neon"] = 230.31, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 1647.69, ["Mega|Fly|Ride"] = 679.35}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 43.29, ["Ride"] = 65.63, ["Fly|Ride"] = 196.88, ["Neon"] = 210, ["Neon|Ride"] = 284, ["Neon|Fly|Ride"] = 319.1, ["Mega"] = 1361.48, ["Mega|Ride"] = 4254.56, ["Mega|Fly|Ride"] = 1418.91}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 26.59, ["Ride"] = 34.13, ["Fly|Ride"] = 100.02, ["Neon"] = 139.37, ["Neon|Ride"] = 185.11, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 709.47, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 47.86, ["Ride"] = 68.72, ["Fly|Ride"] = 127.66, ["Neon"] = 316.82, ["Neon|Fly"] = 1135.05, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 467.57, ["Mega|Ride"] = 1195.01, ["Mega|Fly|Ride"] = 808.38}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 2.1, ["Fly"] = 20.86, ["Ride"] = 15.74, ["Fly|Ride"] = 43.29, ["Neon"] = 17.05, ["Neon|Fly"] = 53.82, ["Neon|Ride"] = 32.87, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 120.47, ["Mega|Fly"] = 206.07, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 183.58}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 273.33, ["Ride"] = 264.8, ["Fly|Ride"] = 222.7, ["Neon|Ride"] = 2127.56, ["Neon|Fly|Ride"] = 1416.19, ["Mega"] = 10494.93, ["Mega|Fly|Ride"] = 4748.09}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 10.5, ["Ride"] = 28.85, ["Fly|Ride"] = 121.29, ["Neon"] = 164.9, ["Neon|Ride"] = 185.09, ["Neon|Fly|Ride"] = 223.38, ["Mega|Fly|Ride"] = 666.91}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 2.63, ["Fly"] = 35, ["Ride"] = 17.1, ["Fly|Ride"] = 46.89, ["Neon"] = 57.46, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 108.35, ["Mega"] = 275.63, ["Mega|Ride"] = 921.02, ["Mega|Fly|Ride"] = 495.68}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 64.32, ["Fly"] = 81.03, ["Ride"] = 72.19, ["Fly|Ride"] = 115.5, ["Neon"] = 250.69, ["Neon|Fly"] = 425.52, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 1535.78, ["Mega|Fly|Ride"] = 1084.13}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 10.49, ["Ride"] = 27.55, ["Fly|Ride"] = 92.13, ["Neon"] = 72.56, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 170.2, ["Mega"] = 482.91, ["Mega|Ride"] = 425.48}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 178.77, ["Ride"] = 180.52, ["Fly|Ride"] = 219.19, ["Neon"] = 568.32, ["Neon|Ride"] = 727.13, ["Neon|Fly|Ride"] = 611.61, ["Mega"] = 6381.84, ["Mega|Ride"] = 2763.03, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 27.34}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.1, ["Fly"] = 27.78, ["Ride"] = 27.77, ["Fly|Ride"] = 46.68, ["Neon"] = 15.73, ["Neon|Fly"] = 27.57, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 154.28, ["Mega"] = 122.57, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 275.63, ["Ride"] = 327.77, ["Fly|Ride"] = 380.28, ["Neon"] = 2150.99, ["Neon|Ride"] = 1611.77, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 12338.22, ["Mega|Ride"] = 51806.31, ["Mega|Fly|Ride"] = 6235.07}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.61, ["Ride"] = 17.26, ["Fly|Ride"] = 77.44, ["Neon"] = 41.99, ["Neon|Ride"] = 92.17, ["Neon|Fly|Ride"] = 177.64, ["Mega"] = 526.32, ["Mega|Fly"] = 1075.29, ["Mega|Ride"] = 522.26, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 82.62, ["Ride"] = 106.32, ["Fly|Ride"] = 145.39, ["Neon"] = 718.06, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 504.17, ["Mega|Ride"] = 2127.28, ["Mega|Fly|Ride"] = 1943.32}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 37.38}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 14.38, ["Ride"] = 62.2, ["Fly|Ride"] = 262.5, ["Neon"] = 106.56, ["Neon|Ride"] = 229.77, ["Neon|Fly|Ride"] = 443.63, ["Mega"] = 614.78, ["Mega|Ride"] = 723.19, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 124.69, ["Ride"] = 185.35, ["Fly|Ride"] = 235.11, ["Neon"] = 561.75, ["Neon|Ride"] = 431.82, ["Neon|Fly|Ride"] = 660.19, ["Mega"] = 2836.74, ["Mega|Ride"] = 2552.75, ["Mega|Fly|Ride"] = 2352}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 100.35, ["Ride"] = 123.38, ["Fly|Ride"] = 260.93, ["Neon"] = 339.7, ["Neon|Ride"] = 410.67, ["Neon|Fly|Ride"] = 504.17, ["Mega"] = 1688.91, ["Mega|Ride"] = 1513.78, ["Mega|Fly|Ride"] = 1529.07}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 40.08}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 55.68, ["Fly"] = 113.17, ["Ride"] = 63.04, ["Fly|Ride"] = 84.76, ["Neon|Ride"] = 345.39, ["Neon|Fly|Ride"] = 297.93, ["Mega"] = 4254.56, ["Mega|Fly|Ride"] = 1296.53}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 4.99, ["Fly"] = 41.74, ["Ride"] = 28.69, ["Fly|Ride"] = 157.5, ["Neon"] = 35.72, ["Neon|Ride"] = 103.63, ["Neon|Fly|Ride"] = 225.51, ["Mega"] = 230.55, ["Mega|Fly"] = 376.47, ["Mega|Ride"] = 225.51, ["Mega|Fly|Ride"] = 714}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 298.95, ["Fly"] = 399.31, ["Ride"] = 288.73, ["Fly|Ride"] = 324.13, ["Neon|Ride"] = 3829.58, ["Neon|Fly|Ride"] = 942.4, ["Mega|Fly|Ride"] = 3936.19}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 51.14, ["Fly"] = 69.35, ["Ride"] = 67.93, ["Fly|Ride"] = 124.83, ["Neon"] = 280.88, ["Neon|Fly"] = 430.87, ["Neon|Ride"] = 299.34, ["Neon|Fly|Ride"] = 362.67, ["Mega|Fly|Ride"] = 1179.94}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2765.44, ["Ride"] = 3150, ["Fly|Ride"] = 2695.6, ["Neon"] = 15353.96}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 31.5, ["Fly"] = 43.36, ["Ride"] = 38.06, ["Fly|Ride"] = 77.17, ["Neon|Ride"] = 200.47, ["Neon|Fly|Ride"] = 274.32, ["Mega"] = 1914.56, ["Mega|Ride"] = 1979.45, ["Mega|Fly|Ride"] = 1121.09}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 57.67, ["Fly"] = 108.64, ["Ride"] = 54.29, ["Fly|Ride"] = 135.12, ["Neon"] = 393.75, ["Neon|Ride"] = 460.51, ["Neon|Fly|Ride"] = 567.99, ["Mega"] = 6381.84, ["Mega|Ride"] = 1842.02, ["Mega|Fly|Ride"] = 2978.2}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 26.73, ["Fly"] = 36.74, ["Ride"] = 37.41, ["Fly|Ride"] = 83.16, ["Neon"] = 169.16, ["Neon|Fly"] = 221.28, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 137.16, ["Mega"] = 2598.75, ["Mega|Fly"] = 595.66, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 580.13}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 8.4}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 51.19, ["Ride"] = 52.5, ["Fly|Ride"] = 105, ["Neon"] = 361.69, ["Neon|Ride"] = 377.61, ["Neon|Fly|Ride"] = 440.94, ["Mega"] = 1276.38, ["Mega|Fly|Ride"] = 1044.51}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 38.51}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 208.95, ["Ride"] = 282.98, ["Fly|Ride"] = 341.24, ["Neon|Fly|Ride"] = 1134.92, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 472.5, ["Ride"] = 523.68, ["Fly|Ride"] = 513.19, ["Neon|Ride"] = 2410.51, ["Neon|Fly|Ride"] = 1535.63, ["Mega"] = 10636.39, ["Mega|Fly|Ride"] = 8934.58}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 4.85}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 21, ["Fly"] = 44.1, ["Ride"] = 32.82, ["Fly|Ride"] = 57.23, ["Neon"] = 164.07, ["Neon|Fly"] = 198.95, ["Neon|Ride"] = 142.94, ["Neon|Fly|Ride"] = 164.07, ["Mega|Ride"] = 853.13, ["Mega|Fly|Ride"] = 875.51}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 11.58}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6202.81, ["Fly"] = 6405.66, ["Ride"] = 5389.13, ["Fly|Ride"] = 4475.63, ["Neon|Fly|Ride"] = 10353, ["Mega|Fly|Ride"] = 40255.53}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.56, ["Ride"] = 20.97, ["Fly|Ride"] = 41.56, ["Neon"] = 67.82, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 154.28, ["Mega"] = 573.32, ["Mega|Ride"] = 425.48, ["Mega|Fly|Ride"] = 417.27}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.7, ["Fly"] = 80.09, ["Ride"] = 27.57, ["Fly|Ride"] = 112.65, ["Neon"] = 170.22, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 307.4, ["Mega|Ride"] = 359.54, ["Mega|Fly|Ride"] = 526.52}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 85.32, ["Fly"] = 131.25, ["Ride"] = 91.87, ["Fly|Ride"] = 186.38, ["Neon|Ride"] = 1135.05}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 7.86, ["Ride"] = 27.57, ["Fly|Ride"] = 140.43, ["Neon"] = 43.73, ["Neon|Ride"] = 83.13, ["Neon|Fly|Ride"] = 709.47, ["Mega"] = 1050, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 709.47}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1470, ["Fly"] = 1743, ["Ride"] = 1783.69, ["Fly|Ride"] = 1640.63, ["Neon|Ride"] = 3841.94, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 35436.63, ["Ride"] = 24675, ["Fly|Ride"] = 22312.5, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 61566.75, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 198546.22}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 11.84, ["Fly"] = 896.81, ["Ride"] = 57.6, ["Fly|Ride"] = 284.04, ["Neon"] = 139.26, ["Neon|Ride"] = 121.27, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 1470, ["Mega|Ride"] = 743.5, ["Mega|Fly|Ride"] = 1008.34}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 24.9, ["Fly|Ride"] = 142.55, ["Neon"] = 14.43, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 41.99, ["Neon|Fly|Ride"] = 115.75, ["Mega"] = 103.69, ["Mega|Fly"] = 189, ["Mega|Ride"] = 147, ["Mega|Fly|Ride"] = 245.44}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 18.38}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 6.4, ["Ride"] = 24.52, ["Fly|Ride"] = 59.07, ["Neon"] = 34.12, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 463.32, ["Mega"] = 170.63, ["Mega|Ride"] = 240.4, ["Mega|Fly|Ride"] = 385.88}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 747.77, ["Ride"] = 693, ["Fly|Ride"] = 752.07, ["Neon|Ride"] = 3377.78, ["Neon|Fly|Ride"] = 2840.54, ["Mega|Fly|Ride"] = 10893.75}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1139.15, ["Ride"] = 1217.99, ["Fly|Ride"] = 1246.88, ["Neon|Ride"] = 4144.52, ["Neon|Fly|Ride"] = 3671.07, ["Mega|Fly|Ride"] = 14306.25}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 12.7, ["Fly"] = 50.19, ["Ride"] = 28.19, ["Fly|Ride"] = 99.75, ["Neon"] = 82.93, ["Neon|Ride"] = 83.36, ["Neon|Fly|Ride"] = 189.34, ["Mega"] = 690.77, ["Mega|Ride"] = 462, ["Mega|Fly|Ride"] = 418.68}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 26.25}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 56.43, ["Fly"] = 79.02, ["Ride"] = 75.86, ["Fly|Ride"] = 108.25, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 351.52, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 50.93, ["Fly"] = 213.53, ["Ride"] = 72.16, ["Fly|Ride"] = 195.57, ["Neon"] = 450.19, ["Neon|Ride"] = 614.78, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 2143.47, ["Mega|Fly|Ride"] = 4960.83}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.1, ["Ride"] = 19.23, ["Fly|Ride"] = 51.08, ["Neon"] = 27.57, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 211.68, ["Mega|Ride"] = 302.79, ["Mega|Fly|Ride"] = 326.55}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 52.45, ["Fly"] = 59.07, ["Ride"] = 62.41, ["Fly|Ride"] = 105, ["Neon"] = 1135.05, ["Neon|Ride"] = 239.5, ["Neon|Fly|Ride"] = 270.46, ["Mega|Fly|Ride"] = 1100.22}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.63, ["Fly"] = 71.54, ["Ride"] = 35.44, ["Fly|Ride"] = 138.2, ["Neon"] = 24.94, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 147.11, ["Mega"] = 105, ["Mega|Fly"] = 709.47, ["Mega|Ride"] = 255.29, ["Mega|Fly|Ride"] = 406.32}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 10.5, ["Fly"] = 64.32, ["Ride"] = 26.18, ["Fly|Ride"] = 78.75, ["Neon"] = 84, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 159.55, ["Mega"] = 614.78, ["Mega|Fly|Ride"] = 531.83}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 17.36, ["Ride"] = 23.63, ["Fly|Ride"] = 212.77, ["Neon"] = 127.95, ["Neon|Ride"] = 340.79, ["Neon|Fly|Ride"] = 530.77, ["Mega"] = 850.92, ["Mega|Ride"] = 1446.56, ["Mega|Fly|Ride"] = 1427.35}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 17.07, ["Fly"] = 28.67, ["Ride"] = 19.69, ["Fly|Ride"] = 82.95, ["Neon"] = 97.88, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 169.13, ["Mega"] = 614.78, ["Mega|Ride"] = 397.82, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 5551.56, ["Ride"] = 5517.75, ["Fly|Ride"] = 5099.07, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 19687.5, ["Mega|Fly|Ride"] = 127636.62}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 190.32, ["Fly"] = 228.38, ["Ride"] = 199.5, ["Fly|Ride"] = 227.66, ["Neon"] = 525, ["Neon|Ride"] = 644.72, ["Neon|Fly|Ride"] = 558.27, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 17.04, ["Fly"] = 70.3, ["Ride"] = 42.47, ["Fly|Ride"] = 112.35, ["Neon"] = 42, ["Neon|Fly"] = 127.66, ["Neon|Ride"] = 71.28, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 251.98, ["Mega|Fly"] = 455.25, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 16.53, ["Fly|Ride"] = 85.12, ["Neon"] = 21, ["Neon|Ride"] = 59.07, ["Mega"] = 137.82}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 17.07, ["Fly"] = 120.74, ["Ride"] = 43.63, ["Fly|Ride"] = 134.93, ["Neon"] = 42.56, ["Neon|Fly"] = 307.59, ["Neon|Ride"] = 92.33, ["Neon|Fly|Ride"] = 209.99, ["Mega"] = 308.44, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 406.87}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 17020.27, ["Fly|Ride"] = 10395, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 99273.64}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 66.21, ["Ride"] = 65.62, ["Fly|Ride"] = 155.33, ["Neon"] = 368.08, ["Neon|Ride"] = 365.33, ["Neon|Fly|Ride"] = 452.82, ["Mega"] = 2269.82, ["Mega|Fly|Ride"] = 4113.11}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 32.82, ["Fly"] = 100.25, ["Ride"] = 45.94, ["Fly|Ride"] = 100.02, ["Neon"] = 284.04, ["Neon|Fly"] = 460.82, ["Neon|Ride"] = 373.26, ["Neon|Fly|Ride"] = 308.25, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 10.49, ["Ride"] = 19.69, ["Fly|Ride"] = 62.99, ["Neon"] = 72.19, ["Neon|Ride"] = 62.34, ["Neon|Fly|Ride"] = 137.96, ["Mega"] = 2552.75, ["Mega|Ride"] = 340.38, ["Mega|Fly|Ride"] = 381.08}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 354.36, ["Fly"] = 443.07, ["Ride"] = 393.75, ["Fly|Ride"] = 406.88, ["Neon"] = 1412.9, ["Neon|Ride"] = 1376.37, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Ride"] = 4724.98, ["Mega|Fly|Ride"] = 4587.19}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.93, ["Ride"] = 28.8, ["Neon"] = 19.69, ["Neon|Ride"] = 132.57, ["Mega"] = 103.59, ["Mega|Ride"] = 165.95, ["Mega|Fly|Ride"] = 713.87}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 92.99, ["Fly"] = 154.88, ["Ride"] = 104.19, ["Fly|Ride"] = 142.55, ["Neon"] = 355.31, ["Neon|Ride"] = 354.53, ["Neon|Fly|Ride"] = 336.66, ["Mega"] = 2185.09, ["Mega|Fly|Ride"] = 1809.94}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 6.17, ["Fly"] = 15.18, ["Ride"] = 17.07, ["Fly|Ride"] = 38.07, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 78.1, ["Mega"] = 2552.75, ["Mega|Fly|Ride"] = 427.6}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 6.83}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 61.3, ["Fly"] = 71.8, ["Ride"] = 82.69, ["Fly|Ride"] = 212.77, ["Neon"] = 268.09, ["Neon|Fly"] = 1702.04, ["Neon|Ride"] = 325.53, ["Neon|Fly|Ride"] = 407.38, ["Mega"] = 1914.56, ["Mega|Ride"] = 1376.37, ["Mega|Fly|Ride"] = 1408.99}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.82, ["Ride"] = 30.98, ["Fly|Ride"] = 85.12, ["Neon"] = 97.13, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 208.69, ["Mega"] = 380.63, ["Mega|Ride"] = 453.45, ["Mega|Fly|Ride"] = 780.73}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 14.3}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 17.07, ["Fly"] = 210, ["Ride"] = 39.38, ["Fly|Ride"] = 276.38, ["Neon"] = 126, ["Neon|Ride"] = 154.28, ["Neon|Fly|Ride"] = 850.92, ["Mega"] = 692.44, ["Mega|Ride"] = 712.65, ["Mega|Fly|Ride"] = 591.94}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.63, ["Ride"] = 30.19, ["Neon"] = 15.74, ["Neon|Ride"] = 142.55, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 93.9, ["Mega|Ride"] = 146.23, ["Mega|Fly|Ride"] = 390.48}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 9.19, ["Ride"] = 35.78, ["Fly|Ride"] = 90.57, ["Neon"] = 142.55, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 159.55, ["Mega"] = 550.98, ["Mega|Ride"] = 614.78, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 262.5, ["Fly"] = 427.05, ["Ride"] = 293.52, ["Fly|Ride"] = 224.44, ["Neon"] = 1556.3, ["Neon|Fly|Ride"] = 2100.7, ["Mega|Fly|Ride"] = 7862.43}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 39.38, ["Ride"] = 42, ["Fly|Ride"] = 138.2, ["Neon"] = 211.71, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 143.07, ["Mega"] = 690.77, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 564.81}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 29.93, ["Ride"] = 45.94, ["Fly|Ride"] = 140.44, ["Neon"] = 851.03, ["Neon|Ride"] = 230.42, ["Neon|Fly|Ride"] = 282.19, ["Mega|Ride"] = 1075.29, ["Mega|Fly|Ride"] = 879.58}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 20.48, ["Fly"] = 85.32, ["Ride"] = 75.55, ["Fly|Ride"] = 116.63, ["Neon"] = 84.96, ["Neon|Fly"] = 241.48, ["Neon|Ride"] = 136.81, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 267.02, ["Mega|Ride"] = 399.95, ["Mega|Fly|Ride"] = 398.72}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 9110.97, ["Fly"] = 10785.73, ["Ride"] = 10060.32, ["Fly|Ride"] = 7479.94, ["Neon|Fly|Ride"] = 14805, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1479.19, ["Fly"] = 1541.49, ["Ride"] = 1115.63, ["Fly|Ride"] = 1156.32, ["Neon"] = 7676.99, ["Neon|Ride"] = 4964.61, ["Neon|Fly|Ride"] = 3215.63, ["Mega|Fly|Ride"] = 12993.75}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 340.9, ["Ride"] = 334.69, ["Fly|Ride"] = 393.75, ["Neon"] = 1419.08, ["Neon|Ride"] = 3163.65, ["Neon|Fly|Ride"] = 1290.85, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6098.92}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 10.5, ["Fly"] = 20.82, ["Ride"] = 18.38, ["Fly|Ride"] = 39.38, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 106.32, ["Mega|Ride"] = 573.32, ["Mega|Fly|Ride"] = 546.73}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 2.63, ["Fly"] = 78.75, ["Ride"] = 26.86, ["Neon"] = 24.94, ["Neon|Ride"] = 48.95, ["Mega"] = 101.33, ["Mega|Ride"] = 131.24, ["Mega|Fly|Ride"] = 282.94}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 22.3, ["Fly"] = 32.82, ["Ride"] = 31.5, ["Fly|Ride"] = 78.48, ["Neon|Ride"] = 127.65, ["Neon|Fly|Ride"] = 126.84, ["Mega|Ride"] = 629.74, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 21.34, ["Ride"] = 13.99, ["Fly|Ride"] = 36.98, ["Neon"] = 20.35, ["Neon|Ride"] = 55.33, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 232.57, ["Mega|Ride"] = 207.42, ["Mega|Fly|Ride"] = 266.76}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 286.13, ["Fly"] = 288.75, ["Ride"] = 227.28, ["Fly|Ride"] = 283.63, ["Neon"] = 1085.05, ["Neon|Ride"] = 1151.27, ["Neon|Fly|Ride"] = 933.19, ["Mega|Fly|Ride"] = 4441.5}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 11.82, ["Fly"] = 45.76, ["Ride"] = 26.14, ["Fly|Ride"] = 57.6, ["Neon"] = 126.6, ["Neon|Ride"] = 108.94, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 879.65, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 672.24}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 7.86, ["Fly"] = 19.23, ["Ride"] = 20.14, ["Fly|Ride"] = 32.82, ["Neon"] = 71.29, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 157.43, ["Mega"] = 1575, ["Mega|Ride"] = 539.27, ["Mega|Fly|Ride"] = 765.83}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 426.49, ["Fly"] = 525, ["Ride"] = 423.89, ["Fly|Ride"] = 441.49, ["Mega|Ride"] = 6601.29, ["Mega|Fly|Ride"] = 7091.3}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1286.15, ["Ride"] = 1228.49, ["Fly|Ride"] = 1370.25, ["Neon"] = 6142.05, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 14889.89}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 69.57, ["Fly"] = 79.32, ["Ride"] = 51.19, ["Fly|Ride"] = 85.12, ["Neon"] = 568.07, ["Neon|Ride"] = 204.93, ["Neon|Fly|Ride"] = 306.34, ["Mega|Fly|Ride"] = 987}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 147.67, ["Fly"] = 212.64, ["Ride"] = 177.19, ["Fly|Ride"] = 197.49, ["Neon"] = 500.07, ["Neon|Ride"] = 657.36, ["Neon|Fly|Ride"] = 648.38, ["Mega|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 2892.04}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 27.57, ["Ride"] = 35.44, ["Fly|Ride"] = 65.97, ["Neon"] = 142.55, ["Neon|Ride"] = 6524.37, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 924, ["Mega|Ride"] = 850.92, ["Mega|Fly|Ride"] = 850.92}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 173.99, ["Ride"] = 587.21, ["Fly|Ride"] = 597.19, ["Neon"] = 564.87, ["Neon|Ride"] = 567.99, ["Neon|Fly|Ride"] = 1701.83, ["Mega|Fly|Ride"] = 3839.43}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1534.32, ["Ride"] = 1640.87, ["Fly|Ride"] = 1750.28, ["Mega|Fly|Ride"] = 30393.04}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 49.13, ["Ride"] = 64.07, ["Fly|Ride"] = 100.02, ["Neon"] = 284.82, ["Neon|Ride"] = 212.75, ["Neon|Fly|Ride"] = 488.22, ["Mega"] = 1701.83, ["Mega|Ride"] = 2318.75, ["Mega|Fly|Ride"] = 1109.39}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 564.32, ["Fly"] = 675.94, ["Ride"] = 584.07, ["Fly|Ride"] = 603.75, ["Neon|Fly|Ride"] = 1220.63, ["Mega|Fly|Ride"] = 2756.25}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 30.17, ["Fly"] = 42.67, ["Ride"] = 42.88, ["Fly|Ride"] = 63.63, ["Neon"] = 143.63, ["Neon|Ride"] = 189.34, ["Neon|Fly|Ride"] = 202.13, ["Mega|Fly|Ride"] = 1535.78}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 16.04, ["Fly|Ride"] = 45.56, ["Neon"] = 15.74, ["Neon|Fly"] = 40.3, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 67.88, ["Mega"] = 106.5, ["Mega|Ride"] = 142.54, ["Mega|Fly|Ride"] = 225.75}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 32.8, ["Ride"] = 52.5, ["Fly|Ride"] = 89.38, ["Neon"] = 191.16, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 305.28, ["Mega"] = 1312.5}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 382.93, ["Fly"] = 388.62, ["Ride"] = 335.25, ["Fly|Ride"] = 369.77, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1428, ["Mega|Fly|Ride"] = 6447.03}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 379.32, ["Ride"] = 408.19, ["Fly|Ride"] = 425.25, ["Neon|Fly|Ride"] = 2100.7, ["Mega|Fly|Ride"] = 9925.89}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 9.18, ["Fly"] = 20.29, ["Ride"] = 17.35, ["Fly|Ride"] = 36.75, ["Neon|Ride"] = 113.82, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 595.66}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 5.25, ["Fly"] = 37.38, ["Ride"] = 19.24, ["Fly|Ride"] = 57.6, ["Neon"] = 100.2, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 127.65, ["Mega"] = 709.47, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.63, ["Ride"] = 23.12, ["Fly|Ride"] = 39.37, ["Neon"] = 12.84, ["Neon|Fly"] = 307.59, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 108.68, ["Mega|Ride"] = 136.17, ["Mega|Fly|Ride"] = 318.04}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 32.12, ["Fly"] = 45.94, ["Ride"] = 39.29, ["Fly|Ride"] = 52.5, ["Neon"] = 131.25, ["Neon|Ride"] = 142.22, ["Neon|Fly|Ride"] = 212.75, ["Mega|Fly|Ride"] = 757.32}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 31.16, ["Ride"] = 48.14, ["Fly|Ride"] = 614.91, ["Neon"] = 278.24, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1418.91, ["Mega|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 1381.52}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 16.04, ["Fly"] = 39.38, ["Ride"] = 26.6, ["Fly|Ride"] = 65.14, ["Neon"] = 96.81, ["Neon|Fly"] = 92.93, ["Neon|Ride"] = 63.83, ["Neon|Fly|Ride"] = 137.55, ["Mega|Ride"] = 322.3, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 26.25, ["Fly"] = 28.88, ["Ride"] = 32.82, ["Fly|Ride"] = 75.11, ["Neon"] = 255.65, ["Neon|Ride"] = 142.91, ["Neon|Fly|Ride"] = 196.87, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 750.01}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.1, ["Fly"] = 430.5, ["Ride"] = 15.75, ["Fly|Ride"] = 45.76, ["Neon"] = 19.69, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 120.21, ["Mega"] = 1701.83, ["Mega|Ride"] = 227.63, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.56, ["Fly"] = 17.72, ["Ride"] = 23.13, ["Fly|Ride"] = 113.85, ["Neon"] = 18.52, ["Neon|Fly"] = 154.39, ["Neon|Ride"] = 36.19, ["Neon|Fly|Ride"] = 143.07, ["Mega"] = 132.69, ["Mega|Fly"] = 1134.92, ["Mega|Ride"] = 170.29, ["Mega|Fly|Ride"] = 300.57}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 34.29, ["Fly"] = 123.65, ["Ride"] = 48.57, ["Fly|Ride"] = 64.32, ["Neon"] = 223.41, ["Neon|Ride"] = 178.23, ["Neon|Fly|Ride"] = 235.09, ["Mega|Fly|Ride"] = 937.08}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1312.5, ["Fly"] = 1708.19, ["Ride"] = 1182.06, ["Fly|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 3302.97, ["Mega|Fly|Ride"] = 12127.29}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 408.19, ["Fly"] = 511.86, ["Ride"] = 378.94, ["Fly|Ride"] = 406.48, ["Neon|Ride"] = 2269.82, ["Neon|Fly|Ride"] = 1680, ["Mega|Fly|Ride"] = 7875}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 170.29, ["Fly"] = 262.5, ["Ride"] = 196.88, ["Fly|Ride"] = 309.32, ["Neon"] = 1066.09, ["Neon|Ride"] = 984.38, ["Neon|Fly|Ride"] = 1214.64, ["Mega|Fly|Ride"] = 4592.74}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 37.95}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 32.82, ["Fly"] = 65.63, ["Ride"] = 51.44, ["Fly|Ride"] = 108.25, ["Neon"] = 271.43, ["Neon|Ride"] = 215.2, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1105.22, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 32028.2, ["Fly"] = 32812.5, ["Ride"] = 34781.25, ["Fly|Ride"] = 17790.94, ["Neon|Fly|Ride"] = 35043.75, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 129.94, ["Fly"] = 213.53, ["Ride"] = 140.44, ["Fly|Ride"] = 220.01, ["Neon"] = 520.49, ["Neon|Fly"] = 1085.2, ["Neon|Ride"] = 530.77, ["Neon|Fly|Ride"] = 462, ["Mega"] = 2425.12, ["Mega|Ride"] = 6447.03, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 186.38, ["Fly|Ride"] = 213.03, ["Neon|Fly|Ride"] = 1688.91, ["Mega|Fly|Ride"] = 4605.02}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 116.82, ["Fly"] = 427.05, ["Ride"] = 105, ["Fly|Ride"] = 199.87, ["Neon|Ride"] = 1063.64, ["Neon|Fly|Ride"] = 849.86, ["Mega"] = 14182.56, ["Mega|Fly|Ride"] = 5318.2}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 13.13, ["Fly"] = 94.5, ["Ride"] = 34.13, ["Fly|Ride"] = 71.29, ["Neon"] = 93.62, ["Neon|Ride"] = 92.12, ["Neon|Fly|Ride"] = 183.75, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3382.32, ["Ride"] = 3366.57, ["Fly|Ride"] = 3542.44, ["Neon"] = 15353.96, ["Neon|Fly|Ride"] = 14182.56, ["Mega|Fly|Ride"] = 55734.68}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 21.97, ["Fly"] = 27.77, ["Ride"] = 27.38, ["Fly|Ride"] = 44.6, ["Neon"] = 151.34, ["Neon|Ride"] = 263.83, ["Neon|Fly|Ride"] = 185.07, ["Mega|Fly|Ride"] = 544.69}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 31.2, ["Fly"] = 71.46, ["Ride"] = 36.27, ["Fly|Ride"] = 86.63, ["Neon"] = 142.55, ["Neon|Ride"] = 207.37, ["Neon|Fly|Ride"] = 319.1, ["Mega|Ride"] = 1275.32, ["Mega|Fly|Ride"] = 1255.11}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 479.07, ["Fly"] = 640.58, ["Ride"] = 495.64, ["Fly|Ride"] = 590.05, ["Neon"] = 1526.26, ["Neon|Ride"] = 1560.38, ["Neon|Fly|Ride"] = 1254.75, ["Mega|Fly|Ride"] = 4286.63}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 10.17, ["Fly"] = 23.63, ["Ride"] = 20.11, ["Fly|Ride"] = 40.25, ["Neon"] = 123.22, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 102.36, ["Mega|Fly|Ride"] = 461.1}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 13.71, ["Ride"] = 50.13, ["Fly|Ride"] = 91.88, ["Neon"] = 72.56, ["Neon|Ride"] = 85.12, ["Neon|Fly|Ride"] = 161.19, ["Mega"] = 709.47}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 83.86, ["Ride"] = 99.75, ["Fly|Ride"] = 154.31, ["Neon"] = 921.21, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 462.46, ["Mega|Fly|Ride"] = 2552.75}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 7.88, ["Fly"] = 52.5, ["Ride"] = 46.23, ["Fly|Ride"] = 108.67, ["Neon"] = 42.68, ["Neon|Fly"] = 92.28, ["Neon|Ride"] = 87.76, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 198.16, ["Mega|Fly"] = 567.99, ["Mega|Ride"] = 210.62, ["Mega|Fly|Ride"] = 336}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3545.53, ["Ride"] = 2811.37, ["Fly|Ride"] = 2756.25, ["Neon"] = 12288.45, ["Neon|Ride"] = 16897.62, ["Neon|Fly|Ride"] = 6692.44, ["Mega"] = 63818.31, ["Mega|Fly|Ride"] = 33754.59}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 28.87, ["Fly"] = 210, ["Ride"] = 77.3, ["Fly|Ride"] = 220.07, ["Neon"] = 190.32, ["Neon|Ride"] = 176.58, ["Neon|Fly|Ride"] = 539.44, ["Mega|Ride"] = 956.23, ["Mega|Fly|Ride"] = 978.56}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7638.75, ["Ride"] = 7588.93, ["Fly|Ride"] = 5785.5, ["Neon|Fly|Ride"] = 15225, ["Mega|Fly|Ride"] = 56585.59}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 20.29, ["Ride"] = 14.44, ["Fly|Ride"] = 36.49, ["Neon"] = 15.75, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 28.86, ["Neon|Fly|Ride"] = 76.22, ["Mega"] = 127.8, ["Mega|Fly|Ride"] = 425.48}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 13.86, ["Fly"] = 23.63, ["Ride"] = 28.73, ["Fly|Ride"] = 39.38, ["Neon"] = 36.19, ["Neon|Fly"] = 420.2, ["Neon|Ride"] = 142.55, ["Neon|Fly|Ride"] = 154.58, ["Mega|Ride"] = 1230.49, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 7.88, ["Ride"] = 34.1, ["Fly|Ride"] = 88.24, ["Neon"] = 86.71, ["Neon|Ride"] = 71.28, ["Neon|Fly|Ride"] = 177.64, ["Mega"] = 628.62, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 702.01}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 28.85, ["Fly"] = 112.27, ["Ride"] = 59.07, ["Fly|Ride"] = 78.75, ["Neon"] = 154.31, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 205.79, ["Mega"] = 735, ["Mega|Ride"] = 1701.83, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 11.82, ["Fly"] = 16.04, ["Ride"] = 19.69, ["Fly|Ride"] = 38.63, ["Neon|Ride"] = 74.48, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 2552.75, ["Mega|Ride"] = 535.03, ["Mega|Fly|Ride"] = 638.19}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 7350}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3185.14}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 20.98}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 181.92, ["Fly"] = 327.77, ["Ride"] = 196.88, ["Fly|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1631.63}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 19.69, ["Fly"] = 132.4, ["Ride"] = 35.43, ["Fly|Ride"] = 307.47, ["Neon"] = 105, ["Neon|Ride"] = 63.98, ["Neon|Fly|Ride"] = 202.96, ["Mega"] = 630, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 633.2}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 12.89}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 11.73, ["Ride"] = 26.25, ["Neon"] = 85.12, ["Neon|Ride"] = 85.11, ["Mega"] = 1050, ["Mega|Fly"] = 837.1, ["Mega|Fly|Ride"] = 850.92}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2231.25}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 73.5, ["Ride"] = 118.13, ["Fly|Ride"] = 284.04, ["Neon"] = 397.87, ["Neon|Ride"] = 361.69, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1213.44}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 61.94, ["Ride"] = 63.98, ["Fly|Ride"] = 85.32, ["Neon"] = 276.19, ["Neon|Ride"] = 212.75, ["Neon|Fly|Ride"] = 284, ["Mega|Fly|Ride"] = 917.7}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 129.71, ["Fly"] = 285.07, ["Ride"] = 152.03, ["Fly|Ride"] = 197.87, ["Neon"] = 1278.17, ["Neon|Ride"] = 732.59, ["Neon|Fly|Ride"] = 742.12, ["Mega|Fly|Ride"] = 2756.25}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 870.11, ["Fly"] = 2562.28, ["Ride"] = 846.57, ["Fly|Ride"] = 853.13, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 20564.4}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 12.68, ["Ride"] = 37.38, ["Fly|Ride"] = 85.12, ["Neon"] = 99.17, ["Neon|Ride"] = 110.75, ["Neon|Fly|Ride"] = 283.74, ["Mega"] = 921.02, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 921.02}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 385.96, ["Fly"] = 2100, ["Ride"] = 356.6, ["Fly|Ride"] = 361.69, ["Neon"] = 2510.5, ["Neon|Ride"] = 2163.72, ["Neon|Fly|Ride"] = 2552.75, ["Mega"] = 9218.57, ["Mega|Fly|Ride"] = 4856.25}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 39.64}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 11.82, ["Ride"] = 40.69, ["Fly|Ride"] = 121.8, ["Neon"] = 60.9, ["Neon|Ride"] = 127.65, ["Neon|Fly|Ride"] = 209.54, ["Mega"] = 327.8, ["Mega|Ride"] = 377.61, ["Mega|Fly|Ride"] = 415.91}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 6.23, ["Fly"] = 131.25, ["Ride"] = 26.25, ["Fly|Ride"] = 65.62, ["Neon"] = 48.38, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 269.07, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 61.64}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 17.05, ["Ride"] = 28.88, ["Fly|Ride"] = 45.91, ["Neon"] = 154.31, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 201.48, ["Mega"] = 803.06, ["Mega|Ride"] = 1206.18, ["Mega|Fly|Ride"] = 759.84}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 27.57, ["Fly"] = 32.82, ["Ride"] = 29.89, ["Fly|Ride"] = 53.82, ["Neon"] = 120.22, ["Neon|Fly"] = 140.43, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 195.57, ["Mega|Ride"] = 821.15, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 6625.82, ["Fly"] = 6263.66, ["Ride"] = 5511.19, ["Fly|Ride"] = 4725, ["Neon|Ride"] = 14182.56, ["Neon|Fly|Ride"] = 9317.44, ["Mega|Fly|Ride"] = 32850.97}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.8, ["Fly"] = 154.86, ["Ride"] = 26.25, ["Fly|Ride"] = 125.54, ["Neon"] = 32.82, ["Neon|Fly"] = 135.95, ["Neon|Ride"] = 65.79, ["Neon|Fly|Ride"] = 112.07, ["Mega"] = 319.1, ["Mega|Ride"] = 297.84, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 20.94}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 78.75, ["Fly"] = 262.5, ["Ride"] = 105, ["Fly|Ride"] = 227.66, ["Neon"] = 417.38, ["Neon|Ride"] = 418.95, ["Neon|Fly|Ride"] = 535.01, ["Mega"] = 1801.82, ["Mega|Fly|Ride"] = 1991.11}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 60.88, ["Fly"] = 100.36, ["Ride"] = 91.76, ["Fly|Ride"] = 168.09, ["Neon"] = 257.25, ["Neon|Ride"] = 241.48, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 1071.1, ["Mega|Fly|Ride"] = 1011.73}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 22.32, ["Fly"] = 43.87, ["Ride"] = 30.19, ["Fly|Ride"] = 64.32, ["Neon"] = 87.28, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 590.63, ["Mega|Fly|Ride"] = 587.9}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.13, ["Fly"] = 58.98, ["Ride"] = 20.1, ["Fly|Ride"] = 66.73, ["Neon"] = 14.78, ["Neon|Fly"] = 154.39, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 123.37, ["Mega"] = 125.78, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 122.93, ["Mega|Fly|Ride"] = 268.05}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 8.54, ["Ride"] = 26.54, ["Fly|Ride"] = 85.12, ["Neon"] = 56.39, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 321.57, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 480.15}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 15.75, ["Fly"] = 22.19, ["Ride"] = 21.36, ["Fly|Ride"] = 39.35, ["Neon"] = 138.3, ["Neon|Fly"] = 28.73, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 101.07, ["Mega|Fly|Ride"] = 837.1}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 186.38}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 8.56, ["Ride"] = 115.57, ["Fly|Ride"] = 265.96, ["Neon"] = 108.64, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 425.48, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 684.97}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 129.94, ["Fly"] = 169.76, ["Ride"] = 128.13, ["Fly|Ride"] = 134.06}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 42, ["Ride"] = 80.07, ["Fly|Ride"] = 222.03, ["Neon"] = 207.38, ["Neon|Ride"] = 284, ["Neon|Fly|Ride"] = 315.67, ["Mega"] = 777, ["Mega|Ride"] = 841.36, ["Mega|Fly|Ride"] = 846.57}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 525, ["Fly"] = 707.94, ["Ride"] = 497.42, ["Fly|Ride"] = 535.49, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1626.19, ["Mega|Fly|Ride"] = 6665.84}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 168.53, ["Fly"] = 242.37, ["Ride"] = 196.88, ["Fly|Ride"] = 273.41, ["Neon"] = 1349.13, ["Neon|Ride"] = 908.51, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 8367.65, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 72.07}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 9.28, ["Fly"] = 21, ["Ride"] = 23.13, ["Fly|Ride"] = 45.94, ["Neon"] = 72.19, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 94.49, ["Mega|Ride"] = 411.65, ["Mega|Fly|Ride"] = 625.44}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 257.25, ["Fly"] = 462.23, ["Ride"] = 262.5, ["Fly|Ride"] = 393.75, ["Neon"] = 1397.92, ["Neon|Ride"] = 1153.81, ["Neon|Fly|Ride"] = 1031.89, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 10.5}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 40.69, ["Fly"] = 150.94, ["Ride"] = 85.16, ["Fly|Ride"] = 187.21, ["Neon"] = 319.99, ["Neon|Fly"] = 590.63, ["Neon|Ride"] = 327.48, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1388.63, ["Mega|Ride"] = 1504, ["Mega|Fly|Ride"] = 1470}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 128.4, ["Ride"] = 165.51, ["Fly|Ride"] = 212.77, ["Neon|Fly"] = 990.38, ["Neon|Ride"] = 990.38, ["Neon|Fly|Ride"] = 957.29}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.62, ["Fly"] = 106.23, ["Ride"] = 30.97, ["Fly|Ride"] = 136.5, ["Neon"] = 21, ["Neon|Ride"] = 61.01, ["Mega"] = 234.08, ["Mega|Ride"] = 212.82, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 13.13, ["Fly"] = 46.24, ["Ride"] = 26.25, ["Fly|Ride"] = 67.04, ["Neon"] = 78.75, ["Neon|Ride"] = 125.53, ["Neon|Fly|Ride"] = 127.32, ["Mega"] = 262.5, ["Mega|Ride"] = 529.59}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 11.07, ["Ride"] = 39.38, ["Fly|Ride"] = 82.69, ["Neon"] = 45.94, ["Neon|Ride"] = 57.45, ["Neon|Fly|Ride"] = 127.95, ["Mega"] = 301.88, ["Mega|Ride"] = 303.19, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.29, ["Fly"] = 339.28, ["Ride"] = 40.69, ["Fly|Ride"] = 138.22, ["Neon"] = 23.42, ["Neon|Fly"] = 92.17, ["Neon|Ride"] = 47.22, ["Neon|Fly|Ride"] = 128.02, ["Mega"] = 102.21, ["Mega|Fly"] = 259.53, ["Mega|Ride"] = 154.75, ["Mega|Fly|Ride"] = 203.25}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 255.93, ["Fly"] = 421.72, ["Ride"] = 355.72, ["Fly|Ride"] = 367.5, ["Neon|Ride"] = 1603.88, ["Neon|Fly|Ride"] = 1688.91, ["Mega|Fly|Ride"] = 5526.03}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 31.5, ["Fly"] = 131.25, ["Ride"] = 78.75, ["Fly|Ride"] = 140.43, ["Neon"] = 262.5, ["Neon|Ride"] = 284, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 872.82, ["Mega|Ride"] = 1023.75, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 64.26, ["Ride"] = 74.46, ["Fly|Ride"] = 92.13, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 425.48, ["Mega|Fly|Ride"] = 1387.32}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 14.18, ["Fly"] = 65.63, ["Ride"] = 58.22, ["Fly|Ride"] = 275.54, ["Neon|Ride"] = 460.82, ["Mega|Fly|Ride"] = 690.77}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 16.04, ["Ride"] = 32.82, ["Fly|Ride"] = 84, ["Neon"] = 78.75, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 154.28, ["Mega"] = 311.07, ["Mega|Fly"] = 525, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 457.29}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 28.85, ["Ride"] = 16, ["Fly|Ride"] = 36.09, ["Neon"] = 14.44, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 100.84, ["Mega"] = 99.67, ["Mega|Ride"] = 94.42, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 809.92, ["Fly"] = 787.5, ["Ride"] = 742.6, ["Fly|Ride"] = 729.04, ["Neon"] = 2974.31, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 1771.88, ["Mega|Fly|Ride"] = 5967.42}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 171.94, ["Fly"] = 256.24, ["Ride"] = 171.94, ["Fly|Ride"] = 198.95, ["Neon"] = 895.71, ["Neon|Fly"] = 2270.09, ["Neon|Ride"] = 928.71, ["Neon|Fly|Ride"] = 677.8, ["Mega"] = 10636.39, ["Mega|Ride"] = 5833.41, ["Mega|Fly|Ride"] = 2913.32}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 61.94, ["Fly"] = 104.64, ["Ride"] = 91.88, ["Fly|Ride"] = 158.53, ["Neon"] = 292.49, ["Neon|Ride"] = 305.31, ["Neon|Fly|Ride"] = 469.88, ["Mega|Ride"] = 1155, ["Mega|Fly|Ride"] = 1457.57}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 107.63, ["Fly"] = 291.38, ["Ride"] = 131.25, ["Fly|Ride"] = 172.71, ["Neon"] = 765.93, ["Neon|Fly|Ride"] = 778.25, ["Mega"] = 5673.46, ["Mega|Fly|Ride"] = 2123.03}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 17.07, ["Ride"] = 26.25, ["Fly|Ride"] = 71.29, ["Neon"] = 99.05, ["Neon|Ride"] = 80.77, ["Neon|Fly|Ride"] = 305.82, ["Mega|Fly|Ride"] = 687.83}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 236.25, ["Ride"] = 269.37, ["Neon"] = 1036.13, ["Neon|Ride"] = 1021.11, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 64.07, ["Fly"] = 105, ["Ride"] = 71.38, ["Neon|Ride"] = 327.18, ["Mega|Fly|Ride"] = 2836.74}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1155.54, ["Ride"] = 1050, ["Fly|Ride"] = 1049.99, ["Neon"] = 13125, ["Neon|Fly|Ride"] = 4403.17, ["Mega"] = 51054.66, ["Mega|Fly|Ride"] = 15960}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 7.4, ["Fly"] = 50.7, ["Ride"] = 28.8, ["Fly|Ride"] = 79.8, ["Neon"] = 30.19, ["Neon|Fly"] = 125.54, ["Neon|Ride"] = 59.84, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 232.95, ["Mega|Ride"] = 216.57, ["Mega|Fly|Ride"] = 374.75}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 36.33, ["Fly"] = 71.46, ["Ride"] = 48.57, ["Fly|Ride"] = 190.43, ["Neon"] = 315, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 606.73, ["Mega"] = 1014.27, ["Mega|Fly|Ride"] = 1010.63}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 58.97, ["Fly"] = 67.28, ["Ride"] = 57.67, ["Fly|Ride"] = 68.25, ["Neon|Ride"] = 410.82, ["Neon|Fly|Ride"] = 328.21, ["Mega|Fly|Ride"] = 1250.81}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1934.41, ["Ride"] = 1063.78, ["Fly|Ride"] = 868.2, ["Neon|Fly|Ride"] = 4822.55, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 426.57, ["Ride"] = 395.73, ["Fly|Ride"] = 284.04, ["Neon|Ride"] = 1701.83, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7522.29}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 85.24, ["Fly"] = 119.44, ["Ride"] = 123.65, ["Fly|Ride"] = 259.58, ["Neon|Ride"] = 456.75, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 4254.56, ["Mega|Ride"] = 2127.28, ["Mega|Fly|Ride"] = 2127.28}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.3, ["Fly"] = 28.88, ["Ride"] = 18.38, ["Fly|Ride"] = 52.45, ["Neon"] = 59.07, ["Neon|Ride"] = 90.96, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 656.25, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 37.2, ["Fly"] = 42.72, ["Ride"] = 38.03, ["Fly|Ride"] = 77.17, ["Neon"] = 210, ["Neon|Fly"] = 270.21, ["Neon|Ride"] = 138.87, ["Neon|Fly|Ride"] = 255.29, ["Mega"] = 2077.69, ["Mega|Ride"] = 1075.29, ["Mega|Fly|Ride"] = 1049.99}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 918.75, ["Ride"] = 966.61, ["Fly|Ride"] = 977.82, ["Neon"] = 4964.61, ["Neon|Ride"] = 2315.25, ["Neon|Fly|Ride"] = 2859.88, ["Mega|Fly|Ride"] = 13508.79}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 842.42}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3697.32, ["Ride"] = 3946.59, ["Fly|Ride"] = 3659.25, ["Neon|Ride"] = 30484.95, ["Neon|Fly|Ride"] = 15601.46, ["Mega|Fly|Ride"] = 78000.87}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 137.82, ["Fly"] = 210.67, ["Ride"] = 399.31, ["Fly|Ride"] = 367.5, ["Neon"] = 838.69, ["Neon|Ride"] = 1228.4, ["Neon|Fly|Ride"] = 838.69, ["Mega"] = 6381.84, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 40.5, ["Fly"] = 143.08, ["Ride"] = 91.87, ["Fly|Ride"] = 105, ["Neon"] = 369.14, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 391.44, ["Mega|Fly|Ride"] = 2437.88}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 9.19, ["Fly"] = 31.21, ["Ride"] = 23.91, ["Fly|Ride"] = 69.3, ["Neon"] = 85.12, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 157.63, ["Mega"] = 441, ["Mega|Ride"] = 482.91, ["Mega|Fly|Ride"] = 694.22}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 11.58, ["Fly"] = 19.69, ["Ride"] = 17.1, ["Fly|Ride"] = 52.5, ["Neon"] = 164.9, ["Neon|Ride"] = 101.85, ["Neon|Fly|Ride"] = 212.75, ["Mega"] = 1312.5, ["Mega|Ride"] = 624.38, ["Mega|Fly|Ride"] = 718.02}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 12.72, ["Ride"] = 22.32, ["Fly|Ride"] = 84.05, ["Neon"] = 115.17, ["Neon|Ride"] = 106, ["Neon|Fly|Ride"] = 127.65, ["Mega|Ride"] = 518, ["Mega|Fly|Ride"] = 709.47}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 2.63, ["Fly"] = 39.38, ["Ride"] = 17.07, ["Fly|Ride"] = 65.63, ["Neon"] = 28.73, ["Neon|Fly"] = 154.39, ["Neon|Ride"] = 34.73, ["Neon|Fly|Ride"] = 154.28, ["Mega"] = 306.34, ["Mega|Fly|Ride"] = 330.74}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 14.78, ["Ride"] = 57.67, ["Fly|Ride"] = 115.17, ["Neon"] = 102.89, ["Neon|Ride"] = 153.19, ["Neon|Fly|Ride"] = 242.82, ["Mega"] = 551.25, ["Mega|Ride"] = 505.32, ["Mega|Fly|Ride"] = 614.78}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 198.73, ["Fly"] = 233.63, ["Ride"] = 198.19, ["Fly|Ride"] = 228.96, ["Neon"] = 851.03, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 4993.79, ["Mega|Ride"] = 4254.56, ["Mega|Fly|Ride"] = 3070.4}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 18.51, ["Ride"] = 15.75, ["Fly|Ride"] = 35.86, ["Neon"] = 17.29, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 58.78, ["Mega"] = 150.94, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 31.5, ["Fly"] = 85.32, ["Ride"] = 52.5, ["Fly|Ride"] = 91.88, ["Neon"] = 157.5, ["Neon|Fly"] = 207.38, ["Neon|Ride"] = 144.38, ["Neon|Fly|Ride"] = 196.69, ["Mega"] = 446.25, ["Mega|Ride"] = 522.38, ["Mega|Fly|Ride"] = 516.63}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 774.38, ["Ride"] = 807.18, ["Fly|Ride"] = 773.07, ["Neon|Fly|Ride"] = 1437.19, ["Mega|Fly|Ride"] = 4068.75}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 30.18, ["Fly"] = 107.56, ["Ride"] = 36.72, ["Fly|Ride"] = 76.13, ["Neon|Fly"] = 460.82, ["Neon|Ride"] = 156.61, ["Neon|Fly|Ride"] = 196.87, ["Mega"] = 1575, ["Mega|Ride"] = 895.13, ["Mega|Fly|Ride"] = 767.89}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 276.94, ["Ride"] = 183.75, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 992.25}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 78.75, ["Fly"] = 143.08, ["Ride"] = 105, ["Fly|Ride"] = 105, ["Neon"] = 638.27, ["Neon|Fly"] = 646.78, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 420, ["Ride"] = 525, ["Fly|Ride"] = 638.74, ["Neon"] = 2270.09, ["Neon|Ride"] = 2304.03, ["Neon|Fly|Ride"] = 2409.75, ["Mega|Fly|Ride"] = 8621.87}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 10.69, ["Fly"] = 85.53, ["Ride"] = 31.21, ["Neon"] = 55.34, ["Neon|Fly"] = 185.11, ["Neon|Ride"] = 79.8, ["Neon|Fly|Ride"] = 175.88, ["Mega"] = 262.5, ["Mega|Ride"] = 319.1, ["Mega|Fly|Ride"] = 381.08}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3150, ["Ride"] = 4068.75, ["Fly|Ride"] = 3102.75, ["Neon"] = 14585.91, ["Neon|Fly|Ride"] = 6693.75, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 43.93, ["Fly"] = 65.63, ["Ride"] = 64.32, ["Fly|Ride"] = 110.67, ["Neon"] = 246.75, ["Neon|Fly"] = 676.25, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 295.83, ["Mega|Ride"] = 2127.28, ["Mega|Fly|Ride"] = 1504}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 38.07, ["Ride"] = 18.19, ["Fly|Ride"] = 40.69, ["Neon"] = 14.44, ["Neon|Fly"] = 77.2, ["Neon|Ride"] = 27.83, ["Neon|Fly|Ride"] = 80.28, ["Mega"] = 94.45, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 199.99}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 104.27, ["Neon"] = 17.07, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 285.52, ["Mega"] = 121.27, ["Mega|Ride"] = 163.52, ["Mega|Fly|Ride"] = 212.75}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 52.5, ["Fly"] = 92.9, ["Ride"] = 42.56, ["Fly|Ride"] = 57.46, ["Neon|Fly|Ride"] = 209.99, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 430.5, ["Fly"] = 684.84, ["Ride"] = 598.5, ["Fly|Ride"] = 591.21, ["Neon"] = 2978.56, ["Neon|Ride"] = 4916.16, ["Neon|Fly|Ride"] = 3018.75, ["Mega"] = 12119.1, ["Mega|Fly|Ride"] = 13815.03}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3018.75, ["Ride"] = 3987.53, ["Fly|Ride"] = 3412.5}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 15.79, ["Fly"] = 39.38, ["Ride"] = 25.64, ["Fly|Ride"] = 41.5, ["Neon|Ride"] = 71.29, ["Neon|Fly|Ride"] = 105, ["Mega"] = 2552.75, ["Mega|Ride"] = 2017, ["Mega|Fly|Ride"] = 510.42}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 9.17, ["Fly"] = 45.08, ["Ride"] = 23.63, ["Fly|Ride"] = 73.8, ["Neon"] = 74.82, ["Neon|Fly"] = 127.83, ["Neon|Ride"] = 65.42, ["Neon|Fly|Ride"] = 135.14, ["Mega"] = 485.63, ["Mega|Ride"] = 461.64, ["Mega|Fly|Ride"] = 456.58}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 36.75, ["Fly"] = 62.98, ["Ride"] = 39.38, ["Fly|Ride"] = 78.75, ["Neon"] = 196.88, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 210.73, ["Mega|Fly|Ride"] = 824.75}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 170.61, ["Fly"] = 285.07, ["Ride"] = 192.94, ["Fly|Ride"] = 244.13, ["Neon"] = 771.75, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 1110.81, ["Mega"] = 10636.39, ["Mega|Fly|Ride"] = 3453.77}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 2.63, ["Ride"] = 21.37, ["Neon"] = 19.2, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 154.28, ["Mega"] = 91.88, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 320.92}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 168, ["Fly"] = 301.88, ["Ride"] = 183.74, ["Fly|Ride"] = 196.88, ["Neon"] = 721.88, ["Neon|Fly"] = 964.85, ["Neon|Ride"] = 780.82, ["Neon|Fly|Ride"] = 697.1, ["Mega"] = 3120.73, ["Mega|Ride"] = 3120.73, ["Mega|Fly|Ride"] = 2078.37}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 19.3, ["Ride"] = 15.73, ["Fly|Ride"] = 42.88, ["Neon"] = 19.19, ["Neon|Ride"] = 32.17, ["Neon|Fly|Ride"] = 104.99, ["Mega"] = 150.94, ["Mega|Ride"] = 136.17, ["Mega|Fly|Ride"] = 231}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 174.66, ["Fly"] = 194.91, ["Ride"] = 150.94, ["Fly|Ride"] = 220.29, ["Neon"] = 1041.45, ["Neon|Fly|Ride"] = 1092.37, ["Mega"] = 10636.39, ["Mega|Fly|Ride"] = 6381.84}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 9.19, ["Fly"] = 62.99, ["Ride"] = 26.17, ["Fly|Ride"] = 67.98, ["Neon"] = 87.24, ["Neon|Fly"] = 292.62, ["Neon|Ride"] = 91.5, ["Neon|Fly|Ride"] = 127.65, ["Mega"] = 297.84, ["Mega|Ride"] = 334, ["Mega|Fly|Ride"] = 529.59}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Fly|Ride"] = 57.75, ["Neon"] = 9.17, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 36.74, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 110.25, ["Mega|Fly"] = 425.48, ["Mega|Ride"] = 97.13, ["Mega|Fly|Ride"] = 216.55}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.72, ["Neon"] = 3.84, ["Mega"] = 15.74}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Ride"] = 28.74, ["Fly|Ride"] = 101.07, ["Neon"] = 5.6, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 58.98, ["Mega|Fly"] = 202231.73, ["Mega|Ride"] = 76.11, ["Mega|Fly|Ride"] = 199.5}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 52.49, ["Fly"] = 87.83, ["Ride"] = 78.75, ["Fly|Ride"] = 165.83, ["Neon"] = 236.25, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 315, ["Mega|Ride"] = 1206.18, ["Mega|Fly|Ride"] = 1168.13}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.49, ["Fly|Ride"] = 78.75, ["Neon"] = 5.99, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 140.42, ["Mega|Ride"] = 165.38, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 16.04, ["Ride"] = 71.4, ["Neon"] = 59.07, ["Neon|Ride"] = 150.94, ["Mega"] = 296.89, ["Mega|Ride"] = 299.92, ["Mega|Fly|Ride"] = 567.99}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 88.98, ["Neon"] = 2.1, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 10.5, ["Mega|Fly"] = 114.19, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 168.93}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.12, ["Ride"] = 15.98, ["Fly|Ride"] = 36.19, ["Neon"] = 2.1, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 46.07, ["Mega"] = 7.86, ["Mega|Fly"] = 32.99, ["Mega|Ride"] = 15.75, ["Mega|Fly|Ride"] = 52.5}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Ride"] = 14.43, ["Fly|Ride"] = 44.62, ["Neon"] = 2.1, ["Neon|Fly"] = 30.19, ["Neon|Ride"] = 19.16, ["Neon|Fly|Ride"] = 63.05, ["Mega"] = 27.98, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 97.76}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 12.73, ["Mega|Ride"] = 140.42, ["Mega|Fly|Ride"] = 212.75}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 32.04, ["Ride"] = 14.44, ["Fly|Ride"] = 106.39, ["Neon"] = 3.93, ["Neon|Ride"] = 42.56, ["Neon|Fly|Ride"] = 45.93, ["Mega"] = 210, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 38.99, ["Mega|Fly|Ride"] = 98.8}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 142.54, ["Mega"] = 13.13, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 227.96}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 42, ["Ride"] = 17.46, ["Fly|Ride"] = 46.34, ["Neon"] = 5.92, ["Neon|Fly"] = 28.88, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 66.86, ["Mega"] = 43.32, ["Mega|Fly"] = 78.75, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 108.94}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 307.4, ["Mega"] = 10.59, ["Mega|Ride"] = 39.37, ["Mega|Fly|Ride"] = 82.69}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Fly|Ride"] = 282.98, ["Neon"] = 17.33, ["Neon|Ride"] = 26.25, ["Mega"] = 137.82, ["Mega|Ride"] = 170.2, ["Mega|Fly|Ride"] = 142.54}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.41, ["Neon"] = 28.35}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Neon"] = 4.59, ["Neon|Fly"] = 53.2, ["Neon|Ride"] = 32.81, ["Mega"] = 21, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 30.07, ["Ride"] = 15.75, ["Fly|Ride"] = 25.19, ["Neon"] = 2.1, ["Neon|Fly"] = 34.13, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 9.19, ["Mega|Fly"] = 52.47, ["Mega|Ride"] = 17.05, ["Mega|Fly|Ride"] = 57.45}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.82, ["Fly"] = 72.19, ["Ride"] = 218.19, ["Neon"] = 63.83, ["Neon|Ride"] = 57.45, ["Mega|Ride"] = 307.4}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 48.57, ["Neon"] = 3.82, ["Neon|Ride"] = 27.67, ["Neon|Fly|Ride"] = 120.21, ["Mega"] = 28.88, ["Mega|Ride"] = 45.93, ["Mega|Fly|Ride"] = 83.73}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 3.14, ["Ride"] = 59.07, ["Neon"] = 7.86, ["Mega"] = 68.25, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 284}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 20.25, ["Fly|Ride"] = 193.62, ["Neon"] = 11.81, ["Neon|Ride"] = 57.45, ["Neon|Fly|Ride"] = 108.24, ["Mega"] = 42.56, ["Mega|Ride"] = 106.38, ["Mega|Fly|Ride"] = 425.48}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 9.19, ["Neon"] = 2.1, ["Neon|Fly"] = 13.13, ["Neon|Ride"] = 12.47, ["Neon|Fly|Ride"] = 23.13, ["Mega"] = 11.82, ["Mega|Fly"] = 23.63, ["Mega|Ride"] = 20.88, ["Mega|Fly|Ride"] = 39.51}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 20.84, ["Fly|Ride"] = 50.02, ["Neon"] = 20.19, ["Neon|Ride"] = 102.94, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 106.45, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 198.92}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.63, ["Ride"] = 13.13, ["Fly|Ride"] = 154.31, ["Neon"] = 57.46, ["Neon|Ride"] = 123.29, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 236.25, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 705.48}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 45.92, ["Ride"] = 15.75, ["Fly|Ride"] = 27.57, ["Neon"] = 2.1, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 13.1, ["Neon|Fly|Ride"] = 42, ["Mega"] = 23.47, ["Mega|Ride"] = 28.88, ["Mega|Fly|Ride"] = 70.88}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 6.57, ["Neon|Ride"] = 65.63, ["Mega"] = 34.13, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 307.4}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.63, ["Ride"] = 28.88, ["Fly|Ride"] = 131.25, ["Neon"] = 7.76, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 23.62, ["Mega|Ride"] = 40.36, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.67, ["Ride"] = 20.23, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 18, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 4.27, ["Mega|Ride"] = 31.92, ["Mega|Fly|Ride"] = 85.11}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 12.81, ["Fly|Ride"] = 59.07, ["Neon"] = 55.13, ["Neon|Ride"] = 15.98, ["Neon|Fly|Ride"] = 85.11, ["Mega"] = 108.24, ["Mega|Fly"] = 75.54, ["Mega|Ride"] = 140.44}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 196.88, ["Neon"] = 4.29, ["Neon|Ride"] = 31.92, ["Mega"] = 31.49, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 182.33}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 26.17, ["Ride"] = 11.82, ["Fly|Ride"] = 48.95, ["Neon"] = 9.85, ["Neon|Fly"] = 71.29, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 62.19, ["Mega"] = 89.21, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 142.54}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 6.18, ["Neon"] = 42, ["Mega"] = 282.94, ["Mega|Ride"] = 425.48, ["Mega|Fly|Ride"] = 1170.02}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 16.02, ["Fly|Ride"] = 709.55, ["Neon"] = 9.22, ["Neon|Fly"] = 142.55, ["Neon|Ride"] = 22.44, ["Neon|Fly|Ride"] = 68.25, ["Mega"] = 138.17, ["Mega|Ride"] = 155.31, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 71.54, ["Ride"] = 30.19, ["Neon"] = 17.07, ["Neon|Fly"] = 29.39, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 72.34, ["Mega"] = 105, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 65.56, ["Fly|Ride"] = 131.25, ["Neon"] = 33.66, ["Neon|Ride"] = 71.28, ["Mega"] = 313.79, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 19.23, ["Neon"] = 500.07, ["Mega"] = 525, ["Mega|Fly|Ride"] = 565.87}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 3.66, ["Neon"] = 157.5, ["Neon|Ride"] = 131.25, ["Mega"] = 408.19, ["Mega|Ride"] = 283.74}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 4.87, ["Ride"] = 65.63, ["Neon"] = 53.48, ["Neon|Ride"] = 53.82, ["Neon|Fly|Ride"] = 170.63, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 567.99}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.29, ["Neon|Ride"] = 31.92, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 14.43, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 44.63}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 2.1, ["Fly"] = 23.09, ["Ride"] = 17.35, ["Fly|Ride"] = 41.5, ["Neon"] = 46.08, ["Neon|Fly"] = 73.5, ["Neon|Ride"] = 41.32, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 921.02, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 70.81, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 4.61, ["Neon|Ride"] = 39.25, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 23.41, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.57, ["Ride"] = 15.75, ["Neon"] = 6.46, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 32.81, ["Mega|Ride"] = 50.12, ["Mega|Fly|Ride"] = 314.39}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 11.82, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 39.38, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 4.6, ["Fly"] = 65.63, ["Ride"] = 39.38, ["Neon"] = 35.44, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 257.92, ["Mega|Ride"] = 282.94, ["Mega|Fly|Ride"] = 390.48}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 31.11, ["Neon"] = 2.1, ["Neon|Ride"] = 50.7, ["Mega"] = 11.82, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 28.88, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 17.46, ["Fly|Ride"] = 249375, ["Neon"] = 2.63, ["Neon|Fly"] = 40.53, ["Neon|Ride"] = 27.66, ["Neon|Fly|Ride"] = 75.99, ["Mega"] = 30.85, ["Mega|Fly"] = 100.01, ["Mega|Ride"] = 44.68, ["Mega|Fly|Ride"] = 110.35}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 15.89, ["Fly|Ride"] = 31.11, ["Neon"] = 10.5, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 69.57, ["Mega"] = 60.03, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 126.04}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 70.81, ["Neon"] = 3.82, ["Neon|Ride"] = 25.55, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 24.47, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 99.75}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 2.37, ["Neon|Fly"] = 131.23, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 148280, ["Mega"] = 14.44, ["Mega|Fly"] = 105, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 175.23}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 28.85, ["Neon"] = 2.1, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.41, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 18.38, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 127.8}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 18.19, ["Mega|Ride"] = 255.29}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Neon"] = 3.84, ["Neon|Fly"] = 57.46, ["Neon|Ride"] = 92.56, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.69, ["Mega|Ride"] = 93.4, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.66, ["Fly|Ride"] = 73.5, ["Neon"] = 3.83, ["Neon|Ride"] = 20.27, ["Neon|Fly|Ride"] = 57.6, ["Mega"] = 32.82, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 113.82}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 6.57, ["Ride"] = 28.85, ["Neon"] = 90.57, ["Mega"] = 389.17, ["Mega|Ride"] = 454.13, ["Mega|Fly|Ride"] = 610.55}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 4.8, ["Ride"] = 19.69, ["Fly|Ride"] = 196.88, ["Neon"] = 57.75, ["Neon|Ride"] = 142.54, ["Mega"] = 310.94, ["Mega|Ride"] = 339.29, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.26, ["Ride"] = 18.43, ["Fly|Ride"] = 422.04, ["Neon"] = 26.24, ["Neon|Ride"] = 212.77, ["Mega"] = 118.13, ["Mega|Ride"] = 185.09, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 15.72, ["Ride"] = 10.5, ["Neon"] = 2.1, ["Neon|Fly"] = 21.29, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 24.47, ["Mega"] = 10.5, ["Mega|Fly"] = 22.32, ["Mega|Ride"] = 18.38, ["Mega|Fly|Ride"] = 39.38}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 3.89, ["Neon"] = 10.5, ["Neon|Fly"] = 142.55, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 71.28, ["Mega|Ride"] = 291.38}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 31.12, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 78.9, ["Mega"] = 11.82, ["Mega|Ride"] = 45.75, ["Mega|Fly|Ride"] = 77.35}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 42, ["Mega"] = 11.82, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 212.75}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 108.94, ["Ride"] = 19.21, ["Fly|Ride"] = 53.82, ["Neon"] = 9.19, ["Neon|Fly"] = 76.91, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 52.41, ["Mega"] = 106.67, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 216.02}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 157.35, ["Fly"] = 285.07, ["Ride"] = 154.86, ["Fly|Ride"] = 301.88, ["Neon"] = 774.44, ["Neon|Ride"] = 851.03, ["Neon|Fly|Ride"] = 921.02, ["Mega"] = 8509.12, ["Mega|Fly|Ride"] = 3209.11}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 13.13, ["Neon|Ride"] = 84.42, ["Mega"] = 52.5, ["Mega|Fly|Ride"] = 404.76}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 2.63, ["Fly"] = 103.68, ["Ride"] = 42, ["Fly|Ride"] = 142.55, ["Neon"] = 21.89, ["Neon|Ride"] = 168, ["Neon|Fly|Ride"] = 63.83, ["Mega"] = 230.27, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 460.51}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.07, ["Fly|Ride"] = 49.88, ["Neon"] = 3.92, ["Neon|Fly"] = 14.44, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 63.83, ["Mega|Ride"] = 75.99, ["Mega|Fly|Ride"] = 113.82}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 123.41, ["Neon"] = 9.22, ["Neon|Fly"] = 42.56, ["Neon|Ride"] = 103.52, ["Mega"] = 52.5, ["Mega|Ride"] = 184.22}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.1, ["Fly"] = 22.31, ["Ride"] = 17.07, ["Fly|Ride"] = 46.82, ["Neon"] = 19.16, ["Neon|Ride"] = 82.98, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 113.82, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 255.29}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 246.75, ["Neon"] = 63, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 631.82, ["Mega"] = 196.88, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 494.17}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 18.8, ["Ride"] = 13.11, ["Fly|Ride"] = 31.95, ["Neon"] = 19.28, ["Neon|Fly"] = 39.34, ["Neon|Ride"] = 25.99, ["Neon|Fly|Ride"] = 54.26, ["Mega"] = 233.63, ["Mega|Ride"] = 405.72, ["Mega|Fly|Ride"] = 211.32}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 61.64, ["Fly"] = 80.07, ["Ride"] = 82.69, ["Fly|Ride"] = 120.27, ["Neon"] = 332.07, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1256.56}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 213.3, ["Fly"] = 320.3, ["Ride"] = 207.73, ["Fly|Ride"] = 249.38, ["Neon|Ride"] = 735, ["Neon|Fly|Ride"] = 1090.25, ["Mega"] = 10636.39, ["Mega|Fly|Ride"] = 3684.02}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 43.32, ["Fly"] = 57.59, ["Ride"] = 59.07, ["Fly|Ride"] = 105, ["Neon"] = 274.32, ["Neon|Ride"] = 261.19, ["Neon|Fly|Ride"] = 353.45, ["Mega|Ride"] = 1151.27, ["Mega|Fly|Ride"] = 1066.98}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 6.93, ["Ride"] = 26.25, ["Fly|Ride"] = 200.31, ["Neon"] = 15.79, ["Neon|Ride"] = 44.63, ["Mega"] = 153.18, ["Mega|Ride"] = 301.64, ["Mega|Fly|Ride"] = 274.44}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 8.56, ["Ride"] = 22.56, ["Fly|Ride"] = 78.75, ["Neon"] = 73.5, ["Neon|Ride"] = 105.93, ["Neon|Fly|Ride"] = 185.09, ["Mega"] = 272.31, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 344.14}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 17.07, ["Fly|Ride"] = 37.01, ["Neon"] = 2.1, ["Neon|Ride"] = 27.67, ["Neon|Fly|Ride"] = 82.9, ["Mega"] = 106.38, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 100.01, ["Mega|Fly|Ride"] = 163.8}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 6.57, ["Fly"] = 21.34, ["Ride"] = 27.57, ["Fly|Ride"] = 103.69, ["Neon"] = 59.06, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 138.17, ["Mega"] = 140.42, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 284}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 20.97, ["Fly|Ride"] = 43.32, ["Neon"] = 17.07, ["Neon|Ride"] = 33.39, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 124.69, ["Mega|Ride"] = 142.54, ["Mega|Fly|Ride"] = 154.28}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 9.26, ["Ride"] = 26.25, ["Fly|Ride"] = 328.13, ["Neon"] = 32.82, ["Neon|Ride"] = 54.28, ["Mega"] = 179.82, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 28.67, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Fly"] = 28.73, ["Neon|Ride"] = 16.96, ["Neon|Fly|Ride"] = 71.28, ["Mega"] = 10.5, ["Mega|Ride"] = 36.18, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 27.77, ["Ride"] = 19.69, ["Fly|Ride"] = 50.02, ["Neon"] = 19.69, ["Neon|Fly"] = 71.29, ["Neon|Ride"] = 34.72, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 85.11, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 32.04, ["Ride"] = 18.15, ["Fly|Ride"] = 112.77, ["Neon"] = 30.19, ["Neon|Ride"] = 57.45, ["Neon|Fly|Ride"] = 567.99, ["Mega"] = 92.12, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 102.27, ["Fly"] = 127.83, ["Ride"] = 114.86, ["Fly|Ride"] = 172.96, ["Neon"] = 477.88, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 432.87, ["Neon|Fly|Ride"] = 450.19, ["Mega|Fly|Ride"] = 1833.83}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 8.55, ["Ride"] = 49.7, ["Neon"] = 45.49, ["Neon|Ride"] = 108.3, ["Neon|Fly|Ride"] = 896.66, ["Mega"] = 286.89, ["Mega|Ride"] = 332.07, ["Mega|Fly|Ride"] = 460.51}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 13.13, ["Fly|Ride"] = 49.29, ["Neon"] = 13.11, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 32.82, ["Mega"] = 249.9, ["Mega|Fly|Ride"] = 283.5}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 16, ["Ride"] = 84, ["Fly|Ride"] = 154.31, ["Neon"] = 59.07, ["Neon|Ride"] = 89.38, ["Neon|Fly|Ride"] = 178.45, ["Mega"] = 439.61, ["Mega|Ride"] = 424.41, ["Mega|Fly|Ride"] = 452.39}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.92}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 21.36, ["Fly|Ride"] = 212.77, ["Neon"] = 36.01, ["Neon|Ride"] = 45.42, ["Neon|Fly|Ride"] = 567.99, ["Mega"] = 268.42, ["Mega|Ride"] = 355.27, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 33.11, ["Fly"] = 32.82, ["Ride"] = 31.49, ["Fly|Ride"] = 39.38, ["Neon"] = 108.25, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 154.28, ["Neon|Fly|Ride"] = 138.48, ["Mega"] = 2127.28, ["Mega|Ride"] = 695.64, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 64.32, ["Neon"] = 2.1, ["Neon|Ride"] = 28.71, ["Neon|Fly|Ride"] = 154.28, ["Mega"] = 19.69, ["Mega|Ride"] = 62.19, ["Mega|Fly|Ride"] = 177.38}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.93, ["Fly"] = 26.25, ["Ride"] = 39.38, ["Neon"] = 69.11, ["Neon|Ride"] = 230.42, ["Neon|Fly|Ride"] = 191.94, ["Mega"] = 241.46, ["Mega|Fly"] = 384.54, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.39, ["Fly|Ride"] = 57.46, ["Neon"] = 15.31, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 28.73, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 104.74, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 197.22}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Neon"] = 2.1, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 284, ["Mega"] = 25.34, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 155.4}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 31.5, ["Fly"] = 154.86, ["Ride"] = 68.25, ["Neon"] = 186.79, ["Neon|Ride"] = 252, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 746.82, ["Mega|Ride"] = 921.02, ["Mega|Fly|Ride"] = 786.19}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.92, ["Fly"] = 65.63, ["Ride"] = 27.09, ["Fly|Ride"] = 170.63, ["Neon"] = 16.01, ["Neon|Ride"] = 48.37, ["Mega"] = 190.11, ["Mega|Ride"] = 263.44, ["Mega|Fly|Ride"] = 266.99}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.1, ["Fly"] = 92.11, ["Ride"] = 31.5, ["Fly|Ride"] = 74.82, ["Neon"] = 23.62, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 106.38, ["Mega"] = 261.98, ["Mega|Ride"] = 263.99, ["Mega|Fly|Ride"] = 236.43}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 64.32, ["Fly"] = 433.13, ["Ride"] = 99.75, ["Neon"] = 406.88, ["Neon|Ride"] = 262.5, ["Mega|Ride"] = 1765.32, ["Mega|Fly|Ride"] = 1688.91}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 6.56, ["Ride"] = 27.43, ["Fly|Ride"] = 87.75, ["Neon"] = 31.12, ["Neon|Ride"] = 56.39, ["Neon|Fly|Ride"] = 177.22, ["Mega"] = 202.22, ["Mega|Ride"] = 189.27, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 69.7, ["Fly"] = 345.53, ["Ride"] = 89.97, ["Fly|Ride"] = 163.96, ["Neon"] = 253.72, ["Neon|Ride"] = 275.63, ["Neon|Fly|Ride"] = 334, ["Mega"] = 998.16, ["Mega|Ride"] = 835.22, ["Mega|Fly|Ride"] = 811.63}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 25.67, ["Ride"] = 44.88, ["Fly|Ride"] = 130.86, ["Neon"] = 82.9, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 62.34, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 231.53, ["Mega|Ride"] = 301.87, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 3.84, ["Fly"] = 39.38, ["Ride"] = 105, ["Fly|Ride"] = 105, ["Neon"] = 113.85, ["Neon|Ride"] = 108.3, ["Neon|Fly|Ride"] = 526.52, ["Mega|Ride"] = 1063.64, ["Mega|Fly|Ride"] = 307.4}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 13.13, ["Ride"] = 57.79, ["Neon"] = 79.74, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 283.23, ["Mega"] = 236.25, ["Mega|Ride"] = 259.03, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.66, ["Fly"] = 65.63, ["Ride"] = 19.67, ["Neon"] = 39.37, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 213.39, ["Mega"] = 229.17, ["Mega|Ride"] = 270.57, ["Mega|Fly|Ride"] = 381.72}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5409.57, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 15.75, ["Mega|Ride"] = 69.09, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.63, ["Ride"] = 21.89, ["Neon"] = 8.58, ["Neon|Fly"] = 106.39, ["Neon|Ride"] = 60.65, ["Mega"] = 91.91, ["Mega|Ride"] = 326.55, ["Mega|Fly|Ride"] = 307.4}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.1, ["Neon"] = 19.69, ["Neon|Ride"] = 307.59, ["Neon|Fly|Ride"] = 211.68, ["Mega"] = 284, ["Mega|Ride"] = 284}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 2.63, ["Ride"] = 31.21, ["Neon"] = 14.26, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 96.8, ["Mega|Ride"] = 154.28, ["Mega|Fly|Ride"] = 516.48}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 472.03, ["Fly"] = 555.17, ["Ride"] = 513.19, ["Fly|Ride"] = 590.63, ["Neon"] = 1702.04, ["Neon|Ride"] = 1619.71, ["Neon|Fly|Ride"] = 1508.07, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 4.6, ["Fly"] = 57.22, ["Ride"] = 21, ["Fly|Ride"] = 62.2, ["Neon"] = 31.11, ["Neon|Ride"] = 63.83, ["Mega"] = 142.54, ["Mega|Ride"] = 170.2, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 7.87, ["Fly"] = 70.35, ["Ride"] = 28.35, ["Neon"] = 62.99, ["Neon|Fly"] = 315, ["Neon|Ride"] = 80.91, ["Mega"] = 284, ["Mega|Ride"] = 221.03, ["Mega|Fly|Ride"] = 325.82}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 18.51, ["Fly|Ride"] = 319.14, ["Neon"] = 18.54, ["Mega"] = 154.28, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 21.37, ["Neon"] = 5.25, ["Neon|Ride"] = 28.86, ["Neon|Fly|Ride"] = 129.29, ["Mega"] = 52.45, ["Mega|Ride"] = 85.11, ["Mega|Fly|Ride"] = 192.45}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Neon"] = 2.46, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 96.8, ["Mega"] = 15.73, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 234.29}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1443.75}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 11.57, ["Ride"] = 36.37, ["Neon"] = 48.23, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 554.54, ["Mega|Ride"] = 326.55, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Ride"] = 51.19, ["Mega"] = 37.17, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 353.73}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.72, ["Ride"] = 20.74, ["Fly|Ride"] = 424.96, ["Neon"] = 7.87, ["Neon|Fly"] = 42, ["Neon|Ride"] = 31.12, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 130.26, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 206.36}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 392.44, ["Fly"] = 495.38, ["Ride"] = 395.36, ["Fly|Ride"] = 472.5, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1225.33, ["Mega|Fly|Ride"] = 7360.4}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 3.93, ["Fly"] = 196.88, ["Ride"] = 72.19, ["Fly|Ride"] = 142.55, ["Neon"] = 37.25, ["Neon|Ride"] = 130.19, ["Mega"] = 221.25, ["Mega|Ride"] = 167.05}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 28.85, ["Fly|Ride"] = 62.2, ["Neon"] = 2.1, ["Neon|Ride"] = 44.91, ["Neon|Fly|Ride"] = 99.02, ["Mega"] = 31.7, ["Mega|Fly"] = 189, ["Mega|Ride"] = 57.45, ["Mega|Fly|Ride"] = 154.28}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 131.24, ["Neon"] = 3.93, ["Neon|Ride"] = 57.7, ["Neon|Fly|Ride"] = 191.47, ["Mega"] = 19.95, ["Mega|Ride"] = 104.25, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 7.88, ["Fly"] = 44.63, ["Ride"] = 23.42, ["Fly|Ride"] = 142.55, ["Neon"] = 66.8, ["Neon|Ride"] = 84.05, ["Neon|Fly|Ride"] = 158.29, ["Mega"] = 276.56, ["Mega|Ride"] = 565.69, ["Mega|Fly|Ride"] = 276.35}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 8.55, ["Ride"] = 42.56, ["Neon"] = 61.69, ["Neon|Fly|Ride"] = 850.92, ["Mega"] = 301.88, ["Mega|Ride"] = 469.07, ["Mega|Fly|Ride"] = 614.78}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 2.1, ["Ride"] = 17.1, ["Neon"] = 57.46, ["Mega"] = 582.74, ["Mega|Fly|Ride"] = 1228.4}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 13.12, ["Ride"] = 63, ["Fly|Ride"] = 92.13, ["Neon|Ride"] = 92.12, ["Neon|Fly|Ride"] = 141.68, ["Mega"] = 567.99, ["Mega|Ride"] = 465.94, ["Mega|Fly|Ride"] = 425.48}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 343.74, ["Ride"] = 341.25, ["Fly|Ride"] = 530.84, ["Neon"] = 1840.1, ["Neon|Ride"] = 1316.8, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.93, ["Fly"] = 39.38, ["Ride"] = 17.31, ["Fly|Ride"] = 236.25, ["Neon"] = 32, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 185.09, ["Mega"] = 227.63, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 304.5}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.94, ["Ride"] = 28.88, ["Neon"] = 42.56, ["Mega"] = 228.38, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 7.86, ["Ride"] = 28.81, ["Fly|Ride"] = 230.31, ["Neon"] = 25.34, ["Neon|Fly"] = 42.56, ["Neon|Ride"] = 62.19, ["Mega"] = 144.24, ["Mega|Ride"] = 150.88, ["Mega|Fly|Ride"] = 268.05}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 85.12, ["Neon"] = 6.41, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 142.54, ["Mega"] = 28.01, ["Mega|Fly"] = 108.24, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 307.4}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 38.07, ["Ride"] = 57.53, ["Neon"] = 192.94, ["Neon|Ride"] = 189, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 2493.75, ["Mega|Ride"] = 1071.1, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Fly|Ride"] = 144.69, ["Neon"] = 6.55, ["Neon|Fly"] = 185.11, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 36.31, ["Mega|Ride"] = 56.44, ["Mega|Fly|Ride"] = 137.19}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 32.82, ["Fly|Ride"] = 45.94, ["Neon"] = 3.68, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 154.28, ["Mega"] = 28.88, ["Mega|Ride"] = 60.03, ["Mega|Fly|Ride"] = 127.65}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 71.54, ["Fly|Ride"] = 71.29, ["Neon"] = 11.72, ["Neon|Ride"] = 57.59, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 112.76, ["Mega|Ride"] = 97.86, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 57.37, ["Fly"] = 100.36, ["Ride"] = 105, ["Fly|Ride"] = 110.25, ["Neon"] = 284.04, ["Neon|Ride"] = 465.94, ["Neon|Fly|Ride"] = 424.41, ["Mega"] = 922.19, ["Mega|Ride"] = 984.34, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 249.38, ["Ride"] = 355.69, ["Fly|Ride"] = 450.26, ["Neon|Ride"] = 1017.19, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 12763.67, ["Mega|Fly|Ride"] = 6275.49}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.1, ["Neon"] = 20.96, ["Mega"] = 71.44, ["Mega|Ride"] = 150.22, ["Mega|Fly|Ride"] = 353.45}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.59, ["Ride"] = 78.75, ["Neon"] = 10.48, ["Neon|Ride"] = 115.22, ["Mega"] = 57.75, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.63, ["Fly"] = 52.5, ["Ride"] = 26.25, ["Fly|Ride"] = 63, ["Neon"] = 48.38, ["Mega"] = 288.1, ["Mega|Ride"] = 210}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 21, ["Neon"] = 3.7, ["Neon|Fly"] = 37.25, ["Neon|Ride"] = 20.74, ["Neon|Fly|Ride"] = 76.37, ["Mega"] = 46.81, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 598.66}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Neon"] = 6.56, ["Mega"] = 26.25, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.6, ["Ride"] = 20.23, ["Fly|Ride"] = 45.94, ["Neon"] = 3.44, ["Neon|Ride"] = 41.97, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 25.55, ["Mega|Ride"] = 77.15, ["Mega|Fly|Ride"] = 200.43}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.91, ["Fly|Ride"] = 50.13, ["Neon"] = 24.68, ["Neon|Fly"] = 31.5, ["Neon|Ride"] = 31.11, ["Neon|Fly|Ride"] = 94.49, ["Mega"] = 113.82, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 420.15}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 55.13, ["Fly"] = 70.88, ["Ride"] = 65.63, ["Fly|Ride"] = 212.77, ["Neon"] = 118.13, ["Neon|Ride"] = 200.33, ["Neon|Fly|Ride"] = 212.75, ["Mega"] = 534.66, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 62.4, ["Fly"] = 91.88, ["Ride"] = 78.75, ["Fly|Ride"] = 134.06, ["Neon"] = 261.84, ["Neon|Ride"] = 391.13, ["Neon|Fly|Ride"] = 370.16, ["Mega"] = 1688.91, ["Mega|Ride"] = 1486.15, ["Mega|Fly|Ride"] = 1296.75}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 10.5, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 230.27, ["Mega"] = 26.25, ["Mega|Ride"] = 91.35, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 21.46, ["Ride"] = 12.86, ["Fly|Ride"] = 35.72, ["Neon"] = 3.77, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 57.26, ["Mega"] = 27.55, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 26.6, ["Ride"] = 40.25, ["Neon"] = 71.29, ["Neon|Ride"] = 425.48, ["Mega"] = 377.42, ["Mega|Ride"] = 590.61, ["Mega|Fly|Ride"] = 637.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 251.73, ["Fly"] = 249.38, ["Ride"] = 307.47, ["Fly|Ride"] = 307.47, ["Neon|Ride"] = 1276.53, ["Neon|Fly|Ride"] = 1479.54, ["Mega"] = 6240.39, ["Mega|Fly|Ride"] = 5616.03}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 18.38, ["Fly"] = 209.9, ["Ride"] = 52.5, ["Fly|Ride"] = 284.04, ["Neon"] = 135.91, ["Neon|Ride"] = 198.95, ["Neon|Fly|Ride"] = 392.44, ["Mega|Ride"] = 669.38, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 2132.92, ["Neon"] = 4.87, ["Neon|Ride"] = 28.88, ["Mega"] = 63.66, ["Mega|Ride"] = 84.04, ["Mega|Fly|Ride"] = 190.97}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 212.87, ["Ride"] = 15.89, ["Neon"] = 109.58, ["Neon|Ride"] = 85.11, ["Mega"] = 284, ["Mega|Ride"] = 154.28}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 31.08, ["Fly"] = 260.52, ["Ride"] = 39.35, ["Fly|Ride"] = 57.7, ["Neon"] = 274.46, ["Neon|Ride"] = 270.12, ["Neon|Fly|Ride"] = 227.63, ["Mega"] = 2552.75, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 862.62}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 64.32, ["Ride"] = 99.73, ["Fly|Ride"] = 130.2, ["Neon"] = 380.63, ["Neon|Ride"] = 425.52, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 3120.73, ["Mega|Fly|Ride"] = 1972}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 242.37, ["Fly"] = 508.19, ["Ride"] = 262.5, ["Fly|Ride"] = 423.75, ["Neon"] = 921.21, ["Neon|Ride"] = 813.75, ["Neon|Fly|Ride"] = 956.22, ["Mega"] = 4964.02, ["Mega|Fly|Ride"] = 3084.38}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 19.69, ["Ride"] = 74.82, ["Fly|Ride"] = 65.58, ["Neon"] = 77.42, ["Neon|Ride"] = 87.71, ["Neon|Fly|Ride"] = 185.09, ["Mega"] = 367.5, ["Mega|Ride"] = 375.36, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.98, ["Fly|Ride"] = 47.25, ["Neon"] = 4.27, ["Neon|Fly"] = 71.29, ["Neon|Ride"] = 23.04, ["Neon|Fly|Ride"] = 74.82, ["Mega"] = 127.65, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 38.99, ["Ride"] = 27.57, ["Fly|Ride"] = 48.57, ["Neon"] = 27.56, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 97.02, ["Mega"] = 167.21, ["Mega|Ride"] = 147, ["Mega|Fly|Ride"] = 235.13}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 262.5, ["Ride"] = 258.83, ["Fly|Ride"] = 406.88, ["Neon"] = 1312.5, ["Neon|Ride"] = 1400.44, ["Neon|Fly|Ride"] = 1432.73, ["Mega|Fly|Ride"] = 8058.77}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.41, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 27.57, ["Mega|Ride"] = 131.56}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.93, ["Fly"] = 21.32, ["Ride"] = 15.94, ["Fly|Ride"] = 48.57, ["Neon"] = 15.75, ["Neon|Ride"] = 36.74, ["Neon|Fly|Ride"] = 113.82, ["Mega"] = 173.93, ["Mega|Ride"] = 154.28, ["Mega|Fly|Ride"] = 219.91}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 11.68, ["Ride"] = 140.17, ["Neon"] = 104.99, ["Neon|Fly|Ride"] = 298.86, ["Mega"] = 525, ["Mega|Ride"] = 467.25, ["Mega|Fly|Ride"] = 458.07}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 70.14, ["Fly"] = 105.72, ["Ride"] = 55.01, ["Fly|Ride"] = 91.88, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 327.48, ["Mega|Fly|Ride"] = 1701.83}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 27.76, ["Fly"] = 30.19, ["Ride"] = 24.26, ["Fly|Ride"] = 57.33, ["Neon"] = 124.38, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 143.07, ["Mega"] = 875.44, ["Mega|Ride"] = 496.74, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 2.1, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 197.85, ["Mega"] = 18.38, ["Mega|Fly|Ride"] = 425.48}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 23.13, ["Ride"] = 20.23, ["Neon"] = 2.1, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 67.13, ["Mega"] = 17.07, ["Mega|Ride"] = 43.95, ["Mega|Fly|Ride"] = 102.9}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 5.25, ["Ride"] = 41.96, ["Fly|Ride"] = 121.29, ["Neon"] = 14.43, ["Neon|Fly"] = 261.52, ["Neon|Ride"] = 48.43, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 95.73, ["Mega|Ride"] = 140.32, ["Mega|Fly|Ride"] = 230.52}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1636.69, ["Ride"] = 1587.32, ["Fly|Ride"] = 1431.94, ["Neon"] = 6808.12, ["Neon|Fly|Ride"] = 4415.55, ["Mega"] = 18294.6, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 408.7, ["Fly"] = 599.13, ["Ride"] = 519.24, ["Fly|Ride"] = 525, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 2887.5, ["Mega"] = 13815.03, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 292.73, ["Fly"] = 472.5, ["Ride"] = 342.57, ["Fly|Ride"] = 425.25, ["Neon"] = 985.69, ["Neon|Ride"] = 656.24, ["Neon|Fly|Ride"] = 695.63, ["Mega|Fly|Ride"] = 2730}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 235.98, ["Fly"] = 271.19, ["Ride"] = 254.39, ["Fly|Ride"] = 338.55, ["Neon"] = 704.02, ["Neon|Fly"] = 3072.41, ["Neon|Ride"] = 634.02, ["Neon|Fly|Ride"] = 681.71, ["Mega|Fly|Ride"] = 2638.85}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 14.38, ["Fly|Ride"] = 28.4, ["Neon"] = 3.93, ["Neon|Fly"] = 154.39, ["Neon|Ride"] = 40.46, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 32.82, ["Mega|Ride"] = 68.61, ["Mega|Fly|Ride"] = 164.26}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 154.86, ["Fly"] = 399.31, ["Ride"] = 155.5, ["Fly|Ride"] = 241.5, ["Neon"] = 744.65, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 627.64, ["Mega"] = 2411.28, ["Mega|Ride"] = 2270.88, ["Mega|Fly|Ride"] = 2269.82}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 15.98, ["Neon"] = 11.54, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 106.32, ["Mega"] = 115.15, ["Mega|Ride"] = 70.14, ["Mega|Fly|Ride"] = 217.23}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 20.29, ["Ride"] = 18.38, ["Fly|Ride"] = 42, ["Neon"] = 6.3, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 690.77, ["Mega"] = 142.54, ["Mega|Ride"] = 121.27, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 113.82, ["Mega"] = 26.23, ["Mega|Ride"] = 127.65, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 39.25, ["Ride"] = 66.94, ["Fly|Ride"] = 210, ["Neon"] = 215.34, ["Neon|Ride"] = 420, ["Mega"] = 460.51, ["Mega|Ride"] = 775.41, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 65.6, ["Ride"] = 26.25, ["Neon"] = 27.72, ["Neon|Fly|Ride"] = 212.75, ["Mega"] = 105.32, ["Mega|Ride"] = 212.75}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 53.82, ["Neon"] = 3.29, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 17.04, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 16.04, ["Fly|Ride"] = 108.25, ["Neon"] = 6.57, ["Neon|Fly"] = 31.12, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 56.11, ["Mega"] = 48.57, ["Mega|Fly"] = 113.82, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 138.18}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 3.94, ["Fly"] = 57.64, ["Ride"] = 20.74, ["Fly|Ride"] = 55.26, ["Neon"] = 26.8, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 196.49, ["Mega"] = 236.52, ["Mega|Ride"] = 425.48, ["Mega|Fly|Ride"] = 280.82}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 31.21, ["Ride"] = 52.41, ["Neon"] = 112.27, ["Mega"] = 249.38, ["Mega|Ride"] = 796.68}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 24.7, ["Fly|Ride"] = 114.91, ["Neon"] = 22.32, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 690.77, ["Mega"] = 308.44, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 553.1}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.69, ["Fly|Ride"] = 84, ["Neon"] = 3.93, ["Neon|Ride"] = 46.07, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 32.82, ["Mega|Ride"] = 123.2, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 118.01, ["Fly"] = 196.88, ["Ride"] = 170.63, ["Fly|Ride"] = 195.57, ["Neon"] = 722.09, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 879.65, ["Neon|Fly|Ride"] = 1063.64, ["Mega"] = 8509.12, ["Mega|Fly|Ride"] = 2284.71}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 11.82, ["Fly|Ride"] = 62.2, ["Neon"] = 3.92, ["Neon|Ride"] = 20.84, ["Neon|Fly|Ride"] = 47.25, ["Mega"] = 27.57, ["Mega|Ride"] = 65.64, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 3.92, ["Ride"] = 45.32, ["Neon"] = 49.88, ["Neon|Ride"] = 127.65, ["Mega"] = 170.63, ["Mega|Ride"] = 277.25, ["Mega|Fly|Ride"] = 635.25}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 42, ["Ride"] = 118.13, ["Neon"] = 212.77, ["Neon|Ride"] = 355.69, ["Neon|Fly|Ride"] = 427.6, ["Mega"] = 682.5, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 778.59}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 157.5, ["Fly"] = 308.54, ["Ride"] = 199.66, ["Fly|Ride"] = 288.75, ["Neon"] = 768.05, ["Neon|Ride"] = 695.63, ["Neon|Fly|Ride"] = 823.19, ["Mega|Fly|Ride"] = 3437.44}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 14.58, ["Ride"] = 62.42, ["Neon"] = 84, ["Mega"] = 287.44, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 709.47}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 7.87, ["Fly"] = 57.75, ["Ride"] = 50.61, ["Fly|Ride"] = 425.52, ["Neon"] = 131.23, ["Neon|Ride"] = 241.48, ["Neon|Fly|Ride"] = 231, ["Mega"] = 556.5, ["Mega|Ride"] = 441.42, ["Mega|Fly|Ride"] = 565.87}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 918.75, ["Fly"] = 1439.82, ["Ride"] = 1102.5, ["Fly|Ride"] = 958.13, ["Neon|Ride"] = 4255.09, ["Neon|Fly|Ride"] = 3379.69, ["Mega|Fly|Ride"] = 10610.25}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.88, ["Fly"] = 27.67, ["Ride"] = 28.85, ["Fly|Ride"] = 57.1, ["Neon"] = 57.46, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 42.56, ["Neon|Fly|Ride"] = 171.51, ["Mega"] = 302.54, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 292.43}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 2.63, ["Fly"] = 14092.41, ["Ride"] = 52.5, ["Neon"] = 30.44, ["Neon|Ride"] = 63.83, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 232.45, ["Mega|Ride"] = 425.48, ["Mega|Fly|Ride"] = 255.29}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 18.45, ["Fly|Ride"] = 942.38, ["Neon"] = 5.25, ["Neon|Ride"] = 26.49, ["Neon|Fly|Ride"] = 198.65, ["Mega"] = 282.94, ["Mega|Ride"] = 124.38, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 12.86, ["Fly"] = 44.45, ["Ride"] = 60.11, ["Fly|Ride"] = 83.19, ["Neon"] = 50.02, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 199.5, ["Mega"] = 341.25, ["Mega|Ride"] = 291.37, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 21.36, ["Fly|Ride"] = 44.63, ["Neon"] = 27.57, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 131.25, ["Mega|Fly"] = 157.61, ["Mega|Ride"] = 131.02, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 57.38, ["Neon"] = 8.5, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 59.07, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 140.44, ["Fly"] = 199.66, ["Ride"] = 179, ["Fly|Ride"] = 340.41, ["Neon"] = 808.48, ["Neon|Ride"] = 921.62, ["Neon|Fly|Ride"] = 1165.77, ["Mega|Fly|Ride"] = 2978.2}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Neon"] = 6.4, ["Neon|Ride"] = 142.54, ["Neon|Fly|Ride"] = 142.54, ["Mega"] = 61.69, ["Mega|Ride"] = 78.83, ["Mega|Fly|Ride"] = 271.24}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 3.93, ["Fly"] = 42.72, ["Neon"] = 59.07, ["Neon|Ride"] = 72.19, ["Mega"] = 164.07, ["Mega|Ride"] = 163.7, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.56, ["Fly"] = 36.86, ["Ride"] = 18.38, ["Neon"] = 15.75, ["Mega"] = 105.18, ["Mega|Ride"] = 166.06, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 97.49, ["Fly"] = 210, ["Ride"] = 157.5, ["Fly|Ride"] = 430.67, ["Neon"] = 311.06, ["Neon|Ride"] = 507.94, ["Neon|Fly|Ride"] = 635.92, ["Mega"] = 2655.19, ["Mega|Ride"] = 1430.58, ["Mega|Fly|Ride"] = 1644.29}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 72.81, ["Ride"] = 48.91, ["Fly|Ride"] = 142.55, ["Neon"] = 89.25, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 313.79, ["Mega"] = 420, ["Mega|Ride"] = 510.57, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 24.94, ["Ride"] = 46.13, ["Neon"] = 85.31, ["Neon|Ride"] = 104.15, ["Neon|Fly|Ride"] = 1063.64, ["Mega"] = 426.57, ["Mega|Ride"] = 430.5, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 23.63, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 22.31, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 57.75, ["Fly"] = 94.49, ["Ride"] = 77.44, ["Fly|Ride"] = 157.5, ["Neon"] = 273, ["Neon|Fly"] = 267.02, ["Neon|Ride"] = 212.77, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 950.76}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.24, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 588, ["Mega"] = 55.33}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 15.75, ["Fly"] = 117.88, ["Ride"] = 28.85, ["Fly|Ride"] = 59.99, ["Neon"] = 36.74, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 142.54, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 381.08}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 43.32, ["Ride"] = 57.67, ["Fly|Ride"] = 131.25, ["Neon"] = 255.32, ["Neon|Ride"] = 299.3, ["Neon|Fly|Ride"] = 341.25, ["Mega|Fly|Ride"] = 1033.05}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 15.54, ["Ride"] = 14.11, ["Fly|Ride"] = 47.25, ["Neon"] = 2.1, ["Neon|Fly"] = 17.04, ["Neon|Ride"] = 17.28, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 15.7, ["Mega|Fly"] = 29.94, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 54.81}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 3.93, ["Ride"] = 45.93, ["Fly|Ride"] = 1342.64, ["Neon"] = 14.39, ["Neon|Ride"] = 92.12, ["Neon|Fly|Ride"] = 425.48, ["Mega"] = 170.2, ["Mega|Ride"] = 203.17, ["Mega|Fly|Ride"] = 280.27}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 16.04, ["Ride"] = 26.25, ["Neon"] = 95.12, ["Neon|Ride"] = 124.69, ["Neon|Fly|Ride"] = 355.27, ["Mega"] = 480.83, ["Mega|Ride"] = 402.73, ["Mega|Fly|Ride"] = 600.18}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 23.37, ["Fly|Ride"] = 212.77, ["Neon"] = 2.1, ["Neon|Ride"] = 13.83, ["Neon|Fly|Ride"] = 142.54, ["Mega"] = 15.75, ["Mega|Ride"] = 45.75, ["Mega|Fly|Ride"] = 313.04}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.1, ["Fly"] = 210, ["Ride"] = 28.85, ["Fly|Ride"] = 78.75, ["Neon"] = 28.88, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 202.11, ["Mega"] = 262.5, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 307.4, ["Mega|Fly|Ride"] = 326.82}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 15.74, ["Fly"] = 65.63, ["Ride"] = 26.24, ["Fly|Ride"] = 42, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 567.99}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 42.67, ["Fly|Ride"] = 77.7, ["Neon"] = 6.92, ["Neon|Ride"] = 42.56, ["Neon|Fly|Ride"] = 212.75, ["Mega"] = 99.75, ["Mega|Ride"] = 170.2, ["Mega|Fly|Ride"] = 242.1}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 10.5, ["Fly"] = 2135.23, ["Ride"] = 105, ["Fly|Ride"] = 429.78, ["Neon"] = 73.18, ["Neon|Ride"] = 114.48, ["Neon|Fly|Ride"] = 6139.64, ["Mega"] = 311.31, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 18.24, ["Fly|Ride"] = 196.88, ["Neon"] = 5.24, ["Neon|Ride"] = 39.38, ["Mega"] = 70.88, ["Mega|Ride"] = 62.19, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 62.42, ["Ride"] = 39.38, ["Fly|Ride"] = 100.02, ["Neon"] = 3.92, ["Neon|Fly|Ride"] = 828.93, ["Mega"] = 21}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 25.99}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 60.04, ["Fly"] = 78.75, ["Ride"] = 56.44, ["Fly|Ride"] = 113.85, ["Neon"] = 393.75, ["Neon|Fly|Ride"] = 1063.64, ["Mega|Ride"] = 709.47, ["Mega|Fly|Ride"] = 878.58}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 142.55, ["Neon"] = 2.1, ["Neon|Ride"] = 52.5, ["Mega"] = 21, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 90.96, ["Mega|Fly|Ride"] = 319.1}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 493.5, ["Ride"] = 585.86, ["Fly|Ride"] = 589.32, ["Neon"] = 4255.09, ["Neon|Fly|Ride"] = 2977.13, ["Mega"] = 17018.23, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 10.5, ["Fly"] = 49.88, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon"] = 23.94, ["Neon|Ride"] = 105.33, ["Mega"] = 142.54, ["Mega|Fly|Ride"] = 508.6}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 19.69, ["Fly|Ride"] = 48.98, ["Neon"] = 23.05, ["Neon|Ride"] = 29.97, ["Neon|Fly|Ride"] = 121.58, ["Mega"] = 113.82, ["Mega|Ride"] = 130.85, ["Mega|Fly|Ride"] = 208.3}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 13.13, ["Ride"] = 57.67, ["Fly|Ride"] = 106.32, ["Neon"] = 72.19, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 190.41, ["Mega"] = 793.49, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 3.92, ["Fly"] = 34.18, ["Ride"] = 28.73, ["Fly|Ride"] = 131.25, ["Neon"] = 13.13, ["Mega"] = 136.17, ["Mega|Ride"] = 177.31, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 8.17, ["Ride"] = 52.5, ["Fly|Ride"] = 157.5, ["Neon"] = 83.09, ["Neon|Fly"] = 28227.06, ["Neon|Ride"] = 85.3, ["Mega"] = 367.75, ["Mega|Ride"] = 355.27, ["Mega|Fly|Ride"] = 614.78}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 5.04, ["Fly"] = 105, ["Ride"] = 40.46, ["Fly|Ride"] = 59.07, ["Neon"] = 18.52, ["Neon|Ride"] = 57.46, ["Neon|Fly|Ride"] = 184.22, ["Mega"] = 113.82, ["Mega|Fly"] = 423.34, ["Mega|Ride"] = 203.17, ["Mega|Fly|Ride"] = 276.56}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.89, ["Fly|Ride"] = 34.13, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 42, ["Mega"] = 11.32, ["Mega|Fly"] = 62.19, ["Mega|Ride"] = 39.16}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 11.54, ["Fly"] = 69.35, ["Ride"] = 25.64, ["Fly|Ride"] = 57.46, ["Neon"] = 39.35, ["Neon|Fly"] = 384.78, ["Neon|Ride"] = 60.01, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 142.91, ["Mega|Ride"] = 177.31, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 272.25, ["Fly"] = 327.77, ["Ride"] = 314.96, ["Fly|Ride"] = 379.21, ["Neon"] = 1382.91, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1134.92, ["Mega|Fly|Ride"] = 3991.49}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 88.45, ["Ride"] = 115.5, ["Fly|Ride"] = 284.04, ["Neon"] = 393.75, ["Neon|Ride"] = 798.99, ["Neon|Fly|Ride"] = 625.83, ["Mega"] = 1986.89, ["Mega|Ride"] = 3360}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.24, ["Ride"] = 19.23, ["Fly|Ride"] = 39.37, ["Neon"] = 13.13, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega|Fly"] = 211.68, ["Mega|Ride"] = 154.28, ["Mega|Fly|Ride"] = 157.43}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 14.04, ["Fly|Ride"] = 31.08, ["Neon"] = 4.6, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 17.32, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 59.08, ["Mega|Fly"] = 154.28, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.1, ["Ride"] = 22.32, ["Fly|Ride"] = 98.44, ["Neon"] = 39.38, ["Mega"] = 1134.92, ["Mega|Ride"] = 105}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 216.57, ["Fly"] = 300.45, ["Ride"] = 229.69, ["Fly|Ride"] = 236.25, ["Neon|Ride"] = 1772.95, ["Neon|Fly|Ride"] = 1844.37, ["Mega|Fly|Ride"] = 4759.29}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 17.37, ["Ride"] = 13.12, ["Fly|Ride"] = 31.18, ["Neon"] = 13.11, ["Neon|Fly"] = 154.39, ["Neon|Ride"] = 28.85, ["Neon|Fly|Ride"] = 61.1, ["Mega"] = 200.33, ["Mega|Ride"] = 142.54, ["Mega|Fly|Ride"] = 246.39}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.42, ["Ride"] = 42.56, ["Fly|Ride"] = 212.77, ["Neon"] = 18.38, ["Neon|Ride"] = 56.7, ["Mega"] = 108.36, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 230.27}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 3.86, ["Neon|Ride"] = 65.63, ["Mega"] = 28.73, ["Mega|Ride"] = 65.97, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 21.37, ["Fly"] = 54.95, ["Ride"] = 21, ["Fly|Ride"] = 142.87, ["Neon"] = 105, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 157.43, ["Mega"] = 397.82, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 597.19}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 37.84, ["Ride"] = 76.52, ["Fly|Ride"] = 210, ["Neon"] = 103.69, ["Neon|Ride"] = 132.17, ["Neon|Fly|Ride"] = 308.67, ["Mega"] = 385.88, ["Mega|Fly"] = 2233.66, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 525.88}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 28.85, ["Fly"] = 154.86, ["Ride"] = 41.99, ["Fly|Ride"] = 79.42, ["Neon"] = 127.32, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 142.55, ["Neon|Fly|Ride"] = 164.59, ["Mega"] = 984.95, ["Mega|Ride"] = 945, ["Mega|Fly|Ride"] = 538.13}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 42, ["Neon"] = 2.1, ["Neon|Fly"] = 15.49, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 15.69, ["Mega|Ride"] = 33.66, ["Mega|Fly|Ride"] = 144.37}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 154.86, ["Fly"] = 285.07, ["Ride"] = 192.94, ["Fly|Ride"] = 247.74, ["Neon"] = 755.68, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 917.94, ["Mega|Fly|Ride"] = 2887.5}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 8.99, ["Fly"] = 65.63, ["Ride"] = 39.38, ["Fly|Ride"] = 105.33, ["Neon"] = 61.69, ["Neon|Ride"] = 115.7, ["Mega"] = 460.51, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 471.58}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 19.69, ["Fly|Ride"] = 39.38, ["Neon"] = 7.87, ["Mega"] = 61.69, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 144.82}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.85, ["Ride"] = 17.07, ["Fly|Ride"] = 42.56, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 71.28, ["Mega"] = 12.78, ["Mega|Fly"] = 113.82, ["Mega|Ride"] = 28.88, ["Mega|Fly|Ride"] = 124.61}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.43, ["Ride"] = 27.57, ["Fly|Ride"] = 141.91, ["Neon"] = 17.33, ["Neon|Ride"] = 27.65, ["Neon|Fly|Ride"] = 113.96, ["Mega"] = 72.19, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 170.2}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 10.69, ["Fly"] = 45.87, ["Ride"] = 26.6, ["Fly|Ride"] = 65.58, ["Neon"] = 34.64, ["Neon|Ride"] = 50.86, ["Neon|Fly|Ride"] = 87.24, ["Mega"] = 326.78, ["Mega|Ride"] = 231, ["Mega|Fly|Ride"] = 327.8}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 5.92, ["Neon"] = 42.56, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 170.2, ["Mega"] = 183.75, ["Mega|Ride"] = 202.37, ["Mega|Fly|Ride"] = 305.55}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 78.73, ["Mega"] = 15.75, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 159.84}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 8.56, ["Ride"] = 39.17, ["Fly|Ride"] = 95.75, ["Neon"] = 17.07, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 118.08, ["Mega"] = 209.88, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 227.63}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Fly"] = 42.72, ["Ride"] = 21.29, ["Neon"] = 2.1, ["Neon|Ride"] = 53.82, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 21, ["Mega|Ride"] = 50.68, ["Mega|Fly|Ride"] = 154.61}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 16.43, ["Neon"] = 5.25, ["Neon|Ride"] = 25.34, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 78.72, ["Mega|Ride"] = 62.79, ["Mega|Fly|Ride"] = 114.17}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1181.25, ["Ride"] = 1181.25, ["Fly|Ride"] = 1424.07, ["Neon|Fly|Ride"] = 4987.5, ["Mega|Fly|Ride"] = 16041.38}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 16.84, ["Fly|Ride"] = 57.46, ["Neon"] = 22.32, ["Neon|Fly"] = 35.44, ["Neon|Ride"] = 41.5, ["Neon|Fly|Ride"] = 69.35, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 57.28, ["Neon"] = 9.17, ["Neon|Ride"] = 63.83, ["Mega"] = 36.18, ["Mega|Fly"] = 315, ["Mega|Ride"] = 149.63, ["Mega|Fly|Ride"] = 305.28}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 6.57, ["Fly"] = 42.72, ["Ride"] = 19.69, ["Fly|Ride"] = 44.26, ["Neon"] = 142.55, ["Neon|Ride"] = 33.07, ["Neon|Fly|Ride"] = 95.84, ["Mega|Ride"] = 267.75, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 85.05, ["Ride"] = 11.82, ["Fly|Ride"] = 32.82, ["Neon"] = 9.09, ["Neon|Fly"] = 31.92, ["Neon|Ride"] = 20.34, ["Neon|Fly|Ride"] = 42.84, ["Mega"] = 43.83, ["Mega|Ride"] = 83.85, ["Mega|Fly|Ride"] = 161.97}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 62.99, ["Fly"] = 143.08, ["Ride"] = 120.2, ["Fly|Ride"] = 131.25, ["Neon"] = 262.5, ["Neon|Ride"] = 262.5, ["Mega"] = 984.34, ["Mega|Ride"] = 774.38, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 17.35, ["Ride"] = 16.54, ["Neon"] = 6.24, ["Neon|Ride"] = 36.18, ["Mega"] = 52.37, ["Mega|Ride"] = 112.88, ["Mega|Fly|Ride"] = 313.79}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 72.7, ["Ride"] = 17.3, ["Fly|Ride"] = 57.47, ["Neon"] = 10.01, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 87.87, ["Mega|Ride"] = 91.49, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 131.24, ["Fly|Ride"] = 65.85, ["Neon"] = 17.07, ["Neon|Fly"] = 62.22, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 105.32, ["Mega"] = 96.8, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 142.54}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 16, ["Fly|Ride"] = 69.11, ["Neon"] = 3.89, ["Neon|Ride"] = 20.82, ["Neon|Fly|Ride"] = 64.2, ["Mega"] = 26.17, ["Mega|Fly"] = 425.48, ["Mega|Ride"] = 53.2, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 12.74, ["Fly"] = 21.21, ["Ride"] = 21.31, ["Fly|Ride"] = 40.44, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 143.84, ["Mega"] = 355.27, ["Mega|Ride"] = 295.82, ["Mega|Fly|Ride"] = 425.97}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 794.07, ["Ride"] = 876.31, ["Fly|Ride"] = 918.75, ["Neon"] = 1811.25, ["Neon|Ride"] = 1836.19, ["Neon|Fly|Ride"] = 1901.82, ["Mega"] = 10745.79, ["Mega|Fly|Ride"] = 5722.5}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 16.86, ["Ride"] = 17.35, ["Fly|Ride"] = 38.31, ["Neon"] = 3.93, ["Neon|Fly"] = 37.25, ["Neon|Ride"] = 19.16, ["Neon|Fly|Ride"] = 56.37, ["Mega"] = 32.32, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 3.93, ["Neon"] = 31.26, ["Neon|Fly"] = 307.59, ["Neon|Ride"] = 142.54, ["Neon|Fly|Ride"] = 425.48, ["Mega|Ride"] = 197.61, ["Mega|Fly|Ride"] = 400}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 57.75, ["Fly"] = 100.36, ["Ride"] = 64.26, ["Fly|Ride"] = 136.18, ["Neon"] = 469.13, ["Neon|Ride"] = 284, ["Neon|Fly|Ride"] = 411.97, ["Mega"] = 2917.28, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 41.97, ["Fly"] = 113.55, ["Ride"] = 78.75, ["Fly|Ride"] = 105, ["Neon"] = 138.55, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 774.38, ["Mega|Ride"] = 767.89, ["Mega|Fly|Ride"] = 711.65}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 9.19, ["Ride"] = 154.86, ["Fly|Ride"] = 142.55, ["Neon"] = 39.38, ["Neon|Ride"] = 66.94, ["Neon|Fly|Ride"] = 140.42, ["Mega"] = 326.55, ["Mega|Ride"] = 284, ["Mega|Fly|Ride"] = 438.23}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 40.58, ["Fly"] = 64.07, ["Ride"] = 65.63, ["Neon"] = 111.57, ["Neon|Ride"] = 86.42, ["Neon|Fly|Ride"] = 170.04, ["Mega"] = 249.38, ["Mega|Ride"] = 340.38, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 51.18, ["Fly"] = 262.5, ["Neon"] = 178.74, ["Neon|Ride"] = 302.99, ["Neon|Fly|Ride"] = 716.62, ["Mega"] = 562.68, ["Mega|Ride"] = 577.5, ["Mega|Fly|Ride"] = 659.48}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 22.08}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 16.04, ["Ride"] = 27.77, ["Fly|Ride"] = 65.63, ["Neon"] = 26.25, ["Neon|Ride"] = 46.07, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 157.5, ["Mega|Ride"] = 152.25, ["Mega|Fly|Ride"] = 230.5}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.63, ["Neon"] = 57.58, ["Mega"] = 860.01, ["Mega|Fly|Ride"] = 850.92}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 39.19, ["Fly"] = 424.94, ["Ride"] = 51.85, ["Fly|Ride"] = 124.95, ["Neon"] = 198.19, ["Neon|Fly"] = 191.49, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 199.5, ["Mega|Ride"] = 563.33, ["Mega|Fly|Ride"] = 557.82}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 16.58, ["Fly|Ride"] = 41.29, ["Neon"] = 10.49, ["Neon|Fly"] = 25.75, ["Neon|Ride"] = 28.73, ["Neon|Fly|Ride"] = 52.45, ["Mega"] = 138.17, ["Mega|Ride"] = 162.75, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.83, ["Fly"] = 71.54, ["Ride"] = 24.44, ["Fly|Ride"] = 81.38, ["Neon"] = 15.63, ["Neon|Ride"] = 37.68, ["Neon|Fly|Ride"] = 108.57, ["Mega"] = 118.13, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 207.69}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 4.85, ["Neon|Ride"] = 42.56, ["Mega"] = 26.7}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 43.29, ["Ride"] = 56.86, ["Fly|Ride"] = 101.32, ["Neon"] = 144.69, ["Neon|Ride"] = 157.43, ["Neon|Fly|Ride"] = 169.13, ["Mega"] = 564.38, ["Mega|Ride"] = 572.23, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 126.04, ["Ride"] = 27.57, ["Neon"] = 15.74, ["Neon|Fly"] = 145.69, ["Mega"] = 77.15, ["Mega|Ride"] = 170.63}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.25, ["Ride"] = 78.75, ["Fly|Ride"] = 108.25, ["Neon"] = 28.73, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 297.84, ["Mega"] = 288.75, ["Mega|Ride"] = 319.1, ["Mega|Fly|Ride"] = 425.48}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 15.73, ["Fly|Ride"] = 44.63, ["Neon"] = 16.01, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 93.19, ["Mega|Ride"] = 212.75, ["Mega|Fly|Ride"] = 206.07}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 23.63, ["Fly|Ride"] = 115.17, ["Neon"] = 78.75, ["Neon|Ride"] = 425.48, ["Neon|Fly|Ride"] = 260.21, ["Mega"] = 210, ["Mega|Ride"] = 191.47, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 27.77, ["Neon"] = 13.12, ["Neon|Ride"] = 110.44, ["Mega"] = 159.94, ["Mega|Ride"] = 261.85}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 25.74, ["Ride"] = 65.62, ["Fly|Ride"] = 248.07, ["Neon"] = 125.99, ["Neon|Ride"] = 154.28, ["Mega"] = 567.99, ["Mega|Ride"] = 565.87, ["Mega|Fly|Ride"] = 638.67}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 15.75, ["Ride"] = 36.19, ["Neon"] = 102.38, ["Neon|Ride"] = 142.74, ["Neon|Fly|Ride"] = 284, ["Mega"] = 990.94, ["Mega|Ride"] = 656.25}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 12.69, ["Ride"] = 65.63, ["Neon"] = 64.51, ["Mega"] = 431.82, ["Mega|Ride"] = 451.7, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 106.65, ["Ride"] = 71.12, ["Fly|Ride"] = 246.44, ["Neon"] = 461.67, ["Neon|Ride"] = 787.5, ["Mega"] = 453.47, ["Mega|Ride"] = 531.83, ["Mega|Fly|Ride"] = 1046.73}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.42, ["Ride"] = 127.42, ["Neon"] = 11.59, ["Mega"] = 157.5, ["Mega|Ride"] = 326.55}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 12.74, ["Fly|Ride"] = 39.38, ["Neon"] = 2.63, ["Neon|Fly"] = 36.75, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 137.81, ["Mega"] = 34.33, ["Mega|Ride"] = 57.45, ["Mega|Fly|Ride"] = 134.03}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 4.56, ["Ride"] = 26.24, ["Neon"] = 19.69, ["Neon|Ride"] = 40.44, ["Neon|Fly|Ride"] = 307.4, ["Mega"] = 115.77, ["Mega|Ride"] = 130.15, ["Mega|Fly|Ride"] = 212.75}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 16.01, ["Fly|Ride"] = 84, ["Neon"] = 4.68, ["Neon|Ride"] = 21.84, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 30.17, ["Mega|Ride"] = 47.25, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 28.84, ["Fly|Ride"] = 65.63, ["Neon"] = 14.44, ["Neon|Ride"] = 42.56, ["Neon|Fly|Ride"] = 142.54, ["Mega"] = 113.82, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 299.34}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 5.15, ["Ride"] = 21.3, ["Fly|Ride"] = 531.9, ["Neon"] = 36.19, ["Neon|Ride"] = 78.75, ["Mega|Ride"] = 425.48, ["Mega|Fly|Ride"] = 423.34}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.63, ["Ride"] = 21.37, ["Fly|Ride"] = 62.51, ["Neon"] = 28.73, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 78.59, ["Mega"] = 225.44, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 318.61}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 16.89, ["Fly|Ride"] = 39.17, ["Neon"] = 9.19, ["Neon|Ride"] = 69.09, ["Neon|Fly|Ride"] = 86.63, ["Mega"] = 166.69, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 2.1, ["Ride"] = 40.46, ["Neon"] = 12.59, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 79.8, ["Neon|Fly|Ride"] = 106.38, ["Mega"] = 52.5, ["Mega|Fly"] = 355.27, ["Mega|Ride"] = 101.36, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 4.11, ["Ride"] = 62.42, ["Fly|Ride"] = 160.64, ["Neon"] = 63.86, ["Neon|Ride"] = 163.73, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 241.5, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 392.43}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 45.94, ["Ride"] = 64.32, ["Fly|Ride"] = 196.88, ["Neon"] = 209.97, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 284.82, ["Mega"] = 2552.75, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 28.85, ["Neon"] = 3.93, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 31.49, ["Mega"] = 26.25, ["Mega|Fly"] = 85.11, ["Mega|Ride"] = 71.14, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 15.68, ["Neon"] = 69.57, ["Mega"] = 508.6, ["Mega|Ride"] = 455.25, ["Mega|Fly|Ride"] = 1233.83}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 39.25, ["Ride"] = 82.9, ["Fly|Ride"] = 460.61, ["Neon"] = 229.69, ["Neon|Ride"] = 355.27, ["Neon|Fly|Ride"] = 721.88, ["Mega|Ride"] = 1034.59, ["Mega|Fly|Ride"] = 1110.81}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 6.18, ["Fly"] = 190.32, ["Ride"] = 28.3, ["Fly|Ride"] = 89.25, ["Neon"] = 35.44, ["Neon|Ride"] = 185.18, ["Mega"] = 175.31, ["Mega|Ride"] = 154.28, ["Mega|Fly|Ride"] = 308.44}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 17.63, ["Fly|Ride"] = 85.32, ["Neon"] = 3.72, ["Neon|Ride"] = 16.9, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 21, ["Mega|Ride"] = 38.06, ["Mega|Fly|Ride"] = 111.72}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 15.74, ["Fly|Ride"] = 31.14, ["Neon"] = 15.94, ["Neon|Fly"] = 42.53, ["Neon|Ride"] = 34.56, ["Neon|Fly|Ride"] = 87.5, ["Mega|Ride"] = 212.75, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 14.7, ["Ride"] = 14.18, ["Fly|Ride"] = 43.19, ["Neon"] = 2.1, ["Neon|Fly"] = 92.17, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 51.19, ["Mega"] = 20.48, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 123.39}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 19.16, ["Fly|Ride"] = 39.38, ["Neon"] = 3.65, ["Neon|Fly"] = 42.02, ["Neon|Ride"] = 19.28, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 28.88, ["Mega|Fly"] = 168, ["Mega|Ride"] = 47.65, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.72, ["Neon"] = 2.1, ["Neon|Ride"] = 52.82, ["Mega"] = 18.38, ["Mega|Fly|Ride"] = 418.69}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 6.56, ["Ride"] = 157.5, ["Fly|Ride"] = 361.69, ["Neon"] = 32.99, ["Neon|Ride"] = 42.56, ["Neon|Fly|Ride"] = 638.19, ["Mega"] = 292.43, ["Mega|Fly|Ride"] = 759.84}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 4.81, ["Ride"] = 50.38, ["Fly|Ride"] = 71.29, ["Neon"] = 62.34, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 345.85, ["Mega|Ride"] = 425.48, ["Mega|Fly|Ride"] = 425.48}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 6.56, ["Fly"] = 16.04, ["Ride"] = 18, ["Fly|Ride"] = 48.62, ["Neon"] = 32.8, ["Neon|Fly"] = 105, ["Neon|Ride"] = 32.75, ["Neon|Fly|Ride"] = 105, ["Mega"] = 709.47, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 362.29}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 49.88, ["Fly|Ride"] = 142.55, ["Neon"] = 355.31, ["Neon|Ride"] = 526.58, ["Mega"] = 1317.86, ["Mega|Ride"] = 1968.75}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 9, ["Ride"] = 64.32, ["Fly|Ride"] = 150.86, ["Neon"] = 65.63, ["Neon|Ride"] = 79.79, ["Mega"] = 534.85, ["Mega|Fly"] = 653.08, ["Mega|Ride"] = 567.67}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 24.57, ["Ride"] = 19.69, ["Fly|Ride"] = 57.46, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 23.06, ["Neon|Fly|Ride"] = 57.75, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 261.68}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 15.91, ["Fly|Ride"] = 28.88, ["Neon"] = 3.82, ["Neon|Fly"] = 23.37, ["Neon|Ride"] = 17.29, ["Neon|Fly|Ride"] = 45.91, ["Mega"] = 28.88, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 89.24}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 360.93, ["Ride"] = 421.8, ["Fly|Ride"] = 433.13, ["Neon|Fly|Ride"] = 1595.47, ["Mega|Fly|Ride"] = 6949.83}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 5.25, ["Ride"] = 34.09, ["Neon"] = 26.25, ["Mega"] = 365.91, ["Mega|Ride"] = 526.52, ["Mega|Fly|Ride"] = 489.28}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.94, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Ride"] = 21.29, ["Neon|Fly|Ride"] = 142.54, ["Mega"] = 42.56, ["Mega|Ride"] = 44.8, ["Mega|Fly|Ride"] = 86.97}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 65.63, ["Ride"] = 106.24, ["Fly|Ride"] = 531.9, ["Neon"] = 220.73, ["Neon|Ride"] = 270.38, ["Neon|Fly|Ride"] = 533.51, ["Mega"] = 744.57, ["Mega|Ride"] = 804.29, ["Mega|Fly|Ride"] = 760.59}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 21.25, ["Ride"] = 15.75, ["Fly|Ride"] = 85.12, ["Neon"] = 11.54, ["Neon|Fly"] = 66.93, ["Neon|Ride"] = 27.75, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 78.68, ["Mega|Fly"] = 108.94, ["Mega|Ride"] = 92.14, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly|Ride"] = 154.31, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 129.78, ["Mega"] = 14.44, ["Mega|Ride"] = 76.22, ["Mega|Fly|Ride"] = 188.61}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 39.38, ["Ride"] = 65.63, ["Neon"] = 161, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 313.79, ["Mega"] = 1276.38, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 760.23}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 28.73, ["Neon"] = 5.24, ["Neon|Ride"] = 55.34, ["Mega"] = 51, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 38.07, ["Ride"] = 59.8, ["Fly|Ride"] = 144.38, ["Neon"] = 384.61, ["Neon|Ride"] = 262.5, ["Mega|Ride"] = 1674.19, ["Mega|Fly|Ride"] = 921.02}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.63, ["Ride"] = 51.19, ["Neon"] = 26.4, ["Neon|Ride"] = 71.46, ["Mega"] = 194.92, ["Mega|Ride"] = 181.9, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 71.54, ["Ride"] = 71.54, ["Neon"] = 10.5, ["Neon|Ride"] = 92.25, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 55.13, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 28.23, ["Ride"] = 42.72, ["Fly|Ride"] = 328.13, ["Neon"] = 183.1, ["Neon|Ride"] = 257.41, ["Neon|Fly|Ride"] = 425.48, ["Mega"] = 393.75, ["Mega|Ride"] = 2605.32, ["Mega|Fly|Ride"] = 1050.89}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 25.14, ["Ride"] = 27.75, ["Fly|Ride"] = 239.53, ["Neon"] = 2.63, ["Neon|Fly"] = 65.62, ["Neon|Ride"] = 33.39, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 29.89, ["Mega|Ride"] = 81.46, ["Mega|Fly|Ride"] = 148.18}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 14.7, ["Ride"] = 23.63, ["Fly|Ride"] = 101.08, ["Neon"] = 72.45, ["Neon|Ride"] = 34.13, ["Mega"] = 127.65}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 12.72, ["Ride"] = 24.94, ["Neon"] = 48.57, ["Neon|Ride"] = 72.42, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 297.84, ["Mega|Ride"] = 220.33, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 7.85, ["Ride"] = 44.5, ["Fly|Ride"] = 73.5, ["Neon"] = 62.2, ["Neon|Ride"] = 103.52, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 333.14, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 38.41, ["Fly"] = 45.94, ["Ride"] = 32.82, ["Fly|Ride"] = 63.83, ["Neon"] = 62.36, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 370.13, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 295.32}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 45.93, ["Fly"] = 196.88, ["Ride"] = 99.75, ["Fly|Ride"] = 260.55, ["Neon"] = 216.46, ["Neon|Fly"] = 411.7, ["Neon|Ride"] = 288.7, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 1156.54, ["Mega|Ride"] = 1088.63, ["Mega|Fly|Ride"] = 1023.74}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 189.37, ["Neon"] = 9.17, ["Neon|Fly"] = 85.12, ["Neon|Ride"] = 42.56, ["Neon|Fly|Ride"] = 319.1, ["Mega"] = 77.15, ["Mega|Ride"] = 116.6, ["Mega|Fly|Ride"] = 272.31}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.93, ["Ride"] = 26.25, ["Fly|Ride"] = 52.5, ["Neon"] = 12.78, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 175, ["Mega|Fly"] = 284, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 170.2}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 6.97, ["Ride"] = 44.01, ["Fly|Ride"] = 36.19, ["Neon"] = 45.94, ["Neon|Ride"] = 85.2, ["Neon|Fly|Ride"] = 636.72, ["Mega|Ride"] = 443.62, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 14.81, ["Fly|Ride"] = 100.02, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.98, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 11.8, ["Mega|Fly"] = 77.15, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 91.35}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 52.45, ["Fly"] = 114.26, ["Ride"] = 100.36, ["Fly|Ride"] = 284.04, ["Neon"] = 199.37, ["Neon|Fly"] = 2411.57, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 424.41, ["Mega"] = 957.29, ["Mega|Ride"] = 708.75, ["Mega|Fly|Ride"] = 855.37}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 13.13, ["Fly|Ride"] = 72.19, ["Neon"] = 5.02, ["Neon|Fly"] = 42.56, ["Neon|Ride"] = 185.09, ["Mega"] = 28.87, ["Mega|Fly"] = 106.38, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 31.82, ["Neon"] = 16.9, ["Neon|Ride"] = 65.64, ["Neon|Fly|Ride"] = 105, ["Mega"] = 134.37, ["Mega|Ride"] = 192.28, ["Mega|Fly|Ride"] = 410.17}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 76.13, ["Ride"] = 100.46, ["Neon"] = 238.88, ["Neon|Ride"] = 294.25, ["Neon|Fly|Ride"] = 320.24, ["Mega"] = 813.75, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 866.93}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 36.75, ["Neon"] = 11.74, ["Neon|Fly"] = 46.1, ["Neon|Ride"] = 1417.21, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 60.03, ["Mega|Fly"] = 125.53, ["Mega|Ride"] = 105.76, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 6.56}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 85.32, ["Ride"] = 40.31, ["Fly|Ride"] = 262.47, ["Neon"] = 5.25, ["Neon|Ride"] = 32.99, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 27.45, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 191.63}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 105.36, ["Ride"] = 144.38, ["Fly|Ride"] = 478.71, ["Neon"] = 688.27, ["Neon|Ride"] = 525, ["Mega|Ride"] = 2816.52, ["Mega|Fly|Ride"] = 2556.12}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.84, ["Ride"] = 42.56, ["Neon"] = 21, ["Neon|Ride"] = 61.64, ["Mega"] = 147, ["Mega|Fly|Ride"] = 297.84}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 213.53, ["Ride"] = 19.69, ["Neon"] = 3.94, ["Neon|Ride"] = 23.42, ["Neon|Fly|Ride"] = 89.36, ["Mega"] = 24.94, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 227.63}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 6.39, ["Fly"] = 131.25, ["Ride"] = 28.81, ["Neon"] = 52.5, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 284, ["Mega"] = 350.44, ["Mega|Ride"] = 638.19, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 6.57, ["Fly"] = 75.17, ["Ride"] = 23.13, ["Fly|Ride"] = 39.38, ["Neon"] = 42.56, ["Neon|Ride"] = 91.5, ["Neon|Fly|Ride"] = 97.86, ["Mega"] = 453.48, ["Mega|Fly|Ride"] = 637.13}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 17.07, ["Ride"] = 55.86, ["Fly|Ride"] = 77.17, ["Neon"] = 117.5, ["Neon|Ride"] = 154.28, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 497.44, ["Mega|Ride"] = 442.32, ["Mega|Fly|Ride"] = 516.35}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 120.09, ["Fly"] = 199.84, ["Ride"] = 136.49, ["Fly|Ride"] = 194.6, ["Neon"] = 597.19, ["Neon|Ride"] = 444.51, ["Neon|Fly|Ride"] = 498.75, ["Mega|Fly|Ride"] = 2361.63}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 4.68, ["Fly"] = 12.74, ["Ride"] = 15.72, ["Fly|Ride"] = 30.19, ["Neon"] = 35.43, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 30.82, ["Neon|Fly|Ride"] = 61.64, ["Mega|Ride"] = 328.69, ["Mega|Fly|Ride"] = 230.27}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 3.94, ["Ride"] = 23.47, ["Neon"] = 13.12, ["Neon|Ride"] = 42, ["Mega"] = 145.68, ["Mega|Ride"] = 227.63, ["Mega|Fly|Ride"] = 460.51}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 5.25, ["Fly"] = 230.62, ["Ride"] = 143.08, ["Fly|Ride"] = 62.2, ["Neon"] = 78.73, ["Neon|Ride"] = 108.3, ["Mega"] = 420, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 35.93, ["Ride"] = 54.39, ["Fly|Ride"] = 142.55, ["Neon"] = 179.46, ["Neon|Ride"] = 185.11, ["Neon|Fly|Ride"] = 275.63, ["Mega|Ride"] = 735, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 14.44, ["Ride"] = 210, ["Neon"] = 113.85, ["Neon|Ride"] = 157.43, ["Mega"] = 341.25, ["Mega|Ride"] = 522.26, ["Mega|Fly|Ride"] = 614.78}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 212.29, ["Ride"] = 367.5, ["Fly|Ride"] = 459.38, ["Neon"] = 1419.08, ["Neon|Ride"] = 1050}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 26.25, ["Ride"] = 33.21, ["Fly|Ride"] = 63, ["Neon"] = 125.09, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 156.98, ["Mega"] = 632.88, ["Mega|Ride"] = 518, ["Mega|Fly|Ride"] = 584.94}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 18.31, ["Ride"] = 15.74, ["Fly|Ride"] = 50.02, ["Neon"] = 2.1, ["Neon|Fly"] = 51.19, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 42, ["Mega"] = 15.73, ["Mega|Ride"] = 28.88, ["Mega|Fly|Ride"] = 76.13}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.5, ["Ride"] = 24.94, ["Neon"] = 19.69, ["Neon|Fly|Ride"] = 212.75, ["Mega"] = 132.57, ["Mega|Ride"] = 266.99, ["Mega|Fly|Ride"] = 383.92}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.89, ["Ride"] = 32.82, ["Fly|Ride"] = 157.49, ["Neon"] = 15.04, ["Neon|Ride"] = 60.38, ["Neon|Fly|Ride"] = 656.25, ["Mega|Fly"] = 567.99, ["Mega|Ride"] = 121.57, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 393.75, ["Fly"] = 577.78, ["Ride"] = 393.75, ["Fly|Ride"] = 425.52, ["Neon"] = 2127.56, ["Neon|Fly|Ride"] = 1417.5, ["Mega|Ride"] = 6381.84, ["Mega|Fly|Ride"] = 4950.4}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 17.35, ["Fly|Ride"] = 39.17, ["Neon"] = 22.16, ["Neon|Ride"] = 28.69, ["Neon|Fly|Ride"] = 82.69, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 308.06}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.93, ["Fly"] = 21.32, ["Ride"] = 20.74, ["Fly|Ride"] = 31.22, ["Neon|Fly"] = 39.18, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 239.33, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 177.64, ["Mega|Fly|Ride"] = 850.92}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.91, ["Fly"] = 21, ["Ride"] = 28.29, ["Fly|Ride"] = 57.75, ["Neon"] = 12.85, ["Neon|Fly"] = 105, ["Neon|Ride"] = 46.07, ["Neon|Fly|Ride"] = 101.07, ["Mega"] = 112.68, ["Mega|Fly"] = 113.82, ["Mega|Ride"] = 113.55, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 60.33, ["Fly"] = 94.5, ["Ride"] = 52.5, ["Fly|Ride"] = 85.12, ["Neon"] = 157.45, ["Neon|Ride"] = 106.39, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 641.39, ["Mega|Ride"] = 610.55, ["Mega|Fly|Ride"] = 567.99}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 28.04, ["Fly|Ride"] = 57.46, ["Neon"] = 9.28, ["Neon|Fly|Ride"] = 210, ["Mega"] = 102.13, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 240.4, ["Mega|Fly|Ride"] = 849.85}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.92, ["Fly"] = 52.5, ["Ride"] = 19.67, ["Neon"] = 109.45, ["Neon|Ride"] = 157.5, ["Mega"] = 709.47, ["Mega|Ride"] = 314.99, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 24.49, ["Fly|Ride"] = 284.04, ["Neon"] = 3.29, ["Neon|Ride"] = 50.02, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 26.25, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 284}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 9.13, ["Ride"] = 1315.9, ["Neon"] = 13.13, ["Mega"] = 268.05}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 16.04, ["Ride"] = 39.38, ["Neon"] = 40.69, ["Neon|Ride"] = 139.73, ["Mega"] = 249.38, ["Mega|Ride"] = 510.57, ["Mega|Fly|Ride"] = 509.51}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 7.86, ["Fly"] = 22.37, ["Ride"] = 22.44, ["Fly|Ride"] = 55.13, ["Neon"] = 41.5, ["Neon|Fly"] = 115.95, ["Neon|Ride"] = 49.07, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 328.13, ["Mega|Ride"] = 304.81, ["Mega|Fly|Ride"] = 299.15}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 171.5, ["Fly"] = 308.54, ["Ride"] = 191.16, ["Fly|Ride"] = 237.14, ["Neon"] = 706.13, ["Neon|Ride"] = 768.41, ["Neon|Fly|Ride"] = 788.9, ["Mega|Fly|Ride"] = 4641}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 56.97, ["Neon"] = 36.19, ["Neon|Ride"] = 40.34, ["Neon|Fly|Ride"] = 130.6, ["Mega"] = 200.33, ["Mega|Ride"] = 284, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 21.87, ["Neon"] = 11.72, ["Neon|Ride"] = 30.77, ["Neon|Fly|Ride"] = 142.63, ["Mega"] = 175.3, ["Mega|Fly"] = 263.8, ["Mega|Ride"] = 191.47, ["Mega|Fly|Ride"] = 391.79}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 31.5, ["Ride"] = 87.36, ["Fly|Ride"] = 249.38, ["Neon"] = 78.68, ["Neon|Ride"] = 129.44, ["Neon|Fly|Ride"] = 316.32, ["Mega"] = 259.88, ["Mega|Ride"] = 343.88, ["Mega|Fly|Ride"] = 384.57}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 51.1, ["Fly"] = 393.75, ["Ride"] = 59.07, ["Fly|Ride"] = 131.25, ["Neon"] = 255.32, ["Neon|Ride"] = 241.5, ["Neon|Fly|Ride"] = 325.49, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1163.65}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 11.81, ["Fly"] = 64.32, ["Ride"] = 52.48, ["Fly|Ride"] = 103.69, ["Neon"] = 31.22, ["Neon|Ride"] = 94.49, ["Neon|Fly|Ride"] = 425.48, ["Mega"] = 170.63, ["Mega|Fly"] = 473.33, ["Mega|Ride"] = 185.78, ["Mega|Fly|Ride"] = 320.44}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16.02, ["Fly|Ride"] = 59.07, ["Neon"] = 9.19, ["Neon|Ride"] = 33.53, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 3.93, ["Ride"] = 36.72, ["Fly|Ride"] = 164.07, ["Neon"] = 26.25, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 321.07, ["Mega"] = 97.23, ["Mega|Ride"] = 143.07, ["Mega|Fly|Ride"] = 297.93}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 51.48, ["Ride"] = 78.75, ["Fly|Ride"] = 157.5, ["Neon"] = 140.12, ["Neon|Ride"] = 178.59, ["Neon|Fly|Ride"] = 298.55, ["Mega"] = 419.99, ["Mega|Ride"] = 451.5, ["Mega|Fly|Ride"] = 558.89}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 4.86, ["Neon|Fly"] = 183.75, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 125.53, ["Mega"] = 48.43, ["Mega|Ride"] = 119.26, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.94, ["Ride"] = 131.25, ["Fly|Ride"] = 71.29, ["Neon"] = 42, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 455.25, ["Mega"] = 118.13, ["Mega|Ride"] = 355.27, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1367.54, ["Fly"] = 1312.5, ["Ride"] = 1319.52, ["Fly|Ride"] = 1496.25, ["Neon"] = 3829.58, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Ride"] = 12622.21, ["Mega|Fly|Ride"] = 13201.41}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 7.77, ["Ride"] = 71.54, ["Neon"] = 65.58, ["Neon|Ride"] = 170.22, ["Neon|Fly|Ride"] = 227.63, ["Mega"] = 297.94, ["Mega|Ride"] = 327.08, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Ride"] = 24.14, ["Fly|Ride"] = 70.39, ["Neon"] = 7.86, ["Neon|Fly"] = 71.29, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 54.42, ["Mega|Ride"] = 71.28, ["Mega|Fly|Ride"] = 109.56}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 8.49, ["Ride"] = 104.01, ["Mega|Ride"] = 385.88, ["Mega|Fly|Ride"] = 411.65}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Fly"] = 30.07, ["Ride"] = 23.42, ["Fly|Ride"] = 425.52, ["Neon"] = 2.1, ["Neon|Ride"] = 21.29, ["Neon|Fly|Ride"] = 142.54, ["Mega"] = 14.97, ["Mega|Ride"] = 28.81, ["Mega|Fly|Ride"] = 113.82}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 68.25, ["Ride"] = 126, ["Fly|Ride"] = 230.31, ["Neon"] = 240.19, ["Neon|Ride"] = 314.25, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1050.89, ["Mega|Ride"] = 1023.75, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.56, ["Fly"] = 98.44, ["Ride"] = 19.69, ["Fly|Ride"] = 806.05, ["Neon"] = 31.47, ["Neon|Ride"] = 84, ["Mega"] = 334, ["Mega|Ride"] = 220.82, ["Mega|Fly|Ride"] = 248.91}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 18.47, ["Neon"] = 12.68, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 52.5, ["Mega|Ride"] = 142.54, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 32.8, ["Fly"] = 65.63, ["Ride"] = 46.08, ["Fly|Ride"] = 154.31, ["Neon"] = 97.88, ["Neon|Ride"] = 91.8, ["Neon|Fly|Ride"] = 221.25, ["Mega"] = 308.7, ["Mega|Ride"] = 420.15, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 3.93, ["Fly"] = 170.63, ["Ride"] = 36.27, ["Fly|Ride"] = 78.75, ["Neon"] = 45.65, ["Neon|Ride"] = 85.05, ["Neon|Fly|Ride"] = 154.95, ["Mega"] = 261.85, ["Mega|Ride"] = 203.44, ["Mega|Fly|Ride"] = 414.84}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 38.79, ["Neon"] = 534.02, ["Neon|Ride"] = 786.19, ["Neon|Fly|Ride"] = 889.23, ["Mega"] = 1312.5, ["Mega|Ride"] = 1049.99, ["Mega|Fly|Ride"] = 1461.46}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.89, ["Ride"] = 57.39, ["Fly|Ride"] = 65.63, ["Neon"] = 19.57, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 74.48, ["Mega|Ride"] = 100.12, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 4.64, ["Fly"] = 65.63, ["Ride"] = 21.93, ["Fly|Ride"] = 62.55, ["Neon"] = 50.06, ["Neon|Ride"] = 71.45, ["Neon|Fly|Ride"] = 71.28, ["Mega"] = 215.3, ["Mega|Ride"] = 321.57, ["Mega|Fly|Ride"] = 373.02}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 98.83, ["Ride"] = 150.94, ["Fly|Ride"] = 202, ["Neon"] = 463.31, ["Neon|Ride"] = 406.48, ["Neon|Fly|Ride"] = 563, ["Mega|Ride"] = 1575, ["Mega|Fly|Ride"] = 1509.38}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Ride"] = 16.99, ["Fly|Ride"] = 41.76, ["Neon"] = 13.13, ["Neon|Fly"] = 62.36, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 62.99, ["Mega"] = 65.62, ["Mega|Ride"] = 82.24, ["Mega|Fly|Ride"] = 176.34}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.89, ["Fly"] = 53.82, ["Ride"] = 20.29, ["Fly|Ride"] = 57.7, ["Neon"] = 15.75, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 105, ["Mega"] = 216.09, ["Mega|Ride"] = 154.28, ["Mega|Fly|Ride"] = 222.7}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 46.24, ["Ride"] = 15.75, ["Neon"] = 2.1, ["Neon|Fly"] = 23.15, ["Neon|Ride"] = 15.73, ["Neon|Fly|Ride"] = 46.07, ["Mega"] = 12.29, ["Mega|Fly"] = 113.82, ["Mega|Ride"] = 23.63, ["Mega|Fly|Ride"] = 78.38}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 15.75, ["Neon"] = 3.4, ["Neon|Ride"] = 42.56, ["Neon|Fly|Ride"] = 77.15, ["Mega"] = 12.78, ["Mega|Fly"] = 85.11, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 154.28}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 133.89, ["Ride"] = 41.41, ["Neon"] = 11.82, ["Neon|Ride"] = 62.19, ["Neon|Fly|Ride"] = 507.71, ["Mega"] = 146.79, ["Mega|Ride"] = 152.51, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 28.81, ["Ride"] = 59.07, ["Neon"] = 98.44, ["Neon|Ride"] = 638.19, ["Neon|Fly|Ride"] = 630, ["Mega"] = 460.51, ["Mega|Ride"] = 523.32, ["Mega|Fly|Ride"] = 628.31}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 14.47, ["Ride"] = 16, ["Fly|Ride"] = 38.31, ["Neon"] = 12.68, ["Neon|Fly"] = 21.36, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 47.18, ["Mega"] = 91.88, ["Mega|Fly"] = 92.42, ["Mega|Ride"] = 126.45, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 6.57, ["Fly"] = 105, ["Ride"] = 29.98, ["Fly|Ride"] = 64.8, ["Neon"] = 7.88, ["Neon|Fly"] = 39.18, ["Neon|Ride"] = 17.37, ["Neon|Fly|Ride"] = 75.54, ["Mega"] = 97.13, ["Mega|Fly"] = 185.09, ["Mega|Ride"] = 111.45, ["Mega|Fly|Ride"] = 137.16}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 3.93, ["Ride"] = 27.57, ["Fly|Ride"] = 115.71, ["Neon"] = 9.72, ["Neon|Fly"] = 135.95, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 82.69, ["Mega|Fly"] = 408.19, ["Mega|Ride"] = 80.53, ["Mega|Fly|Ride"] = 228.85}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 11.69, ["Fly"] = 131.25, ["Ride"] = 46.24, ["Neon"] = 24.94, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 212.75, ["Mega"] = 239.54, ["Mega|Fly"] = 537.65, ["Mega|Ride"] = 261.35, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 5.2, ["Fly"] = 160.69, ["Neon"] = 85.32, ["Neon|Ride"] = 157.5, ["Mega"] = 548.63, ["Mega|Ride"] = 313.07, ["Mega|Fly|Ride"] = 767.89}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.19, ["Fly"] = 57.54, ["Ride"] = 19.23, ["Fly|Ride"] = 61.58, ["Neon"] = 12.74, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 71.28, ["Mega"] = 170.2, ["Mega|Ride"] = 131.18, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 17.1, ["Fly|Ride"] = 39.38, ["Neon"] = 12.73, ["Neon|Fly"] = 53.01, ["Neon|Ride"] = 31.11, ["Neon|Fly|Ride"] = 142.54, ["Mega"] = 318.04, ["Mega|Ride"] = 211.32, ["Mega|Fly|Ride"] = 186.38}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 156.19, ["Fly"] = 223.13, ["Ride"] = 190.76, ["Fly|Ride"] = 296.8, ["Neon"] = 721.88, ["Neon|Ride"] = 877.51, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 3149.99}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 4.88, ["Neon"] = 16.01, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 91.88, ["Mega|Ride"] = 307.4}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 23.15, ["Fly|Ride"] = 68.52, ["Neon"] = 16.06, ["Neon|Ride"] = 55.23, ["Neon|Fly|Ride"] = 127.65, ["Mega"] = 142.54, ["Mega|Fly"] = 370.16, ["Mega|Ride"] = 141.31, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 6.57, ["Fly|Ride"] = 154.31, ["Neon"] = 13.89, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 636.07, ["Mega"] = 190.41, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 944.35}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 12.75, ["Ride"] = 15.72, ["Fly|Ride"] = 34.47, ["Neon"] = 2.1, ["Neon|Fly"] = 21.29, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 42, ["Mega"] = 14.44, ["Mega|Fly"] = 85.11, ["Mega|Ride"] = 36.18, ["Mega|Fly|Ride"] = 69.09}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 44.86, ["Ride"] = 27.57, ["Fly|Ride"] = 92.56, ["Neon"] = 36.75, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 99.08, ["Mega"] = 72.19, ["Mega|Ride"] = 113.82, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 2.1, ["Ride"] = 22.32, ["Neon"] = 7.76, ["Neon|Ride"] = 85.11, ["Neon|Fly|Ride"] = 184.22, ["Mega"] = 42, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 57.67, ["Fly"] = 81.38, ["Ride"] = 89.01, ["Fly|Ride"] = 161.99, ["Neon|Ride"] = 404.19, ["Neon|Fly|Ride"] = 377.66, ["Mega|Ride"] = 3547.25, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 19.69, ["Fly|Ride"] = 142.55, ["Neon"] = 13.79, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 95.74, ["Mega"] = 126.24, ["Mega|Ride"] = 165.95, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Fly|Ride"] = 142.55, ["Neon"] = 9.13, ["Neon|Fly|Ride"] = 516.93, ["Mega"] = 81.38, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 369.09}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 60.25, ["Fly"] = 179.82, ["Ride"] = 86.56, ["Fly|Ride"] = 282.98, ["Neon"] = 80.07, ["Neon|Ride"] = 158, ["Neon|Fly|Ride"] = 287.2, ["Mega"] = 535.99, ["Mega|Ride"] = 458.06, ["Mega|Fly|Ride"] = 634.48}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 15.53, ["Ride"] = 15.73, ["Fly|Ride"] = 319.14, ["Neon"] = 2.1, ["Neon|Fly"] = 16.01, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 14.85, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 51.08}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 3.82, ["Neon|Ride"] = 39.18, ["Mega"] = 15.98, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 100.01}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 54.26, ["Neon"] = 7.86, ["Neon|Ride"] = 54.15, ["Mega"] = 45.94, ["Mega|Ride"] = 129.57, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 2.1, ["Fly"] = 56.47, ["Ride"] = 33.43, ["Fly|Ride"] = 101.34, ["Neon"] = 11.69, ["Neon|Fly"] = 35.73, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 157.7, ["Mega"] = 81.31, ["Mega|Fly"] = 173.25, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 12.8, ["Fly|Ride"] = 42.56, ["Neon"] = 2.1, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 13.11, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 32.99, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 8.39, ["Ride"] = 42, ["Fly|Ride"] = 328.13, ["Neon"] = 33.03, ["Neon|Fly"] = 184.33, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 270.18, ["Mega|Ride"] = 460.51, ["Mega|Fly|Ride"] = 407.4}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2231.25, ["Ride"] = 2231.25, ["Fly|Ride"] = 2073.75, ["Neon|Ride"] = 9572.76, ["Neon|Fly|Ride"] = 8789.92, ["Mega|Fly|Ride"] = 29781.89}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.74, ["Fly|Ride"] = 45.83, ["Neon"] = 6.57, ["Neon|Fly"] = 61.71, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 48.51, ["Mega"] = 62.48, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 126.82}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 3.14, ["Ride"] = 36.19, ["Neon"] = 11.58, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 246.39, ["Mega"] = 46.07, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 638.19}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 17.07, ["Ride"] = 20.74, ["Fly|Ride"] = 95.86, ["Neon"] = 108.41, ["Neon|Ride"] = 89.25, ["Mega"] = 1034.04, ["Mega|Ride"] = 382.13, ["Mega|Fly|Ride"] = 503.99}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 36.74, ["Ride"] = 63, ["Neon"] = 172.34, ["Neon|Fly|Ride"] = 424.41, ["Mega"] = 767.89, ["Mega|Ride"] = 543.38, ["Mega|Fly|Ride"] = 771.1}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 143.08, ["Fly"] = 284.41, ["Ride"] = 191.63, ["Fly|Ride"] = 255.32, ["Neon"] = 898.17, ["Neon|Fly"] = 952.09, ["Neon|Ride"] = 614.78, ["Neon|Fly|Ride"] = 742.88, ["Mega"] = 6381.84, ["Mega|Fly|Ride"] = 3844}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 4.29, ["Ride"] = 31.22, ["Fly|Ride"] = 95.75, ["Neon"] = 20.84, ["Neon|Ride"] = 451.5, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 212.75, ["Mega|Fly"] = 148.93, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 64.07, ["Neon"] = 12.68, ["Mega"] = 78.75, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 92.46, ["Ride"] = 30.84, ["Fly|Ride"] = 96.74, ["Neon"] = 6.4, ["Neon|Ride"] = 37.25, ["Mega"] = 61.88, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 16.04, ["Neon"] = 284.04, ["Neon|Ride"] = 248.94, ["Mega"] = 221.82, ["Mega|Ride"] = 523.32, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 71.54, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 13.13, ["Mega|Ride"] = 113.82, ["Mega|Fly|Ride"] = 255.29}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 72.19, ["Fly"] = 138.68, ["Ride"] = 142.94, ["Fly|Ride"] = 131.14, ["Neon"] = 455.31, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1418.91, ["Mega|Fly|Ride"] = 1331.69}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 11.64, ["Neon|Ride"] = 151.56, ["Mega"] = 77.15, ["Mega|Ride"] = 123.2, ["Mega|Fly|Ride"] = 284}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 37.99, ["Fly"] = 154.86, ["Ride"] = 62.34, ["Fly|Ride"] = 154.31, ["Neon"] = 257.25, ["Neon|Ride"] = 557.52, ["Mega"] = 2127.28, ["Mega|Ride"] = 2836.74, ["Mega|Fly|Ride"] = 2269.82}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 17.28, ["Fly|Ride"] = 71.4, ["Neon"] = 3.63, ["Neon|Fly"] = 80.66, ["Neon|Ride"] = 38.06, ["Mega"] = 26.25, ["Mega|Ride"] = 135.86, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.18, ["Ride"] = 2837.08, ["Neon"] = 11.82, ["Mega"] = 99.08, ["Mega|Ride"] = 184.59, ["Mega|Fly|Ride"] = 307.4}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.36, ["Fly"] = 26.25, ["Ride"] = 32.03, ["Fly|Ride"] = 143.07, ["Neon"] = 28.73, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 106.38, ["Neon|Fly|Ride"] = 284, ["Mega"] = 118.13, ["Mega|Ride"] = 123.2, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 358.58, ["Ride"] = 393.75, ["Fly|Ride"] = 468.78, ["Neon"] = 895.13, ["Neon|Ride"] = 1182.57, ["Neon|Fly|Ride"] = 1273.13, ["Mega"] = 3972.71, ["Mega|Ride"] = 3215.63, ["Mega|Fly|Ride"] = 3577.75}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 31.82, ["Fly"] = 71.54, ["Ride"] = 40.68, ["Fly|Ride"] = 118.15, ["Neon"] = 262.5, ["Neon|Ride"] = 144.37, ["Neon|Fly|Ride"] = 155.65, ["Mega"] = 1078.54, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 733.69}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 32.96, ["Ride"] = 14.43, ["Fly|Ride"] = 39.38, ["Neon"] = 5.72, ["Neon|Ride"] = 37.25, ["Neon|Fly|Ride"] = 118.08, ["Mega"] = 42, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 5.25, ["Fly"] = 45.91, ["Ride"] = 28.88, ["Fly|Ride"] = 152.94, ["Neon"] = 27.57, ["Neon|Ride"] = 48.86, ["Neon|Fly|Ride"] = 148.93, ["Mega"] = 232, ["Mega|Fly"] = 855.74, ["Mega|Ride"] = 253.32, ["Mega|Fly|Ride"] = 324.82}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 7.86, ["Ride"] = 19.69, ["Fly|Ride"] = 106.39, ["Neon"] = 57.58, ["Neon|Ride"] = 77.15, ["Neon|Fly|Ride"] = 156.19, ["Mega|Ride"] = 270.18, ["Mega|Fly|Ride"] = 330.75}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.92, ["Fly|Ride"] = 284.04, ["Neon"] = 15.98, ["Mega"] = 55.13, ["Mega|Ride"] = 92.12, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.62, ["Ride"] = 16.72, ["Fly|Ride"] = 105000, ["Neon"] = 11.37, ["Neon|Ride"] = 92.29, ["Mega"] = 143.42, ["Mega|Ride"] = 344.25}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 85.24, ["Ride"] = 101.07, ["Fly|Ride"] = 142.55, ["Neon"] = 469.13, ["Neon|Fly"] = 709.55, ["Neon|Ride"] = 496.52, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3262.19}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 35.55, ["Ride"] = 62.77, ["Neon"] = 152.4, ["Neon|Ride"] = 203.44, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 567.99, ["Mega|Fly|Ride"] = 664.97}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1837.5, ["Fly"] = 2278.28, ["Ride"] = 1822.56, ["Fly|Ride"] = 1822.56, ["Neon"] = 6382.61, ["Neon|Fly|Ride"] = 5375.88, ["Mega|Fly|Ride"] = 19710.3}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.63, ["Fly"] = 65493.84, ["Ride"] = 22.31, ["Fly|Ride"] = 155.93, ["Neon"] = 13.13, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 186.16, ["Mega"] = 54.85, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 3.93, ["Ride"] = 42.56, ["Fly|Ride"] = 82.69, ["Neon"] = 24.94, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 284, ["Mega"] = 98.44, ["Mega|Ride"] = 142.54, ["Mega|Fly|Ride"] = 391.79}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1273.13, ["Fly"] = 1472.63, ["Ride"] = 1408.32, ["Fly|Ride"] = 1260, ["Neon"] = 5674.15, ["Neon|Ride"] = 5390.12, ["Neon|Fly|Ride"] = 4068.75, ["Mega"] = 15350.81, ["Mega|Ride"] = 14582.92, ["Mega|Fly|Ride"] = 12689.32}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 38.17, ["Neon"] = 228.69, ["Neon|Ride"] = 767.89, ["Neon|Fly|Ride"] = 531.19, ["Mega"] = 763.88, ["Mega|Ride"] = 654.94, ["Mega|Fly|Ride"] = 733.56}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Neon"] = 15.68, ["Mega"] = 127.76, ["Mega|Ride"] = 271.71, ["Mega|Fly|Ride"] = 273.67}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 3.93, ["Neon|Fly"] = 59.93, ["Neon|Ride"] = 36.18, ["Mega"] = 18.38, ["Mega|Ride"] = 68.25}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 107.63, ["Ride"] = 145.21, ["Neon"] = 611.45, ["Neon|Fly|Ride"] = 1076.42, ["Mega"] = 8509.12, ["Mega|Fly|Ride"] = 2302.52}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Ride"] = 142.55, ["Neon"] = 11.82, ["Neon|Ride"] = 46.1, ["Neon|Fly|Ride"] = 319.1, ["Mega"] = 125.53, ["Mega|Ride"] = 166.95, ["Mega|Fly|Ride"] = 404.19}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 85.74, ["Neon"] = 531.9, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 659.48, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 1688.91}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 5.34, ["Fly"] = 105, ["Ride"] = 26.25, ["Fly|Ride"] = 113.85, ["Neon"] = 62.2, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 223.36, ["Mega"] = 111.57, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 232.32, ["Ride"] = 236.25, ["Fly|Ride"] = 305.23, ["Neon|Ride"] = 767.82, ["Neon|Fly|Ride"] = 905.63, ["Mega|Fly|Ride"] = 3397.52}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 4.73, ["Fly"] = 57.67, ["Ride"] = 17.05, ["Fly|Ride"] = 45.94, ["Neon"] = 32.82, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 185.06, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 333.3}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 16.57, ["Ride"] = 13.11, ["Fly|Ride"] = 34.13, ["Neon"] = 3.89, ["Neon|Fly"] = 28.88, ["Neon|Ride"] = 15.98, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 31.49, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 101.8}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 968.34, ["Ride"] = 937.2, ["Fly|Ride"] = 1050, ["Neon|Fly|Ride"] = 4254.56, ["Mega|Fly|Ride"] = 17443.69}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.94, ["Fly"] = 980.19, ["Ride"] = 53.06, ["Neon"] = 17.07, ["Neon|Ride"] = 92.12, ["Mega"] = 72.19, ["Mega|Ride"] = 196.26, ["Mega|Fly|Ride"] = 313.79}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.64, ["Fly"] = 19.69, ["Ride"] = 41.66, ["Fly|Ride"] = 91.8, ["Neon"] = 16.05, ["Neon|Fly"] = 50.02, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 71.28, ["Mega"] = 142.77, ["Mega|Ride"] = 154.28, ["Mega|Fly|Ride"] = 242.31}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 31.14, ["Fly"] = 31.49, ["Ride"] = 35.43, ["Fly|Ride"] = 63.61, ["Neon|Ride"] = 118.01, ["Neon|Fly|Ride"] = 163.9, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 14.43, ["Fly"] = 65.63, ["Ride"] = 24.78, ["Fly|Ride"] = 140.44, ["Neon"] = 54.48, ["Neon|Ride"] = 78.72, ["Neon|Fly|Ride"] = 206.36, ["Mega"] = 805.88, ["Mega|Ride"] = 425.48, ["Mega|Fly|Ride"] = 325.5}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 29.58, ["Ride"] = 69.57, ["Fly|Ride"] = 509.22, ["Neon"] = 85.12, ["Neon|Ride"] = 142.54, ["Neon|Fly|Ride"] = 656.25, ["Mega|Ride"] = 359.17, ["Mega|Fly|Ride"] = 413.44}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.44, ["Fly|Ride"] = 154.31, ["Neon"] = 2.63, ["Neon|Ride"] = 90.96, ["Mega"] = 15.74, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 38.03, ["Fly"] = 46.04, ["Ride"] = 44.05, ["Fly|Ride"] = 90.01, ["Neon"] = 276.49, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 236.15, ["Neon|Fly|Ride"] = 224.44, ["Mega"] = 3403.66, ["Mega|Fly|Ride"] = 1793.3}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 749.96, ["Ride"] = 18.52, ["Fly|Ride"] = 105, ["Neon"] = 15.65, ["Neon|Ride"] = 41.5, ["Mega"] = 460.51, ["Mega|Ride"] = 1701.83}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 36.32, ["Ride"] = 18.38, ["Fly|Ride"] = 44.7, ["Neon"] = 50.02, ["Mega"] = 708.4, ["Mega|Ride"] = 185.09, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 3.94, ["Ride"] = 126, ["Neon"] = 44.58, ["Neon|Fly|Ride"] = 529.59, ["Mega"] = 210, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 16.72, ["Fly"] = 262.49, ["Ride"] = 44.58, ["Fly|Ride"] = 531.9, ["Neon"] = 106.39, ["Neon|Ride"] = 106.38, ["Neon|Fly|Ride"] = 326.55, ["Mega"] = 680.75, ["Mega|Ride"] = 638.19, ["Mega|Fly|Ride"] = 523.95}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 4.29, ["Neon"] = 21.27, ["Neon|Ride"] = 65.63, ["Mega"] = 78.84}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.67, ["Neon"] = 2.1, ["Neon|Fly"] = 42.56, ["Neon|Ride"] = 65.63, ["Mega"] = 11.58, ["Mega|Ride"] = 22.32, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 39.37, ["Fly|Ride"] = 89.83, ["Neon"] = 2.1, ["Neon|Ride"] = 17.29, ["Neon|Fly|Ride"] = 100.01, ["Mega"] = 18.38, ["Mega|Ride"] = 34.13, ["Mega|Fly|Ride"] = 106.32}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.17, ["Ride"] = 18.36, ["Fly|Ride"] = 59.04, ["Neon"] = 3.91, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 25.49, ["Neon|Fly|Ride"] = 61.7, ["Mega"] = 59.07, ["Mega|Ride"] = 160.13, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 16.93, ["Fly|Ride"] = 5181.7, ["Neon"] = 19.29, ["Mega"] = 138.65}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 19.66, ["Ride"] = 16.72, ["Fly|Ride"] = 38.06, ["Neon"] = 15.43, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 142.54, ["Mega"] = 157.5, ["Mega|Ride"] = 142.54, ["Mega|Fly|Ride"] = 363.57}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 60.38, ["Ride"] = 118.01, ["Fly|Ride"] = 398.77, ["Neon"] = 157.45, ["Neon|Ride"] = 307.59, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 643.13, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 708.4}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 19.48, ["Ride"] = 14.44, ["Fly|Ride"] = 32.82, ["Neon"] = 2.63, ["Neon|Fly"] = 33.07, ["Neon|Ride"] = 20.71, ["Neon|Fly|Ride"] = 42, ["Mega"] = 22.01, ["Mega|Ride"] = 51.08, ["Mega|Fly|Ride"] = 74.82}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 7.87, ["Fly"] = 31.49, ["Ride"] = 27.75, ["Fly|Ride"] = 61.69, ["Neon"] = 27.57, ["Neon|Fly"] = 49.88, ["Neon|Ride"] = 51.08, ["Neon|Fly|Ride"] = 96.85, ["Mega"] = 262.5, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 10.48, ["Fly"] = 42.68, ["Ride"] = 23.5, ["Fly|Ride"] = 64.32, ["Neon"] = 36.19, ["Neon|Ride"] = 48.49, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 460.51, ["Mega|Ride"] = 342.57, ["Mega|Fly|Ride"] = 353.06}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.1, ["Fly"] = 140.38, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 7.86, ["Neon|Ride"] = 61.71, ["Mega"] = 177.19, ["Mega|Ride"] = 183.75}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 23.13, ["Ride"] = 15.72, ["Fly|Ride"] = 36.19, ["Neon"] = 3.13, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 17.04, ["Neon|Fly|Ride"] = 61.7, ["Mega"] = 24.92, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 34.05, ["Mega|Fly|Ride"] = 113.82}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 38.07, ["Neon"] = 11.63, ["Neon|Ride"] = 62.25, ["Neon|Fly|Ride"] = 212.75, ["Mega"] = 94.5, ["Mega|Fly"] = 735, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1023.75, ["Fly"] = 1708.19, ["Ride"] = 1013.25, ["Fly|Ride"] = 1050, ["Neon|Ride"] = 2842.5, ["Neon|Fly|Ride"] = 2513.44, ["Mega|Fly|Ride"] = 7086.19}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 52.33, ["Ride"] = 84, ["Fly|Ride"] = 177.66, ["Neon"] = 194.25, ["Neon|Ride"] = 215.62, ["Neon|Fly|Ride"] = 354.38, ["Mega"] = 1378.13, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.98, ["Ride"] = 131.25, ["Neon"] = 6.57, ["Neon|Ride"] = 75.66, ["Neon|Fly|Ride"] = 315, ["Mega"] = 34.13, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 28.85, ["Ride"] = 48.44, ["Fly|Ride"] = 113.85, ["Neon"] = 164.07, ["Neon|Ride"] = 183.57, ["Neon|Fly|Ride"] = 261.19, ["Mega"] = 1259.48, ["Mega|Ride"] = 779.28, ["Mega|Fly|Ride"] = 796.45}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 27.57, ["Neon|Ride"] = 69.09, ["Neon|Fly|Ride"] = 230.27, ["Mega"] = 147.86, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 934.96}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 216.57, ["Fly"] = 924.44, ["Ride"] = 225.75, ["Fly|Ride"] = 348.93, ["Neon|Ride"] = 1222.73, ["Neon|Fly|Ride"] = 1418.91, ["Mega|Fly|Ride"] = 3936.19}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 202.64, ["Neon"] = 8.52, ["Neon|Ride"] = 57.45, ["Neon|Fly|Ride"] = 142.54, ["Mega"] = 85.11, ["Mega|Fly"] = 284, ["Mega|Fly|Ride"] = 1311.19}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 105, ["Mega"] = 424.41, ["Mega|Ride"] = 72.19}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 15.73, ["Fly"] = 39.38, ["Ride"] = 69.57, ["Neon"] = 106.39, ["Neon|Ride"] = 212.75, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 674.37, ["Mega|Ride"] = 361.66, ["Mega|Fly|Ride"] = 411.64}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 15.75, ["Neon|Ride"] = 131.25, ["Mega"] = 244.63, ["Mega|Ride"] = 460.51, ["Mega|Fly|Ride"] = 419.07}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.81, ["Ride"] = 13.13, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 20.23, ["Neon|Fly|Ride"] = 48.93, ["Mega"] = 27.71, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 142.54}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5267.58, ["Ride"] = 4068.75, ["Fly|Ride"] = 4134.38, ["Neon"] = 31913, ["Neon|Fly|Ride"] = 15750, ["Mega|Fly|Ride"] = 56727.04}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 14.37, ["Ride"] = 56.44, ["Neon"] = 126, ["Mega"] = 277.6, ["Mega|Ride"] = 404.19, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 33.11, ["Ride"] = 20.52, ["Fly|Ride"] = 42.56, ["Neon"] = 12.86, ["Neon|Fly"] = 23.06, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 72.16, ["Mega"] = 92.55, ["Mega|Ride"] = 123.2, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 393.75, ["Fly"] = 840, ["Ride"] = 420, ["Fly|Ride"] = 459.38, ["Neon"] = 3281.25, ["Neon|Ride"] = 1214.07, ["Neon|Fly|Ride"] = 1148.44, ["Mega|Fly|Ride"] = 5248.01}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 3.93, ["Ride"] = 52.5, ["Neon"] = 26.25, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 100.01, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 13.12, ["Ride"] = 31.5, ["Neon"] = 49.88, ["Neon|Fly"] = 177.66, ["Neon|Ride"] = 142.54, ["Neon|Fly|Ride"] = 276.32, ["Mega"] = 278.25, ["Mega|Ride"] = 360.94}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 17.33, ["Neon"] = 6.13, ["Neon|Ride"] = 25.47, ["Neon|Fly|Ride"] = 85.11, ["Mega"] = 47.25, ["Mega|Ride"] = 55.94, ["Mega|Fly|Ride"] = 104.99}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 630, ["Fly"] = 770.76, ["Ride"] = 653.57, ["Fly|Ride"] = 645.75, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 7800.74}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.93, ["Ride"] = 68.13, ["Neon"] = 17.36, ["Neon|Ride"] = 82.43, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 103.95, ["Mega|Ride"] = 140.46, ["Mega|Fly|Ride"] = 257.23}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 6.57, ["Fly"] = 236.25, ["Ride"] = 59.07, ["Neon"] = 19.67, ["Neon|Ride"] = 68.1, ["Neon|Fly|Ride"] = 137.82, ["Mega"] = 210.62, ["Mega|Ride"] = 157.35, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 15.73, ["Fly|Ride"] = 42.56, ["Neon"] = 10.28, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 138.17, ["Mega|Ride"] = 92.55, ["Mega|Fly|Ride"] = 200.82}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 16, ["Ride"] = 31.21, ["Fly|Ride"] = 122.35, ["Neon"] = 170.44, ["Neon|Fly"] = 355.31, ["Neon|Ride"] = 157.45, ["Mega"] = 709.47, ["Mega|Fly|Ride"] = 706.28}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 262.5, ["Neon"] = 3.82, ["Neon|Fly|Ride"] = 318.04, ["Mega"] = 23.81, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 334.69, ["Ride"] = 421.72, ["Fly|Ride"] = 485.63, ["Neon"] = 1696.73, ["Neon|Fly|Ride"] = 1714.6, ["Mega|Ride"] = 8979.77, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 57.32, ["Neon"] = 5.25, ["Neon|Ride"] = 42.56, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 55.39, ["Mega|Ride"] = 157.43, ["Mega|Fly|Ride"] = 282.89}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.41, ["Neon"] = 3.93, ["Neon|Ride"] = 142.55, ["Mega"] = 28.01, ["Mega|Ride"] = 118.12, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 29.96, ["Neon"] = 3.92, ["Neon|Ride"] = 57.46, ["Mega"] = 27.57, ["Mega|Fly"] = 48.93, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 106.39, ["Neon"] = 14.16, ["Mega|Ride"] = 113.82}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 34.13, ["Ride"] = 47.25, ["Neon"] = 85.24, ["Neon|Ride"] = 119.83, ["Neon|Fly|Ride"] = 336.67, ["Mega"] = 393.75, ["Mega|Ride"] = 355.27, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 14.43, ["Ride"] = 83.01, ["Fly|Ride"] = 276.94, ["Neon"] = 93.51, ["Neon|Ride"] = 129.6, ["Neon|Fly|Ride"] = 186.38, ["Mega"] = 370.62, ["Mega|Ride"] = 449.58, ["Mega|Fly|Ride"] = 488.24}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 14.44, ["Fly|Ride"] = 44.63, ["Neon"] = 18.38, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 77.15, ["Mega"] = 265.79, ["Mega|Ride"] = 148.93, ["Mega|Fly|Ride"] = 232.95}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 13.89, ["Ride"] = 45.2, ["Neon"] = 28.84, ["Neon|Fly|Ride"] = 392.44, ["Mega"] = 445.55, ["Mega|Ride"] = 824.34}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 19.69, ["Fly|Ride"] = 362.25, ["Neon"] = 7.82, ["Neon|Ride"] = 65.63, ["Mega"] = 71.08, ["Mega|Ride"] = 124.29, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 11.81, ["Fly"] = 85.53, ["Ride"] = 27.71, ["Fly|Ride"] = 51.08, ["Neon|Ride"] = 377.61, ["Neon|Fly|Ride"] = 193.59, ["Mega"] = 1050, ["Mega|Ride"] = 567.99, ["Mega|Fly|Ride"] = 693}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 38.07, ["Neon"] = 142.63, ["Mega"] = 531.83, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 49.87, ["Fly"] = 118.13, ["Ride"] = 75.25, ["Fly|Ride"] = 126, ["Neon"] = 262.5, ["Neon|Fly"] = 371.1, ["Neon|Ride"] = 279.72, ["Neon|Fly|Ride"] = 369.09, ["Mega|Ride"] = 1134.92, ["Mega|Fly|Ride"] = 1266.75}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 52.45, ["Fly"] = 143.08, ["Ride"] = 78.75, ["Fly|Ride"] = 210, ["Neon"] = 158.74, ["Neon|Ride"] = 212.77, ["Neon|Fly|Ride"] = 227.63, ["Mega"] = 578.82, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 25.64, ["Ride"] = 72.19, ["Neon"] = 135.12, ["Neon|Ride"] = 251.99, ["Mega"] = 564.81, ["Mega|Ride"] = 624.38, ["Mega|Fly|Ride"] = 614.78}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 3.94, ["Fly"] = 55.06, ["Ride"] = 28.88, ["Fly|Ride"] = 284.04, ["Neon"] = 31.5, ["Neon|Fly"] = 420, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 195.74, ["Mega"] = 397.69, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.74, ["Fly|Ride"] = 36.86, ["Neon"] = 3.92, ["Neon|Ride"] = 28.73, ["Neon|Fly|Ride"] = 91.86, ["Mega"] = 24.49, ["Mega|Fly"] = 142.54, ["Mega|Ride"] = 50.02, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1048.95}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 24.94, ["Ride"] = 45.94, ["Fly|Ride"] = 91.4, ["Neon"] = 85.31, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 230.27, ["Mega"] = 498.75, ["Mega|Ride"] = 508.44, ["Mega|Fly|Ride"] = 601.14}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 2.1, ["Neon|Ride"] = 113.82, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 26.49, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 142.94}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 21.37, ["Ride"] = 70.23, ["Fly|Ride"] = 163.53, ["Neon"] = 175.04, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 711.38, ["Mega|Ride"] = 717.97, ["Mega|Fly|Ride"] = 668.52}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 15.23, ["Mega|Ride"] = 138.17}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 3.29, ["Mega"] = 19.69, ["Mega|Ride"] = 102.92, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 116.82, ["Ride"] = 141.75, ["Neon"] = 472.5, ["Neon|Ride"] = 520.23, ["Neon|Fly|Ride"] = 567.99, ["Mega|Ride"] = 6331.89, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 14.44, ["Fly|Ride"] = 154.31, ["Neon"] = 7.71, ["Neon|Ride"] = 23.63, ["Mega"] = 142.54, ["Mega|Ride"] = 276.32, ["Mega|Fly|Ride"] = 241.46}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 39.22, ["Fly|Ride"] = 86.63, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 106.38, ["Mega"] = 32.82, ["Mega|Fly"] = 127.65, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 166.69}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 23.63, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 22.31, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 3.86, ["Neon|Ride"] = 65.63, ["Mega"] = 28.73, ["Mega|Ride"] = 65.97, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 31.16, ["Ride"] = 48.14, ["Fly|Ride"] = 614.91, ["Neon"] = 278.24, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1418.91, ["Mega|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 1381.52}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.1, ["Ride"] = 27.77, ["Neon"] = 13.12, ["Neon|Ride"] = 110.44, ["Mega"] = 159.94, ["Mega|Ride"] = 261.85}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 343.74, ["Ride"] = 341.25, ["Fly|Ride"] = 530.84, ["Neon"] = 1840.1, ["Neon|Ride"] = 1316.8, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 63}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 38.07}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 20.97}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 19.69}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 52.5}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 68.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 9.27}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 6.56}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 218.96}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 16.53}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 41.85}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.92}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 6.57}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 918.75}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 3.29}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 6.57}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 10.5}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 3.7}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 6.27}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 778.37}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 685.86}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 6.34}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1370.25}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 86.6}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 5.54}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 18.38}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 23.5}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 46.8}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 68.25}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 27.77}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 68.25}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 59.07}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.93}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 199.11}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.63}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 21.08}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 22.3}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 2.63}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 5.25}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1473.28}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 93.19}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 265.92}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 2.63}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 8.38}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 15.54}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 43.32}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 177.19}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 8.08}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 12.9}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11554.15}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 13.12}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.94}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 17.05}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 12.79}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 97.13}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 20.98}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 15.74}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 13.11}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.81}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.63}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 14.44}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 112.76}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 254.37}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.63}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 6.55}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 65.19}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 26.22}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 102.37}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 19.82}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 18488.48}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 70.03}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 39.38}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 39.38}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 26.25}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 36.16}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 22.32}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 60.31}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 78.72}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 52.45}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 59.8}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 43.32}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 54.81}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 55.68}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 105}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.29}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 3.94}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 5.25}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 23.3}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 36.11}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.49}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 5.25}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.62}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 801.94}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 13.13}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 683.28}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 11.8}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 384.36}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 41.93}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 27.57}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 28.85}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 162.29}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 14.97}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 6.41}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.93}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 4.86}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 528.48}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.63}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.1}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 2.63}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 9.18}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 192.73}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 324.19}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 11.75}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 8.7}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 10.19}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 19.69}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 17.05}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 9.14}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 13.13}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 23.56}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 14.39}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 41.93}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 25.24}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 9.18}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.1}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 4.87}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 27.57}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 7.64}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 6.04}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 14.44}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6851.25}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 26.23}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 3.36}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 5.25}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 22.3}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 6.57}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 5.08}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 4.66}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.24}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 39.2}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.5}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 6.56}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4128.45}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 91.76}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.55}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 39.35}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 3.04}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.63}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.94}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 1050}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.5}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.56}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 3.92}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 20.37}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.51}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 5.25}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 20.96}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.61}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 3.42}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 9.19}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 4.93}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 3.54}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.68}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.63}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 11.82}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 3.92}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 19.66}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 5.25}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 6.76}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 239.07}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.47}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 5330.36}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 4.28}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 13.12}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1203.92}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 10.49}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 7.86}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 13.13}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.63}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 19.05}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 6.55}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 9.18}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 3.94}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 15.75}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 17.1}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 6.51}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3.66}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 13.07}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 3.63}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 25.41}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 4.96}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.82}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 5.7}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 71.45}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 6.39}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 6.46}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 27.71}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 32.82}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.63}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 3.84}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 42.98}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 11.68}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.62}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 6.39}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 314.99}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 91.7}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 11.75}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1312.5}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.6}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 181.13}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 5.97}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 57.33}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.49}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 3.66}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.94}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 27.56}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 9.09}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 6.41}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 6.96}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.59}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 12.66}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 48.39}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.24}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 62.69}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.63}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 3.87}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 3.92}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 29.56}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 113.02}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 44.56}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 39.35}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 26.22}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 93.97}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 167.85}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 39.35}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 116.67}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.41}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 4.6}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 15.72}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 94.33}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 5.23}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 17.07}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 3.13}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 7.7}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 4.92}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 9.08}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 4.6}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 6.57}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 6.5}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 27.07}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 39.35}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.82}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 8.55}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 36.75}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 196.88}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 49.49}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 45.94}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2090.39}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 30.3}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 142.87}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 568.6}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 17.07}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 12.69}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 6.56}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.76}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 309.75}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 72.19}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 58.93}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 83.83}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 101.75}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 51.08}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1002.49}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 158.82}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 6.55}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 2200.14}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 511.88}},
    ["rbxassetid://8604215904"] = {name = "RGB Reward Box", prices = {["default"] = 2.63}},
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