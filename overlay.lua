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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 422.48, ["Fly"] = 632.12, ["Ride"] = 315, ["Fly|Ride"] = 536.92, ["Neon"] = 9187.5, ["Neon|Fly|Ride"] = 2267.44, ["Mega|Fly|Ride"] = 8909.25}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 389.43, ["Fly"] = 751.9, ["Ride"] = 427.83, ["Fly|Ride"] = 394.64, ["Neon|Ride"] = 2047.5, ["Neon|Fly|Ride"] = 2085.62, ["Mega|Fly|Ride"] = 7129.77}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 5847.19, ["Ride"] = 5906.25, ["Fly|Ride"] = 6282.92, ["Neon|Fly|Ride"] = 21350.15, ["Mega|Fly|Ride"] = 64164.56}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 131.19, ["Ride"] = 182.44, ["Fly|Ride"] = 262.5, ["Neon"] = 787.5, ["Neon|Ride"] = 802.16, ["Neon|Fly|Ride"] = 855.64, ["Mega|Ride"] = 4524.69, ["Mega|Fly|Ride"] = 3422.12}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 670.53, ["Ride"] = 568.32, ["Fly|Ride"] = 577.49, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 6490.32}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 6.57, ["Ride"] = 28.88, ["Fly|Ride"] = 143.33, ["Neon"] = 37.46, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 158.31, ["Mega"] = 170.63, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 3.42, ["Fly"] = 25.86, ["Ride"] = 18.38, ["Fly|Ride"] = 65.77, ["Neon"] = 18.2, ["Neon|Ride"] = 45.82, ["Neon|Fly|Ride"] = 91.87, ["Mega"] = 288.75, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 261.18}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 110.17, ["Ride"] = 143.32, ["Neon"] = 427.83, ["Neon|Fly"] = 855.64, ["Neon|Ride"] = 363.48, ["Neon|Fly|Ride"] = 320.87, ["Mega|Fly|Ride"] = 1603.06}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 31.15, ["Fly"] = 50.29, ["Ride"] = 28.71, ["Fly|Ride"] = 91.64, ["Neon"] = 256.7, ["Neon|Ride"] = 174.02, ["Neon|Fly|Ride"] = 230.27, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 23.66, ["Fly"] = 55.13, ["Ride"] = 25.68, ["Fly|Ride"] = 72.69, ["Neon"] = 285.58, ["Neon|Ride"] = 169.31, ["Neon|Fly|Ride"] = 166.86, ["Mega|Ride"] = 713.31, ["Mega|Fly|Ride"] = 482.32}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 28.84, ["Fly"] = 54.56, ["Ride"] = 45.94, ["Fly|Ride"] = 92.19, ["Neon"] = 285.58, ["Neon|Ride"] = 185.07, ["Neon|Fly|Ride"] = 201.09, ["Mega|Ride"] = 829.87, ["Mega|Fly|Ride"] = 795.65}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 70.6}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 354.38, ["Fly"] = 499.49, ["Ride"] = 426.57, ["Fly|Ride"] = 359.62, ["Neon|Ride"] = 1454.59, ["Neon|Fly|Ride"] = 1261.32, ["Mega|Fly|Ride"] = 5504.26}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 91.87, ["Fly"] = 100.56, ["Ride"] = 105.9, ["Fly|Ride"] = 138.43, ["Neon|Ride"] = 457.77, ["Neon|Fly|Ride"] = 556.17, ["Mega|Fly|Ride"] = 1914.93}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Neon"] = 14.42, ["Neon|Ride"] = 74.89, ["Mega"] = 118.13, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 213.89}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 121.67, ["Ride"] = 92.29, ["Fly|Ride"] = 143.33, ["Neon"] = 500.07, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 400.02, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.47, ["Fly"] = 32.1, ["Ride"] = 17.07, ["Fly|Ride"] = 36.75, ["Neon"] = 25.68, ["Neon|Ride"] = 63.11, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 177.19, ["Mega|Ride"] = 285.55, ["Mega|Fly|Ride"] = 413.88}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 23.63, ["Ride"] = 39.37, ["Fly|Ride"] = 97.13, ["Neon"] = 128.63, ["Neon|Ride"] = 128.63, ["Neon|Fly|Ride"] = 192.53, ["Mega"] = 746.15, ["Mega|Ride"] = 705.91, ["Mega|Fly|Ride"] = 588.19}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 44.63}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 64.18, ["Ride"] = 106.97, ["Fly|Ride"] = 393.75, ["Neon"] = 485.58, ["Neon|Fly"] = 427.83, ["Neon|Ride"] = 422.48, ["Mega|Ride"] = 1604.12, ["Mega|Fly|Ride"] = 1837.25}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 9.19, ["Ride"] = 28.88, ["Fly|Ride"] = 108.44, ["Neon"] = 82.69, ["Neon|Ride"] = 97.35, ["Neon|Fly|Ride"] = 337.99, ["Mega"] = 1775.96, ["Mega|Ride"] = 461.3, ["Mega|Fly|Ride"] = 598.88}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 34.13, ["Fly"] = 79.16, ["Ride"] = 39.38, ["Fly|Ride"] = 84.45, ["Neon"] = 209.65, ["Neon|Ride"] = 192.44, ["Neon|Fly|Ride"] = 203.25, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 679.88}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 31.5, ["Ride"] = 89.62, ["Fly|Ride"] = 196.88, ["Neon"] = 71.68, ["Neon|Ride"] = 285.58, ["Neon|Fly|Ride"] = 404.92, ["Mega"] = 1188.13, ["Mega|Ride"] = 1230.49, ["Mega|Fly|Ride"] = 1376.82}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 27.57, ["Ride"] = 34.13, ["Fly|Ride"] = 108.29, ["Neon"] = 283.64, ["Neon|Ride"] = 134.49, ["Neon|Fly|Ride"] = 408.19, ["Mega"] = 713.31, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1077.12}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 39.38, ["Ride"] = 68.25, ["Fly|Ride"] = 132.57, ["Neon"] = 171.91, ["Neon|Fly"] = 1141.22, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 427.83, ["Mega|Ride"] = 1197.06, ["Mega|Fly|Ride"] = 817.04}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.93, ["Fly"] = 21, ["Ride"] = 17.13, ["Fly|Ride"] = 44.6, ["Neon"] = 36.75, ["Neon|Fly"] = 42.79, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 87.25, ["Mega"] = 137.82, ["Mega|Fly"] = 28553.24, ["Mega|Ride"] = 136.5, ["Mega|Fly|Ride"] = 232.3}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 297.61, ["Ride"] = 267.75, ["Fly|Ride"] = 342.26, ["Neon|Ride"] = 2870.66, ["Neon|Fly|Ride"] = 1179.94, ["Mega"] = 10694.1, ["Mega|Fly|Ride"] = 4277.65}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 15.62, ["Ride"] = 31.47, ["Fly|Ride"] = 92, ["Neon"] = 196.81, ["Neon|Ride"] = 171.13, ["Neon|Fly|Ride"] = 265.27}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 5.24, ["Fly"] = 42.24, ["Ride"] = 21, ["Fly|Ride"] = 39.38, ["Neon"] = 59.06, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 114.19, ["Mega"] = 328.13, ["Mega|Ride"] = 922.59, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 65.63, ["Fly"] = 85.32, ["Ride"] = 78.75, ["Fly|Ride"] = 109.22, ["Neon"] = 236.25, ["Neon|Fly"] = 354.15, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1112.21, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 914.37}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 12.7, ["Ride"] = 40.69, ["Fly|Ride"] = 115.5, ["Neon"] = 100.36, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 284.33, ["Mega"] = 485.54, ["Mega|Ride"] = 413.88, ["Mega|Fly|Ride"] = 449.16}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 141.75, ["Fly"] = 290.93, ["Ride"] = 180.52, ["Fly|Ride"] = 196.88, ["Neon"] = 690.38, ["Neon|Ride"] = 584.85, ["Neon|Fly|Ride"] = 590.63, ["Mega"] = 6416.47, ["Mega|Ride"] = 2460.96, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 24.62}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.99, ["Fly"] = 23.08, ["Ride"] = 28.87, ["Fly|Ride"] = 53.82, ["Neon"] = 28.89, ["Neon|Fly"] = 5347.7, ["Neon|Ride"] = 42.79, ["Neon|Fly|Ride"] = 204.29, ["Mega"] = 103.85, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 231.29}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 301.88, ["Fly"] = 383.98, ["Ride"] = 299.25, ["Fly|Ride"] = 354.38, ["Neon"] = 2154.66, ["Neon|Ride"] = 1711.27, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 12405.17, ["Mega|Ride"] = 51894.61, ["Mega|Fly|Ride"] = 6407.91}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.88, ["Fly"] = 57.69, ["Ride"] = 24.62, ["Fly|Ride"] = 95.75, ["Neon"] = 110.18, ["Neon|Fly"] = 143.33, ["Neon|Ride"] = 98.63, ["Neon|Fly|Ride"] = 107.45, ["Mega"] = 656.63, ["Mega|Fly"] = 1077.12, ["Mega|Ride"] = 427.77, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 84, ["Ride"] = 93.17, ["Fly|Ride"] = 127.57, ["Neon"] = 721.95, ["Neon|Ride"] = 423.94, ["Neon|Fly|Ride"] = 551.25, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2220.49}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 28.88}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 19.27, ["Fly"] = 31.16, ["Ride"] = 49.22, ["Fly|Ride"] = 230.7, ["Neon"] = 143.33, ["Neon|Ride"] = 213.92, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 611.63, ["Mega|Ride"] = 723.19, ["Mega|Fly|Ride"] = 568.94}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 128.35, ["Ride"] = 170.07, ["Fly|Ride"] = 213.92, ["Neon"] = 560.44, ["Neon|Ride"] = 503.76, ["Neon|Fly|Ride"] = 950.6, ["Mega|Fly|Ride"] = 2334.29}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 94.5, ["Ride"] = 124.69, ["Fly|Ride"] = 249.14, ["Neon"] = 400.02, ["Neon|Ride"] = 341.25, ["Neon|Fly|Ride"] = 584.07, ["Mega"] = 1527.14, ["Mega|Ride"] = 1402.26, ["Mega|Fly|Ride"] = 1450.32}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 45.41}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 64.32, ["Fly"] = 113.22, ["Ride"] = 45.94, ["Fly|Ride"] = 95.18, ["Neon|Ride"] = 294.14, ["Neon|Fly|Ride"] = 328.12, ["Mega"] = 4277.65, ["Mega|Fly|Ride"] = 1269.4}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 4.87, ["Fly"] = 41.32, ["Ride"] = 28.66, ["Fly|Ride"] = 118.13, ["Neon"] = 31.5, ["Neon|Ride"] = 156.19, ["Neon|Fly|Ride"] = 213.92, ["Mega"] = 158.29, ["Mega|Fly"] = 377.11, ["Mega|Ride"] = 168.99, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 262.5, ["Fly"] = 400.02, ["Ride"] = 301.88, ["Fly|Ride"] = 375.42, ["Neon|Ride"] = 1279.69, ["Neon|Fly|Ride"] = 1155, ["Mega|Fly|Ride"] = 5074.15}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 51.18, ["Fly"] = 83.43, ["Ride"] = 62.99, ["Fly|Ride"] = 124.08, ["Neon"] = 215.71, ["Neon|Fly"] = 427.83, ["Neon|Ride"] = 284.51, ["Neon|Fly|Ride"] = 261.86, ["Mega"] = 2138.83, ["Mega|Fly|Ride"] = 1109.07}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 1968.75, ["Ride"] = 3281.25, ["Fly|Ride"] = 2613.19, ["Neon"] = 15380.13, ["Neon|Fly|Ride"] = 16765.38}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 42, ["Fly"] = 228.89, ["Ride"] = 40.65, ["Fly|Ride"] = 112.88, ["Neon|Ride"] = 260.98, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 1924.96, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 1252.3}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 59.07, ["Ride"] = 78.75, ["Fly|Ride"] = 100.56, ["Neon"] = 315, ["Neon|Ride"] = 461.43, ["Neon|Fly|Ride"] = 588, ["Mega"] = 6416.47, ["Mega|Ride"] = 1845.16, ["Mega|Fly|Ride"] = 2982}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 27.57, ["Fly"] = 61.69, ["Ride"] = 45.94, ["Fly|Ride"] = 91.88, ["Neon"] = 154.03, ["Neon|Fly"] = 184.57, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 171.13, ["Mega"] = 2598.75, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 593.78}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 6.57}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 42.79, ["Ride"] = 78.75, ["Fly|Ride"] = 123.02, ["Neon|Ride"] = 320.87, ["Neon|Fly|Ride"] = 442.32, ["Mega|Fly|Ride"] = 1711.07}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 36.75}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 252.91, ["Ride"] = 261.19, ["Fly|Ride"] = 341.24, ["Neon"] = 1377.58, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 458.07, ["Ride"] = 471.19, ["Fly|Ride"] = 493.5, ["Neon|Ride"] = 2423.59, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 7779.97}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 4.87}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 31.5, ["Fly"] = 57.63, ["Ride"] = 31.14, ["Fly|Ride"] = 59.07, ["Neon"] = 200.02, ["Neon|Fly"] = 308.01, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 131.25, ["Mega|Ride"] = 841.63, ["Mega|Fly|Ride"] = 636.57}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 9.08}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 5248.69, ["Fly"] = 6417.25, ["Ride"] = 6117.78, ["Fly|Ride"] = 5151.57, ["Neon|Fly|Ride"] = 10500, ["Mega|Fly|Ride"] = 40286.36}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.56, ["Fly"] = 57.78, ["Ride"] = 18.47, ["Fly|Ride"] = 57.75, ["Neon"] = 104.84, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 171.13, ["Mega"] = 615.83, ["Mega|Ride"] = 446.25, ["Mega|Fly|Ride"] = 470.56}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 13.13, ["Fly"] = 80.24, ["Ride"] = 27.57, ["Fly|Ride"] = 114.2, ["Neon"] = 114.44, ["Neon|Ride"] = 123.44, ["Neon|Fly|Ride"] = 143.33, ["Mega"] = 713.31, ["Mega|Ride"] = 945, ["Mega|Fly|Ride"] = 556.12}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 110.73, ["Fly"] = 131.25, ["Ride"] = 91.87, ["Fly|Ride"] = 118.13, ["Neon|Ride"] = 1141.22, ["Neon|Fly|Ride"] = 1538.82}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 7.38, ["Ride"] = 24.94, ["Fly|Ride"] = 128.36, ["Neon"] = 57.78, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 143.33, ["Mega"] = 459.38, ["Mega|Fly"] = 598.88, ["Mega|Ride"] = 542.07, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1725.94, ["Fly"] = 2471.44, ["Ride"] = 1640.63, ["Fly|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 3136.88, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 35366.13, ["Ride"] = 24018.75, ["Fly|Ride"] = 24018.75, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 58311.75, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 215266.87}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 19.27, ["Ride"] = 52.5, ["Fly|Ride"] = 262.5, ["Neon"] = 246.86, ["Neon|Ride"] = 213.92, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 461.3, ["Mega|Ride"] = 741.57, ["Mega|Fly|Ride"] = 994.41}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 28.89, ["Ride"] = 30.92, ["Fly|Ride"] = 78.75, ["Neon"] = 13.53, ["Neon|Fly"] = 130.51, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 111.56, ["Mega"] = 105, ["Mega|Ride"] = 143.32, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 15.75}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 8.56, ["Ride"] = 32.1, ["Fly|Ride"] = 105, ["Neon"] = 34.13, ["Neon|Ride"] = 62.3, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 295.17, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 385.88}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 787.5, ["Ride"] = 760.49, ["Fly|Ride"] = 846.57, ["Neon|Ride"] = 3076.47, ["Neon|Fly|Ride"] = 2677.5, ["Mega|Fly|Ride"] = 12609.24}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1050, ["Fly"] = 1484.22, ["Ride"] = 1220.63, ["Fly|Ride"] = 1173.38, ["Neon|Ride"] = 3847.04, ["Neon|Fly|Ride"] = 3879.33, ["Mega|Ride"] = 17683.39, ["Mega|Fly|Ride"] = 15318.19}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 12.7, ["Fly"] = 367.5, ["Ride"] = 32.1, ["Fly|Ride"] = 84, ["Neon"] = 84, ["Neon|Ride"] = 123.02, ["Neon|Fly|Ride"] = 143.32, ["Mega"] = 460.37, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 418.95}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 23.63}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 65.63, ["Fly"] = 79.19, ["Ride"] = 74.59, ["Fly|Ride"] = 131.57, ["Neon"] = 363.66, ["Neon|Ride"] = 271.67, ["Neon|Fly|Ride"] = 413.84, ["Mega"] = 2138.83, ["Mega|Fly|Ride"] = 1462.13}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 89.86, ["Ride"] = 138.43, ["Fly|Ride"] = 195.57, ["Neon"] = 422.47, ["Neon|Ride"] = 616.01, ["Neon|Fly|Ride"] = 538.13, ["Mega"] = 2155.11, ["Mega|Fly|Ride"] = 1949.07}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.56, ["Fly"] = 28.88, ["Ride"] = 18.38, ["Fly|Ride"] = 53.53, ["Neon"] = 31.48, ["Neon|Ride"] = 71.68, ["Neon|Fly|Ride"] = 171.13, ["Mega"] = 328.13, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 449.11}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 60.37, ["Fly"] = 70.09, ["Ride"] = 62.99, ["Fly|Ride"] = 85.57, ["Neon"] = 427.83, ["Neon|Fly"] = 461.43, ["Neon|Ride"] = 362.25, ["Neon|Fly|Ride"] = 322.88, ["Mega|Ride"] = 1141.07, ["Mega|Fly|Ride"] = 1012.25}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 3.68, ["Ride"] = 33.26, ["Neon"] = 26.25, ["Neon|Ride"] = 83.07, ["Neon|Fly|Ride"] = 128.07, ["Mega"] = 207.37, ["Mega|Fly"] = 422.43, ["Mega|Ride"] = 213.94, ["Mega|Fly|Ride"] = 383.25}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 7.88, ["Fly"] = 65.63, ["Ride"] = 28.48, ["Fly|Ride"] = 62.3, ["Neon"] = 157.5, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 151.89, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 495.15}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 15.75, ["Ride"] = 127.32, ["Neon"] = 154.51, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 641.66, ["Mega|Ride"] = 641.66, ["Mega|Fly|Ride"] = 1374.98}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 13.13, ["Fly"] = 28.67, ["Ride"] = 27.57, ["Fly|Ride"] = 74.82, ["Neon"] = 93.06, ["Neon|Ride"] = 123.38, ["Neon|Fly|Ride"] = 183.75, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 6132.75, ["Ride"] = 6805.38, ["Fly|Ride"] = 4593.75, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 24611.16}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 210, ["Fly"] = 196.88, ["Ride"] = 218.21, ["Fly|Ride"] = 249.38, ["Neon"] = 656.25, ["Neon|Fly|Ride"] = 503.99, ["Mega|Fly|Ride"] = 1939.92}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 21, ["Fly"] = 57.75, ["Ride"] = 44.78, ["Fly|Ride"] = 113.05, ["Neon"] = 42, ["Neon|Fly"] = 147.67, ["Neon|Ride"] = 81.38, ["Neon|Fly|Ride"] = 144.33, ["Mega"] = 249.46, ["Mega|Ride"] = 284.18, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.63, ["Ride"] = 26.25, ["Fly|Ride"] = 64.92, ["Neon"] = 15.74, ["Neon|Ride"] = 184.57, ["Mega"] = 307.92}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 19.81, ["Fly"] = 119.53, ["Ride"] = 64.32, ["Fly|Ride"] = 136.24, ["Neon"] = 120.75, ["Neon|Fly"] = 308.01, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 255.61, ["Mega"] = 308.44, ["Mega|Ride"] = 399.97, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 16299.77, ["Ride"] = 16406.25, ["Fly|Ride"] = 10937.07, ["Neon|Fly|Ride"] = 21000, ["Mega|Fly|Ride"] = 98385.65}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 61.69, ["Ride"] = 94.5, ["Fly|Ride"] = 211.78, ["Neon"] = 471.69, ["Neon|Ride"] = 365.33, ["Neon|Fly|Ride"] = 499.49, ["Mega"] = 2282.14, ["Mega|Fly|Ride"] = 2316.36}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 52.5, ["Fly"] = 100.09, ["Ride"] = 66.94, ["Fly|Ride"] = 103.68, ["Neon|Fly"] = 461.43, ["Neon|Fly|Ride"] = 357.24, ["Mega|Fly|Ride"] = 1858.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 12.64, ["Ride"] = 21.39, ["Fly|Ride"] = 51.19, ["Neon"] = 64.19, ["Neon|Ride"] = 69.09, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 443.83, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 444.82}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 414.75, ["Fly"] = 556.17, ["Ride"] = 420, ["Fly|Ride"] = 553.88, ["Neon"] = 1640.63, ["Neon|Ride"] = 1384.69, ["Neon|Fly|Ride"] = 1510.32, ["Mega|Ride"] = 4724.98, ["Mega|Fly|Ride"] = 4578}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.93, ["Ride"] = 37.16, ["Fly|Ride"] = 59.07, ["Neon"] = 19.69, ["Neon|Ride"] = 114.44, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 162.38, ["Mega|Ride"] = 178.5, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 98.41, ["Fly"] = 131.25, ["Ride"] = 112.88, ["Fly|Ride"] = 131.25, ["Neon"] = 379.7, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 426.56, ["Mega|Fly|Ride"] = 1732.5}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 15.99, ["Fly"] = 21.4, ["Ride"] = 23.13, ["Fly|Ride"] = 36.38, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 106.14, ["Mega"] = 2566.6, ["Mega|Fly|Ride"] = 538.57}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 6.43}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 67.25, ["Fly"] = 65.63, ["Ride"] = 76.13, ["Fly|Ride"] = 285.58, ["Neon"] = 231.04, ["Neon|Fly"] = 1711.27, ["Neon|Ride"] = 324.09, ["Neon|Fly|Ride"] = 357.24, ["Mega"] = 1711.07, ["Mega|Ride"] = 1334.64, ["Mega|Fly|Ride"] = 1366.55}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 13.12, ["Fly"] = 46.15, ["Ride"] = 28.88, ["Fly|Ride"] = 82.67, ["Neon"] = 100.56, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 521.89, ["Mega|Ride"] = 470.66, ["Mega|Fly|Ride"] = 593.53}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 12.01}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 18.38, ["Fly"] = 207.9, ["Ride"] = 46.15, ["Fly|Ride"] = 171.13, ["Neon"] = 408.19, ["Neon|Ride"] = 293.07, ["Neon|Fly|Ride"] = 855.64, ["Mega"] = 1568.84, ["Mega|Fly|Ride"] = 855.54}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.76, ["Neon"] = 17.07, ["Neon|Ride"] = 143.33, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 107.63, ["Mega|Fly|Ride"] = 213.89}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 13.32, ["Ride"] = 25.41, ["Fly|Ride"] = 78.75, ["Neon"] = 106.97, ["Neon|Ride"] = 106.83, ["Neon|Fly|Ride"] = 143.33, ["Mega"] = 530.44, ["Mega|Ride"] = 615.83, ["Mega|Fly|Ride"] = 619.5}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 288.75, ["Fly"] = 427.83, ["Ride"] = 328.13, ["Fly|Ride"] = 341.25, ["Neon|Fly|Ride"] = 1821.75, ["Mega|Fly|Ride"] = 7905.09}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 42.79, ["Ride"] = 46.15, ["Fly|Ride"] = 156.16, ["Neon"] = 128.36, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 184.57, ["Mega"] = 656.25, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 539.26}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 47.25, ["Ride"] = 45.94, ["Fly|Ride"] = 135.84, ["Neon"] = 196.88, ["Neon|Ride"] = 246.75, ["Neon|Fly|Ride"] = 306.97, ["Mega"] = 998.82, ["Mega|Fly|Ride"] = 1157.13}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 13.13, ["Fly"] = 53.07, ["Ride"] = 55.13, ["Fly|Ride"] = 98.44, ["Neon"] = 90.96, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 261.19, ["Mega"] = 229.68, ["Mega|Ride"] = 334.68, ["Mega|Fly|Ride"] = 504}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 26250, ["Ride"] = 10060.32, ["Fly|Ride"] = 8137.5, ["Neon|Fly|Ride"] = 14829.94, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1312.5, ["Ride"] = 1165.49, ["Fly|Ride"] = 1279.69, ["Neon"] = 4725, ["Neon|Ride"] = 4991.55, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Fly|Ride"] = 12600}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 340.13, ["Ride"] = 334.69, ["Fly|Ride"] = 427.83, ["Neon"] = 1153.46, ["Neon|Ride"] = 1283.46, ["Neon|Fly|Ride"] = 2281.85, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6132}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 15.74, ["Fly"] = 21.4, ["Ride"] = 21.4, ["Fly|Ride"] = 45.94, ["Neon"] = 157.5, ["Neon|Ride"] = 85.57, ["Neon|Fly|Ride"] = 143.07, ["Mega|Ride"] = 576.42, ["Mega|Fly|Ride"] = 499.43}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.94, ["Fly"] = 78.75, ["Ride"] = 39.38, ["Neon"] = 18.38, ["Neon|Ride"] = 49.62, ["Mega"] = 124.69, ["Mega|Fly"] = 213.89, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 275.87}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 33.16, ["Fly"] = 38.52, ["Ride"] = 32.82, ["Fly|Ride"] = 93.19, ["Neon|Ride"] = 156.16, ["Neon|Fly|Ride"] = 147, ["Mega|Fly|Ride"] = 567}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.46, ["Fly|Ride"] = 31.5, ["Neon"] = 20.35, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 472.49, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 262.5, ["Fly"] = 288.75, ["Ride"] = 236.25, ["Fly|Ride"] = 295.32, ["Neon"] = 1184, ["Neon|Ride"] = 1212.87, ["Neon|Fly|Ride"] = 945, ["Mega|Fly|Ride"] = 4438.88}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 23.63, ["Fly"] = 31.5, ["Ride"] = 30.95, ["Fly|Ride"] = 79.84, ["Neon"] = 128.36, ["Neon|Ride"] = 145.68, ["Neon|Fly|Ride"] = 228.89, ["Mega|Ride"] = 641.66, ["Mega|Fly|Ride"] = 619.73}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 8.56, ["Fly"] = 21.4, ["Ride"] = 20.14, ["Fly|Ride"] = 42.79, ["Neon"] = 69.19, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 143.33, ["Mega"] = 1575, ["Mega|Ride"] = 571.09, ["Mega|Fly|Ride"] = 425.64}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 401.47, ["Fly"] = 525, ["Ride"] = 449.87, ["Fly|Ride"] = 478.96, ["Mega|Ride"] = 5710.72, ["Mega|Fly|Ride"] = 6416.47}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1299.38, ["Ride"] = 1312.5, ["Fly|Ride"] = 1312.5, ["Neon"] = 6152.52, ["Neon|Ride"] = 3422.53, ["Neon|Fly|Ride"] = 3934.84, ["Mega|Ride"] = 14971.74, ["Mega|Fly|Ride"] = 14970.68}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 52.48, ["Fly"] = 79.32, ["Ride"] = 47.25, ["Fly|Ride"] = 85.57, ["Neon"] = 285.58, ["Neon|Ride"] = 228.89, ["Neon|Fly|Ride"] = 315.53, ["Mega|Fly|Ride"] = 987}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 161.59, ["Fly"] = 223.13, ["Ride"] = 179.64, ["Fly|Ride"] = 223.13, ["Neon"] = 420, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 649.69, ["Mega|Fly|Ride"] = 2752.78}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 28.89, ["Ride"] = 50.28, ["Fly|Ride"] = 117.67, ["Neon"] = 400.02, ["Neon|Ride"] = 6560.56, ["Neon|Fly|Ride"] = 298.41, ["Mega"] = 826.88, ["Mega|Ride"] = 696.21, ["Mega|Fly|Ride"] = 1032.14}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 143.07, ["Ride"] = 588.27, ["Fly|Ride"] = 307.98, ["Neon"] = 542.28, ["Neon|Fly|Ride"] = 1711.27, ["Mega|Fly|Ride"] = 3845.99}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Ride"] = 1769.41, ["Fly|Ride"] = 1378.12, ["Neon|Fly|Ride"] = 6417.25, ["Mega|Fly|Ride"] = 32082.28}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 42.79, ["Ride"] = 65.6, ["Fly|Ride"] = 183.75, ["Neon"] = 511.88, ["Neon|Fly|Ride"] = 769.41, ["Mega"] = 998.84, ["Mega|Ride"] = 2352.72, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 643.12, ["Fly"] = 787.5, ["Ride"] = 695.63, ["Fly|Ride"] = 656.25, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 2756.25}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 35.76, ["Fly"] = 55.73, ["Ride"] = 44.09, ["Fly|Ride"] = 89.25, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 199.5, ["Mega|Fly|Ride"] = 853.4}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 25.29, ["Ride"] = 16.06, ["Fly|Ride"] = 45.47, ["Neon"] = 17, ["Neon|Fly"] = 123.44, ["Neon|Ride"] = 34.12, ["Neon|Fly|Ride"] = 99.91, ["Mega"] = 136.58, ["Mega|Fly"] = 170.69, ["Mega|Ride"] = 153.56, ["Mega|Fly|Ride"] = 225.75}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 26.25, ["Ride"] = 42.79, ["Fly|Ride"] = 244.13, ["Neon"] = 191.46, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1383.87}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 360.94, ["Fly"] = 485.58, ["Ride"] = 326.82, ["Fly|Ride"] = 415.12, ["Neon|Ride"] = 1640.63, ["Neon|Fly|Ride"] = 1321.95, ["Mega|Fly|Ride"] = 6458.01}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 433.13, ["Ride"] = 436.46, ["Fly|Ride"] = 585.05, ["Mega|Fly|Ride"] = 7483.74}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 23.55, ["Fly"] = 28.76, ["Ride"] = 19.69, ["Fly|Ride"] = 45.93, ["Neon|Ride"] = 114.43, ["Neon|Fly|Ride"] = 106.72, ["Mega|Fly|Ride"] = 571.14}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 7.23, ["Ride"] = 21.4, ["Fly|Ride"] = 70.6, ["Neon"] = 72.19, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 126.21, ["Mega"] = 684.44, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 477.75}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.93, ["Ride"] = 27.82, ["Fly|Ride"] = 196.88, ["Neon"] = 10.5, ["Neon|Fly"] = 308.01, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 107.63, ["Mega|Ride"] = 134.91, ["Mega|Fly|Ride"] = 254.63}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 31.49, ["Fly"] = 99.75, ["Ride"] = 39.38, ["Fly|Ride"] = 91.02, ["Neon"] = 315, ["Neon|Ride"] = 754.04, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 746.82}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 30.19, ["Ride"] = 106.31, ["Fly|Ride"] = 307.98, ["Neon"] = 262.5, ["Neon|Ride"] = 328.36, ["Neon|Fly|Ride"] = 213.92, ["Mega"] = 1426.61, ["Mega|Ride"] = 1360.31, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 11.82, ["Fly"] = 39.37, ["Ride"] = 29.81, ["Fly|Ride"] = 52.5, ["Neon"] = 71.67, ["Neon|Ride"] = 77.16, ["Neon|Fly|Ride"] = 154.87, ["Mega|Ride"] = 320.84, ["Mega|Fly|Ride"] = 356.79}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 30.19, ["Fly"] = 70.39, ["Ride"] = 38.15, ["Fly|Ride"] = 96.27, ["Neon"] = 256.09, ["Neon|Ride"] = 215.73, ["Neon|Fly|Ride"] = 223.79, ["Mega"] = 2100, ["Mega|Fly|Ride"] = 1037.91}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.1, ["Fly"] = 47.25, ["Ride"] = 16.86, ["Fly|Ride"] = 42.79, ["Neon"] = 23.08, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 100.43, ["Mega"] = 1710.85, ["Mega|Ride"] = 283.76, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.77, ["Fly"] = 58.84, ["Ride"] = 25.68, ["Fly|Ride"] = 57.78, ["Neon"] = 24.55, ["Neon|Fly"] = 243.87, ["Neon|Ride"] = 69.19, ["Neon|Fly|Ride"] = 123.44, ["Mega"] = 239.88, ["Mega|Fly"] = 177.54, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 378.58}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 31.49, ["Fly"] = 39.38, ["Ride"] = 38.52, ["Fly|Ride"] = 73.5, ["Neon"] = 203.97, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 165.38, ["Mega|Fly|Ride"] = 915.43}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1311.19, ["Fly"] = 1753.26, ["Ride"] = 1311.19, ["Fly|Ride"] = 1378.13, ["Neon|Fly|Ride"] = 3346.88, ["Mega|Fly|Ride"] = 11383.32}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 399, ["Fly"] = 506.98, ["Ride"] = 337.84, ["Fly|Ride"] = 398.98, ["Neon|Ride"] = 2279.2, ["Neon|Fly|Ride"] = 2139.1, ["Mega|Fly|Ride"] = 8137.5}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 183.72, ["Ride"] = 228.85, ["Fly|Ride"] = 333.72, ["Neon|Ride"] = 1152.98, ["Neon|Fly|Ride"] = 1081.5, ["Mega|Fly|Ride"] = 4622.45}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 38.1}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 27.56, ["Ride"] = 57.75, ["Fly|Ride"] = 143.14, ["Neon"] = 276.84, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 299.49, ["Mega"] = 1153.23, ["Mega|Fly|Ride"] = 1230.68}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 32086.16, ["Fly"] = 32812.5, ["Ride"] = 26145.3, ["Fly|Ride"] = 15487.5, ["Neon|Fly|Ride"] = 35043.75, ["Mega|Fly|Ride"] = 108055.5}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 115.49, ["Fly"] = 171.13, ["Ride"] = 173.23, ["Fly|Ride"] = 184.56, ["Neon"] = 627.83, ["Neon|Ride"] = 426.77, ["Neon|Fly|Ride"] = 525, ["Mega"] = 6416.47, ["Mega|Ride"] = 6458.01, ["Mega|Fly|Ride"] = 1768.81}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 168, ["Ride"] = 299.49, ["Fly|Ride"] = 212.63, ["Neon|Fly|Ride"] = 1692.24, ["Mega|Fly|Ride"] = 4277.65}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 105, ["Fly"] = 195.57, ["Ride"] = 122.07, ["Fly|Ride"] = 285.58, ["Neon"] = 2852.48, ["Neon|Ride"] = 589.33, ["Neon|Fly|Ride"] = 420, ["Mega"] = 14259.52, ["Mega|Fly|Ride"] = 3208.24}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 14.44, ["Fly"] = 52.5, ["Ride"] = 36.38, ["Fly|Ride"] = 126, ["Neon"] = 143.33, ["Neon|Ride"] = 106.97, ["Neon|Fly|Ride"] = 151.13, ["Mega|Fly|Ride"] = 571.09}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3780.18, ["Ride"] = 3150, ["Fly|Ride"] = 3150, ["Neon|Ride"] = 14261.24, ["Neon|Fly|Ride"] = 9973.69, ["Mega|Fly|Ride"] = 52467.37}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 26.25, ["Fly"] = 49.46, ["Ride"] = 26.25, ["Fly|Ride"] = 55.01, ["Neon|Ride"] = 285.58, ["Neon|Fly|Ride"] = 124.69, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 26.25, ["Ride"] = 26.25, ["Fly|Ride"] = 85.32, ["Neon"] = 129.94, ["Neon|Fly|Ride"] = 261.86, ["Mega|Ride"] = 1175.29, ["Mega|Fly|Ride"] = 1074.46}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 619.5, ["Ride"] = 648.38, ["Fly|Ride"] = 630, ["Neon"] = 1845.54, ["Neon|Ride"] = 1563.19, ["Neon|Fly|Ride"] = 1568.44, ["Mega|Ride"] = 7688.49, ["Mega|Fly|Ride"] = 5670}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 14.43, ["Fly"] = 24.94, ["Ride"] = 19.69, ["Fly|Ride"] = 39.38, ["Neon"] = 98.44, ["Neon|Fly"] = 138.44, ["Neon|Ride"] = 128.36, ["Neon|Fly|Ride"] = 123.44, ["Mega|Fly|Ride"] = 421.32}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 15.73, ["Ride"] = 42.78, ["Fly|Ride"] = 91.88, ["Neon"] = 74.89, ["Neon|Ride"] = 87.72, ["Neon|Fly|Ride"] = 713.4, ["Mega"] = 571.09}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 78.75, ["Ride"] = 83.44, ["Fly|Ride"] = 249.38, ["Neon"] = 470.6, ["Neon|Fly|Ride"] = 461.43, ["Mega|Fly|Ride"] = 2207.27}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 11.75, ["Fly"] = 44.62, ["Ride"] = 39.37, ["Fly|Ride"] = 107.82, ["Neon"] = 43.56, ["Neon|Fly"] = 90.97, ["Neon|Ride"] = 53.82, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 164.07, ["Mega|Fly"] = 571.09, ["Mega|Ride"] = 187.68, ["Mega|Fly|Ride"] = 316.31}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3320.63, ["Fly"] = 4008.64, ["Ride"] = 3543.75, ["Fly|Ride"] = 3609.38, ["Neon"] = 9228.23, ["Neon|Ride"] = 16919.95, ["Neon|Fly|Ride"] = 7927.5, ["Mega"] = 64164.56, ["Mega|Fly|Ride"] = 26250}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 36.8, ["Fly"] = 210, ["Ride"] = 62.05, ["Fly|Ride"] = 174.19, ["Neon"] = 194.67, ["Neon|Ride"] = 228.4, ["Neon|Fly|Ride"] = 539.44, ["Mega|Ride"] = 746.46, ["Mega|Fly|Ride"] = 615.83}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 6298.69, ["Fly"] = 7942.68, ["Ride"] = 6920.72, ["Fly|Ride"] = 6234.38, ["Neon|Fly|Ride"] = 14698.69, ["Mega|Fly|Ride"] = 50728.13}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.59, ["Fly|Ride"] = 32.82, ["Neon"] = 15.74, ["Neon|Fly"] = 106.32, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 76.07, ["Mega"] = 137.82, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 13.38, ["Fly"] = 21.39, ["Ride"] = 24.9, ["Fly|Ride"] = 47.25, ["Neon"] = 124.08, ["Neon|Fly"] = 285.58, ["Neon|Ride"] = 104.99, ["Neon|Fly|Ride"] = 153.57, ["Mega|Fly"] = 354.38, ["Mega|Ride"] = 1201.61, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 5.8, ["Ride"] = 34.13, ["Fly|Ride"] = 71.68, ["Neon"] = 72.19, ["Neon|Ride"] = 60.98, ["Neon|Fly|Ride"] = 143.07, ["Mega"] = 1050, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 36.3, ["Fly"] = 112.27, ["Ride"] = 44.63, ["Fly|Ride"] = 99.75, ["Neon"] = 181.83, ["Neon|Ride"] = 213.92, ["Mega"] = 2047.5, ["Mega|Fly|Ride"] = 1099.88}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 14.44, ["Fly"] = 31.03, ["Ride"] = 18.38, ["Fly|Ride"] = 37.46, ["Neon"] = 85.39, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 123.44, ["Mega"] = 2566.6, ["Mega|Ride"] = 537.93, ["Mega|Fly|Ride"] = 641.66}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3707.03}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 16.06}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 262.5, ["Fly"] = 427.83, ["Ride"] = 205.37, ["Fly|Ride"] = 590.63, ["Neon|Fly|Ride"] = 1711.27}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 18.47, ["Fly"] = 132.64, ["Ride"] = 32.82, ["Fly|Ride"] = 307.98, ["Neon"] = 65.63, ["Neon|Ride"] = 93.92, ["Mega"] = 393.75, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 628.69}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.5}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 11.7, ["Ride"] = 26.24, ["Neon"] = 17.07, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 849.12, ["Mega|Ride"] = 770, ["Mega|Fly|Ride"] = 784.95}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2559.38}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 87.17, ["Ride"] = 115.36, ["Fly|Ride"] = 154.59, ["Neon"] = 423.51, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1223.42}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 51.17, ["Ride"] = 105, ["Fly|Ride"] = 171.13, ["Neon"] = 276.19, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 616.01, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 158.31, ["Fly"] = 285.58, ["Ride"] = 170.63, ["Fly|Ride"] = 212.63, ["Neon"] = 1280.34, ["Neon|Ride"] = 1000.12, ["Neon|Fly|Ride"] = 738.83, ["Mega"] = 3741.88, ["Mega|Fly|Ride"] = 2690.63}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 871.5, ["Fly"] = 2566.91, ["Ride"] = 846.57, ["Fly|Ride"] = 840, ["Neon|Ride"] = 3850.35, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 15686.11}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 18.47, ["Fly"] = 145.69, ["Ride"] = 32.82, ["Fly|Ride"] = 85.57, ["Neon"] = 84.09, ["Neon|Ride"] = 109.71, ["Neon|Fly|Ride"] = 233.18, ["Mega"] = 922.59, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 307.92, ["Fly"] = 2100, ["Ride"] = 306.92, ["Fly|Ride"] = 290.93, ["Neon|Ride"] = 2524.13, ["Neon|Fly|Ride"] = 2424.65}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 37.17}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 11.82, ["Ride"] = 40.69, ["Fly|Ride"] = 108.44, ["Neon"] = 62.99, ["Neon|Ride"] = 104.99, ["Neon|Fly|Ride"] = 498.33, ["Mega"] = 327.8, ["Mega|Ride"] = 353.99, ["Mega|Fly|Ride"] = 408.26}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 7.87, ["Fly"] = 42.79, ["Ride"] = 26.25, ["Fly|Ride"] = 55.7, ["Neon"] = 39.38, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 141.75, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 285.55}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 57.75}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 20.98, ["Fly"] = 36.38, ["Ride"] = 31.5, ["Fly|Ride"] = 93.93, ["Neon"] = 164.73, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 150.98, ["Mega"] = 542.2, ["Mega|Ride"] = 1205.24, ["Mega|Fly|Ride"] = 556.5}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 27.57, ["Fly"] = 32.82, ["Ride"] = 19.69, ["Fly|Ride"] = 64.19, ["Neon"] = 154.51, ["Neon|Fly"] = 239.95, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 171.13, ["Mega|Ride"] = 825.6, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 7130.63, ["Fly"] = 6450.94, ["Ride"] = 6562.5, ["Fly|Ride"] = 4987.5, ["Neon|Ride"] = 14261.24, ["Neon|Fly|Ride"] = 9068.07, ["Mega|Fly|Ride"] = 32906.95}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 9.08, ["Fly"] = 42.78, ["Ride"] = 28.88, ["Fly|Ride"] = 81.3, ["Neon"] = 87.94, ["Neon|Fly"] = 136.13, ["Neon|Ride"] = 53.02, ["Neon|Fly|Ride"] = 276.94, ["Mega"] = 307.92, ["Mega|Ride"] = 285.55, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 23.63}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 91.88, ["Fly"] = 171.13, ["Ride"] = 141.75, ["Fly|Ride"] = 195.75, ["Neon"] = 446.4, ["Neon|Ride"] = 446.43, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 1911.82}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 55.13, ["Ride"] = 87.87, ["Fly|Ride"] = 83.93, ["Neon"] = 241.73, ["Neon|Ride"] = 293.01, ["Neon|Fly|Ride"] = 319.99, ["Mega|Ride"] = 1077.12, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 23.62, ["Fly"] = 54.23, ["Ride"] = 27.56, ["Fly|Ride"] = 62.99, ["Neon"] = 154.6, ["Neon|Ride"] = 124.69, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 872.82, ["Mega|Ride"] = 695.14, ["Mega|Fly|Ride"] = 588.76}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 4.57, ["Fly"] = 58.98, ["Ride"] = 21, ["Fly|Ride"] = 76.14, ["Neon"] = 20.22, ["Neon|Ride"] = 62.27, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 183.75, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 313.22, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 11.54, ["Fly"] = 128.36, ["Ride"] = 26.25, ["Fly|Ride"] = 78.75, ["Neon"] = 52.5, ["Neon|Fly"] = 128.36, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 173.46, ["Mega|Ride"] = 357.2, ["Mega|Fly|Ride"] = 471.62}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 19.69, ["Fly"] = 28.88, ["Ride"] = 31.03, ["Fly|Ride"] = 45.94, ["Neon"] = 170.63, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 143.33, ["Neon|Fly|Ride"] = 130.3, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 223.13}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 13.53, ["Ride"] = 89.09, ["Neon"] = 121.94, ["Neon|Ride"] = 143.33, ["Neon|Fly|Ride"] = 713.4, ["Mega"] = 328.13, ["Mega|Ride"] = 577.49, ["Mega|Fly|Ride"] = 683.37}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 130.33, ["Fly"] = 127.3, ["Ride"] = 143.33, ["Fly|Ride"] = 132.61}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 36.74, ["Ride"] = 90.06, ["Fly|Ride"] = 196.87, ["Neon"] = 261.07, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 317.62, ["Mega"] = 729.75, ["Mega|Ride"] = 886.96, ["Mega|Fly|Ride"] = 1077.12}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 603.75, ["Fly"] = 614.25, ["Ride"] = 495.66, ["Fly|Ride"] = 465.94, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1513.19, ["Mega|Fly|Ride"] = 6660.69}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 173.99, ["Ride"] = 248.07, ["Fly|Ride"] = 252, ["Neon"] = 1050, ["Neon|Ride"] = 950.25, ["Neon|Fly|Ride"] = 1040.68, ["Mega"] = 8413.06, ["Mega|Fly|Ride"] = 3841.34}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 72.19}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 9.19, ["Fly"] = 26.23, ["Ride"] = 23.08, ["Fly|Ride"] = 64.19, ["Neon"] = 99.75, ["Neon|Ride"] = 84.58, ["Neon|Fly|Ride"] = 94.5, ["Mega|Ride"] = 427.77, ["Mega|Fly|Ride"] = 427.77}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 304.49, ["Fly"] = 571.88, ["Ride"] = 315, ["Fly|Ride"] = 378, ["Neon"] = 1283.46, ["Neon|Ride"] = 1172.53, ["Neon|Fly|Ride"] = 1031.89, ["Mega|Fly|Ride"] = 3830.34}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 14.31}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 69.57, ["Fly"] = 142.25, ["Ride"] = 88.77, ["Fly|Ride"] = 182.44, ["Neon"] = 328.13, ["Neon|Fly"] = 590.63, ["Neon|Ride"] = 443.87, ["Neon|Fly|Ride"] = 523.69, ["Mega"] = 1260, ["Mega|Fly|Ride"] = 1320.38}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 204.29, ["Fly"] = 162.59, ["Ride"] = 141.19, ["Fly|Ride"] = 408.19, ["Neon|Ride"] = 905.91, ["Neon|Fly|Ride"] = 1069.56, ["Mega|Fly|Ride"] = 2994.35}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 3.93, ["Fly"] = 62.27, ["Ride"] = 23.63, ["Fly|Ride"] = 105, ["Neon"] = 26.25, ["Neon|Ride"] = 84.47, ["Mega"] = 234.48, ["Mega|Ride"] = 212.81, ["Mega|Fly|Ride"] = 269.07}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 15.51, ["Fly"] = 46.15, ["Ride"] = 27.91, ["Fly|Ride"] = 50.29, ["Neon"] = 103.69, ["Neon|Ride"] = 114.12, ["Neon|Fly|Ride"] = 127.32, ["Mega|Fly|Ride"] = 571.09}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 11.81, ["Fly"] = 39.38, ["Ride"] = 34.13, ["Fly|Ride"] = 89.25, ["Neon"] = 56.44, ["Neon|Ride"] = 128.36, ["Neon|Fly|Ride"] = 170.73, ["Mega"] = 315, ["Mega|Ride"] = 281.27, ["Mega|Fly|Ride"] = 1034.14}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.93, ["Fly"] = 341.18, ["Ride"] = 40.65, ["Fly|Ride"] = 213.92, ["Neon"] = 15.75, ["Neon|Ride"] = 60.37, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 147.66, ["Mega|Fly"] = 274.93, ["Mega|Ride"] = 178.5, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 262.5, ["Fly"] = 410.71, ["Ride"] = 315, ["Fly|Ride"] = 367.5, ["Neon"] = 1709.14, ["Neon|Ride"] = 1601.25, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 5304.79}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 57.63, ["Fly"] = 143.33, ["Ride"] = 89.25, ["Fly|Ride"] = 177.01, ["Neon"] = 355.43, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 461.43, ["Mega"] = 1383.83, ["Mega|Ride"] = 1283.3, ["Mega|Fly|Ride"] = 1089.38}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 73.5, ["Fly"] = 143.33, ["Ride"] = 74.73, ["Neon|Ride"] = 312.32, ["Neon|Fly|Ride"] = 315.49, ["Mega|Fly|Ride"] = 1377.88}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 13.13, ["Fly"] = 65.63, ["Ride"] = 58.22, ["Fly|Ride"] = 208.58, ["Neon"] = 529.44, ["Neon|Ride"] = 586.01, ["Mega|Fly|Ride"] = 690.38}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 17.98, ["Ride"] = 34.94, ["Fly|Ride"] = 77.31, ["Neon"] = 84.51, ["Neon|Ride"] = 100.56, ["Neon|Fly|Ride"] = 181.83, ["Mega"] = 393.75, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 414.75}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.63, ["Fly"] = 25.68, ["Ride"] = 17.61, ["Neon"] = 13.12, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 116.81, ["Mega|Ride"] = 147.62, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 787.5, ["Fly"] = 1032.35, ["Ride"] = 826.88, ["Fly|Ride"] = 787.5, ["Neon"] = 2990.45, ["Neon|Ride"] = 1968.75, ["Neon|Fly|Ride"] = 2019.93, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 6458.01}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 176.54, ["Fly"] = 200.02, ["Ride"] = 179.78, ["Fly|Ride"] = 195.57, ["Neon"] = 769.37, ["Neon|Fly"] = 699.49, ["Neon|Ride"] = 598.96, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 10694.1, ["Mega|Ride"] = 5843.34, ["Mega|Fly|Ride"] = 2922.26}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 68.25, ["Fly"] = 94.14, ["Ride"] = 89.25, ["Fly|Ride"] = 143.33, ["Neon"] = 276.84, ["Neon|Ride"] = 296.63, ["Neon|Fly|Ride"] = 344.42, ["Mega"] = 1640.63, ["Mega|Ride"] = 1224.57, ["Mega|Fly|Ride"] = 1308.4}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 129.83, ["Fly"] = 236.25, ["Ride"] = 131.25, ["Fly|Ride"] = 119.98, ["Neon"] = 855.64, ["Neon|Fly|Ride"] = 748.7, ["Mega"] = 10694.1, ["Mega|Fly|Ride"] = 3994.27}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 28.74, ["Ride"] = 31.16, ["Fly|Ride"] = 75.95, ["Neon"] = 154.44, ["Neon|Ride"] = 143.32, ["Neon|Fly|Ride"] = 145.69, ["Mega"] = 542.2, ["Mega|Ride"] = 691.94, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 210, ["Ride"] = 269.07, ["Fly|Ride"] = 422.48, ["Neon"] = 1047.1, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 1384.25, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 4612.86}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 143.33, ["Ride"] = 393.75, ["Fly|Ride"] = 78.75, ["Mega|Fly|Ride"] = 1997.67}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1174.37, ["Fly"] = 1314.95, ["Ride"] = 984.38, ["Fly|Ride"] = 1143.35, ["Neon"] = 13125, ["Neon|Fly|Ride"] = 3638.25, ["Mega"] = 51331.66, ["Mega|Fly|Ride"] = 15093.75}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 13.86, ["Fly"] = 69.22, ["Ride"] = 31.49, ["Fly|Ride"] = 92, ["Neon"] = 53.49, ["Neon|Fly"] = 285.58, ["Neon|Ride"] = 74.82, ["Neon|Fly|Ride"] = 130.19, ["Mega"] = 234.93, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 41.55, ["Fly"] = 143.33, ["Ride"] = 64.19, ["Fly|Ride"] = 177.65, ["Neon"] = 315, ["Neon|Fly"] = 285.58, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 353.57, ["Mega|Fly|Ride"] = 1403.17}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 80.49, ["Fly"] = 64.32, ["Ride"] = 85.57, ["Fly|Ride"] = 61.69, ["Neon|Ride"] = 410.81, ["Neon|Fly|Ride"] = 357.24, ["Mega|Fly|Ride"] = 1195.69}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1854.6, ["Ride"] = 846.57, ["Fly|Ride"] = 855.74, ["Neon|Fly|Ride"] = 4649.3, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 422.48, ["Ride"] = 564.74, ["Fly|Ride"] = 402.17, ["Neon|Ride"] = 1711.27, ["Neon|Fly|Ride"] = 1260}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 103.69, ["Ride"] = 118.13, ["Fly|Ride"] = 228.89, ["Neon"] = 533.71, ["Neon|Ride"] = 456.75, ["Neon|Fly|Ride"] = 583.98, ["Mega"] = 4277.65, ["Mega|Ride"] = 4277.65, ["Mega|Fly|Ride"] = 1915.65}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 7.87, ["Fly"] = 71.68, ["Ride"] = 19.69, ["Fly|Ride"] = 91.88, ["Neon"] = 110.25, ["Neon|Ride"] = 54.23, ["Neon|Fly|Ride"] = 154.6, ["Mega"] = 435.26, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 502.64}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 31.49, ["Fly"] = 48.57, ["Ride"] = 42, ["Fly|Ride"] = 61.24, ["Neon"] = 293, ["Neon|Fly"] = 226.75, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 998.84, ["Mega|Ride"] = 1077.12, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 1426.78, ["Ride"] = 1555.13, ["Fly|Ride"] = 1102.5, ["Neon"] = 4991.55, ["Neon|Fly|Ride"] = 2806.76, ["Mega"] = 14259.52, ["Mega|Fly|Ride"] = 14512.04}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 787.5}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 3689.97, ["Ride"] = 2887.5, ["Fly|Ride"] = 3474.19, ["Neon|Ride"] = 30654.05, ["Neon|Fly|Ride"] = 12195.75, ["Mega|Fly|Ride"] = 91256.96}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 141.85, ["Fly"] = 210.66, ["Ride"] = 198.19, ["Fly|Ride"] = 367.5, ["Neon"] = 721.88, ["Neon|Ride"] = 1230.83, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 6416.47, ["Mega|Ride"] = 3421.05, ["Mega|Fly|Ride"] = 3121.13}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 21.4, ["Fly"] = 143.33, ["Ride"] = 105, ["Fly|Ride"] = 105, ["Neon"] = 998.96, ["Neon|Ride"] = 571.14, ["Neon|Fly|Ride"] = 380.63, ["Mega|Fly|Ride"] = 2257.54}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 13.11, ["Fly"] = 36.38, ["Ride"] = 27.55, ["Fly|Ride"] = 70.88, ["Neon"] = 154.59, ["Neon|Ride"] = 88.2, ["Neon|Fly|Ride"] = 143.33, ["Mega"] = 404.25, ["Mega|Ride"] = 483.38, ["Mega|Fly|Ride"] = 594.61}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 19.27, ["Fly"] = 22.32, ["Ride"] = 21.39, ["Fly|Ride"] = 52.5, ["Neon"] = 85.57, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 304.54, ["Mega"] = 1312.5, ["Mega|Ride"] = 571.09, ["Mega|Fly|Ride"] = 734.7}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 15.75, ["Ride"] = 33.08, ["Fly|Ride"] = 72.19, ["Neon"] = 86.88, ["Neon|Ride"] = 97.32, ["Neon|Fly|Ride"] = 157.5, ["Mega|Ride"] = 961.41, ["Mega|Fly|Ride"] = 663.05}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.71, ["Fly"] = 39.38, ["Ride"] = 23.55, ["Fly|Ride"] = 65.62, ["Neon"] = 27.82, ["Neon|Fly"] = 154.6, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 154.6, ["Mega"] = 305.82, ["Mega|Ride"] = 265.22, ["Mega|Fly|Ride"] = 330.74}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 26.54, ["Ride"] = 55.62, ["Fly|Ride"] = 215.71, ["Neon"] = 99.22, ["Neon|Ride"] = 121.93, ["Neon|Fly|Ride"] = 242.82, ["Mega"] = 551.25, ["Mega|Ride"] = 768.69, ["Mega|Fly|Ride"] = 635.24}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 200.68, ["Fly"] = 233.63, ["Ride"] = 210.27, ["Fly|Ride"] = 274.3, ["Neon"] = 739.07, ["Neon|Fly"] = 616.88, ["Neon|Ride"] = 656.24, ["Neon|Fly|Ride"] = 610.32, ["Mega"] = 5020.89, ["Mega|Fly|Ride"] = 3049.97}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 21.4, ["Ride"] = 13.13, ["Fly|Ride"] = 36.75, ["Neon"] = 19.43, ["Neon|Fly"] = 42.79, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 69.24, ["Mega"] = 213.89, ["Mega|Ride"] = 738.94, ["Mega|Fly|Ride"] = 228.86}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 35.43, ["Fly"] = 120.71, ["Ride"] = 62.83, ["Fly|Ride"] = 116.81, ["Neon"] = 145.68, ["Neon|Fly"] = 157.5, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 525, ["Mega|Fly"] = 606.38, ["Mega|Ride"] = 522.38, ["Mega|Fly|Ride"] = 668.13}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 826.88, ["Ride"] = 787.5, ["Fly|Ride"] = 855.75, ["Neon|Fly|Ride"] = 1653.75, ["Mega|Fly|Ride"] = 3806.25}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 26.25, ["Fly"] = 107.55, ["Ride"] = 35.07, ["Fly|Ride"] = 90.57, ["Neon|Fly"] = 461.43, ["Neon|Ride"] = 158.31, ["Neon|Fly|Ride"] = 204.75, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 785.61}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 279.14, ["Ride"] = 215.25, ["Fly|Ride"] = 315, ["Neon|Ride"] = 945, ["Neon|Fly|Ride"] = 992.25, ["Mega|Fly|Ride"] = 3963.75}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 98.41, ["Fly"] = 77.31, ["Ride"] = 94.5, ["Fly|Ride"] = 127.31, ["Neon"] = 485.58, ["Neon|Fly"] = 569.83, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 510.57, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 603.75, ["Ride"] = 525, ["Fly|Ride"] = 742.27, ["Neon|Ride"] = 2218.23, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 8555.29}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 18.41, ["Ride"] = 38.06, ["Fly|Ride"] = 213.92, ["Neon"] = 76.13, ["Neon|Fly"] = 106.97, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 525, ["Mega|Ride"] = 357.2, ["Mega|Fly|Ride"] = 360.89}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3747.19, ["Ride"] = 4068.75, ["Fly|Ride"] = 3211.69, ["Neon"] = 13841.43, ["Neon|Fly|Ride"] = 6542.7, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 55.34, ["Fly"] = 77.31, ["Ride"] = 63.1, ["Fly|Ride"] = 111.57, ["Neon"] = 245.44, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 299.49, ["Mega"] = 2138.83, ["Mega|Fly|Ride"] = 1313.19}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 37.46, ["Ride"] = 16.26, ["Fly|Ride"] = 62.27, ["Neon"] = 18.38, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 27.83, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 131.25, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 158.29, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 3.29, ["Ride"] = 23.55, ["Fly|Ride"] = 65.63, ["Neon"] = 18.38, ["Neon|Ride"] = 57.78, ["Neon|Fly|Ride"] = 85.57, ["Mega"] = 124.69, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 57.68, ["Fly"] = 170.63, ["Ride"] = 28.89, ["Fly|Ride"] = 44.94, ["Neon|Fly"] = 131.25, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 720.57, ["Ride"] = 669.38, ["Fly|Ride"] = 643.13, ["Neon"] = 2852.48, ["Neon|Ride"] = 3280.29, ["Neon|Fly|Ride"] = 3346.88, ["Mega"] = 11812.5, ["Mega|Fly|Ride"] = 17110.56}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 2623.69, ["Ride"] = 3150, ["Fly|Ride"] = 3606.5}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 14.44, ["Fly"] = 26.25, ["Ride"] = 25.36, ["Fly|Ride"] = 42.4, ["Neon"] = 128.36, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 114.45, ["Mega"] = 2566.6, ["Mega|Ride"] = 2020.45, ["Mega|Fly|Ride"] = 511.29}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 7.87, ["Fly"] = 73.5, ["Ride"] = 27.67, ["Fly|Ride"] = 68.25, ["Neon"] = 79.16, ["Neon|Fly"] = 100.56, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 135.14, ["Mega"] = 493.59, ["Mega|Ride"] = 523.57, ["Mega|Fly|Ride"] = 443.83}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 39.38, ["Fly"] = 72.19, ["Ride"] = 51.19, ["Fly|Ride"] = 76.13, ["Neon"] = 254.57, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 262.5, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 213.26, ["Fly"] = 222.48, ["Ride"] = 210, ["Fly|Ride"] = 223.13, ["Neon|Ride"] = 836.07, ["Neon|Fly|Ride"] = 854.58, ["Mega"] = 10694.1, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.29, ["Ride"] = 32.81, ["Neon"] = 16.06, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 59.17, ["Neon|Fly|Ride"] = 154.6, ["Mega"] = 119.44, ["Mega|Fly"] = 656.24, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 340.22}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 131.25, ["Fly"] = 162.42, ["Ride"] = 165.38, ["Fly|Ride"] = 245.25, ["Neon"] = 560.46, ["Neon|Fly"] = 970.09, ["Neon|Ride"] = 545.49, ["Neon|Fly|Ride"] = 525, ["Mega"] = 1982.7, ["Mega|Ride"] = 1982.7, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 16.05, ["Fly|Ride"] = 57.78, ["Neon"] = 15.74, ["Neon|Ride"] = 33.54, ["Neon|Fly|Ride"] = 105.74, ["Mega"] = 285.55, ["Mega|Ride"] = 121.93, ["Mega|Fly|Ride"] = 285.55}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 255.64, ["Fly"] = 271.08, ["Ride"] = 228.89, ["Fly|Ride"] = 211.92, ["Neon"] = 1538.72, ["Neon|Ride"] = 2768.48, ["Neon|Fly|Ride"] = 1066.34, ["Mega"] = 10694.1, ["Mega|Fly|Ride"] = 5228.69}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.82, ["Fly"] = 64.19, ["Ride"] = 26.55, ["Fly|Ride"] = 213.92, ["Neon"] = 64.19, ["Neon|Fly"] = 293.01, ["Neon|Ride"] = 89.86, ["Neon|Fly|Ride"] = 143.33, ["Mega|Ride"] = 631.98, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Neon"] = 12.85, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 111.22, ["Mega"] = 96.01, ["Mega|Fly"] = 427.77, ["Mega|Ride"] = 119.99, ["Mega|Fly|Ride"] = 205.05}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.79, ["Neon"] = 3.77, ["Mega"] = 19.58, ["Mega|Ride"] = 57.77, ["Mega|Fly|Ride"] = 285.55}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 3.67, ["Fly"] = 64.32, ["Ride"] = 35.18, ["Fly|Ride"] = 100.96, ["Neon"] = 7.87, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 59.07, ["Mega|Fly"] = 65.63, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 188.48}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 69.06, ["Fly"] = 154.03, ["Ride"] = 111.45, ["Fly|Ride"] = 154.08, ["Neon"] = 233.86, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 284.5, ["Mega|Fly|Ride"] = 1168.13}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.54, ["Fly|Ride"] = 143.33, ["Neon"] = 5.91, ["Neon|Ride"] = 17.31, ["Neon|Fly|Ride"] = 54.23, ["Mega"] = 142.44, ["Mega|Ride"] = 121.93, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 10.5, ["Neon"] = 58.68, ["Neon|Ride"] = 298.97, ["Mega"] = 296.89, ["Mega|Ride"] = 600.48, ["Mega|Fly|Ride"] = 427.77}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 42.79, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 242.81, ["Mega"] = 17.12, ["Mega|Fly"] = 114.18, ["Mega|Ride"] = 56.11, ["Mega|Fly|Ride"] = 207.5}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 9.18, ["Mega|Fly"] = 33.01, ["Mega|Ride"] = 20.29, ["Mega|Fly|Ride"] = 52.5}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 14.78, ["Ride"] = 20.33, ["Fly|Ride"] = 42.11, ["Neon"] = 2.63, ["Neon|Fly"] = 30.19, ["Neon|Ride"] = 15.33, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 13.13, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 57.78, ["Mega"] = 13.12, ["Mega|Ride"] = 42.79, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.87, ["Ride"] = 31.24, ["Fly|Ride"] = 42.53, ["Neon"] = 5.25, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 31.03, ["Mega"] = 51.35, ["Mega|Ride"] = 41.2, ["Mega|Fly|Ride"] = 98.8}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 143.33, ["Mega"] = 15.73, ["Mega|Ride"] = 154.45}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 42, ["Ride"] = 23.55, ["Fly|Ride"] = 53.22, ["Neon"] = 5.25, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 59.95, ["Mega|Fly"] = 128.35, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 166.07}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Ride"] = 30, ["Fly|Ride"] = 83.44, ["Neon"] = 2.1, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 19.69, ["Mega|Ride"] = 54.55, ["Mega|Fly|Ride"] = 285.55}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 140.44, ["Fly|Ride"] = 284.45, ["Neon"] = 10.66, ["Mega"] = 118.13, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 414.1}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 4.3, ["Ride"] = 42.79, ["Neon"] = 26.25}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 21.4, ["Neon"] = 3.83, ["Neon|Fly"] = 53.49, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 77.31, ["Mega"] = 23.55, ["Mega|Ride"] = 62.27, ["Mega|Fly|Ride"] = 196.87}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 30, ["Ride"] = 15.75, ["Fly|Ride"] = 26.25, ["Neon"] = 2.1, ["Neon|Fly"] = 40.36, ["Neon|Ride"] = 13.26, ["Neon|Fly|Ride"] = 44.63, ["Mega"] = 10.05, ["Mega|Ride"] = 23.55, ["Mega|Fly|Ride"] = 59.39}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 6.55, ["Fly"] = 39.38, ["Ride"] = 217.88, ["Neon"] = 46.3, ["Neon|Ride"] = 40.65}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 34.01, ["Fly|Ride"] = 78.75, ["Neon"] = 4.78, ["Neon|Ride"] = 106.97, ["Mega"] = 25.99, ["Mega|Ride"] = 50.28, ["Mega|Fly|Ride"] = 143.69}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 6.45, ["Ride"] = 59.07, ["Neon"] = 10.7, ["Mega"] = 65.62, ["Mega|Ride"] = 213.89, ["Mega|Fly|Ride"] = 262.48}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 30.19, ["Ride"] = 20.25, ["Fly|Ride"] = 194.67, ["Neon"] = 17.4, ["Neon|Ride"] = 85.57, ["Neon|Fly|Ride"] = 77.31, ["Mega"] = 208.73, ["Mega|Ride"] = 71.67, ["Mega|Fly|Ride"] = 427.77}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.86, ["Ride"] = 27.2, ["Neon"] = 2.1, ["Neon|Fly"] = 22.32, ["Neon|Ride"] = 12.85, ["Neon|Fly|Ride"] = 26.25, ["Mega"] = 10.5, ["Mega|Fly"] = 24.94, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 53.82}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 50.06, ["Neon"] = 17.07, ["Neon|Ride"] = 92.25, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 106.45, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 200}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 17.07, ["Fly|Ride"] = 154.28, ["Neon"] = 71.68, ["Neon|Ride"] = 308.01, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 273.68, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 427.77}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 46.01, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Fly"] = 36.9, ["Neon|Ride"] = 16.06, ["Neon|Fly|Ride"] = 42, ["Mega|Ride"] = 32.53, ["Mega|Fly|Ride"] = 100.96}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Neon"] = 4.64, ["Neon|Ride"] = 65.63, ["Mega"] = 40.69, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 307.92}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Fly|Ride"] = 131.25, ["Neon"] = 3.92, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 21, ["Mega|Ride"] = 59.54, ["Mega|Fly|Ride"] = 215.66}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.78, ["Ride"] = 20.24, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 10.69, ["Mega|Ride"] = 24.93, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 18.45, ["Fly|Ride"] = 59.06, ["Neon"] = 31.16, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 42, ["Mega"] = 108.92, ["Mega|Ride"] = 135.82, ["Mega|Fly|Ride"] = 170.69}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Neon"] = 4.19, ["Neon|Ride"] = 41.54, ["Mega"] = 41.88, ["Mega|Ride"] = 88.8, ["Mega|Fly|Ride"] = 192.51}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 26.17, ["Ride"] = 15.75, ["Fly|Ride"] = 39.38, ["Neon"] = 6.57, ["Neon|Fly"] = 71.54, ["Neon|Ride"] = 21.25, ["Neon|Fly|Ride"] = 49.22, ["Mega"] = 121.93, ["Mega|Fly|Ride"] = 355.04}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 3.94, ["Ride"] = 48.57, ["Neon"] = 22.32, ["Mega"] = 200, ["Mega|Fly|Ride"] = 1176.37}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 17.07, ["Fly|Ride"] = 713.4, ["Neon"] = 9.17, ["Neon|Fly"] = 143.33, ["Neon|Ride"] = 22.92, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 139.05, ["Mega|Ride"] = 146.68, ["Mega|Fly|Ride"] = 152.3}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 3.92, ["Fly"] = 26.25, ["Ride"] = 22.62, ["Fly|Ride"] = 32.1, ["Neon"] = 19.69, ["Neon|Fly"] = 31.49, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 85.57, ["Mega"] = 129.94, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 65.56, ["Neon"] = 38.07, ["Mega"] = 213.89, ["Mega|Ride"] = 498.28}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 15.11, ["Neon"] = 534.79, ["Mega|Fly|Ride"] = 567}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 3.82, ["Ride"] = 26.25, ["Neon"] = 145.48, ["Mega"] = 275.94, ["Mega|Ride"] = 283.5}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 3.92, ["Ride"] = 52.8, ["Neon|Ride"] = 87.55, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 422.43, ["Mega|Ride"] = 450.19, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 37.28, ["Mega"] = 17.07, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 114.45}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 69.28}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 3.92, ["Fly"] = 72.19, ["Ride"] = 28.88, ["Fly|Ride"] = 47.22, ["Neon"] = 22.95, ["Neon|Ride"] = 48.44, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 280.2, ["Mega|Ride"] = 242.81, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 70.81, ["Ride"] = 15.74, ["Fly|Ride"] = 42.79, ["Neon"] = 3.91, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 39.38, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 17.31, ["Neon"] = 4.72, ["Neon|Ride"] = 24.14, ["Mega"] = 44.63, ["Mega|Ride"] = 53.23, ["Mega|Fly|Ride"] = 113.27}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 4.28, ["Fly"] = 45.94, ["Ride"] = 19.27, ["Fly|Ride"] = 48.57, ["Neon"] = 8.54, ["Neon|Fly|Ride"] = 67.4, ["Mega"] = 143.32, ["Mega|Ride"] = 162.57, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 2.63, ["Ride"] = 33.16, ["Fly|Ride"] = 50.29, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 250.04, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 391.79}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 31.11, ["Neon"] = 2.63, ["Neon|Ride"] = 33.16, ["Mega"] = 10.49, ["Mega|Ride"] = 34.95, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 26.25, ["Fly|Ride"] = 5250, ["Neon"] = 3.89, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 30.17, ["Mega|Fly"] = 135.81, ["Mega|Ride"] = 71.67, ["Mega|Fly|Ride"] = 109.81}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 42, ["Neon"] = 4.61, ["Neon|Fly"] = 34.61, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 83.44, ["Mega"] = 65.63, ["Mega|Ride"] = 85.57}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 70.74, ["Neon"] = 3.84, ["Neon|Ride"] = 25.67, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 22.32, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 93.18}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Ride"] = 21.4, ["Neon"] = 3.94, ["Neon|Fly"] = 131.23, ["Neon|Ride"] = 71.68, ["Neon|Fly|Ride"] = 160146.27, ["Mega"] = 14.43, ["Mega|Fly"] = 105, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 122.2}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 28.89, ["Neon"] = 2.63, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 33.16, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 24.61, ["Mega|Fly"] = 100.54, ["Mega|Ride"] = 36.74, ["Mega|Fly|Ride"] = 97.13}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 25.38, ["Mega|Ride"] = 91.86}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 44.63, ["Neon"] = 3.82, ["Neon|Fly"] = 57.78, ["Neon|Ride"] = 77.31, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.69, ["Mega|Ride"] = 80.22}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17301.78, ["Ride"] = 20.77, ["Fly|Ride"] = 23.55, ["Neon"] = 3.82, ["Neon|Fly"] = 28.89, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 36.75, ["Mega|Ride"] = 43.31, ["Mega|Fly|Ride"] = 104.99}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 6.57, ["Ride"] = 28.88, ["Neon"] = 83.93, ["Neon|Ride"] = 174.57, ["Mega"] = 391.13, ["Mega|Ride"] = 452.17, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 19.69, ["Fly|Ride"] = 196.88, ["Neon"] = 48.99, ["Mega"] = 284.47, ["Mega|Ride"] = 340.6, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.1, ["Ride"] = 31.14, ["Fly|Ride"] = 422.03, ["Neon"] = 15.36, ["Neon|Ride"] = 192.53, ["Mega"] = 138.87, ["Mega|Ride"] = 245.65, ["Mega|Fly|Ride"] = 207.17}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.96, ["Fly|Ride"] = 23.63, ["Neon"] = 2.1, ["Neon|Fly"] = 21.34, ["Neon|Ride"] = 10.47, ["Neon|Fly|Ride"] = 23.07, ["Mega"] = 10.49, ["Mega|Fly"] = 22.31, ["Mega|Ride"] = 19.25, ["Mega|Fly|Ride"] = 42}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.1, ["Neon"] = 13.13, ["Neon|Fly"] = 143.33, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 96.26, ["Mega|Ride"] = 92.16}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 31.16, ["Neon|Ride"] = 31.96, ["Neon|Fly|Ride"] = 78.89, ["Mega"] = 11.82, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 201.48}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 55.62, ["Neon"] = 2.63, ["Neon|Fly"] = 42, ["Mega"] = 15.74, ["Mega|Ride"] = 115.5}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 21.4, ["Ride"] = 15.91, ["Fly|Ride"] = 43.32, ["Neon"] = 9.18, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 183.75, ["Mega|Ride"] = 143.32, ["Mega|Fly|Ride"] = 215.77}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 149.43, ["Fly"] = 285.58, ["Ride"] = 249.38, ["Fly|Ride"] = 301.88, ["Neon"] = 727.3, ["Neon|Fly|Ride"] = 922.84, ["Mega"] = 8555.29, ["Mega|Fly|Ride"] = 2906.04}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Neon"] = 10.4, ["Neon|Ride"] = 32.82, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 393.37}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 4.9, ["Fly"] = 103.68, ["Ride"] = 39.38, ["Neon"] = 114.45, ["Neon|Ride"] = 233.18, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 325.5, ["Mega|Ride"] = 307.92, ["Mega|Fly|Ride"] = 461.3}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 11.8, ["Ride"] = 14.84, ["Fly|Ride"] = 35.43, ["Neon"] = 4.66, ["Neon|Fly"] = 17, ["Neon|Ride"] = 28.74, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 52.5, ["Mega|Ride"] = 74.87, ["Mega|Fly|Ride"] = 140.44}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 36.38, ["Ride"] = 26.25, ["Fly|Ride"] = 124.08, ["Neon"] = 10.69, ["Neon|Fly"] = 42.79, ["Neon|Ride"] = 103.52, ["Mega"] = 128.35, ["Mega|Ride"] = 184.48}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.1, ["Fly"] = 22.3, ["Ride"] = 15.91, ["Fly|Ride"] = 36.01, ["Neon"] = 21.36, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 144.38, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 427.77}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.92, ["Ride"] = 27.82, ["Fly|Ride"] = 246.75, ["Neon"] = 26.25, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 635.33, ["Mega"] = 284.5, ["Mega|Ride"] = 348.64, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 15.75, ["Fly|Ride"] = 36.75, ["Neon"] = 24.62, ["Neon|Fly"] = 49.88, ["Neon|Ride"] = 25.99, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 233.63, ["Mega|Ride"] = 362.55, ["Mega|Fly|Ride"] = 190.32}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 70.88, ["Ride"] = 94.14, ["Fly|Ride"] = 133.88, ["Neon"] = 368.82, ["Neon|Fly"] = 393.75, ["Neon|Ride"] = 328.12, ["Neon|Fly|Ride"] = 393.75, ["Mega|Ride"] = 1397.74, ["Mega|Fly|Ride"] = 1281}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 223.12, ["Fly"] = 320.57, ["Ride"] = 196.88, ["Fly|Ride"] = 267.28, ["Neon|Ride"] = 996.82, ["Neon|Fly|Ride"] = 1088.95, ["Mega"] = 10694.1, ["Mega|Fly|Ride"] = 4562.12}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 63, ["Fly"] = 77.02, ["Ride"] = 65.63, ["Fly|Ride"] = 98.44, ["Neon"] = 320.87, ["Neon|Ride"] = 259.88, ["Neon|Fly|Ride"] = 328.13, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 4.87, ["Ride"] = 24.68, ["Fly|Ride"] = 153.51, ["Neon"] = 23.55, ["Neon|Fly"] = 46.16, ["Neon|Ride"] = 84.51, ["Mega"] = 128.07, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 316.98}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 16, ["Ride"] = 25.68, ["Fly|Ride"] = 63, ["Neon"] = 48.82, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 273, ["Mega|Ride"] = 346.5, ["Mega|Fly|Ride"] = 378.35}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 17.04, ["Fly|Ride"] = 128.36, ["Neon"] = 3.91, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 57.78, ["Mega"] = 33.47, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 100.02, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 6.57, ["Fly"] = 28.89, ["Ride"] = 25.68, ["Fly|Ride"] = 307.98, ["Neon"] = 59.06, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 138.44, ["Mega"] = 525, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 864.94}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 28.53, ["Ride"] = 15.73, ["Fly|Ride"] = 39.64, ["Neon"] = 14.43, ["Neon|Ride"] = 28.89, ["Neon|Fly|Ride"] = 52.48, ["Mega"] = 124.69, ["Mega|Ride"] = 135.3, ["Mega|Fly|Ride"] = 177.54}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 328.13, ["Neon"] = 37.46, ["Neon|Ride"] = 92.3, ["Mega"] = 128.63, ["Mega|Ride"] = 215.66}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 27.69, ["Ride"] = 15.73, ["Neon"] = 2.1, ["Neon|Fly"] = 62.3, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 71.35, ["Mega"] = 11.82, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 81.03}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 56.44, ["Ride"] = 20.67, ["Fly|Ride"] = 42.79, ["Neon"] = 12.63, ["Neon|Fly"] = 92.3, ["Neon|Ride"] = 34.72, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 104.13, ["Mega|Fly|Ride"] = 156.19}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 128.36, ["Ride"] = 18.36, ["Neon"] = 30.19, ["Neon|Fly"] = 69.22, ["Neon|Ride"] = 57.78, ["Neon|Fly|Ride"] = 143.33, ["Mega"] = 107.63, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 97.42, ["Fly"] = 142.69, ["Ride"] = 153.57, ["Fly|Ride"] = 258.56, ["Neon"] = 399, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 450.19, ["Mega|Fly|Ride"] = 1835.67}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 7.87, ["Ride"] = 78.45, ["Neon"] = 45.94, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 901.64, ["Mega"] = 281.91, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 479.11}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 20.76, ["Fly|Ride"] = 36.37, ["Neon"] = 26.25, ["Neon|Fly"] = 154.6, ["Neon|Ride"] = 31.48, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 249.9, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 15.75, ["Ride"] = 42.79, ["Fly|Ride"] = 156.19, ["Neon"] = 87.94, ["Neon|Ride"] = 89.86, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 427.77, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.66}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 40.65, ["Fly|Ride"] = 213.92, ["Neon"] = 51.19, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 615.77, ["Mega"] = 272.35, ["Mega|Ride"] = 427.77, ["Mega|Fly|Ride"] = 492.85}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 30.6, ["Fly"] = 28.88, ["Ride"] = 31.48, ["Fly|Ride"] = 52.13, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 181.13, ["Mega"] = 2138.83, ["Mega|Fly|Ride"] = 684.44}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.79, ["Neon"] = 2.1, ["Neon|Ride"] = 38.33, ["Neon|Fly|Ride"] = 153.6, ["Mega"] = 14.44, ["Mega|Fly"] = 154.54, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 170.1}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 2.1, ["Ride"] = 28.71, ["Neon"] = 69.22, ["Mega"] = 157.5, ["Mega|Fly"] = 385.19, ["Mega|Fly|Ride"] = 358.26}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 21.39, ["Fly|Ride"] = 35.43, ["Neon"] = 15.8, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 62.99, ["Mega"] = 104.77, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Fly|Ride"] = 127.3, ["Neon"] = 3.68, ["Neon|Ride"] = 24.62, ["Mega"] = 26.25, ["Mega|Ride"] = 62.88, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 29.95, ["Fly"] = 162.59, ["Ride"] = 114.45, ["Neon"] = 184.94, ["Neon|Fly"] = 571.14, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 734.99, ["Mega|Ride"] = 734.99, ["Mega|Fly|Ride"] = 998.84}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 25.47, ["Fly|Ride"] = 168.93, ["Neon"] = 106.97, ["Mega"] = 190.11, ["Mega|Ride"] = 242.78, ["Mega|Fly|Ride"] = 357.2}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.1, ["Fly"] = 92.11, ["Ride"] = 28.88, ["Fly|Ride"] = 55.62, ["Neon"] = 19.66, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 40.46, ["Neon|Fly|Ride"] = 77.05, ["Mega"] = 220.29, ["Mega|Ride"] = 258.56, ["Mega|Fly|Ride"] = 262.24}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 64.32, ["Fly"] = 433.13, ["Ride"] = 105, ["Fly|Ride"] = 179.7, ["Neon"] = 424.6, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1836.19}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 13.13, ["Ride"] = 53.82, ["Fly|Ride"] = 89.18, ["Neon"] = 70.88, ["Neon|Ride"] = 100.56, ["Neon|Fly|Ride"] = 167.16, ["Mega"] = 279.69, ["Mega|Ride"] = 274.77, ["Mega|Fly|Ride"] = 363.61}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 52.5, ["Ride"] = 105, ["Fly|Ride"] = 264.32, ["Neon"] = 221.03, ["Neon|Ride"] = 256.7, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1998.53, ["Mega|Ride"] = 890.78, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 26.23, ["Ride"] = 49.49, ["Fly|Ride"] = 143.32, ["Neon"] = 70.88, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 108.44, ["Neon|Fly|Ride"] = 333.37, ["Mega"] = 314.99, ["Mega|Ride"] = 299.25, ["Mega|Fly|Ride"] = 446.92}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 3.84, ["Fly"] = 38.99, ["Ride"] = 105, ["Fly|Ride"] = 100.56, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 213.92, ["Mega"] = 1283.3, ["Mega|Ride"] = 1069.42, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 15.72, ["Ride"] = 65.16, ["Fly|Ride"] = 87.94, ["Neon"] = 72.19, ["Neon|Ride"] = 100.95, ["Neon|Fly|Ride"] = 641.73, ["Mega"] = 262.5, ["Mega|Ride"] = 258.57, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 9.17, ["Fly"] = 32.82, ["Ride"] = 43.32, ["Fly|Ride"] = 47.08, ["Neon"] = 54.56, ["Neon|Ride"] = 57.31, ["Neon|Fly|Ride"] = 285.54, ["Mega"] = 229.69, ["Mega|Ride"] = 269.07, ["Mega|Fly|Ride"] = 381.72}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Mega"] = 14.44, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 713.31}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 2.1, ["Ride"] = 23.63, ["Neon"] = 10.7, ["Neon|Ride"] = 57.78, ["Mega"] = 72.19, ["Mega|Ride"] = 156.39, ["Mega|Fly|Ride"] = 285.55}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 2.63, ["Neon"] = 13.13, ["Neon|Ride"] = 295.32, ["Neon|Fly|Ride"] = 200.02, ["Mega"] = 285.51, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.92, ["Ride"] = 143.01, ["Neon"] = 18.38, ["Neon|Ride"] = 78.73, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 108.42, ["Mega|Ride"] = 284.82, ["Mega|Fly|Ride"] = 285.55}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 583.49, ["Ride"] = 561.75, ["Fly|Ride"] = 661.49, ["Neon|Ride"] = 1924.1, ["Neon|Fly|Ride"] = 1391.25, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 8.57, ["Fly"] = 57.22, ["Ride"] = 21, ["Fly|Ride"] = 71.53, ["Neon"] = 30.96, ["Neon|Ride"] = 160.13, ["Mega"] = 222.46, ["Mega|Ride"] = 285.57, ["Mega|Fly|Ride"] = 307.92}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 7.77, ["Fly"] = 70.88, ["Ride"] = 23.08, ["Fly|Ride"] = 71.68, ["Neon"] = 50.27, ["Neon|Fly"] = 315, ["Neon|Ride"] = 80.91, ["Mega"] = 266.28, ["Mega|Ride"] = 221.03, ["Mega|Fly|Ride"] = 327.58}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Ride"] = 15.94, ["Fly|Ride"] = 320.87, ["Neon"] = 18.53, ["Mega"] = 416.73, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 32.1, ["Ride"] = 23.08, ["Fly|Ride"] = 285.58, ["Neon"] = 3.94, ["Neon|Fly"] = 57.78, ["Neon|Ride"] = 26.07, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 64.04, ["Mega|Fly"] = 171.12, ["Mega|Ride"] = 94.48, ["Mega|Fly|Ride"] = 197.33}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.27, ["Neon"] = 2.1, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 17.05, ["Mega|Ride"] = 143.32, ["Mega|Fly|Ride"] = 230.35}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1562.58}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 6.57, ["Ride"] = 57.78, ["Neon"] = 52.5, ["Neon|Ride"] = 53.32, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 449.54, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 517.81}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.63, ["Ride"] = 21.4, ["Neon"] = 7.87, ["Neon|Ride"] = 45.94, ["Mega"] = 36.75, ["Mega|Ride"] = 64.18, ["Mega|Fly|Ride"] = 360.29}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.71, ["Ride"] = 23.63, ["Fly|Ride"] = 424.96, ["Neon"] = 10.5, ["Neon|Fly"] = 42, ["Neon|Ride"] = 31.12, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 110.18, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 204.27}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 406.88, ["Ride"] = 437.07, ["Fly|Ride"] = 483, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 7125.49}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.56, ["Fly"] = 196.88, ["Ride"] = 71.68, ["Neon"] = 32.59, ["Neon|Ride"] = 130.19, ["Mega"] = 211.87, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 427.77}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 57.78, ["Neon"] = 2.1, ["Neon|Ride"] = 28.89, ["Mega"] = 28.28, ["Mega|Fly"] = 189, ["Mega|Ride"] = 97.13, ["Mega|Fly|Ride"] = 228.86}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 196.87, ["Neon"] = 2.1, ["Neon|Ride"] = 65.44, ["Mega"] = 18.38, ["Mega|Ride"] = 102.68, ["Mega|Fly|Ride"] = 313.68}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 6.83, ["Fly"] = 59.92, ["Ride"] = 30.96, ["Fly|Ride"] = 128.36, ["Neon"] = 49.22, ["Neon|Ride"] = 111.24, ["Neon|Fly|Ride"] = 156.71, ["Mega"] = 282.19, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 285.55}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 8.61, ["Neon"] = 52.5, ["Neon|Fly|Ride"] = 855.64, ["Mega"] = 1283.3, ["Mega|Ride"] = 471.62, ["Mega|Fly|Ride"] = 981.1}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 6.57, ["Neon"] = 106.45, ["Mega"] = 582.75, ["Mega|Fly|Ride"] = 922.59}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 48.57, ["Ride"] = 65.63, ["Fly|Ride"] = 183.75, ["Neon"] = 109.15, ["Neon|Ride"] = 92.12, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 571.09, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 639.19}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 334.69, ["Fly|Ride"] = 455.63, ["Neon"] = 1531.8, ["Neon|Ride"] = 1567.52, ["Neon|Fly|Ride"] = 1076.25, ["Mega|Ride"] = 4848.72, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.28, ["Fly"] = 39.35, ["Ride"] = 42, ["Fly|Ride"] = 236.25, ["Neon"] = 57.75, ["Neon|Ride"] = 94.49, ["Neon|Fly|Ride"] = 213.92, ["Mega|Ride"] = 208.69, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.91, ["Ride"] = 57.58, ["Neon|Ride"] = 196.88, ["Mega"] = 1283.3, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 6.57, ["Ride"] = 39.38, ["Fly|Ride"] = 222.48, ["Neon"] = 26.25, ["Neon|Ride"] = 79.16, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 166.66, ["Mega|Ride"] = 200.58, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.16, ["Fly|Ride"] = 71.68, ["Neon"] = 6.27, ["Neon|Fly"] = 66.32, ["Neon|Ride"] = 131.25, ["Mega"] = 32.82, ["Mega|Fly"] = 100.54, ["Mega|Ride"] = 71.67, ["Mega|Fly|Ride"] = 307.92}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 39.38, ["Ride"] = 105, ["Fly|Ride"] = 171.13, ["Neon"] = 242.81, ["Neon|Ride"] = 305.82, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 2493.75, ["Mega|Ride"] = 1127.18, ["Mega|Fly|Ride"] = 1077.12}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Fly|Ride"] = 230.7, ["Neon"] = 7.86, ["Neon|Fly"] = 186.11, ["Neon|Ride"] = 31.71, ["Neon|Fly|Ride"] = 107.63, ["Mega"] = 55.13, ["Mega|Ride"] = 97.13, ["Mega|Fly|Ride"] = 146.68}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 26.23, ["Fly|Ride"] = 143.33, ["Neon"] = 2.1, ["Neon|Ride"] = 36.37, ["Neon|Fly|Ride"] = 143.01, ["Mega"] = 42.79, ["Mega|Fly|Ride"] = 126.2}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 46.15, ["Fly|Ride"] = 262.5, ["Neon"] = 13.12, ["Neon|Ride"] = 57.69, ["Neon|Fly|Ride"] = 472.49, ["Mega"] = 112.09, ["Mega|Ride"] = 194.01, ["Mega|Fly|Ride"] = 213.92}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 74.87, ["Ride"] = 72.19, ["Fly|Ride"] = 154.03, ["Neon"] = 423.29, ["Neon|Fly"] = 427.83, ["Neon|Ride"] = 415.28, ["Neon|Fly|Ride"] = 652.98, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 277.81, ["Ride"] = 315.53, ["Fly|Ride"] = 380.63, ["Neon|Ride"] = 1089.38, ["Neon|Fly|Ride"] = 1172.22, ["Mega"] = 12832.93, ["Mega|Fly|Ride"] = 6304.64}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 2.1, ["Neon"] = 15.74, ["Neon|Ride"] = 105, ["Mega"] = 77.32, ["Mega|Ride"] = 135.26, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Neon"] = 6.41, ["Neon|Ride"] = 85.38, ["Mega"] = 65.63, ["Mega|Ride"] = 65.62, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 5.25, ["Fly"] = 57.78, ["Ride"] = 53.82, ["Fly|Ride"] = 52.5, ["Mega"] = 286.79, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 307.92}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 21.4, ["Fly|Ride"] = 39.38, ["Neon"] = 6.57, ["Neon|Ride"] = 27.28, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 45.89, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 166.84}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 162.59, ["Neon"] = 7.41, ["Mega"] = 34.23, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.32, ["Ride"] = 19.48, ["Fly|Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Ride"] = 28.84, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 28.88, ["Mega|Ride"] = 95.82, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 39.37, ["Ride"] = 17.13, ["Fly|Ride"] = 49.88, ["Neon"] = 24.67, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 94.49, ["Mega"] = 220.28, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 192.51}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 36.74, ["Fly"] = 141.19, ["Ride"] = 54.23, ["Fly|Ride"] = 157.5, ["Neon"] = 136.5, ["Neon|Ride"] = 230.73, ["Mega"] = 456.58, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 57.75, ["Fly"] = 124.08, ["Ride"] = 93.7, ["Fly|Ride"] = 160.46, ["Neon"] = 427.83, ["Neon|Ride"] = 386.42, ["Mega"] = 1691.78, ["Mega|Ride"] = 1394.53, ["Mega|Fly|Ride"] = 1295.44}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 106.97, ["Fly|Ride"] = 131.25, ["Neon"] = 2.63, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 228.37, ["Mega"] = 36.75, ["Mega|Ride"] = 215.24, ["Mega|Fly|Ride"] = 289.83}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 21.46, ["Ride"] = 15.94, ["Fly|Ride"] = 35.43, ["Neon"] = 2.1, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 56.68, ["Mega"] = 26.23, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 51.98, ["Mega|Fly|Ride"] = 171.12}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 6.57, ["Ride"] = 39.38, ["Fly|Ride"] = 1312.5, ["Neon"] = 59.06, ["Neon|Ride"] = 427.83, ["Mega"] = 461.18, ["Mega|Ride"] = 461.05, ["Mega|Fly|Ride"] = 635.92}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 327.29, ["Fly"] = 357.24, ["Ride"] = 289.86, ["Fly|Ride"] = 281.31, ["Neon|Ride"] = 1283.46, ["Neon|Fly|Ride"] = 1426.78, ["Mega|Fly|Ride"] = 6027.87}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 23.63, ["Fly"] = 209.9, ["Ride"] = 48.57, ["Fly|Ride"] = 115.36, ["Neon"] = 135.19, ["Neon|Ride"] = 194.24, ["Neon|Fly|Ride"] = 241.73, ["Mega|Ride"] = 957.13, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Neon"] = 11.79, ["Neon|Ride"] = 30.76, ["Neon|Fly|Ride"] = 88.78, ["Mega"] = 61.69, ["Mega|Ride"] = 86.63, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 212.58, ["Ride"] = 65.63, ["Neon"] = 42.84, ["Neon|Ride"] = 213.92, ["Mega"] = 248.73}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 85.36, ["Fly"] = 256.7, ["Ride"] = 57.78, ["Fly|Ride"] = 55.12, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 247.08, ["Mega"] = 2566.6, ["Mega|Ride"] = 2100, ["Mega|Fly|Ride"] = 777.47}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 87.19, ["Ride"] = 63.6, ["Fly|Ride"] = 111.24, ["Neon"] = 262.5, ["Neon|Ride"] = 427.83, ["Neon|Fly|Ride"] = 363.66, ["Mega"] = 3137.67, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 255.94, ["Fly"] = 509.12, ["Ride"] = 316.13, ["Fly|Ride"] = 571.14, ["Neon"] = 1141.22, ["Neon|Ride"] = 1069.56, ["Neon|Fly|Ride"] = 1022.14, ["Mega"] = 4990.95, ["Mega|Fly|Ride"] = 3989.97}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 10.5, ["Ride"] = 119.44, ["Fly|Ride"] = 65.58, ["Neon"] = 94.49, ["Neon|Ride"] = 143.17, ["Neon|Fly|Ride"] = 143.01, ["Mega"] = 364.88, ["Mega|Ride"] = 431.21, ["Mega|Fly|Ride"] = 387.19}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.81, ["Fly|Ride"] = 62.3, ["Neon"] = 7.86, ["Neon|Fly"] = 71.68, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 143.33, ["Mega"] = 65.63, ["Mega|Ride"] = 91.77, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 29.91, ["Ride"] = 17.26, ["Fly|Ride"] = 83.45, ["Neon"] = 24.93, ["Neon|Ride"] = 38.48, ["Neon|Fly|Ride"] = 118.8, ["Mega"] = 167.21, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 274.77}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 262.5, ["Ride"] = 357.5, ["Fly|Ride"] = 406.03, ["Neon"] = 1312.5, ["Neon|Ride"] = 1400.44, ["Neon|Fly|Ride"] = 1538.82, ["Mega|Fly|Ride"] = 5996.72}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 42.79, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 41.73}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.1, ["Fly"] = 21.32, ["Ride"] = 18.38, ["Fly|Ride"] = 36.92, ["Neon"] = 28.89, ["Neon|Ride"] = 42.79, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 142.93, ["Mega|Ride"] = 307.92, ["Mega|Fly|Ride"] = 229.89}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 15.74, ["Ride"] = 98.58, ["Fly|Ride"] = 285.58, ["Neon"] = 93.19, ["Neon|Ride"] = 134.78, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 542.14, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 556.12}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 65.54, ["Fly"] = 100.56, ["Ride"] = 77.44, ["Fly|Ride"] = 98.76, ["Neon|Ride"] = 461.43, ["Neon|Fly|Ride"] = 380.63, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 24.94, ["Fly"] = 80.69, ["Ride"] = 32.1, ["Fly|Ride"] = 65.16, ["Neon"] = 265.27, ["Neon|Fly"] = 118.73, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 143.3, ["Mega"] = 875.44, ["Mega|Fly|Ride"] = 427.77}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 57.52, ["Neon"] = 2.1, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 36.37, ["Mega"] = 17.07, ["Mega|Ride"] = 85.57, ["Mega|Fly|Ride"] = 449.77}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 23.08, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 28.74, ["Neon|Fly|Ride"] = 66.42, ["Mega"] = 16.06, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 92.28}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 4.3, ["Ride"] = 47.67, ["Fly|Ride"] = 120.75, ["Neon"] = 20.33, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 154.44, ["Mega"] = 127.32, ["Mega|Fly"] = 307.92, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 247.12}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1429.32, ["Ride"] = 1430.63, ["Fly|Ride"] = 1706.25, ["Neon"] = 6845.06, ["Neon|Ride"] = 4491, ["Neon|Fly|Ride"] = 4760.63, ["Mega"] = 18393.85, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 437.07, ["Fly"] = 595.91, ["Ride"] = 526.32, ["Fly|Ride"] = 665.44, ["Neon|Ride"] = 1692.24, ["Neon|Fly|Ride"] = 2887.5, ["Mega"] = 13838.57, ["Mega|Fly|Ride"] = 6825}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 345.19, ["Ride"] = 374.07, ["Fly|Ride"] = 459.38, ["Neon"] = 1067.07, ["Neon|Fly"] = 1443.75, ["Neon|Ride"] = 830.55, ["Neon|Fly|Ride"] = 855.64, ["Mega|Fly|Ride"] = 2585.77}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 288.75, ["Fly"] = 357, ["Ride"] = 327.8, ["Fly|Ride"] = 393.75, ["Neon"] = 603.75, ["Neon|Fly"] = 855.64, ["Neon|Ride"] = 797.13, ["Neon|Fly|Ride"] = 662.81, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 67.4, ["Neon"] = 7.88, ["Neon|Fly"] = 154.6, ["Neon|Ride"] = 21.39, ["Neon|Fly|Ride"] = 57.78, ["Mega"] = 43.32, ["Mega|Ride"] = 100.54, ["Mega|Fly|Ride"] = 129.68}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 160.13, ["Fly"] = 309.15, ["Ride"] = 143.33, ["Fly|Ride"] = 267.75, ["Neon"] = 571.14, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 603.75, ["Mega"] = 3134.45, ["Mega|Ride"] = 8555.29, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Neon"] = 9.18, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 144.4, ["Mega"] = 65.15, ["Mega|Ride"] = 128.35, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 16.06, ["Ride"] = 18.38, ["Fly|Ride"] = 49.14, ["Neon"] = 6.55, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 63.35, ["Mega"] = 143.32, ["Mega|Ride"] = 136.9, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Neon"] = 3.94, ["Neon|Ride"] = 86.63, ["Mega"] = 23.08, ["Mega|Ride"] = 71.51}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 100.67, ["Ride"] = 58.84, ["Fly|Ride"] = 209.99, ["Neon"] = 215.71, ["Neon|Ride"] = 420, ["Mega"] = 2138.83, ["Mega|Ride"] = 775.41, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.5, ["Fly"] = 65.56, ["Ride"] = 26.23, ["Neon"] = 27.57, ["Neon|Fly|Ride"] = 186.11, ["Mega"] = 100.54, ["Mega|Ride"] = 207.48}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 53.82, ["Neon"] = 2.1, ["Neon|Fly"] = 40.65, ["Neon|Ride"] = 31.47, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 19.26, ["Mega|Ride"] = 75.95, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 20.25, ["Fly|Ride"] = 50.12, ["Neon"] = 5.25, ["Neon|Fly"] = 31.16, ["Neon|Ride"] = 23.08, ["Neon|Fly|Ride"] = 69.22, ["Mega"] = 57.75, ["Mega|Fly"] = 105, ["Mega|Ride"] = 99.75, ["Mega|Fly|Ride"] = 174.33}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 4.19, ["Fly"] = 42.79, ["Ride"] = 25.4, ["Fly|Ride"] = 38.99, ["Neon"] = 35.75, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 210, ["Mega|Ride"] = 413.88, ["Mega|Fly|Ride"] = 211.76}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 9.19, ["Ride"] = 52.38, ["Fly|Ride"] = 64.32, ["Neon"] = 112.23, ["Neon|Ride"] = 285.58, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 262.5, ["Mega|Ride"] = 571.09, ["Mega|Fly|Ride"] = 399.97}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 5.76, ["Ride"] = 29.54, ["Fly|Ride"] = 213.92, ["Neon"] = 71.68, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 213.92, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 542.2}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 20.33, ["Fly|Ride"] = 84, ["Neon"] = 2.1, ["Neon|Ride"] = 104.99, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 46.01, ["Mega|Fly"] = 100.54, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 140.44}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 91.86, ["Fly"] = 249.17, ["Ride"] = 124.69, ["Fly|Ride"] = 170.72, ["Neon"] = 877.04, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 7129.77, ["Mega|Fly|Ride"] = 3037.14}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 13.1, ["Ride"] = 14.42, ["Fly|Ride"] = 41.73, ["Neon"] = 3.94, ["Neon|Ride"] = 23.08, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 50.28, ["Mega|Ride"] = 54.45, ["Mega|Fly|Ride"] = 143.32}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 6.57, ["Ride"] = 45.94, ["Neon"] = 76.64, ["Neon|Ride"] = 127.3, ["Neon|Fly|Ride"] = 209.65, ["Mega"] = 252.27, ["Mega|Ride"] = 551.72, ["Mega|Fly|Ride"] = 430.99}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 32.82, ["Ride"] = 57.75, ["Neon"] = 199.5, ["Neon|Ride"] = 354.38, ["Neon|Fly|Ride"] = 422.48, ["Mega"] = 713.31, ["Mega|Ride"] = 682.49, ["Mega|Fly|Ride"] = 832.13}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 196.29, ["Fly"] = 261.84, ["Ride"] = 206.07, ["Fly|Ride"] = 262.5, ["Neon"] = 735, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 851.82, ["Mega|Fly|Ride"] = 2838.23}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["Neon"] = 111.57, ["Mega"] = 287.44, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 1283.3}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 6.57, ["Fly"] = 47.25, ["Ride"] = 53.82, ["Fly|Ride"] = 285.58, ["Neon"] = 111.57, ["Neon|Ride"] = 491.7, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 422.43, ["Mega|Ride"] = 349.72, ["Mega|Fly|Ride"] = 495.15}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 1312.5, ["Fly"] = 1439.82, ["Ride"] = 997.5, ["Fly|Ride"] = 1000.13, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3213, ["Mega|Fly|Ride"] = 11812.5}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 77.27, ["Fly"] = 43.31, ["Ride"] = 21, ["Fly|Ride"] = 51.85, ["Neon"] = 37.37, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 57.69, ["Neon|Fly|Ride"] = 180.55, ["Mega"] = 379.98, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 285.55}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 8.48, ["Fly"] = 14117.92, ["Ride"] = 45.94, ["Neon"] = 33.16, ["Neon|Ride"] = 64.19, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 297.31, ["Mega|Ride"] = 250.25, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 20.31, ["Fly|Ride"] = 769.37, ["Neon"] = 12.85, ["Neon|Ride"] = 42.53, ["Neon|Fly|Ride"] = 255.63, ["Mega"] = 93.19, ["Mega|Ride"] = 116.82, ["Mega|Fly|Ride"] = 280.2}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 17.07, ["Fly"] = 32.82, ["Ride"] = 52.5, ["Fly|Ride"] = 90.55, ["Neon"] = 52.5, ["Neon|Ride"] = 97.12, ["Neon|Fly|Ride"] = 198.18, ["Mega"] = 409.59, ["Mega|Ride"] = 373.56, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 4.47, ["Fly"] = 28.84, ["Ride"] = 23.63, ["Fly|Ride"] = 46.13, ["Neon"] = 30.17, ["Neon|Ride"] = 36.38, ["Neon|Fly|Ride"] = 64.19, ["Mega"] = 184.53, ["Mega|Fly"] = 157.61, ["Mega|Ride"] = 173.28, ["Mega|Fly|Ride"] = 179.61}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.82, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 42.79, ["Mega"] = 74.64, ["Mega|Ride"] = 129.94}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 131.25, ["Ride"] = 189.06, ["Fly|Ride"] = 288.75, ["Neon|Fly"] = 1077.41, ["Neon|Ride"] = 641.73, ["Neon|Fly|Ride"] = 841.75, ["Mega|Fly|Ride"] = 3985.7}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Fly"] = 100.56, ["Ride"] = 32.1, ["Neon"] = 7.39, ["Neon|Ride"] = 31.18, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 62.29, ["Mega|Fly"] = 143.32, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 178.5}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 5.86, ["Fly"] = 42.79, ["Ride"] = 21.4, ["Neon"] = 75.48, ["Neon|Ride"] = 285.28, ["Mega"] = 164.07, ["Mega|Ride"] = 163.7, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.94, ["Fly"] = 64.19, ["Ride"] = 16.95, ["Neon"] = 6.57, ["Neon|Ride"] = 60.98, ["Mega"] = 85.31, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 256.14}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 105, ["Fly"] = 196.81, ["Ride"] = 170.63, ["Fly|Ride"] = 262.5, ["Neon"] = 525, ["Neon|Ride"] = 411.01, ["Neon|Fly|Ride"] = 627.83, ["Mega"] = 1578.94, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1509.38}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 34.13, ["Ride"] = 42.79, ["Fly|Ride"] = 112.68, ["Neon"] = 105, ["Neon|Ride"] = 203.7, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 425.64, ["Mega|Ride"] = 840.57, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 15.75, ["Ride"] = 45.91, ["Neon"] = 105, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 260.98, ["Mega"] = 392.44, ["Mega|Ride"] = 427.77, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 21, ["Neon"] = 3.93, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 34.13, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 52.41, ["Fly"] = 93.65, ["Ride"] = 98.44, ["Fly|Ride"] = 157.5, ["Neon"] = 220.49, ["Neon|Fly"] = 262.79, ["Neon|Ride"] = 281.54, ["Neon|Fly|Ride"] = 320.25, ["Mega"] = 855.54, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Fly"] = 21.4, ["Ride"] = 21.25, ["Neon"] = 6.57, ["Neon|Ride"] = 23.55, ["Neon|Fly|Ride"] = 588, ["Mega"] = 32.82, ["Mega|Ride"] = 98.44}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 10.49, ["Fly"] = 31.14, ["Ride"] = 30.82, ["Fly|Ride"] = 85.57, ["Neon"] = 108.44, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 190.4, ["Mega"] = 285.55, ["Mega|Fly"] = 855.54, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 470.56}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 51.19, ["Ride"] = 79.52, ["Fly|Ride"] = 154.97, ["Neon"] = 293.61, ["Neon|Ride"] = 265.27, ["Neon|Fly|Ride"] = 472.5, ["Mega|Fly|Ride"] = 1254.75}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 42.79, ["Ride"] = 16.06, ["Fly|Ride"] = 32.82, ["Neon"] = 2.63, ["Neon|Fly"] = 25.68, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 44.63, ["Mega"] = 18.38, ["Mega|Ride"] = 27.56, ["Mega|Fly|Ride"] = 72.17}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 4.3, ["Ride"] = 31.49, ["Fly|Ride"] = 1343.98, ["Neon"] = 15.75, ["Neon|Fly"] = 89.25, ["Neon|Ride"] = 89.25, ["Neon|Fly|Ride"] = 134.78, ["Mega"] = 166.79, ["Mega|Ride"] = 196.79, ["Mega|Fly|Ride"] = 246.63}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 15.73, ["Ride"] = 42.79, ["Fly|Ride"] = 79.46, ["Neon"] = 85.32, ["Neon|Ride"] = 213.92, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 490.35, ["Mega|Ride"] = 402.73, ["Mega|Fly|Ride"] = 571.09}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 21.39, ["Fly|Ride"] = 213.92, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 143.33, ["Mega"] = 15.74, ["Mega|Ride"] = 59.91, ["Mega|Fly|Ride"] = 469.23}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.5, ["Fly"] = 210, ["Ride"] = 18.38, ["Fly|Ride"] = 124.69, ["Neon"] = 26.25, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 210, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 307.92, ["Mega|Fly|Ride"] = 322.88}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 16.06, ["Ride"] = 16.14, ["Fly|Ride"] = 107.63, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 425.64, ["Mega|Fly|Ride"] = 427.77}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.1, ["Ride"] = 27.69, ["Fly|Ride"] = 77.7, ["Neon"] = 20.67, ["Neon|Ride"] = 39.48, ["Mega"] = 124.1, ["Mega|Ride"] = 154.54, ["Mega|Fly|Ride"] = 242.1}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 12.79, ["Fly"] = 2139.1, ["Ride"] = 104.99, ["Fly|Ride"] = 282.37, ["Neon"] = 52.5, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 713.3, ["Mega"] = 293.04, ["Mega|Ride"] = 652.98, ["Mega|Fly|Ride"] = 401.04}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 145.68, ["Fly|Ride"] = 143.32, ["Neon"] = 6.57, ["Mega"] = 65.63, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Neon"] = 3.94, ["Neon|Ride"] = 106.97, ["Neon|Fly|Ride"] = 692.13, ["Mega"] = 28.88, ["Mega|Fly|Ride"] = 539}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 14.7}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 84.5, ["Fly"] = 102.38, ["Ride"] = 70.3, ["Fly|Ride"] = 118.12, ["Neon"] = 393.75, ["Neon|Ride"] = 284.51, ["Neon|Fly|Ride"] = 1069.56, ["Mega|Ride"] = 1141.07, ["Mega|Fly|Ride"] = 841.63}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.44, ["Neon"] = 2.1, ["Neon|Ride"] = 52.5, ["Mega"] = 17.31, ["Mega|Ride"] = 8840.82, ["Mega|Fly|Ride"] = 184.53}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 535.5, ["Ride"] = 659.78, ["Fly|Ride"] = 798.96, ["Neon"] = 4277.1, ["Neon|Ride"] = 2307.08, ["Mega"] = 17110.56, ["Mega|Fly|Ride"] = 8481.51}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 6.43, ["Fly"] = 53.49, ["Ride"] = 26.25, ["Fly|Ride"] = 65.62, ["Neon|Ride"] = 105.89, ["Mega|Fly|Ride"] = 565.04}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 21, ["Fly|Ride"] = 42.55, ["Neon"] = 20.33, ["Neon|Ride"] = 36.74, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 125.99, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 307.92}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 21.4, ["Ride"] = 42.71, ["Fly|Ride"] = 106.32, ["Neon"] = 65.63, ["Neon|Ride"] = 276.94, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 713.31, ["Mega|Ride"] = 404.25, ["Mega|Fly|Ride"] = 452.82}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 6.57, ["Ride"] = 23.08, ["Fly|Ride"] = 196.88, ["Neon"] = 17.31, ["Mega"] = 128.35, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 9.18, ["Ride"] = 72.19, ["Fly|Ride"] = 285.58, ["Neon"] = 74.53, ["Neon|Fly"] = 28380.22, ["Neon|Ride"] = 118.73, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 413.79, ["Mega|Ride"] = 475.9, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.93, ["Fly"] = 105, ["Ride"] = 23.07, ["Fly|Ride"] = 83.44, ["Neon"] = 15.75, ["Neon|Fly"] = 46.16, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 184.57, ["Mega"] = 196.88, ["Mega|Fly"] = 425.64, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 245.44}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Ride"] = 13.12, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 16.06, ["Neon|Fly|Ride"] = 34.13, ["Mega"] = 11.68, ["Mega|Fly"] = 61.92, ["Mega|Ride"] = 42.71, ["Mega|Fly|Ride"] = 75.95}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 3.93, ["Ride"] = 26.25, ["Fly|Ride"] = 94.5, ["Neon"] = 55.13, ["Neon|Fly"] = 385.3, ["Neon|Ride"] = 89.86, ["Neon|Fly|Ride"] = 230.73, ["Mega"] = 147.59, ["Mega|Ride"] = 149.43, ["Mega|Fly|Ride"] = 183.74}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 261.19, ["Fly"] = 381.81, ["Ride"] = 315, ["Fly|Ride"] = 485.63, ["Neon"] = 1161.67, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1050, ["Mega|Fly|Ride"] = 3913.23}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 114, ["Ride"] = 153.28, ["Fly|Ride"] = 590.63, ["Neon"] = 487.73, ["Neon|Ride"] = 320.87, ["Neon|Fly|Ride"] = 446.25, ["Mega"] = 4277.65, ["Mega|Ride"] = 2029.76, ["Mega|Fly|Ride"] = 1720.25}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.03, ["Ride"] = 17.07, ["Fly|Ride"] = 39.37, ["Neon"] = 9.19, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega|Fly"] = 212.83, ["Mega|Ride"] = 154.54, ["Mega|Fly|Ride"] = 158.29}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 17.31, ["Ride"] = 13.64, ["Fly|Ride"] = 31.44, ["Neon"] = 5.4, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 62.05, ["Mega"] = 99.75, ["Mega|Fly"] = 135.83, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 4.64, ["Ride"] = 21.19, ["Fly|Ride"] = 98.44, ["Neon"] = 39.38, ["Mega"] = 1141.07}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 240.19, ["Fly"] = 299.92, ["Ride"] = 249.38, ["Fly|Ride"] = 332.07, ["Neon|Ride"] = 2445.5, ["Neon|Fly|Ride"] = 1390.41, ["Mega|Fly|Ride"] = 4087.3}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 18.17, ["Ride"] = 15.74, ["Fly|Ride"] = 38.25, ["Neon"] = 19.27, ["Neon|Fly"] = 154.6, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 59.06, ["Mega"] = 105, ["Mega|Ride"] = 143.01, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 4.39, ["Fly|Ride"] = 213.92, ["Neon"] = 23.08, ["Neon|Ride"] = 30.19, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 207.31}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.86, ["Neon"] = 4.97, ["Neon|Ride"] = 60.38, ["Mega"] = 30.19, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 181.81}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 13.11, ["Fly"] = 59.01, ["Ride"] = 22.29, ["Fly|Ride"] = 143, ["Neon"] = 111.57, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 741.57, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 418.27}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 45.94, ["Ride"] = 78.75, ["Fly|Ride"] = 212.62, ["Neon"] = 160.39, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 319.13, ["Mega"] = 615.83, ["Mega|Fly"] = 2245.78, ["Mega|Ride"] = 639.53, ["Mega|Fly|Ride"] = 546}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 24.94, ["Fly"] = 91.88, ["Ride"] = 59.07, ["Fly|Ride"] = 78.75, ["Neon"] = 147.54, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 209.65, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 945, ["Mega|Fly|Ride"] = 957.13}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 16.27, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 14.42, ["Mega|Ride"] = 33.66, ["Mega|Fly|Ride"] = 230.66}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 168, ["Fly"] = 431.4, ["Ride"] = 240.66, ["Fly|Ride"] = 216.57, ["Neon"] = 656.25, ["Neon|Ride"] = 838.06, ["Neon|Fly|Ride"] = 699.49, ["Mega|Fly|Ride"] = 3383.55}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 20.08, ["Fly"] = 210, ["Ride"] = 230.7, ["Fly|Ride"] = 105.9, ["Neon"] = 78.75, ["Neon|Ride"] = 108.44, ["Neon|Fly|Ride"] = 152.28, ["Mega"] = 712.24, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 534.72}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 21.4, ["Fly|Ride"] = 59.07, ["Neon"] = 5.25, ["Mega"] = 53.47, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 128.35, ["Mega|Fly|Ride"] = 143.32}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 42, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 70.18, ["Mega"] = 15.73, ["Mega|Fly"] = 113.37, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 122.14}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 141.91, ["Neon"] = 13.13, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 70.35, ["Mega|Ride"] = 100.43, ["Mega|Fly|Ride"] = 184.53}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 12.58, ["Fly"] = 65.63, ["Ride"] = 27.57, ["Fly|Ride"] = 65.58, ["Neon"] = 42.16, ["Neon|Ride"] = 57.74, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 320.84, ["Mega|Ride"] = 318.94, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.57, ["Neon"] = 28.88, ["Neon|Ride"] = 84, ["Mega"] = 275.63, ["Mega|Ride"] = 195.72, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 36.75, ["Mega"] = 23.63, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 196.76}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 5.24, ["Ride"] = 28.7, ["Fly|Ride"] = 95.81, ["Neon"] = 21, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 144.37, ["Mega"] = 122.99, ["Mega|Ride"] = 103.67, ["Mega|Fly|Ride"] = 212.3}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Fly"] = 42.79, ["Ride"] = 210, ["Neon"] = 3.56, ["Neon|Ride"] = 53.8, ["Mega"] = 31.5, ["Mega|Fly"] = 39.38, ["Mega|Ride"] = 50.92, ["Mega|Fly|Ride"] = 615.83}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 16.05, ["Ride"] = 21, ["Fly|Ride"] = 131.25, ["Neon"] = 5.25, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 81.21, ["Mega"] = 59.9, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 139.28}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1229.13, ["Ride"] = 1302, ["Fly|Ride"] = 1312.5, ["Neon"] = 4725, ["Neon|Ride"] = 5116.69, ["Neon|Fly|Ride"] = 5094.31, ["Mega|Fly|Ride"] = 17593.94}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 17.05, ["Ride"] = 15.74, ["Fly|Ride"] = 36.75, ["Neon"] = 23.49, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 41.73, ["Neon|Fly|Ride"] = 68.8, ["Mega"] = 154.54, ["Mega|Fly|Ride"] = 156.19}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 84.48, ["Neon"] = 8.55, ["Neon|Ride"] = 118.13, ["Mega"] = 128472.41, ["Mega|Fly"] = 315, ["Mega|Ride"] = 131.24}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 11.55, ["Fly"] = 26.92, ["Ride"] = 18.38, ["Fly|Ride"] = 57.75, ["Neon"] = 32.82, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 100.02, ["Mega|Ride"] = 438.23, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 21.4, ["Ride"] = 14.43, ["Fly|Ride"] = 31.49, ["Neon"] = 5.46, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 76.13, ["Mega|Ride"] = 76.85, ["Mega|Fly|Ride"] = 186.78}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 100.3, ["Ride"] = 121.94, ["Neon"] = 425.25, ["Neon|Ride"] = 427.83, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 5.52, ["Neon|Ride"] = 70.59, ["Neon|Fly|Ride"] = 70.6, ["Mega"] = 45.94, ["Mega|Ride"] = 112.88, ["Mega|Fly|Ride"] = 230.69}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 3.82, ["Fly"] = 72.7, ["Ride"] = 33.15, ["Fly|Ride"] = 92.29, ["Neon"] = 10.5, ["Neon|Ride"] = 38.06, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 77.41, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 131.24, ["Fly|Ride"] = 65.63, ["Neon"] = 16.78, ["Neon|Fly"] = 62.3, ["Neon|Fly|Ride"] = 105.9, ["Mega"] = 97.33, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 23.36, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 25.35, ["Neon|Fly|Ride"] = 61.78, ["Mega"] = 31.49, ["Mega|Fly"] = 427.77, ["Mega|Ride"] = 57.77, ["Mega|Fly|Ride"] = 281.54}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 17.85, ["Fly"] = 26.25, ["Ride"] = 21, ["Fly|Ride"] = 54.56, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 93.49, ["Mega|Ride"] = 307.92, ["Mega|Fly|Ride"] = 383.1}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 960.75, ["Ride"] = 945, ["Fly|Ride"] = 997.5, ["Neon"] = 1997.91, ["Neon|Ride"] = 1771.88, ["Neon|Fly|Ride"] = 3138.03, ["Mega"] = 6359.79, ["Mega|Ride"] = 7350, ["Mega|Fly|Ride"] = 5250}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 16.86, ["Ride"] = 16.94, ["Fly|Ride"] = 42.79, ["Neon"] = 3.93, ["Neon|Fly"] = 37.46, ["Neon|Ride"] = 21.4, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 83.43, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.23, ["Ride"] = 85.57, ["Fly|Ride"] = 124.69, ["Neon"] = 114.45, ["Neon|Fly"] = 308.01, ["Neon|Ride"] = 231, ["Neon|Fly|Ride"] = 427.83, ["Mega"] = 1854.37, ["Mega|Ride"] = 357, ["Mega|Fly|Ride"] = 538.57}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 45.93, ["Fly"] = 96.27, ["Ride"] = 64.18, ["Fly|Ride"] = 135.19, ["Neon"] = 258.85, ["Neon|Ride"] = 461.43, ["Neon|Fly|Ride"] = 355.1, ["Mega"] = 2922.26, ["Mega|Fly|Ride"] = 1544.82}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 55.11, ["Fly"] = 100.32, ["Ride"] = 95.82, ["Fly|Ride"] = 213.92, ["Neon"] = 157.5, ["Neon|Ride"] = 177.56, ["Neon|Fly|Ride"] = 711.37, ["Mega"] = 704.75, ["Mega|Ride"] = 603.75, ["Mega|Fly|Ride"] = 727.96}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 12.79, ["Ride"] = 28.88, ["Fly|Ride"] = 128.07, ["Neon"] = 46.24, ["Neon|Ride"] = 63.68, ["Neon|Fly|Ride"] = 134.78, ["Mega"] = 261.79, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 380.72}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 77.02, ["Ride"] = 459.38, ["Neon"] = 99.22, ["Neon|Ride"] = 100.09, ["Neon|Fly|Ride"] = 461.43, ["Mega"] = 210, ["Mega|Ride"] = 338.63, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 42, ["Ride"] = 542.28, ["Neon"] = 98.44, ["Neon|Ride"] = 357.24, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 605.73, ["Mega|Ride"] = 571.09, ["Mega|Fly|Ride"] = 659.54}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 14.44}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 3.82, ["Ride"] = 23.55, ["Fly|Ride"] = 64.98, ["Neon"] = 32.82, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 413.93, ["Mega"] = 186.1, ["Mega|Ride"] = 194.45, ["Mega|Fly|Ride"] = 236.02}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 3.94, ["Neon"] = 35.78, ["Neon|Ride"] = 46.16, ["Mega"] = 284.47}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 36.71, ["Fly"] = 285.58, ["Ride"] = 39.35, ["Fly|Ride"] = 94.86, ["Neon"] = 150.84, ["Neon|Ride"] = 127.45, ["Neon|Fly|Ride"] = 126, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 17.31, ["Fly|Ride"] = 30.45, ["Neon"] = 14.27, ["Neon|Fly"] = 37.43, ["Neon|Ride"] = 31.03, ["Neon|Fly|Ride"] = 93.19, ["Mega"] = 170.69, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 2.1, ["Fly"] = 213.92, ["Ride"] = 25.99, ["Fly|Ride"] = 77.26, ["Neon"] = 19.06, ["Neon|Ride"] = 38.79, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 116.87, ["Mega|Ride"] = 184.53, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 4.46, ["Neon|Ride"] = 57.78, ["Mega"] = 28.88}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 47.23, ["Ride"] = 57.78, ["Fly|Ride"] = 123.36, ["Neon"] = 144.38, ["Neon|Ride"] = 166.86, ["Neon|Fly|Ride"] = 228.89, ["Mega"] = 576.19, ["Mega|Ride"] = 769.21, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 131.24, ["Ride"] = 24.94, ["Neon"] = 15.75, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 72.19, ["Mega"] = 69.21}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 3.92, ["Ride"] = 78.75, ["Fly|Ride"] = 36.75, ["Neon"] = 57.78, ["Neon|Ride"] = 178.62, ["Neon|Fly|Ride"] = 299.49, ["Mega"] = 297.31, ["Mega|Ride"] = 452.82, ["Mega|Fly|Ride"] = 318.94}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 17.31, ["Fly|Ride"] = 50.28, ["Neon"] = 10.5, ["Neon|Ride"] = 39.24, ["Neon|Fly|Ride"] = 113.38, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 23.39, ["Fly|Ride"] = 115.36, ["Neon"] = 59.07, ["Neon|Ride"] = 427.83, ["Neon|Fly|Ride"] = 260.71, ["Mega"] = 171.12, ["Mega|Ride"] = 738.07, ["Mega|Fly|Ride"] = 357.2}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 3.94, ["Neon"] = 23.63, ["Neon|Ride"] = 110.44, ["Mega"] = 105, ["Mega|Ride"] = 230.66}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 25.71, ["Ride"] = 100.52, ["Fly|Ride"] = 285.58, ["Neon"] = 144.38, ["Neon|Ride"] = 170.73, ["Mega"] = 571.09, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 794.07}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 23.63, ["Fly"] = 51.35, ["Ride"] = 85.57, ["Neon"] = 100.56, ["Neon|Ride"] = 186.11, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 284.47, ["Mega|Ride"] = 571.09, ["Mega|Fly|Ride"] = 770}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 7.76, ["Ride"] = 65.62, ["Neon"] = 68.46, ["Mega"] = 571.09, ["Mega|Ride"] = 451.7, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 30.74, ["Ride"] = 143.33, ["Fly|Ride"] = 246.86, ["Neon"] = 131.92, ["Neon|Ride"] = 855.64, ["Mega"] = 443.49, ["Mega|Ride"] = 534.72, ["Mega|Fly|Ride"] = 670.53}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 5.25, ["Ride"] = 128.36, ["Neon"] = 23.55, ["Neon|Fly|Ride"] = 108.44, ["Mega"] = 170.63, ["Mega|Ride"] = 340.22}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 17.07, ["Fly|Ride"] = 38.99, ["Neon"] = 5.18, ["Neon|Fly"] = 37.17, ["Neon|Ride"] = 28.89, ["Neon|Fly|Ride"] = 137.81, ["Mega"] = 34.13, ["Mega|Ride"] = 61.62, ["Mega|Fly|Ride"] = 259.23}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 3.92, ["Ride"] = 27.57, ["Neon"] = 14.42, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 308.01, ["Mega"] = 94.5, ["Mega|Ride"] = 130.15, ["Mega|Fly|Ride"] = 213.89}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.89, ["Ride"] = 30.19, ["Fly|Ride"] = 69.57, ["Neon"] = 3.93, ["Neon|Ride"] = 20.79, ["Neon|Fly|Ride"] = 105, ["Mega"] = 45.81, ["Mega|Ride"] = 79.15, ["Mega|Fly|Ride"] = 143.32}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Fly"] = 106.97, ["Ride"] = 57.78, ["Fly|Ride"] = 118.13, ["Neon"] = 14.43, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 143.33, ["Mega"] = 242.82, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 297.21}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 2.1, ["Fly"] = 57.78, ["Ride"] = 28.89, ["Fly|Ride"] = 534.79, ["Neon"] = 21.4, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 162.59, ["Mega"] = 461.3, ["Mega|Ride"] = 427.77, ["Mega|Fly|Ride"] = 328.33}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.1, ["Ride"] = 23.55, ["Neon"] = 36.75, ["Neon|Fly"] = 57.75, ["Neon|Ride"] = 49.87, ["Neon|Fly|Ride"] = 78.75, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 386.54}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Ride"] = 20.77, ["Fly|Ride"] = 80.93, ["Neon"] = 15.74, ["Neon|Ride"] = 27.82, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 131.25, ["Mega|Ride"] = 571.09, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.93, ["Ride"] = 55.89, ["Neon"] = 9.18, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 98.67, ["Mega|Fly"] = 357.2, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 222.92}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 5.71, ["Ride"] = 26.25, ["Fly|Ride"] = 525, ["Neon"] = 61.69, ["Neon|Ride"] = 136.91, ["Neon|Fly|Ride"] = 284.82, ["Mega"] = 288.75, ["Mega|Ride"] = 337.32, ["Mega|Fly|Ride"] = 458.07}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 52.5, ["Fly"] = 128.36, ["Ride"] = 78.75, ["Fly|Ride"] = 139.13, ["Neon"] = 208.63, ["Neon|Ride"] = 213.94, ["Neon|Fly|Ride"] = 328.36, ["Mega"] = 1054.46, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 982.57}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 42.79, ["Fly|Ride"] = 57.78, ["Neon"] = 2.1, ["Neon|Ride"] = 31.49, ["Mega"] = 19.69, ["Mega|Ride"] = 71.14, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 30.19, ["Neon"] = 70.46, ["Mega"] = 357.2, ["Mega|Ride"] = 454.13, ["Mega|Fly|Ride"] = 1269.4}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 36.74, ["Ride"] = 82.9, ["Fly|Ride"] = 265.97, ["Neon"] = 247.1, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 320.87, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 1122.9, ["Mega|Fly|Ride"] = 1128.32}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 7.88, ["Fly"] = 190.32, ["Ride"] = 57.06, ["Fly|Ride"] = 89.25, ["Neon"] = 52.5, ["Neon|Ride"] = 91.69, ["Neon|Fly|Ride"] = 298.41, ["Mega"] = 198.92, ["Mega|Ride"] = 190.62, ["Mega|Fly|Ride"] = 299.44}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 57.78, ["Neon"] = 2.63, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 55.62, ["Mega"] = 20.97, ["Mega|Fly"] = 37.44, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 16.74, ["Fly|Ride"] = 48.98, ["Neon"] = 15.74, ["Neon|Fly"] = 71.51, ["Neon|Ride"] = 24.93, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 301.6, ["Mega|Fly"] = 208.55, ["Mega|Ride"] = 143.32, ["Mega|Fly|Ride"] = 164.06}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 17.07, ["Fly|Ride"] = 45.94, ["Neon"] = 2.1, ["Neon|Fly"] = 92.3, ["Neon|Ride"] = 16.06, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 27.82, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 143.32}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 24.94, ["Fly|Ride"] = 65.63, ["Neon"] = 2.63, ["Neon|Ride"] = 28.89, ["Neon|Fly|Ride"] = 92.3, ["Mega"] = 31.03, ["Mega|Fly"] = 168, ["Mega|Ride"] = 67.38, ["Mega|Fly|Ride"] = 170.07}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.79, ["Neon"] = 2.1, ["Neon|Ride"] = 54.56, ["Mega"] = 15.74, ["Mega|Fly|Ride"] = 571.09}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 6.55, ["Ride"] = 157.5, ["Fly|Ride"] = 363.66, ["Neon"] = 39.38, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 641.73, ["Mega"] = 285.55, ["Mega|Fly|Ride"] = 823.6}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 6.56, ["Ride"] = 30.97, ["Fly|Ride"] = 155.73, ["Neon"] = 56.37, ["Neon|Ride"] = 200.73, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 345.85, ["Mega|Ride"] = 427.77, ["Mega|Fly|Ride"] = 333.66}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 6.13, ["Fly"] = 27.57, ["Ride"] = 21, ["Fly|Ride"] = 56.44, ["Neon"] = 37.46, ["Neon|Ride"] = 42.73, ["Neon|Fly|Ride"] = 91.8, ["Mega|Ride"] = 385.01, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 101.55, ["Ride"] = 160.13, ["Fly|Ride"] = 196.87, ["Neon"] = 285.58, ["Neon|Ride"] = 888.57, ["Mega"] = 1909.69, ["Mega|Ride"] = 1023.75, ["Mega|Fly|Ride"] = 1604.12}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 183.75, ["Ride"] = 34.25, ["Fly|Ride"] = 151.12, ["Neon"] = 154.59, ["Mega"] = 460.04, ["Mega|Fly"] = 656.63, ["Mega|Ride"] = 566.35}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 24.29, ["Ride"] = 16.06, ["Fly|Ride"] = 57.18, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 28.51, ["Neon|Fly|Ride"] = 53.76, ["Mega"] = 36.38, ["Mega|Ride"] = 100.54}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 17.31, ["Ride"] = 15.74, ["Fly|Ride"] = 37.46, ["Neon"] = 3.73, ["Neon|Fly"] = 23.35, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 48.57, ["Mega"] = 31.49, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 87.94}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 443.2, ["Ride"] = 393.74, ["Fly|Ride"] = 433.13, ["Neon|Ride"] = 1961.54, ["Neon|Fly|Ride"] = 1780.14, ["Mega|Fly|Ride"] = 6987.53}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 7.86, ["Ride"] = 78.75, ["Fly|Ride"] = 262.5, ["Neon"] = 32.8, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 154.51, ["Mega"] = 281.27, ["Mega|Ride"] = 302.66, ["Mega|Fly|Ride"] = 449.22}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.79, ["Fly|Ride"] = 52.5, ["Neon"] = 6.95, ["Neon|Fly"] = 143.33, ["Neon|Ride"] = 16.06, ["Neon|Fly|Ride"] = 142.22, ["Mega"] = 40.3, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 111.23}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 69.57, ["Ride"] = 114.96, ["Fly|Ride"] = 534.79, ["Neon"] = 210, ["Neon|Ride"] = 229.69, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 787.5, ["Mega|Ride"] = 818, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 21.1, ["Ride"] = 17.78, ["Fly|Ride"] = 39.38, ["Neon"] = 7.86, ["Neon|Fly"] = 66.26, ["Neon|Ride"] = 24.2, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 106.73, ["Mega|Ride"] = 115.03, ["Mega|Fly|Ride"] = 196.67}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 28.85, ["Fly|Ride"] = 154.59, ["Neon"] = 2.1, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 154.75, ["Mega"] = 17.05, ["Mega|Ride"] = 75.45, ["Mega|Fly|Ride"] = 185.49}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 45.94, ["Ride"] = 74.82, ["Fly|Ride"] = 114.43, ["Neon"] = 198.93, ["Neon|Ride"] = 85.57, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 730.43, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 57.78, ["Neon"] = 3.94, ["Neon|Ride"] = 142.85, ["Mega"] = 49.88, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 261.18}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 37.94, ["Ride"] = 57.26, ["Fly|Ride"] = 99.75, ["Neon"] = 285.58, ["Neon|Ride"] = 200.02, ["Mega|Ride"] = 1711.07, ["Mega|Fly|Ride"] = 961.41}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.63, ["Ride"] = 52.5, ["Neon"] = 38.15, ["Neon|Ride"] = 70.88, ["Mega"] = 193.6, ["Mega|Ride"] = 182.26, ["Mega|Fly|Ride"] = 320.84}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.63, ["Ride"] = 20.33, ["Neon"] = 6.57, ["Neon|Ride"] = 127.3, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 445.82}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 26.25, ["Ride"] = 39.38, ["Fly|Ride"] = 285.55, ["Neon"] = 183.42, ["Neon|Ride"] = 258.85, ["Mega|Ride"] = 2598.75, ["Mega|Fly|Ride"] = 670.53}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 106.97, ["Ride"] = 26.25, ["Fly|Ride"] = 239.38, ["Neon"] = 2.63, ["Neon|Ride"] = 37.46, ["Neon|Fly|Ride"] = 168, ["Mega"] = 52.5, ["Mega|Ride"] = 81.84, ["Mega|Fly|Ride"] = 137.29}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 19.27, ["Ride"] = 23.63, ["Fly|Ride"] = 101.62, ["Neon"] = 13.13, ["Neon|Ride"] = 64.19, ["Neon|Fly|Ride"] = 427.83, ["Mega"] = 304.47}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 7.88, ["Ride"] = 25.51, ["Fly|Ride"] = 72.75, ["Neon"] = 21.39, ["Neon|Ride"] = 64.98, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 254.49, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 401.35}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 9.19, ["Fly"] = 71.68, ["Ride"] = 32.81, ["Fly|Ride"] = 99.74, ["Neon"] = 65.63, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 65.61, ["Neon|Fly|Ride"] = 94.61, ["Mega"] = 321.57, ["Mega|Fly"] = 213.89, ["Mega|Ride"] = 350.78, ["Mega|Fly|Ride"] = 385.01}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 43.32, ["Fly"] = 42.79, ["Ride"] = 32.82, ["Fly|Ride"] = 55.12, ["Neon"] = 103.69, ["Neon|Ride"] = 102.69, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 423.5, ["Mega|Ride"] = 427.77, ["Mega|Fly|Ride"] = 529.37}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 52.5, ["Ride"] = 106.97, ["Fly|Ride"] = 158.31, ["Neon"] = 294, ["Neon|Ride"] = 288.73, ["Neon|Fly|Ride"] = 427.83, ["Mega"] = 1023.75, ["Mega|Ride"] = 1019.12, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.1, ["Ride"] = 49.22, ["Fly|Ride"] = 262.5, ["Neon"] = 9.19, ["Neon|Fly"] = 57.78, ["Neon|Ride"] = 64.19, ["Neon|Fly|Ride"] = 319.38, ["Mega"] = 77.32, ["Mega|Ride"] = 116.6, ["Mega|Fly|Ride"] = 272.34}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.92, ["Ride"] = 21.36, ["Fly|Ride"] = 65.63, ["Neon"] = 15.74, ["Neon|Ride"] = 80.24, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 144.38, ["Mega|Fly"] = 285.55, ["Mega|Ride"] = 162.84, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 9.11, ["Fly"] = 71.5, ["Ride"] = 54.23, ["Fly|Ride"] = 1426.78, ["Neon"] = 36.75, ["Neon|Ride"] = 67.18, ["Neon|Fly|Ride"] = 640.34, ["Mega|Ride"] = 404.25, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.75, ["Fly|Ride"] = 100.56, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.99, ["Neon|Fly|Ride"] = 41.22, ["Mega"] = 10.4, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 80.73}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 62.99, ["Ride"] = 104.84, ["Fly|Ride"] = 293.5, ["Neon"] = 235.67, ["Neon|Fly"] = 2424.65, ["Neon|Ride"] = 216.57, ["Neon|Fly|Ride"] = 420, ["Mega"] = 897.25, ["Mega|Ride"] = 708.75, ["Mega|Fly|Ride"] = 937.73}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 72.19, ["Neon"] = 3.92, ["Neon|Ride"] = 51.35, ["Mega"] = 45.94, ["Mega|Ride"] = 141.18, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.61, ["Fly"] = 28.49, ["Ride"] = 13.13, ["Fly|Ride"] = 64.19, ["Neon"] = 15.74, ["Neon|Ride"] = 62.13, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 157.5, ["Mega|Ride"] = 413.93, ["Mega|Fly|Ride"] = 407.54}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 85.32, ["Ride"] = 138.36, ["Fly|Ride"] = 269.54, ["Neon"] = 223.13, ["Neon|Ride"] = 315.24, ["Neon|Fly|Ride"] = 459.52, ["Mega"] = 1246.88, ["Mega|Ride"] = 903, ["Mega|Fly|Ride"] = 1063.13}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 36.74, ["Neon"] = 9.19, ["Neon|Ride"] = 1417.21, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 48.51, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 10.03}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 59.92, ["Ride"] = 47.6, ["Fly|Ride"] = 262.47, ["Neon"] = 5.23, ["Neon|Ride"] = 42.79, ["Neon|Fly|Ride"] = 328.12, ["Mega"] = 31.48, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 282.34}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 141.75, ["Ride"] = 144.38, ["Fly|Ride"] = 461.4, ["Neon"] = 742.27, ["Neon|Ride"] = 786.19, ["Neon|Fly|Ride"] = 723.14, ["Mega|Ride"] = 2375.63, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.68, ["Ride"] = 52.5, ["Neon"] = 18.35, ["Neon|Ride"] = 61.64, ["Mega"] = 143.32, ["Mega|Ride"] = 157.5}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.63, ["Ride"] = 23.08, ["Neon"] = 6.39, ["Neon|Ride"] = 23.41, ["Neon|Fly|Ride"] = 89.86, ["Mega"] = 32.82, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 211.76}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 4.13, ["Ride"] = 26.25, ["Neon"] = 36.75, ["Neon|Ride"] = 53.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 318.94, ["Mega|Ride"] = 320.84, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 10.16, ["Fly"] = 75.77, ["Ride"] = 23.08, ["Neon"] = 32.96, ["Neon|Ride"] = 92, ["Neon|Fly|Ride"] = 123.44, ["Mega"] = 262.5, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 26.25, ["Ride"] = 53.81, ["Fly|Ride"] = 100.56, ["Neon"] = 131.25, ["Neon|Ride"] = 213.94, ["Neon|Fly|Ride"] = 164.07, ["Mega"] = 461.03, ["Mega|Ride"] = 418.94, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 122.05, ["Fly"] = 341.24, ["Ride"] = 131.25, ["Fly|Ride"] = 204.75, ["Neon"] = 599.85, ["Neon|Ride"] = 571.14, ["Neon|Fly|Ride"] = 623.44, ["Mega|Ride"] = 2566.6, ["Mega|Fly|Ride"] = 2321.92}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 5.25, ["Fly"] = 19.69, ["Ride"] = 19.24, ["Fly|Ride"] = 39.34, ["Neon"] = 28.88, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 86.56, ["Mega"] = 299.44, ["Mega|Ride"] = 299.44, ["Mega|Fly|Ride"] = 281.7}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 3.94, ["Ride"] = 57.78, ["Neon"] = 13.11, ["Neon|Ride"] = 41.54, ["Mega"] = 285.55, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 461.99}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 6.56, ["Fly"] = 218.02, ["Ride"] = 108.42, ["Fly|Ride"] = 213.92, ["Neon"] = 76.13, ["Neon|Ride"] = 106.97, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 420, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 41.77, ["Fly"] = 52.5, ["Ride"] = 68.31, ["Fly|Ride"] = 143.33, ["Neon"] = 199.49, ["Neon|Fly"] = 427.83, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 849.12, ["Mega|Ride"] = 735, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 16.67, ["Ride"] = 209.99, ["Neon"] = 131.14, ["Neon|Ride"] = 200.73, ["Mega"] = 341.25, ["Mega|Ride"] = 525.09, ["Mega|Fly|Ride"] = 427.77}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 222.48, ["Ride"] = 314.52, ["Fly|Ride"] = 426.57, ["Neon"] = 1311.19, ["Neon|Ride"] = 1050, ["Mega"] = 5418.72}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 22.32, ["Fly"] = 143.33, ["Ride"] = 31.54, ["Fly|Ride"] = 63, ["Neon"] = 190.97, ["Neon|Ride"] = 143.33, ["Neon|Fly|Ride"] = 160.46, ["Mega"] = 1019.82, ["Mega|Ride"] = 713.31, ["Mega|Fly|Ride"] = 631.11}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 28.75, ["Ride"] = 15.73, ["Fly|Ride"] = 39.37, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 15.75, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 15.69, ["Mega|Ride"] = 36.74, ["Mega|Fly|Ride"] = 104.99}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 52.41, ["Neon"] = 15.74, ["Neon|Ride"] = 70.6, ["Neon|Fly|Ride"] = 200.02, ["Mega"] = 307.92, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 267.37}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Fly|Ride"] = 100.09, ["Neon"] = 13.1, ["Neon|Ride"] = 76.86, ["Neon|Fly|Ride"] = 121.67, ["Mega"] = 87.94, ["Mega|Fly"] = 571.09, ["Mega|Ride"] = 135.83, ["Mega|Fly|Ride"] = 315.51}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 393.75, ["Fly"] = 576.74, ["Ride"] = 431.82, ["Fly|Ride"] = 549.76, ["Neon"] = 1569.02, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1925.19, ["Mega|Ride"] = 6416.47, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 65.62, ["Ride"] = 18.36, ["Fly|Ride"] = 67.24, ["Neon"] = 15.94, ["Neon|Ride"] = 60.96, ["Neon|Fly|Ride"] = 77.31, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 207.48}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.81, ["Fly"] = 21.21, ["Ride"] = 21, ["Fly|Ride"] = 57.75, ["Neon"] = 15.75, ["Neon|Ride"] = 21.94, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 295.17, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 855.54}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 2.63, ["Fly"] = 71.51, ["Ride"] = 30.19, ["Fly|Ride"] = 154.59, ["Neon"] = 15.89, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 47.08, ["Neon|Fly|Ride"] = 100.56, ["Mega"] = 105, ["Mega|Ride"] = 184.22, ["Mega|Fly|Ride"] = 292.93}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 49.22, ["Fly"] = 94.5, ["Ride"] = 52.5, ["Fly|Ride"] = 85.57, ["Neon"] = 114.45, ["Neon|Fly|Ride"] = 427.83, ["Mega"] = 640.59, ["Mega|Ride"] = 556.12, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 28.02, ["Fly|Ride"] = 100.56, ["Neon"] = 10.48, ["Neon|Ride"] = 57.78, ["Neon|Fly|Ride"] = 210, ["Mega"] = 89.84, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 171.12, ["Mega|Fly|Ride"] = 718.6}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 3.93, ["Fly"] = 52.5, ["Ride"] = 34.25, ["Fly|Ride"] = 55.13, ["Neon"] = 91.72, ["Neon|Ride"] = 157.5, ["Mega"] = 711.38, ["Mega|Fly"] = 787.11, ["Mega|Ride"] = 572.25, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 19.69, ["Fly|Ride"] = 285.58, ["Neon"] = 3.91, ["Neon|Ride"] = 51.14, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 71.67, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 9.24, ["Ride"] = 1323.04, ["Neon"] = 71.6, ["Neon|Fly|Ride"] = 92.3, ["Mega"] = 250.25}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 9.19, ["Ride"] = 26.25, ["Neon"] = 30.19, ["Neon|Ride"] = 151.13, ["Mega"] = 223.13, ["Mega|Ride"] = 242.78, ["Mega|Fly|Ride"] = 568.94}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 7.86, ["Fly"] = 35.78, ["Ride"] = 23.63, ["Fly|Ride"] = 55.2, ["Neon"] = 50.75, ["Neon|Fly"] = 92.3, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 107.84, ["Mega"] = 615.83, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 317.87}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 181.83, ["Fly"] = 498.75, ["Ride"] = 189.61, ["Fly|Ride"] = 249.38, ["Neon"] = 706.13, ["Neon|Ride"] = 853.53, ["Neon|Fly|Ride"] = 713.22, ["Mega|Fly|Ride"] = 4562.12}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Ride"] = 17.11, ["Fly|Ride"] = 56.39, ["Neon"] = 36.18, ["Neon|Ride"] = 40.39, ["Neon|Fly|Ride"] = 127.98, ["Mega"] = 177.61, ["Mega|Ride"] = 284.95, ["Mega|Fly|Ride"] = 304.47}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 85.57, ["Ride"] = 17.07, ["Fly|Ride"] = 285.58, ["Neon"] = 10.49, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 57.78, ["Neon|Fly|Ride"] = 142.8, ["Mega"] = 144.38, ["Mega|Ride"] = 252.67, ["Mega|Fly|Ride"] = 385.19}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 31.46, ["Ride"] = 118.73, ["Fly|Ride"] = 196.88, ["Neon"] = 88.78, ["Neon|Ride"] = 171.09, ["Neon|Fly|Ride"] = 259.88, ["Mega"] = 299.25, ["Mega|Ride"] = 343.88, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 40.68, ["Fly"] = 114.45, ["Ride"] = 85.37, ["Fly|Ride"] = 131.25, ["Neon"] = 363.66, ["Neon|Ride"] = 318.74, ["Neon|Fly|Ride"] = 323.01, ["Mega"] = 1230.49, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1281.16}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 10.48, ["Ride"] = 43.29, ["Fly|Ride"] = 100, ["Neon"] = 34.25, ["Neon|Fly"] = 72.69, ["Neon|Ride"] = 50.29, ["Neon|Fly|Ride"] = 319.8, ["Mega"] = 143.07, ["Mega|Fly"] = 475.9, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 320.84}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Ride"] = 16.06, ["Fly|Ride"] = 59.07, ["Neon"] = 15.75, ["Neon|Ride"] = 33.5, ["Mega"] = 285.55, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 5.25, ["Ride"] = 56.44, ["Fly|Ride"] = 427.83, ["Neon"] = 20.98, ["Neon|Ride"] = 105.9, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 143.32, ["Mega|Fly"] = 285.55, ["Mega|Ride"] = 299.44, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 42, ["Fly"] = 143.33, ["Ride"] = 91.88, ["Fly|Ride"] = 157.5, ["Neon"] = 168, ["Neon|Ride"] = 203.44, ["Neon|Fly|Ride"] = 369.14, ["Mega"] = 471.19, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 507.94}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Ride"] = 28.89, ["Neon"] = 6.5, ["Neon|Fly"] = 164.07, ["Neon|Ride"] = 90.97, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 51.19, ["Mega|Ride"] = 116.74, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 4.09, ["Ride"] = 212.63, ["Neon"] = 42, ["Neon|Ride"] = 713.4, ["Neon|Fly|Ride"] = 427.83, ["Mega"] = 199.24, ["Mega|Ride"] = 284.47, ["Mega|Fly|Ride"] = 328.33}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1312.5, ["Fly"] = 2139.1, ["Ride"] = 1299.38, ["Fly|Ride"] = 1312.49, ["Neon|Ride"] = 3150, ["Neon|Fly|Ride"] = 3148.69, ["Mega|Ride"] = 12690.69, ["Mega|Fly|Ride"] = 13683.11}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 16.06, ["Ride"] = 50.77, ["Fly|Ride"] = 159.36, ["Neon"] = 39.38, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 256.7, ["Mega|Ride"] = 294, ["Mega|Fly|Ride"] = 352.93}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 94.14, ["Neon"] = 5.8, ["Neon|Fly"] = 42.79, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 78.75, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 153.41}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 8.57, ["Ride"] = 70.82, ["Neon"] = 28.89, ["Neon|Ride"] = 285.58, ["Mega"] = 361.48, ["Mega|Fly|Ride"] = 363.61}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 23.59, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Ride"] = 32.8, ["Mega"] = 15.47, ["Mega|Ride"] = 44.63, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 57.75, ["Ride"] = 118.13, ["Fly|Ride"] = 275.63, ["Neon"] = 305.82, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 511.88, ["Mega"] = 1045.59, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 997.5}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.82, ["Ride"] = 30.96, ["Fly|Ride"] = 131.25, ["Neon"] = 23.42, ["Neon|Ride"] = 84, ["Mega"] = 143.32, ["Mega|Ride"] = 220.82, ["Mega|Fly|Ride"] = 154.54}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 22.32, ["Neon"] = 10.98, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 114.63, ["Mega|Ride"] = 120.75, ["Mega|Fly|Ride"] = 415.42}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 28.86, ["Fly"] = 78.75, ["Ride"] = 44.92, ["Fly|Ride"] = 143.33, ["Neon"] = 104.84, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 215.52, ["Mega"] = 288.75, ["Mega|Ride"] = 289.83, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 4.86, ["Fly"] = 170.62, ["Ride"] = 42.79, ["Fly|Ride"] = 71.51, ["Neon"] = 35.43, ["Neon|Fly"] = 49.62, ["Neon|Ride"] = 92.93, ["Neon|Fly|Ride"] = 171.13, ["Mega"] = 141.18, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 406.4}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 30.19, ["Ride"] = 154.59, ["Neon"] = 400.02, ["Neon|Ride"] = 855.64, ["Neon|Fly|Ride"] = 880.04, ["Mega"] = 1312.5, ["Mega|Ride"] = 1019.07, ["Mega|Fly|Ride"] = 1383.87}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 2.1, ["Ride"] = 68.25, ["Neon"] = 13.13, ["Neon|Ride"] = 83.22, ["Neon|Fly|Ride"] = 139.06, ["Mega"] = 115.5, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 3.94, ["Fly"] = 65.63, ["Ride"] = 19.69, ["Fly|Ride"] = 64.19, ["Neon"] = 66.67, ["Neon|Ride"] = 57.78, ["Neon|Fly|Ride"] = 115.38, ["Mega"] = 347.82, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 115.5, ["Ride"] = 170.22, ["Fly|Ride"] = 315.53, ["Neon"] = 539.44, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 628.69, ["Mega|Ride"] = 2107.22, ["Mega|Fly|Ride"] = 2448.96}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 28.89, ["Ride"] = 15.73, ["Fly|Ride"] = 39.37, ["Neon"] = 11.81, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 21.4, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 106.96, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 2.1, ["Fly"] = 52.59, ["Ride"] = 21.4, ["Fly|Ride"] = 69.22, ["Neon"] = 23.61, ["Neon|Ride"] = 54.22, ["Neon|Fly|Ride"] = 105, ["Mega"] = 415.11, ["Mega|Ride"] = 138.41, ["Mega|Fly|Ride"] = 278.24}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 18.36, ["Ride"] = 15.74, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Fly"] = 22.97, ["Neon|Ride"] = 17.13, ["Neon|Fly|Ride"] = 42.47, ["Mega"] = 11.46, ["Mega|Fly"] = 85.57, ["Mega|Ride"] = 28.87, ["Mega|Fly|Ride"] = 76.01}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.56, ["Ride"] = 21.13, ["Neon"] = 3.29, ["Neon|Ride"] = 42.79, ["Neon|Fly|Ride"] = 77.31, ["Mega"] = 15.74, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 55.62, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 3.94, ["Fly"] = 134.13, ["Ride"] = 38.52, ["Neon"] = 11.8, ["Neon|Ride"] = 63.67, ["Mega"] = 147, ["Mega|Ride"] = 208.45, ["Mega|Fly|Ride"] = 427.77}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 39.38, ["Ride"] = 143.33, ["Neon"] = 143.33, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 461.3, ["Mega|Ride"] = 464.14, ["Mega|Fly|Ride"] = 571.09}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 17.07, ["Fly|Ride"] = 35.43, ["Neon"] = 9.19, ["Neon|Fly"] = 32.1, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 113.37, ["Mega|Fly"] = 213.89, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 27.57, ["Ride"] = 22.3, ["Fly|Ride"] = 63, ["Neon"] = 10.48, ["Neon|Fly"] = 46.51, ["Neon|Ride"] = 28.89, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 108.94, ["Mega|Fly"] = 186.1, ["Mega|Ride"] = 104.95, ["Mega|Fly|Ride"] = 169.32}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 4.76, ["Fly"] = 129.94, ["Ride"] = 26.25, ["Fly|Ride"] = 115.71, ["Neon"] = 19.27, ["Neon|Ride"] = 31.48, ["Neon|Fly|Ride"] = 67.4, ["Mega"] = 93.71, ["Mega|Fly"] = 213.46, ["Mega|Ride"] = 109.1, ["Mega|Fly|Ride"] = 185.07}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 10.49, ["Fly"] = 65.63, ["Ride"] = 27.82, ["Fly|Ride"] = 85.32, ["Neon"] = 46.15, ["Neon|Ride"] = 92.09, ["Neon|Fly|Ride"] = 184.59, ["Mega"] = 221.43, ["Mega|Fly"] = 461.3, ["Mega|Ride"] = 243.01, ["Mega|Fly|Ride"] = 329.39}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 4.13, ["Ride"] = 42.79, ["Neon"] = 89.25, ["Neon|Ride"] = 149.97, ["Mega"] = 214.57, ["Mega|Ride"] = 313.38, ["Mega|Fly|Ride"] = 1283.3}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 24.61, ["Ride"] = 18.15, ["Fly|Ride"] = 61.58, ["Neon"] = 14.26, ["Neon|Fly"] = 46.16, ["Neon|Ride"] = 55.62, ["Neon|Fly|Ride"] = 115.24, ["Mega"] = 171.12, ["Mega|Ride"] = 154.54, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Ride"] = 15.96, ["Fly|Ride"] = 46.07, ["Neon"] = 15.73, ["Neon|Fly"] = 62.3, ["Neon|Ride"] = 35.78, ["Neon|Fly|Ride"] = 143.32, ["Mega"] = 128.35, ["Mega|Ride"] = 157.81, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 220.49, ["Fly"] = 393.75, ["Ride"] = 229.38, ["Neon"] = 1785, ["Neon|Ride"] = 882.28, ["Neon|Fly|Ride"] = 853.13, ["Mega|Ride"] = 3736.43, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 9.19, ["Fly|Ride"] = 106.97, ["Neon"] = 59.72, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 97.33, ["Mega|Ride"] = 307.41}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 3.94, ["Ride"] = 20.33, ["Fly|Ride"] = 72.74, ["Neon"] = 17.09, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 143.33, ["Mega"] = 141.75, ["Mega|Fly"] = 285.55, ["Mega|Ride"] = 195.56, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.92, ["Fly|Ride"] = 85.57, ["Neon"] = 17.31, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 620.46, ["Mega"] = 216.03, ["Mega|Fly"] = 183.75, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 491.94}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 23.55, ["Ride"] = 15.73, ["Fly|Ride"] = 34.47, ["Neon"] = 2.5, ["Neon|Fly"] = 21.4, ["Neon|Ride"] = 15.94, ["Neon|Fly|Ride"] = 41.99, ["Mega"] = 11.81, ["Mega|Fly"] = 84, ["Mega|Ride"] = 68.06, ["Mega|Fly|Ride"] = 101.07}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 44.6, ["Ride"] = 32.8, ["Fly|Ride"] = 91.65, ["Neon"] = 27.57, ["Neon|Ride"] = 33.37, ["Neon|Fly|Ride"] = 80.58, ["Mega"] = 141.48, ["Mega|Ride"] = 81.38, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 2.2, ["Ride"] = 65.63, ["Neon"] = 10.63, ["Neon|Ride"] = 284.51, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 33.06, ["Mega|Fly"] = 48.57, ["Mega|Ride"] = 287.37, ["Mega|Fly|Ride"] = 450.19}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 72.19, ["Fly"] = 141.19, ["Ride"] = 91.01, ["Fly|Ride"] = 153.57, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 443.63, ["Mega|Ride"] = 3566.5, ["Mega|Fly|Ride"] = 1697.16}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 26.55, ["Neon"] = 10.5, ["Neon|Ride"] = 77.22, ["Neon|Fly|Ride"] = 255.15, ["Mega"] = 136.91, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 355.04}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 71.68, ["Fly|Ride"] = 128.36, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 517.96, ["Mega"] = 69.57, ["Mega|Fly"] = 1783.79, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 55.04, ["Fly"] = 143.33, ["Ride"] = 86.63, ["Fly|Ride"] = 236.25, ["Neon"] = 154.51, ["Neon|Ride"] = 226.75, ["Neon|Fly|Ride"] = 339.94, ["Mega"] = 507.97, ["Mega|Ride"] = 557.47, ["Mega|Fly|Ride"] = 650.73}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 13.1, ["Ride"] = 15.74, ["Fly|Ride"] = 320.87, ["Neon"] = 2.1, ["Neon|Fly"] = 14.44, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 34.23, ["Mega"] = 20.29, ["Mega|Ride"] = 54.48, ["Mega|Fly|Ride"] = 65.34}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Mega"] = 19.26, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 59.07}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Fly"] = 71.68, ["Ride"] = 53.49, ["Fly|Ride"] = 106.97, ["Neon"] = 6.55, ["Neon|Ride"] = 100.56, ["Mega"] = 52.5, ["Mega|Ride"] = 113.7, ["Mega|Fly|Ride"] = 251.97}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.61, ["Fly"] = 26.25, ["Ride"] = 28.88, ["Fly|Ride"] = 143.32, ["Neon"] = 13.12, ["Neon|Ride"] = 51.29, ["Neon|Fly|Ride"] = 126.52, ["Mega"] = 100.95, ["Mega|Ride"] = 114.93, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 11.79, ["Fly|Ride"] = 42.72, ["Neon"] = 2.1, ["Neon|Ride"] = 20.94, ["Neon|Fly|Ride"] = 54.56, ["Mega"] = 13.11, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 11.54, ["Ride"] = 42, ["Fly|Ride"] = 54.55, ["Neon"] = 42.72, ["Neon|Fly"] = 184.57, ["Neon|Ride"] = 114.45, ["Neon|Fly|Ride"] = 143.33, ["Mega"] = 855.54, ["Mega|Ride"] = 427.77, ["Mega|Fly|Ride"] = 407.4}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2100, ["Ride"] = 2332.32, ["Fly|Ride"] = 2257.5, ["Neon|Ride"] = 9625.86, ["Neon|Fly|Ride"] = 7612.5, ["Mega|Fly|Ride"] = 29801.24}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 21, ["Fly|Ride"] = 45.94, ["Neon"] = 5.25, ["Neon|Fly"] = 61.9, ["Neon|Ride"] = 24.29, ["Neon|Fly|Ride"] = 47.25, ["Mega"] = 64.03, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 172.2}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 3.66, ["Neon"] = 15.84, ["Neon|Fly|Ride"] = 230.73, ["Mega"] = 118.13, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 641.66}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 19.04, ["Ride"] = 24.94, ["Fly|Ride"] = 77.44, ["Neon"] = 89.86, ["Neon|Ride"] = 118.13, ["Mega"] = 381.94, ["Mega|Ride"] = 382.86, ["Mega|Fly|Ride"] = 504}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 42.79, ["Ride"] = 143.33, ["Neon"] = 139.06, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 713.4, ["Mega"] = 769.21, ["Mega|Ride"] = 532.88, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 150.94, ["Fly"] = 1426.78, ["Ride"] = 174.35, ["Fly|Ride"] = 246.75, ["Neon"] = 1426.78, ["Neon|Fly"] = 599.85, ["Neon|Ride"] = 774.38, ["Neon|Fly|Ride"] = 800.56, ["Mega"] = 6416.47, ["Mega|Fly|Ride"] = 2890.34}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 4.59, ["Ride"] = 31.5, ["Fly|Ride"] = 96.27, ["Neon"] = 30, ["Neon|Ride"] = 451.5, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 695.63, ["Mega|Fly"] = 149.72, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 42.79, ["Neon"] = 12.69, ["Mega"] = 79.15, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Ride"] = 30.19, ["Fly|Ride"] = 100.54, ["Neon"] = 6.39, ["Neon|Ride"] = 46.16, ["Neon|Fly|Ride"] = 230.73, ["Mega"] = 65.7, ["Mega|Ride"] = 108.61, ["Mega|Fly|Ride"] = 202.13}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 17.13, ["Neon"] = 328.36, ["Neon|Ride"] = 250.29, ["Mega"] = 476.39, ["Mega|Ride"] = 489.81, ["Mega|Fly|Ride"] = 439.04}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 18.38, ["Mega|Ride"] = 113.8, ["Mega|Fly|Ride"] = 230.66}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 90.57, ["Fly"] = 138.43, ["Ride"] = 105, ["Fly|Ride"] = 143.32, ["Neon"] = 452.82, ["Neon|Ride"] = 409.5, ["Neon|Fly|Ride"] = 312.38, ["Mega|Fly|Ride"] = 1383.83}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 6.41, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 85.57, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 51.19, ["Ride"] = 153.28, ["Fly|Ride"] = 713.4, ["Neon"] = 339.94, ["Neon|Ride"] = 1230.83, ["Neon|Fly|Ride"] = 513.39, ["Mega"] = 1854.37, ["Mega|Ride"] = 1818.01, ["Mega|Fly|Ride"] = 1634.07}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 17.05, ["Fly|Ride"] = 71.27, ["Neon"] = 3.62, ["Neon|Fly"] = 71.68, ["Neon|Ride"] = 39.38, ["Mega"] = 28.88, ["Mega|Ride"] = 136.1, ["Mega|Fly|Ride"] = 194.92}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.63, ["Ride"] = 21.4, ["Neon"] = 12.16, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 64.19, ["Mega|Ride"] = 138.17, ["Mega|Fly|Ride"] = 304.5}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 3.6, ["Ride"] = 53.49, ["Fly|Ride"] = 157.5, ["Neon"] = 28.89, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 107.63, ["Mega|Ride"] = 306.93, ["Mega|Fly|Ride"] = 307.92}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 423.93, ["Ride"] = 446.25, ["Fly|Ride"] = 584.07, ["Neon"] = 1025.07, ["Neon|Ride"] = 1063.13, ["Neon|Fly|Ride"] = 1214.07, ["Mega"] = 4063.77, ["Mega|Ride"] = 3150, ["Mega|Fly|Ride"] = 3522.65}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 31.14, ["Ride"] = 49.2, ["Fly|Ride"] = 101.3, ["Neon"] = 153.86, ["Neon|Ride"] = 181.83, ["Neon|Fly|Ride"] = 211.32, ["Mega"] = 1084.39, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 765.31}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 19.69, ["Fly|Ride"] = 91.88, ["Neon"] = 7.87, ["Neon|Fly"] = 42.79, ["Neon|Ride"] = 42.79, ["Neon|Fly|Ride"] = 118.71, ["Mega"] = 42, ["Mega|Ride"] = 68.23, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 9.17, ["Fly"] = 111.57, ["Ride"] = 36.38, ["Fly|Ride"] = 158.29, ["Neon"] = 30.19, ["Neon|Fly"] = 114.45, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 196.88, ["Mega|Fly"] = 855.74, ["Mega|Ride"] = 253.32, ["Mega|Fly|Ride"] = 349.72}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 3.94, ["Ride"] = 17.26, ["Fly|Ride"] = 106.97, ["Neon"] = 45.93, ["Neon|Ride"] = 74.89, ["Neon|Fly|Ride"] = 143.33, ["Mega|Ride"] = 285.55, ["Mega|Fly|Ride"] = 349.72}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.63, ["Neon"] = 9.18, ["Mega"] = 45.94, ["Mega|Ride"] = 118.78, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 51.18, ["Ride"] = 17.07, ["Fly|Ride"] = 55.13, ["Neon"] = 11.63, ["Neon|Ride"] = 3280.29, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 200, ["Mega|Ride"] = 341.83}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 98.43, ["Ride"] = 112.86, ["Fly|Ride"] = 157.5, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 2994.35}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 39.37, ["Ride"] = 79.16, ["Neon"] = 149.03, ["Neon|Ride"] = 161.52, ["Mega|Ride"] = 615.83, ["Mega|Fly|Ride"] = 697.27}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1858.11, ["Ride"] = 1803.36, ["Fly|Ride"] = 1895.25, ["Neon"] = 12834.48, ["Neon|Fly|Ride"] = 4667.25, ["Mega|Fly|Ride"] = 21103.74}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 42.55, ["Neon"] = 11.34, ["Neon|Fly"] = 154.6, ["Neon|Ride"] = 72.58, ["Neon|Fly|Ride"] = 187.14, ["Mega"] = 72.19, ["Mega|Fly"] = 786.19, ["Mega|Fly|Ride"] = 422.58}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 3.93, ["Ride"] = 31.13, ["Neon"] = 17.3, ["Neon|Ride"] = 59.01, ["Neon|Fly|Ride"] = 158.29, ["Mega"] = 95.82, ["Mega|Ride"] = 198.85, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1181.25, ["Fly"] = 1547.31, ["Ride"] = 1181.25, ["Fly|Ride"] = 1399.13, ["Neon"] = 4036.46, ["Neon|Ride"] = 3994.75, ["Neon|Fly|Ride"] = 3465, ["Mega"] = 15992.78, ["Mega|Ride"] = 16184.46, ["Mega|Fly|Ride"] = 12676.13}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 50.91, ["Neon"] = 534.79, ["Neon|Ride"] = 708.28, ["Neon|Fly|Ride"] = 713.4, ["Mega"] = 763.88, ["Mega|Ride"] = 855.54, ["Mega|Fly|Ride"] = 855.54}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 23.55, ["Fly|Ride"] = 52.49, ["Neon"] = 13.12, ["Neon|Ride"] = 106.97, ["Mega"] = 147.61, ["Mega|Ride"] = 328.33, ["Mega|Fly|Ride"] = 365.54}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Fly|Ride"] = 36.38, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 14.7, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 186.1}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 105, ["Ride"] = 236.25, ["Neon"] = 525.16, ["Neon|Fly"] = 420, ["Neon|Fly|Ride"] = 1067.41, ["Mega"] = 8555.29, ["Mega|Fly|Ride"] = 2306.45}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Fly"] = 21.4, ["Ride"] = 78.83, ["Neon"] = 17.82, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 154.6, ["Mega"] = 139.85, ["Mega|Ride"] = 154.54, ["Mega|Fly|Ride"] = 406.4}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 111.57, ["Neon"] = 585.05, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 662.06, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 7.33, ["Fly"] = 98.44, ["Neon"] = 61.69, ["Neon|Ride"] = 70.35, ["Mega"] = 110.24, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 269.07, ["Ride"] = 307.13, ["Fly|Ride"] = 385.26, ["Neon"] = 1361.09, ["Neon|Ride"] = 1060.11, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 4612.86}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.82, ["Fly"] = 32.82, ["Ride"] = 24.62, ["Fly|Ride"] = 141.19, ["Neon"] = 24.94, ["Neon|Ride"] = 67.25, ["Mega"] = 207.59, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 333.38}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 15.73, ["Ride"] = 16.06, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 30.19, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 39.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 108.42}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 1032.15, ["Fly"] = 1082.39, ["Ride"] = 984.38, ["Fly|Ride"] = 918.75, ["Neon"] = 4460.4, ["Neon|Fly|Ride"] = 6152.93, ["Mega|Fly|Ride"] = 17495.55}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.78, ["Ride"] = 71.68, ["Neon"] = 17.07, ["Mega"] = 85.32, ["Mega|Ride"] = 360.17, ["Mega|Fly|Ride"] = 311.73}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.28, ["Fly"] = 28.87, ["Ride"] = 28.86, ["Fly|Ride"] = 100.56, ["Neon"] = 22.31, ["Neon|Ride"] = 40.66, ["Neon|Fly|Ride"] = 145.48, ["Mega"] = 129.93, ["Mega|Ride"] = 170.05, ["Mega|Fly|Ride"] = 342.23}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 42.79, ["Fly"] = 39.38, ["Ride"] = 43.83, ["Fly|Ride"] = 94.5, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 163.61, ["Neon|Fly|Ride"] = 183.75, ["Mega|Fly|Ride"] = 1704.65}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 11.43, ["Fly"] = 65.63, ["Ride"] = 34.13, ["Fly|Ride"] = 140.44, ["Neon"] = 52.5, ["Neon|Ride"] = 85.38, ["Neon|Fly|Ride"] = 144.4, ["Mega"] = 353.99, ["Mega|Ride"] = 256.68, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 26.52, ["Ride"] = 76.14, ["Fly|Ride"] = 509.23, ["Neon"] = 65.63, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 422.43, ["Mega|Ride"] = 494.82, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 186.73, ["Fly|Ride"] = 154.59, ["Neon"] = 2.1, ["Neon|Ride"] = 91.08, ["Mega"] = 12.08, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 141.18}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 31.08, ["Fly"] = 39.38, ["Ride"] = 39.38, ["Fly|Ride"] = 89.25, ["Neon"] = 242.81, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 3422.12, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 748.47, ["Ride"] = 18.51, ["Fly|Ride"] = 105, ["Neon"] = 77.02, ["Neon|Ride"] = 78.64, ["Mega"] = 461.3, ["Mega|Ride"] = 1818.01}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 17.31, ["Ride"] = 18.36, ["Fly|Ride"] = 44.94, ["Neon"] = 49.88, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 64.32, ["Mega"] = 538.57, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 3.14, ["Ride"] = 61.68, ["Neon"] = 21, ["Neon|Fly|Ride"] = 1069.56, ["Mega"] = 210, ["Mega|Ride"] = 143.32, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 17.31, ["Fly"] = 131.23, ["Ride"] = 70.6, ["Fly|Ride"] = 534.79, ["Neon"] = 104.99, ["Neon|Ride"] = 211.3, ["Neon|Fly|Ride"] = 299.49, ["Mega"] = 630, ["Mega|Ride"] = 459.36, ["Mega|Fly|Ride"] = 529.19}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 4.87, ["Fly"] = 65.63, ["Neon"] = 17.3, ["Neon|Ride"] = 78.75, ["Mega"] = 100.54}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Ride"] = 24.33, ["Mega"] = 13.13, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.12, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 15.69, ["Mega|Ride"] = 39.19, ["Mega|Fly|Ride"] = 117.76}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 29.6, ["Ride"] = 31.5, ["Fly|Ride"] = 58.99, ["Neon"] = 10.7, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 20.71, ["Neon|Fly|Ride"] = 101.46, ["Mega"] = 51.35, ["Mega|Ride"] = 59.9, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 5190.54, ["Neon"] = 6.57}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 19.65, ["Ride"] = 15.96, ["Fly|Ride"] = 49.87, ["Neon"] = 10.5, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 143.33, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 276.94}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 60.37, ["Ride"] = 79.16, ["Fly|Ride"] = 534.79, ["Neon"] = 143.33, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 571.09, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 681.19}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 19.48, ["Ride"] = 18.04, ["Fly|Ride"] = 49.22, ["Neon"] = 2.63, ["Neon|Fly"] = 21.39, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 45, ["Mega"] = 24.94, ["Mega|Fly"] = 42.79, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 113.43}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 7.86, ["Fly"] = 57.75, ["Ride"] = 23.05, ["Fly|Ride"] = 68.76, ["Neon"] = 24.7, ["Neon|Fly"] = 59.92, ["Neon|Ride"] = 42.78, ["Neon|Fly|Ride"] = 85.57, ["Mega"] = 523.69, ["Mega|Ride"] = 196.87, ["Mega|Fly|Ride"] = 287.44}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 9.22, ["Fly"] = 31.5, ["Ride"] = 23.63, ["Fly|Ride"] = 57.78, ["Neon"] = 59.06, ["Neon|Ride"] = 50.29, ["Neon|Fly|Ride"] = 128.36, ["Mega"] = 482.06, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 371.64}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.5, ["Fly"] = 140.43, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 12.34, ["Neon|Fly"] = 77.31, ["Neon|Ride"] = 55.62, ["Mega"] = 177.19, ["Mega|Ride"] = 181.01}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 15.75, ["Fly|Ride"] = 49.22, ["Neon"] = 2.1, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 85.57, ["Mega"] = 118.13, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 66.9, ["Mega|Fly|Ride"] = 138.34}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 28.89, ["Neon"] = 15.75, ["Neon|Ride"] = 62.19, ["Neon|Fly|Ride"] = 213.92, ["Mega"] = 91.88, ["Mega|Fly"] = 735, ["Mega|Ride"] = 154.54, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1018.5, ["Fly"] = 1246.88, ["Ride"] = 1050, ["Fly|Ride"] = 1089.38, ["Neon|Ride"] = 2994.72, ["Neon|Fly|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 6562.5}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 66.94, ["Ride"] = 105, ["Fly|Ride"] = 164.07, ["Neon"] = 265.37, ["Neon|Ride"] = 522.38, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 853.13, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.98, ["Ride"] = 71.68, ["Neon"] = 5.13, ["Neon|Ride"] = 75.66, ["Neon|Fly|Ride"] = 315, ["Mega"] = 43.32, ["Mega|Fly"] = 196.88, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 571.09}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 39.37, ["Ride"] = 60.98, ["Fly|Ride"] = 153.57, ["Neon"] = 201.09, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 542.28, ["Mega"] = 853.4, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 812.44}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 2.1, ["Ride"] = 21, ["Neon"] = 26.73, ["Neon|Ride"] = 57.63, ["Neon|Fly|Ride"] = 118.82, ["Mega"] = 124.69, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 1069.42}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 345.79, ["Fly"] = 922.78, ["Ride"] = 301.88, ["Fly|Ride"] = 349.13, ["Neon|Ride"] = 1199.68, ["Neon|Fly|Ride"] = 1308.55, ["Mega|Fly|Ride"] = 3806.25}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 184.56, ["Neon"] = 98.44, ["Mega"] = 85.57, ["Mega|Fly"] = 285.55, ["Mega|Ride"] = 157.5}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Fly|Ride"] = 50.72, ["Neon"] = 105, ["Mega|Ride"] = 100.54}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 15.75, ["Ride"] = 72.19, ["Neon"] = 96.27, ["Neon|Ride"] = 178.62, ["Neon|Fly|Ride"] = 348.69, ["Mega"] = 592.77, ["Mega|Ride"] = 425.64, ["Mega|Fly|Ride"] = 405.32}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 70.88, ["Neon"] = 17.13, ["Mega"] = 199.84, ["Mega|Ride"] = 461.3}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.78, ["Ride"] = 15.74, ["Fly|Ride"] = 32.38, ["Neon"] = 3.82, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 17.12, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 28.88, ["Mega|Ride"] = 40.69, ["Mega|Fly|Ride"] = 134.22}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 4920.85, ["Ride"] = 4066.13, ["Fly|Ride"] = 4331.25, ["Neon"] = 32086.16, ["Neon|Fly|Ride"] = 22050}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 14.44, ["Ride"] = 307.41, ["Neon"] = 99.73, ["Mega"] = 273.53, ["Mega|Ride"] = 324.05, ["Mega|Fly|Ride"] = 430.75}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 33.16, ["Ride"] = 19.99, ["Fly|Ride"] = 73.31, ["Neon"] = 12.86, ["Neon|Fly"] = 46.16, ["Neon|Ride"] = 39.24, ["Neon|Fly|Ride"] = 69.22, ["Mega"] = 143.32, ["Mega|Ride"] = 123.4, ["Mega|Fly|Ride"] = 245.98}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 484.32, ["Fly"] = 493.69, ["Ride"] = 472.5, ["Fly|Ride"] = 538.13, ["Neon"] = 1567.96, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Fly|Ride"] = 5503.32}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 3.94, ["Ride"] = 52.5, ["Neon"] = 16.06, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 154.54, ["Mega|Ride"] = 195.57, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 7.87, ["Fly|Ride"] = 52.5, ["Neon"] = 42.6, ["Neon|Fly"] = 71.68, ["Neon|Ride"] = 143.33, ["Neon|Fly|Ride"] = 14261.24, ["Mega"] = 196.88, ["Mega|Ride"] = 360.93, ["Mega|Fly|Ride"] = 640.59}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 27.82, ["Neon"] = 6.06, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 110.18, ["Mega"] = 42.79, ["Mega|Ride"] = 56.84, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 819.96, ["Ride"] = 1077.34, ["Fly|Ride"] = 846.65, ["Neon|Ride"] = 3384.46, ["Neon|Fly|Ride"] = 2361.18, ["Mega|Fly|Ride"] = 7699.77}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.92, ["Ride"] = 64.19, ["Fly|Ride"] = 120.75, ["Neon"] = 19.5, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 103.69, ["Mega|Ride"] = 158.29, ["Mega|Fly|Ride"] = 290.24}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 3.81, ["Fly"] = 85.57, ["Ride"] = 52.5, ["Neon"] = 17.3, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 149.76, ["Mega"] = 177.19, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 316.32}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 14.26, ["Fly|Ride"] = 38.06, ["Neon"] = 11.69, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 64.61, ["Mega"] = 143.32, ["Mega|Ride"] = 153.57, ["Mega|Fly|Ride"] = 198.28}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 52.5, ["Ride"] = 74.89, ["Fly|Ride"] = 285.58, ["Neon"] = 459.38, ["Neon|Fly"] = 357.24, ["Neon|Ride"] = 143.33, ["Neon|Fly|Ride"] = 525, ["Mega"] = 685.02, ["Mega|Ride"] = 422.43, ["Mega|Fly|Ride"] = 534.72}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly"] = 164.73, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 319.8, ["Mega"] = 22.3, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 265.22}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 420, ["Ride"] = 427.83, ["Fly|Ride"] = 656.25, ["Neon"] = 2966.25, ["Neon|Ride"] = 2510.09, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Ride"] = 8995.07, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 53.27, ["Neon"] = 7.86, ["Neon|Ride"] = 48.38, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 74.82, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.31, ["Neon"] = 3.76, ["Neon|Ride"] = 42.79, ["Mega"] = 25.18, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 29.96, ["Neon"] = 2.1, ["Neon|Ride"] = 57.63, ["Mega"] = 27.57, ["Mega|Fly"] = 104.82, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.63, ["Ride"] = 68.25, ["Fly|Ride"] = 106.97, ["Neon"] = 14.18}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 39.38, ["Fly"] = 65.63, ["Ride"] = 39.38, ["Fly|Ride"] = 168.42, ["Neon"] = 77.27, ["Neon|Ride"] = 125.89, ["Neon|Fly|Ride"] = 332.73, ["Mega"] = 419.63, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 23.07, ["Ride"] = 65.58, ["Fly|Ride"] = 169.77, ["Neon"] = 101.26, ["Neon|Fly"] = 143.33, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 285.58, ["Mega"] = 390.12, ["Mega|Ride"] = 461.09, ["Mega|Fly|Ride"] = 580.46}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.73, ["Fly|Ride"] = 40.65, ["Neon"] = 18.04, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 68.81, ["Mega"] = 306.48, ["Mega|Ride"] = 143.32, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 7.87, ["Ride"] = 35.78, ["Neon"] = 213.87, ["Neon|Ride"] = 262.5, ["Mega"] = 415.17, ["Mega|Ride"] = 827.74}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Ride"] = 25.68, ["Fly|Ride"] = 259.88, ["Neon"] = 9.19, ["Neon|Ride"] = 28.89, ["Mega"] = 83.34, ["Mega|Ride"] = 128.35, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 31.49, ["Ride"] = 42.79, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Ride"] = 584.98, ["Mega|Fly|Ride"] = 693}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 44.6, ["Neon"] = 124.69, ["Neon|Ride"] = 342.26, ["Mega"] = 639.19, ["Mega|Ride"] = 656.63, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 45.94, ["Fly"] = 100.02, ["Ride"] = 94.5, ["Fly|Ride"] = 123.47, ["Neon"] = 262.49, ["Neon|Fly"] = 429.97, ["Neon|Ride"] = 313.89, ["Neon|Fly|Ride"] = 411.22, ["Mega|Ride"] = 1141.07, ["Mega|Fly|Ride"] = 1278.14}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 62.99, ["Fly"] = 143.33, ["Ride"] = 103.68, ["Fly|Ride"] = 273.82, ["Neon"] = 228.89, ["Neon|Ride"] = 240.74, ["Mega|Ride"] = 1283.3}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 17.05, ["Ride"] = 93.85, ["Neon"] = 139.06, ["Neon|Ride"] = 105, ["Mega"] = 1050, ["Mega|Ride"] = 624.56, ["Mega|Fly|Ride"] = 690.38}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 9.18, ["Fly"] = 53.37, ["Ride"] = 28.86, ["Fly|Ride"] = 85.32, ["Neon"] = 49.41, ["Neon|Fly"] = 420, ["Neon|Ride"] = 71.87, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 341.25, ["Mega|Ride"] = 457.72, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.74, ["Fly|Ride"] = 42.79, ["Neon"] = 3.29, ["Neon|Ride"] = 37.46, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 28.77, ["Mega|Ride"] = 54.22, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 874.13}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 64.32, ["Ride"] = 45.94, ["Fly|Ride"] = 210, ["Neon"] = 110.25, ["Neon|Ride"] = 118.11, ["Neon|Fly|Ride"] = 200.73, ["Mega"] = 393.75, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 542.2}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 28.84, ["Neon"] = 3.93, ["Neon|Ride"] = 33.06, ["Neon|Fly|Ride"] = 405.37, ["Mega"] = 31.95, ["Mega|Ride"] = 72.66, ["Mega|Fly|Ride"] = 307.92}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 61.08, ["Ride"] = 80.24, ["Fly|Ride"] = 216.86, ["Neon"] = 174.57, ["Neon|Ride"] = 320.87, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 711.38, ["Mega|Ride"] = 680.16, ["Mega|Fly|Ride"] = 678.02}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 23.55, ["Mega|Ride"] = 100.54}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 21, ["Mega|Ride"] = 46.15, ["Mega|Fly|Ride"] = 371.1}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 105, ["Ride"] = 131.25, ["Fly|Ride"] = 307.98, ["Neon"] = 480.38, ["Neon|Ride"] = 571.14, ["Neon|Fly|Ride"] = 564.69, ["Mega|Ride"] = 2280, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 21, ["Fly|Ride"] = 154.59, ["Neon"] = 5.25, ["Neon|Ride"] = 31.03, ["Neon|Fly|Ride"] = 170.73, ["Mega"] = 95.82, ["Mega|Ride"] = 220.34, ["Mega|Fly|Ride"] = 285.55}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 39.15, ["Ride"] = 131.25, ["Fly|Ride"] = 86.62, ["Neon"] = 6.43, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 106.97, ["Mega"] = 28.23, ["Mega|Fly"] = 121.93, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 163.8}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 21, ["Neon"] = 3.93, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 34.13, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.86, ["Neon"] = 4.97, ["Neon|Ride"] = 60.38, ["Mega"] = 30.19, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 181.81}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 30.19, ["Ride"] = 106.31, ["Fly|Ride"] = 307.98, ["Neon"] = 262.5, ["Neon|Ride"] = 328.36, ["Neon|Fly|Ride"] = 213.92, ["Mega"] = 1426.61, ["Mega|Ride"] = 1360.31, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 3.94, ["Neon"] = 23.63, ["Neon|Ride"] = 110.44, ["Mega"] = 105, ["Mega|Ride"] = 230.66}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 334.69, ["Ride"] = 334.69, ["Fly|Ride"] = 455.63, ["Neon"] = 1531.8, ["Neon|Ride"] = 1567.52, ["Neon|Fly|Ride"] = 1076.25, ["Mega|Ride"] = 4848.72, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 65.63}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 35.44}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 23.63}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 21}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 43.29}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 68.18}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 11.81}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 3.92}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.19}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 21}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 83.63}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.81}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 9.18}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 157.5}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 7.86}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 10.18}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 7.35}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 3.92}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 13.13}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 721.88}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 656.24}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 10.16}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1299.36}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 84.47}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 7.87}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 23.62}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.63}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 46.78}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 64.32}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 19.66}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 7.87}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 36.75}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.93}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 41.36}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 23.63}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 40.65}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.5}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 3.71}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1050}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 65.63}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 286.13}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 7.88}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 9.19}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 11.7}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 43.32}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 176.64}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 11.82}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 17}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 10695.39}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11531.17}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 52.5}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 15.75}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 10.5}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 103.69}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 24.94}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 13.13}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 15.74}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.63}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 10.13}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 131.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.1}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 34.07}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 131.25}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 199.5}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 3.92}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 12.99}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 22.03}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 35.44}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 78.75}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 27.57}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 128.36}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 35.05}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 32.82}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 48.56}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 52.5}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 39.35}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 59.07}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 42.79}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 42}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 36.72}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 61.01}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 64.97}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 461.31}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 10.48}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 14.43}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 5.24}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 45.94}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 39.38}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 3.93}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.1}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.1}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 5.24}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.61}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1028.09}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 6.57}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 699.49}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 15.27}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.63}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 357.24}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 26.25}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 39.2}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 41.88}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 133.88}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 21}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 10.5}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.68}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 51.18}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 6.39}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 8.5}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 3.94}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 13.13}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 170.63}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 65.63}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 321.57}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 9.18}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 11.19}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 12.75}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 14.42}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 6.57}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 5.25}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 10.5}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 2.63}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 106.63}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 36.72}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 27.54}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 33.48}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.63}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 10.4}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 12.21}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.63}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 4.75}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.35}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 4.87}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 48.88}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6851.25}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 12.99}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 28.86}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 144.17}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 21}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 5.8}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 3.93}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 4.3}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.2}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 54.56}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 77.44}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.77}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.82}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 3.56}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 6.5}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4101.69}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 65.62}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 45.55}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 3.03}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 2.1}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 459.38}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 2.1}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 105}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.5}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 10.49}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 17.07}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 3.29}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 9.08}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 13.65}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.3}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 3.7}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 12.96}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.66}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 3.29}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.93}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 7.87}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 11.46}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 3.28}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 178.49}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 51.17}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.97}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1147.17}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 11.7}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 7.76}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 5.24}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 17.04}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 7.61}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 7.88}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 23.63}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 20.2}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 21.25}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.99}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 2.6}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 13.13}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 3.89}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 23.6}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 4.96}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 11.81}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 5.16}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 71.68}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 6.18}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 5.16}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 32.49}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 3.65}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 49.35}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 5.13}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 3.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.63}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.89}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.59}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.63}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 12.6}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 70.55}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 99.75}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 10.5}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1110.2}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.47}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 164.07}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.63}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 5.86}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 49.88}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 6.43}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 3.33}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.89}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 27.54}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 5.97}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 6.2}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.24}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.5}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 11.8}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 56.44}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.71}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 66.83}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 17.05}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 105}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 61.69}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 5.25}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.63}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.63}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 94.47}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 20.35}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 121.94}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 177.19}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.63}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 51.19}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 3.94}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 114.45}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 8.57}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 28.88}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 89.18}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.63}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 33.16}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 4.61}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 9.11}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 17.13}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 8.99}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.59}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.73}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 5.25}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 26.5}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 51.19}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 36.75}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 3.61}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 5.98}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 59.05}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 45.8}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 70.6}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2089.89}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 9.86}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 7.24}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 143.33}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 194.92}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 19.05}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 9.08}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 13.55}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.86}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.89}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 262.5}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 62.99}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 46.87}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 4.38}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 52.5}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 94.42}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.37}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 48.01}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1149.77}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 187.11}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 6.57}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 2280.28}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 462}},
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