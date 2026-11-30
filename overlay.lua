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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 699.57, ["Fly"] = 1121, ["Ride"] = 810.9, ["Fly|Ride"] = 809.82, ["Neon"] = 5250, ["Neon|Ride"] = 3082.43, ["Neon|Fly|Ride"] = 2923.79, ["Mega|Fly|Ride"] = 26250}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 350.76, ["Fly"] = 502.77, ["Ride"] = 416.05, ["Fly|Ride"] = 452.82, ["Neon"] = 2801.92, ["Neon|Ride"] = 2294.25, ["Neon|Fly|Ride"] = 2361.19, ["Mega|Fly|Ride"] = 7984.45}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 4790.63, ["Ride"] = 5250, ["Fly|Ride"] = 4856.25, ["Neon"] = 25914.75, ["Neon|Fly|Ride"] = 25161.47, ["Mega|Fly|Ride"] = 63034.99}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 139.04, ["Ride"] = 187.68, ["Fly|Ride"] = 525, ["Neon"] = 880.22, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 1191.38, ["Mega|Fly|Ride"] = 5390.56}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 523.68, ["Fly"] = 525, ["Ride"] = 472.5, ["Fly|Ride"] = 511.87, ["Neon|Fly|Ride"] = 1338.75, ["Mega|Fly|Ride"] = 5906.25}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 6.86, ["Ride"] = 41.91, ["Fly|Ride"] = 103.69, ["Neon"] = 35.44, ["Neon|Ride"] = 56.75, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 252.18, ["Mega|Ride"] = 265.47, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.63, ["Fly"] = 31.54, ["Ride"] = 17.43, ["Fly|Ride"] = 45.87, ["Neon"] = 19.67, ["Neon|Fly"] = 50.11, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 77.32, ["Mega"] = 142.7, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 143.89, ["Mega|Fly|Ride"] = 259.72}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 105.3, ["Fly"] = 656.25, ["Ride"] = 99.82, ["Fly|Ride"] = 155.5, ["Neon"] = 459.38, ["Neon|Ride"] = 511.88, ["Neon|Fly|Ride"] = 670.69, ["Mega|Ride"] = 1891.07, ["Mega|Fly|Ride"] = 1853.45}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 32.82, ["Fly"] = 62.35, ["Ride"] = 47.29, ["Fly|Ride"] = 69.21, ["Neon"] = 276.32, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 203.23, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 735.51}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 15.25, ["Fly"] = 28.39, ["Ride"] = 26.25, ["Fly|Ride"] = 72.17, ["Neon"] = 131.65, ["Neon|Ride"] = 101.07, ["Neon|Fly|Ride"] = 168.11, ["Mega|Ride"] = 769.05, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 30.14, ["Fly"] = 399.24, ["Ride"] = 44.36, ["Fly|Ride"] = 103.89, ["Neon"] = 168.11, ["Neon|Ride"] = 201.56, ["Neon|Fly|Ride"] = 236.25, ["Mega|Ride"] = 983.36, ["Mega|Fly|Ride"] = 933.19}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 54.97}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 315, ["Fly"] = 334.69, ["Ride"] = 346.33, ["Fly|Ride"] = 380.63, ["Neon|Ride"] = 985.69, ["Neon|Fly|Ride"] = 1089.38, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 114.19, ["Fly"] = 97.13, ["Ride"] = 98.44, ["Fly|Ride"] = 135.34, ["Neon"] = 1401.49, ["Neon|Fly|Ride"] = 546.32, ["Mega|Fly|Ride"] = 1771.88}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.5, ["Ride"] = 78.75, ["Fly|Ride"] = 91.42, ["Neon"] = 28.39, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 79.86, ["Mega"] = 111.57, ["Mega|Ride"] = 181.85, ["Mega|Fly|Ride"] = 420.25}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 115.86, ["Fly"] = 124.69, ["Ride"] = 110.14, ["Fly|Ride"] = 164.32, ["Neon"] = 616.7, ["Neon|Ride"] = 631.29, ["Neon|Fly|Ride"] = 420, ["Mega|Fly|Ride"] = 1967.44}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.61, ["Fly"] = 21.76, ["Ride"] = 12.42, ["Fly|Ride"] = 38.06, ["Neon"] = 28.38, ["Neon|Fly"] = 98.77, ["Neon|Ride"] = 35.74, ["Neon|Fly|Ride"] = 71.01, ["Mega"] = 224.84, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 26.25, ["Fly"] = 140.44, ["Ride"] = 62.57, ["Fly|Ride"] = 91.88, ["Neon"] = 150.59, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 687.4, ["Mega|Ride"] = 618.33, ["Mega|Fly|Ride"] = 926.73}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 40.93}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 32.82, ["Ride"] = 89.1, ["Neon"] = 210, ["Mega"] = 1522.5, ["Mega|Fly|Ride"] = 3089.46}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 11.6, ["Fly"] = 42.05, ["Ride"] = 23.18, ["Fly|Ride"] = 140.79, ["Neon"] = 70.41, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 77.63, ["Neon|Fly|Ride"] = 132.07, ["Mega"] = 2664.34, ["Mega|Ride"] = 463.38, ["Mega|Fly|Ride"] = 618.6}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 30.19, ["Fly"] = 99.75, ["Ride"] = 49.79, ["Fly|Ride"] = 90.55, ["Neon"] = 255.97, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 236.78, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 764.84}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 41.68, ["Ride"] = 91.77, ["Fly|Ride"] = 124.2, ["Neon"] = 210, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 1671.94, ["Mega|Ride"] = 1247.06, ["Mega|Fly|Ride"] = 926.73}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 23.88, ["Ride"] = 38.11, ["Fly|Ride"] = 60.96, ["Neon"] = 131.25, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 309.94, ["Mega"] = 700.75, ["Mega|Ride"] = 588.34, ["Mega|Fly|Ride"] = 648.14}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 37.94, ["Fly"] = 95.62, ["Ride"] = 84.7, ["Fly|Ride"] = 137.64, ["Neon"] = 272.2, ["Neon|Ride"] = 342.57, ["Neon|Fly|Ride"] = 492.19, ["Mega|Ride"] = 3151.77, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.92, ["Fly"] = 17.07, ["Ride"] = 17.07, ["Fly|Ride"] = 37.91, ["Neon"] = 22.32, ["Neon|Fly"] = 42.04, ["Neon|Ride"] = 39.26, ["Neon|Fly|Ride"] = 81.79, ["Mega"] = 126, ["Mega|Fly"] = 421.18, ["Mega|Ride"] = 162.75, ["Mega|Fly|Ride"] = 217.72}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 285.58, ["Fly"] = 367.71, ["Ride"] = 309.94, ["Fly|Ride"] = 367.5, ["Neon"] = 1428.81, ["Neon|Ride"] = 2941.65, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 10366.12, ["Mega|Fly|Ride"] = 5406.27}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 13.13, ["Ride"] = 28.71, ["Fly|Ride"] = 134.49, ["Neon"] = 238.5, ["Neon|Ride"] = 304.5, ["Neon|Fly|Ride"] = 218.53, ["Mega"] = 826.82, ["Mega|Fly|Ride"] = 695.06}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 6.55, ["Fly"] = 38.06, ["Ride"] = 18.68, ["Fly|Ride"] = 39.94, ["Neon"] = 29.65, ["Neon|Fly"] = 89.25, ["Neon|Ride"] = 28.8, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 322.54, ["Mega|Ride"] = 224.84, ["Mega|Fly|Ride"] = 280.52}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 94.4, ["Fly"] = 83.53, ["Ride"] = 91.87, ["Fly|Ride"] = 108.94, ["Neon"] = 273, ["Neon|Ride"] = 275.27, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1891.07, ["Mega|Ride"] = 3088.97, ["Mega|Fly|Ride"] = 1891.07}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 15.74, ["Ride"] = 31.34, ["Fly|Ride"] = 115.5, ["Neon"] = 70.41, ["Neon|Ride"] = 92.69, ["Neon|Fly|Ride"] = 207.38, ["Mega"] = 697.6, ["Mega|Ride"] = 561.03, ["Mega|Fly|Ride"] = 618.6}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 210.94, ["Fly"] = 245.44, ["Ride"] = 195.56, ["Fly|Ride"] = 278.51, ["Neon"] = 772.52, ["Neon|Ride"] = 561.03, ["Neon|Fly|Ride"] = 767.82, ["Mega"] = 6303.51, ["Mega|Fly|Ride"] = 2506.71}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 26.13}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.1, ["Fly"] = 31.39, ["Ride"] = 19.69, ["Fly|Ride"] = 43.32, ["Neon"] = 19.98, ["Neon|Fly"] = 77.44, ["Neon|Ride"] = 42.05, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 157.5, ["Mega|Fly"] = 224.57, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 236.15}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 432.7, ["Ride"] = 439.69, ["Fly|Ride"] = 590.63, ["Neon"] = 2662.2, ["Neon|Ride"] = 2494.1, ["Neon|Fly|Ride"] = 2162.11, ["Mega|Ride"] = 52127.93, ["Mega|Fly|Ride"] = 9665.38}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 6.12, ["Fly"] = 31.29, ["Ride"] = 26.25, ["Fly|Ride"] = 71.65, ["Neon"] = 45.94, ["Neon|Fly"] = 140.79, ["Neon|Ride"] = 56.7, ["Neon|Fly|Ride"] = 210, ["Mega"] = 526.32, ["Mega|Ride"] = 557.87, ["Mega|Fly|Ride"] = 661.38}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 116.69, ["Ride"] = 102.36, ["Fly|Ride"] = 188.06, ["Neon"] = 687.1, ["Neon|Ride"] = 532.66, ["Neon|Fly|Ride"] = 524.26, ["Mega"] = 2381.68, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2178.92}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 35.44}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 23.63, ["Ride"] = 41.91, ["Fly|Ride"] = 262.5, ["Neon"] = 137.85, ["Neon|Ride"] = 245.85, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 546.32, ["Mega|Ride"] = 618.6, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 116.11, ["Ride"] = 123.04, ["Fly|Ride"] = 314.14, ["Neon"] = 697.6, ["Neon|Ride"] = 384.53, ["Neon|Fly|Ride"] = 695.01, ["Mega|Fly|Ride"] = 1916.25}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 99.2, ["Fly"] = 182.81, ["Ride"] = 141.72, ["Fly|Ride"] = 306.43, ["Neon"] = 393.37, ["Neon|Ride"] = 406.46, ["Neon|Fly|Ride"] = 524.97, ["Mega"] = 1680.95, ["Mega|Ride"] = 1281, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 49.73}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 62.57, ["Fly"] = 56.44, ["Ride"] = 52.5, ["Fly|Ride"] = 59.07, ["Neon|Ride"] = 276.86, ["Neon|Fly|Ride"] = 288.75, ["Mega|Fly|Ride"] = 1216.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 3.94, ["Ride"] = 44.26, ["Fly|Ride"] = 131.25, ["Neon"] = 28.39, ["Neon|Ride"] = 62.57, ["Neon|Fly|Ride"] = 237.45, ["Mega"] = 126.09, ["Mega|Fly"] = 267.75, ["Mega|Ride"] = 252.16, ["Mega|Fly|Ride"] = 286.13}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 303.19, ["Fly"] = 375.37, ["Ride"] = 297.94, ["Fly|Ride"] = 321.57, ["Neon|Ride"] = 1671.94, ["Neon|Fly|Ride"] = 1049.84, ["Mega|Fly|Ride"] = 4701.38}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 51.19, ["Fly"] = 99.75, ["Ride"] = 62.98, ["Fly|Ride"] = 73.12, ["Neon"] = 262.35, ["Neon|Fly"] = 298.83, ["Neon|Ride"] = 294.23, ["Neon|Fly|Ride"] = 350.9, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 3642.38, ["Fly"] = 3503.72, ["Ride"] = 3150, ["Fly|Ride"] = 2941.65, ["Neon"] = 15443.21}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 31.38, ["Fly"] = 140.79, ["Ride"] = 47.16, ["Fly|Ride"] = 91.88, ["Neon"] = 262.91, ["Neon|Ride"] = 164.06, ["Neon|Fly|Ride"] = 385.58, ["Mega"] = 1891.07, ["Mega|Ride"] = 1191.38, ["Mega|Fly|Ride"] = 1205.04}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 72.19, ["Ride"] = 104.03, ["Fly|Ride"] = 112.43, ["Neon"] = 309.25, ["Neon|Ride"] = 501.58, ["Neon|Fly|Ride"] = 561.03, ["Mega"] = 6303.51, ["Mega|Ride"] = 1853.45, ["Mega|Fly|Ride"] = 1532.71}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 30.28, ["Fly"] = 47.25, ["Ride"] = 45.93, ["Fly|Ride"] = 104.99, ["Neon"] = 129.94, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 141.38, ["Mega"] = 2598.75, ["Mega|Fly|Ride"] = 607.69}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 9.19}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 32.38, ["Ride"] = 78.07, ["Fly|Ride"] = 103.58, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 476.99, ["Mega|Fly|Ride"] = 1699.39}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 36.75}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 210, ["Ride"] = 309.28, ["Fly|Ride"] = 341.25, ["Mega|Fly|Ride"] = 5603.82}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 612.94, ["Ride"] = 597.19, ["Fly|Ride"] = 761.25, ["Neon|Ride"] = 2801.92, ["Neon|Fly|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 10926.07}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 4.65}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 29.43, ["Fly"] = 39.37, ["Ride"] = 31.49, ["Fly|Ride"] = 59.07, ["Neon"] = 193.43, ["Neon|Fly"] = 309.25, ["Neon|Ride"] = 156.18, ["Neon|Fly|Ride"] = 183.65, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 710.21}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 12.55}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 4734.85, ["Ride"] = 4184.25, ["Fly|Ride"] = 4526.71, ["Neon|Fly|Ride"] = 10106.25, ["Mega|Fly|Ride"] = 33340.27}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 10.07, ["Fly"] = 26.23, ["Ride"] = 18.64, ["Fly|Ride"] = 44.63, ["Neon"] = 59.07, ["Neon|Ride"] = 87.94, ["Neon|Fly|Ride"] = 168, ["Mega"] = 520.06, ["Mega|Ride"] = 328.02, ["Mega|Fly|Ride"] = 430.5}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 15.62, ["Fly"] = 78.81, ["Ride"] = 35.69, ["Fly|Ride"] = 77.8, ["Neon"] = 62.55, ["Neon|Ride"] = 95.29, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 700.75, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 449.67}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 84.27, ["Ride"] = 128.63, ["Fly|Ride"] = 157.5, ["Neon|Fly|Ride"] = 463.35}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 13.11, ["Ride"] = 28.39, ["Fly|Ride"] = 140.79, ["Neon"] = 74.82, ["Neon|Ride"] = 166.62, ["Neon|Fly|Ride"] = 350.9, ["Mega"] = 1121, ["Mega|Ride"] = 838.38, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 2151.43, ["Fly"] = 2241.96, ["Ride"] = 2227.25, ["Fly|Ride"] = 1828.32, ["Neon|Ride"] = 5323.33, ["Neon|Fly|Ride"] = 3739.32, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 31351.69, ["Fly"] = 26250, ["Ride"] = 24806.25, ["Fly|Ride"] = 22903.13, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 61778.41, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 189484.32}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 16.78, ["Fly"] = 393.75, ["Ride"] = 34.12, ["Fly|Ride"] = 91.83, ["Neon"] = 125.03, ["Neon|Ride"] = 178.38, ["Neon|Fly|Ride"] = 336.2, ["Mega"] = 1121, ["Mega|Ride"] = 735.42, ["Mega|Fly|Ride"] = 948.49}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 62.57, ["Ride"] = 27.56, ["Fly|Ride"] = 65.63, ["Neon"] = 18.35, ["Neon|Fly"] = 56.43, ["Neon|Ride"] = 37.84, ["Neon|Fly|Ride"] = 130.38, ["Mega"] = 103.69, ["Mega|Fly"] = 280.52, ["Mega|Ride"] = 144.27, ["Mega|Fly|Ride"] = 242.8}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 23.47}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 5.92, ["Ride"] = 26.21, ["Fly|Ride"] = 140.79, ["Neon"] = 40.14, ["Neon|Ride"] = 124.32, ["Neon|Fly|Ride"] = 132.4, ["Mega"] = 183.74, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 276.94}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 730.2, ["Ride"] = 694.44, ["Fly|Ride"] = 754.69, ["Neon|Fly|Ride"] = 2622.38, ["Mega"] = 11206.59, ["Mega|Fly|Ride"] = 9722.11}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 909.57, ["Ride"] = 866.25, ["Fly|Ride"] = 874.13, ["Neon|Fly|Ride"] = 3873.52, ["Mega|Fly|Ride"] = 13437.43}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 25.24, ["Fly"] = 56.75, ["Ride"] = 31.5, ["Fly|Ride"] = 65.63, ["Neon"] = 139.68, ["Neon|Ride"] = 140.79, ["Neon|Fly|Ride"] = 267.91, ["Mega|Fly|Ride"] = 628.38}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 26.21}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 37.77, ["Fly"] = 109.73, ["Ride"] = 54.89, ["Fly|Ride"] = 155.21, ["Neon|Ride"] = 376.19, ["Neon|Fly|Ride"] = 342.5, ["Mega|Ride"] = 1680.95, ["Mega|Fly|Ride"] = 1598.63}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 73.7, ["Fly"] = 91.88, ["Ride"] = 71.46, ["Fly|Ride"] = 195.57, ["Neon"] = 357.2, ["Neon|Ride"] = 463.35, ["Neon|Fly|Ride"] = 771.15, ["Mega"] = 981.26, ["Mega|Ride"] = 1680.95, ["Mega|Fly|Ride"] = 1121.82}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 3.23, ["Fly"] = 20.34, ["Ride"] = 16.83, ["Fly|Ride"] = 38.04, ["Neon"] = 35.44, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 238.5, ["Mega|Fly|Ride"] = 397.68}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 65.21, ["Fly"] = 81.97, ["Ride"] = 64.3, ["Fly|Ride"] = 104.9, ["Neon"] = 1121, ["Neon|Ride"] = 284.81, ["Neon|Fly|Ride"] = 244.39, ["Mega|Fly|Ride"] = 1010.63}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.63, ["Ride"] = 34.13, ["Fly|Ride"] = 94.57, ["Neon"] = 23.07, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 156.19, ["Mega"] = 137.82, ["Mega|Fly"] = 336.2, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 350.9}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.03, ["Fly"] = 65.63, ["Ride"] = 28.39, ["Fly|Ride"] = 56.75, ["Neon"] = 147, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 603.05}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 18.38, ["Ride"] = 140.79, ["Fly|Ride"] = 113.48, ["Neon"] = 210.13, ["Neon|Ride"] = 342.88, ["Neon|Fly|Ride"] = 695.63, ["Mega|Fly|Ride"] = 903.52}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 10.06, ["Fly"] = 31.66, ["Ride"] = 40.56, ["Fly|Ride"] = 69.57, ["Neon"] = 103.69, ["Neon|Ride"] = 90.92, ["Neon|Fly|Ride"] = 182.81, ["Mega"] = 1050.59, ["Mega|Ride"] = 840.57, ["Mega|Fly|Ride"] = 540.02}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 5463.72, ["Ride"] = 4828.47, ["Fly|Ride"] = 3937.5, ["Neon"] = 26615.48, ["Neon|Fly|Ride"] = 23166.62}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 219.19, ["Fly"] = 216.56, ["Ride"] = 198.19, ["Fly|Ride"] = 249.38, ["Neon|Fly|Ride"] = 511.77, ["Mega|Fly|Ride"] = 1926.15}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 23.99, ["Fly"] = 52.49, ["Ride"] = 44.26, ["Fly|Ride"] = 76.13, ["Neon"] = 65.62, ["Neon|Fly"] = 104.62, ["Neon|Ride"] = 69.51, ["Neon|Fly|Ride"] = 157.4, ["Mega"] = 223.13, ["Mega|Fly"] = 397.04, ["Mega|Ride"] = 246.65, ["Mega|Fly|Ride"] = 331.35}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 40.56, ["Ride"] = 19.88, ["Fly|Ride"] = 84.07, ["Neon"] = 24.94, ["Neon|Ride"] = 74.61}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 32.01, ["Fly"] = 147.13, ["Ride"] = 47.25, ["Fly|Ride"] = 105, ["Neon"] = 114.19, ["Neon|Fly"] = 332.41, ["Neon|Ride"] = 125.21, ["Neon|Fly|Ride"] = 261.17, ["Mega"] = 218.53, ["Mega|Ride"] = 378.78, ["Mega|Fly|Ride"] = 496.13}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 18571.88, ["Ride"] = 11082.75, ["Fly|Ride"] = 11536.88, ["Neon|Fly|Ride"] = 23625, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 126.1, ["Ride"] = 150.88, ["Fly|Ride"] = 229.69, ["Neon"] = 1389.83, ["Neon|Fly|Ride"] = 1065.3, ["Mega"] = 2941.65, ["Mega|Fly|Ride"] = 3089.46}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 46.71, ["Fly"] = 459.38, ["Ride"] = 49.88, ["Fly|Ride"] = 82.6, ["Neon|Fly"] = 463.3, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 341.25, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 9.19, ["Ride"] = 23.16, ["Fly|Ride"] = 70.41, ["Neon"] = 72.19, ["Neon|Ride"] = 82.67, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 2521.41, ["Mega|Ride"] = 460.18, ["Mega|Fly|Ride"] = 419.2}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 334.69, ["Fly"] = 842.44, ["Ride"] = 376.69, ["Fly|Ride"] = 465.04, ["Neon"] = 1385.79, ["Neon|Ride"] = 1168.13, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 5118.75, ["Mega|Fly|Ride"] = 5039.77}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 4.23, ["Fly"] = 57.75, ["Ride"] = 22.32, ["Fly|Ride"] = 140.79, ["Neon"] = 40.69, ["Neon|Ride"] = 84.07, ["Mega"] = 123.3, ["Mega|Fly"] = 278.37, ["Mega|Ride"] = 246.93, ["Mega|Fly|Ride"] = 232.15}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 110.08, ["Fly"] = 210.13, ["Ride"] = 118.13, ["Fly|Ride"] = 183.75, ["Neon"] = 449.67, ["Neon|Ride"] = 360.59, ["Neon|Fly|Ride"] = 413.44, ["Mega"] = 2163.9, ["Mega|Fly|Ride"] = 1533.77}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 10.12, ["Fly"] = 17.07, ["Ride"] = 14.44, ["Fly|Ride"] = 30.19, ["Neon|Ride"] = 102.33, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 2521.41, ["Mega|Fly|Ride"] = 359.31}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 8.33}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 57.75, ["Ride"] = 136.59, ["Fly|Ride"] = 525, ["Neon"] = 231.66, ["Neon|Fly"] = 1680.95, ["Neon|Ride"] = 351.96, ["Neon|Fly|Ride"] = 561.03, ["Mega|Ride"] = 1390.1, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 13.79, ["Ride"] = 36.79, ["Fly|Ride"] = 87.22, ["Neon"] = 91.88, ["Neon|Ride"] = 112.43, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 667.14, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 31.5}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 22.02, ["Fly"] = 210, ["Ride"] = 49.73, ["Fly|Ride"] = 141.31, ["Neon"] = 154.74, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 214.33, ["Mega"] = 1543.5, ["Mega|Ride"] = 945.54, ["Mega|Fly|Ride"] = 561.03}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.35, ["Ride"] = 24.19, ["Neon"] = 16.83, ["Neon|Ride"] = 137.64, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 106.32, ["Mega|Ride"] = 256.36, ["Mega|Fly|Ride"] = 397.14}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 13.13, ["Ride"] = 27.61, ["Fly|Ride"] = 76.39, ["Neon"] = 212.1, ["Neon|Ride"] = 154.88, ["Neon|Fly|Ride"] = 112.43, ["Mega"] = 699.7, ["Mega|Ride"] = 618.6, ["Mega|Fly|Ride"] = 465.43}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 328.13, ["Fly"] = 437.75, ["Ride"] = 262.5, ["Fly|Ride"] = 367.5, ["Neon|Fly|Ride"] = 1312.5, ["Mega"] = 8404.68, ["Mega|Fly|Ride"] = 6950.41}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 37.84, ["Ride"] = 45.05, ["Fly|Ride"] = 123.59, ["Neon"] = 190.4, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 1049.54, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 43.82, ["Fly"] = 104.03, ["Ride"] = 69.72, ["Fly|Ride"] = 94.5, ["Neon"] = 210.13, ["Neon|Fly"] = 210.13, ["Neon|Ride"] = 280.62, ["Neon|Fly|Ride"] = 656.25, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 717.56}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 15.26, ["Fly"] = 56.75, ["Ride"] = 49.23, ["Fly|Ride"] = 85.32, ["Neon"] = 94.5, ["Neon|Ride"] = 196.77, ["Neon|Fly|Ride"] = 230.42, ["Mega"] = 444.42, ["Mega|Ride"] = 336, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11120.6, ["Ride"] = 11089.32, ["Fly|Ride"] = 7875, ["Neon|Fly|Ride"] = 14122.5, ["Mega|Fly|Ride"] = 39372.9}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1557.34, ["Fly"] = 1919.43, ["Ride"] = 1575, ["Fly|Ride"] = 1351.88, ["Neon|Fly|Ride"] = 4200, ["Mega|Fly|Ride"] = 17062.5}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 419.2, ["Ride"] = 401.98, ["Fly|Ride"] = 561.03, ["Neon"] = 1401.95, ["Neon|Ride"] = 1302.73, ["Neon|Fly|Ride"] = 1260.71, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6024.05}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 12.17, ["Fly"] = 22.05, ["Ride"] = 17.07, ["Fly|Ride"] = 34.35, ["Neon"] = 140.79, ["Neon|Ride"] = 108.23, ["Neon|Fly|Ride"] = 246.18, ["Mega|Fly|Ride"] = 603.05}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.92, ["Fly"] = 131.25, ["Ride"] = 42.05, ["Fly|Ride"] = 105, ["Neon"] = 24.92, ["Neon|Ride"] = 27.64, ["Mega"] = 144.37, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 274.11}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 28.41, ["Fly"] = 29.19, ["Ride"] = 39.34, ["Fly|Ride"] = 74.69, ["Neon"] = 182.44, ["Neon|Ride"] = 136.49, ["Neon|Fly|Ride"] = 144.38, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.63, ["Fly"] = 21.04, ["Ride"] = 17.38, ["Fly|Ride"] = 28.43, ["Neon"] = 19.69, ["Neon|Fly"] = 53.29, ["Neon|Ride"] = 35.74, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 221.82, ["Mega|Ride"] = 238.5, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 210, ["Fly"] = 294.18, ["Ride"] = 239.85, ["Fly|Ride"] = 261.19, ["Neon|Ride"] = 1088.71, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 4479.7}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 26.25, ["Fly"] = 56.75, ["Ride"] = 33.69, ["Fly|Ride"] = 69.57, ["Neon"] = 121.23, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 160.07, ["Mega|Ride"] = 586.24, ["Mega|Fly|Ride"] = 656.24}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 7.93, ["Fly"] = 18.66, ["Ride"] = 18.55, ["Fly|Ride"] = 32.82, ["Neon|Fly"] = 119.44, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 420.25, ["Mega|Ride"] = 578.88, ["Mega|Fly|Ride"] = 343.55}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 507.45, ["Fly"] = 656.25, ["Ride"] = 484.32, ["Fly|Ride"] = 616.7, ["Mega|Fly|Ride"] = 8740.86}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1293.28, ["Ride"] = 1047.89, ["Fly|Ride"] = 1305.94, ["Neon"] = 6177.76, ["Neon|Fly|Ride"] = 3570, ["Mega|Fly|Ride"] = 14583.16}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 56.88, ["Fly"] = 136.59, ["Ride"] = 65.44, ["Fly|Ride"] = 87.66, ["Neon"] = 561.03, ["Neon|Ride"] = 414.75, ["Neon|Fly|Ride"] = 301.53, ["Mega|Fly|Ride"] = 1312.49}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 150.94, ["Fly"] = 232.74, ["Ride"] = 163.87, ["Fly|Ride"] = 224.44, ["Neon"] = 735.42, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 570.97, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 28.19, ["Ride"] = 23.47, ["Fly|Ride"] = 98.77, ["Neon"] = 183.75, ["Neon|Ride"] = 260.56, ["Mega|Ride"] = 926.73, ["Mega|Fly|Ride"] = 981.26}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 105.52, ["Ride"] = 141.1, ["Fly|Ride"] = 250.06, ["Neon"] = 1541.23, ["Neon|Ride"] = 1260.71, ["Neon|Fly|Ride"] = 1680.95, ["Mega|Fly|Ride"] = 4202.35}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1534.32, ["Fly"] = 1675.69, ["Ride"] = 1387.95, ["Fly|Ride"] = 1905.78, ["Neon|Fly|Ride"] = 6562.49, ["Mega|Fly|Ride"] = 31817.75}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 60.53, ["Ride"] = 65.63, ["Fly|Ride"] = 104.03, ["Neon"] = 284.81, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 256.36, ["Mega"] = 1962.5, ["Mega|Ride"] = 2311.3, ["Mega|Fly|Ride"] = 2087.52}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 511.88, ["Fly"] = 675.93, ["Ride"] = 525, ["Fly|Ride"] = 610.02, ["Neon|Fly|Ride"] = 1154.34, ["Mega|Fly|Ride"] = 2977.7}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 49.4, ["Fly"] = 49.33, ["Ride"] = 41.97, ["Fly|Ride"] = 77.76, ["Neon"] = 210.13, ["Neon|Ride"] = 140.78, ["Neon|Fly|Ride"] = 224.84, ["Mega|Fly|Ride"] = 1120.98}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.63, ["Fly"] = 18.36, ["Ride"] = 15.73, ["Fly|Ride"] = 39.38, ["Neon"] = 19.59, ["Neon|Fly"] = 46.34, ["Neon|Ride"] = 28.32, ["Neon|Fly|Ride"] = 66.92, ["Mega"] = 135.19, ["Mega|Ride"] = 155.5, ["Mega|Fly|Ride"] = 215.25}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 41.5, ["Ride"] = 66.94, ["Fly|Ride"] = 252, ["Neon"] = 1121, ["Neon|Ride"] = 771.15, ["Mega"] = 1390.1, ["Mega|Fly|Ride"] = 1253.97}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 446.25, ["Fly"] = 926.73, ["Ride"] = 492.19, ["Fly|Ride"] = 498.75, ["Neon"] = 1443.75, ["Neon|Ride"] = 1864.8, ["Neon|Fly|Ride"] = 1470, ["Mega|Fly|Ride"] = 5393.71}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 643.13, ["Ride"] = 574.88, ["Fly|Ride"] = 728.44, ["Neon"] = 8404.68, ["Neon|Fly|Ride"] = 2031.85, ["Mega|Fly|Ride"] = 10039.85}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 11.82, ["Fly"] = 19.69, ["Ride"] = 17.31, ["Fly|Ride"] = 32.8, ["Neon"] = 105.08, ["Neon|Ride"] = 83.61, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 618.12}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.56, ["Ride"] = 17.07, ["Fly|Ride"] = 75.66, ["Neon"] = 51, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 420.25, ["Mega"] = 700.75, ["Mega|Ride"] = 449.72, ["Mega|Fly|Ride"] = 473.83}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.91, ["Ride"] = 19.59, ["Fly|Ride"] = 50.45, ["Neon"] = 18.04, ["Neon|Fly"] = 112.46, ["Neon|Ride"] = 31.54, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 120.44, ["Mega|Ride"] = 157.31, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 35.44, ["Fly"] = 50.51, ["Ride"] = 33.43, ["Fly|Ride"] = 90.37, ["Neon|Ride"] = 168.11, ["Neon|Fly|Ride"] = 216.25, ["Mega|Fly|Ride"] = 786.72}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 26.7, ["Ride"] = 51.19, ["Fly|Ride"] = 525, ["Neon"] = 348.99, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega|Fly|Ride"] = 1405.25}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 11.22, ["Fly"] = 52.5, ["Ride"] = 26.7, ["Fly|Ride"] = 85.31, ["Neon"] = 70.49, ["Neon|Fly"] = 119.78, ["Neon|Ride"] = 72.11, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 656.25, ["Mega|Ride"] = 295.32, ["Mega|Fly|Ride"] = 357.78}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 27.57, ["Fly"] = 98.77, ["Ride"] = 39.57, ["Fly|Ride"] = 72.17, ["Neon"] = 185.33, ["Neon|Ride"] = 174.71, ["Neon|Fly|Ride"] = 210, ["Mega"] = 2100, ["Mega|Ride"] = 1204.74, ["Mega|Fly|Ride"] = 826.82}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.61, ["Fly"] = 26.25, ["Ride"] = 16.83, ["Fly|Ride"] = 41.97, ["Neon"] = 28.41, ["Neon|Ride"] = 31.29, ["Neon|Fly|Ride"] = 104.9, ["Mega"] = 245.85, ["Mega|Ride"] = 224.75, ["Mega|Fly|Ride"] = 406.59}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.92, ["Fly"] = 18.47, ["Ride"] = 26.59, ["Fly|Ride"] = 73.15, ["Neon"] = 19.79, ["Neon|Fly"] = 155.21, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 139.01, ["Mega"] = 231.69, ["Mega|Fly"] = 1401.49, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 24.33, ["Fly"] = 39.37, ["Ride"] = 36.86, ["Fly|Ride"] = 74.82, ["Neon"] = 417.6, ["Neon|Ride"] = 223.37, ["Neon|Fly|Ride"] = 140.79, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1575, ["Fly"] = 1822.38, ["Ride"] = 1575, ["Fly|Ride"] = 1443.75, ["Neon"] = 6641.03, ["Neon|Ride"] = 5197.24, ["Neon|Fly|Ride"] = 3150, ["Mega|Fly|Ride"] = 14003.07}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 418.69, ["Fly"] = 558.02, ["Ride"] = 456.75, ["Fly|Ride"] = 525, ["Neon"] = 3088.89, ["Neon|Ride"] = 2381.68, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 7218.75}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 229.68, ["Ride"] = 274.32, ["Fly|Ride"] = 306.78, ["Neon"] = 1540.35, ["Neon|Ride"] = 1545.23, ["Neon|Fly|Ride"] = 1311.19, ["Mega|Fly|Ride"] = 5323.33}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 39.69}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 28.41, ["Fly"] = 65.63, ["Ride"] = 45.94, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 378.23, ["Neon|Fly|Ride"] = 418.98, ["Mega"] = 1220.98, ["Mega|Fly|Ride"] = 940.29}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 28436.14, ["Fly"] = 20998.69, ["Ride"] = 34781.25, ["Fly|Ride"] = 15748.69, ["Neon|Fly|Ride"] = 36748.69, ["Mega|Fly|Ride"] = 89250}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 195.46, ["Fly"] = 232.2, ["Ride"] = 191.2, ["Fly|Ride"] = 277.6, ["Neon"] = 914.99, ["Neon|Fly"] = 1091.02, ["Neon|Ride"] = 633.21, ["Neon|Fly|Ride"] = 564.38, ["Mega"] = 6303.51, ["Mega|Ride"] = 4062.62, ["Mega|Fly|Ride"] = 2046.6}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 140.79, ["Ride"] = 294.58, ["Neon|Fly|Ride"] = 1699.29}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 88.5, ["Fly"] = 420.25, ["Ride"] = 81.48, ["Fly|Ride"] = 189, ["Neon"] = 495.71, ["Neon|Ride"] = 417.37, ["Neon|Fly|Ride"] = 377.25, ["Mega"] = 1962.5, ["Mega|Fly|Ride"] = 2104.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 11.81, ["Fly"] = 27.57, ["Ride"] = 26.17, ["Fly|Ride"] = 77.67, ["Neon"] = 98.73, ["Neon|Ride"] = 137.86, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 622.13}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3937.39, ["Ride"] = 4173.75, ["Fly|Ride"] = 3675, ["Neon|Ride"] = 14008.5, ["Neon|Fly|Ride"] = 13125}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 23.61, ["Fly"] = 43.32, ["Ride"] = 28.65, ["Fly|Ride"] = 53.12, ["Neon"] = 84.07, ["Neon|Ride"] = 185.35, ["Neon|Fly|Ride"] = 145.69, ["Mega|Fly|Ride"] = 570.94}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 39.6, ["Fly"] = 54.46, ["Ride"] = 39.38, ["Fly|Ride"] = 77.44, ["Neon|Ride"] = 271.07, ["Neon|Fly|Ride"] = 289.59, ["Mega|Fly|Ride"] = 1680}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 525, ["Fly"] = 756.44, ["Ride"] = 551.23, ["Fly|Ride"] = 526.25, ["Neon"] = 1574.97, ["Neon|Ride"] = 1501.39, ["Neon|Fly|Ride"] = 1650.8, ["Mega"] = 6303.51, ["Mega|Fly|Ride"] = 3806.25}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 11.34, ["Fly"] = 23.14, ["Ride"] = 18.69, ["Fly|Ride"] = 48.56, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 10.5, ["Ride"] = 28.39, ["Fly|Ride"] = 50.45, ["Neon"] = 43.32, ["Neon|Ride"] = 111.57, ["Mega"] = 418.15}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 99.1, ["Ride"] = 122.19, ["Fly|Ride"] = 165.37, ["Neon"] = 1019.82, ["Neon|Ride"] = 546.32, ["Neon|Fly|Ride"] = 561.03, ["Mega|Fly|Ride"] = 2964.76}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 19.69, ["Fly"] = 94.06, ["Ride"] = 59.05, ["Fly|Ride"] = 163.74, ["Neon"] = 51.19, ["Neon|Fly"] = 126.09, ["Neon|Ride"] = 131.85, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 245.88, ["Mega|Fly"] = 463.38, ["Mega|Ride"] = 227.72, ["Mega|Fly|Ride"] = 419.99}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3025.32, ["Ride"] = 3281.25, ["Fly|Ride"] = 2939.95, ["Neon"] = 12354.34, ["Neon|Ride"] = 16990.4, ["Neon|Fly|Ride"] = 8086.6, ["Mega"] = 63034.99, ["Mega|Fly|Ride"] = 38445.75}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 38.07, ["Fly"] = 210, ["Ride"] = 45.94, ["Fly|Ride"] = 98.77, ["Neon"] = 161.8, ["Neon|Ride"] = 210.13, ["Neon|Fly|Ride"] = 309.28, ["Mega|Fly|Ride"] = 822.62}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7304.07, ["Fly"] = 7875, ["Ride"] = 7423.43, ["Fly|Ride"] = 5906.25, ["Neon|Ride"] = 18037.55, ["Neon|Fly|Ride"] = 15750, ["Mega|Fly|Ride"] = 60932.78}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.63, ["Fly"] = 13.52, ["Ride"] = 12.63, ["Fly|Ride"] = 28.12, ["Neon"] = 22.32, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 31.43, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 144.38, ["Mega|Ride"] = 196.47, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 16.73, ["Fly"] = 35.33, ["Ride"] = 24.19, ["Fly|Ride"] = 52.5, ["Neon|Fly"] = 490.64, ["Neon|Ride"] = 280.88, ["Neon|Fly|Ride"] = 504.3, ["Mega|Ride"] = 1335.49, ["Mega|Fly|Ride"] = 926.73}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 13.13, ["Ride"] = 27.93, ["Fly|Ride"] = 91.88, ["Neon"] = 139.01, ["Neon|Ride"] = 153.57, ["Neon|Fly|Ride"] = 182.81, ["Mega|Ride"] = 729.6, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 18.47, ["Fly"] = 254.63, ["Ride"] = 49.08, ["Fly|Ride"] = 124.68, ["Neon"] = 105, ["Neon|Ride"] = 140.79, ["Neon|Fly|Ride"] = 210.13, ["Mega"] = 735, ["Mega|Ride"] = 1680.95, ["Mega|Fly|Ride"] = 884.86}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 12.28, ["Fly"] = 22.01, ["Ride"] = 19.44, ["Fly|Ride"] = 32.81, ["Neon"] = 115.83, ["Neon|Ride"] = 98.44, ["Neon|Fly|Ride"] = 123.96, ["Mega"] = 2521.41, ["Mega|Fly|Ride"] = 618.6}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 2688.74}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 22.15}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 176.98, ["Fly"] = 336.2, ["Ride"] = 301.88, ["Fly|Ride"] = 348.8, ["Neon|Ride"] = 1752.39, ["Neon|Fly|Ride"] = 1050.59}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 18.38, ["Fly"] = 130.28, ["Ride"] = 39.37, ["Fly|Ride"] = 98.44, ["Neon"] = 134.49, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 328.48, ["Mega"] = 805.81, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 555.19}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 11.63}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 6.57, ["Ride"] = 126.09, ["Fly|Ride"] = 70.41, ["Neon"] = 70.88, ["Neon|Ride"] = 182.81, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 840.48}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2336.25}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 145.46, ["Ride"] = 192.27, ["Fly|Ride"] = 262.5, ["Neon"] = 711.14, ["Neon|Ride"] = 918.73, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1653.63}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 90.54, ["Ride"] = 112.43, ["Fly|Ride"] = 420.25, ["Neon"] = 772.52, ["Neon|Ride"] = 262.86, ["Neon|Fly|Ride"] = 945.54, ["Mega"] = 1390.1, ["Mega|Ride"] = 2101.18, ["Mega|Fly|Ride"] = 1307.25}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 168, ["Fly"] = 280.52, ["Ride"] = 157.5, ["Fly|Ride"] = 196.77, ["Neon"] = 820.32, ["Neon|Ride"] = 864.94, ["Neon|Fly|Ride"] = 813.75, ["Mega|Fly|Ride"] = 2926.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 935.5, ["Fly"] = 2521.41, ["Ride"] = 1049.99, ["Fly|Ride"] = 1047.37, ["Neon|Fly|Ride"] = 4515, ["Mega|Fly|Ride"] = 21010.62}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 13.12, ["Ride"] = 41, ["Fly|Ride"] = 86.63, ["Neon"] = 105, ["Neon|Ride"] = 155.24, ["Neon|Fly|Ride"] = 231.68, ["Mega"] = 926.73, ["Mega|Fly|Ride"] = 687.1}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 510.56, ["Fly"] = 2100, ["Ride"] = 551.25, ["Fly|Ride"] = 721.88, ["Neon|Ride"] = 2231.25, ["Neon|Fly|Ride"] = 4016.18, ["Mega|Fly|Ride"] = 9806.15}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 41.52}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 13.13, ["Fly"] = 144.38, ["Ride"] = 24.94, ["Fly|Ride"] = 98.44, ["Neon"] = 61.04, ["Neon|Ride"] = 155.24, ["Neon|Fly|Ride"] = 252.16, ["Mega"] = 393.37, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 7.22, ["Fly"] = 347.52, ["Ride"] = 25.47, ["Fly|Ride"] = 83.02, ["Neon"] = 47.25, ["Neon|Ride"] = 63, ["Neon|Fly|Ride"] = 203.82, ["Mega"] = 280.52, ["Mega|Ride"] = 386.92, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 57.74}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 21, ["Ride"] = 26.25, ["Fly|Ride"] = 62.36, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 222.42, ["Mega|Ride"] = 1191.38, ["Mega|Fly|Ride"] = 1153.56}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 28.88, ["Fly"] = 35.93, ["Ride"] = 44.24, ["Fly|Ride"] = 46.34, ["Neon"] = 138.99, ["Neon|Fly"] = 240.92, ["Neon|Ride"] = 168.11, ["Neon|Fly|Ride"] = 274.32, ["Mega"] = 1373.13, ["Mega|Ride"] = 957.1, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5053.13, ["Fly"] = 11206.59, ["Ride"] = 6036.19, ["Fly|Ride"] = 4684.32, ["Neon|Fly|Ride"] = 9712.49, ["Mega|Fly|Ride"] = 35437.5}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 10.18, ["Fly"] = 31.18, ["Ride"] = 26.25, ["Fly|Ride"] = 104.98, ["Neon"] = 56.43, ["Neon|Fly"] = 136.68, ["Neon|Ride"] = 85.24, ["Neon|Fly|Ride"] = 155.22, ["Mega"] = 337.73, ["Mega|Ride"] = 309.25, ["Mega|Fly|Ride"] = 420.25}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 24.29}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 85.32, ["Fly"] = 371.91, ["Ride"] = 131.25, ["Fly|Ride"] = 157.5, ["Neon"] = 417.38, ["Neon|Ride"] = 347.61, ["Neon|Fly|Ride"] = 475.13, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 52.49, ["Fly"] = 183.75, ["Ride"] = 65.63, ["Fly|Ride"] = 164.49, ["Neon"] = 235.09, ["Neon|Ride"] = 336.2, ["Neon|Fly|Ride"] = 524.99, ["Mega|Ride"] = 1328.7, ["Mega|Fly|Ride"] = 1038.83}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 19.58, ["Fly"] = 70.59, ["Ride"] = 26.25, ["Fly|Ride"] = 49.88, ["Neon"] = 140.79, ["Neon|Ride"] = 123.96, ["Neon|Fly|Ride"] = 174.41, ["Mega|Ride"] = 504.3, ["Mega|Fly|Ride"] = 484.32}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.93, ["Fly"] = 31.49, ["Ride"] = 24.99, ["Fly|Ride"] = 52.5, ["Neon"] = 27.46, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 120.74, ["Mega"] = 124.69, ["Mega|Ride"] = 161.22, ["Mega|Fly|Ride"] = 242.82}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 8.81, ["Fly"] = 126.09, ["Ride"] = 21, ["Fly|Ride"] = 52.34, ["Neon"] = 45.94, ["Neon|Ride"] = 55.13, ["Neon|Fly|Ride"] = 147.36, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 19.69, ["Fly"] = 20.96, ["Ride"] = 24.19, ["Fly|Ride"] = 48.35, ["Neon"] = 208.69, ["Neon|Fly"] = 168.11, ["Neon|Ride"] = 62.01, ["Neon|Fly|Ride"] = 150.89, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 209.08}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 15.78, ["Ride"] = 98.44, ["Neon"] = 88.47, ["Neon|Ride"] = 105.08, ["Mega"] = 926.73, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 613.55}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 102.22, ["Ride"] = 360.36, ["Fly|Ride"] = 361.41}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 26.24, ["Ride"] = 65.63, ["Fly|Ride"] = 107.23, ["Neon"] = 140.79, ["Neon|Ride"] = 325.5, ["Neon|Fly|Ride"] = 398.48, ["Mega"] = 984.37, ["Mega|Ride"] = 1155.66, ["Mega|Fly|Ride"] = 917.44}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 656.25, ["Fly"] = 731.07, ["Ride"] = 616.87, ["Fly|Ride"] = 619.5, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 6300}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 221.71, ["Ride"] = 262.5, ["Fly|Ride"] = 262.16, ["Neon"] = 966.55, ["Neon|Fly"] = 1374.77, ["Neon|Ride"] = 1050.59, ["Neon|Fly|Ride"] = 1065.3, ["Mega"] = 8264.95, ["Mega|Ride"] = 4054.41, ["Mega|Fly|Ride"] = 4326.62}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 74.82}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 8.08, ["Fly"] = 23.63, ["Ride"] = 17.38, ["Fly|Ride"] = 39.52, ["Neon"] = 39.38, ["Neon|Ride"] = 112.6, ["Neon|Fly|Ride"] = 115.84, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 379.32}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 296.63, ["Fly"] = 600.08, ["Ride"] = 301.88, ["Fly|Ride"] = 418.59, ["Neon"] = 1143.06, ["Neon|Ride"] = 905.63, ["Neon|Fly|Ride"] = 1089.64, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 11.82}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 56.75, ["Fly"] = 140.79, ["Ride"] = 147.41, ["Fly|Ride"] = 241.5, ["Neon"] = 472.38, ["Neon|Fly"] = 1281.72, ["Neon|Ride"] = 486.46, ["Neon|Fly|Ride"] = 519.75, ["Mega"] = 1680.95, ["Mega|Ride"] = 2163.9, ["Mega|Fly|Ride"] = 1770.09}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 125.99, ["Ride"] = 135.19, ["Fly|Ride"] = 216.83, ["Neon|Ride"] = 997.5, ["Neon|Fly|Ride"] = 876.72}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 4.97, ["Ride"] = 26.25, ["Fly|Ride"] = 216.6, ["Neon"] = 31.16, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 168.11, ["Mega"] = 240.19, ["Mega|Ride"] = 463.38, ["Mega|Fly|Ride"] = 392.44}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 14.41, ["Fly"] = 40.69, ["Ride"] = 23.14, ["Fly|Ride"] = 105.08, ["Neon"] = 99.62, ["Neon|Ride"] = 141.39, ["Neon|Fly|Ride"] = 231.3, ["Mega|Ride"] = 735.42, ["Mega|Fly|Ride"] = 618.6}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 15.74, ["Ride"] = 48.69, ["Fly|Ride"] = 144.37, ["Neon"] = 163.87, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 182.81, ["Mega"] = 328.13, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 489.59}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 4.15, ["Fly"] = 99.23, ["Ride"] = 47.12, ["Fly|Ride"] = 262.5, ["Neon"] = 19.59, ["Neon|Fly"] = 69.57, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 155.5, ["Mega"] = 115.49, ["Mega|Fly"] = 189, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 262.38}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 223.13, ["Fly"] = 420.25, ["Ride"] = 261.19, ["Fly|Ride"] = 399, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 6303.51}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 60.96, ["Fly"] = 126.09, ["Ride"] = 126, ["Fly|Ride"] = 216.57, ["Neon"] = 420, ["Neon|Ride"] = 415, ["Neon|Fly|Ride"] = 583.09, ["Mega"] = 1470.83, ["Mega|Ride"] = 1575.9, ["Mega|Fly|Ride"] = 1617.92}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 72.1, ["Ride"] = 68.25, ["Fly|Ride"] = 133.44, ["Neon"] = 546.32, ["Neon|Ride"] = 367.5, ["Neon|Fly|Ride"] = 430.5, ["Mega"] = 1606.7, ["Mega|Ride"] = 1659, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 15.74, ["Fly"] = 52.5, ["Ride"] = 50.18, ["Fly|Ride"] = 126.09, ["Neon"] = 210.13, ["Neon|Ride"] = 588.45, ["Neon|Fly|Ride"] = 489.59, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 15.74, ["Ride"] = 27.41, ["Fly|Ride"] = 65.54, ["Neon"] = 101.94, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 153.34, ["Mega"] = 417.38, ["Mega|Fly"] = 525, ["Mega|Ride"] = 266.86, ["Mega|Fly|Ride"] = 520.24}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.63, ["Fly"] = 70.41, ["Ride"] = 20.98, ["Fly|Ride"] = 59.59, ["Neon"] = 19.67, ["Neon|Ride"] = 35.74, ["Neon|Fly|Ride"] = 136.59, ["Mega"] = 124.69, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 218.54}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 918.74, ["Fly"] = 1074.47, ["Ride"] = 875.44, ["Fly|Ride"] = 826.66, ["Neon"] = 2760.95, ["Neon|Ride"] = 2326.88, ["Neon|Fly|Ride"] = 2178.75, ["Mega|Fly|Ride"] = 8089.5}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 196.88, ["Fly"] = 495.8, ["Ride"] = 209.79, ["Fly|Ride"] = 275.62, ["Neon"] = 826.82, ["Neon|Ride"] = 827.87, ["Neon|Fly|Ride"] = 813.75, ["Mega"] = 10505.84, ["Mega|Ride"] = 5869.62, ["Mega|Fly|Ride"] = 2297.64}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 92.69, ["Ride"] = 91.88, ["Fly|Ride"] = 155.21, ["Neon"] = 236.25, ["Neon|Ride"] = 319.55, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1640.63, ["Mega|Ride"] = 1680.95, ["Mega|Fly|Ride"] = 1699.39}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 185.07, ["Fly"] = 227.07, ["Ride"] = 166.69, ["Fly|Ride"] = 210.41, ["Neon"] = 630.36, ["Neon|Ride"] = 643.13, ["Neon|Fly|Ride"] = 610.99, ["Mega"] = 10505.84, ["Mega|Fly|Ride"] = 2704.22}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 21.04, ["Ride"] = 27.57, ["Fly|Ride"] = 62.78, ["Neon"] = 157.49, ["Neon|Ride"] = 135.85, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 772.67}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 206.07, ["Ride"] = 265.13, ["Fly|Ride"] = 420.25, ["Neon"] = 1317.45, ["Neon|Fly|Ride"] = 1051.32, ["Mega"] = 5244.75, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 88.27, ["Ride"] = 109.28, ["Fly|Ride"] = 74.82, ["Neon|Ride"] = 463.35, ["Neon|Fly|Ride"] = 571.53, ["Mega|Fly|Ride"] = 1732.5}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1115.63, ["Ride"] = 1043.91, ["Fly|Ride"] = 1179.93, ["Neon"] = 13125, ["Neon|Ride"] = 3794.1, ["Neon|Fly|Ride"] = 4482.85, ["Mega"] = 50428, ["Mega|Fly|Ride"] = 20311.98}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 7.86, ["Fly"] = 42.05, ["Ride"] = 30.56, ["Fly|Ride"] = 77.62, ["Neon"] = 26.24, ["Neon|Fly"] = 134.49, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 155.71, ["Mega|Ride"] = 261.19, ["Mega|Fly|Ride"] = 425.39}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 47.44, ["Ride"] = 70.71, ["Fly|Ride"] = 131.25, ["Neon"] = 315, ["Neon|Ride"] = 201.69, ["Neon|Fly|Ride"] = 413.34, ["Mega"] = 1025.07, ["Mega|Ride"] = 940.29, ["Mega|Fly|Ride"] = 1050.59}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 64.81, ["Fly"] = 75.66, ["Ride"] = 59.07, ["Fly|Ride"] = 78.73, ["Neon|Ride"] = 378.23, ["Neon|Fly|Ride"] = 313.09, ["Mega|Fly|Ride"] = 1401.65}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2689.79, ["Ride"] = 838.69, ["Fly|Ride"] = 853.13, ["Neon|Fly|Ride"] = 4199.99, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 390.83, ["Ride"] = 449.67, ["Fly|Ride"] = 367.43, ["Neon|Ride"] = 1680.95, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 9113.13}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 115.18, ["Fly"] = 210.13, ["Ride"] = 137.75, ["Fly|Ride"] = 198.18, ["Neon"] = 288.74, ["Neon|Ride"] = 421.32, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 2025.97, ["Mega|Ride"] = 1996.13, ["Mega|Fly|Ride"] = 2008.06}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.07, ["Fly"] = 39.38, ["Ride"] = 19.45, ["Fly|Ride"] = 45.94, ["Neon"] = 49.4, ["Neon|Ride"] = 46.19, ["Neon|Fly|Ride"] = 159.13, ["Mega"] = 637.13, ["Mega|Ride"] = 508.59, ["Mega|Fly|Ride"] = 808.97}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 39.79, ["Fly"] = 70.41, ["Ride"] = 45.67, ["Fly|Ride"] = 80.07, ["Neon"] = 203.81, ["Neon|Fly"] = 280.52, ["Neon|Ride"] = 184.91, ["Neon|Fly|Ride"] = 260.56, ["Mega"] = 1817.52, ["Mega|Ride"] = 1197.68, ["Mega|Fly|Ride"] = 1049.99}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 813.75, ["Fly"] = 894.37, ["Ride"] = 772.52, ["Fly|Ride"] = 817.5, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 2967.54, ["Mega|Fly|Ride"] = 16809.34}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 761.25}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4202.35, ["Ride"] = 3346.88, ["Fly|Ride"] = 3255, ["Neon|Ride"] = 30110.77, ["Neon|Fly|Ride"] = 13125, ["Mega|Fly|Ride"] = 89650.46}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 149.63, ["Fly"] = 408.18, ["Ride"] = 131.25, ["Fly|Ride"] = 380.63, ["Neon"] = 851.82, ["Neon|Ride"] = 1235.96, ["Neon|Fly|Ride"] = 851.82, ["Mega"] = 5883.28, ["Mega|Fly|Ride"] = 4062.62}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 71.46, ["Ride"] = 122.07, ["Fly|Ride"] = 336, ["Neon|Ride"] = 433.13, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 1821.73}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 11.82, ["Fly"] = 131.25, ["Ride"] = 28.41, ["Fly|Ride"] = 61.69, ["Neon"] = 74.82, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 174.57, ["Mega"] = 630.36, ["Mega|Ride"] = 682.9, ["Mega|Fly|Ride"] = 621.08}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 11.82, ["Fly"] = 26.25, ["Ride"] = 23.63, ["Fly|Ride"] = 45.93, ["Neon|Ride"] = 155.24, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 1312.5, ["Mega|Fly|Ride"] = 2226.2}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 27.34, ["Ride"] = 26.25, ["Fly|Ride"] = 104.9, ["Neon"] = 79.06, ["Neon|Ride"] = 70.33, ["Neon|Fly|Ride"] = 187.69, ["Mega"] = 810.02, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 630.36}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 4.23, ["Ride"] = 22.32, ["Fly|Ride"] = 136.65, ["Neon"] = 49.4, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 166.69, ["Mega"] = 210, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 32.59, ["Ride"] = 37.94, ["Fly|Ride"] = 123.48, ["Neon"] = 125.42, ["Neon|Ride"] = 294.18, ["Neon|Fly|Ride"] = 313.5, ["Mega"] = 669.38, ["Mega|Ride"] = 714.48, ["Mega|Fly|Ride"] = 735.42}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 214.33, ["Fly"] = 203.82, ["Ride"] = 231.66, ["Fly|Ride"] = 292.36, ["Neon"] = 728.1, ["Neon|Ride"] = 681.19, ["Neon|Fly|Ride"] = 677.25, ["Mega"] = 5603.82, ["Mega|Ride"] = 4202.35, ["Mega|Fly|Ride"] = 3347.17}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 14.96, ["Ride"] = 13.12, ["Fly|Ride"] = 39.38, ["Neon"] = 20.86, ["Neon|Fly"] = 84.07, ["Neon|Ride"] = 21.04, ["Neon|Fly|Ride"] = 54.7, ["Mega"] = 197.52, ["Mega|Ride"] = 196.72, ["Mega|Fly|Ride"] = 267.75}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 26.25, ["Fly"] = 76.13, ["Ride"] = 53.53, ["Fly|Ride"] = 84.07, ["Neon"] = 140.44, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 145.68, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 566.11, ["Mega|Ride"] = 468.09, ["Mega|Fly|Ride"] = 523.68}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 721.88, ["Fly"] = 876.21, ["Ride"] = 746.71, ["Fly|Ride"] = 769.13, ["Neon|Ride"] = 1821.73, ["Neon|Fly|Ride"] = 1503.84, ["Mega|Fly|Ride"] = 3937.5}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 26.25, ["Fly"] = 69.83, ["Ride"] = 32.82, ["Fly|Ride"] = 53.8, ["Neon|Fly"] = 463.3, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 210.79, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 629.99}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 229.69, ["Fly"] = 298.38, ["Ride"] = 264.95, ["Fly|Ride"] = 303.82, ["Neon"] = 1401.49, ["Neon|Fly|Ride"] = 1048.69, ["Mega|Fly|Ride"] = 4154.01}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 94.97, ["Fly"] = 139.07, ["Ride"] = 99.68, ["Fly|Ride"] = 140.99, ["Neon"] = 590.63, ["Neon|Fly"] = 638.76, ["Neon|Ride"] = 532.66, ["Neon|Fly|Ride"] = 540.12, ["Mega|Fly|Ride"] = 2311.3}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 570.39, ["Ride"] = 593.25, ["Fly|Ride"] = 623.44, ["Neon|Ride"] = 2297.64, ["Neon|Fly|Ride"] = 2411.07, ["Mega|Fly|Ride"] = 9885.79}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 20.87, ["Ride"] = 44.07, ["Fly|Ride"] = 73.56, ["Neon"] = 84.07, ["Neon|Fly"] = 277.97, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 174.92, ["Mega"] = 355.11, ["Mega|Ride"] = 306.78, ["Mega|Fly|Ride"] = 456.52}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3693.38, ["Fly"] = 3931.6, ["Ride"] = 4200, ["Fly|Ride"] = 2756.25, ["Neon"] = 13898.2, ["Neon|Fly|Ride"] = 5250, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 62.69, ["Fly"] = 126.09, ["Ride"] = 65.62, ["Fly|Ride"] = 131.25, ["Neon"] = 265.33, ["Neon|Fly"] = 416.96, ["Neon|Ride"] = 378.23, ["Neon|Fly|Ride"] = 380.63, ["Mega|Fly|Ride"] = 1332.16}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 27.41, ["Ride"] = 15.74, ["Fly|Ride"] = 43.61, ["Neon"] = 18.94, ["Neon|Fly"] = 44.63, ["Neon|Ride"] = 28.71, ["Neon|Fly|Ride"] = 79.86, ["Mega"] = 128.63, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 152.57, ["Mega|Fly|Ride"] = 190.19}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 3.82, ["Fly"] = 56.75, ["Ride"] = 19.69, ["Neon"] = 23.16, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 346.5, ["Mega|Ride"] = 199.5, ["Mega|Fly|Ride"] = 332.47}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 32.82, ["Fly"] = 53.6, ["Ride"] = 39.35, ["Fly|Ride"] = 56.75, ["Neon|Ride"] = 266.86, ["Neon|Fly|Ride"] = 210.13, ["Mega|Fly|Ride"] = 1260.71}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 699.15, ["Ride"] = 866.92, ["Fly|Ride"] = 851.82, ["Neon"] = 3572, ["Neon|Fly|Ride"] = 4971.38, ["Mega|Fly|Ride"] = 26615.48}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 4899.35, ["Ride"] = 4973.48, ["Fly|Ride"] = 4462.5}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 15.61, ["Fly"] = 24.54, ["Ride"] = 21.93, ["Fly|Ride"] = 42.05, ["Neon"] = 452.12, ["Neon|Ride"] = 124.16, ["Neon|Fly|Ride"] = 126.09, ["Mega"] = 2521.41, ["Mega|Fly|Ride"] = 525.31}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 14.39, ["Fly"] = 31.49, ["Ride"] = 28.39, ["Fly|Ride"] = 59.07, ["Neon"] = 77.76, ["Neon|Fly"] = 210.13, ["Neon|Ride"] = 58.85, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 420.77, ["Mega|Ride"] = 436.01, ["Mega|Fly|Ride"] = 343.33}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 34.55, ["Fly"] = 157.44, ["Ride"] = 42.95, ["Fly|Ride"] = 65.62, ["Neon"] = 422.91, ["Neon|Ride"] = 220.64, ["Neon|Fly|Ride"] = 210.68, ["Mega|Fly|Ride"] = 1063.13}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 196.88, ["Ride"] = 185.07, ["Fly|Ride"] = 238.88, ["Neon|Ride"] = 1048.69, ["Neon|Fly|Ride"] = 920.07, ["Mega"] = 10505.84, ["Mega|Fly|Ride"] = 4654.06}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.93, ["Ride"] = 65.62, ["Fly|Ride"] = 65.63, ["Neon"] = 19.65, ["Neon|Fly"] = 70.95, ["Neon|Fly|Ride"] = 155.24, ["Mega"] = 142.04, ["Mega|Ride"] = 132.14, ["Mega|Fly|Ride"] = 280.52}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 162.64, ["Fly"] = 264.15, ["Ride"] = 183.75, ["Fly|Ride"] = 231.66, ["Neon"] = 638.17, ["Neon|Ride"] = 706.6, ["Neon|Fly|Ride"] = 642.97, ["Mega"] = 3485.85, ["Mega|Fly|Ride"] = 2349.12}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 27.76, ["Ride"] = 16.88, ["Fly|Ride"] = 39.68, ["Neon"] = 17.07, ["Neon|Ride"] = 40.56, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 299.25, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 328.11}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 189.99, ["Fly"] = 271.07, ["Ride"] = 164.07, ["Fly|Ride"] = 221.55, ["Neon"] = 1545.03, ["Neon|Fly|Ride"] = 891.19, ["Mega"] = 10505.84, ["Mega|Fly|Ride"] = 3762.29}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.82, ["Fly"] = 420.25, ["Ride"] = 24.5, ["Fly|Ride"] = 63.06, ["Neon"] = 56.75, ["Neon|Fly"] = 294.19, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 392.93, ["Mega|Ride"] = 588.34, ["Mega|Fly|Ride"] = 483.29}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 3.54, ["Ride"] = 42.05, ["Fly|Ride"] = 52.5, ["Neon"] = 9.18, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 28.55, ["Neon|Fly|Ride"] = 92.69, ["Mega"] = 86.63, ["Mega|Fly"] = 420.25, ["Mega|Ride"] = 98.38, ["Mega|Fly|Ride"] = 471.85}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.05, ["Neon"] = 2.5, ["Mega"] = 19.59, ["Mega|Fly|Ride"] = 140.79}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 3.77, ["Ride"] = 62.53, ["Fly|Ride"] = 140.05, ["Neon"] = 6.55, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 83.31, ["Mega|Fly"] = 154453.88, ["Mega|Ride"] = 110.49, ["Mega|Fly|Ride"] = 198.12}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 59.07, ["Fly"] = 525, ["Ride"] = 84.45, ["Fly|Ride"] = 139.13, ["Neon"] = 219.19, ["Neon|Ride"] = 309.25, ["Neon|Fly|Ride"] = 347.48, ["Mega|Ride"] = 1311.19, ["Mega|Fly|Ride"] = 1135.32}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 13.42, ["Fly|Ride"] = 29.01, ["Neon"] = 6.22, ["Neon|Ride"] = 40.53, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 125.03, ["Mega|Ride"] = 126.09, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 7.77, ["Ride"] = 53.82, ["Neon"] = 32.07, ["Neon|Ride"] = 73.56, ["Mega"] = 415, ["Mega|Ride"] = 534.72, ["Mega|Fly|Ride"] = 700.75}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.05, ["Ride"] = 28.39, ["Neon"] = 2.1, ["Neon|Ride"] = 20.9, ["Neon|Fly|Ride"] = 238.5, ["Mega"] = 14.41, ["Mega|Ride"] = 49.81, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.05, ["Fly"] = 15.73, ["Ride"] = 10.53, ["Fly|Ride"] = 35.74, ["Neon"] = 2.05, ["Neon|Fly"] = 21, ["Neon|Ride"] = 11.96, ["Neon|Fly|Ride"] = 52.47, ["Mega"] = 15.41, ["Mega|Fly"] = 41, ["Mega|Ride"] = 15.96, ["Mega|Fly|Ride"] = 62.21}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Ride"] = 12.52, ["Fly|Ride"] = 20.98, ["Neon"] = 3.92, ["Neon|Fly"] = 39.35, ["Neon|Ride"] = 14.43, ["Neon|Fly|Ride"] = 41.83, ["Mega"] = 18.53, ["Mega|Ride"] = 39.95, ["Mega|Fly|Ride"] = 58.57}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Ride"] = 33.64, ["Mega"] = 13.65, ["Mega|Fly"] = 98.77, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 216.63}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 31.54, ["Ride"] = 18.38, ["Fly|Ride"] = 107.63, ["Neon"] = 5.24, ["Neon|Fly"] = 13.15, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 73.43, ["Mega"] = 216.57, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 69.9, ["Mega|Fly|Ride"] = 141.43}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly|Ride"] = 140.63, ["Mega"] = 11.65, ["Mega|Ride"] = 86.62, ["Mega|Fly|Ride"] = 309.31}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 27.36, ["Ride"] = 19.67, ["Fly|Ride"] = 48.49, ["Neon"] = 6.01, ["Neon|Fly"] = 37.94, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 66.85, ["Mega"] = 38.04, ["Mega|Fly"] = 90.77, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.05, ["Neon"] = 2.1, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 16.77, ["Mega"] = 15.1, ["Mega|Ride"] = 38.21, ["Mega|Fly|Ride"] = 84.29}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.45, ["Fly|Ride"] = 279.47, ["Neon"] = 23.18, ["Mega"] = 118.13}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.61, ["Ride"] = 56.75, ["Neon"] = 18.38}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 3.7, ["Neon|Ride"] = 34.13, ["Mega"] = 19.67, ["Mega|Ride"] = 155.25, ["Mega|Fly|Ride"] = 104.06}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.05, ["Fly"] = 26.19, ["Ride"] = 12.63, ["Fly|Ride"] = 28.39, ["Neon"] = 2.1, ["Neon|Fly"] = 33.64, ["Neon|Ride"] = 15.7, ["Neon|Fly|Ride"] = 35.14, ["Mega"] = 12.65, ["Mega|Fly"] = 65.63, ["Mega|Ride"] = 18.96, ["Mega|Fly|Ride"] = 47.72}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.63, ["Fly"] = 72.19, ["Ride"] = 28.39, ["Neon"] = 19.69, ["Mega"] = 251.11, ["Mega|Fly"] = 280.52, ["Mega|Ride"] = 351.04}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 39.38, ["Neon"] = 3.41, ["Neon|Ride"] = 21.04, ["Mega"] = 19.69, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 83.98}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 4.23, ["Ride"] = 70.41, ["Neon"] = 10.5, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 68.25, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 350.9}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 656.25, ["Ride"] = 32.79, ["Fly|Ride"] = 191.22, ["Neon"] = 7.95, ["Neon|Fly"] = 91.51, ["Neon|Ride"] = 42.05, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 52.55, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 280.26}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.05, ["Fly"] = 12.39, ["Ride"] = 9.55, ["Fly|Ride"] = 23.63, ["Neon"] = 2.05, ["Neon|Fly"] = 14.32, ["Neon|Ride"] = 11.68, ["Neon|Fly|Ride"] = 35.74, ["Mega"] = 25.24, ["Mega|Ride"] = 24.28, ["Mega|Fly|Ride"] = 58.85}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 27.57, ["Fly|Ride"] = 40.69, ["Neon"] = 15.7, ["Neon|Ride"] = 111.22, ["Neon|Fly|Ride"] = 63.06, ["Mega"] = 128.63, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 200.45}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.63, ["Fly"] = 112.88, ["Neon"] = 37.7, ["Neon|Ride"] = 89.88, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 260.19, ["Mega|Ride"] = 183.23, ["Mega|Fly|Ride"] = 380.63}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.05, ["Fly"] = 11.8, ["Ride"] = 12.7, ["Neon"] = 2.1, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 13.62, ["Neon|Fly|Ride"] = 49.39, ["Mega"] = 17.04, ["Mega|Fly"] = 156.19, ["Mega|Ride"] = 28.88, ["Mega|Fly|Ride"] = 116.82}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.6, ["Ride"] = 15.73, ["Neon"] = 7.87, ["Neon|Fly"] = 77.76, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 105, ["Mega"] = 54.54, ["Mega|Fly"] = 70.41, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 309.31}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.05, ["Fly"] = 14.79, ["Ride"] = 28.39, ["Fly|Ride"] = 131.25, ["Neon"] = 3.15, ["Neon|Fly"] = 155.5, ["Neon|Ride"] = 81.97, ["Neon|Fly|Ride"] = 310.14, ["Mega"] = 30.18, ["Mega|Ride"] = 140.79, ["Mega|Fly|Ride"] = 162.19}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 31.28, ["Fly|Ride"] = 42.05, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 35.33, ["Neon|Fly|Ride"] = 56.75, ["Mega"] = 14.21, ["Mega|Ride"] = 50.72}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.05, ["Ride"] = 13.09, ["Fly|Ride"] = 77.44, ["Neon"] = 8.43, ["Neon|Fly"] = 42.05, ["Neon|Ride"] = 35.6, ["Neon|Fly|Ride"] = 109.28, ["Mega"] = 90.57, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 495.8}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.05, ["Neon"] = 7.83, ["Mega"] = 65.3, ["Mega|Ride"] = 109.59}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 28.38, ["Ride"] = 14.96, ["Fly|Ride"] = 32.82, ["Neon"] = 5.71, ["Neon|Fly"] = 70.41, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 55.08, ["Mega"] = 29.17, ["Mega|Ride"] = 111.56, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 4.35, ["Neon"] = 40.69, ["Mega"] = 296.63, ["Mega|Fly|Ride"] = 1155.66}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 16.83, ["Ride"] = 14.43, ["Fly|Ride"] = 56.44, ["Neon"] = 6.28, ["Neon|Fly"] = 81.52, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 150.22, ["Mega|Ride"] = 155.25, ["Mega|Fly|Ride"] = 336.2}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.63, ["Fly"] = 28.39, ["Ride"] = 19.69, ["Fly|Ride"] = 32.8, ["Neon"] = 8.6, ["Neon|Fly"] = 56.16, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 111.55, ["Mega"] = 120.31, ["Mega|Ride"] = 129.93, ["Mega|Fly|Ride"] = 195.55}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Fly"] = 79.47, ["Fly|Ride"] = 105, ["Neon"] = 50.02, ["Neon|Fly"] = 182.81}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 10.4, ["Ride"] = 21.04, ["Neon"] = 126.09, ["Neon|Ride"] = 140.79, ["Mega"] = 634.56, ["Mega|Ride"] = 561.03, ["Mega|Fly|Ride"] = 525.31}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 3.55, ["Fly"] = 32.82, ["Ride"] = 262.5, ["Fly|Ride"] = 65.63, ["Neon"] = 28.77, ["Mega"] = 309.31}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 4.61, ["Ride"] = 43.31, ["Fly|Ride"] = 131.25, ["Neon"] = 46.08, ["Neon|Ride"] = 164.5, ["Mega"] = 309.31, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 363.76}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 34.38, ["Mega"] = 18.14, ["Mega|Fly"] = 140.79, ["Mega|Fly|Ride"] = 182.44}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 57.75}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 5.99, ["Fly"] = 22.32, ["Ride"] = 21.04, ["Fly|Ride"] = 49.88, ["Neon"] = 35.93, ["Neon|Fly"] = 223.13, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 82.68, ["Mega|Ride"] = 246.91, ["Mega|Fly|Ride"] = 279.57}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.05, ["Fly"] = 18.94, ["Ride"] = 12.63, ["Fly|Ride"] = 32.82, ["Neon"] = 3.23, ["Neon|Ride"] = 39.53, ["Neon|Fly|Ride"] = 63.06, ["Mega"] = 22.3, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 149.2}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 61.22, ["Fly|Ride"] = 386.85, ["Neon"] = 6.3, ["Neon|Ride"] = 44.6, ["Mega"] = 37.97, ["Mega|Ride"] = 56.97, ["Mega|Fly|Ride"] = 116.71}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 17.4, ["Neon"] = 6.15, ["Neon|Ride"] = 31.29, ["Neon|Fly|Ride"] = 84.07, ["Mega"] = 140.99, ["Mega|Ride"] = 196.47, ["Mega|Fly|Ride"] = 310.7}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 2.63, ["Ride"] = 20.36, ["Fly|Ride"] = 39.38, ["Neon"] = 40.3, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 115.84, ["Mega"] = 313.69, ["Mega|Fly|Ride"] = 278.03}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 50.98, ["Mega"] = 14.44, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 44.25, ["Mega|Fly|Ride"] = 161.44}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.05}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Ride"] = 40.69, ["Fly|Ride"] = 280155.83, ["Neon"] = 8.43, ["Neon|Fly"] = 29.29, ["Neon|Ride"] = 18.06, ["Neon|Fly|Ride"] = 66.26, ["Mega"] = 35.37, ["Mega|Fly"] = 84.07, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 86.58}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 28.25, ["Ride"] = 17.04, ["Fly|Ride"] = 59.9, ["Neon"] = 2.61, ["Neon|Fly"] = 105.08, ["Neon|Ride"] = 17.63, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 59.69, ["Mega|Ride"] = 58.85, ["Mega|Fly|Ride"] = 133.44}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.05, ["Fly"] = 94.57, ["Ride"] = 280.52, ["Neon"] = 3.91, ["Neon|Ride"] = 19.59, ["Neon|Fly|Ride"] = 62.22, ["Mega"] = 17.07, ["Mega|Fly"] = 70.41, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 32.59, ["Neon|Fly|Ride"] = 120.83, ["Mega"] = 23.29, ["Mega|Fly"] = 105, ["Mega|Ride"] = 65.94, ["Mega|Fly|Ride"] = 155.5}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 53.63, ["Ride"] = 19.69, ["Fly|Ride"] = 67.19, ["Neon"] = 2.56, ["Neon|Fly"] = 45.93, ["Neon|Ride"] = 18.54, ["Neon|Fly|Ride"] = 51.1, ["Mega"] = 20.77, ["Mega|Ride"] = 35.49, ["Mega|Fly|Ride"] = 87.94}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.05, ["Fly"] = 39.38, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 70.88, ["Mega"] = 14.44, ["Mega|Ride"] = 205.33}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 63.06, ["Neon|Ride"] = 77.63, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.66, ["Mega|Fly"] = 31.29, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 210.13}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 26.57, ["Ride"] = 13.12, ["Fly|Ride"] = 52.5, ["Neon"] = 2.93, ["Neon|Fly"] = 71.91, ["Neon|Ride"] = 14.88, ["Neon|Fly|Ride"] = 74.74, ["Mega"] = 39.29, ["Mega|Ride"] = 43.08, ["Mega|Fly|Ride"] = 72.17}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 11.71, ["Ride"] = 59.07, ["Neon"] = 95.45, ["Mega"] = 406.88, ["Mega|Ride"] = 476.97, ["Mega|Fly|Ride"] = 630.36}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.13, ["Ride"] = 19.69, ["Fly|Ride"] = 170.63, ["Neon"] = 94.5, ["Neon|Ride"] = 140.79, ["Mega"] = 420.25, ["Mega|Ride"] = 343.23}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.23, ["Ride"] = 35.74, ["Fly|Ride"] = 408.22, ["Neon"] = 17.07, ["Neon|Ride"] = 83.97, ["Mega"] = 225.17, ["Mega|Fly|Ride"] = 523.59}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.05, ["Fly"] = 12.81, ["Ride"] = 10.48, ["Fly|Ride"] = 23.62, ["Neon"] = 2.05, ["Neon|Fly"] = 15.74, ["Neon|Ride"] = 11.64, ["Neon|Fly|Ride"] = 31.49, ["Mega"] = 19.69, ["Mega|Fly"] = 27.57, ["Mega|Ride"] = 15.78, ["Mega|Fly|Ride"] = 52.41}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.33, ["Fly"] = 35.74, ["Ride"] = 55.13, ["Neon"] = 9.68, ["Neon|Fly"] = 140.79, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 68.25, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Fly"] = 23.14, ["Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Fly"] = 31.28, ["Neon|Ride"] = 28.39, ["Neon|Fly|Ride"] = 79.04, ["Mega"] = 13.79, ["Mega|Fly"] = 32.82, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 208.04}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Neon"] = 3.35, ["Neon|Fly"] = 60.9, ["Mega"] = 14.44, ["Mega|Ride"] = 75.66, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Fly"] = 78.75, ["Ride"] = 17.46, ["Fly|Ride"] = 60.96, ["Neon"] = 11.82, ["Neon|Fly"] = 42.05, ["Neon|Ride"] = 22.6, ["Neon|Fly|Ride"] = 70.41, ["Mega"] = 116.6, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 191.45}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 177.19, ["Ride"] = 242.82, ["Fly|Ride"] = 280.52, ["Neon"] = 1050.59, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 853.13, ["Mega"] = 8404.68, ["Mega|Fly|Ride"] = 3479.54}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.37, ["Ride"] = 21.04, ["Fly|Ride"] = 52.5, ["Neon"] = 15.75, ["Neon|Ride"] = 69.39, ["Mega"] = 69.53, ["Mega|Ride"] = 146.05, ["Mega|Fly|Ride"] = 313.09}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 6.27, ["Fly"] = 103.68, ["Ride"] = 24.1, ["Fly|Ride"] = 168.11, ["Neon"] = 40.05, ["Neon|Ride"] = 156.91, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 523.69, ["Mega|Ride"] = 525}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 15.78, ["Ride"] = 15.63, ["Fly|Ride"] = 59.76, ["Neon"] = 3.94, ["Neon|Fly"] = 38.29, ["Neon|Ride"] = 39.58, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 34.1, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 123.99}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Fly|Ride"] = 121.88, ["Neon"] = 6.12, ["Neon|Fly"] = 42.05, ["Neon|Ride"] = 103.63, ["Mega"] = 90.37, ["Mega|Ride"] = 136.59}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 2.1, ["Fly"] = 31.84, ["Ride"] = 14.44, ["Fly|Ride"] = 39.38, ["Neon"] = 23.63, ["Neon|Ride"] = 81.97, ["Neon|Fly|Ride"] = 84.07, ["Mega"] = 160.13, ["Mega|Ride"] = 279.29, ["Mega|Fly|Ride"] = 321.49}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 9.18, ["Ride"] = 39.6, ["Fly|Ride"] = 246.75, ["Neon"] = 39.11, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 624.06, ["Mega"] = 216.72, ["Mega|Ride"] = 292.08, ["Mega|Fly|Ride"] = 507.29}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.63, ["Fly"] = 17, ["Ride"] = 15.8, ["Fly|Ride"] = 35.44, ["Neon"] = 17.73, ["Neon|Fly"] = 70.3, ["Neon|Ride"] = 27.28, ["Neon|Fly|Ride"] = 56.75, ["Mega|Fly"] = 384.57, ["Mega|Ride"] = 398.67, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 65.29, ["Fly"] = 140.79, ["Ride"] = 84.1, ["Fly|Ride"] = 140.79, ["Neon"] = 413.34, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 386.37, ["Mega|Ride"] = 1680.95, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 183.75, ["Fly"] = 280.51, ["Ride"] = 225.85, ["Fly|Ride"] = 281.72, ["Neon|Ride"] = 2626.46, ["Neon|Fly|Ride"] = 801.14, ["Mega"] = 10505.84, ["Mega|Fly|Ride"] = 3029.25}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 56.76, ["Fly"] = 103.68, ["Ride"] = 59.07, ["Fly|Ride"] = 109.7, ["Neon"] = 301.88, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 309.94, ["Mega|Fly|Ride"] = 1236.74}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 4.15, ["Ride"] = 77.87, ["Fly|Ride"] = 65.63, ["Neon"] = 26.25, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 152.92, ["Mega"] = 242.7, ["Mega|Ride"] = 225.75, ["Mega|Fly|Ride"] = 360.94}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 8.28, ["Ride"] = 27.54, ["Fly|Ride"] = 81.38, ["Neon"] = 74.92, ["Neon|Ride"] = 77.97, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 415, ["Mega|Ride"] = 378.23, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 20.74, ["Fly|Ride"] = 42, ["Neon"] = 3.87, ["Neon|Fly"] = 129.93, ["Neon|Ride"] = 25.5, ["Neon|Fly|Ride"] = 52.45, ["Mega"] = 20.96, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 65.58, ["Mega|Fly|Ride"] = 157.49}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 6.57, ["Fly"] = 39.38, ["Ride"] = 21, ["Fly|Ride"] = 91.88, ["Neon"] = 23.02, ["Neon|Ride"] = 81.97, ["Neon|Fly|Ride"] = 132.39, ["Mega"] = 355.64, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 280.52}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 19.88, ["Ride"] = 15.74, ["Fly|Ride"] = 43.63, ["Neon"] = 7.65, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 22.28, ["Neon|Fly|Ride"] = 46.34, ["Mega"] = 131.24, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 309.27}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 25.04, ["Fly|Ride"] = 328.13, ["Neon"] = 21.95, ["Neon|Ride"] = 56.88, ["Neon|Fly|Ride"] = 420.25, ["Mega"] = 179.81, ["Mega|Ride"] = 195.65, ["Mega|Fly|Ride"] = 208.95}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.78, ["Neon"] = 2.1, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 15.75, ["Mega|Ride"] = 42.05, ["Mega|Fly|Ride"] = 152.1}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 2.1, ["Fly"] = 21.04, ["Ride"] = 28.38, ["Fly|Ride"] = 56.44, ["Neon"] = 9.19, ["Neon|Fly"] = 70.41, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 69.54, ["Mega"] = 139.84, ["Mega|Ride"] = 105.08, ["Mega|Fly|Ride"] = 169.32}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 28.39, ["Ride"] = 19.99, ["Fly|Ride"] = 31.28, ["Neon"] = 62.31, ["Neon|Ride"] = 49.4, ["Neon|Fly|Ride"] = 84.07, ["Mega"] = 140.79, ["Mega|Fly|Ride"] = 193.32}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 106.3, ["Fly"] = 161.8, ["Ride"] = 153.57, ["Fly|Ride"] = 206.09, ["Neon"] = 515.85, ["Neon|Ride"] = 492.18, ["Neon|Fly|Ride"] = 389.76, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 6.12, ["Ride"] = 240.91, ["Fly|Ride"] = 206.07, ["Neon"] = 55.11, ["Neon|Ride"] = 105.08, ["Neon|Fly|Ride"] = 885.66, ["Mega"] = 281.74, ["Mega|Ride"] = 350.9, ["Mega|Fly|Ride"] = 309.94}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 18.54, ["Ride"] = 13.59, ["Fly|Ride"] = 26.25, ["Neon"] = 12.52, ["Neon|Ride"] = 43.89, ["Neon|Fly|Ride"] = 77.97, ["Mega"] = 308.44, ["Mega|Ride"] = 199.5, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 15.73, ["Ride"] = 49.13, ["Fly|Ride"] = 156.19, ["Neon"] = 70.56, ["Neon|Ride"] = 115.83, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 546.92, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 562.3}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 3.03, ["Ride"] = 17.43, ["Neon"] = 19.69, ["Neon|Fly|Ride"] = 603.05, ["Mega"] = 288.75, ["Mega|Ride"] = 407.69, ["Mega|Fly|Ride"] = 630.36}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 18.38, ["Fly"] = 38.03, ["Ride"] = 28.87, ["Fly|Ride"] = 37.84, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 119.44, ["Neon|Fly|Ride"] = 126.34, ["Mega"] = 2101.18, ["Mega|Fly|Ride"] = 647.07}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 63.06, ["Neon"] = 3.92, ["Neon|Ride"] = 31.55, ["Neon|Fly|Ride"] = 114.44, ["Mega"] = 19.69, ["Mega|Ride"] = 52.41, ["Mega|Fly|Ride"] = 209.77}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.92, ["Fly"] = 17.03, ["Ride"] = 28.48, ["Neon"] = 10.53, ["Neon|Ride"] = 231.68, ["Neon|Fly|Ride"] = 231.68, ["Mega"] = 237.22, ["Mega|Fly"] = 386.92, ["Mega|Ride"] = 171.46, ["Mega|Fly|Ride"] = 309.75}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.36, ["Fly"] = 42.05, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 9.26, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 92.8, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 170.62}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.05, ["Ride"] = 28.5, ["Neon"] = 3.92, ["Neon|Ride"] = 28.86, ["Neon|Fly|Ride"] = 70.41, ["Mega"] = 30.19, ["Mega|Ride"] = 62.5, ["Mega|Fly|Ride"] = 92.69}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 32.8, ["Fly"] = 155.25, ["Ride"] = 64.67, ["Neon"] = 131.22, ["Neon|Ride"] = 209.79, ["Mega"] = 702.19, ["Mega|Ride"] = 763.79, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.59, ["Ride"] = 48.35, ["Fly|Ride"] = 209.99, ["Neon"] = 47.16, ["Neon|Ride"] = 78.81, ["Mega"] = 230.53, ["Mega|Ride"] = 524.99, ["Mega|Fly|Ride"] = 981.26}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 4.64, ["Fly"] = 32.79, ["Ride"] = 19.69, ["Fly|Ride"] = 78.75, ["Neon"] = 43.26, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 40.2, ["Neon|Fly|Ride"] = 103.59, ["Mega"] = 275.63, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 309.31}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 53.7, ["Fly"] = 280.52, ["Ride"] = 99.75, ["Fly|Ride"] = 350.9, ["Neon"] = 561.03, ["Neon|Ride"] = 416.05, ["Neon|Fly|Ride"] = 420.25, ["Mega|Ride"] = 1752.39, ["Mega|Fly|Ride"] = 1826.61}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 25.89, ["Fly"] = 91.77, ["Ride"] = 45.96, ["Fly|Ride"] = 131.25, ["Neon"] = 111.38, ["Neon|Ride"] = 103.68, ["Neon|Fly|Ride"] = 126.26, ["Mega"] = 310.24, ["Mega|Ride"] = 252.27, ["Mega|Fly|Ride"] = 314.99}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 67.93, ["Ride"] = 83.1, ["Fly|Ride"] = 200.67, ["Neon"] = 170.52, ["Neon|Ride"] = 260.98, ["Neon|Fly|Ride"] = 267.02, ["Mega"] = 721.88, ["Mega|Ride"] = 787.44, ["Mega|Fly|Ride"] = 849.65}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 20.65, ["Fly"] = 196.88, ["Ride"] = 78.75, ["Fly|Ride"] = 134.02, ["Neon"] = 65.54, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 259.88, ["Mega"] = 310.59, ["Mega|Ride"] = 280.51, ["Mega|Fly|Ride"] = 415}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 3.68, ["Fly"] = 28.39, ["Ride"] = 23, ["Fly|Ride"] = 105, ["Neon"] = 22.29, ["Neon|Ride"] = 266.86, ["Neon|Fly|Ride"] = 556.01, ["Mega"] = 288.75, ["Mega|Ride"] = 1050.59, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 13.8, ["Fly"] = 59.07, ["Ride"] = 50.58, ["Fly|Ride"] = 152.25, ["Neon"] = 69.57, ["Neon|Fly"] = 100.77, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 525, ["Mega"] = 275.63, ["Mega|Ride"] = 266.86, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 11.81, ["Ride"] = 35.85, ["Fly|Ride"] = 78.75, ["Neon"] = 309.37, ["Neon|Ride"] = 83.5, ["Mega"] = 238.5, ["Mega|Ride"] = 301.43, ["Mega|Fly|Ride"] = 309.25}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.05, ["Fly"] = 5323.33, ["Neon"] = 2.1, ["Neon|Ride"] = 32.8, ["Mega"] = 18.25, ["Mega|Fly"] = 77.76, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 163.7}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.93, ["Ride"] = 28.5, ["Neon"] = 8.65, ["Neon|Fly"] = 126.09, ["Neon|Ride"] = 81.32, ["Mega"] = 112.51, ["Mega|Ride"] = 153.4, ["Mega|Fly|Ride"] = 280.52}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 4.65, ["Ride"] = 70.41, ["Neon"] = 22.32, ["Neon|Ride"] = 98.44, ["Mega"] = 336, ["Mega|Ride"] = 392.93}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.72, ["Ride"] = 31.29, ["Neon"] = 17.89, ["Neon|Ride"] = 84.07, ["Neon|Fly|Ride"] = 279.47, ["Mega"] = 71.8, ["Mega|Ride"] = 155.25, ["Mega|Fly|Ride"] = 263.34}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 437.07, ["Fly"] = 618.6, ["Ride"] = 490.88, ["Fly|Ride"] = 532.82, ["Neon|Ride"] = 1679.11, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Fly|Ride"] = 4593.74}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 2.63, ["Fly"] = 56.26, ["Ride"] = 24.94, ["Fly|Ride"] = 62.55, ["Neon"] = 32.8, ["Neon|Ride"] = 83.91, ["Mega"] = 224.84, ["Mega|Ride"] = 280.52}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 7.83, ["Fly"] = 31.49, ["Ride"] = 40.69, ["Fly|Ride"] = 84.07, ["Neon"] = 121.88, ["Neon|Fly"] = 315, ["Neon|Ride"] = 417.02, ["Neon|Fly|Ride"] = 108.84, ["Mega"] = 305.73, ["Mega|Ride"] = 280.52, ["Mega|Fly|Ride"] = 354.85}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 18.94, ["Fly|Ride"] = 315.19, ["Neon|Ride"] = 86.52, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.05, ["Fly"] = 101.07, ["Ride"] = 22.94, ["Neon"] = 6.34, ["Neon|Fly"] = 70.41, ["Neon|Ride"] = 27.3, ["Neon|Fly|Ride"] = 116.65, ["Mega"] = 58.93, ["Mega|Fly"] = 220.64, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 137.24}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.05, ["Ride"] = 14.86, ["Neon"] = 2.1, ["Neon|Ride"] = 23.14, ["Neon|Fly|Ride"] = 115.86, ["Mega"] = 26.25, ["Mega|Ride"] = 55.94, ["Mega|Fly|Ride"] = 185.73}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1181.25}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 5.45, ["Fly"] = 65.63, ["Ride"] = 38.27, ["Fly|Ride"] = 323.64, ["Neon"] = 69.57, ["Neon|Fly"] = 140.79, ["Neon|Ride"] = 65.09, ["Neon|Fly|Ride"] = 145.69, ["Mega"] = 233.25, ["Mega|Ride"] = 523.93, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.61, ["Ride"] = 45.36, ["Neon"] = 6.71, ["Neon|Ride"] = 70.71, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 32.8, ["Mega|Ride"] = 308.44, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.05, ["Ride"] = 21.04, ["Fly|Ride"] = 525, ["Neon"] = 10.5, ["Neon|Ride"] = 70.41, ["Neon|Fly|Ride"] = 105, ["Mega"] = 45.94, ["Mega|Ride"] = 140.05, ["Mega|Fly|Ride"] = 209.99}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 334.69, ["Ride"] = 412.13, ["Fly|Ride"] = 393.75, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 7690.29}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 5.55, ["Fly"] = 196.88, ["Ride"] = 59.07, ["Neon"] = 34.84, ["Neon|Ride"] = 131.25, ["Mega"] = 458.07, ["Mega|Ride"] = 395.07, ["Mega|Fly|Ride"] = 499.05}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 23.23, ["Fly|Ride"] = 52.49, ["Neon"] = 4.23, ["Neon|Fly"] = 140.79, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 56.81, ["Mega"] = 29.98, ["Mega|Fly"] = 189, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 15.79, ["Fly|Ride"] = 238.5, ["Neon"] = 3.89, ["Neon|Ride"] = 52.41, ["Mega"] = 22.95, ["Mega|Ride"] = 124.5, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 7.83, ["Fly"] = 75.48, ["Ride"] = 35.76, ["Fly|Ride"] = 178.5, ["Neon"] = 35.62, ["Neon|Ride"] = 207.38, ["Neon|Fly|Ride"] = 276.32, ["Mega"] = 279.3, ["Mega|Ride"] = 309.94, ["Mega|Fly|Ride"] = 309.31}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 6.02, ["Fly|Ride"] = 131.25, ["Neon"] = 45.94, ["Neon|Fly|Ride"] = 841.32, ["Mega"] = 490.64, ["Mega|Ride"] = 561.03, ["Mega|Fly|Ride"] = 1046.73}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 4.65, ["Neon"] = 48.96, ["Neon|Ride"] = 209.08, ["Mega"] = 582.75, ["Mega|Ride"] = 385.58, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 5.86, ["Ride"] = 28.88, ["Fly|Ride"] = 231.66, ["Neon"] = 101.07, ["Neon|Ride"] = 108.9, ["Neon|Fly|Ride"] = 772.62, ["Mega"] = 660.19, ["Mega|Ride"] = 440.55, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 349.13, ["Ride"] = 339.94, ["Fly|Ride"] = 382.2, ["Neon"] = 1754.66, ["Neon|Ride"] = 2101.18, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.1, ["Fly"] = 31.29, ["Ride"] = 17.8, ["Fly|Ride"] = 82.01, ["Neon"] = 23.72, ["Neon|Ride"] = 98.77, ["Neon|Fly|Ride"] = 98.77, ["Mega"] = 529.77, ["Mega|Ride"] = 491.29, ["Mega|Fly|Ride"] = 463.38}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 5.13, ["Ride"] = 55.04, ["Neon"] = 70.41, ["Mega"] = 1260.71, ["Mega|Fly|Ride"] = 1260.71}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 9.08, ["Ride"] = 41.94, ["Fly|Ride"] = 157.5, ["Neon"] = 22.51, ["Neon|Ride"] = 65.54, ["Neon|Fly|Ride"] = 226.95, ["Mega"] = 158.82, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 249.33}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 78.75, ["Neon"] = 12.63, ["Neon|Ride"] = 65.63, ["Mega"] = 35.44, ["Mega|Fly"] = 126.09, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 140.79}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 28.87, ["Ride"] = 73.5, ["Fly|Ride"] = 65.63, ["Neon"] = 259.88, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 287.44, ["Mega"] = 819.47, ["Mega|Ride"] = 926.73, ["Mega|Fly|Ride"] = 958.13}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.05, ["Fly"] = 579.22, ["Ride"] = 21.04, ["Fly|Ride"] = 87.17, ["Neon"] = 7.88, ["Neon|Fly"] = 42.05, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 64.32, ["Mega|Ride"] = 83.78, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.05, ["Fly"] = 42.05, ["Ride"] = 31.02, ["Neon"] = 4.67, ["Neon|Fly"] = 137.82, ["Neon|Ride"] = 23.63, ["Mega"] = 35.57, ["Mega|Ride"] = 62.82, ["Mega|Fly|Ride"] = 178}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 17.95, ["Fly|Ride"] = 262.5, ["Neon"] = 10.47, ["Neon|Ride"] = 31.29, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 102.98, ["Mega|Ride"] = 190.82, ["Mega|Fly|Ride"] = 192.94}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 57.68, ["Fly"] = 87.94, ["Ride"] = 84.07, ["Fly|Ride"] = 105.08, ["Neon"] = 350.89, ["Neon|Ride"] = 390.83, ["Neon|Fly|Ride"] = 670.04, ["Mega|Fly|Ride"] = 901.69}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 230.98, ["Ride"] = 295.32, ["Fly|Ride"] = 420.25, ["Neon"] = 1365.78, ["Neon|Ride"] = 1081.5, ["Neon|Fly|Ride"] = 1260.71, ["Mega"] = 12607.01, ["Mega|Fly|Ride"] = 4593.75}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 3.92, ["Ride"] = 35.84, ["Neon"] = 18.38, ["Mega"] = 78.75, ["Mega|Ride"] = 89.76, ["Mega|Fly|Ride"] = 462.28}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 4.97, ["Neon"] = 27.92, ["Neon|Ride"] = 73.5, ["Neon|Fly|Ride"] = 1722.97, ["Mega"] = 112.8, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 524.26}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.94, ["Fly"] = 155.3, ["Neon"] = 39.37, ["Neon|Ride"] = 62.57, ["Mega"] = 483.67, ["Mega|Ride"] = 337.84}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 21, ["Neon"] = 6.57, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 112.43, ["Mega"] = 36.68, ["Mega|Ride"] = 85.05, ["Mega|Fly|Ride"] = 123.54}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.5, ["Ride"] = 59.07, ["Neon"] = 12.63, ["Mega"] = 28.18, ["Mega|Ride"] = 206.07}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 36.75, ["Ride"] = 18.94, ["Fly|Ride"] = 46.1, ["Neon"] = 3.91, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 32.82, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 281.3}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 32.8, ["Ride"] = 20.94, ["Fly|Ride"] = 58.57, ["Neon"] = 13.15, ["Neon|Fly"] = 31.28, ["Neon|Ride"] = 37.21, ["Neon|Fly|Ride"] = 69.51, ["Mega"] = 221.27, ["Mega|Ride"] = 183.58, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 22.31, ["Ride"] = 42.05, ["Fly|Ride"] = 84.07, ["Neon"] = 96.67, ["Neon|Ride"] = 128.63, ["Mega"] = 360.93, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 63.11, ["Fly"] = 582.75, ["Ride"] = 75.87, ["Fly|Ride"] = 131.25, ["Neon"] = 407.45, ["Neon|Ride"] = 376.68, ["Neon|Fly|Ride"] = 566.47, ["Mega|Ride"] = 1525.46, ["Mega|Fly|Ride"] = 1445.88}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 21.04, ["Fly|Ride"] = 131.25, ["Neon"] = 3.82, ["Neon|Ride"] = 63.04, ["Neon|Fly|Ride"] = 273.45, ["Mega"] = 52.41, ["Mega|Ride"] = 91.35, ["Mega|Fly|Ride"] = 240.19}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 22.11, ["Ride"] = 18.75, ["Fly|Ride"] = 39.4, ["Neon"] = 3.93, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 39.37, ["Mega"] = 38.06, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 2.61, ["Ride"] = 24.92, ["Neon"] = 59.07, ["Neon|Ride"] = 149.2, ["Neon|Fly|Ride"] = 279.47, ["Mega"] = 611, ["Mega|Ride"] = 618.6, ["Mega|Fly|Ride"] = 553.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 182.81, ["Ride"] = 281.3, ["Fly|Ride"] = 328.12, ["Neon|Ride"] = 1470.83, ["Neon|Fly|Ride"] = 2101.18, ["Mega"] = 5603.82, ["Mega|Fly|Ride"] = 5252.19}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 28.08, ["Fly"] = 209.9, ["Ride"] = 46.47, ["Fly|Ride"] = 95.39, ["Neon"] = 195.46, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 729.75, ["Mega|Fly|Ride"] = 736.32}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.05, ["Fly"] = 28.39, ["Ride"] = 18.94, ["Neon"] = 7.77, ["Neon|Ride"] = 48.35, ["Neon|Fly|Ride"] = 168.11, ["Mega"] = 91.88, ["Mega|Ride"] = 111.3, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 17.99, ["Fly|Ride"] = 142.7, ["Neon"] = 21, ["Neon|Ride"] = 65.63, ["Mega"] = 211.32, ["Mega|Ride"] = 433.26}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 23.63, ["Fly"] = 256.36, ["Ride"] = 28.44, ["Fly|Ride"] = 59.07, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 309.28, ["Mega"] = 2521.41, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 588.87}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 96, ["Ride"] = 133.44, ["Fly|Ride"] = 140.79, ["Neon"] = 519.75, ["Neon|Ride"] = 469.88, ["Neon|Fly|Ride"] = 390.83, ["Mega"] = 1390.1, ["Mega|Fly|Ride"] = 1394.14}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 217.6, ["Fly"] = 350.9, ["Ride"] = 255.92, ["Fly|Ride"] = 229.69, ["Neon"] = 775.69, ["Neon|Ride"] = 981.26, ["Neon|Fly|Ride"] = 754.69, ["Mega|Fly|Ride"] = 2826.65}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 15.73, ["Ride"] = 58.85, ["Fly|Ride"] = 119.94, ["Neon"] = 94.4, ["Neon|Ride"] = 144.22, ["Neon|Fly|Ride"] = 772.62, ["Mega"] = 420.25, ["Mega|Ride"] = 415.92, ["Mega|Fly|Ride"] = 474.89}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 24.92, ["Ride"] = 13.13, ["Fly|Ride"] = 32.81, ["Neon"] = 9.14, ["Neon|Fly"] = 70.41, ["Neon|Ride"] = 22.28, ["Neon|Fly|Ride"] = 76.39, ["Mega"] = 61.69, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 153.57}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 3.89, ["Fly"] = 34.8, ["Ride"] = 16.05, ["Fly|Ride"] = 39.95, ["Neon"] = 31.46, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 76.95, ["Mega"] = 216.57, ["Mega|Ride"] = 202.13, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 361.41, ["Ride"] = 326.82, ["Fly|Ride"] = 463.33, ["Neon|Ride"] = 1547.99, ["Neon|Fly|Ride"] = 1470.83, ["Mega|Fly|Ride"] = 6130.18}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Ride"] = 18.94, ["Neon"] = 4.51, ["Neon|Ride"] = 216.62, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 24.45, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 246.91}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 2.63, ["Fly"] = 52.5, ["Ride"] = 17.04, ["Fly|Ride"] = 77.62, ["Neon"] = 19.69, ["Neon|Ride"] = 35.53, ["Neon|Fly|Ride"] = 78.68, ["Mega"] = 270.38, ["Mega|Ride"] = 187.28, ["Mega|Fly|Ride"] = 243.75}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 98.44, ["Ride"] = 140.89, ["Neon"] = 98.83, ["Neon|Ride"] = 281.29, ["Neon|Fly|Ride"] = 420.25, ["Mega"] = 496.13, ["Mega|Ride"] = 501.61, ["Mega|Fly|Ride"] = 615.4}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 86.62, ["Fly"] = 279.47, ["Ride"] = 92.69, ["Fly|Ride"] = 112.43, ["Neon"] = 463.3, ["Neon|Ride"] = 551.25, ["Neon|Fly|Ride"] = 485.52, ["Mega|Fly|Ride"] = 1401.49}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 25.24, ["Fly"] = 25.46, ["Ride"] = 24.86, ["Fly|Ride"] = 49.39, ["Neon"] = 70.41, ["Neon|Ride"] = 62.99, ["Neon|Fly|Ride"] = 134.8, ["Mega"] = 700.75, ["Mega|Ride"] = 733.69, ["Mega|Fly|Ride"] = 393.74}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.05, ["Ride"] = 42.05, ["Fly|Ride"] = 104.03, ["Neon"] = 2.1, ["Neon|Ride"] = 70.41, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 22.23, ["Mega|Ride"] = 49.12, ["Mega|Fly|Ride"] = 420.25}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.12, ["Ride"] = 18.38, ["Fly|Ride"] = 39.38, ["Neon"] = 2.15, ["Neon|Fly"] = 31.28, ["Neon|Ride"] = 28.39, ["Neon|Fly|Ride"] = 68.6, ["Mega"] = 20.89, ["Mega|Fly"] = 46.35, ["Mega|Ride"] = 45.91, ["Mega|Fly|Ride"] = 99.65}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 6.54, ["Fly"] = 105.08, ["Ride"] = 50.23, ["Fly|Ride"] = 177.35, ["Neon"] = 27.4, ["Neon|Fly"] = 92.68, ["Neon|Ride"] = 45.05, ["Neon|Fly|Ride"] = 190.09, ["Mega"] = 90.45, ["Mega|Ride"] = 154.28, ["Mega|Fly|Ride"] = 229.59}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1115.63, ["Ride"] = 1299.38, ["Fly|Ride"] = 1338.75, ["Neon"] = 3923.94, ["Neon|Fly|Ride"] = 3892.88, ["Mega"] = 18070.04, ["Mega|Fly|Ride"] = 12352.86}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 426.46, ["Ride"] = 451.5, ["Fly|Ride"] = 510.57, ["Neon|Ride"] = 1786.01, ["Neon|Fly|Ride"] = 1850.09, ["Mega"] = 13900.8, ["Mega|Fly|Ride"] = 6637.08}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 301.77, ["Ride"] = 332.07, ["Fly|Ride"] = 406.85, ["Neon"] = 656.25, ["Neon|Fly"] = 840.48, ["Neon|Ride"] = 696.92, ["Neon|Fly|Ride"] = 743.03, ["Mega|Fly|Ride"] = 2428.13}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 288.75, ["Fly"] = 329.81, ["Ride"] = 280.52, ["Fly|Ride"] = 416.87, ["Neon"] = 721.88, ["Neon|Fly"] = 7721.61, ["Neon|Ride"] = 630, ["Neon|Fly|Ride"] = 853.13, ["Mega|Ride"] = 3675, ["Mega|Fly|Ride"] = 2966.25}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 21.04, ["Ride"] = 13.11, ["Fly|Ride"] = 53.29, ["Neon"] = 8.43, ["Neon|Ride"] = 39.95, ["Neon|Fly|Ride"] = 54.24, ["Mega"] = 83.68, ["Mega|Ride"] = 96.8, ["Mega|Fly|Ride"] = 140.79}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 261.19, ["Ride"] = 308.44, ["Fly|Ride"] = 525.45, ["Neon"] = 1081.76, ["Neon|Ride"] = 1050.98, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 3684.4, ["Mega|Ride"] = 3412.5, ["Mega|Fly|Ride"] = 3078.23}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.6, ["Fly"] = 183.75, ["Ride"] = 17.07, ["Fly|Ride"] = 41, ["Neon"] = 8.86, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 254.63, ["Mega"] = 77.18, ["Mega|Ride"] = 129.84, ["Mega|Fly|Ride"] = 151.77}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 20.61, ["Fly|Ride"] = 49.88, ["Neon"] = 7.07, ["Neon|Ride"] = 52.55, ["Neon|Fly|Ride"] = 105.08, ["Mega|Ride"] = 132.39, ["Mega|Fly|Ride"] = 150.81}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 57.75, ["Neon"] = 2.63, ["Neon|Ride"] = 28.88, ["Mega"] = 22.91, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 45.02, ["Ride"] = 70.41, ["Fly|Ride"] = 459.38, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 1158.42, ["Mega|Ride"] = 897.75, ["Mega|Fly|Ride"] = 972.57}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 3.7, ["Fly"] = 65.61, ["Ride"] = 18.38, ["Neon"] = 32.82, ["Neon|Fly|Ride"] = 280.52, ["Mega"] = 187.02}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Fly"] = 21.04, ["Ride"] = 45.94, ["Neon"] = 3.4, ["Neon|Fly"] = 45.2, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 139.91, ["Mega"] = 24.93, ["Mega|Fly"] = 107.18, ["Mega|Ride"] = 62.79, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 39.29, ["Neon"] = 5.24, ["Neon|Fly"] = 86.44, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 48.35, ["Mega"] = 64.05, ["Mega|Fly"] = 179.22, ["Mega|Ride"] = 84, ["Mega|Fly|Ride"] = 126.09}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 2.1, ["Fly"] = 56.75, ["Ride"] = 30.49, ["Fly|Ride"] = 55.26, ["Neon"] = 105.08, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 251.99, ["Mega"] = 237.57, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 9.19, ["Ride"] = 23.91, ["Fly|Ride"] = 630, ["Neon"] = 131.25, ["Mega"] = 463.38, ["Mega|Ride"] = 336.2, ["Mega|Fly|Ride"] = 420.25}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.86, ["Ride"] = 24.91, ["Fly|Ride"] = 87.94, ["Neon"] = 37.05, ["Neon|Ride"] = 79.97, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 336, ["Mega|Ride"] = 280.52}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 17.32, ["Fly|Ride"] = 84, ["Neon"] = 3.93, ["Neon|Ride"] = 25.24, ["Neon|Fly|Ride"] = 57.75, ["Mega"] = 44.63, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 315.19}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 164.07, ["Fly"] = 210.16, ["Ride"] = 144.27, ["Fly|Ride"] = 255.94, ["Neon"] = 1253.97, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 890.31, ["Neon|Fly|Ride"] = 525, ["Mega"] = 8404.68, ["Mega|Fly|Ride"] = 3628.73}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.32, ["Ride"] = 14.39, ["Fly|Ride"] = 33.45, ["Neon"] = 2.46, ["Neon|Fly"] = 56.75, ["Neon|Ride"] = 19.65, ["Neon|Fly|Ride"] = 59.9, ["Mega"] = 39.38, ["Mega|Ride"] = 66.07, ["Mega|Fly|Ride"] = 118.1}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 11.92, ["Ride"] = 39.38, ["Fly|Ride"] = 94.5, ["Neon"] = 76.37, ["Neon|Ride"] = 145.97, ["Neon|Fly|Ride"] = 309.28, ["Mega"] = 267.22, ["Mega|Ride"] = 279.47, ["Mega|Fly|Ride"] = 463.38}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 30.19, ["Ride"] = 72.96, ["Fly|Ride"] = 70.41, ["Neon"] = 137.13, ["Neon|Ride"] = 308.13, ["Mega"] = 696.94, ["Mega|Ride"] = 696.97, ["Mega|Fly|Ride"] = 813.17}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 161.25, ["Fly"] = 249.38, ["Ride"] = 196.64, ["Fly|Ride"] = 294.62, ["Neon"] = 716.63, ["Neon|Ride"] = 834.75, ["Neon|Fly|Ride"] = 771.15, ["Mega|Fly|Ride"] = 3145.46}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 14.44, ["Neon"] = 99.62, ["Mega"] = 327.48, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 700.75}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 26.22, ["Ride"] = 54.66, ["Fly|Ride"] = 629.31, ["Neon"] = 183.35, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 840.48, ["Mega"] = 601.8, ["Mega|Ride"] = 893.13, ["Mega|Fly|Ride"] = 1246.88}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 917.44, ["Ride"] = 1036.88, ["Fly|Ride"] = 1089.38, ["Neon|Ride"] = 6303.51, ["Neon|Fly|Ride"] = 4048.96, ["Mega|Fly|Ride"] = 19471.52}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 5.25, ["Fly"] = 35.93, ["Ride"] = 21, ["Fly|Ride"] = 62.68, ["Neon"] = 28.4, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 77.38, ["Neon|Fly|Ride"] = 200.82, ["Mega"] = 153.4, ["Mega|Fly"] = 561.03, ["Mega|Ride"] = 185.07, ["Mega|Fly|Ride"] = 532.35}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 3.92, ["Fly"] = 13867.71, ["Ride"] = 39.38, ["Neon"] = 38.03, ["Neon|Ride"] = 92.67, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 212.63, ["Mega|Ride"] = 229.38, ["Mega|Fly|Ride"] = 280.52}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.05, ["Ride"] = 24.93, ["Fly|Ride"] = 942.38, ["Neon"] = 12.63, ["Neon|Ride"] = 42.09, ["Neon|Fly|Ride"] = 309.28, ["Mega"] = 93.02, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 415}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 19.67, ["Ride"] = 33.66, ["Fly|Ride"] = 91.87, ["Neon"] = 52.41, ["Neon|Ride"] = 91.77, ["Neon|Fly|Ride"] = 192.73, ["Mega"] = 341.16, ["Mega|Ride"] = 332.07, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 3.71, ["Fly"] = 19.72, ["Ride"] = 15.74, ["Fly|Ride"] = 39.11, ["Neon"] = 9.85, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 30.17, ["Neon|Fly|Ride"] = 54.55, ["Mega"] = 281.74, ["Mega|Ride"] = 104.55, ["Mega|Fly|Ride"] = 218.67}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 19.65, ["Neon"] = 6.56, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 37.07, ["Neon|Fly|Ride"] = 140.43, ["Mega"] = 94.05, ["Mega|Ride"] = 153.56, ["Mega|Fly|Ride"] = 111.7}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 168, ["Ride"] = 210.13, ["Fly|Ride"] = 350.9, ["Neon"] = 771.15, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 771.15, ["Mega|Fly|Ride"] = 3222.15}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.35, ["Ride"] = 27.2, ["Neon"] = 7.85, ["Neon|Fly"] = 77.62, ["Neon|Ride"] = 31.29, ["Neon|Fly|Ride"] = 420.25, ["Mega"] = 77.41, ["Mega|Ride"] = 83.57, ["Mega|Fly|Ride"] = 179.42}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 3.65, ["Fly"] = 408.19, ["Neon"] = 77.42, ["Mega"] = 210, ["Mega|Ride"] = 222.74}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.28, ["Fly"] = 81.46, ["Ride"] = 21, ["Neon"] = 7.02, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 203.03, ["Mega"] = 91.88, ["Mega|Ride"] = 211.3, ["Mega|Fly|Ride"] = 383.54}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 118.12, ["Fly"] = 354.9, ["Ride"] = 157.5, ["Fly|Ride"] = 416.07, ["Neon"] = 326.59, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 548.63, ["Mega"] = 1821.73, ["Mega|Ride"] = 1464.52, ["Mega|Fly|Ride"] = 1785}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 22.31, ["Ride"] = 59.07, ["Fly|Ride"] = 525.31, ["Neon"] = 120.56, ["Neon|Fly"] = 155.21, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 294.18, ["Mega"] = 498.75, ["Mega|Ride"] = 558.92, ["Mega|Fly|Ride"] = 553.88}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 17.67, ["Ride"] = 26.17, ["Neon"] = 103.1, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 153.28, ["Mega"] = 393.74, ["Mega|Ride"] = 378.23, ["Mega|Fly|Ride"] = 431.82}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 31.29, ["Neon"] = 2.63, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 34.38, ["Mega"] = 31.4, ["Mega|Ride"] = 74.73}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 78.66, ["Fly"] = 91.88, ["Ride"] = 103.79, ["Fly|Ride"] = 152.25, ["Neon"] = 378.74, ["Neon|Ride"] = 772.62, ["Neon|Fly|Ride"] = 298.86, ["Mega|Fly|Ride"] = 903}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 19.31, ["Neon"] = 3.7, ["Neon|Fly|Ride"] = 588, ["Mega"] = 60.88}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 19.69, ["Fly"] = 140.05, ["Ride"] = 30.19, ["Fly|Ride"] = 86.63, ["Neon"] = 45.76, ["Neon|Ride"] = 84.07, ["Neon|Fly|Ride"] = 245.85, ["Mega"] = 367.5, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 415}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 43.17, ["Ride"] = 76.11, ["Fly|Ride"] = 109.73, ["Neon"] = 209.56, ["Neon|Ride"] = 250.88, ["Neon|Fly|Ride"] = 336.2, ["Mega|Ride"] = 1091.56, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 14.41, ["Fly|Ride"] = 47.17, ["Neon"] = 2.1, ["Neon|Fly"] = 27.71, ["Neon|Ride"] = 12.75, ["Neon|Fly|Ride"] = 21.04, ["Mega"] = 18.57, ["Mega|Fly"] = 35.74, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 55.28}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 3.35, ["Ride"] = 16.83, ["Fly|Ride"] = 98.65, ["Neon"] = 28.39, ["Neon|Ride"] = 56.59, ["Neon|Fly|Ride"] = 111.2, ["Mega"] = 220.49, ["Mega|Ride"] = 104.1, ["Mega|Fly|Ride"] = 418.59}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 16.79, ["Ride"] = 43.31, ["Neon"] = 87.05, ["Neon|Ride"] = 93.11, ["Neon|Fly|Ride"] = 618.56, ["Mega"] = 540.54, ["Mega|Ride"] = 514.26, ["Mega|Fly|Ride"] = 628.69}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.05, ["Ride"] = 23.09, ["Fly|Ride"] = 210.13, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 18.38, ["Mega|Ride"] = 39.4, ["Mega|Fly|Ride"] = 377.35}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.82, ["Fly"] = 210, ["Ride"] = 27.36, ["Fly|Ride"] = 78.75, ["Neon"] = 16.79, ["Neon|Ride"] = 74.94, ["Neon|Fly|Ride"] = 214.61, ["Mega"] = 561.03, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 416.95}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 10.32, ["Fly"] = 42.05, ["Ride"] = 17.07, ["Fly|Ride"] = 59.07, ["Neon"] = 112.22, ["Neon|Ride"] = 77.63, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 309.31, ["Mega|Ride"] = 315.19, ["Mega|Fly|Ride"] = 420.25}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.47, ["Ride"] = 23.14, ["Neon"] = 23.23, ["Neon|Fly"] = 699.57, ["Neon|Ride"] = 39.26, ["Mega"] = 231.7, ["Mega|Ride"] = 240.97, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 17.46, ["Fly"] = 2101.18, ["Neon"] = 104.98, ["Neon|Ride"] = 209.36, ["Neon|Fly|Ride"] = 6177.4, ["Mega"] = 393.75, ["Mega|Ride"] = 406.59, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 22.18, ["Fly|Ride"] = 126.41, ["Neon"] = 5.84, ["Neon|Ride"] = 39.38, ["Mega"] = 157.49, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 241.5, ["Mega|Fly|Ride"] = 270.69}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.05, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 28.39, ["Mega"] = 27.56, ["Mega|Ride"] = 124.26, ["Mega|Fly|Ride"] = 420.25}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 35.44}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 49.88, ["Fly"] = 102.38, ["Ride"] = 40.01, ["Fly|Ride"] = 137.24, ["Neon"] = 210.13, ["Neon|Ride"] = 280.52, ["Neon|Fly|Ride"] = 1050.59, ["Mega|Ride"] = 979.16, ["Mega|Fly|Ride"] = 773.2}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Ride"] = 15.8, ["Fly|Ride"] = 140.59, ["Neon"] = 2.63, ["Mega"] = 21.06, ["Mega|Ride"] = 105.08, ["Mega|Fly|Ride"] = 210.13}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 523.68, ["Ride"] = 521.07, ["Fly|Ride"] = 539.21, ["Neon"] = 4202.35, ["Neon|Ride"] = 2381.68, ["Neon|Fly|Ride"] = 1968.75, ["Mega"] = 16809.34, ["Mega|Fly|Ride"] = 5841.26}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 262.5, ["Fly"] = 26.24, ["Ride"] = 38.96, ["Fly|Ride"] = 56.75, ["Neon"] = 26.64, ["Neon|Ride"] = 98.22, ["Neon|Fly|Ride"] = 561.03, ["Mega|Fly|Ride"] = 525.18}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 3.42, ["Fly"] = 91.88, ["Ride"] = 19.69, ["Fly|Ride"] = 42.05, ["Neon"] = 39.37, ["Neon|Ride"] = 35.47, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 277.94, ["Mega|Ride"] = 155.54, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 14.44, ["Ride"] = 65.63, ["Fly|Ride"] = 168.11, ["Neon"] = 64.19, ["Neon|Ride"] = 140.79, ["Mega"] = 926.73, ["Mega|Ride"] = 557.82, ["Mega|Fly|Ride"] = 756.44}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 2.25, ["Fly"] = 49.4, ["Ride"] = 31.49, ["Fly|Ride"] = 393.75, ["Neon"] = 39.37, ["Mega"] = 292.85, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 11.8, ["Ride"] = 69.51, ["Fly|Ride"] = 157.5, ["Neon"] = 73.44, ["Neon|Ride"] = 115.84, ["Neon|Fly|Ride"] = 273.17, ["Mega"] = 317.75, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 490.64}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 6.17, ["Fly"] = 105, ["Ride"] = 24.19, ["Fly|Ride"] = 131.25, ["Neon"] = 27.57, ["Neon|Ride"] = 56.97, ["Neon|Fly|Ride"] = 185.35, ["Mega"] = 168, ["Mega|Fly"] = 485.39, ["Mega|Ride"] = 273.17, ["Mega|Fly|Ride"] = 334.84}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.05, ["Fly"] = 39.95, ["Ride"] = 17.07, ["Fly|Ride"] = 75.66, ["Neon"] = 2.1, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 23.28, ["Neon|Fly|Ride"] = 59.76, ["Mega"] = 17.05, ["Mega|Fly"] = 62.57, ["Mega|Ride"] = 36.74, ["Mega|Fly|Ride"] = 65.63}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 4.66, ["Fly"] = 42.05, ["Ride"] = 39.31, ["Fly|Ride"] = 42.05, ["Neon"] = 53.1, ["Neon|Fly"] = 386.85, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 123.94, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 240.07, ["Ride"] = 278.66, ["Fly|Ride"] = 308.44, ["Neon"] = 1260.71, ["Neon|Ride"] = 1155, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 4633.61, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 74.44, ["Ride"] = 119.9, ["Fly|Ride"] = 7703.95, ["Neon"] = 378.74, ["Neon|Ride"] = 420.25, ["Neon|Fly|Ride"] = 603.05, ["Mega"] = 4202.35, ["Mega|Ride"] = 1955.15, ["Mega|Fly|Ride"] = 1706.23}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 28.41, ["Ride"] = 21, ["Fly|Ride"] = 35.4, ["Neon"] = 5.1, ["Neon|Ride"] = 17.46, ["Neon|Fly|Ride"] = 53.45, ["Mega"] = 46.35, ["Mega|Fly"] = 209.08, ["Mega|Ride"] = 90.93, ["Mega|Fly|Ride"] = 154.66}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.05, ["Fly"] = 19.59, ["Ride"] = 14.44, ["Fly|Ride"] = 31.5, ["Neon"] = 6.3, ["Neon|Fly"] = 35.93, ["Neon|Ride"] = 19.88, ["Neon|Fly|Ride"] = 54.9, ["Mega"] = 63.74, ["Mega|Fly"] = 140.79, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 152.24}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.5, ["Ride"] = 18.88, ["Fly|Ride"] = 98.44, ["Neon"] = 13.12, ["Neon|Fly|Ride"] = 210.13, ["Mega"] = 131.25}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 227.07, ["Fly"] = 463.38, ["Ride"] = 275.63, ["Fly|Ride"] = 344.74, ["Neon"] = 2163.5, ["Neon|Ride"] = 1078.96, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Ride"] = 8404.68, ["Mega|Fly|Ride"] = 3088.73}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 12.63, ["Fly|Ride"] = 32.82, ["Neon"] = 15.68, ["Neon|Fly"] = 155.21, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 263.93, ["Mega|Ride"] = 196.47, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.81, ["Ride"] = 39.38, ["Fly|Ride"] = 210.13, ["Neon"] = 11.82, ["Neon|Ride"] = 70.41, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 197.39, ["Mega|Ride"] = 126.09, ["Mega|Fly|Ride"] = 328.79}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 18.94, ["Neon"] = 3.77, ["Neon|Ride"] = 26.52, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 63, ["Mega|Ride"] = 93.19}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 9.98, ["Fly"] = 54.73, ["Ride"] = 26.92, ["Fly|Ride"] = 45.94, ["Neon"] = 140.04, ["Neon|Fly"] = 112.43, ["Neon|Ride"] = 79.99, ["Neon|Fly|Ride"] = 219.44, ["Mega"] = 575.3, ["Mega|Ride"] = 406.59, ["Mega|Fly|Ride"] = 548.59}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 43.32, ["Ride"] = 75.51, ["Fly|Ride"] = 170.63, ["Neon"] = 104.9, ["Neon|Fly"] = 231.66, ["Neon|Ride"] = 156.44, ["Neon|Fly|Ride"] = 293.43, ["Mega"] = 367.5, ["Mega|Fly"] = 2206.24, ["Mega|Ride"] = 393.37, ["Mega|Fly|Ride"] = 452.81}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 19.69, ["Fly"] = 35.89, ["Ride"] = 41.99, ["Fly|Ride"] = 55.12, ["Neon"] = 119.17, ["Neon|Ride"] = 143.32, ["Neon|Fly|Ride"] = 219.19, ["Mega|Ride"] = 783.12, ["Mega|Fly|Ride"] = 618.6}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.05, ["Fly"] = 16.27, ["Ride"] = 12.55, ["Fly|Ride"] = 29.98, ["Neon"] = 2.1, ["Neon|Fly"] = 13.21, ["Neon|Ride"] = 18.26, ["Neon|Fly|Ride"] = 48.35, ["Mega"] = 19.65, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 177.07, ["Fly"] = 236.25, ["Ride"] = 204.75, ["Fly|Ride"] = 286.13, ["Neon|Ride"] = 912.87, ["Neon|Fly|Ride"] = 784.8, ["Mega|Fly|Ride"] = 3256.82}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 10.45, ["Fly"] = 65.63, ["Ride"] = 42, ["Neon"] = 109.56, ["Neon|Ride"] = 53.29, ["Mega"] = 392.93, ["Mega|Ride"] = 314.99, ["Mega|Fly|Ride"] = 311.07}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 15.73, ["Fly|Ride"] = 59.07, ["Neon"] = 8.43, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 61.67, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 259.49}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 140.79, ["Ride"] = 28.39, ["Fly|Ride"] = 41, ["Neon"] = 2.1, ["Neon|Fly"] = 17.38, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 96.74, ["Mega"] = 22.05, ["Mega|Fly"] = 137.64, ["Mega|Ride"] = 39.4, ["Mega|Fly|Ride"] = 108.83}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.05, ["Fly"] = 18.94, ["Ride"] = 20.41, ["Fly|Ride"] = 140.79, ["Neon"] = 15.73, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 111.99, ["Mega|Ride"] = 122.16}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 9.91, ["Fly"] = 32.26, ["Ride"] = 27.46, ["Fly|Ride"] = 55.6, ["Neon"] = 42.25, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 309.94, ["Mega|Ride"] = 310.31, ["Mega|Fly|Ride"] = 347.82}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 6.29, ["Ride"] = 39.38, ["Neon"] = 53.44, ["Neon|Fly|Ride"] = 105, ["Mega"] = 140.79, ["Mega|Ride"] = 359.12, ["Mega|Fly|Ride"] = 230.1}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.05, ["Ride"] = 42.05, ["Fly|Ride"] = 56.75, ["Neon"] = 2.26, ["Neon|Ride"] = 32.82, ["Mega"] = 20.73, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 185.33}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 9.18, ["Ride"] = 24.91, ["Fly|Ride"] = 94.5, ["Neon"] = 26.25, ["Neon|Fly"] = 102.38, ["Neon|Ride"] = 45.91, ["Neon|Fly|Ride"] = 116.63, ["Mega"] = 140.79, ["Mega|Ride"] = 168.13, ["Mega|Fly|Ride"] = 257.75}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 31.4, ["Neon"] = 6.22, ["Neon|Ride"] = 70.55, ["Neon|Fly|Ride"] = 108.9, ["Mega"] = 24.68, ["Mega|Ride"] = 56.67, ["Mega|Fly|Ride"] = 615.9}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 40.05, ["Ride"] = 17.26, ["Fly|Ride"] = 70.41, ["Neon"] = 4.65, ["Neon|Ride"] = 17.03, ["Neon|Fly|Ride"] = 40.11, ["Mega"] = 47.17, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1050, ["Fly"] = 1048.69, ["Ride"] = 980.49, ["Fly|Ride"] = 1401.49, ["Neon"] = 4941.98, ["Neon|Fly|Ride"] = 4097.94, ["Mega|Fly|Ride"] = 13746.73}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 15.32, ["Ride"] = 15.74, ["Fly|Ride"] = 37.84, ["Neon"] = 12.59, ["Neon|Ride"] = 17.38, ["Neon|Fly|Ride"] = 92.69, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.05, ["Fly"] = 26.25, ["Ride"] = 26.25, ["Neon"] = 6.18, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 39.25, ["Mega|Ride"] = 83.98, ["Mega|Fly|Ride"] = 214.43}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 17.38, ["Fly"] = 25.24, ["Ride"] = 27.34, ["Fly|Ride"] = 50.45, ["Neon"] = 47.39, ["Neon|Fly"] = 46.34, ["Neon|Ride"] = 39.35, ["Neon|Fly|Ride"] = 91.72, ["Mega|Ride"] = 280.52, ["Mega|Fly|Ride"] = 304.26}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 11.82, ["Fly|Ride"] = 37.84, ["Neon"] = 6.18, ["Neon|Fly"] = 41.64, ["Neon|Ride"] = 22.37, ["Neon|Fly|Ride"] = 59.84, ["Mega"] = 64.22, ["Mega|Ride"] = 99.65, ["Mega|Fly|Ride"] = 182.44}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 59.06, ["Ride"] = 108.89, ["Neon"] = 150.94, ["Neon|Ride"] = 338.63, ["Mega"] = 769.13, ["Mega|Ride"] = 972.86}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 21.04, ["Ride"] = 19.69, ["Fly|Ride"] = 62.87, ["Neon"] = 5.25, ["Neon|Fly"] = 36.75, ["Neon|Ride"] = 27.69, ["Mega"] = 72.06, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 196.47}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 3.03, ["Fly"] = 73.41, ["Ride"] = 18.16, ["Fly|Ride"] = 65.63, ["Neon"] = 17.37, ["Neon|Fly"] = 147.1, ["Neon|Ride"] = 46.55, ["Neon|Fly|Ride"] = 140.04, ["Mega"] = 175.46, ["Mega|Ride"] = 203.81, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 140.79, ["Fly|Ride"] = 65.58, ["Neon"] = 17.07, ["Neon|Fly"] = 62.55, ["Mega"] = 110.78}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 20.1, ["Fly|Ride"] = 42.05, ["Neon"] = 3.86, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 90.46, ["Mega"] = 52.55, ["Mega|Fly"] = 108.94, ["Mega|Ride"] = 69.65, ["Mega|Fly|Ride"] = 167.5}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 15.72, ["Fly"] = 35.47, ["Ride"] = 19.69, ["Fly|Ride"] = 37.14, ["Neon|Ride"] = 119.78, ["Neon|Fly|Ride"] = 123.38, ["Mega"] = 840.48, ["Mega|Ride"] = 520.06, ["Mega|Fly|Ride"] = 341.67}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 748, ["Ride"] = 825.57, ["Fly|Ride"] = 840, ["Neon"] = 2015.99, ["Neon|Ride"] = 1837.5, ["Neon|Fly|Ride"] = 1927.46, ["Mega|Ride"] = 7705, ["Mega|Fly|Ride"] = 4790.63}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 54.46, ["Ride"] = 11.53, ["Fly|Ride"] = 26.23, ["Neon"] = 3.73, ["Neon|Fly"] = 28.23, ["Neon|Ride"] = 17.37, ["Neon|Fly|Ride"] = 63.62, ["Mega"] = 30.09, ["Mega|Ride"] = 50.93, ["Mega|Fly|Ride"] = 124.52}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.36, ["Ride"] = 39.38, ["Fly|Ride"] = 116.82, ["Neon"] = 38.06, ["Neon|Ride"] = 125.99, ["Neon|Fly|Ride"] = 210.13, ["Mega"] = 157.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 59.01, ["Ride"] = 69.54, ["Fly|Ride"] = 207.27, ["Neon"] = 487.54, ["Neon|Ride"] = 377.67, ["Neon|Fly|Ride"] = 449.67, ["Mega"] = 2935.4, ["Mega|Fly|Ride"] = 1540.18}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 34.96, ["Ride"] = 59.04, ["Fly|Ride"] = 301.88, ["Neon"] = 136.59, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 840.48, ["Mega"] = 700.75, ["Mega|Ride"] = 729.12, ["Mega|Fly|Ride"] = 910.88}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 15.69, ["Ride"] = 32.17, ["Fly|Ride"] = 210.13, ["Neon"] = 78.91, ["Neon|Ride"] = 138.87, ["Neon|Fly|Ride"] = 209.03, ["Mega"] = 418.15, ["Mega|Ride"] = 361.36, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 32.82, ["Fly"] = 112.43, ["Ride"] = 108.98, ["Neon"] = 105.08, ["Neon|Ride"] = 355.62, ["Neon|Fly|Ride"] = 463.35, ["Mega"] = 309.31, ["Mega|Ride"] = 340.74, ["Mega|Fly|Ride"] = 538.79}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 14.37, ["Ride"] = 28.39, ["Neon"] = 164.83, ["Neon|Ride"] = 209.66, ["Neon|Fly|Ride"] = 525, ["Mega"] = 656.15, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 769.79}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 4.65}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 4.66, ["Ride"] = 27.56, ["Fly|Ride"] = 59.07, ["Neon"] = 59.07, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 56.75, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 232.2, ["Mega|Ride"] = 216.57, ["Mega|Fly|Ride"] = 237.54}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.59, ["Ride"] = 96.93, ["Neon"] = 52.5, ["Mega"] = 367.49, ["Mega|Fly|Ride"] = 945.54}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 43.22, ["Fly"] = 101.06, ["Ride"] = 58.97, ["Fly|Ride"] = 105, ["Neon"] = 232.2, ["Neon|Ride"] = 236.15, ["Neon|Fly|Ride"] = 216.57, ["Mega"] = 704.66, ["Mega|Ride"] = 590.63, ["Mega|Fly|Ride"] = 626.75}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.31, ["Fly"] = 18.8, ["Ride"] = 14.11, ["Fly|Ride"] = 34.13, ["Neon"] = 22.11, ["Neon|Fly"] = 40.78, ["Neon|Ride"] = 31.29, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 328.13, ["Mega|Ride"] = 279.51, ["Mega|Fly|Ride"] = 223.11}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 10.49, ["Ride"] = 21.06, ["Fly|Ride"] = 83.94, ["Neon"] = 22.32, ["Neon|Fly"] = 2316.38, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 98.77, ["Mega"] = 104.81, ["Mega|Fly"] = 301.45, ["Mega|Ride"] = 172.46, ["Mega|Fly|Ride"] = 257.6}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 4.07, ["Neon|Ride"] = 198.09, ["Mega"] = 115.86, ["Mega|Ride"] = 96.6}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 28.87, ["Fly"] = 84.07, ["Ride"] = 43.32, ["Fly|Ride"] = 79.56, ["Neon"] = 112.65, ["Neon|Ride"] = 188.07, ["Mega"] = 840.48, ["Mega|Ride"] = 741.72, ["Mega|Fly|Ride"] = 654.93}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.05, ["Ride"] = 45.94, ["Neon"] = 6.57, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 98.44}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.76, ["Ride"] = 276.94, ["Neon"] = 45.94, ["Neon|Ride"] = 155.24, ["Neon|Fly|Ride"] = 294.18, ["Mega"] = 262.5, ["Mega|Ride"] = 321.49, ["Mega|Fly|Ride"] = 981.26}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 15.74, ["Fly|Ride"] = 70.41, ["Neon"] = 7.86, ["Neon|Ride"] = 35.74, ["Neon|Fly|Ride"] = 131.25, ["Mega|Ride"] = 167.35, ["Mega|Fly|Ride"] = 233.25}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 3.93, ["Fly"] = 43.32, ["Ride"] = 23.6, ["Neon"] = 91.88, ["Neon|Ride"] = 126.09, ["Mega"] = 309.31, ["Mega|Ride"] = 420.25, ["Mega|Fly|Ride"] = 417.38}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 2.56, ["Ride"] = 92.68, ["Neon"] = 25.24, ["Neon|Ride"] = 108.9, ["Neon|Fly|Ride"] = 210.13, ["Mega"] = 196.88, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 314.14}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 28.38, ["Ride"] = 67.4, ["Neon"] = 161.43, ["Neon|Ride"] = 238.5, ["Mega"] = 771.75, ["Mega|Ride"] = 1260.71, ["Mega|Fly|Ride"] = 866.25}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 17.07, ["Ride"] = 53.48, ["Neon"] = 110.83, ["Neon|Ride"] = 231.68, ["Mega"] = 322.17, ["Mega|Ride"] = 274.31}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 5.76, ["Ride"] = 105, ["Neon"] = 108.44, ["Neon|Ride"] = 393.75, ["Mega"] = 431.82, ["Mega|Ride"] = 419.2, ["Mega|Fly|Ride"] = 1680.95}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 12.7, ["Ride"] = 105, ["Fly|Ride"] = 262.5, ["Neon"] = 59.07, ["Neon|Ride"] = 840.48, ["Neon|Fly|Ride"] = 280.52, ["Mega"] = 511.88, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 839.43}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.82, ["Neon"] = 49.39, ["Mega"] = 298.88}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 24.13, ["Ride"] = 14.44, ["Fly|Ride"] = 62.99, ["Neon"] = 3.62, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 33.64, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 31.29, ["Mega|Ride"] = 52.68, ["Mega|Fly|Ride"] = 166.01}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 7.62, ["Ride"] = 45.12, ["Neon"] = 31.29, ["Neon|Fly"] = 463.3, ["Neon|Ride"] = 124.85, ["Neon|Fly|Ride"] = 164.06, ["Mega"] = 112.43, ["Mega|Ride"] = 266.44, ["Mega|Fly|Ride"] = 558.93}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.05, ["Fly"] = 28.38, ["Ride"] = 19.69, ["Fly|Ride"] = 44.56, ["Neon"] = 5.25, ["Neon|Fly"] = 32.59, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 67.26, ["Mega"] = 42.31, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 140.79}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 3.93, ["Fly"] = 59.07, ["Ride"] = 23.08, ["Fly|Ride"] = 118.13, ["Neon"] = 17.38, ["Neon|Ride"] = 87.76, ["Neon|Fly|Ride"] = 260.56, ["Mega"] = 451.55, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 463.38}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.93, ["Ride"] = 32.82, ["Fly|Ride"] = 77.62, ["Neon|Ride"] = 155.24, ["Mega"] = 420.25, ["Mega|Fly|Ride"] = 926.73}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 3.93, ["Fly"] = 28.88, ["Ride"] = 16.52, ["Fly|Ride"] = 53.82, ["Neon"] = 46.35, ["Neon|Fly"] = 105.69, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 97.07, ["Mega"] = 231.77, ["Mega|Ride"] = 237.45, ["Mega|Fly|Ride"] = 256.28}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.72, ["Ride"] = 18.38, ["Fly|Ride"] = 59.57, ["Neon"] = 17.38, ["Neon|Ride"] = 462.19, ["Mega"] = 166.68, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 490.64}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.83, ["Fly"] = 131.25, ["Ride"] = 42.04, ["Neon"] = 19.77, ["Neon|Fly"] = 41.96, ["Neon|Ride"] = 46.35, ["Neon|Fly|Ride"] = 201.56, ["Mega"] = 141.11, ["Mega|Ride"] = 305.81, ["Mega|Fly|Ride"] = 290.07}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 6.33, ["Ride"] = 59.36, ["Fly|Ride"] = 70.41, ["Neon"] = 57.63, ["Neon|Ride"] = 126.59, ["Neon|Fly|Ride"] = 251.35, ["Mega"] = 273, ["Mega|Fly"] = 981.26, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 507.94}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 62.88, ["Fly"] = 98.77, ["Ride"] = 84.96, ["Fly|Ride"] = 155.21, ["Neon"] = 237.57, ["Neon|Ride"] = 217.88, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 1232.18, ["Mega|Ride"] = 997.5, ["Mega|Fly|Ride"] = 1109.68}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 19.34, ["Fly|Ride"] = 65.63, ["Neon"] = 3.3, ["Neon|Ride"] = 28.39, ["Mega"] = 28.39, ["Mega|Ride"] = 69.28, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 6.56, ["Ride"] = 131.25, ["Mega"] = 312.38, ["Mega|Ride"] = 406.59, ["Mega|Fly|Ride"] = 840.48}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 46.09, ["Ride"] = 115.5, ["Neon"] = 196.88, ["Neon|Ride"] = 209.99, ["Neon|Fly|Ride"] = 617.75, ["Mega|Ride"] = 1092.61, ["Mega|Fly|Ride"] = 1452.65}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 4.66, ["Fly"] = 190.32, ["Ride"] = 32.07, ["Fly|Ride"] = 126, ["Neon"] = 23.29, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 126.09, ["Mega|Ride"] = 226.74, ["Mega|Fly|Ride"] = 309.94}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 15.65, ["Fly|Ride"] = 79.31, ["Neon"] = 2.25, ["Neon|Ride"] = 18.94, ["Mega"] = 18.38, ["Mega|Fly"] = 58.85, ["Mega|Ride"] = 46.47, ["Mega|Fly|Ride"] = 118.11}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 23.62, ["Ride"] = 14, ["Fly|Ride"] = 32.82, ["Neon"] = 6.56, ["Neon|Fly"] = 25.5, ["Neon|Ride"] = 34.85, ["Neon|Fly|Ride"] = 70.41, ["Mega"] = 111.61, ["Mega|Ride"] = 108.9, ["Mega|Fly|Ride"] = 210.42}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.05, ["Fly"] = 18.94, ["Ride"] = 18.54, ["Neon"] = 2.63, ["Neon|Fly"] = 92.68, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 87.21, ["Mega"] = 77.63, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 120.83}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Ride"] = 15.68, ["Fly|Ride"] = 91.42, ["Neon"] = 3.91, ["Neon|Fly"] = 56.75, ["Neon|Ride"] = 19.65, ["Neon|Fly|Ride"] = 39.99, ["Mega"] = 34.09, ["Mega|Fly"] = 168, ["Mega|Ride"] = 60.96, ["Mega|Fly|Ride"] = 162.3}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.05, ["Ride"] = 131.25, ["Neon"] = 2.1, ["Neon|Ride"] = 42.05, ["Mega"] = 31.28, ["Mega|Ride"] = 98.84, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 3.7, ["Ride"] = 157.5, ["Fly|Ride"] = 357.21, ["Neon"] = 20.6, ["Neon|Fly"] = 140.79, ["Neon|Ride"] = 40.43, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 207.38, ["Mega|Ride"] = 231.7, ["Mega|Fly|Ride"] = 705.48}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 5.55, ["Ride"] = 26.25, ["Fly|Ride"] = 84.07, ["Neon"] = 62.91, ["Neon|Ride"] = 94.59, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 340.4, ["Mega|Ride"] = 563.48, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 5.2, ["Fly"] = 19.69, ["Ride"] = 16.21, ["Fly|Ride"] = 47.87, ["Neon"] = 41.68, ["Neon|Fly"] = 105.41, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 98.84, ["Mega|Ride"] = 309.31, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 52.5, ["Ride"] = 98.9, ["Fly|Ride"] = 262.49, ["Neon"] = 473.83, ["Neon|Ride"] = 525.31, ["Mega"] = 3089.46, ["Mega|Ride"] = 840.48, ["Mega|Fly|Ride"] = 1750.28}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 17.38, ["Ride"] = 42.03, ["Neon"] = 65.63, ["Neon|Fly"] = 126.09, ["Mega"] = 607.03, ["Mega|Fly"] = 645.07, ["Mega|Ride"] = 577.5, ["Mega|Fly|Ride"] = 1020.48}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.05, ["Fly"] = 19.69, ["Ride"] = 14.43, ["Fly|Ride"] = 54.87, ["Neon"] = 2.61, ["Neon|Fly"] = 42.05, ["Neon|Ride"] = 20.05, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 19.69, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 13.13, ["Fly|Ride"] = 50.51, ["Neon"] = 3.14, ["Neon|Fly"] = 19.67, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 39.34, ["Mega|Ride"] = 72.35, ["Mega|Fly|Ride"] = 94.5}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 366.85, ["Ride"] = 477.08, ["Fly|Ride"] = 510.07, ["Neon|Fly|Ride"] = 1801.05, ["Mega|Fly|Ride"] = 8404.68}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 15.8, ["Ride"] = 137.82, ["Fly|Ride"] = 309.25, ["Neon"] = 33.59, ["Neon|Ride"] = 210, ["Mega"] = 500.1, ["Mega|Ride"] = 524.99, ["Mega|Fly|Ride"] = 1260.71}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 28.43, ["Ride"] = 15.74, ["Fly|Ride"] = 52.49, ["Neon"] = 3.92, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 39.15, ["Mega"] = 36.75, ["Mega|Ride"] = 54.42, ["Mega|Fly|Ride"] = 88.04}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 62.91, ["Ride"] = 105, ["Fly|Ride"] = 254.63, ["Neon"] = 155.49, ["Neon|Ride"] = 229.58, ["Neon|Fly|Ride"] = 351.75, ["Mega"] = 881.53, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 919.63}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 13.08, ["Fly|Ride"] = 52.75, ["Neon"] = 13.13, ["Neon|Fly"] = 69.36, ["Neon|Ride"] = 20.87, ["Neon|Fly|Ride"] = 71.92, ["Mega"] = 68.64, ["Mega|Fly"] = 168.78, ["Mega|Ride"] = 89.15, ["Mega|Fly|Ride"] = 182.23}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 42.05, ["Fly|Ride"] = 131.25, ["Neon"] = 2.63, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 283.22, ["Mega"] = 18.38, ["Mega|Fly"] = 70.41, ["Mega|Ride"] = 31.29, ["Mega|Fly|Ride"] = 148.35}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 32.82, ["Fly"] = 144.38, ["Ride"] = 82.24, ["Fly|Ride"] = 184.33, ["Neon"] = 174.07, ["Neon|Fly"] = 452.82, ["Neon|Ride"] = 203.43, ["Neon|Fly|Ride"] = 314.6, ["Mega"] = 459.37, ["Mega|Ride"] = 748.13, ["Mega|Fly|Ride"] = 651.37}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 42.05, ["Neon"] = 6.02, ["Neon|Ride"] = 54.65, ["Mega"] = 60.43, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 31.28, ["Fly"] = 140.79, ["Ride"] = 85.32, ["Fly|Ride"] = 208.03, ["Neon"] = 347.47, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 301.88, ["Mega|Ride"] = 1680.95, ["Mega|Fly|Ride"] = 927.94}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 2.05, ["Ride"] = 114.7, ["Fly|Ride"] = 140.79, ["Neon"] = 19.65, ["Neon|Ride"] = 46.35, ["Mega"] = 209.46, ["Mega|Ride"] = 532.88, ["Mega|Fly|Ride"] = 396.58}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.1, ["Fly"] = 70.41, ["Ride"] = 17.38, ["Fly|Ride"] = 65.63, ["Neon"] = 7.09, ["Neon|Ride"] = 171.83, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 127.03, ["Mega|Ride"] = 569.63, ["Mega|Fly|Ride"] = 519.75}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 14.36, ["Fly"] = 56.75, ["Ride"] = 140.79, ["Fly|Ride"] = 85.32, ["Neon"] = 399.27, ["Mega"] = 2096.98, ["Mega|Ride"] = 2607.94, ["Mega|Fly|Ride"] = 1236.03}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 104.46, ["Ride"] = 98.77, ["Fly|Ride"] = 240.92, ["Neon"] = 4.22, ["Neon|Ride"] = 29.9, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 42.05, ["Mega|Ride"] = 91.54, ["Mega|Fly|Ride"] = 269.58}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.05, ["Fly"] = 50.93, ["Ride"] = 20.9, ["Fly|Ride"] = 72.13, ["Neon"] = 6.56, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 224.75}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 8.72, ["Ride"] = 19.98, ["Fly|Ride"] = 140.79, ["Neon"] = 65.63, ["Neon|Ride"] = 113.48, ["Neon|Fly|Ride"] = 231, ["Mega"] = 420.25, ["Mega|Ride"] = 436.96, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 23.61, ["Fly"] = 98.77, ["Ride"] = 53.55, ["Fly|Ride"] = 73.81, ["Neon"] = 140.99, ["Neon|Ride"] = 145.14, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 501.37, ["Mega|Ride"] = 626.7, ["Mega|Fly|Ride"] = 680.79}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 27.45, ["Fly"] = 57.93, ["Ride"] = 25.24, ["Fly|Ride"] = 56.75, ["Neon"] = 53.42, ["Neon|Ride"] = 99.8, ["Neon|Fly|Ride"] = 157.6, ["Mega"] = 393.75, ["Mega|Ride"] = 321.49, ["Mega|Fly|Ride"] = 372.32}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 51.18, ["Fly"] = 118.13, ["Ride"] = 102.38, ["Fly|Ride"] = 249.27, ["Neon"] = 326.49, ["Neon|Fly"] = 483.46, ["Neon|Ride"] = 346.53, ["Neon|Fly|Ride"] = 426.57, ["Mega"] = 1023.75, ["Mega|Ride"] = 1048.69, ["Mega|Fly|Ride"] = 1076.25}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 2.61, ["Ride"] = 23.61, ["Fly|Ride"] = 262.5, ["Neon"] = 28.39, ["Neon|Ride"] = 141.38, ["Neon|Fly|Ride"] = 315.13, ["Mega"] = 154.74, ["Mega|Ride"] = 154.66, ["Mega|Fly|Ride"] = 262.97}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 4.34, ["Ride"] = 15.74, ["Fly|Ride"] = 118.13, ["Neon"] = 20.86, ["Neon|Ride"] = 56.78, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 150.56, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 263.02}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 8.4, ["Fly"] = 65.63, ["Ride"] = 31.49, ["Fly|Ride"] = 157.5, ["Neon"] = 45.19, ["Neon|Ride"] = 62.01, ["Neon|Fly|Ride"] = 163.06, ["Mega"] = 446.25, ["Mega|Ride"] = 440.21, ["Mega|Fly|Ride"] = 445.82}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.05, ["Fly"] = 15.74, ["Ride"] = 13.13, ["Fly|Ride"] = 28.39, ["Neon"] = 2.05, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 11.82, ["Neon|Fly|Ride"] = 40.47, ["Mega"] = 18.31, ["Mega|Fly"] = 70.41, ["Mega|Ride"] = 31.5, ["Mega|Fly|Ride"] = 105.08}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 67.19, ["Fly"] = 140.79, ["Ride"] = 70.41, ["Fly|Ride"] = 280.52, ["Neon"] = 279.01, ["Neon|Fly"] = 2381.68, ["Neon|Ride"] = 248.07, ["Neon|Fly|Ride"] = 525, ["Mega"] = 835.23, ["Mega|Ride"] = 832.08, ["Mega|Fly|Ride"] = 885.94}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21.04, ["Ride"] = 20.87, ["Fly|Ride"] = 89.25, ["Neon"] = 2.56, ["Neon|Ride"] = 43.32, ["Mega"] = 70.41, ["Mega|Fly"] = 112.43, ["Mega|Ride"] = 63.72, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.05, ["Fly"] = 28.23, ["Ride"] = 15.7, ["Fly|Ride"] = 63.06, ["Neon"] = 11.6, ["Neon|Ride"] = 23.25, ["Neon|Fly|Ride"] = 140.79, ["Mega|Ride"] = 418.04, ["Mega|Fly|Ride"] = 538.13}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 58.97, ["Fly"] = 168.11, ["Ride"] = 106.6, ["Fly|Ride"] = 195.65, ["Neon"] = 303.91, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 409.5, ["Mega"] = 840, ["Mega|Ride"] = 866.25, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 27.44, ["Neon"] = 3.93, ["Neon|Ride"] = 1401.49, ["Mega"] = 33.26, ["Mega|Fly"] = 115.86, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 4.8}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.05, ["Ride"] = 30.19, ["Fly|Ride"] = 52.38, ["Neon"] = 4.65, ["Neon|Ride"] = 28.87, ["Neon|Fly|Ride"] = 115.82, ["Mega"] = 39.35, ["Mega|Fly"] = 103.69, ["Mega|Ride"] = 115.39, ["Mega|Fly|Ride"] = 200.82}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 107.97, ["Ride"] = 155.21, ["Fly|Ride"] = 223.13, ["Neon"] = 503.99, ["Neon|Ride"] = 599.82, ["Neon|Fly|Ride"] = 735, ["Mega"] = 2031.85, ["Mega|Ride"] = 2813.47, ["Mega|Fly|Ride"] = 2101.18}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.92, ["Ride"] = 28.39, ["Neon"] = 118.12, ["Neon|Ride"] = 61.69, ["Mega"] = 146.42, ["Mega|Ride"] = 176.28, ["Mega|Fly|Ride"] = 249.33}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Neon"] = 2.6, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 32.8, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 260.56}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 3.54, ["Ride"] = 35.44, ["Neon"] = 24.94, ["Neon|Ride"] = 108.9, ["Neon|Fly|Ride"] = 154.88, ["Mega"] = 853.13, ["Mega|Ride"] = 260.56, ["Mega|Fly|Ride"] = 616.62}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 9.12, ["Fly"] = 74.21, ["Ride"] = 17.38, ["Fly|Ride"] = 40.69, ["Neon"] = 63, ["Neon|Fly|Ride"] = 271.07, ["Mega"] = 246.18, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 538.13}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 23.62, ["Ride"] = 91.87, ["Fly|Ride"] = 131.25, ["Neon"] = 91.88, ["Neon|Ride"] = 154.7, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 498.75, ["Mega|Ride"] = 524.47, ["Mega|Fly|Ride"] = 616.87}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 131.15, ["Fly"] = 228.43, ["Ride"] = 157.45, ["Fly|Ride"] = 170.52, ["Neon"] = 620.46, ["Neon|Ride"] = 564.38, ["Neon|Fly|Ride"] = 518.44, ["Mega|Fly|Ride"] = 3083.07}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 6.24, ["Fly"] = 14.41, ["Ride"] = 13.84, ["Fly|Ride"] = 32.64, ["Neon"] = 35.95, ["Neon|Ride"] = 27.65, ["Neon|Fly|Ride"] = 60.87, ["Mega|Ride"] = 406.59, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.1, ["Fly"] = 12.74, ["Ride"] = 23.57, ["Neon"] = 7.83, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 146.05, ["Mega|Ride"] = 128.58, ["Mega|Fly|Ride"] = 190.98}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 8.39, ["Fly"] = 231.7, ["Ride"] = 53.81, ["Fly|Ride"] = 266.86, ["Neon"] = 93.03, ["Neon|Fly|Ride"] = 280.52, ["Mega"] = 434.44, ["Mega|Ride"] = 420.25, ["Mega|Fly|Ride"] = 840.48}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 28.39, ["Fly"] = 62.57, ["Ride"] = 35.43, ["Fly|Ride"] = 116.63, ["Neon"] = 162.1, ["Neon|Ride"] = 195.46, ["Neon|Fly|Ride"] = 322.88, ["Mega"] = 646.12, ["Mega|Fly"] = 981.26, ["Mega|Ride"] = 649.27, ["Mega|Fly|Ride"] = 844.99}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 18.54, ["Fly"] = 65.63, ["Ride"] = 73.84, ["Neon"] = 127.32, ["Neon|Ride"] = 209.01, ["Mega"] = 469.56, ["Mega|Ride"] = 645.07, ["Mega|Fly|Ride"] = 731.73}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 169.73, ["Ride"] = 252.16, ["Fly|Ride"] = 459.38, ["Neon"] = 864.64, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 1233.4, ["Mega|Fly|Ride"] = 5603.82}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 28.23, ["Fly"] = 140.79, ["Ride"] = 31.12, ["Fly|Ride"] = 70.03, ["Neon"] = 160.13, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 218.53, ["Mega"] = 1195.69, ["Mega|Ride"] = 1042.6, ["Mega|Fly|Ride"] = 695.63}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.05, ["Fly"] = 16.14, ["Ride"] = 12.6, ["Fly|Ride"] = 31.5, ["Neon"] = 2.1, ["Neon|Ride"] = 12.63, ["Neon|Fly|Ride"] = 31.28, ["Mega"] = 25.41, ["Mega|Ride"] = 47.95, ["Mega|Fly|Ride"] = 71.28}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 11.49, ["Neon|Ride"] = 38.99, ["Mega"] = 108.41, ["Mega|Ride"] = 98.36, ["Mega|Fly|Ride"] = 460.69}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 2.55, ["Ride"] = 62.98, ["Neon"] = 14.44, ["Neon|Ride"] = 35.93, ["Neon|Fly|Ride"] = 1181.25, ["Mega"] = 62.57, ["Mega|Fly"] = 301.53, ["Mega|Ride"] = 276.94, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 393.75, ["Fly"] = 393.75, ["Ride"] = 390.83, ["Fly|Ride"] = 419.2, ["Neon"] = 1470.83, ["Neon|Ride"] = 1752.39, ["Neon|Fly|Ride"] = 1821.73, ["Mega|Fly|Ride"] = 4200}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 70.41, ["Ride"] = 15.8, ["Fly|Ride"] = 42, ["Neon"] = 15.64, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 77.63, ["Mega|Ride"] = 229.69, ["Mega|Fly|Ride"] = 457.65}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.24, ["Fly"] = 18.98, ["Ride"] = 15.94, ["Fly|Ride"] = 42.05, ["Neon"] = 46.34, ["Neon|Fly"] = 108.89, ["Neon|Ride"] = 28.39, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 419.2, ["Mega|Ride"] = 700.75, ["Mega|Fly|Ride"] = 210.13}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.21, ["Fly"] = 84.07, ["Ride"] = 21.04, ["Fly|Ride"] = 103.93, ["Neon"] = 15.75, ["Neon|Fly"] = 70.41, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 96.66, ["Mega"] = 134.67, ["Mega|Ride"] = 141.35, ["Mega|Fly|Ride"] = 205.92}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 30.19, ["Fly"] = 42.05, ["Ride"] = 77.44, ["Fly|Ride"] = 70.41, ["Neon"] = 77.44, ["Neon|Ride"] = 126.09, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 618.6, ["Mega|Ride"] = 838.38, ["Mega|Fly|Ride"] = 605.47}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 315, ["Ride"] = 49.88, ["Fly|Ride"] = 42, ["Neon"] = 8.9, ["Neon|Ride"] = 114.19, ["Neon|Fly|Ride"] = 210, ["Mega"] = 48.14, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 596.54}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 4.65, ["Fly"] = 21, ["Ride"] = 15.74, ["Fly|Ride"] = 57.75, ["Neon"] = 57.37, ["Neon|Ride"] = 132.69, ["Mega"] = 700.75, ["Mega|Ride"] = 314.99, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.39, ["Ride"] = 22.24, ["Fly|Ride"] = 60.96, ["Neon"] = 3.28, ["Neon|Ride"] = 44.03, ["Neon|Fly|Ride"] = 210.13, ["Mega"] = 30.9, ["Mega|Ride"] = 138.69, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 8.44, ["Neon"] = 84.07, ["Mega"] = 170.43, ["Mega|Fly|Ride"] = 630.36}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 10.42, ["Fly|Ride"] = 140.79, ["Neon"] = 140.44, ["Neon|Ride"] = 59.07, ["Mega"] = 420.25, ["Mega|Fly|Ride"] = 772.67}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 9.18, ["Fly"] = 26.25, ["Ride"] = 23.14, ["Fly|Ride"] = 52.5, ["Neon"] = 28.23, ["Neon|Ride"] = 54.1, ["Neon|Fly|Ride"] = 116.82, ["Mega"] = 590.44, ["Mega|Ride"] = 311.07, ["Mega|Fly|Ride"] = 322.49}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 177.19, ["Fly"] = 216.57, ["Ride"] = 207.19, ["Fly|Ride"] = 250.78, ["Neon"] = 840.48, ["Neon|Ride"] = 926.68, ["Neon|Fly|Ride"] = 843.94, ["Mega|Fly|Ride"] = 3082.43}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 14.41, ["Ride"] = 13.13, ["Fly|Ride"] = 64.79, ["Neon"] = 26.25, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 136.76, ["Mega"] = 220.5, ["Mega|Ride"] = 346.77, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 3.93, ["Ride"] = 22.98, ["Fly|Ride"] = 35.66, ["Neon"] = 9.76, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 236.02, ["Mega"] = 183.75, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 32.82, ["Ride"] = 84, ["Fly|Ride"] = 527.61, ["Neon"] = 65.54, ["Neon|Ride"] = 196.85, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 312.38, ["Mega|Ride"] = 351.75, ["Mega|Fly|Ride"] = 487.28}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 55.63, ["Fly"] = 393.75, ["Ride"] = 77.62, ["Fly|Ride"] = 161.8, ["Neon"] = 328.02, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 1132.69, ["Mega|Fly|Ride"] = 1179.94}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 19.69, ["Ride"] = 54.46, ["Fly|Ride"] = 163.27, ["Neon"] = 74.46, ["Neon|Ride"] = 91.68, ["Neon|Fly|Ride"] = 210, ["Mega"] = 221.82, ["Mega|Ride"] = 251.14, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.63, ["Fly"] = 26.25, ["Ride"] = 18.38, ["Fly|Ride"] = 39.38, ["Neon"] = 11.43, ["Neon|Ride"] = 26.25, ["Mega"] = 70.41, ["Mega|Fly|Ride"] = 251.99}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 16.79, ["Ride"] = 61.98, ["Fly|Ride"] = 420.25, ["Neon"] = 73.65, ["Neon|Ride"] = 110.78, ["Neon|Fly|Ride"] = 420.25, ["Mega"] = 196.38, ["Mega|Ride"] = 261.18, ["Mega|Fly|Ride"] = 393.68}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 65.37, ["Ride"] = 110.25, ["Fly|Ride"] = 196.87, ["Neon"] = 188.93, ["Neon|Ride"] = 203.33, ["Neon|Fly|Ride"] = 252, ["Mega"] = 446.25, ["Mega|Ride"] = 393.74, ["Mega|Fly|Ride"] = 481.69}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Fly"] = 84.07, ["Ride"] = 98.77, ["Neon"] = 6.33, ["Neon|Fly"] = 35.74, ["Neon|Ride"] = 28.35, ["Neon|Fly|Ride"] = 210.13, ["Mega"] = 36.33, ["Mega|Fly"] = 135.08, ["Mega|Ride"] = 112.43, ["Mega|Fly|Ride"] = 221.82}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 8.4, ["Ride"] = 70.88, ["Fly|Ride"] = 69.5, ["Neon"] = 42.05, ["Neon|Ride"] = 655.57, ["Mega"] = 227.73, ["Mega|Fly|Ride"] = 499.66}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 978.75, ["Fly"] = 2101.18, ["Ride"] = 1010.63, ["Fly|Ride"] = 1047.37, ["Neon|Ride"] = 3079.92, ["Neon|Fly|Ride"] = 3255, ["Mega|Fly|Ride"] = 12820.01}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 26.67, ["Ride"] = 83.03, ["Fly|Ride"] = 210, ["Neon"] = 129.94, ["Neon|Ride"] = 268.47, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 511.88, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 582.04}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 7.69, ["Fly"] = 45.42, ["Ride"] = 28.87, ["Fly|Ride"] = 262.49, ["Neon"] = 9.18, ["Neon|Ride"] = 39.32, ["Neon|Fly|Ride"] = 96.67, ["Mega"] = 83.91, ["Mega|Ride"] = 107.28, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 10.5, ["Ride"] = 131.22, ["Neon"] = 91.77, ["Mega"] = 309.31, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 609.35}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 27.34, ["Fly|Ride"] = 37.84, ["Neon"] = 2.1, ["Neon|Ride"] = 15.67, ["Neon|Fly|Ride"] = 70.41, ["Mega"] = 12.55, ["Mega|Ride"] = 35.74, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 106.32, ["Ride"] = 140.86, ["Fly|Ride"] = 256.67, ["Neon"] = 308.44, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 435.75, ["Mega"] = 1236.03, ["Mega|Ride"] = 997.5, ["Mega|Fly|Ride"] = 1035.57}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.84, ["Ride"] = 19.55, ["Fly|Ride"] = 810.74, ["Neon"] = 35.38, ["Neon|Ride"] = 84, ["Mega"] = 174.41, ["Mega|Ride"] = 195.57, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 24.19, ["Neon"] = 15.74, ["Neon|Ride"] = 39.38, ["Mega"] = 140.78, ["Mega|Ride"] = 275.89, ["Mega|Fly|Ride"] = 386.54}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 44.63, ["Fly"] = 152.06, ["Ride"] = 58.7, ["Fly|Ride"] = 78.75, ["Neon"] = 162.65, ["Neon|Ride"] = 154.76, ["Neon|Fly|Ride"] = 343.55, ["Mega"] = 535.5, ["Mega|Ride"] = 490.64, ["Mega|Fly|Ride"] = 558.93}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 14.44, ["Fly"] = 183.75, ["Ride"] = 45.94, ["Neon"] = 87.83, ["Neon|Fly"] = 179.82, ["Neon|Ride"] = 232.32, ["Neon|Fly|Ride"] = 203.82, ["Mega"] = 356.49, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 43.47, ["Ride"] = 280.52, ["Fly|Ride"] = 656.25, ["Neon"] = 160.41, ["Neon|Ride"] = 561.03, ["Neon|Fly|Ride"] = 908.92, ["Mega"] = 1121, ["Mega|Ride"] = 1390.1, ["Mega|Fly|Ride"] = 1233.4}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 6.4, ["Neon"] = 23.61, ["Neon|Ride"] = 85.31, ["Neon|Fly|Ride"] = 170.62, ["Mega"] = 98.22, ["Mega|Ride"] = 111.92, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 7.83, ["Fly"] = 32.82, ["Ride"] = 21.19, ["Fly|Ride"] = 140.79, ["Neon"] = 41.91, ["Neon|Ride"] = 89.14, ["Neon|Fly|Ride"] = 280.88, ["Mega"] = 354.37, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 420.25}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 118.13, ["Ride"] = 131.25, ["Fly|Ride"] = 262.5, ["Neon"] = 459.38, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 485.63, ["Mega"] = 2098.69, ["Mega|Ride"] = 2361.19, ["Mega|Fly|Ride"] = 1861.13}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Fly"] = 21.05, ["Ride"] = 13.13, ["Fly|Ride"] = 42.52, ["Neon"] = 8.03, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 61.09, ["Mega"] = 98.81, ["Mega|Ride"] = 104.89, ["Mega|Fly|Ride"] = 140.79}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 4.64, ["Fly"] = 42.05, ["Ride"] = 18.34, ["Fly|Ride"] = 63.06, ["Neon"] = 26.25, ["Neon|Ride"] = 29.09, ["Neon|Fly|Ride"] = 84.28, ["Mega"] = 134.49, ["Mega|Ride"] = 192.39, ["Mega|Fly|Ride"] = 315.19}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.05, ["Fly"] = 50.93, ["Ride"] = 12.6, ["Fly|Ride"] = 27.77, ["Neon"] = 2.05, ["Neon|Fly"] = 44.15, ["Neon|Ride"] = 12.66, ["Neon|Fly|Ride"] = 36.57, ["Mega"] = 13.1, ["Mega|Ride"] = 24.18, ["Mega|Fly|Ride"] = 63.32}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Neon"] = 2.61, ["Neon|Ride"] = 42.05, ["Neon|Fly|Ride"] = 77.63, ["Mega"] = 23.6, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 139.02}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.63, ["Fly"] = 131.75, ["Ride"] = 19.69, ["Neon"] = 15.78, ["Neon|Ride"] = 63, ["Mega"] = 63.06, ["Mega|Ride"] = 131.15, ["Mega|Fly|Ride"] = 420.25}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 56.6, ["Ride"] = 124.72, ["Fly|Ride"] = 210.13, ["Neon"] = 155.21, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 399.24, ["Mega|Fly|Ride"] = 520.68}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 11.82, ["Ride"] = 15.73, ["Fly|Ride"] = 32.81, ["Neon"] = 10.5, ["Neon|Fly"] = 38.07, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 54.54, ["Mega"] = 142.49, ["Mega|Fly"] = 208.69, ["Mega|Ride"] = 133.44, ["Mega|Fly|Ride"] = 157.4}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 28.25, ["Ride"] = 19.67, ["Fly|Ride"] = 57.28, ["Neon"] = 21, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 19.98, ["Neon|Fly|Ride"] = 65.56, ["Mega"] = 104.87, ["Mega|Fly"] = 101.96, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 189.27}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 6.97, ["Fly"] = 25.24, ["Ride"] = 24.93, ["Fly|Ride"] = 52.5, ["Neon"] = 17.38, ["Neon|Fly"] = 95.49, ["Neon|Ride"] = 29.33, ["Neon|Fly|Ride"] = 87.94, ["Mega"] = 103.78, ["Mega|Fly"] = 408.19, ["Mega|Ride"] = 78.86, ["Mega|Fly|Ride"] = 192.05}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 9.18, ["Fly"] = 43.32, ["Ride"] = 131.25, ["Neon"] = 40.85, ["Neon|Ride"] = 112.3, ["Neon|Fly|Ride"] = 183.65, ["Mega"] = 201.57, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 407.77}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 2.61, ["Fly"] = 160.69, ["Neon"] = 14.3, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 728.44, ["Mega"] = 228.38, ["Mega|Ride"] = 313.59, ["Mega|Fly|Ride"] = 1213.44}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.09, ["Fly"] = 62.79, ["Ride"] = 16.83, ["Fly|Ride"] = 59.07, ["Neon"] = 19.5, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 25.28, ["Neon|Fly|Ride"] = 76.39, ["Mega"] = 183.75, ["Mega|Ride"] = 175.32, ["Mega|Fly|Ride"] = 288.93}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 20.69, ["Ride"] = 14.07, ["Fly|Ride"] = 60.38, ["Neon"] = 9.19, ["Neon|Fly"] = 85.72, ["Neon|Ride"] = 48.07, ["Neon|Fly|Ride"] = 98.9, ["Mega"] = 338.26, ["Mega|Ride"] = 154.74, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 158.81, ["Fly"] = 393.75, ["Ride"] = 220.12, ["Fly|Ride"] = 280.88, ["Neon"] = 798.82, ["Neon|Ride"] = 898.27, ["Neon|Fly|Ride"] = 897.75, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 5.25, ["Ride"] = 61.74, ["Neon"] = 19.99, ["Neon|Fly|Ride"] = 231.68, ["Mega"] = 308.36, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 700.75}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 20.98, ["Fly|Ride"] = 101.85, ["Neon"] = 14.44, ["Neon|Ride"] = 57.93, ["Neon|Fly|Ride"] = 123.56, ["Mega"] = 203.44, ["Mega|Ride"] = 459.38}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 4.99, ["Fly|Ride"] = 155.21, ["Neon"] = 36.67, ["Neon|Fly|Ride"] = 630, ["Mega"] = 412.76, ["Mega|Ride"] = 280.52, ["Mega|Fly|Ride"] = 718.6}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 13.13, ["Fly|Ride"] = 36.75, ["Neon"] = 2.1, ["Neon|Fly"] = 11.32, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 42.53, ["Mega"] = 15.73, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 95.55}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 3.24, ["Fly"] = 50.99, ["Ride"] = 14.44, ["Fly|Ride"] = 62.2, ["Neon"] = 14.43, ["Neon|Ride"] = 21.77, ["Neon|Fly|Ride"] = 97.88, ["Mega"] = 195.42, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 3.93, ["Ride"] = 26.25, ["Neon"] = 10.85, ["Neon|Ride"] = 280.52, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 79.68, ["Mega|Ride"] = 148.32, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 69.51, ["Fly"] = 140.79, ["Ride"] = 82.69, ["Fly|Ride"] = 154.88, ["Neon|Ride"] = 310.37, ["Neon|Fly|Ride"] = 384.53, ["Mega|Ride"] = 3503.72, ["Mega|Fly|Ride"] = 1537.03}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.6, ["Fly"] = 65.63, ["Ride"] = 24.77, ["Fly|Ride"] = 65.46, ["Neon"] = 23.21, ["Neon|Ride"] = 56.75, ["Neon|Fly|Ride"] = 309.25, ["Mega"] = 126.24, ["Mega|Ride"] = 155.25, ["Mega|Fly|Ride"] = 263.71}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 56.75, ["Fly|Ride"] = 140.79, ["Neon"] = 9.29, ["Neon|Ride"] = 177.07, ["Neon|Fly|Ride"] = 517.95, ["Mega"] = 66.94, ["Mega|Fly"] = 409.74, ["Mega|Ride"] = 120.49, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 49.68, ["Fly"] = 155.25, ["Ride"] = 78.75, ["Fly|Ride"] = 196.88, ["Neon"] = 124.69, ["Neon|Ride"] = 155.93, ["Neon|Fly|Ride"] = 229.37, ["Mega"] = 552.57, ["Mega|Ride"] = 498.75, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Ride"] = 11.61, ["Fly|Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 17.07, ["Neon|Ride"] = 14.41, ["Neon|Fly|Ride"] = 37.38, ["Mega"] = 18.38, ["Mega|Fly"] = 49.4, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 80.42}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Neon"] = 2.37, ["Neon|Ride"] = 140.79, ["Mega"] = 19.69, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 77.6, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 99.95, ["Neon"] = 6.46, ["Neon|Ride"] = 140.79, ["Mega"] = 58.98, ["Mega|Ride"] = 74.74, ["Mega|Fly|Ride"] = 461.88}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 6.28, ["Fly"] = 56.73, ["Ride"] = 32.8, ["Fly|Ride"] = 70.68, ["Neon"] = 16.05, ["Neon|Fly"] = 64.87, ["Neon|Ride"] = 56.75, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 83.42, ["Mega|Fly"] = 187.69, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 244.74}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 11.79, ["Fly|Ride"] = 91.34, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 44.15, ["Mega"] = 20.96, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 112.43}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 11.37, ["Ride"] = 44.63, ["Fly|Ride"] = 91.88, ["Neon"] = 45.94, ["Neon|Ride"] = 183.74, ["Neon|Fly|Ride"] = 173.92, ["Mega"] = 377.18, ["Mega|Ride"] = 418.15, ["Mega|Fly|Ride"] = 389.78}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 3216.94, ["Ride"] = 2492.44, ["Fly|Ride"] = 2387.44, ["Mega|Fly|Ride"] = 32920.04}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 28.27, ["Ride"] = 15.73, ["Fly|Ride"] = 32.65, ["Neon"] = 6.48, ["Neon|Fly"] = 42.05, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 56.75, ["Mega"] = 70.68, ["Mega|Ride"] = 78.66, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 9.12, ["Neon|Ride"] = 70.41, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 118.13, ["Mega|Ride"] = 437.07, ["Mega|Fly|Ride"] = 630.36}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 18.8, ["Ride"] = 30.19, ["Fly|Ride"] = 157.44, ["Neon"] = 50.04, ["Neon|Ride"] = 98.77, ["Neon|Fly|Ride"] = 210.13, ["Mega"] = 1050.59, ["Mega|Ride"] = 472.78, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 40.53, ["Ride"] = 48.72, ["Fly|Ride"] = 140.79, ["Neon"] = 125.01, ["Neon|Ride"] = 155.24, ["Neon|Fly|Ride"] = 420.25, ["Mega"] = 481.69, ["Mega|Ride"] = 561.1, ["Mega|Fly|Ride"] = 560.67}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 139.84, ["Fly"] = 280.52, ["Ride"] = 176.92, ["Fly|Ride"] = 220.5, ["Neon"] = 1394.14, ["Neon|Ride"] = 577.5, ["Neon|Fly|Ride"] = 524.99, ["Mega"] = 6303.51, ["Mega|Ride"] = 3220.37, ["Mega|Fly|Ride"] = 3269.42}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 6.57, ["Ride"] = 65.63, ["Fly|Ride"] = 112.43, ["Neon"] = 48.35, ["Neon|Fly"] = 84.07, ["Neon|Ride"] = 123.96, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 98.77, ["Mega|Ride"] = 185.36, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 12.81, ["Neon|Fly"] = 91.42, ["Neon|Ride"] = 34.13, ["Mega"] = 63.06, ["Mega|Ride"] = 262.24, ["Mega|Fly|Ride"] = 350.9}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 101.99, ["Ride"] = 26.23, ["Fly|Ride"] = 42, ["Neon"] = 7.83, ["Neon|Ride"] = 36.68, ["Mega"] = 64.32, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 13.13, ["Neon"] = 322.54, ["Neon|Ride"] = 132.3, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 367.5, ["Mega|Ride"] = 463.38, ["Mega|Fly|Ride"] = 531.57}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 70.41, ["Neon"] = 2.1, ["Neon|Ride"] = 42.05, ["Mega"] = 16.79, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 140.79}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 62.73, ["Fly"] = 77.63, ["Ride"] = 92.89, ["Fly|Ride"] = 125.99, ["Neon"] = 355.59, ["Neon|Fly"] = 603.05, ["Neon|Ride"] = 315.19, ["Neon|Fly|Ride"] = 420.25, ["Mega"] = 1541.23, ["Mega|Ride"] = 1260, ["Mega|Fly|Ride"] = 1207.5}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Neon"] = 6.57, ["Mega"] = 84.07, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 35.74, ["Fly"] = 118.17, ["Ride"] = 65.63, ["Fly|Ride"] = 157.5, ["Neon"] = 261.19, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 208.93, ["Mega"] = 1575, ["Mega|Ride"] = 1745.71, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 52.5, ["Fly|Ride"] = 70.48, ["Neon"] = 4.65, ["Neon|Ride"] = 78.75, ["Mega"] = 48.56, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 209.35}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.5, ["Fly"] = 112.43, ["Neon"] = 11.47, ["Neon|Fly|Ride"] = 420.25, ["Mega"] = 70.88, ["Mega|Ride"] = 138.69, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 9.17, ["Ride"] = 31.61, ["Fly|Ride"] = 140.79, ["Neon"] = 39.38, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 155.21, ["Neon|Fly|Ride"] = 681.18, ["Mega"] = 177.19, ["Mega|Ride"] = 209.79, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 360.94, ["Fly"] = 540.99, ["Ride"] = 371.44, ["Fly|Ride"] = 558.93, ["Neon"] = 901.57, ["Neon|Ride"] = 826.88, ["Neon|Fly|Ride"] = 1048.69, ["Mega"] = 2970.01, ["Mega|Ride"] = 2309.71, ["Mega|Fly|Ride"] = 2809.71}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 32.82, ["Fly"] = 52.5, ["Ride"] = 46.35, ["Fly|Ride"] = 74.82, ["Neon"] = 181.13, ["Neon|Fly"] = 309.25, ["Neon|Ride"] = 186.36, ["Neon|Fly|Ride"] = 262.4, ["Mega|Ride"] = 840.48, ["Mega|Fly|Ride"] = 826.88}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.32, ["Ride"] = 15.75, ["Fly|Ride"] = 65.63, ["Neon"] = 7.22, ["Neon|Fly"] = 136.59, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 30.49, ["Mega"] = 39.38, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 210.13}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 7.61, ["Fly"] = 77.63, ["Ride"] = 26.92, ["Fly|Ride"] = 98.44, ["Neon"] = 26.21, ["Neon|Fly"] = 68.98, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 131.23, ["Mega"] = 144.38, ["Mega|Fly"] = 831.03, ["Mega|Ride"] = 295.51, ["Mega|Fly|Ride"] = 312.27}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 7.49, ["Ride"] = 23.84, ["Fly|Ride"] = 49.66, ["Neon"] = 105, ["Neon|Ride"] = 52.5, ["Mega"] = 309.94, ["Mega|Ride"] = 281.75, ["Mega|Fly|Ride"] = 343.55}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.3, ["Neon"] = 7.65, ["Neon|Ride"] = 56.75, ["Mega"] = 43.34, ["Mega|Ride"] = 124.69}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 86.63, ["Ride"] = 14.43, ["Fly|Ride"] = 64.09, ["Neon"] = 27.57, ["Neon|Ride"] = 42.05, ["Neon|Fly|Ride"] = 280.52, ["Mega"] = 540.99, ["Mega|Ride"] = 323.98}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 91.62, ["Ride"] = 125, ["Fly|Ride"] = 183.54, ["Neon"] = 482.78, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 582.62, ["Mega|Ride"] = 2381.68, ["Mega|Fly|Ride"] = 2097.38}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 24.91, ["Ride"] = 52.27, ["Neon"] = 192.94, ["Neon|Ride"] = 260.56, ["Mega"] = 695.06, ["Mega|Ride"] = 595.69, ["Mega|Fly|Ride"] = 636.57}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2288.84, ["Fly"] = 2822.93, ["Ride"] = 2231.25, ["Fly|Ride"] = 2205, ["Neon"] = 12607.01, ["Neon|Fly|Ride"] = 6410.25, ["Mega|Fly|Ride"] = 24654.05}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 157.5, ["Neon"] = 5.76, ["Neon|Ride"] = 33.24, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 92.87, ["Mega|Ride"] = 167.99, ["Mega|Fly|Ride"] = 525.31}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 11.65, ["Ride"] = 42.77, ["Fly|Ride"] = 280.52, ["Neon"] = 26.25, ["Neon|Ride"] = 73.5, ["Neon|Fly|Ride"] = 315, ["Mega"] = 118.57, ["Mega|Ride"] = 198.18, ["Mega|Fly|Ride"] = 409.49}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 905.63, ["Fly"] = 1401.49, ["Ride"] = 917.44, ["Fly|Ride"] = 997.5, ["Neon"] = 4045.81, ["Neon|Ride"] = 3361.88, ["Neon|Fly|Ride"] = 2887.5, ["Mega|Ride"] = 15909, ["Mega|Fly|Ride"] = 11517.89}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 36.11, ["Ride"] = 80.07, ["Fly|Ride"] = 78.78, ["Neon"] = 131.25, ["Mega"] = 763.88, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 744.76}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.63, ["Ride"] = 28.27, ["Neon"] = 10.77, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 208.81, ["Mega|Ride"] = 280.52, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Fly|Ride"] = 52.5, ["Neon"] = 3.26, ["Mega"] = 17.07, ["Mega|Fly"] = 49.88, ["Mega|Ride"] = 40.56, ["Mega|Fly|Ride"] = 125.04}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 72.14, ["Ride"] = 124.69, ["Fly|Ride"] = 309.25, ["Neon"] = 618.48, ["Neon|Ride"] = 553.67, ["Neon|Fly|Ride"] = 787.5, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 2521.41}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 4.67, ["Ride"] = 140.48, ["Neon"] = 23.63, ["Neon|Ride"] = 105, ["Mega"] = 144.38, ["Mega|Ride"] = 152.25, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 52.41, ["Ride"] = 140.79, ["Fly|Ride"] = 463.3, ["Neon"] = 590.63, ["Mega"] = 3017.44, ["Mega|Fly|Ride"] = 1771.87}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 28.88, ["Fly"] = 105, ["Fly|Ride"] = 112.43, ["Neon"] = 49.61, ["Neon|Ride"] = 262.38, ["Mega"] = 210.13}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 236.25, ["Ride"] = 257.17, ["Fly|Ride"] = 315, ["Neon"] = 1065.3, ["Neon|Fly"] = 940.29, ["Neon|Ride"] = 1260.71, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3781.07}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.93, ["Fly"] = 32.82, ["Ride"] = 18.94, ["Fly|Ride"] = 79.85, ["Neon"] = 19.99, ["Neon|Ride"] = 45.33, ["Neon|Fly|Ride"] = 94.57, ["Mega"] = 285.48, ["Mega|Ride"] = 210.13, ["Mega|Fly|Ride"] = 350.13}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.05, ["Fly"] = 28.39, ["Ride"] = 14.44, ["Fly|Ride"] = 33.63, ["Neon"] = 3.93, ["Neon|Fly"] = 37.84, ["Neon|Ride"] = 19.99, ["Neon|Fly|Ride"] = 43.31, ["Mega"] = 39.38, ["Mega|Fly"] = 280.52, ["Mega|Ride"] = 77.42, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 747.03, ["Fly"] = 1050.59, ["Ride"] = 901.69, ["Fly|Ride"] = 839.99, ["Neon|Ride"] = 3880.42, ["Neon|Fly|Ride"] = 3466.94, ["Mega"] = 27315.17, ["Mega|Fly|Ride"] = 28015.92}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.93, ["Fly"] = 980.19, ["Ride"] = 36.71, ["Neon"] = 24.61, ["Neon|Ride"] = 115.84, ["Mega"] = 140.43, ["Mega|Ride"] = 117.58, ["Mega|Fly|Ride"] = 245.85}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.23, ["Fly"] = 56.75, ["Ride"] = 32.58, ["Fly|Ride"] = 62.35, ["Neon"] = 23.46, ["Neon|Fly"] = 126.09, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 91.87, ["Mega"] = 116.28, ["Mega|Ride"] = 155.71, ["Mega|Fly|Ride"] = 220.4}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 24.94, ["Fly"] = 32.82, ["Ride"] = 35.32, ["Fly|Ride"] = 56.76, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 157.49, ["Mega"] = 771.15, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 13.12, ["Fly"] = 62.01, ["Ride"] = 31.55, ["Fly|Ride"] = 72.19, ["Neon"] = 41.25, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 155.24, ["Mega"] = 289.86, ["Mega|Ride"] = 460.69, ["Mega|Fly|Ride"] = 280.52}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 21, ["Ride"] = 52.41, ["Fly|Ride"] = 636.57, ["Neon"] = 63.06, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 436.01, ["Mega|Ride"] = 494.82, ["Mega|Fly|Ride"] = 546.32}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.05, ["Fly"] = 42.05, ["Ride"] = 105, ["Fly|Ride"] = 155.21, ["Neon"] = 2.37, ["Neon|Ride"] = 42.05, ["Mega"] = 8.43, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 874.13}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 23.63, ["Fly"] = 49.23, ["Ride"] = 36.72, ["Fly|Ride"] = 70.86, ["Neon"] = 118.13, ["Neon|Fly"] = 224.84, ["Neon|Ride"] = 216.6, ["Neon|Fly|Ride"] = 210, ["Mega"] = 3361.88, ["Mega|Fly|Ride"] = 840.48}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 751.82, ["Ride"] = 25.97, ["Fly|Ride"] = 112.43, ["Neon"] = 41.97, ["Neon|Ride"] = 155.24, ["Mega"] = 210.13}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 35.6, ["Ride"] = 18.38, ["Fly|Ride"] = 68.25, ["Neon"] = 62.01, ["Neon|Fly"] = 63.06, ["Neon|Ride"] = 64.32, ["Mega"] = 1037.99, ["Mega|Ride"] = 234.3, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 3.94, ["Ride"] = 61.69, ["Neon"] = 105, ["Mega"] = 136.5, ["Mega|Ride"] = 164.07, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 14.43, ["Fly"] = 262.24, ["Ride"] = 43.32, ["Neon"] = 78.73, ["Neon|Ride"] = 112.43, ["Neon|Fly|Ride"] = 192.28, ["Mega"] = 463.33, ["Mega|Ride"] = 392.93, ["Mega|Fly|Ride"] = 552.62}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 6.14, ["Neon"] = 9.86, ["Neon|Ride"] = 78.75, ["Mega"] = 72.56, ["Mega|Ride"] = 108.9, ["Mega|Fly|Ride"] = 310.14}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.15, ["Neon"] = 2.1, ["Neon|Ride"] = 31.39, ["Mega"] = 17.07, ["Mega|Ride"] = 36.94, ["Mega|Fly|Ride"] = 199.32}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Ride"] = 28.39, ["Neon"] = 2.1, ["Neon|Fly"] = 393.65, ["Neon|Ride"] = 15.74, ["Mega"] = 18.35, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 93.82}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 18.26, ["Fly|Ride"] = 39.62, ["Neon"] = 6.02, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 86.52, ["Mega|Fly"] = 155.25, ["Mega|Ride"] = 159.59, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 5211.21, ["Neon"] = 18.35, ["Neon|Ride"] = 1312.5, ["Mega"] = 140.79, ["Mega|Ride"] = 158.33}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 13.11, ["Ride"] = 15.36, ["Fly|Ride"] = 41.97, ["Neon"] = 19.05, ["Neon|Ride"] = 39.9, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 215.25, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 252.16}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 52.5, ["Ride"] = 123.94, ["Fly|Ride"] = 393.46, ["Neon"] = 183.65, ["Neon|Ride"] = 315.19, ["Neon|Fly|Ride"] = 525.31, ["Mega"] = 682.5, ["Mega|Ride"] = 748.13, ["Mega|Fly|Ride"] = 844.99}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.05, ["Fly"] = 26.08, ["Ride"] = 13.57, ["Fly|Ride"] = 54.65, ["Neon"] = 3.89, ["Neon|Fly"] = 22.66, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 35.59, ["Mega"] = 19.84, ["Mega|Ride"] = 53.39, ["Mega|Fly|Ride"] = 119.78}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 9.19, ["Fly"] = 26.73, ["Ride"] = 24.94, ["Fly|Ride"] = 79.94, ["Neon"] = 30.77, ["Neon|Ride"] = 45.82, ["Neon|Fly|Ride"] = 85.94, ["Mega"] = 262.5, ["Mega|Ride"] = 280.55, ["Mega|Fly|Ride"] = 275.58}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 9.19, ["Fly"] = 20.6, ["Ride"] = 28.39, ["Fly|Ride"] = 55.13, ["Neon"] = 50.92, ["Neon|Ride"] = 72.1, ["Neon|Fly|Ride"] = 132.56, ["Mega"] = 322.54, ["Mega|Ride"] = 449.67, ["Mega|Fly|Ride"] = 337.73}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.97, ["Fly"] = 140.38, ["Neon"] = 16.49, ["Neon|Ride"] = 69.36, ["Mega"] = 119.44, ["Mega|Ride"] = 209.08}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.05, ["Fly"] = 22.02, ["Ride"] = 14.44, ["Fly|Ride"] = 49.4, ["Neon"] = 3.91, ["Neon|Fly"] = 81.38, ["Neon|Ride"] = 16.93, ["Neon|Fly|Ride"] = 53.82, ["Mega"] = 35.33, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 133.66}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 3.36, ["Ride"] = 27.57, ["Neon"] = 13.71, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 210.13, ["Mega"] = 110.25, ["Mega|Fly"] = 735, ["Mega|Ride"] = 139.02, ["Mega|Fly|Ride"] = 334.24}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 984.36, ["Fly"] = 1264.3, ["Ride"] = 918.75, ["Fly|Ride"] = 965.99, ["Neon"] = 2633.84, ["Neon|Ride"] = 2346.75, ["Neon|Fly|Ride"] = 2273.6, ["Mega|Fly|Ride"] = 7398.46}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 52.45, ["Ride"] = 98.44, ["Fly|Ride"] = 94.57, ["Neon"] = 266.4, ["Neon|Ride"] = 279.57, ["Neon|Fly|Ride"] = 427.6, ["Mega"] = 3147.38, ["Mega|Ride"] = 1260.71, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.06, ["Ride"] = 68.39, ["Neon"] = 5.08, ["Neon|Ride"] = 74.61, ["Neon|Fly|Ride"] = 315, ["Mega"] = 56.99, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 26.24, ["Ride"] = 52.41, ["Fly|Ride"] = 262.5, ["Neon"] = 230.9, ["Neon|Ride"] = 196.69, ["Neon|Fly|Ride"] = 300.57, ["Mega"] = 656.25, ["Mega|Ride"] = 930.93, ["Mega|Fly|Ride"] = 865.7}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 5.62, ["Ride"] = 49.88, ["Neon"] = 46.71, ["Neon|Ride"] = 124.5, ["Mega"] = 245.85, ["Mega|Fly|Ride"] = 1050.59}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 231.09, ["Fly"] = 926.73, ["Ride"] = 280.52, ["Fly|Ride"] = 376.13, ["Neon"] = 1181.25, ["Neon|Ride"] = 1016.98, ["Neon|Fly|Ride"] = 1153.56, ["Mega|Fly|Ride"] = 4097.88}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.49, ["Fly"] = 102.38, ["Ride"] = 17.07, ["Neon"] = 9.19, ["Mega"] = 175.46, ["Mega|Fly"] = 280.52}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Neon"] = 11.79, ["Neon|Ride"] = 39.38}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 50.01, ["Ride"] = 84.07, ["Fly|Ride"] = 210.13, ["Neon"] = 165.37, ["Neon|Ride"] = 280.52, ["Mega"] = 638.56, ["Mega|Ride"] = 967.98, ["Mega|Fly|Ride"] = 738.29}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 3.36, ["Ride"] = 19.95, ["Fly|Ride"] = 138.69, ["Neon"] = 52.5, ["Neon|Ride"] = 138.99, ["Mega"] = 176.51, ["Mega|Ride"] = 105.08, ["Mega|Fly|Ride"] = 420.25}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 20.9, ["Ride"] = 15.69, ["Fly|Ride"] = 32.82, ["Neon"] = 3.15, ["Neon|Fly"] = 13.12, ["Neon|Ride"] = 15.8, ["Neon|Fly|Ride"] = 43.32, ["Mega"] = 42.05, ["Mega|Fly"] = 55.13, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 72.19}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5798.88, ["Ride"] = 4195.8, ["Fly|Ride"] = 4198.68, ["Neon"] = 25214.01, ["Neon|Fly|Ride"] = 19163.82, ["Mega|Fly|Ride"] = 78583.62}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 12.63, ["Ride"] = 56.25, ["Neon"] = 68.31, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 258.56, ["Mega|Ride"] = 309.75, ["Mega|Fly|Ride"] = 419.2}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 31.54, ["Ride"] = 15.74, ["Fly|Ride"] = 47.06, ["Neon"] = 9.19, ["Neon|Fly"] = 42.05, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 72.14, ["Mega"] = 280.52, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 185.32}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 393.75, ["Fly"] = 840, ["Ride"] = 416.06, ["Fly|Ride"] = 431.82, ["Neon"] = 1680.95, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1278.38, ["Mega|Fly|Ride"] = 5523.67}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 4.67, ["Ride"] = 30.19, ["Neon"] = 21.04, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 280.52, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 3.15, ["Fly"] = 31.29, ["Ride"] = 77.63, ["Fly|Ride"] = 77.76, ["Neon"] = 39.95, ["Neon|Ride"] = 279.47, ["Neon|Fly|Ride"] = 155.24, ["Mega"] = 280.52, ["Mega|Ride"] = 360.94, ["Mega|Fly|Ride"] = 2316.82}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.05, ["Fly"] = 39.29, ["Ride"] = 16.51, ["Neon"] = 6.55, ["Neon|Ride"] = 32.59, ["Mega"] = 35.85, ["Mega|Ride"] = 85.31, ["Mega|Fly|Ride"] = 225.28}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 586.79, ["Ride"] = 577.5, ["Fly|Ride"] = 656.24, ["Neon"] = 3862.55, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 4.23, ["Ride"] = 59.9, ["Neon"] = 14.43, ["Neon|Ride"] = 80.05, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 120.75, ["Mega|Ride"] = 171.46, ["Mega|Fly|Ride"] = 364.56}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 7.6, ["Fly"] = 236.25, ["Ride"] = 38.21, ["Fly|Ride"] = 154.87, ["Neon"] = 36.79, ["Neon|Ride"] = 42.71, ["Neon|Fly|Ride"] = 93.38, ["Mega"] = 238.5, ["Mega|Ride"] = 205.59, ["Mega|Fly|Ride"] = 323.36}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 14.27, ["Fly|Ride"] = 34.13, ["Neon"] = 7.86, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 115.33, ["Mega|Fly"] = 224.84, ["Mega|Ride"] = 155.5, ["Mega|Fly|Ride"] = 210.82}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 35.44, ["Ride"] = 56.7, ["Fly|Ride"] = 115.83, ["Neon"] = 129.93, ["Neon|Ride"] = 266.86, ["Mega"] = 321.49, ["Mega|Ride"] = 452.82, ["Mega|Fly|Ride"] = 483.29}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Neon"] = 2.57, ["Neon|Fly|Ride"] = 2027.09, ["Mega"] = 28.86, ["Mega|Fly"] = 37.84, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 205.15}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 459.38, ["Ride"] = 439.68, ["Fly|Ride"] = 630.36, ["Neon"] = 1617.92, ["Neon|Ride"] = 2521.41, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Ride"] = 9035.53, ["Mega|Fly|Ride"] = 7424.48}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 40.69, ["Neon"] = 5.25, ["Neon|Fly"] = 49.4, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 31.02, ["Mega|Fly"] = 226.95, ["Mega|Ride"] = 148.68, ["Mega|Fly|Ride"] = 263.17}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.05, ["Ride"] = 28.39, ["Neon"] = 5.25, ["Neon|Fly"] = 112.43, ["Neon|Ride"] = 50.45, ["Mega"] = 34.13, ["Mega|Ride"] = 155.25, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.05, ["Ride"] = 52.5, ["Neon"] = 3.91, ["Neon|Ride"] = 62.71, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 30.98, ["Mega|Fly"] = 155.5, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 225.81}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.52, ["Ride"] = 26.24, ["Fly|Ride"] = 105.08, ["Neon"] = 7.65}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 32.82, ["Ride"] = 62.99, ["Fly|Ride"] = 105.08, ["Neon"] = 180.71, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 656.25, ["Mega|Ride"] = 521.07, ["Mega|Fly|Ride"] = 589.32}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 14.31, ["Ride"] = 66.93, ["Fly|Ride"] = 147.29, ["Neon"] = 52.97, ["Neon|Ride"] = 110.24, ["Mega"] = 551.24, ["Mega|Ride"] = 463.32, ["Mega|Fly|Ride"] = 488.24}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 34.61, ["Ride"] = 14.44, ["Fly|Ride"] = 38.59, ["Neon"] = 26.94, ["Neon|Ride"] = 23.62, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 224.75, ["Mega|Ride"] = 221.55, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 7.01, ["Ride"] = 26.5, ["Neon"] = 39.51, ["Neon|Ride"] = 98.77, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 279.47, ["Mega|Fly|Ride"] = 487.49}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 32.59, ["Ride"] = 28.28, ["Fly|Ride"] = 115.48, ["Neon"] = 7.85, ["Neon|Ride"] = 83.87, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 84.07, ["Mega|Ride"] = 130.92, ["Mega|Fly|Ride"] = 195.42}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 14.44, ["Fly"] = 65.63, ["Ride"] = 35.74, ["Fly|Ride"] = 62.12, ["Neon"] = 131.25, ["Neon|Ride"] = 84.07, ["Neon|Fly|Ride"] = 168.63, ["Mega"] = 944.49, ["Mega|Ride"] = 926.73, ["Mega|Fly|Ride"] = 646.93}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 53.95, ["Fly"] = 874.13, ["Neon"] = 141.05, ["Neon|Ride"] = 262.5, ["Mega"] = 420.25, ["Mega|Fly|Ride"] = 771.15}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 36.74, ["Fly"] = 115.5, ["Ride"] = 58.85, ["Fly|Ride"] = 140.05, ["Neon"] = 249.38, ["Neon|Ride"] = 280.52, ["Neon|Fly|Ride"] = 397, ["Mega|Ride"] = 1376.75, ["Mega|Fly|Ride"] = 917.84}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 65.34, ["Fly"] = 98.77, ["Ride"] = 92.92, ["Fly|Ride"] = 105, ["Neon"] = 157.5, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 364.88, ["Mega"] = 551.25, ["Mega|Ride"] = 623.44, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 25.56, ["Ride"] = 77.76, ["Fly|Ride"] = 115.83, ["Neon"] = 104.3, ["Neon|Ride"] = 140.79, ["Mega"] = 700.75, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 838.38}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 7.74, ["Ride"] = 25.24, ["Fly|Ride"] = 68.25, ["Neon"] = 87.93, ["Neon|Fly"] = 420, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 123.96, ["Mega"] = 351.38, ["Mega|Ride"] = 345.19, ["Mega|Fly|Ride"] = 377.27}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 15.75, ["Fly|Ride"] = 34.47, ["Neon"] = 3.93, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 41.72, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 47.16, ["Mega|Fly"] = 140.79, ["Mega|Ride"] = 83.01, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1236.02}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 19.02, ["Ride"] = 52.5, ["Fly|Ride"] = 236.25, ["Neon"] = 98.44, ["Neon|Ride"] = 138.69, ["Neon|Fly|Ride"] = 314.14, ["Mega"] = 583.85, ["Mega|Ride"] = 518.44, ["Mega|Fly|Ride"] = 544.38}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.39, ["Neon"] = 3.93, ["Neon|Ride"] = 58.85, ["Neon|Fly|Ride"] = 292.59, ["Mega"] = 27.43, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 145.69}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 25.89, ["Ride"] = 65.63, ["Fly|Ride"] = 281.3, ["Neon"] = 104.99, ["Neon|Fly"] = 393.75, ["Neon|Ride"] = 315.19, ["Mega"] = 700.75, ["Mega|Ride"] = 577.21, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Ride"] = 32.59, ["Neon"] = 3.82, ["Mega"] = 18.94}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 2.61, ["Mega"] = 31.49, ["Mega|Ride"] = 126.09, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 105.67, ["Fly"] = 163.9, ["Ride"] = 150.82, ["Fly|Ride"] = 144.38, ["Neon"] = 525, ["Neon|Ride"] = 433.13, ["Neon|Fly|Ride"] = 714.41, ["Mega|Ride"] = 6371.21, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.05, ["Fly"] = 65.63, ["Ride"] = 16.53, ["Fly|Ride"] = 33.64, ["Neon"] = 2.63, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 60.36, ["Mega|Ride"] = 96.67, ["Mega|Fly|Ride"] = 140.79}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 21.04, ["Fly|Ride"] = 86.63, ["Neon"] = 3.47, ["Neon|Ride"] = 28.23, ["Neon|Fly|Ride"] = 105.08, ["Mega"] = 26.25, ["Mega|Ride"] = 124.37}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 31.29, ["Neon"] = 2.63, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 34.38, ["Mega"] = 31.4, ["Mega|Ride"] = 74.73}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Ride"] = 18.94, ["Neon"] = 3.77, ["Neon|Ride"] = 26.52, ["Neon|Fly|Ride"] = 140.79, ["Mega"] = 63, ["Mega|Ride"] = 93.19}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 26.7, ["Ride"] = 51.19, ["Fly|Ride"] = 525, ["Neon"] = 348.99, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega|Fly|Ride"] = 1405.25}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 2.56, ["Ride"] = 92.68, ["Neon"] = 25.24, ["Neon|Ride"] = 108.9, ["Neon|Fly|Ride"] = 210.13, ["Mega"] = 196.88, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 314.14}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 349.13, ["Ride"] = 339.94, ["Fly|Ride"] = 382.2, ["Neon"] = 1754.66, ["Neon|Ride"] = 2101.18, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.05}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 64.05}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 35.43}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 13.13}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 11.52}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 262.5}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 43.23}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 11.48}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 6.18}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 216.56}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 14.96}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.05}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 66.86}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 7.87}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 7.66}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 249.38}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 4.23}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 6.54}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 13.12}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 507.63}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 630}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 9.78}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1064.44}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 187.45}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 8.97}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.61}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 13.12}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.63}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1512774745"] = {name = "Doge Scooter", prices = {["default"] = 20.78}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 39.95}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 45.85}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 14.44}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 12.58}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 17.36}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 3.81}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 16.63}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 14}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 3.93}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 2017.37}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 94.49}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.05}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 297.25}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 3.6}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 7.28}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 138.53}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 144.35}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 9.19}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 6.15}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 180.39}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 15.47}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 4.92}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 10.48}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 6.54}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 126.24}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 22.28}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 7.86}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.05}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 20.94}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 8.55}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 787.5}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.6}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 8.54}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 118.55}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 78.75}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 2.63}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.76}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 6.54}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 26.25}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 47.38}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 24.25}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.05}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 22009.35}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 103.37}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 65.16}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 26.24}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 30.09}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 27.57}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 25.6}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 34.86}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 65.01}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 111.54}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 43.32}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 15.72}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 26.25}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 26.25}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 20.97}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 271.07}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 8.52}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 8.93}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 3.93}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 6.57}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 16.96}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 26.66}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 2.37}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 2.57}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 7.87}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1545.31}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 9.19}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 498.75}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 19.69}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.98}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.63}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 249.38}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 39.37}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 66.76}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 26.23}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 32.59}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 43.99}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 18.32}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.6}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 14.44}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 6.97}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 3.93}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 18.38}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.1}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.05}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.59}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 5.23}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 14.44}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 153.54}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.05}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 31.77}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://8860682054"] = {name = "Classic Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231811"] = {name = "Motorbike", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506795"] = {name = "Off-Road Car", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506884"] = {name = "Open Top Speeder", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231943"] = {name = "Classic Airplane", prices = {["default"] = 2.1}},
    ["rbxassetid://9108507006"] = {name = "Sports Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8859232022"] = {name = "Tandem Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 8.14}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 5.76}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 14.58}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 8.88}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 85.29}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 11.8}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.63}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 13.13}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 12.6}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 14.44}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 100.62}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 32.75}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 10.47}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.63}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 6.24}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 18.45}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.05}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.05}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 4.2}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 3.87}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 7246.32}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 13.81}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 3.91}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 6.43}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 3.87}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 11.85}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 7.85}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.63}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.05}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 58.94}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 6.27}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 6.54}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 5.31}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 3.44}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 4421.7}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 2.6}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 31.46}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 2.1}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 53.48}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.56}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.89}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 91.88}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.05}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.63}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 3.39}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 3.94}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 3.33}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 9.9}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 23.24}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.19}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.21}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 6.55}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.05}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.05}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 4.93}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.57}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 4.78}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.61}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 5.25}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.05}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.43}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 26.51}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 3.03}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3977264097"] = {name = "Unicorn Leash", prices = {["default"] = 9.18}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 91.82}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 15.74}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.05}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 859.31}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 13.12}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.05}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 4.66}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 5.07}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.57}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 11.6}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 6.12}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 12.99}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 8.45}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 30.63}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 15.74}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 3.72}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 4.56}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 108.24}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 18.87}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 3.82}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 13.64}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 3.41}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 7.86}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 10.18}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 11.54}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 164.16}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 4.99}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 2.1}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 11.27}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 5.59}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 72.19}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 5.2}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 17.07}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.63}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.81}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 5.07}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 5.15}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.05}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 62.74}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 2.5}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 101.05}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 4.91}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1109.07}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 183.06}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 10.5}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 6.55}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 50.88}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 2.21}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 3.83}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.05}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 32.44}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 6.48}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 17.46}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.05}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 3.68}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.05}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 5.25}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 4.65}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 52.41}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 15.75}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 61.72}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 3.94}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 5.2}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 3.92}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 7.87}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 96.97}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 2.63}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.6}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 52.5}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 2.84}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 3.45}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 5.16}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 59.3}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.05}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 16.63}},
    ["rbxassetid://4849978200"] = {name = "Sailor Cap", prices = {["default"] = 52.49}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 326.81}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 33.65}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 132.39}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.89}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 8.91}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 52.41}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 52.5}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 3.89}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 7.07}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 7.85}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 12.85}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.93}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 6.54}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 3.93}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 17.07}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 38.07}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 4.67}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 22.32}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 3.12}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 4.66}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 35.79}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 36.72}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 24.82}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1260.71}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 5.75}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 5.86}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 19.69}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 236.55}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 19.67}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 6.39}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 8.39}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 6.51}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.05}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 223}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 49.88}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 78.66}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 15.74}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 65.35}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 104.99}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.05}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 72.16}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 819}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 150.31}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 3.93}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 945}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 556.5}},
    ["rbxassetid://8604215904"] = {name = "RGB Reward Box", prices = {["default"] = 3.56}},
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