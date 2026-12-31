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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 334.69, ["Fly"] = 866.3, ["Ride"] = 378, ["Fly|Ride"] = 459.38, ["Neon"] = 9187.5, ["Neon|Ride"] = 1788.87, ["Neon|Fly|Ride"] = 1877.67, ["Mega|Fly|Ride"] = 9842.1}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 406.08, ["Ride"] = 406.88, ["Fly|Ride"] = 540.75, ["Neon|Ride"] = 3075.14, ["Neon|Fly|Ride"] = 2165.71}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 6563.82, ["Ride"] = 5906.25, ["Fly|Ride"] = 6298.69, ["Neon|Fly|Ride"] = 23829.64, ["Mega|Fly|Ride"] = 66415.3}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 98.44, ["Ride"] = 180.86, ["Fly|Ride"] = 297.21, ["Neon"] = 787.5, ["Neon|Ride"] = 1076.95, ["Neon|Fly|Ride"] = 630, ["Mega|Fly|Ride"] = 4589.11}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 808.9, ["Ride"] = 699.57, ["Fly|Ride"] = 706.13, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1745.3, ["Mega|Fly|Ride"] = 6206.11}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.88, ["Fly"] = 433.15, ["Ride"] = 32.82, ["Fly|Ride"] = 143.59, ["Neon"] = 34.13, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 116.82, ["Mega"] = 289.13, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 446.24}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.49, ["Fly"] = 33.57, ["Ride"] = 28.88, ["Fly|Ride"] = 59.64, ["Neon"] = 16.25, ["Neon|Ride"] = 50.66, ["Neon|Fly|Ride"] = 127.32, ["Mega"] = 111.57, ["Mega|Ride"] = 175.64, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 129.44, ["Ride"] = 160.86, ["Neon"] = 603.75, ["Neon|Ride"] = 852.22, ["Neon|Fly|Ride"] = 866.3, ["Mega"] = 1877.67, ["Mega|Ride"] = 1386.07, ["Mega|Fly|Ride"] = 1368.73}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 36.91, ["Fly"] = 144.37, ["Ride"] = 42, ["Fly|Ride"] = 89.25, ["Neon"] = 307.88, ["Neon|Ride"] = 168, ["Neon|Fly|Ride"] = 231.51, ["Mega"] = 2100, ["Mega|Ride"] = 707.44, ["Mega|Fly|Ride"] = 938.84}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 29.26, ["Fly"] = 43.34, ["Ride"] = 28.67, ["Fly|Ride"] = 51.97, ["Neon"] = 202.51, ["Neon|Ride"] = 108.4, ["Neon|Fly|Ride"] = 178.5, ["Mega|Ride"] = 615.74, ["Mega|Fly|Ride"] = 578.26}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 40.69, ["Fly"] = 138.37, ["Ride"] = 43.34, ["Fly|Ride"] = 112.64, ["Neon"] = 274.32, ["Neon|Fly"] = 345.93, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 303.21, ["Mega|Fly|Ride"] = 937.81}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 64.19}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 372.12, ["Fly"] = 505.71, ["Ride"] = 446.25, ["Fly|Ride"] = 433.15, ["Neon|Fly|Ride"] = 1378.13, ["Mega|Ride"] = 5073.33, ["Mega|Fly|Ride"] = 4803.51}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 119.44, ["Fly"] = 173.28, ["Ride"] = 107.62, ["Fly|Ride"] = 161.97, ["Neon"] = 649.73, ["Neon|Ride"] = 593.41, ["Neon|Fly|Ride"] = 545.2, ["Mega|Fly|Ride"] = 2165.71}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 72.19, ["Neon"] = 11.17, ["Neon|Ride"] = 62.83, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 381.51}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 122.19, ["Fly"] = 151.61, ["Ride"] = 127.32, ["Fly|Ride"] = 157.5, ["Neon"] = 562.17, ["Neon|Fly|Ride"] = 483, ["Mega|Fly|Ride"] = 1771.88}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.1, ["Fly"] = 30.9, ["Ride"] = 15.68, ["Fly|Ride"] = 39.38, ["Neon"] = 17.95, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 62.28, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 1019.82, ["Mega|Ride"] = 283.5, ["Mega|Fly|Ride"] = 289.98}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 32.82, ["Ride"] = 39.38, ["Fly|Ride"] = 102.38, ["Neon"] = 149.38, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 273, ["Mega"] = 925.85, ["Mega|Ride"] = 707.74, ["Mega|Fly|Ride"] = 798}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 42}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 63, ["Ride"] = 131.25, ["Fly|Ride"] = 722.28, ["Neon"] = 249.38, ["Neon|Fly"] = 433.15, ["Neon|Ride"] = 405, ["Mega|Fly|Ride"] = 1758.75}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 7.86, ["Ride"] = 28.88, ["Fly|Ride"] = 170.63, ["Neon"] = 52.5, ["Neon|Ride"] = 101.8, ["Neon|Fly|Ride"] = 246.77, ["Mega"] = 397.42, ["Mega|Ride"] = 474.3, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 52.5, ["Fly"] = 123.39, ["Ride"] = 65.73, ["Fly|Ride"] = 124.73, ["Neon"] = 505.71, ["Neon|Ride"] = 275.05, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 1647.69, ["Mega|Ride"] = 1844.87, ["Mega|Fly|Ride"] = 916.13}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 49.14, ["Ride"] = 57.18, ["Fly|Ride"] = 188.43, ["Neon"] = 210, ["Neon|Fly"] = 288.06, ["Neon|Ride"] = 273.97, ["Neon|Fly|Ride"] = 357.89, ["Mega"] = 951.83, ["Mega|Ride"] = 4331.4, ["Mega|Fly|Ride"] = 1198.73}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 23.63, ["Ride"] = 45.5, ["Fly|Ride"] = 106.14, ["Neon"] = 140.39, ["Neon|Ride"] = 184.5, ["Neon|Fly|Ride"] = 289.13, ["Mega"] = 1207.92, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 45.7, ["Fly"] = 76.13, ["Ride"] = 83.46, ["Fly|Ride"] = 137.53, ["Neon"] = 144.12, ["Neon|Fly"] = 1155.41, ["Neon|Ride"] = 166.31, ["Neon|Fly|Ride"] = 289.13, ["Mega|Ride"] = 3177.08, ["Mega|Fly|Ride"] = 758.01}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.91, ["Fly"] = 21.46, ["Ride"] = 17.89, ["Fly|Ride"] = 36.72, ["Neon"] = 28.88, ["Neon|Fly"] = 62.28, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 149.38, ["Mega|Fly"] = 236.25, ["Mega|Ride"] = 206.53, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 308.44, ["Fly"] = 459.38, ["Ride"] = 305.82, ["Fly|Ride"] = 314.99, ["Neon|Ride"] = 1730.4, ["Neon|Fly|Ride"] = 1229.64, ["Mega"] = 10828.48, ["Mega|Fly|Ride"] = 5421.94}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 11.74, ["Ride"] = 26.24, ["Fly|Ride"] = 72.57, ["Neon"] = 156.19, ["Neon|Ride"] = 227.41}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.93, ["Fly"] = 46.13, ["Ride"] = 19.2, ["Fly|Ride"] = 59.07, ["Neon"] = 61.84, ["Neon|Ride"] = 78.63, ["Neon|Fly|Ride"] = 128.63, ["Mega"] = 769.09, ["Mega|Ride"] = 433.15, ["Mega|Fly|Ride"] = 498.12}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 62.99, ["Fly"] = 85.32, ["Ride"] = 60.73, ["Fly|Ride"] = 126, ["Neon"] = 204.48, ["Neon|Ride"] = 243.24, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1299.43, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 1246.88}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 15.02, ["Ride"] = 28.88, ["Fly|Ride"] = 92.26, ["Neon"] = 72.21, ["Neon|Ride"] = 139.36, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 541.93}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 182.68, ["Fly"] = 262.5, ["Ride"] = 188.48, ["Fly|Ride"] = 273.51, ["Neon"] = 661.5, ["Neon|Ride"] = 609.2, ["Neon|Fly|Ride"] = 739.05, ["Mega"] = 6497.1, ["Mega|Fly|Ride"] = 2594.51}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 26.25}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.56, ["Fly"] = 23.83, ["Ride"] = 19.3, ["Fly|Ride"] = 54.01, ["Neon"] = 13.13, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 50.67, ["Neon|Fly|Ride"] = 145.68, ["Mega"] = 137.6, ["Mega|Fly"] = 141.75, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 284.82}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 275.63, ["Fly"] = 420.16, ["Ride"] = 328.13, ["Fly|Ride"] = 341.25, ["Neon"] = 1414.77, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 1574.99, ["Mega|Ride"] = 51886.24, ["Mega|Fly|Ride"] = 5196.59}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.22, ["Fly"] = 57.67, ["Ride"] = 18.45, ["Fly|Ride"] = 79.37, ["Neon"] = 141.75, ["Neon|Fly"] = 145.11, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 145.1, ["Mega"] = 648.38, ["Mega|Fly"] = 1076.95, ["Mega|Ride"] = 527.36, ["Mega|Fly|Ride"] = 513.21}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 103.68, ["Ride"] = 124.77, ["Fly|Ride"] = 307.88, ["Neon"] = 615.74, ["Neon|Ride"] = 467.25, ["Neon|Fly|Ride"] = 586.17, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 2044.54}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 52.5}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 15.86, ["Ride"] = 72.57, ["Fly|Ride"] = 262.5, ["Neon"] = 138.55, ["Neon|Ride"] = 210.09, ["Neon|Fly|Ride"] = 433.15, ["Mega"] = 704.26, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 769.09}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 189, ["Neon|Ride"] = 710.34, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 181.13, ["Ride"] = 188.43, ["Fly|Ride"] = 282.23, ["Neon"] = 866.3, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 628.69, ["Mega|Fly|Ride"] = 1509.38}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 55.13}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 61.69, ["Fly"] = 91.25, ["Ride"] = 57.67, ["Fly|Ride"] = 81.85, ["Neon|Ride"] = 432.08, ["Neon|Fly|Ride"] = 390.08, ["Mega"] = 4331.4, ["Mega|Fly|Ride"] = 1447.69}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 4.92, ["Fly"] = 52.71, ["Ride"] = 23.66, ["Fly|Ride"] = 138.37, ["Neon"] = 24.92, ["Neon|Fly"] = 202.51, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 215.5, ["Mega"] = 151.31, ["Mega|Fly"] = 377.05, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 307.13, ["Fly"] = 304.5, ["Ride"] = 301.88, ["Fly|Ride"] = 362.25, ["Neon|Ride"] = 3898.27, ["Neon|Fly|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 4946.82}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 49.87, ["Fly"] = 101.8, ["Ride"] = 71.48, ["Fly|Ride"] = 116.49, ["Neon"] = 252.19, ["Neon|Fly"] = 307.88, ["Neon|Ride"] = 277.23, ["Neon|Fly|Ride"] = 315, ["Mega"] = 1619.96, ["Mega|Fly|Ride"] = 1848.44}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2306.07, ["Ride"] = 3098.91, ["Fly|Ride"] = 2362.5, ["Neon"] = 15374.48, ["Neon|Fly|Ride"] = 10930.71}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 37.43, ["Fly"] = 231.74, ["Ride"] = 41.15, ["Fly|Ride"] = 105, ["Neon"] = 247.68, ["Neon|Ride"] = 157.35, ["Neon|Fly|Ride"] = 319.46, ["Mega|Ride"] = 1934.63, ["Mega|Fly|Ride"] = 1291.4}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 99.42, ["Ride"] = 71.02, ["Fly|Ride"] = 138.37, ["Neon"] = 656.25, ["Neon|Ride"] = 461.23, ["Neon|Fly|Ride"] = 597.29, ["Mega"] = 6497.1, ["Mega|Fly|Ride"] = 1538.16}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 23.07, ["Fly"] = 48.44, ["Ride"] = 37.64, ["Fly|Ride"] = 98.95, ["Neon"] = 170.63, ["Neon|Ride"] = 127.32, ["Neon|Fly|Ride"] = 195.57, ["Mega"] = 866.3, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 9.91}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 97.47, ["Ride"] = 85.32, ["Fly|Ride"] = 98.43, ["Neon|Ride"] = 525, ["Mega|Fly|Ride"] = 1332.59}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 44.63}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 170.63, ["Ride"] = 286.13, ["Fly|Ride"] = 262.5, ["Neon"] = 1011.4, ["Mega|Fly|Ride"] = 5765.15}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 568.35, ["Fly"] = 615.74, ["Ride"] = 505.83, ["Fly|Ride"] = 525, ["Neon|Fly|Ride"] = 1877.67}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 6.28}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 30.19, ["Fly"] = 42.3, ["Ride"] = 42, ["Fly|Ride"] = 66.94, ["Neon"] = 275.05, ["Neon|Fly"] = 289.13, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 179.27, ["Mega|Ride"] = 751.51, ["Mega|Fly|Ride"] = 1015.82}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 12.92}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6168.75, ["Ride"] = 7219.35, ["Fly|Ride"] = 5623.23, ["Neon|Fly|Ride"] = 10753.32, ["Mega|Fly|Ride"] = 40473.57}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 11.74, ["Ride"] = 26.24, ["Fly|Ride"] = 57.75, ["Neon"] = 58.49, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 275.05, ["Mega"] = 722.28, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 515.99}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 14.44, ["Fly"] = 81.22, ["Ride"] = 36.84, ["Fly|Ride"] = 105.6, ["Neon"] = 106.14, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 1026.21, ["Mega|Ride"] = 422.57, ["Mega|Fly|Ride"] = 560.93}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 144.37, ["Ride"] = 101.07, ["Fly|Ride"] = 186.38, ["Neon|Ride"] = 1155.41, ["Neon|Fly|Ride"] = 1538.16}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 9.19, ["Ride"] = 24.94, ["Fly|Ride"] = 129.96, ["Neon"] = 57.75, ["Neon|Ride"] = 112.25, ["Neon|Fly|Ride"] = 307.88, ["Mega"] = 1155.41, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1903.13, ["Fly"] = 2273.99, ["Ride"] = 1765.84, ["Fly|Ride"] = 1899.19, ["Neon|Fly|Ride"] = 4200, ["Mega|Fly|Ride"] = 10498.69}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 35359.91, ["Fly"] = 33515.05, ["Ride"] = 30187.5, ["Fly|Ride"] = 24018.75, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 59062.5, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 195947.52}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 16.26, ["Ride"] = 36.38, ["Fly|Ride"] = 216.59, ["Neon"] = 147.29, ["Neon|Ride"] = 145.03, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 1468.69, ["Mega|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 954.84}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Ride"] = 27.68, ["Fly|Ride"] = 114.8, ["Neon"] = 8.67, ["Neon|Ride"] = 49.24, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 91.88, ["Mega|Ride"] = 177.5, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 28.88}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 4.98, ["Fly"] = 36.75, ["Ride"] = 33.36, ["Fly|Ride"] = 94.57, ["Neon"] = 29.26, ["Neon|Ride"] = 56.43, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 255.02, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 327.04, ["Mega|Fly|Ride"] = 578.26}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 1018.5, ["Ride"] = 955.5, ["Fly|Ride"] = 1199.17, ["Neon|Fly|Ride"] = 2756.25, ["Mega|Fly|Ride"] = 12530.7}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1304.6, ["Ride"] = 1266.61, ["Fly|Ride"] = 1389.24, ["Neon|Fly|Ride"] = 4121.33, ["Mega|Fly|Ride"] = 14686.88}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 11.82, ["Fly"] = 402.71, ["Ride"] = 32.5, ["Fly|Ride"] = 97.58, ["Neon"] = 65.63, ["Neon|Ride"] = 89.96, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 460.37, ["Mega|Ride"] = 262.49, ["Mega|Fly|Ride"] = 664.89}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 35.44}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 77.46, ["Fly"] = 93.18, ["Ride"] = 78.75, ["Fly|Ride"] = 91.88, ["Neon"] = 275.63, ["Neon|Ride"] = 400.67, ["Neon|Fly|Ride"] = 367.92, ["Mega|Fly|Ride"] = 1999.36}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 76.31, ["Ride"] = 123.39, ["Fly|Ride"] = 164.6, ["Neon"] = 450.19, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 392.05, ["Mega|Fly|Ride"] = 1947.75}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.63, ["Ride"] = 17.07, ["Fly|Ride"] = 43.32, ["Neon"] = 39.38, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 649.73, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 65.63, ["Fly"] = 70.62, ["Ride"] = 78.94, ["Fly|Ride"] = 132.41, ["Neon|Ride"] = 360.94, ["Neon|Fly|Ride"] = 326.82, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Ride"] = 34.13, ["Fly|Ride"] = 145.11, ["Neon"] = 21, ["Neon|Ride"] = 145.29, ["Neon|Fly|Ride"] = 211.53, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 513.29}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 10.5, ["Fly"] = 39, ["Ride"] = 29.25, ["Fly|Ride"] = 86.65, ["Neon"] = 52.5, ["Neon|Ride"] = 103.58, ["Neon|Fly|Ride"] = 140.94, ["Mega"] = 1050, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 18.38, ["Ride"] = 61.42, ["Fly|Ride"] = 72.57, ["Neon"] = 131.25, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 628.87, ["Mega|Fly|Ride"] = 1179.3}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 11.08, ["Fly"] = 86.43, ["Ride"] = 36.86, ["Fly|Ride"] = 59.01, ["Neon"] = 145.11, ["Neon|Ride"] = 112.98, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 531.69}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 6642.19, ["Ride"] = 5570.25, ["Fly|Ride"] = 5353.61, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 24544.89}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 259.88, ["Fly"] = 240.18, ["Ride"] = 236.25, ["Fly|Ride"] = 301.88, ["Neon"] = 656.25, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 573, ["Mega|Fly|Ride"] = 2454.83}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 21.99, ["Fly"] = 49.88, ["Ride"] = 47.34, ["Fly|Ride"] = 102.61, ["Neon"] = 65.63, ["Neon|Fly"] = 169.32, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 166.78, ["Mega"] = 328.79, ["Mega|Ride"] = 320.25, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 52.47, ["Neon"] = 26.25, ["Neon|Ride"] = 56.95, ["Mega"] = 456.75, ["Mega|Fly|Ride"] = 722.28}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 27.57, ["Fly"] = 104.99, ["Ride"] = 63, ["Fly|Ride"] = 109.55, ["Neon"] = 124.69, ["Neon|Fly"] = 307.88, ["Neon|Ride"] = 289.13, ["Neon|Fly|Ride"] = 307, ["Mega"] = 353.07, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 731.03}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 15528.99, ["Ride"] = 14438.69, ["Fly|Ride"] = 11220.57, ["Neon|Fly|Ride"] = 23231.25, ["Mega|Fly|Ride"] = 131250}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 77.26, ["Ride"] = 102.27, ["Fly|Ride"] = 182.44, ["Neon"] = 900.03, ["Neon|Ride"] = 508.44, ["Neon|Fly|Ride"] = 3753.75, ["Mega"] = 2310.81, ["Mega|Fly|Ride"] = 1817.03}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 57.75, ["Fly"] = 100.09, ["Ride"] = 77.6, ["Fly|Ride"] = 122.24, ["Neon|Fly"] = 461.23, ["Neon|Ride"] = 340.16, ["Neon|Fly|Ride"] = 335.99, ["Mega|Fly|Ride"] = 1470}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 9.11, ["Ride"] = 22.6, ["Fly|Ride"] = 51.19, ["Neon"] = 152.78, ["Neon|Ride"] = 92.26, ["Neon|Fly|Ride"] = 103.69, ["Mega"] = 303.21, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 390.96}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 498.75, ["Fly"] = 590.63, ["Ride"] = 498.75, ["Fly|Ride"] = 577.49, ["Neon"] = 1624.29, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1580.88, ["Mega|Fly|Ride"] = 5937.75}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 6.56, ["Ride"] = 97.13, ["Neon"] = 20.88, ["Neon|Ride"] = 101.98, ["Neon|Fly|Ride"] = 216.59, ["Mega"] = 144.38, ["Mega|Ride"] = 190.13, ["Mega|Fly|Ride"] = 372.6}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 90.57, ["Fly"] = 131.25, ["Ride"] = 114.19, ["Fly|Ride"] = 179.76, ["Neon"] = 393.75, ["Neon|Fly"] = 1011.4, ["Neon|Ride"] = 394.17, ["Neon|Fly|Ride"] = 433.15, ["Mega"] = 2306.07, ["Mega|Fly|Ride"] = 1563.19}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 11.82, ["Fly"] = 18.27, ["Ride"] = 17.04, ["Fly|Ride"] = 38.07, ["Neon|Fly"] = 154.52, ["Neon|Fly|Ride"] = 120.75, ["Mega"] = 2598.85, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 9.19}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 65.63, ["Fly"] = 170.66, ["Ride"] = 76.13, ["Fly|Ride"] = 131.25, ["Neon"] = 322.7, ["Neon|Fly"] = 1732.57, ["Neon|Ride"] = 359.51, ["Neon|Fly|Ride"] = 578.26, ["Mega"] = 1297.26, ["Mega|Ride"] = 1351.41, ["Mega|Fly|Ride"] = 1299.42}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 8.68, ["Fly"] = 108.4, ["Ride"] = 30.19, ["Fly|Ride"] = 103.69, ["Neon"] = 95.82, ["Neon|Ride"] = 91.8, ["Neon|Fly|Ride"] = 184.5, ["Mega|Ride"] = 511.88, ["Mega|Fly|Ride"] = 715.82}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 13.13}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 33.57, ["Fly"] = 209.99, ["Ride"] = 49.87, ["Fly|Ride"] = 307.88, ["Neon"] = 270.73, ["Neon|Ride"] = 210.09, ["Neon|Fly|Ride"] = 477.56, ["Mega"] = 1063.37, ["Mega|Fly|Ride"] = 1027.69}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 2.63, ["Ride"] = 39.38, ["Neon"] = 14.21, ["Neon|Ride"] = 145.11, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 86.65, ["Mega|Ride"] = 145.11, ["Mega|Fly|Ride"] = 414.1}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 13.13, ["Ride"] = 27.87, ["Fly|Ride"] = 52.5, ["Neon"] = 106.74, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 268.2, ["Mega|Fly|Ride"] = 589.09}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 355.19, ["Ride"] = 262.5, ["Fly|Ride"] = 419.99, ["Neon"] = 2022.78, ["Neon|Ride"] = 1406.64, ["Neon|Fly|Ride"] = 1342.74, ["Mega|Fly|Ride"] = 9095.92}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 32.82, ["Fly"] = 108.3, ["Ride"] = 57.72, ["Fly|Ride"] = 118.13, ["Neon"] = 170.66, ["Neon|Ride"] = 236.25, ["Mega"] = 762.19, ["Mega|Ride"] = 578.26, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 34.13, ["Fly"] = 91.88, ["Ride"] = 63, ["Fly|Ride"] = 140.44, ["Neon"] = 866.3, ["Neon|Fly|Ride"] = 280.5, ["Mega"] = 1383.65, ["Mega|Fly|Ride"] = 1161.57}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 19.69, ["Fly"] = 101.8, ["Ride"] = 65.63, ["Fly|Ride"] = 145.11, ["Neon"] = 94.95, ["Neon|Ride"] = 134.28, ["Neon|Fly|Ride"] = 307.88, ["Mega"] = 262.5, ["Mega|Ride"] = 322.88, ["Mega|Fly|Ride"] = 503.99}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11274.38, ["Fly"] = 14437.5, ["Ride"] = 13125, ["Fly|Ride"] = 8923.69, ["Neon|Fly|Ride"] = 14686.88, ["Mega|Fly|Ride"] = 39375}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1473.52, ["Fly"] = 1799.7, ["Ride"] = 1608.03, ["Fly|Ride"] = 1555.32, ["Neon"] = 6918.17, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 13518.75}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 334.78, ["Fly"] = 368.19, ["Ride"] = 334.69, ["Fly|Ride"] = 420, ["Neon"] = 4306.57, ["Neon|Ride"] = 4331.4, ["Neon|Fly|Ride"] = 2293.49, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6497.1}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 13.13, ["Fly"] = 34.13, ["Ride"] = 19.67, ["Fly|Ride"] = 44.6, ["Neon"] = 125.63, ["Neon|Fly"] = 129.96, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 124.93, ["Mega|Fly|Ride"] = 433.9}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 4.62, ["Ride"] = 34.12, ["Neon"] = 19.66, ["Neon|Fly"] = 80.15, ["Neon|Ride"] = 57.28, ["Mega"] = 131.25, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 28.88, ["Fly"] = 42.68, ["Ride"] = 41.72, ["Fly|Ride"] = 91.71, ["Neon"] = 185.07, ["Neon|Ride"] = 153.57, ["Neon|Fly|Ride"] = 185.06, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.63, ["Fly"] = 18.8, ["Ride"] = 15.7, ["Fly|Ride"] = 38.07, ["Neon"] = 23.63, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 289.13, ["Mega|Ride"] = 231.74, ["Mega|Fly|Ride"] = 287.86}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 311.06, ["Fly"] = 317.62, ["Ride"] = 405, ["Fly|Ride"] = 371.44, ["Neon"] = 2306.07, ["Neon|Ride"] = 1285.36, ["Neon|Fly|Ride"] = 1227.97, ["Mega|Fly|Ride"] = 4581.88}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 22.32, ["Fly"] = 38.93, ["Ride"] = 32.82, ["Fly|Ride"] = 78.75, ["Neon"] = 97.05, ["Neon|Ride"] = 129.96, ["Neon|Fly|Ride"] = 216.59, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 647.31}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 6.57, ["Fly"] = 28.17, ["Ride"] = 20.97, ["Fly|Ride"] = 80.07, ["Neon"] = 70.88, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 71.48, ["Neon|Fly|Ride"] = 105, ["Mega"] = 505.71, ["Mega|Ride"] = 461.23, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 380.63, ["Fly"] = 525, ["Ride"] = 433.15, ["Fly|Ride"] = 461.23, ["Mega|Fly|Ride"] = 6400.94}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1732.76, ["Ride"] = 1581.09, ["Fly|Ride"] = 1649.19, ["Neon"] = 6150.26, ["Neon|Ride"] = 4620.52, ["Neon|Fly|Ride"] = 4474.34, ["Mega|Fly|Ride"] = 19780.37}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 42, ["Fly"] = 57.88, ["Ride"] = 52.5, ["Fly|Ride"] = 68.62, ["Neon|Ride"] = 274.44, ["Neon|Fly|Ride"] = 256.93, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 210, ["Fly"] = 223.13, ["Ride"] = 195.38, ["Fly|Ride"] = 322.23, ["Neon"] = 922.44, ["Neon|Ride"] = 679.68, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 2630.25}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 31.5, ["Ride"] = 46.13, ["Fly|Ride"] = 216.59, ["Neon"] = 170.66, ["Neon|Fly"] = 289.13, ["Neon|Ride"] = 200.65, ["Neon|Fly|Ride"] = 297.81, ["Mega"] = 721.88, ["Mega|Ride"] = 922.44, ["Mega|Fly|Ride"] = 1745.63}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 237.16, ["Ride"] = 174.12, ["Fly|Ride"] = 253.4, ["Neon"] = 1588.55, ["Neon|Fly|Ride"] = 1732.57, ["Mega|Ride"] = 4044.45, ["Mega|Fly|Ride"] = 4040.11}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1311.19, ["Ride"] = 1362.24, ["Fly|Ride"] = 1443.75, ["Neon|Ride"] = 7856.06, ["Neon|Fly|Ride"] = 6566.39, ["Mega|Fly|Ride"] = 28761.49}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 86.49, ["Ride"] = 47.5, ["Neon"] = 305.13, ["Neon|Ride"] = 245.82, ["Neon|Fly|Ride"] = 405, ["Mega|Ride"] = 2382.28, ["Mega|Fly|Ride"] = 1139.2}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 720.44, ["Ride"] = 741.57, ["Fly|Ride"] = 840, ["Neon|Ride"] = 1661.1, ["Neon|Fly|Ride"] = 1332.19, ["Mega|Fly|Ride"] = 3150}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 34.16, ["Fly"] = 45.94, ["Ride"] = 39.38, ["Fly|Ride"] = 84.71, ["Neon"] = 210.09, ["Neon|Ride"] = 231.74, ["Neon|Fly|Ride"] = 251.99, ["Mega|Fly|Ride"] = 910.91}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 24.55, ["Ride"] = 16.95, ["Fly|Ride"] = 51.19, ["Neon"] = 6.51, ["Neon|Fly"] = 70.88, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 105, ["Mega|Ride"] = 153.25, ["Mega|Fly|Ride"] = 241.27}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 46.13, ["Ride"] = 66.89, ["Fly|Ride"] = 230.62, ["Neon"] = 866.3, ["Neon|Ride"] = 252.36, ["Mega"] = 1383.65}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 389.82, ["Fly"] = 491.64, ["Ride"] = 357, ["Fly|Ride"] = 433.15, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1456.88, ["Mega|Fly|Ride"] = 6150.26}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 417, ["Ride"] = 393.75, ["Fly|Ride"] = 853.13}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 12.95, ["Fly"] = 20.11, ["Ride"] = 21.68, ["Fly|Ride"] = 38.96, ["Neon"] = 289.13, ["Neon|Ride"] = 101.8, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 477.18}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 3.94, ["Fly"] = 32.82, ["Ride"] = 19.69, ["Fly|Ride"] = 57.73, ["Neon"] = 52.5, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 134.44, ["Mega"] = 693.05, ["Mega|Ride"] = 505.71, ["Mega|Fly|Ride"] = 556.6}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 2.6, ["Ride"] = 32.82, ["Fly|Ride"] = 88.96, ["Neon"] = 15.61, ["Neon|Fly"] = 307.88, ["Neon|Ride"] = 58.49, ["Neon|Fly|Ride"] = 100.42, ["Mega"] = 103.69, ["Mega|Ride"] = 225.3, ["Mega|Fly|Ride"] = 277.39}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 36.17, ["Fly"] = 43.29, ["Ride"] = 45.94, ["Fly|Ride"] = 94.22, ["Neon"] = 315, ["Neon|Ride"] = 285.06, ["Neon|Fly|Ride"] = 231.58, ["Mega|Fly|Ride"] = 718.22}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 24.93, ["Ride"] = 106.32, ["Fly|Ride"] = 307.88, ["Neon"] = 281.65, ["Neon|Ride"] = 318.73, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1383.65, ["Mega|Ride"] = 1034.14, ["Mega|Fly|Ride"] = 1862.51}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 8.47, ["Fly"] = 32.78, ["Ride"] = 31.5, ["Fly|Ride"] = 64.32, ["Neon"] = 92.26, ["Neon|Ride"] = 81.73, ["Neon|Fly|Ride"] = 173.28, ["Mega"] = 477.56, ["Mega|Ride"] = 223.13, ["Mega|Fly|Ride"] = 396.77}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 32.74, ["Fly"] = 160.28, ["Ride"] = 41.99, ["Fly|Ride"] = 81.38, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 2100, ["Mega|Ride"] = 705.54, ["Mega|Fly|Ride"] = 845.25}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 3.83, ["Fly"] = 47.25, ["Ride"] = 15.51, ["Fly|Ride"] = 39.37, ["Neon"] = 20.98, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 101.06, ["Mega"] = 1732.57, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 290.07}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 4.39, ["Ride"] = 26.24, ["Fly|Ride"] = 50.91, ["Neon"] = 24.92, ["Neon|Fly"] = 247.98, ["Neon|Ride"] = 43.32, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 259.9, ["Mega|Fly"] = 216.59, ["Mega|Ride"] = 170.63, ["Mega|Fly|Ride"] = 508.17}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 40.69, ["Fly"] = 63.05, ["Ride"] = 50.92, ["Fly|Ride"] = 77.26, ["Neon"] = 289.13, ["Neon|Ride"] = 262.92, ["Neon|Fly|Ride"] = 289.13, ["Mega|Fly|Ride"] = 971.25}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1752.19, ["Fly"] = 1968.75, ["Ride"] = 1697.12, ["Fly|Ride"] = 1740.96, ["Neon|Ride"] = 4872.82, ["Neon|Fly|Ride"] = 4016.25, ["Mega|Fly|Ride"] = 11383.32}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 524.11, ["Fly"] = 439.72, ["Ride"] = 426.57, ["Fly|Ride"] = 525, ["Neon|Fly|Ride"] = 2297.81, ["Mega"] = 11811.19, ["Mega|Fly|Ride"] = 7612.5}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 315, ["Ride"] = 341.25, ["Fly|Ride"] = 477.56, ["Neon"] = 1444.53, ["Neon|Ride"] = 1496.25, ["Neon|Fly|Ride"] = 1586.82, ["Mega|Fly|Ride"] = 5914.53}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 42}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 35.77, ["Fly"] = 94.22, ["Ride"] = 41.32, ["Fly|Ride"] = 117.24, ["Neon"] = 185.22, ["Neon|Ride"] = 259.88, ["Neon|Fly|Ride"] = 330.57, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 32485.4, ["Fly"] = 23822.64, ["Ride"] = 22599.35, ["Fly|Ride"] = 17049.38, ["Neon|Fly|Ride"] = 33468.75, ["Mega|Fly|Ride"] = 108055.5}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 129.94, ["Fly"] = 177.19, ["Ride"] = 144.38, ["Fly|Ride"] = 228.38, ["Neon"] = 723.36, ["Neon|Fly"] = 1086.17, ["Neon|Ride"] = 533.7, ["Neon|Fly|Ride"] = 535.5, ["Mega"] = 1914.49, ["Mega|Ride"] = 6456.97, ["Mega|Fly|Ride"] = 1721.51}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 224.74, ["Ride"] = 286.08, ["Fly|Ride"] = 245.82, ["Neon|Ride"] = 1722.82, ["Neon|Fly|Ride"] = 1691.51, ["Mega|Fly|Ride"] = 4331.4}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 95.48, ["Fly"] = 154.52, ["Ride"] = 112.88, ["Fly|Ride"] = 210, ["Neon"] = 2598.85, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 581.94, ["Mega"] = 14438.69, ["Mega|Fly|Ride"] = 2163.55}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 18.36, ["Fly"] = 52.5, ["Ride"] = 29.38, ["Fly|Ride"] = 85.35, ["Neon"] = 108.29, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 275.05, ["Mega|Fly|Ride"] = 722.28}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3937.24, ["Ride"] = 3990, ["Fly|Ride"] = 4252.36, ["Neon|Ride"] = 14293.58, ["Neon|Fly|Ride"] = 14451.68, ["Mega|Fly|Ride"] = 52325.44}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 26.52, ["Fly"] = 48.51, ["Ride"] = 32.66, ["Fly|Ride"] = 52.43, ["Neon|Ride"] = 199.26, ["Neon|Fly|Ride"] = 164.06, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 23.62, ["Fly"] = 91.88, ["Ride"] = 37.79, ["Fly|Ride"] = 94.22, ["Neon|Fly|Ride"] = 243.5, ["Mega"] = 1383.65, ["Mega|Fly|Ride"] = 1169.17}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 808.87, ["Ride"] = 829.5, ["Fly|Ride"] = 853.13, ["Neon"] = 3498.79, ["Neon|Ride"] = 2094.24, ["Neon|Fly|Ride"] = 1903.13, ["Mega|Ride"] = 7687.24, ["Mega|Fly|Ride"] = 5435.58}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 11.82, ["Fly"] = 25.19, ["Ride"] = 22.08, ["Fly|Ride"] = 42, ["Neon|Ride"] = 107.63, ["Neon|Fly|Ride"] = 145.11, ["Mega|Fly|Ride"] = 604.24}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 15.75, ["Ride"] = 29.26, ["Fly|Ride"] = 147.6, ["Neon"] = 101.06, ["Neon|Ride"] = 115.32, ["Neon|Fly|Ride"] = 722.28, ["Mega|Ride"] = 866.3}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 92.15, ["Fly"] = 289.13, ["Ride"] = 96.13, ["Fly|Ride"] = 307.88, ["Neon"] = 576.1, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 540.36, ["Mega|Ride"] = 4069.35, ["Mega|Fly|Ride"] = 2752.29}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 11.81, ["Fly"] = 37.07, ["Ride"] = 31.49, ["Fly|Ride"] = 115.88, ["Neon"] = 29.23, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 137.53, ["Mega"] = 173.25, ["Mega|Fly"] = 289.13, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 4200, ["Fly"] = 5381.2, ["Ride"] = 3893.01, ["Fly|Ride"] = 3854.22, ["Neon"] = 9378.73, ["Neon|Ride"] = 9378.73, ["Neon|Fly|Ride"] = 7350, ["Mega"] = 64970.78, ["Mega|Fly|Ride"] = 35359.91}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 105, ["Fly"] = 210, ["Ride"] = 80.15, ["Fly|Ride"] = 137.53, ["Neon"] = 162.44, ["Neon|Ride"] = 500.07, ["Neon|Fly|Ride"] = 362.77, ["Mega|Ride"] = 1011.4, ["Mega|Fly|Ride"] = 1154.33}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7218.75, ["Ride"] = 8229.64, ["Fly|Ride"] = 6628.13, ["Neon|Fly|Ride"] = 13125, ["Mega|Fly|Ride"] = 56019.98}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 18.88, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 26.25, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 36.84, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 446.24, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 283.73}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 15.89, ["Fly"] = 25.91, ["Ride"] = 27.57, ["Fly|Ride"] = 49.88, ["Neon"] = 42.25, ["Neon|Fly"] = 288.89, ["Neon|Ride"] = 578.26, ["Neon|Fly|Ride"] = 153.57, ["Mega|Ride"] = 1198.99, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 10.5, ["Ride"] = 31.5, ["Fly|Ride"] = 196.88, ["Neon"] = 76.91, ["Neon|Ride"] = 100.73, ["Neon|Fly|Ride"] = 433.15, ["Mega"] = 1011.4, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 477.15}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 29.79, ["Fly"] = 112.27, ["Ride"] = 44.62, ["Fly|Ride"] = 105, ["Neon"] = 178.23, ["Neon|Ride"] = 173.25, ["Mega"] = 2047.5, ["Mega|Ride"] = 986.49, ["Mega|Fly|Ride"] = 1082.86}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 12.7, ["Fly"] = 24.94, ["Ride"] = 19.5, ["Fly|Ride"] = 42, ["Neon|Ride"] = 145.11, ["Neon|Fly|Ride"] = 129.96, ["Mega"] = 2598.85, ["Mega|Fly|Ride"] = 616.88}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 4044.44}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 22.32}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 221.82, ["Fly"] = 307.88, ["Ride"] = 216.59, ["Fly|Ride"] = 437.49, ["Neon|Fly|Ride"] = 1155.41, ["Mega|Fly|Ride"] = 7941.61}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 15.16, ["Fly"] = 97.47, ["Ride"] = 35.77, ["Fly|Ride"] = 141.86, ["Neon"] = 94.22, ["Neon|Ride"] = 140.44, ["Neon|Fly|Ride"] = 228.11, ["Mega"] = 380.63, ["Mega|Ride"] = 480.64, ["Mega|Fly|Ride"] = 491.64}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 10.5}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 6.18, ["Ride"] = 19.67, ["Neon"] = 55.25, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 775.34, ["Mega|Ride"] = 779.67, ["Mega|Fly|Ride"] = 794.82}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2887.5}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 78.68, ["Ride"] = 123.38, ["Fly|Ride"] = 114.79, ["Neon"] = 259.9, ["Neon|Ride"] = 433.15, ["Neon|Fly|Ride"] = 477.56, ["Mega|Fly|Ride"] = 1165.78}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 50.45, ["Ride"] = 77.44, ["Fly|Ride"] = 154.52, ["Neon"] = 205.41, ["Neon|Ride"] = 261.75, ["Neon|Fly|Ride"] = 428.66, ["Mega"] = 925.85, ["Mega|Ride"] = 1076.95, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 189.55, ["Ride"] = 187.69, ["Fly|Ride"] = 246.75, ["Neon"] = 1279.87, ["Neon|Ride"] = 1305.22, ["Neon|Fly|Ride"] = 1727.16, ["Mega|Fly|Ride"] = 3373.08}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 840.26, ["Fly"] = 2598.85, ["Ride"] = 787.48, ["Fly|Ride"] = 853.13, ["Neon"] = 4871.74, ["Neon|Ride"] = 4764.54, ["Neon|Fly|Ride"] = 4288.08, ["Mega|Fly|Ride"] = 18623.89}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 13.99, ["Fly"] = 101.07, ["Ride"] = 32.82, ["Fly|Ride"] = 92.26, ["Neon"] = 99.17, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 208.68, ["Mega"] = 527.36, ["Mega|Ride"] = 578.26, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 386.01, ["Ride"] = 427.74, ["Fly|Ride"] = 433.15, ["Neon|Ride"] = 2165.71, ["Neon|Fly|Ride"] = 2153.88}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 42.25}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 9.19, ["Ride"] = 40.69, ["Fly|Ride"] = 77.26, ["Neon"] = 67.56, ["Neon|Ride"] = 92.26, ["Neon|Fly|Ride"] = 230.62, ["Mega"] = 305.82, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 12.7, ["Fly"] = 340.92, ["Ride"] = 26.54, ["Fly|Ride"] = 72.19, ["Neon"] = 54.15, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 141.74, ["Mega"] = 433.15, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 63.9}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 26.25, ["Ride"] = 28.95, ["Fly|Ride"] = 64.98, ["Neon"] = 158.1, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 254.63, ["Mega|Ride"] = 1225.81, ["Mega|Fly|Ride"] = 1060.13}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 27.15, ["Fly"] = 42.24, ["Ride"] = 30.17, ["Fly|Ride"] = 60.64, ["Neon"] = 236.08, ["Neon|Ride"] = 236.08, ["Neon|Fly|Ride"] = 171.13, ["Mega"] = 938.84, ["Mega|Fly|Ride"] = 690.38}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 5906.25, ["Fly"] = 7350, ["Ride"] = 6562.5, ["Fly|Ride"] = 5491.5, ["Neon|Ride"] = 13427.31, ["Neon|Fly|Ride"] = 11550, ["Mega|Fly|Ride"] = 31500}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 7.86, ["Fly"] = 40.68, ["Ride"] = 23.63, ["Fly|Ride"] = 77.24, ["Neon"] = 45.94, ["Neon|Fly"] = 136.07, ["Neon|Ride"] = 77.26, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 307.88, ["Mega|Ride"] = 465.94, ["Mega|Fly|Ride"] = 430.5}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 20.98}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 216.57, ["Ride"] = 171.94, ["Fly|Ride"] = 281.06, ["Neon"] = 840, ["Neon|Ride"] = 571.13, ["Neon|Fly|Ride"] = 603.75, ["Mega"] = 2238.26, ["Mega|Fly|Ride"] = 1964.3}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 61.69, ["Ride"] = 91.88, ["Fly|Ride"] = 319.46, ["Neon"] = 162.44, ["Neon|Ride"] = 199.5, ["Neon|Fly|Ride"] = 514.37, ["Mega|Ride"] = 1146.75, ["Mega|Fly|Ride"] = 1098.02}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 16.62, ["Fly"] = 70.88, ["Ride"] = 28.93, ["Fly|Ride"] = 61.1, ["Neon|Ride"] = 115.49, ["Neon|Fly|Ride"] = 191.63, ["Mega"] = 872.82, ["Mega|Fly|Ride"] = 733.01}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 2.61, ["Fly"] = 36.21, ["Ride"] = 22.32, ["Fly|Ride"] = 86.63, ["Neon"] = 23.61, ["Neon|Ride"] = 47.2, ["Neon|Fly|Ride"] = 115.37, ["Mega"] = 129.97, ["Mega|Fly"] = 572.18, ["Mega|Ride"] = 198.3, ["Mega|Fly|Ride"] = 259.9}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 11.81, ["Ride"] = 27.88, ["Fly|Ride"] = 92.26, ["Neon"] = 64.98, ["Neon|Fly"] = 123.39, ["Neon|Ride"] = 82.62, ["Neon|Fly|Ride"] = 192.75, ["Mega"] = 433.15, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 561.75}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 15.49, ["Fly"] = 24.67, ["Ride"] = 26.24, ["Fly|Ride"] = 51.08, ["Neon"] = 105.72, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 173.28, ["Neon|Fly|Ride"] = 136.45, ["Mega|Ride"] = 649.73, ["Mega|Fly|Ride"] = 549.03}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 282.19}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 13.01, ["Ride"] = 119.44, ["Neon"] = 77.26, ["Mega"] = 387.96, ["Mega|Ride"] = 578.26, ["Mega|Fly|Ride"] = 937.77}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 194.93, ["Ride"] = 1444.53, ["Fly|Ride"] = 184.5, ["Neon|Ride"] = 613.99, ["Neon|Fly|Ride"] = 1155.41, ["Mega|Fly|Ride"] = 6209.06}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 59.07, ["Fly"] = 146.46, ["Ride"] = 90.96, ["Fly|Ride"] = 190.32, ["Neon"] = 300.57, ["Neon|Ride"] = 405, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1080.7, ["Mega|Ride"] = 937.77, ["Mega|Fly|Ride"] = 1054.25}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 564.38, ["Fly"] = 656.25, ["Ride"] = 630, ["Fly|Ride"] = 588, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 2056.69, ["Mega|Fly|Ride"] = 5244.75}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 164.07, ["Ride"] = 288.06, ["Fly|Ride"] = 208.69, ["Neon"] = 821.89, ["Neon|Ride"] = 754.09, ["Neon|Fly|Ride"] = 735, ["Mega"] = 2887.97, ["Mega|Fly|Ride"] = 2702.03}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 65.63}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 9.19, ["Fly"] = 37.91, ["Ride"] = 25.38, ["Fly|Ride"] = 77.26, ["Neon"] = 99.75, ["Neon|Fly"] = 103.77, ["Neon|Ride"] = 100.33, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 359.63, ["Ride"] = 379.32, ["Fly|Ride"] = 426.57, ["Neon|Ride"] = 1623.2, ["Neon|Fly|Ride"] = 1128.75}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 13.13}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 68.23, ["Fly"] = 281.55, ["Ride"] = 114.19, ["Fly|Ride"] = 236.13, ["Neon"] = 375.35, ["Neon|Fly"] = 578.26, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 511.88, ["Mega"] = 1622.12, ["Mega|Fly|Ride"] = 1489.69}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 232.78, ["Ride"] = 276.94, ["Fly|Ride"] = 291.38, ["Neon"] = 931.26, ["Neon|Ride"] = 1004.07, ["Neon|Fly|Ride"] = 1125.87}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 4.34, ["Fly"] = 36.84, ["Ride"] = 22.32, ["Fly|Ride"] = 58.49, ["Neon"] = 39, ["Neon|Ride"] = 70.88, ["Mega"] = 175.29, ["Mega|Ride"] = 211.58, ["Mega|Fly|Ride"] = 433.48}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 27.57, ["Fly"] = 43.34, ["Ride"] = 28.24, ["Fly|Ride"] = 64.99, ["Neon"] = 145.11, ["Neon|Fly"] = 145.11, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 118.13}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 10.48, ["Fly"] = 39.38, ["Ride"] = 28.88, ["Fly|Ride"] = 85.09, ["Neon"] = 59.07, ["Neon|Ride"] = 82.69, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 258.81, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 516.65}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.89, ["Fly"] = 332.98, ["Ride"] = 38.04, ["Fly|Ride"] = 257.25, ["Neon"] = 18.17, ["Neon|Ride"] = 44.09, ["Neon|Fly|Ride"] = 168.24, ["Mega"] = 97.12, ["Mega|Fly"] = 274.93, ["Mega|Ride"] = 145.11, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 337.53, ["Fly"] = 432.08, ["Ride"] = 289.13, ["Fly|Ride"] = 436.45, ["Neon"] = 1602.63, ["Neon|Ride"] = 1588.55, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 4842.72}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 55.13, ["Fly"] = 1050, ["Ride"] = 105, ["Fly|Ride"] = 229.58, ["Neon"] = 309.75, ["Neon|Ride"] = 420.89, ["Neon|Fly|Ride"] = 393.74, ["Mega"] = 1405.88, ["Mega|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 1160.19}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 77.44, ["Ride"] = 77.26, ["Fly|Ride"] = 393.75, ["Neon"] = 648.64, ["Neon|Ride"] = 336, ["Neon|Fly|Ride"] = 456.75, ["Mega|Ride"] = 1704.42, ["Mega|Fly|Ride"] = 1475.78}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 13.13, ["Ride"] = 58.22, ["Fly|Ride"] = 205.75, ["Neon"] = 477.56, ["Neon|Ride"] = 101.8, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 18.36, ["Ride"] = 31.08, ["Fly|Ride"] = 289.13, ["Neon"] = 72.17, ["Neon|Ride"] = 91.33, ["Neon|Fly|Ride"] = 240.29, ["Mega"] = 311.06, ["Mega|Ride"] = 334.68, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 24.91, ["Ride"] = 18.38, ["Fly|Ride"] = 64.98, ["Neon"] = 13.12, ["Neon|Fly"] = 58.49, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 74.84, ["Mega"] = 85.29, ["Mega|Ride"] = 125.03, ["Mega|Fly|Ride"] = 216.57}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 853.13, ["Fly"] = 1011.4, ["Ride"] = 945, ["Fly|Ride"] = 967.93, ["Neon"] = 2484.06, ["Neon|Ride"] = 2592.36, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 5904.94}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 150.94, ["Fly"] = 307.88, ["Ride"] = 188.16, ["Fly|Ride"] = 216.57, ["Neon"] = 649.73, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 676.44, ["Mega"] = 10828.48, ["Mega|Ride"] = 2675.05, ["Mega|Fly|Ride"] = 2609.69}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 84, ["Fly"] = 154.52, ["Ride"] = 95.82, ["Fly|Ride"] = 122.07, ["Neon|Ride"] = 319.45, ["Neon|Fly|Ride"] = 402.83, ["Mega|Ride"] = 1466.19, ["Mega|Fly|Ride"] = 1227}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 168.94, ["Fly"] = 196.88, ["Ride"] = 169.45, ["Fly|Ride"] = 306.73, ["Neon"] = 743.93, ["Neon|Ride"] = 691.95, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 10828.48, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 24.94, ["Fly"] = 131.25, ["Ride"] = 31.15, ["Fly|Ride"] = 65.63, ["Neon"] = 157.5, ["Neon|Ride"] = 114.48, ["Neon|Fly|Ride"] = 160.28, ["Mega|Ride"] = 615.74, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 262.5, ["Ride"] = 317.62, ["Fly|Ride"] = 570.76, ["Neon"] = 928.99, ["Neon|Ride"] = 1025.47, ["Neon|Fly|Ride"] = 1069.87, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 4009.79}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 120.99, ["Ride"] = 145.69, ["Fly|Ride"] = 145.11, ["Mega|Fly|Ride"] = 3362.24}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1115.63, ["Ride"] = 945, ["Fly|Ride"] = 984.38, ["Neon"] = 13125, ["Neon|Ride"] = 3937.5, ["Neon|Fly|Ride"] = 4084.52, ["Mega"] = 51976.63, ["Mega|Fly|Ride"] = 17037.53}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 14.2, ["Fly"] = 60.37, ["Ride"] = 30.13, ["Fly|Ride"] = 87.65, ["Neon"] = 50.75, ["Neon|Ride"] = 79.54, ["Neon|Fly|Ride"] = 248.33, ["Mega"] = 212.22, ["Mega|Ride"] = 291.37, ["Mega|Fly|Ride"] = 420.93}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 49.26, ["Fly"] = 145.11, ["Ride"] = 69.7, ["Fly|Ride"] = 164.6, ["Neon"] = 154.52, ["Neon|Ride"] = 389.84, ["Neon|Fly|Ride"] = 539.39, ["Mega|Fly|Ride"] = 1286.25}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 79.54, ["Fly"] = 91.88, ["Ride"] = 76.11, ["Fly|Ride"] = 78.75, ["Neon|Fly|Ride"] = 456.74, ["Mega|Fly|Ride"] = 1312.49}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1575, ["Ride"] = 1082.86, ["Fly|Ride"] = 958.13, ["Neon|Ride"] = 4462.5, ["Neon|Fly|Ride"] = 5775, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 408.19, ["Fly"] = 536.02, ["Ride"] = 575.01, ["Fly|Ride"] = 518.7, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 8374.74}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 112.88, ["Ride"] = 131.25, ["Fly|Ride"] = 244.13, ["Neon"] = 578.26, ["Neon|Ride"] = 420, ["Neon|Fly|Ride"] = 525, ["Mega"] = 4331.4, ["Mega|Fly|Ride"] = 1718.49}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 15.75, ["Fly"] = 45.94, ["Ride"] = 21, ["Fly|Ride"] = 60.38, ["Neon"] = 76.15, ["Neon|Ride"] = 70.71, ["Neon|Fly|Ride"] = 148.1, ["Mega"] = 590.63, ["Mega|Ride"] = 606.4, ["Mega|Fly|Ride"] = 621.57}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 26.25, ["Fly"] = 45.94, ["Ride"] = 45.75, ["Fly|Ride"] = 71.79, ["Neon"] = 172.18, ["Neon|Fly"] = 229.58, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 180.08, ["Mega"] = 2077.69, ["Mega|Ride"] = 1299.43, ["Mega|Fly|Ride"] = 851.12}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 1082.82, ["Ride"] = 1099.08, ["Fly|Ride"] = 1241.63, ["Neon|Fly|Ride"] = 3936.19, ["Mega|Fly|Ride"] = 15735.93}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 787.5}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4331.24, ["Ride"] = 5253.94, ["Fly|Ride"] = 4476.5, ["Neon|Ride"] = 31035.46, ["Neon|Fly|Ride"] = 14437.5, ["Mega|Fly|Ride"] = 92403.61}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 138.07, ["Fly"] = 144.37, ["Ride"] = 433.15, ["Fly|Ride"] = 188.43, ["Neon"] = 1731.5, ["Neon|Ride"] = 649.73, ["Neon|Fly|Ride"] = 938.84, ["Mega"] = 6497.1, ["Mega|Ride"] = 3451.04, ["Mega|Fly|Ride"] = 3447.56}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 76.13, ["Fly"] = 145.11, ["Ride"] = 78.43, ["Fly|Ride"] = 336, ["Neon"] = 1154.33, ["Neon|Ride"] = 430.99, ["Neon|Fly|Ride"] = 514.5, ["Mega|Ride"] = 1559.32, ["Mega|Fly|Ride"] = 1572.31}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 8.61, ["Fly"] = 131.25, ["Ride"] = 28.65, ["Fly|Ride"] = 77.98, ["Neon"] = 54.15, ["Neon|Fly"] = 95.3, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 336, ["Mega|Ride"] = 449.39, ["Mega|Fly|Ride"] = 570.94}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 18.46, ["Fly"] = 32.82, ["Ride"] = 26.25, ["Fly|Ride"] = 57.75, ["Neon|Ride"] = 152.21, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 1312.5, ["Mega|Fly|Ride"] = 665.54}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 15, ["Fly"] = 145.11, ["Ride"] = 31.5, ["Fly|Ride"] = 68.23, ["Neon"] = 145.11, ["Neon|Ride"] = 84.71, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 908.6, ["Mega|Ride"] = 2536.68, ["Mega|Fly|Ride"] = 747.17}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.93, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 58.99, ["Neon"] = 24.31, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 38.26, ["Neon|Fly|Ride"] = 105, ["Mega"] = 301.88, ["Mega|Ride"] = 400.67, ["Mega|Fly|Ride"] = 419.07}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 24.68, ["Ride"] = 58.49, ["Fly|Ride"] = 154.51, ["Neon"] = 177.19, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 577.5, ["Mega|Ride"] = 528.94}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 242.82, ["Fly"] = 319.46, ["Ride"] = 201.74, ["Fly|Ride"] = 341.25, ["Neon"] = 736.36, ["Neon|Ride"] = 656.24, ["Neon|Fly|Ride"] = 690.37, ["Mega"] = 3248.56, ["Mega|Ride"] = 3611.3, ["Mega|Fly|Ride"] = 2642.16}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Ride"] = 14.43, ["Fly|Ride"] = 44.63, ["Neon"] = 12.99, ["Neon|Fly"] = 94.22, ["Neon|Ride"] = 24.92, ["Neon|Fly|Ride"] = 59.01, ["Mega"] = 194.93, ["Mega|Ride"] = 193.85, ["Mega|Fly|Ride"] = 230.62}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 34.13, ["Fly"] = 128.61, ["Ride"] = 65.58, ["Fly|Ride"] = 120.75, ["Neon"] = 165.27, ["Neon|Fly"] = 433.15, ["Neon|Ride"] = 199.5, ["Neon|Fly|Ride"] = 280.41, ["Mega"] = 577.49, ["Mega|Ride"] = 560.44, ["Mega|Fly|Ride"] = 589.32}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 905.63, ["Ride"] = 977.55, ["Fly|Ride"] = 967.93, ["Neon|Ride"] = 1968.75, ["Neon|Fly|Ride"] = 1603.88, ["Mega|Fly|Ride"] = 3806.25}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 49.83, ["Fly"] = 107.62, ["Ride"] = 45.71, ["Fly|Ride"] = 90.56, ["Neon"] = 211.17, ["Neon|Ride"] = 188.43, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 1427.21}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 236.25, ["Ride"] = 328.13, ["Fly|Ride"] = 341.3, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 988.31, ["Mega|Fly|Ride"] = 4204.83}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 94.5, ["Fly"] = 115.6, ["Ride"] = 98.44, ["Fly|Ride"] = 128.04, ["Neon|Fly"] = 578.26, ["Neon|Ride"] = 463.47, ["Neon|Fly|Ride"] = 459.38, ["Mega|Fly|Ride"] = 2155.02}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 578.26, ["Ride"] = 609.71, ["Fly|Ride"] = 682.5, ["Neon|Fly|Ride"] = 2122.05, ["Mega|Fly|Ride"] = 7297.48}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 14.44, ["Fly"] = 115.88, ["Ride"] = 39.38, ["Fly|Ride"] = 72.56, ["Neon"] = 73.5, ["Neon|Fly"] = 186.26, ["Neon|Ride"] = 107.1, ["Neon|Fly|Ride"] = 210.09, ["Mega"] = 525, ["Mega|Ride"] = 565.78, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3675, ["Fly"] = 3939.31, ["Ride"] = 4200, ["Fly|Ride"] = 3253.95, ["Neon"] = 13836.34, ["Neon|Fly|Ride"] = 6729.19, ["Mega|Fly|Ride"] = 23371.69}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 62.99, ["Fly"] = 129.94, ["Ride"] = 69.32, ["Fly|Ride"] = 116.82, ["Neon"] = 324.87, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 417.04, ["Mega"] = 2165.71, ["Mega|Fly|Ride"] = 1255.01}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.07, ["Fly|Ride"] = 65.63, ["Neon"] = 10.5, ["Neon|Fly"] = 50.8, ["Neon|Ride"] = 31.12, ["Neon|Fly|Ride"] = 86.65, ["Mega"] = 97.11, ["Mega|Fly"] = 451.5, ["Mega|Ride"] = 129.96, ["Mega|Fly|Ride"] = 169.67}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.63, ["Ride"] = 18.26, ["Fly|Ride"] = 60.65, ["Neon"] = 14.43, ["Neon|Ride"] = 43.34, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 186.42, ["Mega|Ride"] = 147, ["Mega|Fly|Ride"] = 426.57}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 45.92, ["Fly"] = 63.9, ["Ride"] = 58.49, ["Fly|Ride"] = 63, ["Neon|Ride"] = 722.28, ["Neon|Fly|Ride"] = 210, ["Mega|Fly|Ride"] = 1230.3}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 636.57, ["Ride"] = 682.5, ["Fly|Ride"] = 866.3, ["Neon"] = 3608.06, ["Neon|Ride"] = 4500.33, ["Neon|Fly|Ride"] = 3412.5, ["Mega"] = 12559.96, ["Mega|Fly|Ride"] = 12763.52}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3084.38, ["Ride"] = 3150, ["Fly|Ride"] = 3077.82}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 17.22, ["Fly"] = 38.96, ["Ride"] = 22.32, ["Fly|Ride"] = 45.94, ["Neon|Ride"] = 90.46, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 2598.85, ["Mega|Ride"] = 2020.12, ["Mega|Fly|Ride"] = 643.22}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 7.61, ["Fly"] = 31.79, ["Ride"] = 23.63, ["Fly|Ride"] = 67.91, ["Neon"] = 72.19, ["Neon|Fly"] = 141.87, ["Neon|Ride"] = 71.51, ["Neon|Fly|Ride"] = 128.63, ["Mega"] = 456.54, ["Mega|Ride"] = 419.07, ["Mega|Fly|Ride"] = 406.65}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 45.93, ["Fly"] = 260.01, ["Ride"] = 44.56, ["Fly|Ride"] = 77.69, ["Neon|Ride"] = 246.75, ["Neon|Fly|Ride"] = 308.44, ["Mega|Fly|Ride"] = 945}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 218.66, ["Fly"] = 229.69, ["Ride"] = 210, ["Fly|Ride"] = 322.7, ["Neon|Ride"] = 836.07, ["Neon|Fly|Ride"] = 1005.27, ["Mega"] = 10828.48, ["Mega|Fly|Ride"] = 2887.5}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.83, ["Ride"] = 32.82, ["Fly|Ride"] = 154.52, ["Neon"] = 14.16, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 52.45, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 110.59, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 131.45, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 122.07, ["Fly"] = 567, ["Ride"] = 149.63, ["Fly|Ride"] = 226.72, ["Neon|Fly"] = 722.28, ["Neon|Ride"] = 557.82, ["Neon|Fly|Ride"] = 736.36, ["Mega|Ride"] = 2295.65, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.1, ["Fly"] = 25.38, ["Ride"] = 17.14, ["Fly|Ride"] = 43.32, ["Neon"] = 13.11, ["Neon|Fly"] = 54.15, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 105, ["Mega"] = 249.38, ["Mega|Ride"] = 252, ["Mega|Fly|Ride"] = 329.2}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 249.38, ["Fly"] = 285.03, ["Ride"] = 243.45, ["Fly|Ride"] = 221.82, ["Neon"] = 1538.16, ["Neon|Ride"] = 2460.59, ["Neon|Fly|Ride"] = 1050, ["Mega"] = 10828.48, ["Mega|Fly|Ride"] = 4458.78}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 10.84, ["Fly"] = 52.5, ["Ride"] = 23.63, ["Fly|Ride"] = 72.57, ["Neon"] = 86.08, ["Neon|Fly"] = 115.88, ["Neon|Ride"] = 108.3, ["Neon|Fly|Ride"] = 144.79, ["Mega|Ride"] = 606.4, ["Mega|Fly|Ride"] = 524.72}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 2.1, ["Ride"] = 23.62, ["Neon"] = 13.13, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 108.3, ["Mega"] = 87.94, ["Mega|Fly"] = 433.15, ["Mega|Ride"] = 119.33, ["Mega|Fly|Ride"] = 204.84}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.84, ["Mega"] = 20.94}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 40.53, ["Fly|Ride"] = 103.69, ["Neon"] = 6.48, ["Neon|Ride"] = 50.91, ["Neon|Fly|Ride"] = 214.31, ["Mega"] = 59.07, ["Mega|Fly"] = 116.82, ["Mega|Ride"] = 84.69, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 75.47, ["Fly"] = 525, ["Ride"] = 103.69, ["Fly|Ride"] = 170.66, ["Neon"] = 343.88, ["Neon|Ride"] = 295.32, ["Neon|Fly|Ride"] = 349.86, ["Mega|Fly|Ride"] = 1168.13}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 26.23, ["Ride"] = 16.94, ["Fly|Ride"] = 131.25, ["Neon"] = 46.19, ["Neon|Ride"] = 26.23, ["Neon|Fly|Ride"] = 65.62, ["Mega"] = 141.06, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 8.23, ["Neon"] = 76.11, ["Neon|Fly"] = 138.37, ["Neon|Ride"] = 278.6, ["Mega"] = 540.36, ["Mega|Ride"] = 404.43, ["Mega|Fly|Ride"] = 519.78}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Mega"] = 13.11, ["Mega|Ride"] = 41.03, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 18.69, ["Ride"] = 11.8, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 15.43, ["Neon|Fly|Ride"] = 67.45, ["Mega"] = 9.14, ["Mega|Fly"] = 43.34, ["Mega|Ride"] = 19.67, ["Mega|Fly|Ride"] = 59.01}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 13.64, ["Fly|Ride"] = 39.64, ["Neon"] = 2.1, ["Neon|Fly"] = 39, ["Neon|Ride"] = 16.54, ["Neon|Fly|Ride"] = 58.93, ["Mega"] = 36.84, ["Mega|Ride"] = 60.82, ["Mega|Fly|Ride"] = 104.98}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 97.47, ["Mega"] = 13.12, ["Mega|Ride"] = 81.85}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.63, ["Fly"] = 28.53, ["Ride"] = 31.24, ["Fly|Ride"] = 43.65, ["Neon"] = 3.93, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 23.07, ["Neon|Fly|Ride"] = 77.26, ["Mega"] = 26.25, ["Mega|Fly"] = 152.21, ["Mega|Ride"] = 50.87, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 12.57, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 29.17, ["Ride"] = 18.35, ["Fly|Ride"] = 73.65, ["Neon"] = 6.55, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 90.23, ["Mega"] = 57.23, ["Mega|Fly"] = 115.88, ["Mega|Ride"] = 65.6, ["Mega|Fly|Ride"] = 183.84}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Ride"] = 26.54, ["Fly|Ride"] = 84.48, ["Neon"] = 2.1, ["Neon|Ride"] = 102.89, ["Neon|Fly|Ride"] = 318.33, ["Mega"] = 10.5, ["Mega|Ride"] = 48.75}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 140.44, ["Fly|Ride"] = 139.22, ["Neon"] = 14.44, ["Neon|Ride"] = 23.07, ["Mega"] = 262.5, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 517.79}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 30.19}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 21.68, ["Neon"] = 3.59, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 32.8, ["Mega"] = 19.3, ["Mega|Ride"] = 89.25, ["Mega|Fly|Ride"] = 145.11}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 29.26, ["Ride"] = 15.75, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 25.23, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 33, ["Mega"] = 9.74, ["Mega|Ride"] = 19.09, ["Mega|Fly|Ride"] = 59.89}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 3.89, ["Fly"] = 72.19, ["Ride"] = 217.88, ["Neon"] = 65.62}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 44.63, ["Neon"] = 3.93, ["Neon|Ride"] = 41.16, ["Neon|Fly|Ride"] = 67.14, ["Mega"] = 19.69, ["Mega|Fly"] = 67.14, ["Mega|Ride"] = 49.59, ["Mega|Fly|Ride"] = 162.1}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 2.63, ["Ride"] = 59.07, ["Neon"] = 15.73, ["Mega"] = 72.51, ["Mega|Ride"] = 231.74, ["Mega|Fly|Ride"] = 228.15}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 19.67, ["Ride"] = 20.08, ["Fly|Ride"] = 197.1, ["Neon"] = 17.07, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 107.84, ["Mega"] = 166.78, ["Mega|Fly|Ride"] = 433.15}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 12.47, ["Ride"] = 24.83, ["Fly|Ride"] = 50.91, ["Neon"] = 2.1, ["Neon|Fly"] = 15.75, ["Neon|Ride"] = 13.01, ["Neon|Fly|Ride"] = 31.5, ["Mega"] = 9.17, ["Mega|Fly"] = 29.26, ["Mega|Ride"] = 21, ["Mega|Fly|Ride"] = 51.19}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 21.19, ["Ride"] = 27.53, ["Fly|Ride"] = 50.06, ["Neon"] = 23.63, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 141.75, ["Mega|Ride"] = 289.13, ["Mega|Fly|Ride"] = 332.07}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 13.11, ["Fly|Ride"] = 154.52, ["Neon"] = 65.55, ["Neon|Ride"] = 307.88, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 304.49, ["Mega|Ride"] = 433.15, ["Mega|Fly|Ride"] = 698.92}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 16.26, ["Ride"] = 15.25, ["Neon"] = 2.1, ["Neon|Fly"] = 29.25, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 50.32, ["Mega"] = 23.08, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 129.97}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Neon"] = 11.54, ["Neon|Ride"] = 65.63, ["Mega"] = 39.37, ["Mega|Fly"] = 122.24, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 307.88}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 5.25, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 27.57, ["Mega|Ride"] = 43.34, ["Mega|Fly|Ride"] = 169.41}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Ride"] = 19.67, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 52.48, ["Mega"] = 11.8, ["Mega|Ride"] = 24.94, ["Mega|Fly|Ride"] = 100.74}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 29.26, ["Ride"] = 15.44, ["Fly|Ride"] = 58.98, ["Neon"] = 6.57, ["Neon|Ride"] = 24.66, ["Mega"] = 72.56, ["Mega|Ride"] = 78.75}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Ride"] = 24.5, ["Neon"] = 3.93, ["Mega"] = 34.57, ["Mega|Ride"] = 95.31, ["Mega|Fly|Ride"] = 194.93}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 23.83, ["Ride"] = 17.31, ["Fly|Ride"] = 34.37, ["Neon"] = 13.13, ["Neon|Fly"] = 69.3, ["Neon|Ride"] = 24.47, ["Neon|Fly|Ride"] = 89.03, ["Mega"] = 115.48, ["Mega|Ride"] = 145.11, ["Mega|Fly|Ride"] = 238.86}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.63, ["Ride"] = 48.51, ["Neon|Ride"] = 289.13, ["Mega"] = 194.93, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 1191.15}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Fly"] = 31.5, ["Ride"] = 17.03, ["Fly|Ride"] = 38.21, ["Neon"] = 7.82, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 22.23, ["Mega"] = 315, ["Mega|Fly|Ride"] = 199.66}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 3.94, ["Fly"] = 27.54, ["Ride"] = 18.35, ["Fly|Ride"] = 32.82, ["Neon"] = 15.37, ["Neon|Fly"] = 31.5, ["Neon|Ride"] = 27.88, ["Neon|Fly|Ride"] = 77.64, ["Mega"] = 136.5, ["Mega|Ride"] = 183.68, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 3.94, ["Ride"] = 262499.99, ["Neon"] = 41.79, ["Neon|Ride"] = 154.52, ["Mega"] = 215.5, ["Mega|Ride"] = 433.15}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 11.8, ["Neon"] = 291.03, ["Neon|Ride"] = 289.13}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Neon"] = 62.28, ["Neon|Ride"] = 94.5, ["Mega"] = 283.5, ["Mega|Ride"] = 283.71}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 4.96, ["Ride"] = 32.81, ["Neon"] = 61.74, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 291.38, ["Mega|Ride"] = 368.6, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Neon"] = 3.92, ["Mega"] = 15.74, ["Mega|Ride"] = 63, ["Mega|Fly|Ride"] = 312.21}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 60.79}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 2.1, ["Fly"] = 29.26, ["Ride"] = 19.03, ["Fly|Ride"] = 48.57, ["Neon"] = 40.69, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 37.91, ["Neon|Fly|Ride"] = 96.5, ["Mega"] = 236.25, ["Mega|Ride"] = 259.9, ["Mega|Fly|Ride"] = 257.25}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 61.37, ["Neon"] = 3.94, ["Neon|Ride"] = 20.35, ["Neon|Fly|Ride"] = 63, ["Mega"] = 34.12, ["Mega|Ride"] = 49.88, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Ride"] = 110.48, ["Fly|Ride"] = 108.3, ["Neon"] = 6.56, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 30.85, ["Mega|Ride"] = 55.06, ["Mega|Fly|Ride"] = 289.13}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.83, ["Ride"] = 27.4, ["Fly|Ride"] = 62.28, ["Neon"] = 15.75, ["Neon|Ride"] = 28.64, ["Mega"] = 83.77, ["Mega|Fly|Ride"] = 250.22}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 4.85, ["Ride"] = 32.75, ["Neon"] = 40.69, ["Neon|Ride"] = 866.3, ["Mega"] = 145.11, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 674.63}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 30.81, ["Neon"] = 2.1, ["Neon|Fly"] = 31.5, ["Neon|Ride"] = 39.38, ["Mega"] = 13.71, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 122.19}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 20.74, ["Ride"] = 16.25, ["Fly|Ride"] = 72.57, ["Neon"] = 3.14, ["Neon|Fly"] = 38.58, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 77.98, ["Mega"] = 30.17, ["Mega|Fly"] = 151.61, ["Mega|Ride"] = 45.92, ["Mega|Fly|Ride"] = 113.77}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 17.19, ["Ride"] = 20.97, ["Fly|Ride"] = 45.93, ["Neon"] = 5.24, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 18.27, ["Neon|Fly|Ride"] = 61.61, ["Mega"] = 63, ["Mega|Ride"] = 114.53, ["Mega|Fly|Ride"] = 106.14}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Ride"] = 66.92, ["Fly|Ride"] = 74.82, ["Neon"] = 2.63, ["Neon|Ride"] = 51.99, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 21, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 115.43}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.91, ["Neon|Fly"] = 118.13, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 18.38, ["Mega|Fly"] = 99.75, ["Mega|Ride"] = 52.38, ["Mega|Fly|Ride"] = 145.11}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 24.43, ["Neon"] = 3.94, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.83, ["Neon|Fly|Ride"] = 374.06, ["Mega"] = 20.11, ["Mega|Fly"] = 84, ["Mega|Ride"] = 31.49, ["Mega|Fly|Ride"] = 97.12}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 18.38, ["Mega|Ride"] = 112.88}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.1, ["Ride"] = 115.88, ["Neon"] = 3.84, ["Neon|Fly"] = 145.11, ["Neon|Ride"] = 93.19, ["Neon|Fly|Ride"] = 420, ["Mega"] = 19.28, ["Mega|Ride"] = 93.4}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17295.42, ["Ride"] = 16.16, ["Fly|Ride"] = 39.35, ["Neon"] = 3.86, ["Neon|Fly"] = 26, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 36.71, ["Mega|Ride"] = 62.83, ["Mega|Fly|Ride"] = 99.47}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 10.47, ["Ride"] = 53.05, ["Neon"] = 103.35, ["Neon|Ride"] = 145.11, ["Mega"] = 576.1, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 561.1}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 3.94, ["Ride"] = 30.19, ["Fly|Ride"] = 196.88, ["Neon"] = 57.75, ["Mega"] = 286.08}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 2.47, ["Fly|Ride"] = 422.03, ["Neon"] = 51.99, ["Neon|Ride"] = 44.62, ["Mega"] = 150.94, ["Mega|Ride"] = 145.11, ["Mega|Fly|Ride"] = 182.2}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 11.74, ["Fly|Ride"] = 24.94, ["Neon"] = 2.1, ["Neon|Fly"] = 16.26, ["Neon|Ride"] = 12.96, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 10.5, ["Mega|Fly"] = 22.31, ["Mega|Ride"] = 26, ["Mega|Fly|Ride"] = 65.63}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 3.93, ["Neon"] = 21.61, ["Neon|Fly"] = 145.11, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 65.63, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 216.59}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 32.5, ["Neon|Fly|Ride"] = 78.61, ["Mega"] = 9.14, ["Mega|Ride"] = 45.89, ["Mega|Fly|Ride"] = 198.85}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 56.33, ["Neon"] = 2.63, ["Neon|Fly"] = 42, ["Mega"] = 10.74, ["Mega|Ride"] = 105}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 49.88, ["Neon"] = 8.54, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 108.4, ["Mega"] = 95.82, ["Mega|Ride"] = 98.56, ["Mega|Fly|Ride"] = 258.3}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 175.88, ["Ride"] = 245.82, ["Fly|Ride"] = 393.75, ["Neon"] = 1155.41, ["Neon|Ride"] = 1155.41, ["Neon|Fly|Ride"] = 939.32, ["Mega"] = 8662.79, ["Mega|Fly|Ride"] = 3350.33}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 154.52, ["Neon"] = 9.18, ["Neon|Ride"] = 47.25, ["Mega"] = 91.87, ["Mega|Fly|Ride"] = 393.37}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 3.93, ["Fly"] = 103.68, ["Ride"] = 36.75, ["Neon"] = 16.26, ["Neon|Ride"] = 143.07, ["Neon|Fly|Ride"] = 257.25, ["Mega"] = 229.58, ["Mega|Ride"] = 410.37, ["Mega|Fly|Ride"] = 415.09}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 14.44, ["Fly|Ride"] = 42.82, ["Neon"] = 6.57, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 28.17, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 49.88, ["Mega|Ride"] = 72.57, ["Mega|Fly|Ride"] = 125.63}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 36.84, ["Ride"] = 22.32, ["Fly|Ride"] = 125.63, ["Neon"] = 8.54, ["Neon|Fly"] = 43.34, ["Neon|Ride"] = 103.52, ["Mega"] = 289.13, ["Mega|Ride"] = 289.13}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 3.82, ["Fly"] = 26.24, ["Ride"] = 16.68, ["Fly|Ride"] = 32.82, ["Neon"] = 24.94, ["Neon|Ride"] = 82.31, ["Neon|Fly|Ride"] = 92.53, ["Mega"] = 144.38, ["Mega|Ride"] = 261.92, ["Mega|Fly|Ride"] = 284.8}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 9.19, ["Ride"] = 29.26, ["Fly|Ride"] = 246.75, ["Neon"] = 52.5, ["Neon|Ride"] = 29.26, ["Neon|Fly|Ride"] = 643.22, ["Mega"] = 232.32, ["Mega|Ride"] = 231.74, ["Mega|Fly|Ride"] = 366.45}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.1, ["Fly"] = 18.35, ["Ride"] = 16.26, ["Fly|Ride"] = 39.73, ["Neon"] = 36.75, ["Neon|Fly"] = 23.83, ["Neon|Ride"] = 22.3, ["Neon|Fly|Ride"] = 62.98, ["Mega"] = 233.63, ["Mega|Ride"] = 124.73, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 65.63, ["Fly"] = 101.85, ["Ride"] = 95.29, ["Fly|Ride"] = 129.94, ["Neon"] = 315, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 304.77, ["Neon|Fly|Ride"] = 315, ["Mega|Ride"] = 1429.52, ["Mega|Fly|Ride"] = 1438.03}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 248.52, ["Fly"] = 385.13, ["Ride"] = 283.5, ["Fly|Ride"] = 312.38, ["Neon"] = 866.3, ["Neon|Ride"] = 1090.44, ["Neon|Fly|Ride"] = 1003.82, ["Mega"] = 10828.48, ["Mega|Fly|Ride"] = 3997.55}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 74.69, ["Fly"] = 84, ["Ride"] = 81.77, ["Fly|Ride"] = 108.31, ["Neon"] = 367.5, ["Neon|Ride"] = 413.66, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1678.69}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 2.47, ["Ride"] = 21, ["Fly|Ride"] = 99.53, ["Neon"] = 19.58, ["Neon|Ride"] = 67.14, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 128.07, ["Mega|Ride"] = 158.1, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 10.37, ["Ride"] = 27.68, ["Fly|Ride"] = 136.55, ["Neon"] = 39.38, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 129.08, ["Mega"] = 300.66, ["Mega|Ride"] = 311.19, ["Mega|Fly|Ride"] = 452.64}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 30.55, ["Ride"] = 14.44, ["Fly|Ride"] = 43.32, ["Neon"] = 3.83, ["Neon|Ride"] = 21.68, ["Neon|Fly|Ride"] = 51.99, ["Mega"] = 49.83, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 128.87, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.76, ["Fly"] = 42, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon"] = 28.88, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 138.37, ["Mega"] = 288.06, ["Mega|Ride"] = 1194.56, ["Mega|Fly|Ride"] = 236.02}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 12.7, ["Ride"] = 16.25, ["Fly|Ride"] = 41.99, ["Neon"] = 15.75, ["Neon|Fly"] = 67.14, ["Neon|Ride"] = 28.51, ["Neon|Fly|Ride"] = 91.49, ["Mega"] = 124.69, ["Mega|Ride"] = 115.27, ["Mega|Fly|Ride"] = 262.06}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 2.1, ["Ride"] = 20.58, ["Fly|Ride"] = 328.13, ["Neon"] = 31.15, ["Neon|Ride"] = 91.88, ["Mega"] = 262.56, ["Mega|Fly|Ride"] = 324.87}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 29.26, ["Ride"] = 15.73, ["Neon"] = 2.1, ["Neon|Ride"] = 16.26, ["Neon|Fly|Ride"] = 78.73, ["Mega"] = 11.59, ["Mega|Ride"] = 28.17, ["Mega|Fly|Ride"] = 81.38}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 3.26, ["Fly"] = 23.63, ["Ride"] = 15.78, ["Fly|Ride"] = 51.99, ["Neon"] = 12.63, ["Neon|Fly"] = 72.57, ["Neon|Ride"] = 30.64, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 103.69, ["Mega|Ride"] = 141.88, ["Mega|Fly|Ride"] = 173.25}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 28.61, ["Ride"] = 17.33, ["Fly|Ride"] = 91.88, ["Neon"] = 19.51, ["Neon|Ride"] = 58.49, ["Neon|Fly|Ride"] = 115.88, ["Mega"] = 108.3, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 107.49, ["Ride"] = 157.13, ["Fly|Ride"] = 210, ["Neon"] = 563.09, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 441, ["Neon|Fly|Ride"] = 523.68, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 13.13, ["Ride"] = 86.65, ["Neon"] = 47.65, ["Neon|Ride"] = 58.49, ["Neon|Fly|Ride"] = 909.61, ["Mega"] = 230.62, ["Mega|Ride"] = 444.94, ["Mega|Fly|Ride"] = 415.83}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.91, ["Fly|Ride"] = 69.64, ["Neon"] = 65.63, ["Neon|Fly"] = 154.52, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 106.3, ["Mega"] = 244.39, ["Mega|Ride"] = 210.09, ["Mega|Fly|Ride"] = 408.18}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 18.93, ["Ride"] = 104.42, ["Fly|Ride"] = 205.41, ["Neon"] = 80.15, ["Neon|Ride"] = 86.65, ["Neon|Fly|Ride"] = 289.13, ["Mega"] = 409.73, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 382.44}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 2.63}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 62.28, ["Neon|Fly|Ride"] = 615.54, ["Mega"] = 275.63, ["Mega|Ride"] = 866.3, ["Mega|Fly|Ride"] = 749.47}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 45.94, ["Fly"] = 32.82, ["Ride"] = 32.29, ["Fly|Ride"] = 44.91, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 186.81, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 2165.71, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 17.34, ["Neon"] = 2.1, ["Neon|Ride"] = 30.18, ["Neon|Fly|Ride"] = 112.07, ["Mega"] = 24.92, ["Mega|Fly"] = 246.91, ["Mega|Ride"] = 71.79, ["Mega|Fly|Ride"] = 153.67}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 5.25, ["Fly"] = 39.38, ["Ride"] = 39.38, ["Neon"] = 31.15, ["Neon|Fly|Ride"] = 216.78, ["Mega"] = 276.29, ["Mega|Fly"] = 385.13, ["Mega|Fly|Ride"] = 229.58}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 28.6, ["Ride"] = 16.56, ["Fly|Ride"] = 50.91, ["Neon"] = 13.13, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 63, ["Mega"] = 114.79, ["Mega|Ride"] = 116.81, ["Mega|Fly|Ride"] = 231.73}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Fly|Ride"] = 128.87, ["Neon"] = 3.89, ["Neon|Ride"] = 23.94, ["Neon|Fly|Ride"] = 86.65, ["Mega"] = 27.56, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 24.66, ["Ride"] = 72.51, ["Neon"] = 41.16, ["Neon|Fly"] = 289.13, ["Neon|Ride"] = 225.75, ["Mega"] = 679.88, ["Mega|Ride"] = 729.74, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.56, ["Fly"] = 65.63, ["Ride"] = 31.5, ["Fly|Ride"] = 170.62, ["Neon"] = 99.64, ["Mega"] = 207.38, ["Mega|Ride"] = 198.02, ["Mega|Fly|Ride"] = 970.78}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.63, ["Fly"] = 32.8, ["Ride"] = 18.38, ["Fly|Ride"] = 43.34, ["Neon"] = 14.42, ["Neon|Fly"] = 63.9, ["Neon|Ride"] = 31.15, ["Neon|Fly|Ride"] = 82.26, ["Mega"] = 196.67, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 68.25, ["Fly"] = 433.13, ["Ride"] = 143.59, ["Neon"] = 18316.2, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1742.48}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 9.18, ["Ride"] = 30.19, ["Fly|Ride"] = 65.63, ["Neon"] = 59.07, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 131.14, ["Mega"] = 323.95, ["Mega|Ride"] = 287.43, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 93.14, ["Ride"] = 95.06, ["Fly|Ride"] = 190.15, ["Neon"] = 196.88, ["Neon|Ride"] = 225.75, ["Neon|Fly|Ride"] = 397.46, ["Mega"] = 922.35, ["Mega|Ride"] = 915.47, ["Mega|Fly|Ride"] = 935.65}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 18.46, ["Ride"] = 54.58, ["Fly|Ride"] = 90.57, ["Neon"] = 105, ["Neon|Ride"] = 153.79, ["Neon|Fly|Ride"] = 239.32, ["Mega"] = 500.43, ["Mega|Ride"] = 374.07, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 15.75, ["Fly"] = 29.26, ["Ride"] = 31.15, ["Neon|Ride"] = 62.25, ["Neon|Fly|Ride"] = 211.8, ["Mega|Ride"] = 541.44, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 14.18, ["Ride"] = 47.64, ["Fly|Ride"] = 139.13, ["Neon"] = 80.15, ["Neon|Ride"] = 123.39, ["Neon|Fly|Ride"] = 275.05, ["Mega"] = 290, ["Mega|Ride"] = 260.08, ["Mega|Fly|Ride"] = 433.15}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 9.17, ["Ride"] = 38.88, ["Neon"] = 62.15, ["Neon|Fly"] = 115.88, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 77.44, ["Mega"] = 227.07, ["Mega|Ride"] = 340.16, ["Mega|Fly|Ride"] = 373.05}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 55.13, ["Ride"] = 33.89, ["Neon"] = 2.1, ["Neon|Fly"] = 29.26, ["Neon|Ride"] = 45.71, ["Mega"] = 11.82, ["Mega|Ride"] = 55.13, ["Mega|Fly|Ride"] = 722.28}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 7.88, ["Ride"] = 209.99, ["Neon"] = 15.73, ["Neon|Ride"] = 78.75, ["Mega"] = 85.32, ["Mega|Ride"] = 194.93, ["Mega|Fly|Ride"] = 216.59}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 3.94, ["Neon"] = 26.21, ["Neon|Ride"] = 58.49, ["Mega"] = 336, ["Mega|Fly|Ride"] = 392.7}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 3.94, ["Ride"] = 58.49, ["Neon"] = 17.07, ["Neon|Ride"] = 78.72, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 90.83, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 500.73}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 590.05, ["Ride"] = 640.55, ["Fly|Ride"] = 766.19, ["Neon"] = 1852.76, ["Neon|Ride"] = 1435.04, ["Neon|Fly|Ride"] = 1806, ["Mega|Fly|Ride"] = 5878.95}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 8.56, ["Fly"] = 58.49, ["Ride"] = 20.97, ["Fly|Ride"] = 71.51, ["Neon"] = 26.14, ["Neon|Ride"] = 81.48, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 219.63, ["Mega|Ride"] = 200.65}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 10.37, ["Fly"] = 70.88, ["Ride"] = 24.44, ["Fly|Ride"] = 70.76, ["Neon"] = 40.66, ["Neon|Fly"] = 315, ["Neon|Ride"] = 79.36, ["Neon|Fly|Ride"] = 78.73, ["Mega"] = 261.75, ["Mega|Ride"] = 254.26, ["Mega|Fly|Ride"] = 329.28}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.59, ["Ride"] = 36.38, ["Fly|Ride"] = 324.87, ["Neon"] = 21.68, ["Mega"] = 289.13, ["Mega|Ride"] = 319.46, ["Mega|Fly|Ride"] = 457.42}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 32.5, ["Ride"] = 29.26, ["Fly|Ride"] = 65.63, ["Neon"] = 7.74, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 105, ["Mega"] = 55.12, ["Mega|Fly"] = 169.32, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.51, ["Neon"] = 2.1, ["Neon|Ride"] = 26, ["Mega"] = 15.75, ["Mega|Ride"] = 81.22, ["Mega|Fly|Ride"] = 239.57}},
    ["rbxassetid://3261465951"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 7.07, ["Fly|Ride"] = 58.49, ["Neon"] = 87.87, ["Neon|Ride"] = 66.93, ["Neon|Fly|Ride"] = 214.48, ["Mega"] = 279.39, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 948.1}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 6.46, ["Neon|Ride"] = 64.99, ["Mega"] = 40.69, ["Mega|Ride"] = 141.85, ["Mega|Fly|Ride"] = 356.35}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.31, ["Ride"] = 17.31, ["Fly|Ride"] = 262.49, ["Neon"] = 10.71, ["Neon|Fly"] = 42, ["Neon|Ride"] = 45.5, ["Neon|Fly|Ride"] = 194.99, ["Mega"] = 78.73, ["Mega|Ride"] = 122.38, ["Mega|Fly|Ride"] = 206.84}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 529.55, ["Ride"] = 581.44, ["Fly|Ride"] = 815.2, ["Neon"] = 2421.38, ["Neon|Ride"] = 1207.49, ["Neon|Fly|Ride"] = 1588.55, ["Mega|Fly|Ride"] = 6786.21}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 10.84, ["Fly"] = 196.88, ["Ride"] = 72.08, ["Neon"] = 41.53, ["Neon|Ride"] = 129.96, ["Mega"] = 211.32, ["Mega|Fly|Ride"] = 433.15}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 24.92, ["Neon"] = 4.34, ["Neon|Ride"] = 43.34, ["Neon|Fly|Ride"] = 115.88, ["Mega"] = 41.16, ["Mega|Fly"] = 124.69, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 212.63}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Neon"] = 3.73, ["Neon|Ride"] = 52.5, ["Mega"] = 19.67, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 358.98}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 13.13, ["Fly"] = 60.38, ["Ride"] = 30.64, ["Fly|Ride"] = 110.12, ["Neon"] = 61.87, ["Neon|Ride"] = 48.72, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 210.91, ["Mega|Fly"] = 289.13, ["Mega|Ride"] = 235.66, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 9.08, ["Neon"] = 81.24, ["Neon|Fly|Ride"] = 855.74, ["Mega"] = 361.69, ["Mega|Ride"] = 833.81, ["Mega|Fly|Ride"] = 954.85}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 9.23, ["Neon"] = 97.47, ["Neon|Ride"] = 58.49, ["Mega"] = 582.75, ["Mega|Fly|Ride"] = 922.44}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 15.26, ["Ride"] = 52.5, ["Fly|Ride"] = 65.63, ["Neon|Ride"] = 125.94, ["Neon|Fly|Ride"] = 281.53, ["Mega"] = 506.63, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 626.07}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 461.23, ["Ride"] = 485.63, ["Fly|Ride"] = 615.74, ["Neon"] = 3031.98, ["Neon|Ride"] = 1723.91, ["Neon|Fly|Ride"] = 1299.43, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 2.63, ["Fly"] = 39.35, ["Ride"] = 17.07, ["Fly|Ride"] = 101.8, ["Neon"] = 52.45, ["Neon|Ride"] = 64.98, ["Neon|Fly|Ride"] = 145.11, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 1082.86}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.54, ["Ride"] = 22.32, ["Fly|Ride"] = 289.13, ["Neon"] = 26.25, ["Neon|Fly"] = 160.13, ["Neon|Ride"] = 94.22, ["Mega"] = 1299.43, ["Mega|Fly|Ride"] = 1227.97}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 7.49, ["Ride"] = 29.26, ["Fly|Ride"] = 145.11, ["Neon"] = 21.53, ["Neon|Ride"] = 90.56, ["Neon|Fly|Ride"] = 215.62, ["Mega"] = 192.94, ["Mega|Ride"] = 229.27, ["Mega|Fly|Ride"] = 432.08}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 20.76, ["Fly|Ride"] = 70.96, ["Neon"] = 5.99, ["Neon|Ride"] = 105, ["Mega"] = 36.58, ["Mega|Ride"] = 101.07, ["Mega|Fly|Ride"] = 194.93}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 35.44, ["Ride"] = 105, ["Fly|Ride"] = 136.45, ["Neon"] = 233.94, ["Neon|Ride"] = 305.82, ["Neon|Fly|Ride"] = 324.87, ["Mega"] = 1011.4, ["Mega|Ride"] = 978.91, ["Mega|Fly|Ride"] = 948.04}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Fly"] = 72.57, ["Ride"] = 19.09, ["Fly|Ride"] = 143.58, ["Neon"] = 9.85, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 123.38, ["Mega"] = 66.94, ["Mega|Fly"] = 163.53, ["Mega|Ride"] = 85.31, ["Mega|Fly|Ride"] = 166.83}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Fly"] = 72.57, ["Ride"] = 27.57, ["Neon"] = 4.34, ["Neon|Fly"] = 24.98, ["Neon|Ride"] = 43.04, ["Neon|Fly|Ride"] = 127.79, ["Mega"] = 38.06, ["Mega|Ride"] = 73.36, ["Mega|Fly|Ride"] = 211.17}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Ride"] = 21.68, ["Fly|Ride"] = 262.49, ["Neon"] = 13, ["Neon|Ride"] = 303.23, ["Neon|Fly|Ride"] = 471.19, ["Mega"] = 62.91, ["Mega|Ride"] = 69.64, ["Mega|Fly|Ride"] = 272.35}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 76.13, ["Fly"] = 145.11, ["Ride"] = 93.02, ["Neon"] = 364.49, ["Neon|Fly"] = 433.15, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 563.73, ["Mega|Fly|Ride"] = 918.75}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 319.46, ["Ride"] = 351.75, ["Fly|Ride"] = 491.64, ["Neon|Ride"] = 1365, ["Neon|Fly|Ride"] = 1509.38, ["Mega"] = 12994.17, ["Mega|Fly|Ride"] = 5303.94}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 3.94, ["Ride"] = 123.46, ["Neon"] = 17.07, ["Neon|Ride"] = 136.45, ["Mega"] = 82.69, ["Mega|Ride"] = 172.65, ["Mega|Fly|Ride"] = 413.18}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.1, ["Ride"] = 32.94, ["Neon"] = 10.84, ["Neon|Ride"] = 50.93, ["Mega"] = 64.98, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 261.85}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.92, ["Ride"] = 53.82, ["Mega"] = 286.13}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 18.24, ["Fly|Ride"] = 43.32, ["Neon"] = 5.24, ["Neon|Ride"] = 28.17, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 46.12, ["Mega|Ride"] = 62.83, ["Mega|Fly|Ride"] = 433.15}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 164.6, ["Neon"] = 7.23, ["Mega"] = 24.93}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.31, ["Ride"] = 17.05, ["Fly|Ride"] = 76.91, ["Neon"] = 3.29, ["Neon|Ride"] = 19.04, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 36.8, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 139.28}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 49.64, ["Ride"] = 16.95, ["Fly|Ride"] = 49.88, ["Neon"] = 9.16, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 94.49, ["Mega"] = 187.2, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 289.13}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 47.25, ["Fly"] = 95.82, ["Ride"] = 70.26, ["Fly|Ride"] = 145.11, ["Neon"] = 170.66, ["Neon|Ride"] = 131.25, ["Mega"] = 417.38, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 594.57}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 78.75, ["Ride"] = 78.75, ["Fly|Ride"] = 230.62, ["Neon"] = 433.15, ["Neon|Ride"] = 393.74, ["Mega|Ride"] = 3241.88, ["Mega|Fly|Ride"] = 1997.06}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Ride"] = 19.28, ["Fly|Ride"] = 131.25, ["Neon"] = 2.52, ["Neon|Ride"] = 36.31, ["Mega"] = 28.88, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 16.74, ["Ride"] = 15.7, ["Fly|Ride"] = 34, ["Neon"] = 3.68, ["Neon|Ride"] = 17.82, ["Neon|Fly|Ride"] = 90.57, ["Mega"] = 35.44, ["Mega|Ride"] = 76.12, ["Mega|Fly|Ride"] = 188.43}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 5.12, ["Ride"] = 39.38, ["Fly|Ride"] = 1312.5, ["Neon"] = 65.26, ["Neon|Ride"] = 31.5, ["Mega"] = 460.69, ["Mega|Ride"] = 417.37, ["Mega|Fly|Ride"] = 634.6}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 375.76, ["Ride"] = 406.06, ["Fly|Ride"] = 514.38, ["Neon|Ride"] = 1155.41, ["Neon|Fly|Ride"] = 1505.17, ["Mega|Fly|Ride"] = 4418.03}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 23.61, ["Fly"] = 217.88, ["Ride"] = 49.88, ["Fly|Ride"] = 138.37, ["Neon"] = 207.92, ["Neon|Ride"] = 141.8, ["Neon|Fly|Ride"] = 223.13, ["Mega|Ride"] = 765.33, ["Mega|Fly|Ride"] = 1979.25}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 20.58, ["Fly|Ride"] = 145.11, ["Neon"] = 9.19, ["Neon|Ride"] = 45.94, ["Mega"] = 68.29, ["Mega|Ride"] = 106.14, ["Mega|Fly|Ride"] = 246.36}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.1, ["Fly"] = 212.09, ["Ride"] = 65.63, ["Neon"] = 108.81, ["Mega"] = 283.81}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 39.79, ["Fly"] = 264.24, ["Ride"] = 38.06, ["Fly|Ride"] = 60.65, ["Neon"] = 180.86, ["Neon|Ride"] = 136.35, ["Neon|Fly|Ride"] = 206.07, ["Mega"] = 2598.85, ["Mega|Ride"] = 1877.67, ["Mega|Fly|Ride"] = 1299.43}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 72.53, ["Fly"] = 105, ["Ride"] = 124.69, ["Fly|Ride"] = 145.11, ["Neon"] = 519.75, ["Neon|Ride"] = 461.23, ["Neon|Fly|Ride"] = 433.13, ["Mega"] = 3177.08, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 288.06, ["Fly"] = 515.46, ["Ride"] = 326.34, ["Fly|Ride"] = 662.82, ["Neon"] = 1050, ["Neon|Ride"] = 1100.65, ["Neon|Fly|Ride"] = 1154.33, ["Mega"] = 5053.67, ["Mega|Fly|Ride"] = 3549.68}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 18.38, ["Ride"] = 45.44, ["Neon"] = 80.09, ["Neon|Ride"] = 98.43, ["Neon|Fly|Ride"] = 193.06, ["Mega"] = 379.3, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 546}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 15.75, ["Fly|Ride"] = 57.85, ["Neon"] = 7.87, ["Neon|Fly"] = 72.57, ["Neon|Ride"] = 23.83, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 43.34, ["Mega|Ride"] = 90.56, ["Mega|Fly|Ride"] = 237.16}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 2.1, ["Fly"] = 29.91, ["Ride"] = 16.44, ["Fly|Ride"] = 61.01, ["Neon"] = 20.98, ["Neon|Ride"] = 39.51, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 215.33, ["Mega|Ride"] = 219.2, ["Mega|Fly|Ride"] = 280.49}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 321.14, ["Ride"] = 364.88, ["Fly|Ride"] = 433.15, ["Neon"] = 1297.26, ["Neon|Ride"] = 1290.9, ["Neon|Fly|Ride"] = 1114.53, ["Mega|Fly|Ride"] = 5919.94}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 4.33, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 35.44, ["Mega|Ride"] = 187.2}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.77, ["Fly"] = 98.56, ["Ride"] = 18.38, ["Neon"] = 26.23, ["Neon|Ride"] = 36.74, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 145.11, ["Mega|Ride"] = 129.96, ["Mega|Fly|Ride"] = 241.67}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 31.15, ["Ride"] = 95.37, ["Fly|Ride"] = 211.32, ["Neon"] = 94.5, ["Neon|Ride"] = 114.79, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 528.76, ["Mega|Ride"] = 508.98, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 62.99, ["Fly"] = 101.8, ["Ride"] = 88.99, ["Fly|Ride"] = 89.93, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 416.32, ["Mega|Fly|Ride"] = 1308.09}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 22.09, ["Fly"] = 34.67, ["Ride"] = 30.17, ["Fly|Ride"] = 58.49, ["Neon"] = 101.8, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 154.52, ["Mega"] = 721.19, ["Mega|Ride"] = 498.12, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 54.26, ["Neon"] = 2.1, ["Neon|Ride"] = 41.16, ["Mega"] = 19.51, ["Mega|Ride"] = 112.64}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 19.57, ["Neon"] = 2.1, ["Neon|Ride"] = 26.54, ["Neon|Fly|Ride"] = 66.35, ["Mega"] = 18.14, ["Mega|Ride"] = 54.28, ["Mega|Fly|Ride"] = 116.8}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 8.99, ["Ride"] = 30.19, ["Fly|Ride"] = 115.88, ["Neon"] = 23.07, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 56.37, ["Neon|Fly|Ride"] = 115.88, ["Mega"] = 130.95, ["Mega|Fly"] = 188.43, ["Mega|Ride"] = 157.49, ["Mega|Fly|Ride"] = 287.1}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 2165.71, ["Ride"] = 1846.69, ["Fly|Ride"] = 2022.78, ["Neon"] = 5414.25, ["Neon|Ride"] = 5689.05, ["Neon|Fly|Ride"] = 4676.22, ["Mega|Fly|Ride"] = 12600}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 675.69, ["Ride"] = 712.53, ["Fly|Ride"] = 736.36, ["Neon|Fly|Ride"] = 1895.71, ["Mega"] = 17324.47, ["Mega|Fly|Ride"] = 9385.04}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 424.81, ["Fly"] = 604.24, ["Ride"] = 433.13, ["Fly|Ride"] = 560.12, ["Neon"] = 887.43, ["Neon|Fly"] = 1178.49, ["Neon|Ride"] = 928.99, ["Neon|Fly|Ride"] = 871.5, ["Mega|Fly|Ride"] = 2493.74}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 347.82, ["Fly"] = 357, ["Ride"] = 354.98, ["Fly|Ride"] = 463.32, ["Neon"] = 764.23, ["Neon|Fly"] = 3075.14, ["Neon|Ride"] = 786.19, ["Neon|Fly|Ride"] = 761.25, ["Mega|Fly|Ride"] = 3378.5}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Ride"] = 15.22, ["Fly|Ride"] = 52.48, ["Neon"] = 6.4, ["Neon|Fly"] = 154.52, ["Neon|Ride"] = 24.92, ["Neon|Fly|Ride"] = 70.93, ["Mega"] = 75.81, ["Mega|Ride"] = 145.11, ["Mega|Fly|Ride"] = 137.55}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 127.32, ["Fly"] = 323.79, ["Ride"] = 157.13, ["Fly|Ride"] = 303.27, ["Neon"] = 640.82, ["Neon|Ride"] = 581.64, ["Neon|Fly|Ride"] = 582.75, ["Mega"] = 3884.19, ["Mega|Ride"] = 7624.34, ["Mega|Fly|Ride"] = 1903.13}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 24.36, ["Neon"] = 5.92, ["Neon|Ride"] = 32.81, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 65.97, ["Mega|Ride"] = 122.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 19.3, ["Ride"] = 18.38, ["Fly|Ride"] = 49.88, ["Neon"] = 13.84, ["Neon|Ride"] = 37.07, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 115.88, ["Mega|Ride"] = 127.79, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Neon|Ride"] = 77.26, ["Mega"] = 26.25, ["Mega|Ride"] = 145.11, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 55.13, ["Fly|Ride"] = 209.88, ["Neon"] = 273, ["Neon|Ride"] = 420, ["Mega"] = 2165.71, ["Mega|Ride"] = 738.51, ["Mega|Fly|Ride"] = 758.01}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.1, ["Fly"] = 20.97, ["Ride"] = 19.28, ["Neon"] = 26.25, ["Mega"] = 145.11, ["Mega|Ride"] = 229.47}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 17.38, ["Neon"] = 2.63, ["Neon|Fly"] = 41.16, ["Neon|Ride"] = 27.35, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 15.73, ["Mega|Ride"] = 49.75, ["Mega|Fly|Ride"] = 108.4}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 28.17, ["Ride"] = 17.05, ["Fly|Ride"] = 43.35, ["Neon"] = 6.57, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 25.12, ["Neon|Fly|Ride"] = 84, ["Mega"] = 55.78, ["Mega|Fly"] = 105, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 150.93}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 2.63, ["Fly"] = 29.26, ["Ride"] = 19.51, ["Fly|Ride"] = 69.2, ["Neon"] = 35.76, ["Neon|Ride"] = 47.25, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 196.88, ["Mega|Ride"] = 415.83, ["Mega|Fly|Ride"] = 463.47}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 20.04, ["Ride"] = 42.82, ["Fly|Ride"] = 108.4, ["Neon"] = 21.68, ["Mega"] = 301.05, ["Mega|Ride"] = 307.88}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.1, ["Ride"] = 22.29, ["Fly|Ride"] = 145.11, ["Neon"] = 185.8, ["Neon|Fly|Ride"] = 691.84, ["Mega"] = 389.84, ["Mega|Ride"] = 458.07}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 25.72, ["Ride"] = 18.36, ["Fly|Ride"] = 72.57, ["Neon"] = 3.71, ["Neon|Ride"] = 29.25, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 39.38, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 198.34}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 124.69, ["Fly"] = 264.85, ["Ride"] = 115.88, ["Fly|Ride"] = 217.88, ["Neon"] = 784.07, ["Neon|Ride"] = 866.3, ["Neon|Fly|Ride"] = 800.22, ["Mega"] = 8662.79, ["Mega|Fly|Ride"] = 2356.76}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 16.26, ["Ride"] = 14.44, ["Fly|Ride"] = 39.38, ["Neon"] = 3.46, ["Neon|Fly"] = 24.92, ["Neon|Ride"] = 18, ["Neon|Fly|Ride"] = 58.79, ["Mega"] = 26.22, ["Mega|Fly"] = 145.11, ["Mega|Ride"] = 47.39, ["Mega|Fly|Ride"] = 118.01}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 9.08, ["Ride"] = 50.91, ["Neon"] = 56.44, ["Neon|Ride"] = 179.89, ["Neon|Fly|Ride"] = 142.95, ["Mega"] = 266.73, ["Mega|Ride"] = 313.53, ["Mega|Fly|Ride"] = 615.74}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 39.68, ["Ride"] = 85.32, ["Fly|Ride"] = 173.28, ["Neon"] = 187.78, ["Neon|Ride"] = 305.22, ["Neon|Fly|Ride"] = 420, ["Mega"] = 692.49, ["Mega|Ride"] = 937.76, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 202.85, ["Ride"] = 200.64, ["Fly|Ride"] = 649.73, ["Neon"] = 765.59, ["Neon|Ride"] = 699.57, ["Neon|Fly|Ride"] = 977.99, ["Mega|Fly|Ride"] = 3072.5}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 15.47, ["Neon"] = 68.25, ["Mega"] = 288.75, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 1294.01}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 16.05, ["Fly"] = 47.25, ["Ride"] = 42, ["Fly|Ride"] = 123.39, ["Neon"] = 123.38, ["Neon|Ride"] = 129.96, ["Neon|Fly|Ride"] = 289.13, ["Mega"] = 578.26, ["Mega|Ride"] = 471.85, ["Mega|Fly|Ride"] = 513.29}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 1130.87, ["Fly"] = 1439.82, ["Ride"] = 1102.5, ["Fly|Ride"] = 1123.5, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3591.38, ["Mega|Fly|Ride"] = 8268.75}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 7.76, ["Fly"] = 31.49, ["Ride"] = 18.38, ["Fly|Ride"] = 66.94, ["Neon"] = 35.4, ["Neon|Fly"] = 62.28, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 105.84, ["Mega"] = 264.48, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 8.48, ["Fly"] = 14293.58, ["Ride"] = 58.1, ["Neon"] = 51.99, ["Neon|Ride"] = 144.38, ["Mega"] = 340.6, ["Mega|Fly"] = 525, ["Mega|Ride"] = 193.99, ["Mega|Fly|Ride"] = 604.24}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 56.39, ["Neon"] = 12.6, ["Neon|Ride"] = 38.06, ["Neon|Fly|Ride"] = 211.76, ["Mega"] = 91.88, ["Mega|Ride"] = 119.06, ["Mega|Fly|Ride"] = 270.37}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 21, ["Fly"] = 70.93, ["Ride"] = 35.43, ["Fly|Ride"] = 93.69, ["Neon"] = 63.61, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 170.62, ["Mega"] = 420, ["Mega|Ride"] = 366.62, ["Mega|Fly|Ride"] = 393.72}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 2.6, ["Fly"] = 18.46, ["Ride"] = 16.93, ["Fly|Ride"] = 50.57, ["Neon"] = 20.76, ["Neon|Ride"] = 35.76, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 218.55, ["Mega|Ride"] = 115.5, ["Mega|Fly|Ride"] = 178.5}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.71, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 42, ["Mega"] = 115.32, ["Mega|Ride"] = 118.81, ["Mega|Fly|Ride"] = 523.04}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 131.25, ["Ride"] = 183.38, ["Fly|Ride"] = 289.13, ["Neon|Ride"] = 922.44, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3321.1}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 29.25, ["Neon"] = 5.25, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 64.32, ["Mega|Ride"] = 83.97, ["Mega|Fly|Ride"] = 156.45}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 5.86, ["Fly"] = 43.2, ["Ride"] = 39.38, ["Neon|Ride"] = 289.13, ["Mega"] = 101.79, ["Mega|Ride"] = 269.82}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 5.25, ["Ride"] = 43.34, ["Neon"] = 19.69, ["Neon|Ride"] = 52.49, ["Neon|Fly|Ride"] = 140.78, ["Mega"] = 99.75, ["Mega|Ride"] = 183.1, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 91.8, ["Fly"] = 196.77, ["Ride"] = 144.38, ["Fly|Ride"] = 279.18, ["Neon"] = 390.01, ["Neon|Fly"] = 866.3, ["Neon|Ride"] = 541.43, ["Neon|Fly|Ride"] = 627.83, ["Mega"] = 2165.71, ["Mega|Ride"] = 1579.89, ["Mega|Fly|Ride"] = 1378.13}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 38.04, ["Ride"] = 49.88, ["Fly|Ride"] = 541.44, ["Neon"] = 133.04, ["Neon|Ride"] = 316.2, ["Neon|Fly|Ride"] = 513.29, ["Mega"] = 564.46, ["Mega|Ride"] = 619.76, ["Mega|Fly|Ride"] = 621.57}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 22.32, ["Fly"] = 39.38, ["Ride"] = 51.65, ["Fly|Ride"] = 216.59, ["Neon"] = 65.56, ["Neon|Ride"] = 97.49, ["Neon|Fly|Ride"] = 210.09, ["Mega"] = 576.53, ["Mega|Fly"] = 722.28, ["Mega|Ride"] = 444.21, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 21.68, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 30.19, ["Mega|Ride"] = 62.25, ["Mega|Fly|Ride"] = 272.62}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 46.59, ["Fly"] = 78.75, ["Ride"] = 65.63, ["Fly|Ride"] = 150.94, ["Neon"] = 220.49, ["Neon|Fly"] = 250.41, ["Neon|Ride"] = 259.9, ["Neon|Fly|Ride"] = 327.16, ["Mega|Fly|Ride"] = 784.88}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 21.67, ["Neon"] = 4.82, ["Neon|Fly|Ride"] = 588, ["Mega"] = 37.06, ["Mega|Ride"] = 101.8}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 21, ["Fly"] = 54.21, ["Ride"] = 35.55, ["Fly|Ride"] = 80.15, ["Neon"] = 84.66, ["Neon|Ride"] = 58.49, ["Neon|Fly|Ride"] = 129.96, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 65.63, ["Ride"] = 106.32, ["Fly|Ride"] = 154.52, ["Neon"] = 307.13, ["Neon|Ride"] = 428.81, ["Neon|Fly|Ride"] = 472.22, ["Mega|Fly|Ride"] = 1518.83}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 37.91, ["Ride"] = 15.74, ["Fly|Ride"] = 53.91, ["Neon"] = 2.1, ["Neon|Fly"] = 22.44, ["Neon|Ride"] = 19.05, ["Neon|Fly|Ride"] = 43.34, ["Mega"] = 19.51, ["Mega|Fly"] = 101.8, ["Mega|Ride"] = 41.29, ["Mega|Fly|Ride"] = 91.8}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.63, ["Ride"] = 38.06, ["Fly|Ride"] = 480.56, ["Neon"] = 9.08, ["Neon|Fly"] = 58.49, ["Neon|Ride"] = 57.46, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 210, ["Mega|Fly|Ride"] = 357.67}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 13.13, ["Ride"] = 60.42, ["Fly|Ride"] = 96.73, ["Neon"] = 101.38, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 282.65, ["Mega"] = 459.38, ["Mega|Ride"] = 609.2, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 21, ["Fly|Ride"] = 216.59, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 77.84, ["Mega"] = 14.67, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 268.55}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 2.63, ["Fly"] = 210, ["Ride"] = 24.94, ["Fly|Ride"] = 145.11, ["Neon"] = 26.21, ["Neon|Ride"] = 62.28, ["Neon|Fly|Ride"] = 289.13, ["Mega"] = 246.39, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 264.24, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 13.01, ["Ride"] = 22.31, ["Fly|Ride"] = 107.63, ["Neon"] = 328.13, ["Neon|Ride"] = 188.43, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 289.13, ["Mega|Ride"] = 461.23, ["Mega|Fly|Ride"] = 536.02}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.94, ["Ride"] = 42.35, ["Fly|Ride"] = 46.13, ["Neon"] = 15.74, ["Neon|Ride"] = 36.84, ["Mega"] = 170.62, ["Mega|Ride"] = 219.85, ["Mega|Fly|Ride"] = 243.66}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 9.18, ["Fly"] = 2165.71, ["Ride"] = 39.37, ["Fly|Ride"] = 280.74, ["Neon"] = 62.99, ["Neon|Ride"] = 94.22, ["Neon|Fly|Ride"] = 383.34, ["Mega"] = 279.39, ["Mega|Fly|Ride"] = 505.71}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 29.26, ["Fly|Ride"] = 115.32, ["Neon"] = 6.57, ["Neon|Ride"] = 33.57, ["Mega"] = 52.48, ["Mega|Fly"] = 173.28, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 215.5}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Neon"] = 3.72, ["Neon|Ride"] = 42.33, ["Neon|Fly|Ride"] = 822.08, ["Mega"] = 26.25, ["Mega|Ride"] = 155.67}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 14.44}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 69.57, ["Fly"] = 100.33, ["Ride"] = 81.38, ["Fly|Ride"] = 118.12, ["Neon"] = 222.33, ["Neon|Ride"] = 228.37, ["Neon|Fly|Ride"] = 529.67, ["Mega|Ride"] = 794.82, ["Mega|Fly|Ride"] = 800.37}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.47, ["Mega"] = 15.41, ["Mega|Ride"] = 114.48}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 522.38, ["Fly"] = 768.84, ["Ride"] = 660.55, ["Fly|Ride"] = 711.47, ["Neon"] = 4331.4, ["Neon|Ride"] = 2155.97, ["Neon|Fly|Ride"] = 3164.1, ["Mega"] = 17325.56, ["Mega|Fly|Ride"] = 7735.87}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 45.94, ["Ride"] = 43.34, ["Fly|Ride"] = 58.48, ["Mega|Ride"] = 142.95, ["Mega|Fly|Ride"] = 562.42}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 2.6, ["Fly"] = 91.88, ["Ride"] = 21.68, ["Fly|Ride"] = 70.88, ["Neon"] = 17.07, ["Neon|Ride"] = 31.15, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 116.4, ["Mega|Ride"] = 99.58, ["Mega|Fly|Ride"] = 230.31}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 13.92, ["Ride"] = 58.49, ["Fly|Ride"] = 144.38, ["Neon"] = 99.64, ["Neon|Ride"] = 276.94, ["Neon|Fly|Ride"] = 150.94, ["Mega"] = 385.88, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 522.77}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 3.94, ["Fly"] = 36.02, ["Ride"] = 39.38, ["Fly|Ride"] = 131.25, ["Neon"] = 115.88, ["Mega"] = 294, ["Mega|Ride"] = 275.05, ["Mega|Fly|Ride"] = 998.54}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 13.13, ["Ride"] = 100.33, ["Fly|Ride"] = 216.59, ["Neon"] = 92.72, ["Neon|Fly"] = 28733.34, ["Neon|Ride"] = 177.19, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 381.94, ["Mega|Fly"] = 360.94, ["Mega|Ride"] = 363.57, ["Mega|Fly|Ride"] = 465.55}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.92, ["Fly"] = 145.11, ["Ride"] = 22.03, ["Neon"] = 19.69, ["Neon|Fly"] = 289.13, ["Neon|Ride"] = 50.91, ["Neon|Fly|Ride"] = 129.96, ["Mega"] = 215.25, ["Mega|Ride"] = 289.13, ["Mega|Fly|Ride"] = 324.92}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 15.73, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 16.26, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 10.33, ["Mega|Fly"] = 66.41, ["Mega|Ride"] = 28.17, ["Mega|Fly|Ride"] = 111.07}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 7.83, ["Fly"] = 72.57, ["Ride"] = 31.08, ["Fly|Ride"] = 124.69, ["Neon"] = 52.5, ["Neon|Fly"] = 385.13, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 197.54, ["Mega"] = 461.23, ["Mega|Ride"] = 281.35, ["Mega|Fly|Ride"] = 232.78}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 342.57, ["Fly"] = 332.45, ["Ride"] = 392.44, ["Fly|Ride"] = 433.15, ["Neon"] = 1383.65, ["Neon|Ride"] = 1036.88, ["Neon|Fly|Ride"] = 1366.56, ["Mega|Fly|Ride"] = 4429.94}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 103.69, ["Ride"] = 158.59, ["Fly|Ride"] = 7940.52, ["Neon"] = 615.74, ["Neon|Ride"] = 765.59, ["Neon|Fly|Ride"] = 758.01, ["Mega"] = 2130.81, ["Mega|Ride"] = 3360, ["Mega|Fly|Ride"] = 1574.47}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 14.8, ["Fly|Ride"] = 39.37, ["Neon"] = 4.6, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 86.65, ["Mega|Fly"] = 215.5, ["Mega|Ride"] = 154.51, ["Mega|Fly|Ride"] = 156.71}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 16.99, ["Ride"] = 14.44, ["Fly|Ride"] = 39, ["Neon"] = 9.23, ["Neon|Fly"] = 33.57, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 85.36, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 192.76}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.63, ["Ride"] = 19.67, ["Fly|Ride"] = 98.44, ["Neon"] = 35.7, ["Mega"] = 115.88}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 262.5, ["Ride"] = 308.43, ["Fly|Ride"] = 358.37, ["Neon"] = 1328.67, ["Neon|Ride"] = 1277.77, ["Neon|Fly|Ride"] = 1393.64, ["Mega|Fly|Ride"] = 3839.67}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 21.62, ["Ride"] = 15.22, ["Fly|Ride"] = 34.73, ["Neon"] = 12.58, ["Neon|Fly"] = 59.07, ["Neon|Ride"] = 27.56, ["Neon|Fly|Ride"] = 62.36, ["Mega"] = 149.45, ["Mega|Ride"] = 143.01, ["Mega|Fly|Ride"] = 170.63}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 3.71, ["Fly|Ride"] = 216.59, ["Neon"] = 23.07, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 461.23, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 32.81, ["Neon"] = 3.81, ["Neon|Ride"] = 72.57, ["Mega"] = 37.91, ["Mega|Ride"] = 322.83, ["Mega|Fly|Ride"] = 722.28}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 20.58, ["Fly"] = 46.13, ["Ride"] = 18.38, ["Fly|Ride"] = 54, ["Neon"] = 111.57, ["Neon|Ride"] = 86.62, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 741.57, ["Mega|Ride"] = 400.11, ["Mega|Fly|Ride"] = 383.25}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 65.63, ["Ride"] = 93.9, ["Neon"] = 152.12, ["Neon|Ride"] = 189.67, ["Neon|Fly|Ride"] = 505.32, ["Mega"] = 546, ["Mega|Ride"] = 564.38, ["Mega|Fly|Ride"] = 597.19}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 27.29, ["Fly"] = 91.87, ["Ride"] = 45.93, ["Neon"] = 102.38, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 145.11, ["Neon|Fly|Ride"] = 295.32, ["Mega"] = 999.48, ["Mega|Ride"] = 632.4, ["Mega|Fly|Ride"] = 615.74}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Fly"] = 16.92, ["Ride"] = 15.75, ["Fly|Ride"] = 38.19, ["Neon"] = 2.1, ["Neon|Fly"] = 29.26, ["Neon|Ride"] = 16.26, ["Neon|Fly|Ride"] = 36.74, ["Mega"] = 12.85, ["Mega|Fly"] = 69.3, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 213.94, ["Fly"] = 288.27, ["Ride"] = 200.8, ["Fly|Ride"] = 328.12, ["Neon"] = 606.78, ["Neon|Ride"] = 728.44, ["Neon|Fly|Ride"] = 649.73, ["Mega|Fly|Ride"] = 3064.47}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 7.65, ["Fly"] = 210, ["Ride"] = 50.75, ["Fly|Ride"] = 104.35, ["Neon"] = 78.67, ["Neon|Ride"] = 99.6, ["Mega|Ride"] = 361.69, ["Mega|Fly|Ride"] = 436.2}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Ride"] = 15.63, ["Fly|Ride"] = 59.07, ["Neon"] = 3.89, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 127.78, ["Mega"] = 49.83, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 102.88, ["Mega|Fly|Ride"] = 212.25}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 54.1, ["Neon"] = 2.1, ["Neon|Ride"] = 17.48, ["Neon|Fly|Ride"] = 63.57, ["Mega"] = 19.06, ["Mega|Fly"] = 122.38, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 101.07}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 3.93, ["Ride"] = 20.98, ["Fly|Ride"] = 141.91, ["Neon"] = 6.55, ["Neon|Ride"] = 36.84, ["Neon|Fly|Ride"] = 153.45, ["Mega"] = 135.79, ["Mega|Ride"] = 133.94}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 17.07, ["Fly"] = 39, ["Ride"] = 25.99, ["Fly|Ride"] = 62.99, ["Neon"] = 49.87, ["Neon|Ride"] = 57.85, ["Neon|Fly|Ride"] = 105, ["Mega"] = 454.81, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 421.32}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 7.7, ["Neon"] = 70.88, ["Neon|Ride"] = 84, ["Mega"] = 170.63, ["Mega|Ride"] = 257.74, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.93, ["Neon|Ride"] = 31.15, ["Neon|Fly|Ride"] = 62.28, ["Mega"] = 18.38, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 73.43, ["Mega|Fly|Ride"] = 159.65}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 7.87, ["Ride"] = 26, ["Fly|Ride"] = 91.87, ["Neon"] = 22.32, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 56.97, ["Neon|Fly|Ride"] = 117.27, ["Mega"] = 145.29, ["Mega|Ride"] = 186.26, ["Mega|Fly|Ride"] = 442.32}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Ride"] = 210, ["Neon"] = 3.94, ["Neon|Ride"] = 31.5, ["Mega"] = 24.92, ["Mega|Ride"] = 69.55, ["Mega|Fly|Ride"] = 611.85}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 23.83, ["Ride"] = 18.38, ["Fly|Ride"] = 131.25, ["Neon"] = 3.92, ["Neon|Ride"] = 25.38, ["Neon|Fly|Ride"] = 107.16, ["Mega"] = 47.09, ["Mega|Ride"] = 79.54, ["Mega|Fly|Ride"] = 162.44}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1299.35, ["Fly"] = 1808.38, ["Ride"] = 1312.5, ["Fly|Ride"] = 1443.75, ["Neon"] = 5888.53, ["Neon|Ride"] = 6497.1, ["Neon|Fly|Ride"] = 4725, ["Mega|Fly|Ride"] = 16406.25}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 15.84, ["Ride"] = 15.9, ["Fly|Ride"] = 33.46, ["Neon"] = 16.07, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 179.76, ["Mega"] = 145.11, ["Mega|Ride"] = 154.52, ["Mega|Fly|Ride"] = 245.82}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Fly"] = 82.31, ["Ride"] = 85.35, ["Fly|Ride"] = 115.32, ["Neon"] = 13, ["Neon|Ride"] = 43.34, ["Mega"] = 127.32, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 296.8}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 9.23, ["Ride"] = 23.45, ["Fly|Ride"] = 52.5, ["Neon"] = 26.25, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 115.88, ["Mega|Ride"] = 488.38, ["Mega|Fly|Ride"] = 470.9}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 16.26, ["Ride"] = 14.3, ["Fly|Ride"] = 39.38, ["Neon"] = 4.57, ["Neon|Fly"] = 77.26, ["Neon|Ride"] = 24.92, ["Neon|Fly|Ride"] = 66.92, ["Mega"] = 52.47, ["Mega|Ride"] = 69.3, ["Mega|Fly|Ride"] = 164.04}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 97.44, ["Fly"] = 138.37, ["Ride"] = 102.78, ["Fly|Ride"] = 430.99, ["Neon"] = 416.75, ["Mega"] = 1444.53, ["Mega|Fly|Ride"] = 1588.55}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Fly"] = 94.5, ["Ride"] = 19.11, ["Fly|Ride"] = 129.96, ["Neon"] = 6.17, ["Neon|Ride"] = 26.25, ["Mega"] = 59.07, ["Mega|Ride"] = 137.23, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 17.05, ["Fly|Ride"] = 61.05, ["Neon"] = 10.49, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 76.13, ["Mega|Ride"] = 129.96, ["Mega|Fly|Ride"] = 423.49}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Fly"] = 29.26, ["Ride"] = 29.25, ["Fly|Ride"] = 65.63, ["Neon"] = 17.05, ["Neon|Fly"] = 62.28, ["Neon|Ride"] = 50.91, ["Mega"] = 129.96, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 43.32, ["Neon"] = 3.89, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 62.83, ["Mega|Fly"] = 410.82, ["Mega|Ride"] = 56.44, ["Mega|Fly|Ride"] = 274.98}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 17.05, ["Fly"] = 37.91, ["Ride"] = 23.63, ["Fly|Ride"] = 39.35, ["Neon"] = 98.37, ["Neon|Fly"] = 145.11, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 108.3, ["Mega|Ride"] = 410.5, ["Mega|Fly|Ride"] = 380.2}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 1197, ["Ride"] = 1157.63, ["Fly|Ride"] = 1221.06, ["Neon"] = 2743.95, ["Neon|Ride"] = 2560.69, ["Neon|Fly|Ride"] = 2572.5, ["Mega"] = 7766.95, ["Mega|Ride"] = 7553.9, ["Mega|Fly|Ride"] = 6864.63}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 15.72, ["Ride"] = 14.3, ["Fly|Ride"] = 45.4, ["Neon"] = 2.1, ["Neon|Fly"] = 37.07, ["Neon|Ride"] = 21.68, ["Neon|Fly|Ride"] = 56.55, ["Mega"] = 39.38, ["Mega|Ride"] = 75.81, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.09, ["Fly"] = 29.26, ["Ride"] = 26.25, ["Neon"] = 76.91, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 346.53, ["Mega"] = 397, ["Mega|Ride"] = 357, ["Mega|Fly|Ride"] = 549.03}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 62.99, ["Fly"] = 86.65, ["Ride"] = 77.37, ["Fly|Ride"] = 137.44, ["Neon"] = 367.5, ["Neon|Ride"] = 353.07, ["Neon|Fly|Ride"] = 423.18, ["Mega"] = 2921.79, ["Mega|Fly|Ride"] = 1318.93}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 48.57, ["Fly"] = 99.47, ["Ride"] = 82.31, ["Fly|Ride"] = 127.32, ["Neon"] = 145.11, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 433.15, ["Mega"] = 2022.78, ["Mega|Ride"] = 866.3, ["Mega|Fly|Ride"] = 963.75}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 21.06, ["Ride"] = 154.52, ["Fly|Ride"] = 68.25, ["Neon"] = 68.25, ["Neon|Ride"] = 72.57, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 361.69, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 429.65}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 39.37, ["Ride"] = 650.32, ["Neon"] = 94.22, ["Neon|Ride"] = 141.83, ["Mega"] = 377.35, ["Mega|Ride"] = 338.63, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 55.74, ["Ride"] = 549.03, ["Neon"] = 205.05, ["Neon|Ride"] = 310.84, ["Neon|Fly|Ride"] = 319.46, ["Mega"] = 1050, ["Mega|Ride"] = 757.32, ["Mega|Fly|Ride"] = 643.13}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 22.08}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 4.98, ["Ride"] = 18.38, ["Neon"] = 31.55, ["Neon|Ride"] = 101.8, ["Neon|Fly|Ride"] = 279.39, ["Mega"] = 175.59, ["Mega|Ride"] = 145.14, ["Mega|Fly|Ride"] = 389.84}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Ride"] = 26, ["Neon"] = 30.86, ["Mega"] = 154.52}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 31.07, ["Fly"] = 66.89, ["Ride"] = 38.06, ["Fly|Ride"] = 62.99, ["Neon"] = 139.36, ["Neon|Ride"] = 129.96, ["Neon|Fly|Ride"] = 240.19, ["Mega|Ride"] = 522.38, ["Mega|Fly|Ride"] = 515.82}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.94, ["Fly"] = 16.78, ["Ride"] = 16.09, ["Fly|Ride"] = 39.38, ["Neon"] = 15.74, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 30.86, ["Neon|Fly|Ride"] = 89.9, ["Mega"] = 360.15, ["Mega|Ride"] = 145.11, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.84, ["Ride"] = 23.63, ["Fly|Ride"] = 61.38, ["Neon"] = 13, ["Neon|Fly"] = 129.96, ["Neon|Ride"] = 48.55, ["Neon|Fly|Ride"] = 141.86, ["Mega"] = 111.57, ["Mega|Ride"] = 140.57, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Ride"] = 58.49, ["Mega"] = 32.81, ["Mega|Ride"] = 722.28}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 67.91, ["Ride"] = 93.14, ["Fly|Ride"] = 105.89, ["Neon"] = 193.85, ["Neon|Ride"] = 215.5, ["Neon|Fly|Ride"] = 275.63, ["Mega|Ride"] = 1082.86, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 116.21, ["Ride"] = 18.9, ["Fly|Ride"] = 84.37, ["Neon"] = 12.5, ["Neon|Ride"] = 58.49, ["Mega"] = 72.19, ["Mega|Fly|Ride"] = 615.74}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 7.85, ["Ride"] = 101.75, ["Neon"] = 44.51, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 324.87, ["Mega"] = 267.23, ["Mega|Ride"] = 426.44, ["Mega|Fly|Ride"] = 374.07}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 54.74, ["Neon"] = 16.09, ["Neon|Fly"] = 36.84, ["Neon|Ride"] = 31.27, ["Neon|Fly|Ride"] = 70.76, ["Mega"] = 71.48, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 192.76}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 5.2, ["Fly"] = 43.84, ["Fly|Ride"] = 72.57, ["Neon"] = 51.99, ["Neon|Ride"] = 433.15, ["Neon|Fly|Ride"] = 230.62, ["Mega"] = 157.5, ["Mega|Ride"] = 289.13, ["Mega|Fly|Ride"] = 361.69}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 3.94, ["Ride"] = 26, ["Neon"] = 19.51, ["Neon|Ride"] = 108.3, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 115.27, ["Mega|Ride"] = 129.96}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 23.61, ["Ride"] = 95.82, ["Fly|Ride"] = 118.13, ["Neon"] = 142.16, ["Neon|Ride"] = 186.26, ["Mega"] = 537.42, ["Mega|Ride"] = 754.09, ["Mega|Fly|Ride"] = 722.28}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 64.99, ["Fly"] = 76.13, ["Ride"] = 91.88, ["Neon"] = 105.24, ["Neon|Ride"] = 145.11, ["Mega"] = 361.69, ["Mega|Ride"] = 472.5}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 13.13, ["Neon"] = 85.31, ["Mega"] = 393.1, ["Mega|Ride"] = 1538.16, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 28.88, ["Ride"] = 107.21, ["Fly|Ride"] = 130.78, ["Neon"] = 125.35, ["Neon|Ride"] = 866.3, ["Mega"] = 612.65, ["Mega|Ride"] = 748.13, ["Mega|Fly|Ride"] = 724.5}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 2.63, ["Neon"] = 24.76, ["Neon|Fly|Ride"] = 92.26, ["Mega"] = 866.3, ["Mega|Fly|Ride"] = 578.26}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 20.58, ["Ride"] = 15.69, ["Fly|Ride"] = 43.34, ["Neon"] = 7.87, ["Neon|Ride"] = 20.58, ["Neon|Fly|Ride"] = 109.55, ["Mega"] = 145.11, ["Mega|Ride"] = 77.98, ["Mega|Fly|Ride"] = 311.73}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.63, ["Fly"] = 46.2, ["Ride"] = 27.57, ["Fly|Ride"] = 65.54, ["Neon"] = 6.57, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 289.13, ["Mega"] = 90.57, ["Mega|Ride"] = 106.13, ["Mega|Fly|Ride"] = 202.12}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 19.29, ["Ride"] = 21.51, ["Fly|Ride"] = 43.32, ["Neon"] = 6.57, ["Neon|Ride"] = 24.99, ["Neon|Fly|Ride"] = 105, ["Mega"] = 28.85, ["Mega|Ride"] = 72.31, ["Mega|Fly|Ride"] = 136.4}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.1, ["Ride"] = 27.96, ["Fly|Ride"] = 65.63, ["Neon"] = 11.82, ["Neon|Ride"] = 43.31, ["Neon|Fly|Ride"] = 269.64, ["Mega"] = 459.38, ["Mega|Ride"] = 166.78, ["Mega|Fly|Ride"] = 295.51}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.94, ["Ride"] = 29.26, ["Fly|Ride"] = 105, ["Neon"] = 47.65, ["Neon|Fly"] = 80.15, ["Neon|Ride"] = 117.73, ["Mega"] = 461.23, ["Mega|Ride"] = 282.24, ["Mega|Fly|Ride"] = 954}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 2.1, ["Fly"] = 21.68, ["Ride"] = 21.68, ["Fly|Ride"] = 154.98, ["Neon"] = 31.42, ["Neon|Ride"] = 39, ["Neon|Fly|Ride"] = 106.14, ["Mega|Fly"] = 332.45, ["Mega|Ride"] = 372.51, ["Mega|Fly|Ride"] = 376.22}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 20.58, ["Fly|Ride"] = 60.38, ["Neon"] = 18.35, ["Neon|Ride"] = 43.34, ["Neon|Fly|Ride"] = 161.43, ["Mega"] = 166.69, ["Mega|Ride"] = 514.37, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 4.19, ["Ride"] = 19.45, ["Neon"] = 15.74, ["Neon|Fly"] = 408.19, ["Neon|Ride"] = 65.63, ["Mega"] = 127.79, ["Mega|Fly"] = 340.03, ["Mega|Ride"] = 141.87, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 5.71, ["Ride"] = 85.32, ["Fly|Ride"] = 525, ["Neon"] = 52.5, ["Neon|Ride"] = 156.99, ["Neon|Fly|Ride"] = 370.13, ["Mega"] = 260.14, ["Mega|Ride"] = 387.37, ["Mega|Fly|Ride"] = 471.36}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 57.74, ["Fly"] = 115.88, ["Ride"] = 101.8, ["Fly|Ride"] = 139.13, ["Neon"] = 223.13, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 1538.16, ["Mega|Ride"] = 905.63, ["Mega|Fly|Ride"] = 1383.65}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 32.8, ["Fly|Ride"] = 108.3, ["Neon"] = 2.1, ["Neon|Ride"] = 31.15, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 30.19, ["Mega|Fly"] = 82.31, ["Mega|Ride"] = 45.4, ["Mega|Fly|Ride"] = 302.54}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 14.42, ["Neon"] = 73.5, ["Mega"] = 640.5, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 48.57, ["Ride"] = 87.31, ["Fly|Ride"] = 169.57, ["Neon"] = 374.69, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 289.13, ["Neon|Fly|Ride"] = 324.87, ["Mega"] = 1302.94, ["Mega|Ride"] = 910.72, ["Mega|Fly|Ride"] = 1138.62}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 4.56, ["Fly"] = 190.32, ["Ride"] = 27.44, ["Fly|Ride"] = 145.11, ["Neon"] = 42.25, ["Neon|Ride"] = 115.32, ["Neon|Fly|Ride"] = 322.7, ["Mega"] = 177.58, ["Mega|Ride"] = 131.23, ["Mega|Fly|Ride"] = 324.87}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 15.9, ["Neon"] = 3.66, ["Neon|Ride"] = 24.34, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 20.98, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 140.46}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 23.14, ["Ride"] = 19.51, ["Fly|Ride"] = 41.97, ["Neon"] = 8.99, ["Neon|Fly"] = 35.77, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 54.21, ["Mega"] = 188.43, ["Mega|Fly"] = 192.76, ["Mega|Ride"] = 141.99, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 21.68, ["Ride"] = 15.27, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 18.46, ["Neon|Fly|Ride"] = 49.03, ["Mega"] = 22.73, ["Mega|Ride"] = 55.25, ["Mega|Fly|Ride"] = 176.7}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 18.46, ["Fly|Ride"] = 91.3, ["Neon"] = 3.51, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 128.6, ["Mega"] = 36, ["Mega|Fly"] = 115.35, ["Mega|Ride"] = 52.45, ["Mega|Fly|Ride"] = 135.19}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 43.34, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 140.78, ["Mega"] = 15.74, ["Mega|Fly|Ride"] = 169.99}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 13.01, ["Ride"] = 157.5, ["Neon"] = 26.25, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 649.73, ["Mega"] = 153.57, ["Mega|Fly|Ride"] = 785.54}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 8.38, ["Fly"] = 39.38, ["Ride"] = 18.36, ["Neon"] = 69.2, ["Neon|Ride"] = 92.26, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 346.5, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 859.69}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 4.55, ["Fly"] = 22.32, ["Ride"] = 18.12, ["Fly|Ride"] = 41.97, ["Neon"] = 39.45, ["Neon|Ride"] = 49.59, ["Neon|Fly|Ride"] = 103.69, ["Mega|Ride"] = 409.33, ["Mega|Fly|Ride"] = 505.71}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 87.94, ["Ride"] = 145.11, ["Fly|Ride"] = 286.13, ["Neon"] = 456.75, ["Neon|Ride"] = 514.37, ["Mega"] = 1909.69, ["Mega|Ride"] = 2057.42, ["Mega|Fly|Ride"] = 1747.73}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 36.43, ["Ride"] = 131.25, ["Fly|Ride"] = 151.07, ["Neon"] = 393.75, ["Mega"] = 456.1, ["Mega|Fly"] = 664.89, ["Mega|Ride"] = 561.75}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 13.13, ["Ride"] = 12.64, ["Fly|Ride"] = 58.49, ["Neon"] = 2.59, ["Neon|Fly"] = 20.98, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 43.34, ["Mega"] = 23.83, ["Mega|Ride"] = 94.22, ["Mega|Fly|Ride"] = 433.15}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 17.28, ["Ride"] = 14.16, ["Fly|Ride"] = 34.13, ["Neon"] = 3.29, ["Neon|Fly"] = 24.92, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 42.52, ["Mega"] = 47.25, ["Mega|Fly"] = 143.59, ["Mega|Ride"] = 42, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 393.75, ["Ride"] = 462.09, ["Fly|Ride"] = 607.53, ["Neon|Ride"] = 1804.78, ["Neon|Fly|Ride"] = 1918.83}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 5.84, ["Ride"] = 77.44, ["Fly|Ride"] = 262.5, ["Neon"] = 30.15, ["Neon|Ride"] = 105, ["Mega"] = 276.74, ["Mega|Ride"] = 381.36, ["Mega|Fly|Ride"] = 1299.57}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Ride"] = 15.72, ["Fly|Ride"] = 45.94, ["Neon"] = 5.25, ["Neon|Fly"] = 43.34, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 72.57, ["Mega"] = 50.45, ["Mega|Fly"] = 101.8, ["Mega|Ride"] = 74.82, ["Mega|Fly|Ride"] = 137.53}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 68.25, ["Ride"] = 102.38, ["Fly|Ride"] = 241.48, ["Neon"] = 261.19, ["Neon|Ride"] = 330.67, ["Neon|Fly|Ride"] = 584.59, ["Mega"] = 824.35, ["Mega|Ride"] = 840, ["Mega|Fly|Ride"] = 969.87}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 18.46, ["Fly|Ride"] = 36.8, ["Neon"] = 9.93, ["Neon|Fly"] = 70.86, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 62.48, ["Mega"] = 102.64, ["Mega|Ride"] = 118.01, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Ride"] = 21.93, ["Fly|Ride"] = 153.57, ["Neon"] = 2.1, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 154.75, ["Mega"] = 15.73, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 53.76, ["Mega|Fly|Ride"] = 144.22}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 60.38, ["Fly"] = 578.26, ["Ride"] = 82.69, ["Fly|Ride"] = 289.13, ["Neon"] = 157.49, ["Neon|Ride"] = 261.75, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 792.66, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 643.1}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Ride"] = 49.5, ["Neon"] = 3.92, ["Neon|Ride"] = 56.33, ["Neon|Fly|Ride"] = 129.96, ["Mega"] = 48.38, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 43.34, ["Fly"] = 108.3, ["Ride"] = 52.5, ["Fly|Ride"] = 193.85, ["Neon"] = 228.38, ["Neon|Ride"] = 216.59, ["Neon|Fly|Ride"] = 288.06}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 3.93, ["Fly"] = 52.5, ["Ride"] = 58.49, ["Neon"] = 29.9, ["Neon|Ride"] = 52.5, ["Mega"] = 192.11, ["Mega|Ride"] = 259.9, ["Mega|Fly|Ride"] = 371.43}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 3.94, ["Fly"] = 72.57, ["Ride"] = 19.67, ["Neon"] = 16.26, ["Neon|Ride"] = 121.96, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 575.65}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 20.86, ["Ride"] = 154.52, ["Fly|Ride"] = 321.49, ["Mega|Ride"] = 2521.32}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 100.25, ["Ride"] = 26.54, ["Fly|Ride"] = 141.86, ["Neon"] = 3.93, ["Neon|Ride"] = 30.7, ["Neon|Fly|Ride"] = 97.13, ["Mega"] = 32.82, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 215.14}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 19.5, ["Ride"] = 15.75, ["Fly|Ride"] = 76.44, ["Neon"] = 11.81, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 72.57, ["Mega|Fly|Ride"] = 419.07}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 7.76, ["Fly"] = 33.57, ["Ride"] = 27.99, ["Fly|Ride"] = 123.39, ["Neon"] = 38.07, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 289.13, ["Mega"] = 280.02, ["Mega|Ride"] = 374.69, ["Mega|Fly|Ride"] = 430.99}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 6.57, ["Fly"] = 57.1, ["Ride"] = 21.84, ["Fly|Ride"] = 56.33, ["Neon"] = 35.43, ["Neon|Fly"] = 86.63, ["Neon|Ride"] = 42.73, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 226.09, ["Mega|Ride"] = 259.9, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 39.38, ["Fly"] = 45.94, ["Ride"] = 35.41, ["Fly|Ride"] = 39.38, ["Neon"] = 71.91, ["Neon|Ride"] = 77.26, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 577.5, ["Mega|Ride"] = 357.93, ["Mega|Fly|Ride"] = 383.18}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 52.5, ["Ride"] = 101.07, ["Fly|Ride"] = 179.78, ["Neon"] = 248.82, ["Neon|Ride"] = 329.77, ["Neon|Fly|Ride"] = 517.92, ["Mega"] = 1155.11, ["Mega|Ride"] = 1011.55, ["Mega|Fly|Ride"] = 1072.67}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.93, ["Ride"] = 29.26, ["Fly|Ride"] = 43.32, ["Neon"] = 11.81, ["Neon|Ride"] = 61.82, ["Neon|Fly|Ride"] = 305.45, ["Mega"] = 77.32, ["Mega|Ride"] = 154.52, ["Mega|Fly|Ride"] = 280.22}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 3.92, ["Ride"] = 41.32, ["Fly|Ride"] = 65.62, ["Neon"] = 13.12, ["Neon|Ride"] = 62.28, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 122.21, ["Mega|Fly"] = 289.13, ["Mega|Ride"] = 210.09, ["Mega|Fly|Ride"] = 374.69}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 10.24, ["Fly"] = 71.34, ["Ride"] = 34.12, ["Fly|Ride"] = 1444.53, ["Neon"] = 52.49, ["Neon|Ride"] = 106.14, ["Neon|Fly|Ride"] = 633.66, ["Mega|Ride"] = 361.69, ["Mega|Fly|Ride"] = 430.99}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 12.21, ["Fly|Ride"] = 101.8, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 13.13, ["Neon|Fly|Ride"] = 58.48, ["Mega"] = 10.48, ["Mega|Fly"] = 65.63, ["Mega|Ride"] = 43.29, ["Mega|Fly|Ride"] = 86.63}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 78.75, ["Ride"] = 138.37, ["Fly|Ride"] = 319.46, ["Neon"] = 229.78, ["Neon|Fly"] = 2454.83, ["Neon|Ride"] = 307.88, ["Neon|Fly|Ride"] = 643.13, ["Mega"] = 1538.16, ["Mega|Ride"] = 898.1, ["Mega|Fly|Ride"] = 1051.57}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly|Ride"] = 108.94, ["Neon"] = 3.92, ["Neon|Ride"] = 51.98, ["Mega"] = 46.13, ["Mega|Ride"] = 101.8, ["Mega|Fly|Ride"] = 444.04}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 132.29, ["Neon"] = 13.11, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 32.82, ["Mega"] = 157.5, ["Mega|Ride"] = 418.51, ["Mega|Fly|Ride"] = 280.23}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 69.55, ["Ride"] = 145.57, ["Fly|Ride"] = 129.96, ["Neon"] = 266.44, ["Neon|Ride"] = 304.67, ["Neon|Fly|Ride"] = 497.78, ["Mega"] = 1190.06, ["Mega|Ride"] = 1299.43, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 72.22, ["Neon"] = 4.75, ["Neon|Ride"] = 24.76, ["Mega"] = 48.02, ["Mega|Ride"] = 113.61, ["Mega|Fly|Ride"] = 311.07}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 6.89}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 32.5, ["Fly|Ride"] = 39.38, ["Neon"] = 6.51, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 305.91, ["Mega"] = 52.5, ["Mega|Fly"] = 125.63, ["Mega|Ride"] = 99.73, ["Mega|Fly|Ride"] = 245.82}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 144.24, ["Ride"] = 202.51, ["Fly|Ride"] = 289.13, ["Neon"] = 523.69, ["Neon|Ride"] = 495.1, ["Neon|Fly|Ride"] = 723.19, ["Mega"] = 2408.26, ["Mega|Ride"] = 2598.85, ["Mega|Fly|Ride"] = 2493.75}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 4.73, ["Ride"] = 58.49, ["Neon"] = 24.92, ["Neon|Ride"] = 91.72, ["Neon|Fly|Ride"] = 136.45, ["Mega"] = 131.25, ["Mega|Ride"] = 153.79, ["Mega|Fly|Ride"] = 385.13}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.1, ["Fly"] = 72.57, ["Ride"] = 19.69, ["Neon"] = 5.24, ["Neon|Ride"] = 27.82, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 43.22, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 227.07}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 6.92, ["Ride"] = 24.44, ["Neon"] = 52.5, ["Neon|Ride"] = 97.47, ["Neon|Fly|Ride"] = 433.15, ["Mega"] = 361.69, ["Mega|Ride"] = 689.53, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 7.86, ["Fly"] = 103.47, ["Ride"] = 16.07, ["Neon"] = 94.22, ["Neon|Ride"] = 101.8, ["Neon|Fly|Ride"] = 127.03, ["Mega"] = 388.5, ["Mega|Fly|Ride"] = 447.93}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 24.15, ["Ride"] = 59.07, ["Fly|Ride"] = 289.13, ["Neon"] = 114.19, ["Neon|Ride"] = 169.32, ["Neon|Fly|Ride"] = 345.93, ["Mega"] = 336, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 676.14}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 147.92, ["Fly"] = 341.25, ["Ride"] = 224.05, ["Fly|Ride"] = 258, ["Neon"] = 652.47, ["Neon|Ride"] = 649.69, ["Neon|Fly|Ride"] = 548.96, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 6.57, ["Fly"] = 18.43, ["Ride"] = 16.05, ["Fly|Ride"] = 39.38, ["Neon"] = 27.3, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 32.79, ["Neon|Fly|Ride"] = 77.97, ["Mega"] = 722.28, ["Mega|Ride"] = 411.5, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 3.94, ["Ride"] = 23.61, ["Fly|Ride"] = 141.74, ["Neon"] = 16.94, ["Neon|Ride"] = 58.49, ["Neon|Fly|Ride"] = 216.59, ["Mega"] = 183.57, ["Mega|Ride"] = 152.25}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 6.56, ["Fly"] = 230.62, ["Ride"] = 23.63, ["Fly|Ride"] = 142.95, ["Neon"] = 78.75, ["Neon|Ride"] = 107.21, ["Mega"] = 303.21, ["Mega|Ride"] = 361.69, ["Mega|Fly|Ride"] = 644.31}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 38.77, ["Fly"] = 86.65, ["Ride"] = 60.38, ["Fly|Ride"] = 137.53, ["Neon"] = 150.93, ["Neon|Fly"] = 433.15, ["Neon|Ride"] = 234.89, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 909.61, ["Mega|Ride"] = 743.9, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 15.74, ["Neon"] = 143.07, ["Neon|Ride"] = 207.92, ["Mega"] = 838.14, ["Mega|Ride"] = 838.14, ["Mega|Fly|Ride"] = 612.29}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 280.88, ["Ride"] = 289.16, ["Fly|Ride"] = 459.38, ["Neon"] = 1181.25, ["Neon|Ride"] = 1299.43, ["Neon|Fly|Ride"] = 1359.75, ["Mega"] = 5486.79, ["Mega|Fly|Ride"] = 5375.78}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 27.57, ["Fly"] = 144.16, ["Ride"] = 32.43, ["Fly|Ride"] = 72.57, ["Neon"] = 129.96, ["Neon|Ride"] = 105.89, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 615.74, ["Mega|Ride"] = 461.23, ["Mega|Fly|Ride"] = 722.28}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 16.26, ["Ride"] = 13.01, ["Fly|Ride"] = 30.19, ["Neon"] = 2.1, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 16.06, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 23.63, ["Mega|Ride"] = 40.76, ["Mega|Fly|Ride"] = 120.22}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 5.25, ["Neon"] = 18.38, ["Neon|Ride"] = 69.96, ["Neon|Fly|Ride"] = 229.47, ["Mega"] = 152.24, ["Mega|Ride"] = 332.45, ["Mega|Fly|Ride"] = 340.16}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 7.76, ["Fly"] = 46.58, ["Ride"] = 36.75, ["Fly|Ride"] = 157.5, ["Neon"] = 14.44, ["Neon|Fly"] = 80.15, ["Neon|Ride"] = 37.91, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 96.8, ["Mega|Fly"] = 578.26, ["Mega|Ride"] = 181.93, ["Mega|Fly|Ride"] = 406.08}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 459.38, ["Ride"] = 578.25, ["Fly|Ride"] = 688.71, ["Neon|Ride"] = 2362.5, ["Neon|Fly|Ride"] = 1837.5, ["Mega|Fly|Ride"] = 4793.25}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 70.88, ["Ride"] = 15.73, ["Fly|Ride"] = 63.15, ["Neon"] = 15.01, ["Neon|Ride"] = 34.1, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 244.74, ["Mega|Fly|Ride"] = 316.98}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 9.85, ["Fly"] = 21.68, ["Ride"] = 21, ["Fly|Ride"] = 56.44, ["Neon"] = 43.34, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 115.32, ["Mega"] = 285.89, ["Mega|Fly"] = 276.94, ["Mega|Ride"] = 307.88, ["Mega|Fly|Ride"] = 760.18}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 3.92, ["Fly"] = 28.17, ["Ride"] = 30.19, ["Fly|Ride"] = 68.31, ["Neon"] = 13.13, ["Neon|Fly"] = 78.73, ["Neon|Ride"] = 40.09, ["Neon|Fly|Ride"] = 131.19, ["Mega"] = 100.74, ["Mega|Ride"] = 127.03, ["Mega|Fly|Ride"] = 307.88}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 55.13, ["Fly"] = 91.1, ["Ride"] = 59.07, ["Fly|Ride"] = 57.67, ["Neon"] = 216.59, ["Neon|Fly|Ride"] = 332.45, ["Mega|Ride"] = 845.25, ["Mega|Fly|Ride"] = 566.34}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 57.75, ["Neon"] = 7.82, ["Neon|Ride"] = 58.49, ["Neon|Fly|Ride"] = 210, ["Mega"] = 86.63, ["Mega|Ride"] = 194.93, ["Mega|Fly|Ride"] = 307.88}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 2.61, ["Fly"] = 52.49, ["Ride"] = 20.57, ["Fly|Ride"] = 62.28, ["Neon"] = 129.96, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 722.28, ["Mega|Ride"] = 389.84, ["Mega|Fly|Ride"] = 578.26}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 22.44, ["Fly|Ride"] = 72.57, ["Neon"] = 2.63, ["Neon|Ride"] = 31.42, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 124.89, ["Mega|Ride"] = 101.8, ["Mega|Fly|Ride"] = 313.85}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 6.43, ["Neon"] = 42, ["Mega"] = 202.17, ["Mega|Ride"] = 245.82}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 23.83, ["Ride"] = 143.59, ["Neon"] = 245.82, ["Mega"] = 331.42, ["Mega|Ride"] = 615.74, ["Mega|Fly|Ride"] = 1082.86}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 6.56, ["Fly"] = 33.57, ["Ride"] = 22.32, ["Fly|Ride"] = 52.5, ["Neon"] = 44.63, ["Neon|Ride"] = 69.2, ["Neon|Fly|Ride"] = 141.26, ["Mega"] = 615.74, ["Mega|Ride"] = 311.07, ["Mega|Fly|Ride"] = 721.19}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 223.13, ["Fly"] = 270.73, ["Ride"] = 241.5, ["Fly|Ride"] = 242.82, ["Neon"] = 1234.41, ["Neon|Ride"] = 3570, ["Neon|Fly|Ride"] = 866.25, ["Mega|Fly|Ride"] = 3995.25}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 15.72, ["Fly|Ride"] = 56.39, ["Neon"] = 36.75, ["Neon|Ride"] = 31.48, ["Neon|Fly|Ride"] = 186.81, ["Mega"] = 154.52, ["Mega|Ride"] = 284.95, ["Mega|Fly|Ride"] = 262.9}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 29.26, ["Fly|Ride"] = 116.82, ["Neon"] = 11.81, ["Neon|Ride"] = 43.34, ["Neon|Fly|Ride"] = 68.25, ["Mega"] = 105, ["Mega|Fly"] = 361.69, ["Mega|Ride"] = 145.11, ["Mega|Fly|Ride"] = 410.82}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 23.37, ["Ride"] = 91.8, ["Fly|Ride"] = 202.13, ["Neon"] = 88.66, ["Neon|Ride"] = 145.11, ["Neon|Fly|Ride"] = 282.18, ["Mega"] = 330.48, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 465.93}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 39.77, ["Ride"] = 70.93, ["Fly|Ride"] = 91.39, ["Neon"] = 249.38, ["Neon|Ride"] = 270.38, ["Neon|Fly|Ride"] = 445.47, ["Mega|Ride"] = 1460.9, ["Mega|Fly|Ride"] = 934.5}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 10.5, ["Fly"] = 64.3, ["Ride"] = 51.3, ["Fly|Ride"] = 139.59, ["Neon"] = 44.63, ["Neon|Ride"] = 68.18, ["Neon|Fly|Ride"] = 182.44, ["Mega"] = 236.25, ["Mega|Ride"] = 242.82, ["Mega|Fly|Ride"] = 350.44}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.59, ["Fly|Ride"] = 59.06, ["Neon"] = 15.73, ["Neon|Ride"] = 86.63}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 4.6, ["Ride"] = 38.06, ["Fly|Ride"] = 428.65, ["Neon"] = 16.99, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 126.09, ["Mega|Fly"] = 259.9, ["Mega|Ride"] = 145.11, ["Mega|Fly|Ride"] = 323.95}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 64.04, ["Fly"] = 108.3, ["Ride"] = 97.37, ["Neon"] = 151.77, ["Neon|Ride"] = 192.94, ["Neon|Fly|Ride"] = 276.29, ["Mega"] = 540.36, ["Mega|Ride"] = 515.99, ["Mega|Fly|Ride"] = 505.32}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.1, ["Neon"] = 5.25, ["Neon|Fly"] = 107.16, ["Neon|Ride"] = 91.87, ["Mega"] = 35.41, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 272.89}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.94, ["Ride"] = 302.11, ["Neon"] = 41.99, ["Neon|Ride"] = 722.28, ["Mega"] = 186.22, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 430.99}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1417.48, ["Fly"] = 1877.67, ["Ride"] = 1840.85, ["Fly|Ride"] = 2096.41, ["Neon|Fly|Ride"] = 4476.68, ["Mega|Fly|Ride"] = 14436.52}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 13.84, ["Ride"] = 39.37, ["Fly|Ride"] = 89.9, ["Neon"] = 61.69, ["Neon|Ride"] = 85.56, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 271.04, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 465.29}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 2.1, ["Fly"] = 77.26, ["Ride"] = 21.27, ["Fly|Ride"] = 92.24, ["Neon"] = 15.75, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 34.1, ["Neon|Fly|Ride"] = 101.32, ["Mega"] = 69.57, ["Mega|Ride"] = 86.4, ["Mega|Fly|Ride"] = 194.93}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 9.19, ["Ride"] = 46.13, ["Neon"] = 123.39, ["Neon|Ride"] = 289.13, ["Mega"] = 272.89}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 17.22, ["Fly|Ride"] = 433.15, ["Neon"] = 2.1, ["Neon|Ride"] = 24.94, ["Mega"] = 11.81, ["Mega|Ride"] = 47.65, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 78.75, ["Ride"] = 153.41, ["Fly|Ride"] = 262.5, ["Neon"] = 313.69, ["Neon|Ride"] = 355.95, ["Neon|Fly|Ride"] = 458.33, ["Mega"] = 1036.87, ["Mega|Ride"] = 1110.38, ["Mega|Fly|Ride"] = 1138.62}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 5.25, ["Ride"] = 21.18, ["Fly|Ride"] = 131.24, ["Neon"] = 22.98, ["Neon|Ride"] = 43.34, ["Neon|Fly|Ride"] = 129.96, ["Mega"] = 192.67, ["Mega|Ride"] = 229.31, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.1, ["Ride"] = 24.93, ["Neon"] = 9.19, ["Neon|Ride"] = 71.14, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 112.88, ["Mega|Ride"] = 330.93, ["Mega|Fly|Ride"] = 385.13}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 24.92, ["Fly"] = 58.45, ["Ride"] = 32.81, ["Fly|Ride"] = 108.4, ["Neon"] = 70.88, ["Neon|Fly"] = 216.59, ["Neon|Ride"] = 69.32, ["Neon|Fly|Ride"] = 142.95, ["Mega"] = 249.38, ["Mega|Ride"] = 320.52, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 3.94, ["Fly"] = 169.31, ["Ride"] = 26.24, ["Fly|Ride"] = 90.8, ["Neon"] = 26.25, ["Neon|Ride"] = 75.75, ["Neon|Fly|Ride"] = 115.88, ["Mega"] = 183.75, ["Mega|Ride"] = 149.89, ["Mega|Fly|Ride"] = 270.73}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 30.18, ["Ride"] = 108.4, ["Neon"] = 289.13, ["Neon|Ride"] = 523.69, ["Mega"] = 1076.95, ["Mega|Ride"] = 828.48, ["Mega|Fly|Ride"] = 1267.88}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 5.23, ["Ride"] = 67.6, ["Fly|Ride"] = 196.86, ["Neon"] = 13.13, ["Neon|Ride"] = 82.55, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 87.91, ["Mega|Ride"] = 137.74, ["Mega|Fly|Ride"] = 247.33}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 6.35, ["Fly"] = 65.63, ["Ride"] = 21.68, ["Fly|Ride"] = 52.5, ["Neon"] = 53.7, ["Neon|Ride"] = 43.34, ["Neon|Fly|Ride"] = 149.63, ["Mega"] = 277.94, ["Mega|Ride"] = 273, ["Mega|Fly|Ride"] = 357.36}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 150.94, ["Fly"] = 245.82, ["Ride"] = 176.53, ["Fly|Ride"] = 288.75, ["Neon"] = 769.09, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 576.19, ["Mega|Ride"] = 2540.06, ["Mega|Fly|Ride"] = 2152.5}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Ride"] = 17.33, ["Fly|Ride"] = 48.49, ["Neon"] = 6.56, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 82.64, ["Mega|Ride"] = 180.86, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.29, ["Fly"] = 14.44, ["Ride"] = 20.6, ["Fly|Ride"] = 58.49, ["Neon"] = 22.08, ["Neon|Ride"] = 30.81, ["Neon|Fly|Ride"] = 105, ["Mega"] = 157.5, ["Mega|Ride"] = 186.38, ["Mega|Fly|Ride"] = 231}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 15.81, ["Fly|Ride"] = 52.48, ["Neon"] = 2.1, ["Neon|Fly"] = 19.51, ["Neon|Ride"] = 16.26, ["Neon|Fly|Ride"] = 43.22, ["Mega"] = 11.75, ["Mega|Ride"] = 27.57, ["Mega|Fly|Ride"] = 76.13}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.56, ["Ride"] = 20.11, ["Neon"] = 3.29, ["Neon|Ride"] = 43.34, ["Neon|Fly|Ride"] = 77.26, ["Mega"] = 13.55, ["Mega|Ride"] = 38.75, ["Mega|Fly|Ride"] = 105.92}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 135.79, ["Ride"] = 28.17, ["Neon"] = 10.49, ["Neon|Ride"] = 104.35, ["Neon|Fly|Ride"] = 508.5, ["Mega"] = 181.93, ["Mega|Ride"] = 239.32}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 76.13, ["Ride"] = 315, ["Neon"] = 129.96, ["Neon|Ride"] = 597.19, ["Neon|Fly|Ride"] = 630, ["Mega"] = 774.38}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 15.02, ["Ride"] = 16.26, ["Fly|Ride"] = 45.5, ["Neon"] = 10.39, ["Neon|Fly"] = 21, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 129.96, ["Mega|Fly"] = 214.31, ["Mega|Ride"] = 107.44, ["Mega|Fly|Ride"] = 167.95}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 18.38, ["Fly|Ride"] = 76.13, ["Neon"] = 11.46, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 203.44, ["Mega|Fly"] = 129.96, ["Mega|Ride"] = 91.87, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 2.61, ["Fly"] = 129.94, ["Ride"] = 22.31, ["Fly|Ride"] = 78.75, ["Neon"] = 11.82, ["Neon|Ride"] = 36.84, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 78.36, ["Mega|Fly"] = 212.63, ["Mega|Ride"] = 96.05, ["Mega|Fly|Ride"] = 159.12}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 7.83, ["Ride"] = 101.79, ["Neon"] = 43.34, ["Neon|Ride"] = 91.95, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 282.9, ["Mega|Fly"] = 461.23, ["Mega|Ride"] = 581.44}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 27.57, ["Neon"] = 78.75, ["Mega"] = 267.75, ["Mega|Fly|Ride"] = 1299.43}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 61.9, ["Ride"] = 16.79, ["Fly|Ride"] = 61.68, ["Neon"] = 19.04, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 35.43, ["Neon|Fly|Ride"] = 115.32, ["Mega"] = 161.44, ["Mega|Ride"] = 145.1, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 14.43, ["Fly|Ride"] = 52.5, ["Neon"] = 10.5, ["Neon|Fly"] = 46.13, ["Neon|Ride"] = 33.12, ["Neon|Fly|Ride"] = 86.65, ["Mega"] = 289.16, ["Mega|Ride"] = 158.81, ["Mega|Fly|Ride"] = 224.44}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 189, ["Fly"] = 393.75, ["Ride"] = 249.36, ["Fly|Ride"] = 288.75, ["Neon"] = 1328.67, ["Neon|Ride"] = 1383.65, ["Neon|Fly|Ride"] = 1458.61, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 3.87, ["Fly|Ride"] = 108.3, ["Neon"] = 15.72, ["Neon|Ride"] = 58.49, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 85.32, ["Mega|Ride"] = 304.56, ["Mega|Fly|Ride"] = 361.69}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.1, ["Ride"] = 16.59, ["Fly|Ride"] = 61.66, ["Neon"] = 30.19, ["Neon|Ride"] = 36.84, ["Neon|Fly|Ride"] = 282.7, ["Mega"] = 141.75, ["Mega|Ride"] = 145.11, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 2.1, ["Neon"] = 28.61, ["Neon|Fly|Ride"] = 620.43, ["Mega"] = 155.95, ["Mega|Ride"] = 332.45, ["Mega|Fly|Ride"] = 849.85}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 16.17, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 27.33, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 19.42, ["Mega|Fly"] = 84, ["Mega|Ride"] = 27.57, ["Mega|Fly|Ride"] = 101.06}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 2.1, ["Fly"] = 36.45, ["Ride"] = 16.54, ["Fly|Ride"] = 91.58, ["Neon"] = 13.13, ["Neon|Ride"] = 32.79, ["Neon|Fly|Ride"] = 94.92, ["Mega"] = 137.17, ["Mega|Ride"] = 104.99, ["Mega|Fly|Ride"] = 219.17}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 8.68, ["Neon"] = 8.49, ["Neon|Ride"] = 289.13, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 64.67, ["Mega|Ride"] = 289.13, ["Mega|Fly|Ride"] = 575.01}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 76.13, ["Fly"] = 115.88, ["Ride"] = 105, ["Fly|Ride"] = 150.94, ["Neon|Ride"] = 721.19, ["Neon|Fly|Ride"] = 498.75, ["Mega|Ride"] = 3611.3, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 3.61, ["Fly"] = 78.75, ["Ride"] = 19.51, ["Neon"] = 18.38, ["Neon|Ride"] = 61.61, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 124.69, ["Mega|Ride"] = 150.94}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Neon"] = 5.52, ["Neon|Fly|Ride"] = 517.73, ["Mega"] = 45.94, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 85.31, ["Mega|Fly|Ride"] = 245.82}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 68.25, ["Fly"] = 210, ["Ride"] = 123.46, ["Fly|Ride"] = 220.92, ["Neon"] = 210, ["Neon|Ride"] = 262.85, ["Neon|Fly|Ride"] = 343.88, ["Mega"] = 575.01, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 669.21}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 17.31, ["Ride"] = 12.7, ["Fly|Ride"] = 55.31, ["Neon"] = 2.1, ["Neon|Fly"] = 38.06, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 41.08, ["Mega"] = 13.1, ["Mega|Ride"] = 31.4, ["Mega|Fly|Ride"] = 97.09}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 72.57, ["Neon"] = 2.1, ["Neon|Ride"] = 45.94, ["Mega"] = 22.28, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 76.23, ["Mega|Fly|Ride"] = 293.63}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Fly"] = 72.57, ["Ride"] = 40.68, ["Neon"] = 6.8, ["Neon|Fly|Ride"] = 154.52, ["Mega"] = 52.37, ["Mega|Ride"] = 104.98, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.61, ["Fly"] = 38.04, ["Ride"] = 32.79, ["Fly|Ride"] = 105, ["Neon"] = 15.75, ["Neon|Fly"] = 62.83, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 169.32, ["Mega"] = 84, ["Mega|Fly"] = 154.88, ["Mega|Ride"] = 94.5, ["Mega|Fly|Ride"] = 214.33}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 12.7, ["Fly|Ride"] = 31.03, ["Neon"] = 2.1, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 14.42, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 142.42}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 11.82, ["Ride"] = 105, ["Fly|Ride"] = 328.13, ["Neon|Fly"] = 154.52, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 430.99, ["Mega|Ride"] = 301.05, ["Mega|Fly|Ride"] = 519.78}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2743.13, ["Ride"] = 2583, ["Fly|Ride"] = 2811.38, ["Neon|Ride"] = 7875, ["Neon|Fly|Ride"] = 10676.88, ["Mega|Fly|Ride"] = 36095.61}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 37.65, ["Ride"] = 17.34, ["Fly|Ride"] = 44.56, ["Neon"] = 9.19, ["Neon|Fly"] = 23.07, ["Neon|Ride"] = 23.81, ["Neon|Fly|Ride"] = 64.32, ["Mega"] = 89.25, ["Mega|Fly"] = 108.3, ["Mega|Ride"] = 88.67, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.63, ["Neon"] = 13.12, ["Neon|Fly|Ride"] = 230.62, ["Mega"] = 72.19, ["Mega|Fly"] = 656.25, ["Mega|Ride"] = 322.88, ["Mega|Fly|Ride"] = 866.3}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 19.04, ["Ride"] = 32.81, ["Fly|Ride"] = 77.44, ["Neon"] = 129.94, ["Neon|Ride"] = 142.95, ["Mega"] = 1082.86, ["Mega|Ride"] = 389.84, ["Mega|Fly|Ride"] = 857.62}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 56.35, ["Ride"] = 175.87, ["Neon"] = 160.13, ["Neon|Ride"] = 461.23, ["Neon|Fly|Ride"] = 866.3, ["Mega"] = 769.09, ["Mega|Ride"] = 643.22, ["Mega|Fly|Ride"] = 519.78}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 140.18, ["Fly"] = 289.13, ["Ride"] = 208.53, ["Fly|Ride"] = 274.04, ["Neon"] = 1151.9, ["Neon|Ride"] = 960.09, ["Neon|Fly|Ride"] = 842.46, ["Mega"] = 6497.1, ["Mega|Fly|Ride"] = 2858.1}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 7.27, ["Ride"] = 30.19, ["Fly|Ride"] = 88.93, ["Neon"] = 13.11, ["Neon|Ride"] = 99.79, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 138.37, ["Mega|Fly"] = 151.61, ["Mega|Ride"] = 92.26, ["Mega|Fly|Ride"] = 433.13}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 7.86, ["Neon|Ride"] = 50.91, ["Mega"] = 72.57, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Fly"] = 105, ["Ride"] = 21, ["Neon"] = 5.24, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 105.67, ["Mega"] = 64.32, ["Mega|Fly"] = 154.52, ["Mega|Ride"] = 114.79, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 16.94, ["Neon|Ride"] = 1588.55, ["Mega"] = 446.15, ["Mega|Ride"] = 452.64, ["Mega|Fly|Ride"] = 437.73}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Ride"] = 37.91, ["Mega"] = 15.53, ["Mega|Fly"] = 81.22, ["Mega|Ride"] = 98.12}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 138.37, ["Fly|Ride"] = 169.32, ["Neon"] = 411.5, ["Neon|Ride"] = 409.5, ["Neon|Fly|Ride"] = 610.82, ["Mega"] = 1676.26, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 6.92, ["Neon|Ride"] = 128.63, ["Neon|Fly|Ride"] = 289.13, ["Mega"] = 81.22, ["Mega|Ride"] = 122.07}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 49.76, ["Ride"] = 74.82, ["Fly|Ride"] = 319.46, ["Neon"] = 289.13, ["Neon|Ride"] = 380.46, ["Neon|Fly|Ride"] = 432.08, ["Mega"] = 1444.53, ["Mega|Ride"] = 1588.55, ["Mega|Fly|Ride"] = 1311.19}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 19.51, ["Ride"] = 16.32, ["Fly|Ride"] = 86.63, ["Neon"] = 2.77, ["Neon|Fly"] = 72.57, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 101.72, ["Mega"] = 34.13, ["Mega|Ride"] = 136.07, ["Mega|Fly|Ride"] = 115.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.1, ["Ride"] = 2887.97, ["Neon"] = 11.81, ["Mega"] = 96.88, ["Mega|Ride"] = 181.68, ["Mega|Fly|Ride"] = 357}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 2.1, ["Fly"] = 86.65, ["Ride"] = 32.82, ["Fly|Ride"] = 131.25, ["Neon"] = 15.75, ["Neon|Ride"] = 94.22, ["Neon|Fly|Ride"] = 292.89, ["Mega"] = 115.43, ["Mega|Ride"] = 202.51, ["Mega|Fly|Ride"] = 275.05}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 498.75, ["Ride"] = 708.2, ["Fly|Ride"] = 717.94, ["Neon"] = 1375.5, ["Neon|Ride"] = 1233.75, ["Neon|Fly|Ride"] = 1660.32, ["Mega"] = 5775.92, ["Mega|Ride"] = 4614.28, ["Mega|Fly|Ride"] = 3574.18}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 27.57, ["Fly"] = 866.3, ["Ride"] = 39.38, ["Fly|Ride"] = 97.47, ["Neon"] = 207.84, ["Neon|Ride"] = 131.24, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1098.02, ["Mega|Ride"] = 962.07, ["Mega|Fly|Ride"] = 897.07}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 16.1, ["Fly|Ride"] = 39.38, ["Neon"] = 3.94, ["Neon|Ride"] = 23.21, ["Neon|Fly|Ride"] = 90.97, ["Mega"] = 111.56, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 157.49}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 7.88, ["Fly"] = 111.57, ["Ride"] = 34.13, ["Fly|Ride"] = 97.47, ["Neon"] = 35.43, ["Neon|Fly"] = 108.41, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 182.44, ["Mega"] = 184.52, ["Mega|Fly"] = 590.63, ["Mega|Ride"] = 281.87, ["Mega|Fly|Ride"] = 327.83}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.61, ["Ride"] = 19.28, ["Fly|Ride"] = 68.04, ["Neon"] = 67.14, ["Neon|Ride"] = 92.26, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 258.81, ["Mega|Ride"] = 268.55, ["Mega|Fly|Ride"] = 379.01}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 6.51, ["Neon"] = 19.51, ["Neon|Ride"] = 289.13, ["Mega"] = 40.69, ["Mega|Ride"] = 137.23, ["Mega|Fly|Ride"] = 160.28}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.1, ["Fly"] = 145.68, ["Ride"] = 15.31, ["Fly|Ride"] = 55.12, ["Neon"] = 10.84, ["Neon|Ride"] = 59.07, ["Mega"] = 202.51, ["Mega|Ride"] = 138.37, ["Mega|Fly|Ride"] = 433.15}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 114.19, ["Ride"] = 113.4, ["Fly|Ride"] = 212.63, ["Neon|Ride"] = 450.19, ["Neon|Fly|Ride"] = 564.38, ["Mega"] = 4150.91, ["Mega|Fly|Ride"] = 2944.27}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 45.94, ["Ride"] = 26.25, ["Neon"] = 193.85, ["Mega"] = 1155.41, ["Mega|Fly|Ride"] = 792.66}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 2743.95, ["Fly"] = 2767.29, ["Ride"] = 2287.9, ["Fly|Ride"] = 2272.79, ["Neon"] = 12994.17, ["Neon|Ride"] = 7533.89, ["Neon|Fly|Ride"] = 5381.25, ["Mega|Fly|Ride"] = 19950}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 154.39, ["Neon"] = 11.32, ["Neon|Fly"] = 68.23, ["Neon|Ride"] = 48.86, ["Neon|Fly|Ride"] = 188.27, ["Mega"] = 122.07, ["Mega|Ride"] = 108.3, ["Mega|Fly|Ride"] = 288.06}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 2.37, ["Ride"] = 24.92, ["Neon"] = 11.68, ["Neon|Ride"] = 25.38, ["Neon|Fly|Ride"] = 115.34, ["Mega"] = 79.01, ["Mega|Ride"] = 97.13, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1509.38, ["Fly"] = 1367.42, ["Ride"] = 1378.13, ["Fly|Ride"] = 1443.75, ["Neon"] = 4907.47, ["Neon|Fly|Ride"] = 3806.25, ["Mega"] = 17325.56, ["Mega|Ride"] = 16387.82, ["Mega|Fly|Ride"] = 12621}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 62.35, ["Neon"] = 283.7, ["Neon|Ride"] = 866.3, ["Neon|Fly|Ride"] = 1076.95, ["Mega|Ride"] = 1155.41, ["Mega|Fly|Ride"] = 847.67}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 2.1, ["Ride"] = 38.99, ["Fly|Ride"] = 52.5, ["Neon"] = 15.75, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 115.88, ["Mega"] = 129.96, ["Mega|Ride"] = 283.73, ["Mega|Fly|Ride"] = 364.23}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Neon"] = 3.39, ["Neon|Fly"] = 36.75, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 115.88, ["Mega"] = 17.82}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 84.09, ["Ride"] = 118.13, ["Neon"] = 505.71, ["Neon|Ride"] = 701.7, ["Neon|Fly|Ride"] = 996.23, ["Mega"] = 8662.79, ["Mega|Fly|Ride"] = 5571.08}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 7.86, ["Neon|Ride"] = 41.99, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 70.86, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 289.13}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 76.13, ["Ride"] = 190.32, ["Neon"] = 376.85, ["Neon|Ride"] = 427.74, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 1844.87, ["Mega|Ride"] = 2493.75}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 4.19, ["Fly"] = 98.44, ["Ride"] = 24.92, ["Neon"] = 72.57, ["Neon|Ride"] = 70.35, ["Neon|Fly|Ride"] = 223.7, ["Mega"] = 110.25, ["Mega|Fly|Ride"] = 214.48}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 261.43, ["Ride"] = 337.32, ["Fly|Ride"] = 576.1, ["Neon|Ride"] = 1191.75, ["Neon|Fly|Ride"] = 1233.11, ["Mega|Fly|Ride"] = 3997.55}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.82, ["Fly"] = 91.77, ["Ride"] = 24.9, ["Fly|Ride"] = 92.26, ["Neon"] = 15.22, ["Neon|Ride"] = 50.91, ["Neon|Fly|Ride"] = 131.67, ["Mega"] = 200.65, ["Mega|Ride"] = 114.63, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 19.51, ["Ride"] = 16, ["Fly|Ride"] = 38.07, ["Neon"] = 3.87, ["Neon|Fly"] = 38.07, ["Neon|Ride"] = 19.67, ["Neon|Fly|Ride"] = 59.01, ["Mega"] = 36.75, ["Mega|Fly"] = 49.81, ["Mega|Ride"] = 59.97, ["Mega|Fly|Ride"] = 115.88}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 859.8, ["Fly"] = 1155.41, ["Ride"] = 1028.71, ["Fly|Ride"] = 1107.77, ["Neon"] = 4496.83, ["Neon|Fly|Ride"] = 6150.26, ["Mega|Fly|Ride"] = 18770.07}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.5, ["Ride"] = 60.88, ["Neon"] = 17.31, ["Mega"] = 113.92, ["Mega|Ride"] = 192.71, ["Mega|Fly|Ride"] = 302.54}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 6.2, ["Ride"] = 32.5, ["Fly|Ride"] = 145.11, ["Neon"] = 26, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 51.19, ["Neon|Fly|Ride"] = 105, ["Mega"] = 131.8, ["Mega|Ride"] = 200.65, ["Mega|Fly|Ride"] = 296.92}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 49.88, ["Fly"] = 61.69, ["Ride"] = 47.25, ["Fly|Ride"] = 78.75, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 216.57, ["Neon|Fly|Ride"] = 213.51, ["Mega|Fly|Ride"] = 989.73}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 19.28, ["Fly"] = 65.63, ["Ride"] = 37.07, ["Fly|Ride"] = 98.44, ["Neon"] = 52.48, ["Neon|Ride"] = 61.62, ["Neon|Fly|Ride"] = 120.75, ["Mega"] = 419.07, ["Mega|Ride"] = 430.99, ["Mega|Fly|Ride"] = 402.83}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 58.49, ["Fly"] = 91.88, ["Ride"] = 47.25, ["Fly|Ride"] = 393.75, ["Neon"] = 91.25, ["Neon|Ride"] = 129.96, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 866.3, ["Mega|Ride"] = 505.71, ["Mega|Fly|Ride"] = 635.65}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 186.81, ["Fly|Ride"] = 152.29, ["Neon"] = 2.1, ["Neon|Ride"] = 91.1, ["Mega"] = 16.26, ["Mega|Ride"] = 85.72, ["Mega|Fly|Ride"] = 145.11}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 43.22, ["Fly"] = 64.99, ["Ride"] = 44.6, ["Fly|Ride"] = 95.71, ["Neon"] = 259.9, ["Neon|Ride"] = 245.42, ["Neon|Fly|Ride"] = 321.03, ["Mega"] = 3465.12, ["Mega|Ride"] = 2165.71, ["Mega|Fly|Ride"] = 863.63}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.63, ["Fly"] = 748.33, ["Ride"] = 18.5, ["Fly|Ride"] = 113.02, ["Neon"] = 39.22, ["Neon|Ride"] = 47.65}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 48.57, ["Ride"] = 18.36, ["Fly|Ride"] = 39.38, ["Neon"] = 27.41, ["Neon|Fly"] = 144.38, ["Neon|Ride"] = 41.16, ["Mega"] = 538.97}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 2.1, ["Ride"] = 42.87, ["Neon"] = 14.44, ["Neon|Fly|Ride"] = 560.93, ["Mega"] = 187.69, ["Mega|Ride"] = 131.25}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 21, ["Fly"] = 179.86, ["Ride"] = 38.06, ["Fly|Ride"] = 541.44, ["Neon"] = 83.65, ["Neon|Ride"] = 166.68, ["Neon|Fly|Ride"] = 131.25, ["Mega|Ride"] = 628.89, ["Mega|Fly|Ride"] = 528.94}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 36.84, ["Neon"] = 21.67, ["Neon|Ride"] = 86.65, ["Mega"] = 134.82, ["Mega|Ride"] = 145.11}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 27.99, ["Neon"] = 2.1, ["Neon|Ride"] = 20.58, ["Mega"] = 11.82, ["Mega|Fly|Ride"] = 129.96}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 39.37, ["Neon"] = 2.1, ["Neon|Ride"] = 26.73, ["Neon|Fly|Ride"] = 135.29, ["Mega"] = 12.73, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 1471.28, ["Ride"] = 14.43, ["Fly|Ride"] = 52.5, ["Neon"] = 4.86, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 18.67, ["Neon|Fly|Ride"] = 86.65, ["Mega"] = 53.82, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 109.55}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.63, ["Ride"] = 28.88, ["Fly|Ride"] = 5188.63, ["Neon"] = 17.07, ["Mega"] = 255.55}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 25.41, ["Ride"] = 14.96, ["Fly|Ride"] = 40.68, ["Neon"] = 15.75, ["Neon|Fly"] = 245.82, ["Neon|Ride"] = 36.81, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 230.35, ["Mega|Fly|Ride"] = 272.98}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 59.05, ["Fly|Ride"] = 541.44, ["Neon"] = 259.9, ["Neon|Ride"] = 225.24, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 1444.53, ["Mega|Ride"] = 1112.09, ["Mega|Fly|Ride"] = 1155.41}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 16.85, ["Ride"] = 15.38, ["Fly|Ride"] = 55.95, ["Neon"] = 2.1, ["Neon|Fly"] = 20.69, ["Neon|Ride"] = 16.52, ["Neon|Fly|Ride"] = 48.57, ["Mega"] = 27.57, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 100.33}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 6.55, ["Fly"] = 57.85, ["Ride"] = 24.93, ["Fly|Ride"] = 80.15, ["Neon"] = 37.91, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 37.02, ["Neon|Fly|Ride"] = 105, ["Mega"] = 236.25, ["Mega|Ride"] = 196.77, ["Mega|Fly|Ride"] = 221.81}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 27.68, ["Fly"] = 27.56, ["Ride"] = 21.77, ["Fly|Ride"] = 67.14, ["Neon"] = 71.35, ["Neon|Fly"] = 153.57, ["Neon|Ride"] = 52.45, ["Neon|Fly|Ride"] = 123.46, ["Mega"] = 328.13, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 321.56}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 2.61, ["Fly"] = 140.43, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 10.48, ["Neon|Fly"] = 77.26, ["Neon|Ride"] = 54.15, ["Neon|Fly|Ride"] = 230.62, ["Mega"] = 177.19, ["Mega|Ride"] = 181.01, ["Mega|Fly|Ride"] = 427.83}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 14.44, ["Fly|Ride"] = 47.25, ["Neon"] = 3.83, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 18.19, ["Neon|Fly|Ride"] = 51, ["Mega"] = 32.82, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 53.6, ["Mega|Fly|Ride"] = 112.28}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 2.1, ["Ride"] = 26.84, ["Neon"] = 14.67, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 216.59, ["Mega"] = 128, ["Mega|Fly"] = 735, ["Mega|Ride"] = 132.57, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1154.99, ["Ride"] = 1378.13, ["Fly|Ride"] = 1409.63, ["Neon"] = 3611.3, ["Neon|Fly|Ride"] = 2887.5, ["Mega|Fly|Ride"] = 7389.38}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 76, ["Ride"] = 108.4, ["Neon"] = 255.7, ["Neon|Ride"] = 315.06, ["Neon|Fly|Ride"] = 419.07, ["Mega"] = 3147.38, ["Mega|Ride"] = 1150, ["Mega|Fly|Ride"] = 1328.31}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 63.5, ["Ride"] = 131.25, ["Fly|Ride"] = 154.52, ["Neon"] = 7.88, ["Neon|Fly"] = 95.3, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 315, ["Mega"] = 59.07, ["Mega|Fly"] = 196.88, ["Mega|Fly|Ride"] = 433.15}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 42, ["Ride"] = 87.94, ["Fly|Ride"] = 163.53, ["Neon"] = 152.25, ["Neon|Ride"] = 160.13, ["Neon|Fly|Ride"] = 285.89, ["Mega"] = 866.3, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 1025.47}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.03, ["Ride"] = 24.36, ["Neon"] = 18.36, ["Neon|Ride"] = 61.32, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 115.77, ["Mega|Ride"] = 231.74, ["Mega|Fly|Ride"] = 225.24}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 275.63, ["Fly"] = 922.44, ["Ride"] = 325.45, ["Fly|Ride"] = 367.89, ["Neon|Ride"] = 1299.38, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 4750.46}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Fly|Ride"] = 184.5, ["Neon"] = 10.5, ["Neon|Ride"] = 95.3, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 94.22, ["Mega|Fly"] = 289.13, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 433.15}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 17.05}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 14.44, ["Ride"] = 24.92, ["Neon"] = 76.06, ["Neon|Ride"] = 137.53, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 574.23, ["Mega|Ride"] = 368.99, ["Mega|Fly|Ride"] = 385.13}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 42.11, ["Fly|Ride"] = 101.8, ["Neon"] = 15.74, ["Mega"] = 175.44, ["Mega|Ride"] = 216.59}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 16.26, ["Ride"] = 12.69, ["Fly|Ride"] = 29.87, ["Neon"] = 2.1, ["Neon|Fly"] = 14.44, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 43.34, ["Mega"] = 32.82, ["Mega|Ride"] = 35.43, ["Mega|Fly|Ride"] = 56.33}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5446.71, ["Ride"] = 5446.88, ["Fly|Ride"] = 5217.19, ["Neon"] = 32485.4, ["Neon|Ride"] = 20624.99, ["Neon|Fly|Ride"] = 22138.13, ["Mega|Fly|Ride"] = 86483.69}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 18.06, ["Ride"] = 46.13, ["Neon"] = 93.17, ["Mega"] = 483.67, ["Mega|Ride"] = 259.9, ["Mega|Fly|Ride"] = 293.4}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 23.83, ["Ride"] = 19.06, ["Fly|Ride"] = 51.8, ["Neon"] = 10.49, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 81.47, ["Mega"] = 142.95, ["Mega|Ride"] = 227.41, ["Mega|Fly|Ride"] = 235.38}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 557.82, ["Fly"] = 840, ["Ride"] = 585.8, ["Fly|Ride"] = 656.25, ["Neon"] = 2613.94, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1680, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 10828.48}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 2.63, ["Neon"] = 17.07, ["Neon|Ride"] = 145.69, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 103.79, ["Mega|Ride"] = 171.47, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 3.93, ["Fly"] = 15.75, ["Ride"] = 86.65, ["Neon"] = 289.13, ["Neon|Ride"] = 289.13, ["Neon|Fly|Ride"] = 14438.69, ["Mega"] = 262.5, ["Mega|Ride"] = 360.93, ["Mega|Fly|Ride"] = 644.31}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 20.35, ["Fly|Ride"] = 62.27, ["Neon"] = 4.87, ["Neon|Ride"] = 24.93, ["Neon|Fly|Ride"] = 233.63, ["Mega"] = 39.37, ["Mega|Ride"] = 85.35, ["Mega|Fly|Ride"] = 151.6}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 760.73, ["Ride"] = 759.94, ["Fly|Ride"] = 856.4, ["Neon|Ride"] = 3228.49, ["Neon|Fly|Ride"] = 2204.99, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 6.56, ["Fly"] = 72.57, ["Ride"] = 70.8, ["Fly|Ride"] = 52.5, ["Neon"] = 15.75, ["Neon|Ride"] = 85.56, ["Neon|Fly|Ride"] = 144.24, ["Mega"] = 118.13, ["Mega|Ride"] = 150.33, ["Mega|Fly|Ride"] = 277.23}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 7.88, ["Fly"] = 72.57, ["Ride"] = 34.67, ["Fly|Ride"] = 75.81, ["Neon"] = 15.74, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 127.32, ["Mega"] = 149.63, ["Mega|Ride"] = 174.57, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Fly|Ride"] = 49.3, ["Neon"] = 12.96, ["Neon|Ride"] = 23.25, ["Neon|Fly|Ride"] = 74.6, ["Mega"] = 122.07, ["Mega|Ride"] = 149.45, ["Mega|Fly|Ride"] = 319.46}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 26.78, ["Ride"] = 61.69, ["Fly|Ride"] = 433.15, ["Neon"] = 307.88, ["Neon|Fly"] = 361.69, ["Neon|Ride"] = 115.88, ["Mega|Fly|Ride"] = 693.05}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Fly|Ride"] = 128.57, ["Neon"] = 3.68, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 145.11, ["Neon|Fly|Ride"] = 323.79, ["Mega"] = 28.88, ["Mega|Ride"] = 87.94, ["Mega|Fly|Ride"] = 272.13}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 507.25, ["Ride"] = 556.87, ["Fly|Ride"] = 649.73, ["Neon"] = 2966.25, ["Neon|Ride"] = 2743.95, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 45.86, ["Neon"] = 9.19, ["Neon|Ride"] = 58.49, ["Neon|Fly|Ride"] = 262.49, ["Mega"] = 64.32, ["Mega|Ride"] = 160.28, ["Mega|Fly|Ride"] = 575.01}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Neon"] = 2.6, ["Neon|Ride"] = 141.75, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 32.82, ["Mega|Ride"] = 90.97, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Ride"] = 29.33, ["Neon"] = 3.82, ["Neon|Ride"] = 45.94, ["Mega"] = 36.75, ["Mega|Fly"] = 106.14, ["Mega|Ride"] = 64.99, ["Mega|Fly|Ride"] = 129.96}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 4.62, ["Ride"] = 68.25, ["Fly|Ride"] = 108.3, ["Neon"] = 13.13, ["Neon|Ride"] = 43.34}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 35.44, ["Fly"] = 246.77, ["Ride"] = 45.94, ["Fly|Ride"] = 118.13, ["Neon"] = 78.75, ["Neon|Fly"] = 433.15, ["Neon|Ride"] = 117.08, ["Neon|Fly|Ride"] = 309.11, ["Mega"] = 353.22, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 471.19}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 22.32, ["Ride"] = 72.19, ["Fly|Ride"] = 207.47, ["Neon"] = 77.44, ["Neon|Ride"] = 129.94, ["Neon|Fly|Ride"] = 210, ["Mega"] = 418.69, ["Mega|Ride"] = 530.39, ["Mega|Fly|Ride"] = 765.59}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 29.26, ["Ride"] = 15.74, ["Fly|Ride"] = 32.82, ["Neon"] = 18.38, ["Neon|Fly"] = 151.07, ["Neon|Ride"] = 25.39, ["Neon|Fly|Ride"] = 64.99, ["Mega"] = 439.04, ["Mega|Ride"] = 200.63, ["Mega|Fly|Ride"] = 490.88}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 14.44, ["Fly"] = 2916.38, ["Ride"] = 29.93, ["Neon"] = 204.57, ["Mega"] = 415.1, ["Mega|Ride"] = 721.19, ["Mega|Fly|Ride"] = 508.5}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Ride"] = 20.67, ["Fly|Ride"] = 262.23, ["Neon"] = 10.5, ["Neon|Ride"] = 21.8, ["Neon|Fly|Ride"] = 108.3, ["Mega"] = 49.88, ["Mega|Ride"] = 108.4, ["Mega|Fly|Ride"] = 285.89}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 36.75, ["Fly"] = 145.11, ["Ride"] = 40.69, ["Fly|Ride"] = 61.89, ["Neon"] = 101.8, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 289.13, ["Mega"] = 1050, ["Mega|Ride"] = 519.78, ["Mega|Fly|Ride"] = 518.44}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 65.63, ["Neon"] = 134.24, ["Mega"] = 555.01, ["Mega|Ride"] = 660.55, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 45.94, ["Fly"] = 99.75, ["Ride"] = 97.54, ["Fly|Ride"] = 272.35, ["Neon"] = 309.99, ["Neon|Fly"] = 435.32, ["Neon|Ride"] = 354.17, ["Neon|Fly|Ride"] = 498.75, ["Mega|Ride"] = 1527.91, ["Mega|Fly|Ride"] = 1341.78}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 73.96, ["Ride"] = 179.78, ["Fly|Ride"] = 289.13, ["Neon"] = 246.75, ["Neon|Ride"] = 433.15, ["Neon|Fly|Ride"] = 334.36, ["Mega"] = 684.73, ["Mega|Ride"] = 775.9, ["Mega|Fly|Ride"] = 947.51}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 24.19, ["Ride"] = 93.76, ["Neon"] = 101.8, ["Neon|Ride"] = 131.25, ["Mega"] = 1050, ["Mega|Ride"] = 409.53, ["Mega|Fly|Ride"] = 690.38}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 5.25, ["Fly"] = 43.34, ["Ride"] = 24.4, ["Fly|Ride"] = 86.65, ["Neon"] = 40.01, ["Neon|Fly"] = 420, ["Neon|Ride"] = 79.68, ["Neon|Fly|Ride"] = 145.11, ["Mega"] = 493.79, ["Mega|Ride"] = 300.57, ["Mega|Fly|Ride"] = 748.17}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.74, ["Ride"] = 14.65, ["Fly|Ride"] = 39.38, ["Neon"] = 3.72, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 53.81, ["Mega"] = 48.28, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 1535.79}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 26.22, ["Ride"] = 68.25, ["Fly|Ride"] = 210, ["Neon"] = 119.44, ["Neon|Ride"] = 107.2, ["Neon|Fly|Ride"] = 321.71, ["Mega"] = 393.75, ["Mega|Ride"] = 361.69, ["Mega|Fly|Ride"] = 560.93}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Fly"] = 21.68, ["Ride"] = 56.44, ["Neon"] = 2.63, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 98.1, ["Mega"] = 27.28, ["Mega|Ride"] = 69.21, ["Mega|Fly|Ride"] = 361.69}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 26.1, ["Ride"] = 70.52, ["Fly|Ride"] = 180.86, ["Neon"] = 137.82, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 548.42, ["Mega|Ride"] = 620.72, ["Mega|Fly|Ride"] = 567.42}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 15.73, ["Mega|Ride"] = 100.44}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.91, ["Mega"] = 29.26, ["Mega|Ride"] = 129.96, ["Mega|Fly|Ride"] = 375.76}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 123.38, ["Ride"] = 115.32, ["Fly|Ride"] = 288.06, ["Neon"] = 472.5, ["Neon|Ride"] = 557.68, ["Neon|Fly|Ride"] = 646.91, ["Mega"] = 2367.12, ["Mega|Ride"] = 6341.67, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 17.34, ["Ride"] = 19.29, ["Fly|Ride"] = 153.71, ["Neon"] = 7.88, ["Neon|Ride"] = 24.82, ["Mega"] = 67.13, ["Mega|Ride"] = 144.37, ["Mega|Fly|Ride"] = 207.92}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Ride"] = 17.05, ["Fly|Ride"] = 86.62, ["Neon"] = 4.55, ["Neon|Ride"] = 28.17, ["Neon|Fly|Ride"] = 107.14, ["Mega"] = 35.44, ["Mega|Fly"] = 77.98, ["Mega|Ride"] = 102.64, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 21.68, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 30.19, ["Mega|Ride"] = 62.25, ["Mega|Fly|Ride"] = 272.62}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 32.81, ["Neon"] = 3.81, ["Neon|Ride"] = 72.57, ["Mega"] = 37.91, ["Mega|Ride"] = 322.83, ["Mega|Fly|Ride"] = 722.28}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 24.93, ["Ride"] = 106.32, ["Fly|Ride"] = 307.88, ["Neon"] = 281.65, ["Neon|Ride"] = 318.73, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1383.65, ["Mega|Ride"] = 1034.14, ["Mega|Fly|Ride"] = 1862.51}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 3.94, ["Ride"] = 26, ["Neon"] = 19.51, ["Neon|Ride"] = 108.3, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 115.27, ["Mega|Ride"] = 129.96}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 461.23, ["Ride"] = 485.63, ["Fly|Ride"] = 615.74, ["Neon"] = 3031.98, ["Neon|Ride"] = 1723.91, ["Neon|Fly|Ride"] = 1299.43, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 70.75}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 43.19}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 20.33}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 28.17}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 39.37}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 68.25}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 12.89}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 5.25}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 213.94}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 21}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 65.63}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.43}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 6.3}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 918.75}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 5.24}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 10.17}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 8.88}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 4.64}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 12.84}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 721.88}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 651.71}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 11.06}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1223.85}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 57.7}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 16.26}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 14.13}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 39.15}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 315}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 23.63}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 11.53}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 31.46}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 5.77}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 14.41}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.1}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 10.49}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 28.59}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 6.55}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 2.1}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1516.01}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 77.44}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 221.82}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 6.45}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 8.81}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 8.99}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 41.91}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 157.49}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 9.19}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 9.22}},
    ["rbxassetid://1265129435"] = {name = "Gold Snowboard", prices = {["default"] = 405}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 11529.13}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 14.11}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 10.82}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 24.94}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 9.18}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 130.92}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 31.5}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 9.19}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 25.72}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 9.18}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 328.13}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.89}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 14.41}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 86.18}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 196.69}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 3.92}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 7.87}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 23.02}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 153.57}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 64.3}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 99.64}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 922.44}},
    ["rbxassetid://1509338320"] = {name = "Neon Blue Scooter", prices = {["default"] = 42}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 41.68}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 31.12}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 32.82}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 23.56}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 24.92}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 110.25}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 151.08}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 27.57}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 32.82}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 35.44}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 28.88}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 64.32}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 5197.5}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 9.18}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 7.76}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 5.81}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 23.62}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 38.26}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.1}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 101.8}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 3.2}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 5.2}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 705.1}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1130.1}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 8.09}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 420}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 9.19}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.1}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 26.25}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 85.32}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 46.68}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 91.69}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 13.12}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 2.1}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 9.9}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.68}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 51.19}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 2.1}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 3.29}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 3.87}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 15.74}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 191.63}},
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
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 2625}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 46.6}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 7.88}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 10.85}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 13.13}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 11.53}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 5.5}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 3.93}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 26.25}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 26.23}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 22.32}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 6.43}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.1}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 5.13}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 10.48}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 13.13}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 6.57}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 4.47}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 3.87}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6628.13}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 23.87}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 28.88}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 4.15}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 14.43}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 6.56}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 5.17}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 4.93}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 43}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 28.59}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.54}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 3941.33}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 52.42}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 40.69}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 3.86}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 147.27}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.33}},
    ["rbxassetid://1555807694"] = {name = "Hugging Egg", prices = {["default"] = 459.38}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 10.84}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 6.51}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.35}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 23.83}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 13.79}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 2.3}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.93}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 5.18}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 3.89}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 11.82}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 65.63}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 272.93}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 9.77}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 17.98}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.52}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 11.79}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1157.61}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 27.55}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 7.77}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.08}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 15.49}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 12.69}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 8.4}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 7.87}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 3.94}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 22.19}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 23.83}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.13}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 2.63}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 30.19}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 4.87}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 17.07}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 5.87}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 5.17}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 3.86}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 9.23}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 71.48}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 5.93}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 4.09}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 61.69}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 17.07}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 3.94}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 19.69}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 5.17}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 104.56}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 8.45}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 104.27}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 8.7}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1689.19}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 304.5}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 4.62}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 27.56}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 71.45}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 13.8}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.91}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 61.73}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 3.86}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 3.56}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 3.87}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 8.21}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 6.57}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 60.66}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.12}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 101.8}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 6.45}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 7.34}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 43.34}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 29.26}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 14.6}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 122.06}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 5.13}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.63}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 76.13}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 3.86}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 10.84}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 78.67}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 110.2}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 36.84}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 9.19}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 110.25}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 24.93}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 61.64}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 62.99}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 5.25}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 9.19}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 13.13}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 8.16}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.28}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 15.74}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 30.02}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 42}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 28.59}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 7.86}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 6.43}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 53.11}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 52.5}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 52.49}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 1776.45}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 7.86}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 47.23}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 578.26}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 28.41}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 16.06}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 11.68}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 9.19}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.31}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 236.25}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 60.33}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 118.13}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 65.56}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 328.13}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.35}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 58.41}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1011.4}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 157.5}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 8.65}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 1516.16}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 433.15}},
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