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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 315, ["Fly"] = 857.2, ["Ride"] = 392.44, ["Fly|Ride"] = 551.25, ["Neon"] = 9187.5, ["Neon|Ride"] = 3885, ["Neon|Fly|Ride"] = 2857.64, ["Mega"] = 9094.32, ["Mega|Fly|Ride"] = 9738.74}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 390.52, ["Fly"] = 500.39, ["Ride"] = 383.25, ["Fly|Ride"] = 373.64, ["Neon|Ride"] = 2047.5, ["Neon|Fly|Ride"] = 2101.18, ["Mega|Fly|Ride"] = 7143.54}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 4528.13, ["Ride"] = 5906.25, ["Fly|Ride"] = 4707.94, ["Neon|Fly|Ride"] = 20287.35, ["Mega|Fly|Ride"] = 64288.59}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 111.38, ["Ride"] = 183.75, ["Fly|Ride"] = 328.13, ["Neon"] = 787.5, ["Neon|Ride"] = 900.17, ["Neon|Fly|Ride"] = 714.7, ["Mega|Fly|Ride"] = 3246.16}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 525, ["Fly"] = 642.91, ["Ride"] = 525, ["Fly|Ride"] = 577.49, ["Neon|Ride"] = 2147.52, ["Neon|Fly|Ride"] = 1490.55, ["Mega|Fly|Ride"] = 6490.32}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.46, ["Ride"] = 31.16, ["Fly|Ride"] = 90.43, ["Neon"] = 30.29, ["Neon|Ride"] = 90.81, ["Neon|Fly|Ride"] = 286.1, ["Mega"] = 177.19, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 2.1, ["Fly"] = 42.88, ["Ride"] = 22.32, ["Fly|Ride"] = 64.31, ["Neon"] = 18.2, ["Neon|Ride"] = 38.03, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 157.5, ["Mega|Ride"] = 143.19, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 113.58, ["Ride"] = 127.76, ["Fly|Ride"] = 144.38, ["Neon"] = 428.66, ["Neon|Fly"] = 857.3, ["Neon|Ride"] = 426.24, ["Neon|Fly|Ride"] = 409.5, ["Mega"] = 1886.89, ["Mega|Fly|Ride"] = 1443.75}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 31.17, ["Fly"] = 1000.77, ["Ride"] = 36.74, ["Fly|Ride"] = 80.07, ["Neon"] = 223.13, ["Neon|Ride"] = 171.94, ["Neon|Fly|Ride"] = 236.24, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 707.44}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 25.73, ["Fly"] = 52.5, ["Ride"] = 30.29, ["Fly|Ride"] = 57.83, ["Neon"] = 114.66, ["Neon|Ride"] = 150.04, ["Neon|Fly|Ride"] = 187.98, ["Mega|Ride"] = 714.7, ["Mega|Fly|Ride"] = 619.33}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 50.37, ["Fly"] = 83.36, ["Ride"] = 30.19, ["Fly|Ride"] = 114.19, ["Neon"] = 231.84, ["Neon|Ride"] = 309.57, ["Neon|Fly|Ride"] = 256.1, ["Mega"] = 881.11, ["Mega|Ride"] = 887.19, ["Mega|Fly|Ride"] = 765.19}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 56.44}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 357.78, ["Fly"] = 442.82, ["Ride"] = 321.46, ["Fly|Ride"] = 410.81, ["Neon"] = 1277.07, ["Neon|Ride"] = 1275.75, ["Neon|Fly|Ride"] = 1049.92, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 104.97, ["Fly"] = 202.13, ["Ride"] = 101.61, ["Fly|Ride"] = 140.83, ["Neon"] = 1429.36, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 471.19, ["Mega|Fly|Ride"] = 1914.93}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Fly|Ride"] = 52.5, ["Neon"] = 14.39, ["Neon|Ride"] = 71.8, ["Mega"] = 118.13, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 208.74}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 120.68, ["Ride"] = 118.13, ["Fly|Ride"] = 139.74, ["Neon"] = 1143.29, ["Neon|Ride"] = 695.51, ["Neon|Fly|Ride"] = 458.07, ["Mega|Fly|Ride"] = 2165.63}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.63, ["Fly"] = 21, ["Ride"] = 17.07, ["Fly|Ride"] = 39.38, ["Neon"] = 42.88, ["Neon|Ride"] = 57.88, ["Neon|Fly|Ride"] = 115.96, ["Mega"] = 171.6, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 2571.56}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 23.63, ["Ride"] = 39.38, ["Fly|Ride"] = 73.5, ["Neon"] = 124.69, ["Neon|Ride"] = 128.6, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 639.15, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 664.33}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 38.06}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 59.07, ["Ride"] = 99.75, ["Fly|Ride"] = 459.38, ["Neon"] = 521.82, ["Mega"] = 2001.54, ["Mega|Fly|Ride"] = 1793.51}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 7.87, ["Fly"] = 393.75, ["Ride"] = 26.23, ["Fly|Ride"] = 132.97, ["Neon"] = 59.07, ["Neon|Ride"] = 92.76, ["Neon|Fly|Ride"] = 338.61, ["Mega"] = 1785.39, ["Mega|Ride"] = 463.75, ["Mega|Fly|Ride"] = 614.25}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 38.59, ["Fly"] = 71.8, ["Ride"] = 44.55, ["Fly|Ride"] = 99.75, ["Neon"] = 390.03, ["Neon|Ride"] = 195.57, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 679.85}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 41.15, ["Ride"] = 89.77, ["Fly|Ride"] = 196.88, ["Neon"] = 208.95, ["Neon|Ride"] = 283.42, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1200.07, ["Mega|Ride"] = 1237.03, ["Mega|Fly|Ride"] = 1391.22}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 27.57, ["Ride"] = 34.13, ["Fly|Ride"] = 110.92, ["Neon"] = 96.46, ["Neon|Ride"] = 185.09, ["Neon|Fly|Ride"] = 408.19, ["Mega"] = 714.7, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 45.94, ["Ride"] = 68.8, ["Fly|Ride"] = 132.57, ["Neon"] = 178.53, ["Neon|Fly"] = 1143.41, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 182.16, ["Mega|Ride"] = 1203.42, ["Mega|Fly|Ride"] = 1131.5}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.93, ["Fly"] = 20.88, ["Ride"] = 21.38, ["Fly|Ride"] = 45.92, ["Neon"] = 17.07, ["Neon|Fly"] = 28.95, ["Neon|Ride"] = 32.89, ["Neon|Fly|Ride"] = 89.25, ["Mega"] = 194.25, ["Mega|Fly"] = 206.07, ["Mega|Ride"] = 292.17, ["Mega|Fly|Ride"] = 241.1}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 272.82, ["Ride"] = 229.17, ["Fly|Ride"] = 342.89, ["Neon|Ride"] = 1285.94, ["Neon|Fly|Ride"] = 1328.64, ["Mega"] = 10572.28, ["Mega|Fly|Ride"] = 4520.58}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 17.07, ["Ride"] = 34.13, ["Fly|Ride"] = 64.32, ["Neon"] = 143.59, ["Neon|Ride"] = 186.47, ["Neon|Fly|Ride"] = 265.75, ["Mega|Fly|Ride"] = 684.69}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.91, ["Fly"] = 38.06, ["Ride"] = 17.54, ["Fly|Ride"] = 35.44, ["Neon"] = 37.01, ["Neon|Ride"] = 60.38, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 287.91, ["Mega|Ride"] = 286.1, ["Mega|Fly|Ride"] = 417.38}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 64.32, ["Fly"] = 81.03, ["Ride"] = 68.25, ["Fly|Ride"] = 114.21, ["Neon"] = 280.38, ["Neon|Fly"] = 328.13, ["Neon|Ride"] = 262.49, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1172.21, ["Mega|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 14.42, ["Ride"] = 24.94, ["Fly|Ride"] = 115.5, ["Neon"] = 72.21, ["Neon|Ride"] = 143.6, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 526.11, ["Mega|Ride"] = 414.68, ["Mega|Fly|Ride"] = 450.03}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 146.99, ["Fly"] = 291.45, ["Ride"] = 171.3, ["Fly|Ride"] = 210, ["Neon"] = 1000.77, ["Neon|Ride"] = 572.25, ["Neon|Fly|Ride"] = 610.32, ["Mega"] = 6428.87, ["Mega|Ride"] = 2782.43, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 30.17}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 3.02, ["Fly"] = 27.53, ["Ride"] = 28.88, ["Fly|Ride"] = 53.82, ["Neon"] = 15.75, ["Neon|Fly"] = 5358.04, ["Neon|Ride"] = 71.8, ["Neon|Fly|Ride"] = 153.71, ["Mega"] = 104.9, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 125.99, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 321.46, ["Fly"] = 384.67, ["Ride"] = 339.94, ["Fly|Ride"] = 357.89, ["Neon"] = 2165.39, ["Neon|Ride"] = 2142.97, ["Neon|Fly|Ride"] = 1706.25, ["Mega"] = 12429.15, ["Mega|Ride"] = 52170.32, ["Mega|Fly|Ride"] = 6427.8}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 7.82, ["Ride"] = 28.88, ["Fly|Ride"] = 74.23, ["Neon"] = 41.99, ["Neon|Ride"] = 71.8, ["Neon|Fly|Ride"] = 178.95, ["Mega"] = 708.75, ["Mega|Fly"] = 1082.84, ["Mega|Ride"] = 521.82, ["Mega|Fly|Ride"] = 523.69}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 78.48, ["Ride"] = 77.64, ["Fly|Ride"] = 145.39, ["Neon"] = 444.68, ["Neon|Ride"] = 371.86, ["Neon|Fly|Ride"] = 551.25, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 1947.64}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 31.5}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 14.32, ["Ride"] = 49.3, ["Fly|Ride"] = 262.5, ["Neon"] = 144.51, ["Neon|Fly|Ride"] = 309.57, ["Mega"] = 611.63, ["Mega|Ride"] = 723.19, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 135.18, ["Ride"] = 131.25, ["Neon"] = 561.75, ["Neon|Ride"] = 944.1, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 2857.64, ["Mega|Fly|Ride"] = 2334.29}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 82.67, ["Fly"] = 171.45, ["Ride"] = 131.14, ["Fly|Ride"] = 155.34, ["Neon"] = 357.89, ["Neon|Ride"] = 341.25, ["Neon|Fly|Ride"] = 627.38, ["Mega"] = 1533.29, ["Mega|Ride"] = 1429.93, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 49.38}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 51.44, ["Fly"] = 113.25, ["Ride"] = 69.57, ["Fly|Ride"] = 84.3, ["Neon|Ride"] = 1143.41, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 4285.93, ["Mega|Fly|Ride"] = 1427.23}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 4.3, ["Fly"] = 41.74, ["Ride"] = 28.69, ["Fly|Ride"] = 64.31, ["Neon"] = 31.49, ["Neon|Ride"] = 70.88, ["Neon|Fly|Ride"] = 227.16, ["Mega"] = 189, ["Mega|Fly"] = 379.12, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 714}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 315, ["Fly"] = 400.75, ["Ride"] = 262.5, ["Fly|Ride"] = 321.96, ["Neon|Ride"] = 3857.79, ["Neon|Fly|Ride"] = 984.45, ["Mega|Fly|Ride"] = 5256.46}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 51.19, ["Fly"] = 71.8, ["Ride"] = 64.31, ["Fly|Ride"] = 122.16, ["Neon"] = 222.57, ["Neon|Fly"] = 428.66, ["Neon|Ride"] = 309.57, ["Neon|Fly|Ride"] = 308.7, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2315.25, ["Ride"] = 2916.38, ["Fly|Ride"] = 2613.19, ["Neon"] = 15456.63, ["Neon|Fly|Ride"] = 13912.1}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 29.89, ["Fly"] = 229.31, ["Ride"] = 42.88, ["Fly|Ride"] = 84.67, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 1928.68, ["Mega|Ride"] = 1068.25, ["Mega|Fly|Ride"] = 1143.29}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 57.62, ["Ride"] = 57.87, ["Fly|Ride"] = 100.74, ["Neon"] = 328.13, ["Neon|Ride"] = 463.75, ["Neon|Fly|Ride"] = 636.47, ["Mega"] = 6428.87, ["Mega|Ride"] = 1854.96, ["Mega|Fly|Ride"] = 2206.24}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 21.38, ["Fly"] = 49.86, ["Ride"] = 35.95, ["Fly|Ride"] = 100.74, ["Neon"] = 170.63, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 181.13, ["Mega"] = 2598.75, ["Mega|Ride"] = 740.83, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 7.76}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 49.87, ["Fly"] = 71.8, ["Ride"] = 52.5, ["Fly|Ride"] = 105, ["Neon"] = 364.31, ["Neon|Ride"] = 257.19, ["Neon|Fly|Ride"] = 472.54, ["Mega|Fly|Ride"] = 1000.77}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 39.32}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 247.61, ["Ride"] = 271.35, ["Fly|Ride"] = 341.24, ["Neon|Fly|Ride"] = 1227.19, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 418.69, ["Ride"] = 509.25, ["Fly|Ride"] = 504, ["Neon|Ride"] = 2428.27, ["Neon|Fly|Ride"] = 1535.63, ["Mega"] = 10714.77, ["Mega|Fly|Ride"] = 7816.44}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 9.19}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 34.78, ["Fly"] = 57.87, ["Ride"] = 39.37, ["Fly|Ride"] = 59.07, ["Neon"] = 200.41, ["Neon|Fly"] = 309.7, ["Neon|Ride"] = 150.5, ["Neon|Fly|Ride"] = 199.39, ["Mega|Ride"] = 853.13, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 7.86}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6174.32, ["Fly"] = 6428.87, ["Ride"] = 5873.63, ["Fly|Ride"] = 5250, ["Neon|Fly|Ride"] = 11156.25, ["Mega|Fly|Ride"] = 40002.52}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 5.24, ["Fly"] = 57.87, ["Ride"] = 19.69, ["Fly|Ride"] = 63, ["Neon"] = 53.59, ["Neon|Ride"] = 80.38, ["Neon|Fly|Ride"] = 232.32, ["Mega"] = 457.95, ["Mega|Ride"] = 765.83, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.82, ["Fly"] = 80.38, ["Ride"] = 27.57, ["Fly|Ride"] = 114.77, ["Neon"] = 125.99, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 714.7, ["Mega|Ride"] = 490.4, ["Mega|Fly|Ride"] = 286.1}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 97.52, ["Fly"] = 131.25, ["Ride"] = 91.87, ["Fly|Ride"] = 128.63, ["Neon|Ride"] = 526.18, ["Neon|Fly|Ride"] = 1546.57}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 7.44, ["Ride"] = 24.94, ["Fly|Ride"] = 143.59, ["Neon"] = 46.37, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 714.7, ["Mega"] = 459.38, ["Mega|Fly"] = 600.04, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 2099.99, ["Fly"] = 2117.85, ["Ride"] = 1572.38, ["Fly|Ride"] = 1640.63, ["Neon|Ride"] = 4019.45, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 35548.46, ["Fly"] = 57146.13, ["Ride"] = 24150, ["Fly|Ride"] = 22312.5, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 60856.69, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 216410.55}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 25.73, ["Ride"] = 59.07, ["Fly|Ride"] = 91.88, ["Neon"] = 131.14, ["Neon|Ride"] = 143.6, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 1468.69, ["Mega|Ride"] = 741.57, ["Mega|Fly|Ride"] = 994.41}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 31.31, ["Fly|Ride"] = 100.74, ["Neon"] = 9.18, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 109.2, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 22.13}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 6.57, ["Ride"] = 33.23, ["Fly|Ride"] = 73.5, ["Neon"] = 34.13, ["Neon|Ride"] = 65.62, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 215.25, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 385.88}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 786.48, ["Ride"] = 748.13, ["Fly|Ride"] = 767.82, ["Neon|Ride"] = 3093.35, ["Neon|Fly|Ride"] = 2756.25, ["Mega|Fly|Ride"] = 8400}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1108.32, ["Fly"] = 1300.79, ["Ride"] = 1046.07, ["Fly|Ride"] = 1355.82, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Ride"] = 17777.33, ["Mega|Fly|Ride"] = 15318.19}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 12.7, ["Fly"] = 367.5, ["Ride"] = 27.65, ["Fly|Ride"] = 84, ["Neon"] = 109.3, ["Neon|Ride"] = 77.13, ["Neon|Fly|Ride"] = 184.34, ["Mega"] = 461.82, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 418.95}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 30.19}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 61.89, ["Fly"] = 101.06, ["Ride"] = 75.87, ["Fly|Ride"] = 107.17, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 333.94, ["Mega"] = 2142.97, ["Mega|Fly|Ride"] = 1462.13}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 68.59, ["Fly"] = 214.32, ["Ride"] = 92.74, ["Fly|Ride"] = 195.57, ["Neon"] = 437.07, ["Neon|Ride"] = 619.37, ["Neon|Fly|Ride"] = 535.76, ["Mega"] = 2159.27, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.63, ["Ride"] = 24.66, ["Fly|Ride"] = 46.7, ["Neon"] = 32.82, ["Neon|Ride"] = 58.01, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 252, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 396.67}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 64.32, ["Fly"] = 70.81, ["Ride"] = 62.35, ["Fly|Ride"] = 116.82, ["Neon|Ride"] = 362.25, ["Neon|Fly|Ride"] = 287.44, ["Mega|Fly|Ride"] = 1100.86}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.1, ["Ride"] = 33.26, ["Neon"] = 30.18, ["Neon|Fly"] = 87.94, ["Neon|Ride"] = 42.88, ["Neon|Fly|Ride"] = 147.11, ["Mega"] = 118.12, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 385.88}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.8, ["Fly"] = 64.32, ["Ride"] = 28.75, ["Fly|Ride"] = 80.07, ["Neon"] = 52.5, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 164.53, ["Mega"] = 428.61, ["Mega|Fly|Ride"] = 534.68}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 19.95, ["Ride"] = 59.69, ["Fly|Ride"] = 214.32, ["Neon"] = 157.5, ["Neon|Ride"] = 157.5, ["Mega"] = 857.2, ["Mega|Ride"] = 714.7, ["Mega|Fly|Ride"] = 714.7}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 11.82, ["Fly"] = 33.23, ["Ride"] = 26.67, ["Fly|Ride"] = 71.8, ["Neon"] = 107.63, ["Neon|Ride"] = 123.38, ["Neon|Fly|Ride"] = 183.75, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 5118.9, ["Ride"] = 5512.5, ["Fly|Ride"] = 4723.69, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 24858.27, ["Mega|Fly|Ride"] = 85718.12}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 209.73, ["Fly"] = 206.07, ["Ride"] = 210, ["Fly|Ride"] = 272.55, ["Neon"] = 656.25, ["Neon|Ride"] = 640.5, ["Neon|Fly|Ride"] = 514.5, ["Mega|Fly|Ride"] = 1991.3}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 24.66, ["Fly"] = 57.87, ["Ride"] = 49.88, ["Fly|Ride"] = 77.44, ["Neon"] = 42.35, ["Neon|Fly"] = 148.47, ["Neon|Ride"] = 77.73, ["Neon|Fly|Ride"] = 144.37, ["Mega"] = 251.98, ["Mega|Ride"] = 311.07, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 80.68, ["Neon"] = 17.07, ["Neon|Ride"] = 45.15, ["Mega"] = 137.82, ["Mega|Fly|Ride"] = 286.1}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 26.25, ["Fly"] = 120.73, ["Ride"] = 53.82, ["Fly|Ride"] = 134.98, ["Neon"] = 78.75, ["Neon|Fly"] = 309.7, ["Neon|Ride"] = 126.09, ["Neon|Fly|Ride"] = 203.44, ["Mega"] = 308.44, ["Mega|Ride"] = 387.18, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 17234.64, ["Ride"] = 13910.29, ["Fly|Ride"] = 10937.07, ["Neon|Fly|Ride"] = 21000, ["Mega|Fly|Ride"] = 96418.95}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 52.5, ["Ride"] = 101.07, ["Fly|Ride"] = 144.38, ["Neon"] = 383.88, ["Neon|Ride"] = 365.33, ["Neon|Fly|Ride"] = 458.6, ["Mega"] = 2286.55, ["Mega|Fly|Ride"] = 2380.84}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 43.32, ["Fly"] = 100.09, ["Ride"] = 66.94, ["Fly|Ride"] = 103.69, ["Neon"] = 286.1, ["Neon|Fly"] = 463.96, ["Neon|Fly|Ride"] = 367.5, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 10.48, ["Ride"] = 18.38, ["Fly|Ride"] = 43.32, ["Neon"] = 72.19, ["Neon|Ride"] = 69.07, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 2571.56, ["Mega|Ride"] = 492.19, ["Mega|Fly|Ride"] = 383.88}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 393.75, ["Ride"] = 439.69, ["Fly|Ride"] = 523.69, ["Neon"] = 1640.63, ["Neon|Ride"] = 1404.38, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Ride"] = 4724.98, ["Mega|Fly|Ride"] = 4579.32}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 4.29, ["Ride"] = 37.16, ["Fly|Ride"] = 79.09, ["Neon"] = 23.59, ["Neon|Ride"] = 109.56, ["Mega"] = 158.59, ["Mega|Ride"] = 192.29, ["Mega|Fly|Ride"] = 405.79}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 91.88, ["Fly"] = 154.88, ["Ride"] = 109.89, ["Fly|Ride"] = 183.75, ["Neon"] = 374.07, ["Neon|Ride"] = 354.37, ["Neon|Fly|Ride"] = 426.56, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 19.3, ["Fly"] = 23.63, ["Ride"] = 19.69, ["Fly|Ride"] = 26.25, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 2571.56, ["Mega|Fly|Ride"] = 514.32}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 9.19}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 67.93, ["Fly"] = 65.63, ["Ride"] = 78.75, ["Fly|Ride"] = 525, ["Neon"] = 236.25, ["Neon|Fly"] = 1714.59, ["Neon|Ride"] = 324.71, ["Neon|Fly|Ride"] = 570.05, ["Mega"] = 1857.96, ["Mega|Ride"] = 1285.79, ["Mega|Fly|Ride"] = 1507.16}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.82, ["Fly"] = 46.37, ["Ride"] = 30.17, ["Fly|Ride"] = 52.5, ["Neon"] = 85.73, ["Neon|Ride"] = 76.76, ["Neon|Fly|Ride"] = 179.82, ["Mega"] = 471.21, ["Mega|Ride"] = 465.11, ["Mega|Fly|Ride"] = 512.48}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 13.11}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 21.08, ["Fly"] = 209.99, ["Ride"] = 28.88, ["Fly|Ride"] = 124.25, ["Neon"] = 118.13, ["Neon|Ride"] = 211.32, ["Neon|Fly|Ride"] = 857.2, ["Mega"] = 1571.88, ["Mega|Ride"] = 714.7, ["Mega|Fly|Ride"] = 591.94}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.84, ["Ride"] = 30.19, ["Neon"] = 17.07, ["Neon|Ride"] = 143.6, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 108.94, ["Mega|Fly|Ride"] = 357.89}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 13.12, ["Ride"] = 28.94, ["Fly|Ride"] = 78.75, ["Neon"] = 107.17, ["Neon|Ride"] = 100.75, ["Neon|Fly|Ride"] = 154.3, ["Mega"] = 535.76, ["Mega|Ride"] = 619.11, ["Mega|Fly|Ride"] = 619.5}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 262.5, ["Ride"] = 297.82, ["Fly|Ride"] = 317.16, ["Neon"] = 1567.58, ["Neon|Fly|Ride"] = 1821.75, ["Mega|Fly|Ride"] = 7920.36}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 39.38, ["Ride"] = 36.44, ["Fly|Ride"] = 65.62, ["Neon"] = 141.46, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 193.62, ["Mega"] = 656.25, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 476.83}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 40.36, ["Ride"] = 43.63, ["Fly|Ride"] = 140.44, ["Neon"] = 286.1, ["Neon|Ride"] = 257.19, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 1000.77, ["Mega|Fly|Ride"] = 1157.21}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 14.43, ["Fly"] = 77.16, ["Ride"] = 64.31, ["Fly|Ride"] = 143.59, ["Neon"] = 80.1, ["Neon|Fly"] = 196.88, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 229.37, ["Mega|Ride"] = 334.68, ["Mega|Fly|Ride"] = 398.72}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11591.76, ["Ride"] = 10046.71, ["Fly|Ride"] = 8006.25, ["Neon|Fly|Ride"] = 13779.94, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1596.52, ["Fly"] = 1600.8, ["Ride"] = 1179.94, ["Fly|Ride"] = 1199.63, ["Neon"] = 4725, ["Neon|Ride"] = 5001.2, ["Neon|Fly|Ride"] = 3084.37, ["Mega|Fly|Ride"] = 12600}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 327.96, ["Ride"] = 334.69, ["Fly|Ride"] = 428.61, ["Neon"] = 1707.12, ["Neon|Ride"] = 3214.83, ["Neon|Fly|Ride"] = 2286.55, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6143.87}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 14.44, ["Fly"] = 22.32, ["Ride"] = 19.29, ["Fly|Ride"] = 40.68, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 104.31, ["Mega|Ride"] = 577.55, ["Mega|Fly|Ride"] = 458.83}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.82, ["Fly"] = 78.75, ["Ride"] = 51.44, ["Neon"] = 22.05, ["Neon|Ride"] = 45.03, ["Mega"] = 130.2, ["Mega|Fly|Ride"] = 276.4}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 26.25, ["Fly"] = 52.5, ["Ride"] = 41.99, ["Fly|Ride"] = 72.19, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 140.89, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.63, ["Fly"] = 20.74, ["Ride"] = 19.16, ["Fly|Ride"] = 41.81, ["Neon"] = 20.35, ["Neon|Fly"] = 80.07, ["Neon|Ride"] = 45.8, ["Neon|Fly|Ride"] = 91.8, ["Mega"] = 472.49, ["Mega|Fly"] = 393.75, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 262.5, ["Fly"] = 285.03, ["Ride"] = 196.88, ["Fly|Ride"] = 289.68, ["Neon"] = 2318.39, ["Neon|Ride"] = 1237.58, ["Neon|Fly|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 4440.19}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 19.67, ["Fly"] = 45.76, ["Ride"] = 26.23, ["Fly|Ride"] = 57.87, ["Neon"] = 100.86, ["Neon|Ride"] = 155.36, ["Neon|Fly|Ride"] = 220.29, ["Mega"] = 630.05, ["Mega|Ride"] = 642.91, ["Mega|Fly|Ride"] = 652.11}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 10.5, ["Fly"] = 27.88, ["Ride"] = 19.93, ["Fly|Ride"] = 45.02, ["Neon"] = 70.88, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 158.59, ["Mega"] = 1575, ["Mega|Ride"] = 572.25, ["Mega|Fly|Ride"] = 760.76}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 371.82, ["Fly"] = 525, ["Ride"] = 368.33, ["Fly|Ride"] = 382.14, ["Mega|Ride"] = 5741.07, ["Mega|Fly|Ride"] = 8571.83}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1273.13, ["Ride"] = 1181.25, ["Fly|Ride"] = 1246.88, ["Neon"] = 6183.13, ["Neon|Fly|Ride"] = 4067.34, ["Mega|Ride"] = 16072.17, ["Mega|Fly|Ride"] = 14999.61}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 55.74, ["Fly"] = 79.32, ["Ride"] = 42, ["Fly|Ride"] = 82.69, ["Neon"] = 572.18, ["Neon|Ride"] = 229.31, ["Neon|Fly|Ride"] = 316.1, ["Mega|Fly|Ride"] = 987}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 184.89, ["Fly"] = 171.94, ["Ride"] = 175.88, ["Fly|Ride"] = 196.88, ["Neon"] = 557.82, ["Neon|Ride"] = 908.74, ["Neon|Fly|Ride"] = 590.62, ["Mega"] = 2857.64, ["Mega|Fly|Ride"] = 2758.1}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 25.89, ["Ride"] = 46.37, ["Fly|Ride"] = 144.38, ["Neon"] = 257.17, ["Neon|Ride"] = 6573.25, ["Neon|Fly|Ride"] = 428.61, ["Mega"] = 693.26, ["Mega|Ride"] = 714.7, ["Mega|Fly|Ride"] = 814.33}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 126.29, ["Ride"] = 589.33, ["Fly|Ride"] = 324.68, ["Neon"] = 543.25, ["Neon|Fly|Ride"] = 535.76, ["Mega|Fly|Ride"] = 3866.41}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Ride"] = 1701.94, ["Fly|Ride"] = 1378.13, ["Neon|Fly|Ride"] = 4725, ["Mega|Fly|Ride"] = 25608.3}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 57.87, ["Ride"] = 65.63, ["Fly|Ride"] = 175.88, ["Neon"] = 212.55, ["Neon|Fly|Ride"] = 750.05, ["Mega"] = 1714.38, ["Mega|Ride"] = 2357.27, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 620.82, ["Ride"] = 611.63, ["Fly|Ride"] = 643.13, ["Neon|Ride"] = 1623.81, ["Neon|Fly|Ride"] = 1161.57, ["Mega|Fly|Ride"] = 2756.25}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 36.44, ["Fly"] = 42, ["Ride"] = 42.88, ["Fly|Ride"] = 77.59, ["Neon"] = 214.34, ["Neon|Ride"] = 203.62, ["Neon|Fly|Ride"] = 170.63, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.1, ["Fly"] = 31.08, ["Ride"] = 18.38, ["Fly|Ride"] = 42.88, ["Neon"] = 17, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 82.69, ["Mega"] = 105, ["Mega|Ride"] = 139.13, ["Mega|Fly|Ride"] = 208.69}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 32.73, ["Ride"] = 45.94, ["Fly|Ride"] = 244.13, ["Neon"] = 191.83, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1333.26}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 325.84, ["Fly"] = 486.46, ["Ride"] = 288.75, ["Fly|Ride"] = 367.5, ["Neon|Ride"] = 1706.25, ["Neon|Fly|Ride"] = 1365, ["Mega|Fly|Ride"] = 6492.31}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 431.86, ["Ride"] = 499.86, ["Fly|Ride"] = 498.75, ["Neon|Fly|Ride"] = 1901.88, ["Mega|Fly|Ride"] = 7498.21}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 15.75, ["Fly"] = 28.76, ["Ride"] = 21, ["Fly|Ride"] = 42, ["Neon|Ride"] = 98.6, ["Neon|Fly|Ride"] = 125.99, ["Mega|Fly|Ride"] = 594.61}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.57, ["Fly"] = 37.51, ["Ride"] = 22.99, ["Fly|Ride"] = 57.46, ["Neon"] = 72.19, ["Neon|Ride"] = 103.68, ["Neon|Fly|Ride"] = 150.93, ["Mega"] = 714.7, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 477.75}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.94, ["Ride"] = 13.13, ["Fly|Ride"] = 196.88, ["Neon"] = 15.74, ["Neon|Fly"] = 307.32, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 108.68, ["Mega|Ride"] = 133.88, ["Mega|Fly|Ride"] = 286.1}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 36.31, ["Fly"] = 60.38, ["Ride"] = 39.42, ["Fly|Ride"] = 85.23, ["Neon"] = 262.5, ["Neon|Ride"] = 142.22, ["Neon|Fly|Ride"] = 202.91, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 30.19, ["Ride"] = 101.16, ["Fly|Ride"] = 309.51, ["Neon"] = 262.5, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1429.36, ["Mega|Ride"] = 1362.94, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 11.82, ["Fly"] = 39.37, ["Ride"] = 28.5, ["Fly|Ride"] = 65.14, ["Neon"] = 60.02, ["Neon|Ride"] = 71.8, ["Neon|Fly|Ride"] = 147.26, ["Mega|Ride"] = 333.36, ["Mega|Fly|Ride"] = 417.38}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 34.2, ["Fly"] = 70.39, ["Ride"] = 41.45, ["Fly|Ride"] = 70.88, ["Neon"] = 214.34, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 196.86, ["Mega"] = 1000.77, ["Mega|Fly|Ride"] = 749.44}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 3.15, ["Fly"] = 47.25, ["Ride"] = 18.38, ["Fly|Ride"] = 44.63, ["Neon"] = 28.94, ["Neon|Ride"] = 41.97, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 1709.22, ["Mega|Ride"] = 324.19, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.93, ["Ride"] = 22.31, ["Fly|Ride"] = 107.17, ["Neon"] = 21.45, ["Neon|Fly"] = 245.41, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 124.07, ["Mega"] = 105, ["Mega|Fly"] = 214.32, ["Mega|Ride"] = 170.14, ["Mega|Fly|Ride"] = 410.17}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 32.82, ["Fly"] = 39.53, ["Ride"] = 26.25, ["Fly|Ride"] = 79.31, ["Neon"] = 222.88, ["Neon|Ride"] = 178.23, ["Neon|Fly|Ride"] = 208.69, ["Mega"] = 1071.5, ["Mega|Fly|Ride"] = 844.52}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1378.13, ["Fly"] = 2001.54, ["Ride"] = 1311.19, ["Fly|Ride"] = 1312.5, ["Neon"] = 4572, ["Neon|Fly|Ride"] = 4086.63, ["Mega|Fly|Ride"] = 11681.25}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 360.94, ["Fly"] = 458.6, ["Ride"] = 328.12, ["Fly|Ride"] = 399, ["Neon|Ride"] = 1926.75, ["Neon|Fly|Ride"] = 2165.66, ["Mega|Fly|Ride"] = 7481.25}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 178.5, ["Fly"] = 261.13, ["Ride"] = 208.69, ["Fly|Ride"] = 338.63, ["Neon"] = 1206.5, ["Neon|Fly"] = 1429.54, ["Neon|Ride"] = 984.38, ["Neon|Fly|Ride"] = 1115.63, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 40.69}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 30.15, ["Ride"] = 40.58, ["Fly|Ride"] = 143.16, ["Neon"] = 278.21, ["Neon|Ride"] = 309.57, ["Neon|Fly|Ride"] = 300.02, ["Mega"] = 1159.35, ["Mega|Fly|Ride"] = 1231.12}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 32144.3, ["Fly"] = 32812.5, ["Ride"] = 30912.11, ["Fly|Ride"] = 15617.44, ["Neon|Fly|Ride"] = 35043.75, ["Mega|Fly|Ride"] = 108055.5}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 137.59, ["Fly"] = 177.19, ["Ride"] = 150.7, ["Fly|Ride"] = 223.13, ["Neon"] = 476.73, ["Neon|Fly"] = 1092.6, ["Neon|Ride"] = 486.52, ["Neon|Fly|Ride"] = 450.18, ["Mega"] = 6428.87, ["Mega|Ride"] = 6492.31, ["Mega|Fly|Ride"] = 1830.94}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 5250, ["Ride"] = 300.02, ["Fly|Ride"] = 212.63, ["Neon|Fly|Ride"] = 1700.77}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 118.13, ["Fly"] = 428.61, ["Ride"] = 143.07, ["Fly|Ride"] = 247.11, ["Neon"] = 444.68, ["Neon|Ride"] = 619.37, ["Neon|Fly|Ride"] = 525, ["Mega"] = 14287.08, ["Mega|Fly|Ride"] = 5357.4}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 15.75, ["Fly"] = 57.87, ["Ride"] = 34.13, ["Fly|Ride"] = 39.38, ["Neon"] = 128.6, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 156.45, ["Mega|Fly|Ride"] = 585.04}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3857.34, ["Ride"] = 3150, ["Fly|Ride"] = 3018.75, ["Neon|Fly|Ride"] = 9973.69, ["Mega|Fly|Ride"] = 52716.65}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 28.18, ["Fly"] = 49.46, ["Ride"] = 32.38, ["Fly|Ride"] = 55.13, ["Neon"] = 316.15, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 155.36, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 28.86, ["Fly"] = 52.5, ["Ride"] = 34.12, ["Fly|Ride"] = 87.94, ["Neon"] = 129.94, ["Neon|Fly|Ride"] = 278.6, ["Mega|Ride"] = 1177.56, ["Mega|Fly|Ride"] = 1171.14}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 539.44, ["Ride"] = 585.38, ["Fly|Ride"] = 643.13, ["Neon"] = 1458.19, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1458.18, ["Mega|Fly|Ride"] = 4200}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 13, ["Fly"] = 24.94, ["Ride"] = 21.45, ["Fly|Ride"] = 43.98, ["Neon"] = 124.04, ["Neon|Fly"] = 139.2, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 118.13, ["Mega|Fly|Ride"] = 521.82}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 11.71, ["Ride"] = 42.88, ["Fly|Ride"] = 91.88, ["Neon|Ride"] = 77.73, ["Neon|Fly|Ride"] = 619.11}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 82.15, ["Ride"] = 100.74, ["Fly|Ride"] = 249.38, ["Neon"] = 925.83, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 462.46, ["Mega|Fly|Ride"] = 3512.32}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 10.48, ["Fly"] = 52.5, ["Ride"] = 38.88, ["Fly|Ride"] = 107.72, ["Neon"] = 43.63, ["Neon|Fly"] = 180.05, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 173.25, ["Mega|Ride"] = 213.63, ["Mega|Fly|Ride"] = 322.76}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3675, ["Ride"] = 3543.75, ["Fly|Ride"] = 3642.19, ["Neon"] = 9278.85, ["Neon|Ride"] = 12859.28, ["Neon|Fly|Ride"] = 7927.5, ["Mega"] = 64288.59, ["Mega|Fly|Ride"] = 31003.19}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 28.87, ["Fly"] = 39.37, ["Ride"] = 57.75, ["Fly|Ride"] = 123.38, ["Neon"] = 139.11, ["Neon|Fly"] = 141.47, ["Neon|Ride"] = 143.59, ["Neon|Fly|Ride"] = 414.68, ["Mega|Ride"] = 747.91, ["Mega|Fly|Ride"] = 783.26}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 7192.5, ["Ride"] = 7728.32, ["Fly|Ride"] = 6531, ["Neon|Fly|Ride"] = 14790.57, ["Mega|Fly|Ride"] = 50728.13}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17, ["Fly|Ride"] = 34.13, ["Neon"] = 15.74, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 68.19, ["Mega"] = 143.59, ["Mega|Fly|Ride"] = 214.32}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 7.87, ["Fly"] = 23.63, ["Ride"] = 23.45, ["Fly|Ride"] = 52.5, ["Neon"] = 143.59, ["Neon|Fly"] = 286.14, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 153.57, ["Mega|Fly"] = 354.38, ["Mega|Ride"] = 1230.49, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 10.5, ["Ride"] = 34.1, ["Fly|Ride"] = 196.88, ["Neon"] = 71.8, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 143.07, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 712.09}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 42.72, ["Fly"] = 112.27, ["Ride"] = 51.14, ["Fly|Ride"] = 99.75, ["Neon"] = 214.34, ["Neon|Ride"] = 214.32, ["Neon|Fly|Ride"] = 213.24, ["Mega"] = 735, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 11.81, ["Fly"] = 31.31, ["Ride"] = 19.3, ["Fly|Ride"] = 38.93, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 128.6, ["Mega"] = 2571.56, ["Mega|Ride"] = 538.97, ["Mega|Fly|Ride"] = 642.91}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3150}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 21}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 242.82, ["Fly"] = 143.59, ["Ride"] = 290.94, ["Fly|Ride"] = 590.63, ["Neon|Fly|Ride"] = 1714.38}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 15.63, ["Fly"] = 132.88, ["Ride"] = 40.69, ["Fly|Ride"] = 52.5, ["Neon"] = 105, ["Neon|Ride"] = 128.2, ["Mega"] = 393.75, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 628.69}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 11.82}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 9.9, ["Ride"] = 26.25, ["Fly|Ride"] = 60.02, ["Neon"] = 57.87, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 850.77, ["Mega|Ride"] = 771.48}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2559.38}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 88.95, ["Ride"] = 112.22, ["Fly|Ride"] = 204.67, ["Neon"] = 423.51, ["Neon|Ride"] = 643.13, ["Neon|Fly|Ride"] = 355.93, ["Mega|Fly|Ride"] = 1280.42}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 39.38, ["Ride"] = 77.67, ["Fly|Ride"] = 199.31, ["Neon"] = 185.07, ["Neon|Ride"] = 214.32, ["Neon|Fly|Ride"] = 619.11, ["Mega|Ride"] = 971.84, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 137.82, ["Fly"] = 286.1, ["Ride"] = 155.34, ["Fly|Ride"] = 228.41, ["Neon"] = 1286.72, ["Neon|Ride"] = 689.07, ["Neon|Fly|Ride"] = 738.08, ["Mega"] = 3749.11, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 916.32, ["Fly"] = 2571.56, ["Ride"] = 787.5, ["Fly|Ride"] = 833.44, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 17143.64}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 10.5, ["Fly"] = 145.69, ["Ride"] = 32.82, ["Fly|Ride"] = 85.73, ["Neon"] = 84.93, ["Neon|Ride"] = 85.73, ["Neon|Fly|Ride"] = 257.17, ["Mega"] = 500.39, ["Mega|Fly|Ride"] = 564.38}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 286.1, ["Fly"] = 2100, ["Ride"] = 236.25, ["Fly|Ride"] = 405.03, ["Neon|Ride"] = 2529.01, ["Neon|Fly|Ride"] = 2571.56, ["Mega"] = 9286.51, ["Mega|Fly|Ride"] = 9715.1}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 35.44}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 10.74, ["Ride"] = 40.69, ["Fly|Ride"] = 121.36, ["Neon"] = 60.89, ["Neon|Ride"] = 128.6, ["Neon|Fly|Ride"] = 359.87, ["Mega"] = 327.48, ["Mega|Ride"] = 376.11, ["Mega|Fly|Ride"] = 415.91}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 10.74, ["Fly"] = 30.19, ["Ride"] = 26.25, ["Fly|Ride"] = 62.09, ["Neon"] = 38.07, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 105, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 305.82}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 61.69}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 20.96, ["Fly"] = 71.8, ["Ride"] = 32.17, ["Fly|Ride"] = 96.46, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 254.63, ["Mega|Ride"] = 1212.93, ["Mega|Fly|Ride"] = 585.41}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 23.51, ["Fly"] = 32.82, ["Ride"] = 24.66, ["Fly|Ride"] = 45.91, ["Neon"] = 178.95, ["Neon|Fly"] = 241.26, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 195.57, ["Mega|Ride"] = 827.19, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 6183.07, ["Fly"] = 6337.31, ["Ride"] = 5511.19, ["Fly|Ride"] = 4987.5, ["Neon|Ride"] = 12859.28, ["Neon|Fly|Ride"] = 9068.07, ["Mega|Fly|Ride"] = 33081.79}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 6.3, ["Fly"] = 153.49, ["Ride"] = 32.17, ["Fly|Ride"] = 85.32, ["Neon"] = 42, ["Neon|Fly"] = 136.88, ["Neon|Ride"] = 69.61, ["Neon|Fly|Ride"] = 242.18, ["Mega"] = 309.57, ["Mega|Ride"] = 328.96, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 22.29}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 118.71, ["Ride"] = 131.92, ["Fly|Ride"] = 272.16, ["Neon"] = 503.1, ["Neon|Ride"] = 392.7, ["Neon|Fly|Ride"] = 431.82, ["Mega"] = 2231.25, ["Mega|Fly|Ride"] = 1917.43}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 53.82, ["Fly"] = 100.74, ["Ride"] = 87.87, ["Fly|Ride"] = 168, ["Neon"] = 244.39, ["Neon|Ride"] = 300.06, ["Neon|Fly|Ride"] = 342.89, ["Mega|Ride"] = 1082.84, ["Mega|Fly|Ride"] = 981.75}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 18.38, ["Fly"] = 72.19, ["Ride"] = 27.55, ["Fly|Ride"] = 32.17, ["Neon"] = 128.68, ["Neon|Ride"] = 107.18, ["Neon|Fly|Ride"] = 181.13, ["Mega"] = 590.63, ["Mega|Ride"] = 642.91, ["Mega|Fly|Ride"] = 587.89}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.94, ["Fly"] = 58.98, ["Ride"] = 21.38, ["Fly|Ride"] = 65.97, ["Neon"] = 13.13, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 126, ["Mega"] = 173.25, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 132.86, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 11.82, ["Ride"] = 27.4, ["Fly|Ride"] = 52.5, ["Neon"] = 63.88, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 168.92, ["Mega"] = 321.57, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 458.6}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 25.73, ["Fly"] = 20.36, ["Ride"] = 27.2, ["Fly|Ride"] = 45.89, ["Neon"] = 139.31, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 75.03, ["Neon|Fly|Ride"] = 130.15, ["Mega|Fly|Ride"] = 815.73}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 210}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 16.09, ["Ride"] = 78.75, ["Fly|Ride"] = 131.25, ["Neon"] = 103.69, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 422.63, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 1156.14}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 139.31, ["Fly"] = 121.1, ["Ride"] = 122.16, ["Fly|Ride"] = 132.88}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 39.38, ["Ride"] = 85.32, ["Fly|Ride"] = 227.16, ["Neon"] = 252, ["Neon|Ride"] = 288.74, ["Neon|Fly|Ride"] = 315.67, ["Mega"] = 729.75, ["Mega|Ride"] = 904.99, ["Mega|Fly|Ride"] = 958.79}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 525, ["Fly"] = 628.98, ["Ride"] = 514.5, ["Fly|Ride"] = 509.25, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1509.38, ["Mega|Fly|Ride"] = 6141.72}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 179.81, ["Ride"] = 210, ["Fly|Ride"] = 276.94, ["Neon"] = 1050, ["Neon|Ride"] = 1237.03, ["Neon|Fly|Ride"] = 993.57, ["Mega"] = 8286.81, ["Mega|Fly|Ride"] = 3857.34}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 66.68}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 6.07, ["Fly"] = 21, ["Ride"] = 24.43, ["Fly|Ride"] = 64.31, ["Neon"] = 143.59, ["Neon|Ride"] = 76.1, ["Neon|Fly|Ride"] = 127.32, ["Mega|Fly|Ride"] = 541.43}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 282.19, ["Fly"] = 379.32, ["Ride"] = 309.75, ["Fly|Ride"] = 420, ["Neon|Ride"] = 1162.32, ["Neon|Fly|Ride"] = 1031.89, ["Mega|Fly|Ride"] = 4005.2}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 11.68}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 55.12, ["Fly"] = 142.25, ["Ride"] = 98.44, ["Fly|Ride"] = 190.01, ["Neon"] = 333.04, ["Neon|Fly"] = 590.63, ["Neon|Ride"] = 236.25, ["Neon|Fly|Ride"] = 392.44, ["Mega"] = 1388.63, ["Mega|Ride"] = 1429.36, ["Mega|Fly|Ride"] = 1354.12}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 213.24, ["Ride"] = 192.94, ["Fly|Ride"] = 214.32, ["Neon|Ride"] = 907.67, ["Neon|Fly|Ride"] = 1071.5}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 5.92, ["Fly"] = 106.23, ["Ride"] = 23.68, ["Fly|Ride"] = 131.14, ["Neon"] = 28.94, ["Neon|Ride"] = 153.49, ["Neon|Fly|Ride"] = 82.32, ["Mega"] = 240.19, ["Mega|Ride"] = 212.81, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 14.44, ["Fly"] = 46.37, ["Ride"] = 28.94, ["Fly|Ride"] = 68.59, ["Neon"] = 71.8, ["Neon|Ride"] = 114.66, ["Neon|Fly|Ride"] = 127.32}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 8.52, ["Fly"] = 39.38, ["Ride"] = 31.5, ["Fly|Ride"] = 78.95, ["Neon"] = 51.19, ["Neon|Ride"] = 80.38, ["Neon|Fly|Ride"] = 171.6, ["Mega"] = 262.5, ["Mega|Ride"] = 309.57, ["Mega|Fly|Ride"] = 572.2}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 6.56, ["Fly"] = 342.89, ["Ride"] = 46.62, ["Fly|Ride"] = 91.88, ["Neon"] = 15.75, ["Neon|Fly"] = 100.75, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 131.24, ["Mega"] = 124.04, ["Mega|Fly"] = 305.84, ["Mega|Ride"] = 158.59, ["Mega|Fly|Ride"] = 260.96}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 262.5, ["Fly"] = 423.25, ["Ride"] = 288.73, ["Fly|Ride"] = 379.32, ["Neon|Ride"] = 1601.25, ["Neon|Fly|Ride"] = 1855.82, ["Mega|Fly|Ride"] = 5564.85}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 49.75, ["Fly"] = 85.73, ["Ride"] = 91.88, ["Fly|Ride"] = 160.74, ["Neon"] = 354.38, ["Neon|Ride"] = 374.33, ["Neon|Fly|Ride"] = 525, ["Mega"] = 1082.82, ["Mega|Ride"] = 1284.72, ["Mega|Fly|Ride"] = 1101.19}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 71.04, ["Ride"] = 76.13, ["Fly|Ride"] = 176.21, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 357.89, ["Mega|Fly|Ride"] = 1387.32}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 13.47, ["Fly"] = 65.63, ["Ride"] = 58.22, ["Fly|Ride"] = 170.63, ["Neon|Ride"] = 387.41, ["Mega|Fly|Ride"] = 691.69}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 19.69, ["Ride"] = 28.88, ["Fly|Ride"] = 52.5, ["Neon"] = 94.5, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 311.06, ["Mega|Ride"] = 349.13, ["Mega|Fly|Ride"] = 457.38}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.1, ["Fly"] = 75.02, ["Ride"] = 21.45, ["Fly|Ride"] = 114.66, ["Neon"] = 13.53, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 105, ["Mega|Ride"] = 94.42, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 805.17, ["Fly"] = 925.05, ["Ride"] = 838.69, ["Fly|Ride"] = 759.94, ["Neon"] = 2995.86, ["Neon|Ride"] = 1968.75, ["Neon|Fly|Ride"] = 1894.65, ["Mega"] = 5381.25, ["Mega|Fly|Ride"] = 5971.08}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 131.25, ["Fly"] = 257.17, ["Ride"] = 190.32, ["Fly|Ride"] = 205.74, ["Neon"] = 665.39, ["Neon|Fly"] = 2143.22, ["Neon|Ride"] = 928.71, ["Neon|Fly|Ride"] = 782.19, ["Mega"] = 10714.77, ["Mega|Ride"] = 5874.39, ["Mega|Fly|Ride"] = 2978.72}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 59.07, ["Fly"] = 100.74, ["Ride"] = 71.8, ["Fly|Ride"] = 100.74, ["Neon"] = 328.96, ["Neon|Ride"] = 296.63, ["Neon|Fly|Ride"] = 366.36, ["Mega|Ride"] = 1224.57, ["Mega|Fly|Ride"] = 1334.01}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 140.44, ["Fly"] = 268.79, ["Ride"] = 136.5, ["Fly|Ride"] = 210, ["Neon|Fly|Ride"] = 577.5, ["Mega"] = 5715.28, ["Mega|Fly|Ride"] = 4001.97}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 18.38, ["Ride"] = 28.66, ["Fly|Ride"] = 76.1, ["Neon"] = 157.5, ["Neon|Ride"] = 134.56, ["Neon|Fly|Ride"] = 262.5, ["Mega|Ride"] = 714.7, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 210, ["Ride"] = 269.07, ["Fly|Ride"] = 535.76, ["Neon"] = 1071.5, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 853.13, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 110.13, ["Ride"] = 155.34, ["Neon|Ride"] = 309.7, ["Mega|Fly|Ride"] = 2857.64}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1071.5, ["Fly"] = 1321.47, ["Ride"] = 971.25, ["Fly|Ride"] = 1049.99, ["Neon"] = 13125, ["Neon|Ride"] = 4285.93, ["Neon|Fly|Ride"] = 3857.34, ["Mega"] = 51430.87, ["Mega|Fly|Ride"] = 15093.75}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 15.75, ["Fly"] = 65.63, ["Ride"] = 32.11, ["Fly|Ride"] = 85.32, ["Neon"] = 39.04, ["Neon|Fly"] = 125.52, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 234.94, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 356.65}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 39.38, ["Fly"] = 70.88, ["Ride"] = 45.94, ["Fly|Ride"] = 114.66, ["Neon"] = 315, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 572.18, ["Mega|Fly|Ride"] = 1372.11}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 57.79, ["Fly"] = 69.57, ["Ride"] = 52.49, ["Fly|Ride"] = 64.83, ["Neon|Ride"] = 410.81, ["Neon|Fly|Ride"] = 388.12, ["Mega|Fly|Ride"] = 1195.69}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 2086.53, ["Ride"] = 846.57, ["Fly|Ride"] = 813.75, ["Neon|Fly|Ride"] = 4712.36, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 426.57, ["Ride"] = 357.89, ["Fly|Ride"] = 357.89, ["Neon|Ride"] = 1714.59, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7575.14}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 95.91, ["Ride"] = 125.36, ["Fly|Ride"] = 224.69, ["Neon|Ride"] = 456.75, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 2357.27, ["Mega|Ride"] = 4285.93, ["Mega|Fly|Ride"] = 2136.53}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.92, ["Fly"] = 64.31, ["Ride"] = 21.38, ["Fly|Ride"] = 65.63, ["Neon"] = 70.14, ["Neon|Ride"] = 121.79, ["Neon|Fly|Ride"] = 101.07, ["Mega"] = 656.25, ["Mega|Ride"] = 586.11, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 42, ["Fly"] = 45.94, ["Ride"] = 38.03, ["Fly|Ride"] = 61.08, ["Neon"] = 171.57, ["Neon|Fly"] = 272.21, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 192.94, ["Mega"] = 2077.69, ["Mega|Ride"] = 1082.84, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 853.13, ["Fly"] = 1391.02, ["Ride"] = 990.49, ["Fly|Ride"] = 1118.25, ["Neon"] = 5000.6, ["Neon|Ride"] = 3084.1, ["Neon|Fly|Ride"] = 2814.27, ["Mega|Fly|Ride"] = 16573.61}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 763.12}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4050.18, ["Ride"] = 3856.26, ["Fly|Ride"] = 3494.4, ["Neon"] = 21429.54, ["Neon|Ride"] = 30713.3, ["Neon|Fly|Ride"] = 12857.74, ["Mega|Fly|Ride"] = 50002.6}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 141.86, ["Fly"] = 210.67, ["Ride"] = 357.89, ["Fly|Ride"] = 367.5, ["Neon"] = 721.88, ["Neon|Ride"] = 1237.58, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 6428.87, ["Mega|Fly|Ride"] = 3123.75}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 64.24, ["Fly"] = 143.59, ["Ride"] = 91.85, ["Fly|Ride"] = 105, ["Neon"] = 1000.77, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 380.63, ["Mega|Fly|Ride"] = 2571.56}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 11.29, ["Fly"] = 46.12, ["Ride"] = 27.57, ["Fly|Ride"] = 68.59, ["Neon"] = 66.87, ["Neon|Ride"] = 88.2, ["Neon|Fly|Ride"] = 149.63, ["Mega"] = 420, ["Mega|Ride"] = 484.33, ["Mega|Fly|Ride"] = 598.97}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 23.57, ["Fly"] = 42.61, ["Ride"] = 28.94, ["Fly|Ride"] = 42, ["Neon"] = 84.67, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 214.32, ["Mega"] = 1312.5, ["Mega|Ride"] = 572.18, ["Mega|Fly|Ride"] = 736.13}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 15.74, ["Ride"] = 26.25, ["Fly|Ride"] = 72.19, ["Neon"] = 87.76, ["Neon|Ride"] = 93.24, ["Neon|Fly|Ride"] = 155.36, ["Mega|Ride"] = 2550.56, ["Mega|Fly|Ride"] = 714.7}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.93, ["Fly"] = 39.38, ["Ride"] = 21.45, ["Fly|Ride"] = 65.63, ["Neon"] = 27.93, ["Neon|Fly"] = 155.44, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 155.36, ["Mega"] = 305.82, ["Mega|Ride"] = 192.94, ["Mega|Fly|Ride"] = 330.74}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 19.69, ["Ride"] = 55.74, ["Fly|Ride"] = 216.78, ["Neon"] = 89.92, ["Neon|Ride"] = 150.02, ["Neon|Fly|Ride"] = 184.31, ["Mega"] = 551.25, ["Mega|Ride"] = 623.69, ["Mega|Fly|Ride"] = 636.47}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 229.31, ["Fly"] = 233.63, ["Ride"] = 189, ["Fly|Ride"] = 248.15, ["Neon"] = 724.5, ["Neon|Fly"] = 1083.32, ["Neon|Ride"] = 689.06, ["Neon|Fly|Ride"] = 628.69, ["Mega"] = 5030.6, ["Mega|Fly|Ride"] = 3128.73}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 16.09, ["Ride"] = 15.75, ["Fly|Ride"] = 36.21, ["Neon"] = 19.69, ["Neon|Fly"] = 100.75, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 131.25, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 155.36}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 35.44, ["Fly"] = 69.56, ["Ride"] = 56.39, ["Fly|Ride"] = 114.6, ["Neon"] = 170.63, ["Neon|Fly"] = 324.78, ["Neon|Ride"] = 179.95, ["Neon|Fly|Ride"] = 229.46, ["Mega"] = 564.38, ["Mega|Fly"] = 642.91, ["Mega|Ride"] = 503.99, ["Mega|Fly|Ride"] = 507.94}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 735, ["Ride"] = 774.37, ["Fly|Ride"] = 787.5, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 3928.32}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 32.96, ["Fly"] = 107.56, ["Ride"] = 34.12, ["Fly|Ride"] = 72.19, ["Neon|Fly"] = 463.96, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 282.19, ["Ride"] = 223.11, ["Fly|Ride"] = 262.24, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 992.25, ["Mega|Fly|Ride"] = 5357.4}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 98.55, ["Fly"] = 132.16, ["Ride"] = 91.88, ["Fly|Ride"] = 128.63, ["Neon"] = 641.83, ["Neon|Fly"] = 572.25, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 512.48, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 603.75, ["Ride"] = 525, ["Fly|Ride"] = 557.82, ["Neon|Ride"] = 2301.54, ["Neon|Fly|Ride"] = 2318.7, ["Mega|Fly|Ride"] = 7912.15}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 19.46, ["Fly"] = 85.79, ["Ride"] = 38.07, ["Neon"] = 39.35, ["Neon|Fly"] = 186.47, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 376.94, ["Mega|Ride"] = 512.48, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3150, ["Ride"] = 4068.75, ["Fly|Ride"] = 3228.75, ["Neon"] = 13910.29, ["Neon|Fly|Ride"] = 6729.19, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 51.19, ["Fly"] = 65.63, ["Ride"] = 75.02, ["Fly|Ride"] = 100.74, ["Neon"] = 246.75, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 156.53, ["Mega|Fly|Ride"] = 1313.65}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 51.01, ["Ride"] = 20.36, ["Fly|Ride"] = 40.69, ["Neon"] = 13.13, ["Neon|Fly"] = 76.89, ["Neon|Ride"] = 27.83, ["Neon|Fly|Ride"] = 85.73, ["Mega"] = 157.5, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 141.46, ["Mega|Fly|Ride"] = 179.47}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 65.63, ["Neon"] = 17.05, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 284.48, ["Mega"] = 143.59, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 49.88, ["Fly"] = 170.63, ["Ride"] = 73.5, ["Fly|Ride"] = 143.59, ["Neon|Fly|Ride"] = 330.02, ["Mega|Fly|Ride"] = 1257.94}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 427.88, ["Ride"] = 525, ["Fly|Ride"] = 694.31, ["Neon"] = 3195.17, ["Neon|Ride"] = 4952.98, ["Neon|Fly|Ride"] = 3200.51, ["Mega"] = 11812.5, ["Mega|Fly|Ride"] = 11429.45}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3484.69, ["Ride"] = 3150, ["Fly|Ride"] = 3617.32}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 14.47, ["Fly"] = 31.1, ["Ride"] = 27.57, ["Fly|Ride"] = 49.3, ["Neon|Ride"] = 139.14, ["Neon|Fly|Ride"] = 108.99, ["Mega"] = 2571.56, ["Mega|Ride"] = 2031.18, ["Mega|Fly|Ride"] = 547.03}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 10.5, ["Fly"] = 32.07, ["Ride"] = 27.83, ["Fly|Ride"] = 57.7, ["Neon"] = 45.94, ["Neon|Fly"] = 106.1, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 136.5, ["Mega"] = 496.2, ["Mega|Ride"] = 321.46, ["Mega|Fly|Ride"] = 456.58}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 42.88, ["Fly"] = 72.19, ["Ride"] = 47.25, ["Fly|Ride"] = 65.63, ["Neon"] = 714.7, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 223.13, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 170.61, ["Fly"] = 108.97, ["Ride"] = 196.88, ["Fly|Ride"] = 222.92, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 1080.52, ["Mega"] = 10714.77, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.94, ["Ride"] = 32.82, ["Neon"] = 11.82, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 139.14, ["Mega"] = 112.88, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 143.99, ["Fly"] = 210, ["Ride"] = 170.63, ["Fly|Ride"] = 229.53, ["Neon"] = 595.75, ["Neon|Ride"] = 570.1, ["Neon|Fly|Ride"] = 628.68, ["Mega"] = 2140.82, ["Mega|Ride"] = 3139.44, ["Mega|Fly|Ride"] = 2033.68}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.63, ["Fly"] = 25.3, ["Ride"] = 16.12, ["Fly|Ride"] = 48.07, ["Neon"] = 15.74, ["Neon|Ride"] = 32.17, ["Neon|Fly|Ride"] = 107.17, ["Mega"] = 286.1, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 157.27, ["Fly"] = 194.91, ["Ride"] = 200.39, ["Fly|Ride"] = 211.92, ["Neon"] = 1546.37, ["Neon|Fly|Ride"] = 1200.07, ["Mega"] = 10714.77, ["Mega|Fly|Ride"] = 5874.39}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.82, ["Fly"] = 64.11, ["Ride"] = 26.25, ["Fly|Ride"] = 92.74, ["Neon"] = 87.88, ["Neon|Fly"] = 294.61, ["Neon|Ride"] = 90.03, ["Neon|Fly|Ride"] = 141.83, ["Mega|Ride"] = 321.46, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 3.94, ["Neon"] = 10.5, ["Neon|Fly"] = 170.63, ["Neon|Ride"] = 49.3, ["Neon|Fly|Ride"] = 81.31, ["Mega"] = 110.25, ["Mega|Fly"] = 428.61, ["Mega|Ride"] = 143.59, ["Mega|Fly|Ride"] = 205.06}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.88, ["Neon"] = 3.73, ["Mega"] = 18.36}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 3.14, ["Fly"] = 64.32, ["Ride"] = 28.49, ["Fly|Ride"] = 101.07, ["Neon"] = 7.88, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 60.47, ["Mega|Fly"] = 203721.96, ["Mega|Ride"] = 85.94, ["Mega|Fly|Ride"] = 205.62}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 69.07, ["Fly"] = 158.59, ["Ride"] = 97.83, ["Fly|Ride"] = 156.45, ["Neon"] = 209.99, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 329.42, ["Mega|Ride"] = 1143.29, ["Mega|Fly|Ride"] = 1048.69}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.5, ["Fly|Ride"] = 143.59, ["Neon"] = 5.91, ["Neon|Ride"] = 40.68, ["Neon|Fly|Ride"] = 123.23, ["Mega"] = 141.46, ["Mega|Ride"] = 128.6, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 12.76, ["Ride"] = 155.34, ["Neon"] = 58.74, ["Neon|Ride"] = 298.97, ["Mega"] = 296.89, ["Mega|Ride"] = 299.92, ["Mega|Fly|Ride"] = 428.61}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 42.97, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 13.12, ["Mega|Fly"] = 114.18, ["Mega|Ride"] = 39.37}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.11, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Ride"] = 13.11, ["Neon|Fly|Ride"] = 40.69, ["Mega"] = 11.5, ["Mega|Fly"] = 41.81, ["Mega|Ride"] = 18.57, ["Mega|Fly|Ride"] = 59.07}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 14.78, ["Ride"] = 13.13, ["Fly|Ride"] = 42.6, ["Neon"] = 2.63, ["Neon|Fly"] = 30.19, ["Neon|Ride"] = 17.15, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 42.97, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 85.32}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 12.47, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 214.32}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 32.06, ["Ride"] = 26.4, ["Fly|Ride"] = 106.83, ["Neon"] = 5.25, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 76.53, ["Mega"] = 115.96, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 93.64}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 38.59, ["Mega"] = 15.49, ["Mega|Ride"] = 128.6}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 42, ["Ride"] = 15.75, ["Fly|Ride"] = 53.23, ["Neon"] = 5.24, ["Neon|Fly"] = 28.88, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 66.85, ["Mega"] = 59.95, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 116.71}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Fly|Ride"] = 97.52, ["Neon"] = 2.1, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 309.57, ["Mega"] = 11.53, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 140.44, ["Fly|Ride"] = 286.1, ["Neon"] = 17.07, ["Mega"] = 131.25, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 150.02, ["Mega|Fly|Ride"] = 307.79}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.41, ["Neon"] = 28.88, ["Mega"] = 183.75}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Ride"] = 21.45, ["Neon"] = 3.89, ["Neon|Fly"] = 53.6, ["Neon|Ride"] = 32.82, ["Mega"] = 17.8, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 30.15, ["Ride"] = 15.74, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Fly"] = 30.19, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 39.37, ["Mega"] = 10.48, ["Mega|Fly"] = 52.47, ["Mega|Ride"] = 17.07, ["Mega|Fly|Ride"] = 42}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.1, ["Fly"] = 72.19, ["Ride"] = 217.88, ["Neon"] = 49.86, ["Neon|Ride"] = 57.88, ["Mega"] = 141.46}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Ride"] = 52.49, ["Fly|Ride"] = 78.73, ["Neon"] = 3.94, ["Neon|Ride"] = 28.88, ["Mega"] = 26.24, ["Mega|Ride"] = 52.42, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 4.14, ["Ride"] = 59.07, ["Neon"] = 10.5, ["Mega"] = 65.62, ["Mega|Ride"] = 233.63, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 30.19, ["Ride"] = 20.24, ["Fly|Ride"] = 195.02, ["Neon"] = 17.28, ["Neon|Ride"] = 21.45, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 208.73, ["Mega|Ride"] = 85.73, ["Mega|Fly|Ride"] = 428.61}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 13.1, ["Ride"] = 27.2, ["Fly|Ride"] = 43.32, ["Neon"] = 2.1, ["Neon|Fly"] = 21.45, ["Neon|Ride"] = 16.05, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 15.73, ["Mega|Fly"] = 23.63, ["Mega|Ride"] = 20.98, ["Mega|Fly|Ride"] = 80.38}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 27.57, ["Fly|Ride"] = 50.06, ["Neon"] = 20.19, ["Neon|Ride"] = 85.73, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 106.45, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 192.88}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 2.63, ["Fly|Ride"] = 155.34, ["Neon"] = 46.09, ["Neon|Ride"] = 309.57, ["Neon|Fly|Ride"] = 108.99, ["Mega"] = 273.68, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 705.48}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 46.09, ["Ride"] = 15.74, ["Neon"] = 2.63, ["Neon|Fly"] = 36.88, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 41.97, ["Mega|Ride"] = 31.22, ["Mega|Fly|Ride"] = 101.14}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Neon"] = 5.81, ["Neon|Ride"] = 65.63, ["Mega"] = 36.75, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 286.1}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 4.3, ["Neon|Ride"] = 31.34, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 26.13, ["Mega|Ride"] = 52.01, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.87, ["Ride"] = 20.36, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 18.36, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 9.19, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 143.59}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 13.12, ["Fly|Ride"] = 59.07, ["Neon"] = 13.13, ["Neon|Ride"] = 21.45, ["Neon|Fly|Ride"] = 84.67, ["Mega"] = 108.93, ["Mega|Fly"] = 76.1, ["Mega|Ride"] = 140.44}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Mega"] = 39.38, ["Mega|Ride"] = 77.44, ["Mega|Fly|Ride"] = 192.88}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 16.09, ["Ride"] = 15.75, ["Fly|Ride"] = 51.19, ["Neon"] = 5.25, ["Neon|Fly"] = 71.55, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 102.38, ["Mega"] = 89.21, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.5, ["Ride"] = 48.57, ["Mega"] = 196.09, ["Mega|Ride"] = 272.16, ["Mega|Fly|Ride"] = 1178.64}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 714.7, ["Neon"] = 9.19, ["Neon|Fly"] = 143.6, ["Neon|Ride"] = 22.92, ["Neon|Fly|Ride"] = 62.16, ["Mega"] = 137.23, ["Mega|Ride"] = 147.47, ["Mega|Fly|Ride"] = 161.44}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 24.93, ["Ride"] = 39.38, ["Neon"] = 210, ["Neon|Fly"] = 29.39, ["Neon|Ride"] = 34.12, ["Neon|Fly|Ride"] = 105, ["Mega"] = 143.38, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 2.1, ["Ride"] = 65.56, ["Fly|Ride"] = 131.25, ["Neon"] = 39.37, ["Neon|Ride"] = 71.8, ["Mega"] = 286.1, ["Mega|Ride"] = 500.39}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 9.19, ["Mega|Fly|Ride"] = 567}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 2.1, ["Neon"] = 34.76, ["Neon|Ride"] = 131.25, ["Mega"] = 285.3, ["Mega|Ride"] = 283.74}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 8.27, ["Ride"] = 52.56, ["Neon"] = 68.23, ["Neon|Ride"] = 87.55, ["Neon|Fly|Ride"] = 170.63, ["Mega|Fly|Ride"] = 568.61}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 3.23, ["Neon|Ride"] = 37.53, ["Mega"] = 14.44, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 286.1}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 56.44}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 6.39, ["Fly"] = 72.19, ["Ride"] = 27.83, ["Fly|Ride"] = 44.6, ["Neon"] = 32.81, ["Neon|Fly"] = 73.5, ["Neon|Ride"] = 39.25, ["Neon|Fly|Ride"] = 86.55, ["Mega"] = 262.5, ["Mega|Ride"] = 275.63, ["Mega|Fly|Ride"] = 229.94}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 70.81, ["Ride"] = 15.73, ["Neon"] = 3.92, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 33.23, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Neon"] = 6.28, ["Neon|Ride"] = 27.54, ["Mega"] = 35.44, ["Mega|Ride"] = 53.24, ["Mega|Fly|Ride"] = 362.17}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 28.94, ["Neon"] = 8.58, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 71.8, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 275.63}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 3.13, ["Fly"] = 65.63, ["Neon|Ride"] = 155.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 257.92, ["Mega|Ride"] = 265.13, ["Mega|Fly|Ride"] = 390.48}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.1, ["Ride"] = 31.08, ["Neon"] = 2.1, ["Neon|Ride"] = 35.44, ["Mega"] = 13.13, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 34.12, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 18.36, ["Fly|Ride"] = 5249.99, ["Neon"] = 3.92, ["Neon|Fly"] = 40.58, ["Neon|Ride"] = 27.27, ["Neon|Fly|Ride"] = 52.45, ["Mega"] = 32.8, ["Mega|Fly"] = 100.42, ["Mega|Ride"] = 143.59, ["Mega|Fly|Ride"] = 109.93}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 14.44, ["Fly|Ride"] = 40.82, ["Neon"] = 10.5, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 18.35, ["Neon|Fly|Ride"] = 83.6, ["Mega"] = 65.63, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 155.36}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 70.8, ["Neon"] = 3.92, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 17.05, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 93.19}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.1, ["Neon"] = 3.92, ["Neon|Fly"] = 131.23, ["Neon|Ride"] = 71.8, ["Neon|Fly|Ride"] = 160436.46, ["Mega"] = 19.22, ["Mega|Fly"] = 105, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 158.62}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 17.14, ["Neon"] = 3.03, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.59, ["Neon|Fly|Ride"] = 60.38, ["Mega"] = 16.02, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 19.69, ["Mega"] = 23.04, ["Mega|Ride"] = 186.44}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.63, ["Ride"] = 44.63, ["Neon"] = 3.93, ["Neon|Fly"] = 57.88, ["Neon|Ride"] = 93.24, ["Neon|Fly|Ride"] = 420, ["Mega"] = 20.98, ["Mega|Ride"] = 93.4}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 17387.86, ["Neon"] = 3.81, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 57.28, ["Mega"] = 50.37, ["Mega|Fly"] = 39.38, ["Mega|Ride"] = 43.31, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 10.34, ["Ride"] = 199.39, ["Neon"] = 116.29, ["Neon|Ride"] = 143.07, ["Mega"] = 389.17, ["Mega|Ride"] = 454.13, ["Mega|Fly|Ride"] = 628.98}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 196.88, ["Neon"] = 56.44, ["Mega"] = 305.82, ["Mega|Ride"] = 339.29, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.14, ["Ride"] = 31.31, ["Fly|Ride"] = 422.04, ["Neon"] = 24.67, ["Neon|Ride"] = 84.67, ["Mega"] = 138.87, ["Mega|Ride"] = 248.6, ["Mega|Fly|Ride"] = 207.79}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 12.84, ["Fly|Ride"] = 77.44, ["Neon"] = 2.1, ["Neon|Fly"] = 21.31, ["Neon|Ride"] = 16.09, ["Neon|Fly|Ride"] = 31.32, ["Mega"] = 10.5, ["Mega|Fly"] = 22.32, ["Mega|Ride"] = 19.24, ["Mega|Fly|Ride"] = 41.97}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.63, ["Neon"] = 5.25, ["Neon|Fly"] = 143.6, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 78.75, ["Mega|Ride"] = 92.76}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 31.26, ["Neon|Ride"] = 21.02, ["Neon|Fly|Ride"] = 78.9, ["Mega"] = 13.13, ["Mega|Ride"] = 45.77, ["Mega|Fly|Ride"] = 198.85}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 57.87, ["Neon"] = 2.63, ["Neon|Fly"] = 42, ["Mega"] = 14.44, ["Mega|Ride"] = 143.59}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 40.32, ["Neon"] = 9.29, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 25.54, ["Neon|Fly|Ride"] = 619.11, ["Mega"] = 106.76, ["Mega|Ride"] = 161.44, ["Mega|Fly|Ride"] = 215.78}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 166.69, ["Fly"] = 286.1, ["Ride"] = 249.38, ["Fly|Ride"] = 273.25, ["Neon"] = 780.05, ["Neon|Ride"] = 642.98, ["Neon|Fly|Ride"] = 927.49, ["Mega"] = 8571.83, ["Mega|Fly|Ride"] = 3209.11}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.1, ["Fly|Ride"] = 131.25, ["Neon"] = 10.37, ["Neon|Ride"] = 32.8, ["Mega"] = 39.38, ["Mega|Fly|Ride"] = 405.57}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 5.92, ["Fly"] = 103.68, ["Ride"] = 39.38, ["Fly|Ride"] = 143.59, ["Neon"] = 19.19, ["Neon|Ride"] = 167.84, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 237.88, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 463.75}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 14.84, ["Fly|Ride"] = 36.74, ["Neon"] = 4.67, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 23.22, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 52.5, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 140.44}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 26.25, ["Fly|Ride"] = 124.31, ["Neon"] = 10.74, ["Neon|Fly"] = 42.88, ["Neon|Ride"] = 103.52, ["Mega"] = 153.57, ["Mega|Ride"] = 185.07}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 6.57, ["Fly"] = 22.31, ["Ride"] = 18.79, ["Fly|Ride"] = 32.82, ["Neon"] = 34.78, ["Neon|Ride"] = 57.88, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 144.38, ["Mega|Ride"] = 114.66, ["Mega|Fly|Ride"] = 250.74}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 3.93, ["Ride"] = 25.73, ["Fly|Ride"] = 246.75, ["Neon"] = 63, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 636.47, ["Mega"] = 265.75, ["Mega|Ride"] = 349.32, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 2.63, ["Fly"] = 15.75, ["Ride"] = 15.73, ["Fly|Ride"] = 35.44, ["Neon"] = 19.28, ["Neon|Fly"] = 39.34, ["Neon|Ride"] = 25.99, ["Neon|Fly|Ride"] = 44.63, ["Mega"] = 233.63, ["Mega|Ride"] = 424.32, ["Mega|Fly|Ride"] = 208.69}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 61.64, ["Fly"] = 91.88, ["Ride"] = 77.46, ["Fly|Ride"] = 136.45, ["Neon"] = 307.42, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 357, ["Mega|Fly|Ride"] = 1320.52}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 194.25, ["Fly"] = 387.18, ["Ride"] = 226.34, ["Fly|Ride"] = 269.7, ["Neon|Ride"] = 835.87, ["Neon|Fly|Ride"] = 916.13, ["Mega"] = 10714.77, ["Mega|Fly|Ride"] = 3668.44}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 52.48, ["Fly"] = 84, ["Ride"] = 81.38, ["Fly|Ride"] = 103.69, ["Neon|Ride"] = 259.88, ["Neon|Fly|Ride"] = 357.89, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 5.24, ["Ride"] = 24.94, ["Fly|Ride"] = 153.51, ["Neon"] = 42, ["Neon|Ride"] = 52.5, ["Mega"] = 124.07, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 366.85}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 11.48, ["Ride"] = 22.32, ["Fly|Ride"] = 78.75, ["Neon"] = 48.82, ["Neon|Ride"] = 101.81, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 273, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 17.07, ["Neon"] = 3.85, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 57.87, ["Mega"] = 33.23, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 104.36, ["Mega|Fly|Ride"] = 153.57}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.94, ["Fly"] = 26.25, ["Ride"] = 27.57, ["Fly|Ride"] = 309.51, ["Neon"] = 59.06, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 68.25, ["Mega"] = 286.1, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 270.03}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 16.06, ["Fly|Ride"] = 42.88, ["Neon"] = 12.86, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 52.49, ["Mega"] = 124.69, ["Mega|Ride"] = 145.73, ["Mega|Fly|Ride"] = 178.95}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 3.94, ["Ride"] = 28.87, ["Fly|Ride"] = 328.13, ["Neon"] = 26.25, ["Neon|Ride"] = 74.25, ["Mega"] = 128.6, ["Mega|Ride"] = 164.46}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 27.83, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Ride"] = 16.95, ["Neon|Fly|Ride"] = 71.35, ["Mega"] = 11.82, ["Mega|Ride"] = 123.38, ["Mega|Fly|Ride"] = 81.03}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 3.56, ["Fly"] = 15.75, ["Ride"] = 18.36, ["Fly|Ride"] = 49.88, ["Neon"] = 12.74, ["Neon|Fly"] = 71.8, ["Neon|Ride"] = 34.72, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 103.69, ["Mega|Ride"] = 104.13, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.63, ["Fly"] = 31.95, ["Ride"] = 18.38, ["Fly|Ride"] = 53.33, ["Neon"] = 23.59, ["Neon|Fly"] = 69.61, ["Neon|Ride"] = 42.88, ["Neon|Fly|Ride"] = 572.18, ["Mega"] = 108.99, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 101.07, ["Fly"] = 164.85, ["Ride"] = 155.69, ["Fly|Ride"] = 171.94, ["Neon"] = 505.32, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 476.83, ["Neon|Fly|Ride"] = 450.19, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 5.25, ["Ride"] = 49.86, ["Neon"] = 55.91, ["Neon|Ride"] = 108.97, ["Neon|Fly|Ride"] = 903.27, ["Mega"] = 282.19, ["Mega|Ride"] = 342.89}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.11, ["Fly|Ride"] = 91.59, ["Neon"] = 13.11, ["Neon|Fly"] = 155.44, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 249.9, ["Mega|Ride"] = 246.46, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 17.49, ["Ride"] = 65.63, ["Fly|Ride"] = 153.72, ["Neon"] = 69.56, ["Neon|Ride"] = 101.8, ["Neon|Fly|Ride"] = 179.71, ["Mega"] = 439.61, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.7}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 34.3, ["Fly|Ride"] = 214.32, ["Neon"] = 36, ["Neon|Fly|Ride"] = 428.61, ["Mega"] = 139.47, ["Mega|Ride"] = 428.61, ["Mega|Fly|Ride"] = 300.02}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 40.58, ["Fly"] = 31.5, ["Ride"] = 31.48, ["Fly|Ride"] = 55.54, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 189, ["Mega"] = 2142.97, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 64.32, ["Neon"] = 3.94, ["Neon|Ride"] = 38.33, ["Neon|Fly|Ride"] = 216.82, ["Mega"] = 21, ["Mega|Fly"] = 155.36, ["Mega|Ride"] = 65.27, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 39.35, ["Neon"] = 69.56, ["Neon|Fly|Ride"] = 191.94, ["Mega"] = 157.5, ["Mega|Fly"] = 387.23, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.1, ["Fly"] = 38.07, ["Ride"] = 19.3, ["Fly|Ride"] = 39.42, ["Neon"] = 15.8, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 31.7, ["Neon|Fly|Ride"] = 89.25, ["Mega"] = 104.74, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.93, ["Neon|Ride"] = 23.59, ["Mega"] = 25.66, ["Mega|Ride"] = 57.7, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 40.69, ["Fly"] = 155.34, ["Ride"] = 143.59, ["Fly|Ride"] = 220.74, ["Neon"] = 184.94, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 748.13, ["Mega|Ride"] = 769.13, ["Mega|Fly|Ride"] = 1000.77}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 3.91, ["Fly"] = 65.63, ["Ride"] = 19.2, ["Fly|Ride"] = 170.62, ["Neon"] = 140.26, ["Neon|Ride"] = 48.74, ["Mega"] = 190.11, ["Mega|Ride"] = 263.44, ["Mega|Fly|Ride"] = 356.79}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 2.63, ["Fly"] = 92.11, ["Ride"] = 23.63, ["Fly|Ride"] = 69.57, ["Neon"] = 23.61, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 40.66, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 262.5, ["Mega|Ride"] = 271.26, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 53.82, ["Fly"] = 433.13, ["Ride"] = 105, ["Neon"] = 300.02, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1677.42}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 16.14, ["Ride"] = 32.82, ["Fly|Ride"] = 89.18, ["Neon"] = 71.8, ["Neon|Ride"] = 88.25, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 289.31, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 310.28}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 70.88, ["Ride"] = 91.88, ["Fly|Ride"] = 263.6, ["Neon"] = 254.63, ["Neon|Ride"] = 272.6, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 2009.16, ["Mega|Ride"] = 885.8, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 20.96, ["Ride"] = 55.48, ["Fly|Ride"] = 119.43, ["Neon"] = 78.75, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 94.86, ["Neon|Fly|Ride"] = 149.15, ["Mega"] = 262.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 10.37, ["Fly"] = 38.99, ["Ride"] = 105, ["Fly|Ride"] = 105, ["Neon"] = 114.68, ["Neon|Ride"] = 109.05, ["Neon|Fly|Ride"] = 427.32, ["Mega|Ride"] = 1071.5, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 17.46, ["Ride"] = 64.26, ["Neon"] = 76.28, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 524.93, ["Mega"] = 278.6, ["Mega|Ride"] = 258.56, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 6.57, ["Ride"] = 37.1, ["Neon"] = 53.47, ["Neon|Ride"] = 100.75, ["Neon|Fly|Ride"] = 213.39, ["Mega"] = 222.29, ["Mega|Ride"] = 269.07, ["Mega|Fly|Ride"] = 381.72}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 14.44, ["Mega|Ride"] = 62.16, ["Mega|Fly|Ride"] = 714.7}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.82, ["Ride"] = 19.3, ["Neon"] = 7.8, ["Neon|Fly"] = 107.18, ["Neon|Ride"] = 59.96, ["Neon|Fly|Ride"] = 114.66, ["Mega"] = 77.16, ["Mega|Ride"] = 269.7, ["Mega|Fly|Ride"] = 309.57}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 4.3, ["Neon"] = 23.63, ["Neon|Ride"] = 309.51, ["Neon|Fly|Ride"] = 200.39, ["Mega"] = 214.31, ["Mega|Ride"] = 286.1, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 7.87, ["Ride"] = 30.86, ["Neon"] = 18, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 98.31, ["Mega|Ride"] = 155.36, ["Mega|Fly|Ride"] = 516.48}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 518.36, ["Ride"] = 525, ["Fly|Ride"] = 593.24, ["Neon|Ride"] = 1534.72, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 7.88, ["Fly"] = 57.22, ["Ride"] = 20.98, ["Fly|Ride"] = 42.88, ["Neon"] = 30.98, ["Neon|Ride"] = 85.74, ["Mega"] = 108.99, ["Mega|Ride"] = 286.1}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 6.45, ["Fly"] = 70.81, ["Ride"] = 28.35, ["Fly|Ride"] = 132.75, ["Neon"] = 52.5, ["Neon|Fly"] = 315, ["Neon|Ride"] = 80.91, ["Mega"] = 284.31, ["Mega|Ride"] = 221.03, ["Mega|Fly|Ride"] = 329.19}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 3.94, ["Fly"] = 91.88, ["Ride"] = 23.23, ["Fly|Ride"] = 321.46, ["Neon"] = 18.54, ["Mega"] = 286.1, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 32.17, ["Ride"] = 23.62, ["Fly|Ride"] = 98.44, ["Neon"] = 7.87, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 28.44, ["Neon|Fly|Ride"] = 105, ["Mega"] = 56.44, ["Mega|Ride"] = 95.55, ["Mega|Fly|Ride"] = 197.4}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.15, ["Neon"] = 2.63, ["Neon|Ride"] = 40.73, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 17.07, ["Mega|Fly|Ride"] = 234.29}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1879.39}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 5.24, ["Neon"] = 52.5, ["Neon|Ride"] = 53.43, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 554.54, ["Mega|Ride"] = 773.29, ["Mega|Fly|Ride"] = 1053.07}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.1, ["Neon"] = 7.22, ["Neon|Ride"] = 45.94, ["Mega"] = 31.26, ["Mega|Ride"] = 64.31, ["Mega|Fly|Ride"] = 353.73}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.75, ["Ride"] = 23.63, ["Fly|Ride"] = 424.96, ["Neon"] = 9.19, ["Neon|Fly"] = 42, ["Neon|Ride"] = 31.11, ["Neon|Fly|Ride"] = 714.7, ["Mega"] = 100.8, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 207.88}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 463.32, ["Fly"] = 543.25, ["Ride"] = 456.75, ["Fly|Ride"] = 528.94, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 7272.13}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 4.47, ["Fly"] = 196.88, ["Ride"] = 84.62, ["Neon"] = 36.25, ["Neon|Ride"] = 130.19, ["Mega"] = 211.87, ["Mega|Ride"] = 195.02}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Ride"] = 45.02, ["Neon"] = 4.14, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 92.76, ["Mega"] = 24.44, ["Mega|Fly"] = 189, ["Mega|Ride"] = 92.76, ["Mega|Fly|Ride"] = 167.9}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 118.12, ["Neon"] = 3.92, ["Neon|Ride"] = 64.31, ["Mega"] = 18.96, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 7.86, ["Fly"] = 62.16, ["Ride"] = 38.59, ["Fly|Ride"] = 59.07, ["Neon"] = 75.48, ["Neon|Ride"] = 84.67, ["Neon|Fly|Ride"] = 158.29, ["Mega"] = 282.19, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 280.38}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 9.09, ["Neon"] = 61.69, ["Neon|Ride"] = 85.74, ["Neon|Fly|Ride"] = 857.2, ["Mega"] = 236.25, ["Mega|Ride"] = 927.49, ["Mega|Fly|Ride"] = 619.11}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 4.3, ["Neon"] = 106.45, ["Mega"] = 582.75, ["Mega|Fly|Ride"] = 927.49}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 17.39, ["Ride"] = 65.63, ["Fly|Ride"] = 92.74, ["Neon"] = 111.78, ["Neon|Ride"] = 92.12, ["Neon|Fly|Ride"] = 773.29, ["Mega"] = 572.18, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 639.19}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 287.16, ["Ride"] = 341.25, ["Fly|Ride"] = 462.53, ["Neon"] = 1815.35, ["Neon|Ride"] = 1567.52, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.93, ["Fly"] = 39.35, ["Ride"] = 44.63, ["Fly|Ride"] = 236.25, ["Neon"] = 57.7, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 188.6, ["Mega|Ride"] = 209.98, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.91, ["Ride"] = 28.88, ["Neon|Ride"] = 196.88, ["Mega"] = 228.38, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 9.63, ["Ride"] = 28.76, ["Fly|Ride"] = 231.84, ["Neon"] = 26.25, ["Neon|Ride"] = 79.32, ["Neon|Fly|Ride"] = 427.37, ["Mega"] = 166.69, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 264.66}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 85.32, ["Neon"] = 6.29, ["Neon|Fly"] = 141.47, ["Neon|Ride"] = 30.19, ["Mega"] = 28.81, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 309.57}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 39.16, ["Ride"] = 57.47, ["Neon"] = 196.88, ["Neon|Ride"] = 189, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 2493.75, ["Mega|Ride"] = 2837.28, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.1, ["Ride"] = 26.24, ["Neon"] = 8.07, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 36.45, ["Neon|Fly|Ride"] = 114.66, ["Mega"] = 47.25, ["Mega|Ride"] = 78.27, ["Mega|Fly|Ride"] = 142.04}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 3.93, ["Neon|Ride"] = 30.01, ["Neon|Fly|Ride"] = 147.26, ["Mega"] = 30.19, ["Mega|Ride"] = 77.16, ["Mega|Fly|Ride"] = 147.88}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 29.35, ["Fly|Ride"] = 262.5, ["Neon"] = 12.73, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 309.57, ["Mega"] = 113.58, ["Mega|Ride"] = 195.02, ["Mega|Fly|Ride"] = 324.68}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 70.61, ["Ride"] = 105, ["Fly|Ride"] = 144.66, ["Neon"] = 337.98, ["Neon|Fly"] = 268.99, ["Neon|Ride"] = 268.99, ["Neon|Fly|Ride"] = 672.67, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 278.25, ["Ride"] = 301.73, ["Fly|Ride"] = 392.44, ["Neon"] = 1429.36, ["Neon|Ride"] = 1089.38, ["Neon|Fly|Ride"] = 1129.35, ["Mega"] = 12857.74, ["Mega|Fly|Ride"] = 6321.73}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 4.6, ["Ride"] = 18.38, ["Neon"] = 19.66, ["Mega"] = 85.44, ["Mega|Ride"] = 150.08, ["Mega|Fly|Ride"] = 286.1}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.63, ["Ride"] = 78.75, ["Fly|Ride"] = 24.94, ["Neon"] = 6.41, ["Neon|Ride"] = 100.75, ["Mega"] = 36.75, ["Mega|Ride"] = 114.29, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 2.63, ["Ride"] = 53.82, ["Fly|Ride"] = 63, ["Neon"] = 46.37, ["Mega"] = 288.1, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 309.57}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 30.19, ["Neon"] = 6.57, ["Neon|Ride"] = 25.62, ["Neon|Fly|Ride"] = 71.8, ["Mega"] = 45.94, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 142.04}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.1, ["Ride"] = 162.88, ["Neon"] = 8.54, ["Mega"] = 32.24, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 10.5, ["Ride"] = 19.48, ["Fly|Ride"] = 45.94, ["Neon"] = 3.47, ["Neon|Ride"] = 28.95, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 31.49, ["Mega|Ride"] = 95.82, ["Mega|Fly|Ride"] = 174.57}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 18.56, ["Fly|Ride"] = 49.88, ["Neon"] = 11.8, ["Neon|Ride"] = 28.95, ["Neon|Fly|Ride"] = 94.49, ["Mega"] = 130.62, ["Mega|Ride"] = 150.02, ["Mega|Fly|Ride"] = 241.97}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 39.34, ["Fly"] = 70.88, ["Ride"] = 51.18, ["Fly|Ride"] = 196.88, ["Neon"] = 155.34, ["Neon|Ride"] = 201.84, ["Mega"] = 458.6, ["Mega|Ride"] = 404.25, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 61.36, ["Fly"] = 124.31, ["Ride"] = 78.68, ["Fly|Ride"] = 210.03, ["Neon"] = 261.84, ["Neon|Ride"] = 309.7, ["Mega"] = 1700.77, ["Mega|Ride"] = 1399.21, ["Mega|Fly|Ride"] = 1233.75}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Fly|Ride"] = 131.25, ["Neon"] = 4.6, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 228.38, ["Mega"] = 45.94, ["Mega|Ride"] = 91.35, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 13.13, ["Fly|Ride"] = 39.32, ["Neon"] = 3.14, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 41.99, ["Mega"] = 24.94, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 52.49, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 39.42, ["Ride"] = 40.24, ["Fly|Ride"] = 1312.5, ["Neon"] = 64.32, ["Neon|Ride"] = 428.66, ["Mega"] = 618.93, ["Mega|Ride"] = 572.18, ["Mega|Fly|Ride"] = 637.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 269.27, ["Fly"] = 357.89, ["Ride"] = 294.45, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 1285.94, ["Mega"] = 6286.37, ["Mega|Fly|Ride"] = 5715.28}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 20.77, ["Fly"] = 209.9, ["Ride"] = 57.31, ["Fly|Ride"] = 141.46, ["Neon"] = 139.11, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 236.81, ["Mega"] = 642.91, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Neon"] = 6.55, ["Neon|Ride"] = 30.76, ["Mega"] = 61.68, ["Mega|Ride"] = 87.84, ["Mega|Fly|Ride"] = 238.02}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.5, ["Fly"] = 214.32, ["Ride"] = 15.89, ["Neon"] = 110.37, ["Neon|Ride"] = 214.34, ["Mega"] = 238.88}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 55.08, ["Fly"] = 261.45, ["Ride"] = 39.35, ["Fly|Ride"] = 57.7, ["Neon"] = 276.46, ["Neon|Ride"] = 270.38, ["Neon|Fly|Ride"] = 190.97, ["Mega"] = 2571.56, ["Mega|Ride"] = 2100, ["Mega|Fly|Ride"] = 835.77}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 63.08, ["Fly"] = 105, ["Ride"] = 79.23, ["Fly|Ride"] = 113.58, ["Neon"] = 380.63, ["Neon|Ride"] = 337.53, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 3143.73, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 269.21, ["Fly"] = 510.03, ["Ride"] = 284.28, ["Fly|Ride"] = 673.32, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 958.13, ["Mega"] = 5000.6, ["Mega|Fly|Ride"] = 3866.41}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 12.73, ["Ride"] = 105, ["Fly|Ride"] = 143.59, ["Neon"] = 94.61, ["Neon|Ride"] = 143.46, ["Neon|Fly|Ride"] = 773.29, ["Mega"] = 364.88, ["Mega|Ride"] = 374.07, ["Mega|Fly|Ride"] = 530.92}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.24, ["Ride"] = 15.96, ["Fly|Ride"] = 62.16, ["Neon"] = 9.06, ["Neon|Fly"] = 71.8, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 74.82, ["Mega"] = 143.59, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 3.61, ["Fly"] = 36.37, ["Ride"] = 17.28, ["Fly|Ride"] = 38.59, ["Neon"] = 23.63, ["Neon|Ride"] = 38.48, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 167.21, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 230.99}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 249.38, ["Ride"] = 286.1, ["Fly|Ride"] = 328.13, ["Neon"] = 1312.5, ["Neon|Ride"] = 1400.44, ["Neon|Fly|Ride"] = 1546.57, ["Mega|Fly|Ride"] = 5956.35}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 39.43, ["Mega|Ride"] = 160.74}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 7.88, ["Fly"] = 21.32, ["Ride"] = 18.38, ["Fly|Ride"] = 36.69, ["Neon"] = 36.44, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 91.77, ["Mega"] = 173.93, ["Mega|Ride"] = 309.57, ["Mega|Fly|Ride"] = 206.38}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 11.8, ["Ride"] = 140.17, ["Neon"] = 93.19, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 608.62, ["Mega|Ride"] = 468.35, ["Mega|Fly|Ride"] = 748.97}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 66.21, ["Fly"] = 100.74, ["Ride"] = 65.63, ["Fly|Ride"] = 99.75, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 357.89, ["Mega|Fly|Ride"] = 1542.94}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 25.36, ["Fly"] = 42.79, ["Ride"] = 26.24, ["Fly|Ride"] = 65.45, ["Neon"] = 123.89, ["Neon|Fly"] = 118.96, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 875.44, ["Mega|Fly|Ride"] = 399.57}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 56.54, ["Neon"] = 2.1, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 199.31, ["Mega"] = 17.07, ["Mega|Fly|Ride"] = 428.61}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 23.19, ["Ride"] = 19.69, ["Neon"] = 2.1, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 23.59, ["Neon|Fly|Ride"] = 66.42, ["Mega"] = 22.32, ["Mega|Fly"] = 39.43, ["Mega|Ride"] = 45.23, ["Mega|Fly|Ride"] = 102.8}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 5.25, ["Ride"] = 35.44, ["Fly|Ride"] = 108.66, ["Neon"] = 27.57, ["Neon|Fly"] = 263.3, ["Neon|Ride"] = 52.45, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 129.61, ["Mega|Fly"] = 309.57, ["Mega|Ride"] = 141.63, ["Mega|Fly|Ride"] = 236.09}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1668.43, ["Ride"] = 1430.63, ["Fly|Ride"] = 1764.99, ["Neon"] = 6857.46, ["Neon|Fly|Ride"] = 4448.09, ["Mega"] = 18429.41, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 459.2, ["Fly"] = 595.91, ["Ride"] = 486.94, ["Fly|Ride"] = 727.13, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1906.2, ["Mega"] = 13912.1, ["Mega|Fly|Ride"] = 6300}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 341.25, ["Fly"] = 450.03, ["Ride"] = 369.63, ["Fly|Ride"] = 367.5, ["Neon"] = 656.25, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 811.56, ["Mega|Fly|Ride"] = 2611.87}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 257.25, ["Fly"] = 356.99, ["Ride"] = 297.07, ["Fly|Ride"] = 423.25, ["Neon"] = 656.25, ["Neon|Fly"] = 3093.35, ["Neon|Ride"] = 818.25, ["Neon|Fly|Ride"] = 681.18, ["Mega|Fly|Ride"] = 2690.63}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Fly"] = 39.34, ["Ride"] = 17.28, ["Fly|Ride"] = 66.94, ["Neon"] = 5.25, ["Neon|Fly"] = 155.44, ["Neon|Ride"] = 25.73, ["Neon|Fly|Ride"] = 64.31, ["Mega"] = 53.34, ["Mega|Ride"] = 65.27, ["Mega|Fly|Ride"] = 156.45}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 156.19, ["Ride"] = 152.25, ["Fly|Ride"] = 196.88, ["Neon"] = 572.18, ["Neon|Ride"] = 641.81, ["Neon|Fly|Ride"] = 624.75, ["Mega"] = 3151.1, ["Mega|Ride"] = 4714.52, ["Mega|Fly|Ride"] = 2064.75}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.1, ["Fly"] = 183.75, ["Ride"] = 21.45, ["Neon"] = 6.34, ["Neon|Ride"] = 39.42, ["Neon|Fly|Ride"] = 155.36, ["Mega"] = 54.01, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 20.31, ["Ride"] = 18.38, ["Fly|Ride"] = 49.12, ["Neon"] = 6.28, ["Neon|Ride"] = 49.3, ["Neon|Fly|Ride"] = 64.31, ["Mega"] = 143.59, ["Mega|Fly"] = 144.66, ["Mega|Ride"] = 137.17, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Neon"] = 2.63, ["Neon|Ride"] = 86.63, ["Neon|Fly|Ride"] = 114.66, ["Mega"] = 23.21, ["Mega|Ride"] = 100.74, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 39.19, ["Ride"] = 65.58, ["Fly|Ride"] = 210, ["Neon"] = 216.78, ["Neon|Ride"] = 420, ["Mega"] = 484.33, ["Mega|Ride"] = 775.41, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.63, ["Fly"] = 65.6, ["Ride"] = 26.25, ["Neon"] = 27.57, ["Neon|Fly|Ride"] = 186.44, ["Mega"] = 105.03, ["Mega|Ride"] = 207.88}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 53.82, ["Neon"] = 2.1, ["Neon|Ride"] = 31.47, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 17.05, ["Mega|Ride"] = 143.59, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 20.36, ["Fly|Ride"] = 62.61, ["Neon"] = 6.48, ["Neon|Fly"] = 42.88, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 67.52, ["Mega"] = 57.63, ["Mega|Fly"] = 197.1, ["Mega|Ride"] = 77.97, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 6.97, ["Fly"] = 57.87, ["Ride"] = 21.38, ["Fly|Ride"] = 55.26, ["Neon"] = 26.8, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 196.69, ["Mega"] = 236.52, ["Mega|Ride"] = 414.68, ["Mega|Fly|Ride"] = 212.17}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 7.86, ["Ride"] = 52.39, ["Neon"] = 113.54, ["Mega"] = 262.5, ["Mega|Ride"] = 572.18}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.83, ["Ride"] = 24.68, ["Neon"] = 42, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 695.62, ["Mega"] = 313.69, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 543.25}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.69, ["Fly|Ride"] = 84, ["Neon"] = 3.75, ["Neon|Ride"] = 105.56, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 26.25, ["Mega|Fly"] = 143.59, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 140.44}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 99.75, ["Fly"] = 189.79, ["Ride"] = 131.25, ["Fly|Ride"] = 263.15, ["Neon"] = 679.33, ["Neon|Ride"] = 572.25, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 8571.83, ["Mega|Fly|Ride"] = 3272.3}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 15.64, ["Fly|Ride"] = 62.61, ["Neon"] = 5.25, ["Neon|Ride"] = 20.36, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 33.58, ["Mega|Ride"] = 66.09, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 6.45, ["Ride"] = 45.94, ["Fly|Ride"] = 107.17, ["Neon"] = 32.82, ["Neon|Ride"] = 128.6, ["Mega"] = 213.28, ["Mega|Ride"] = 313.6, ["Mega|Fly|Ride"] = 436.11}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 54.49, ["Ride"] = 53.74, ["Neon"] = 212.62, ["Neon|Ride"] = 355.69, ["Neon|Fly|Ride"] = 423.25, ["Mega"] = 642.99, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 1028.63}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 160.99, ["Ride"] = 211.13, ["Fly|Ride"] = 287.91, ["Neon"] = 735, ["Neon|Ride"] = 750.15, ["Neon|Fly|Ride"] = 797.19, ["Mega|Fly|Ride"] = 3573.39}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["default"] = 13, ["Neon"] = 92.74, ["Mega"] = 287.44, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 472.54}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 8.07, ["Fly"] = 57.75, ["Ride"] = 53.82, ["Fly|Ride"] = 428.61, ["Neon"] = 111.57, ["Neon|Ride"] = 143.6, ["Neon|Fly|Ride"] = 857.2, ["Mega"] = 425.25, ["Mega|Ride"] = 428.61, ["Mega|Fly|Ride"] = 428.61}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 1114.35, ["Fly"] = 1439.82, ["Ride"] = 918.75, ["Fly|Ride"] = 1004.07, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3209.07, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 5.25, ["Fly"] = 36.75, ["Ride"] = 24.94, ["Fly|Ride"] = 52.5, ["Neon"] = 39.37, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 180.55, ["Mega"] = 302.54, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 291.45}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 7.88, ["Fly"] = 14143.5, ["Ride"] = 52.5, ["Neon"] = 31.5, ["Neon|Ride"] = 71.8, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 183.75, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 408.85}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 17.15, ["Fly|Ride"] = 942.38, ["Neon"] = 14, ["Neon|Ride"] = 1071.61, ["Neon|Fly|Ride"] = 256.39, ["Mega"] = 93.22, ["Mega|Ride"] = 116.21, ["Mega|Fly|Ride"] = 281.81}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 17.15, ["Fly"] = 42.21, ["Ride"] = 45.02, ["Fly|Ride"] = 91.82, ["Neon"] = 83.13, ["Neon|Ride"] = 91.19, ["Neon|Fly|Ride"] = 199.49, ["Mega"] = 275.63, ["Mega|Ride"] = 301.88, ["Mega|Fly|Ride"] = 927.49}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 6.44, ["Fly"] = 52.5, ["Ride"] = 20.36, ["Fly|Ride"] = 46.37, ["Neon"] = 21, ["Neon|Ride"] = 33.24, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 185.51, ["Mega|Fly"] = 157.61, ["Mega|Ride"] = 180.03, ["Mega|Fly|Ride"] = 188.79}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.88, ["Neon"] = 11.81, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 42, ["Mega"] = 70.98, ["Mega|Ride"] = 129.94}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 157.5, ["Fly"] = 214.32, ["Ride"] = 190.97, ["Fly|Ride"] = 301.88, ["Neon|Fly"] = 1083.32, ["Neon|Ride"] = 927.9, ["Neon|Fly|Ride"] = 1059.71, ["Mega|Fly|Ride"] = 3573.39}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 77.67, ["Neon"] = 7.02, ["Neon|Ride"] = 143.6, ["Mega"] = 51.83, ["Mega|Ride"] = 77.18, ["Mega|Fly|Ride"] = 222.87}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 5.25, ["Fly"] = 42.88, ["Neon"] = 59.06, ["Neon|Ride"] = 286.1, ["Mega"] = 164.07, ["Mega|Ride"] = 163.7, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 3.13, ["Fly"] = 36.86, ["Ride"] = 22.32, ["Neon"] = 8.58, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 99.6, ["Mega|Ride"] = 114.71, ["Mega|Fly|Ride"] = 160.74}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 91.87, ["Ride"] = 157.5, ["Fly|Ride"] = 307.13, ["Neon"] = 420, ["Neon|Ride"] = 411.01, ["Neon|Fly|Ride"] = 816.48, ["Mega"] = 1581.57, ["Mega|Ride"] = 1181.25, ["Mega|Fly|Ride"] = 1550.07}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 32.42, ["Ride"] = 48.91, ["Fly|Ride"] = 143.59, ["Neon"] = 131.25, ["Neon|Ride"] = 203.7, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 570.05, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 23.63, ["Ride"] = 51.19, ["Neon"] = 101.07, ["Neon|Ride"] = 85.32, ["Neon|Fly|Ride"] = 212.17, ["Mega"] = 393.75, ["Mega|Ride"] = 414.68, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 22.32, ["Neon"] = 3.94, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 24.66, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 60.82, ["Fly"] = 94.29, ["Ride"] = 78.32, ["Fly|Ride"] = 164.07, ["Neon"] = 236.24, ["Neon|Fly"] = 262.8, ["Neon|Ride"] = 257.19, ["Neon|Fly|Ride"] = 261.18, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Neon"] = 4.65, ["Neon|Ride"] = 23.59, ["Neon|Fly|Ride"] = 588, ["Mega"] = 57.22, ["Mega|Ride"] = 98.44}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 14.33, ["Fly"] = 143.59, ["Ride"] = 30.7, ["Fly|Ride"] = 92.16, ["Neon"] = 108.97, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 394.32, ["Mega|Ride"] = 243.24, ["Mega|Fly|Ride"] = 812.89}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 43.29, ["Ride"] = 82.69, ["Fly|Ride"] = 118.13, ["Neon|Ride"] = 351.75, ["Neon|Fly|Ride"] = 325.5, ["Mega|Ride"] = 1000.77, ["Mega|Fly|Ride"] = 1254.75}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 15.49, ["Ride"] = 14.3, ["Fly|Ride"] = 47.25, ["Neon"] = 2.63, ["Neon|Fly"] = 27.57, ["Neon|Ride"] = 18.57, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 18.36, ["Mega|Ride"] = 31.48, ["Mega|Fly|Ride"] = 72.19}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 2.1, ["Ride"] = 45.94, ["Fly|Ride"] = 1345.32, ["Neon"] = 14.39, ["Neon|Ride"] = 92.64, ["Neon|Fly|Ride"] = 428.61, ["Mega"] = 162.88, ["Mega|Ride"] = 200.39, ["Mega|Fly|Ride"] = 300.02}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 16.93, ["Ride"] = 46.37, ["Neon"] = 85.32, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 319.26, ["Mega"] = 498.08, ["Mega|Ride"] = 402.73, ["Mega|Fly|Ride"] = 640.76}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 23.59, ["Fly|Ride"] = 214.32, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 21.45, ["Mega|Ride"] = 44.63, ["Mega|Fly|Ride"] = 313.04}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 3.93, ["Fly"] = 210, ["Ride"] = 23.63, ["Fly|Ride"] = 124.69, ["Neon"] = 21.45, ["Neon|Ride"] = 64.98, ["Neon|Fly|Ride"] = 420, ["Mega"] = 210, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 309.57, ["Mega|Fly|Ride"] = 322.88}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 14.44, ["Fly"] = 65.63, ["Ride"] = 28.94, ["Fly|Ride"] = 107.63, ["Neon|Ride"] = 79.32, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 496.2, ["Mega|Fly|Ride"] = 572.18}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 2.63, ["Ride"] = 27.64, ["Fly|Ride"] = 77.7, ["Neon"] = 17.05, ["Neon|Ride"] = 39.44, ["Mega"] = 87.94, ["Mega|Ride"] = 214.32, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 11.38, ["Fly"] = 2142.97, ["Ride"] = 105, ["Fly|Ride"] = 91.88, ["Neon"] = 70.88, ["Neon|Ride"] = 109.92, ["Neon|Fly|Ride"] = 6182.77, ["Mega"] = 294.49, ["Mega|Ride"] = 355.04, ["Mega|Fly|Ride"] = 428.61}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.1, ["Ride"] = 71.8, ["Fly|Ride"] = 196.88, ["Neon"] = 6.57, ["Neon|Ride"] = 20.72, ["Mega"] = 70.88, ["Mega|Ride"] = 57.86, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 62.61, ["Fly|Ride"] = 100.74, ["Neon"] = 6.3, ["Neon|Fly|Ride"] = 695.62, ["Mega"] = 22.31, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 23.6}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 63.31, ["Fly"] = 78.75, ["Ride"] = 70.32, ["Fly|Ride"] = 118.13, ["Neon"] = 214.32, ["Neon|Ride"] = 342.92, ["Neon|Fly|Ride"] = 1071.5, ["Mega|Ride"] = 1143.29, ["Mega|Fly|Ride"] = 889.88}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 143.59, ["Neon"] = 2.1, ["Neon|Ride"] = 52.5, ["Mega"] = 18.38, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 91.6}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 537.8, ["Ride"] = 619.33, ["Fly|Ride"] = 672.34, ["Neon"] = 4284.84, ["Neon|Ride"] = 2521.54, ["Neon|Fly|Ride"] = 2999.08, ["Mega"] = 17143.64, ["Mega|Fly|Ride"] = 8571.83}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 7.69, ["Fly"] = 49.88, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon|Ride"] = 105, ["Mega"] = 208.69, ["Mega|Fly|Ride"] = 508.6}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 3.82, ["Fly"] = 17.39, ["Ride"] = 21, ["Fly|Ride"] = 42.56, ["Neon"] = 22.32, ["Neon|Ride"] = 34.17, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 92.76, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 285.03}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 23.63, ["Ride"] = 54.66, ["Fly|Ride"] = 106.32, ["Neon"] = 80.07, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 794.54, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 3.41, ["Fly"] = 28.94, ["Ride"] = 23.19, ["Fly|Ride"] = 131.25, ["Neon"] = 26.25, ["Mega"] = 98.44, ["Mega|Ride"] = 186.44, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 6.57, ["Ride"] = 72.19, ["Fly|Ride"] = 286.1, ["Neon"] = 74.55, ["Neon|Fly"] = 28435.07, ["Neon|Ride"] = 85.31, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 363.57, ["Mega|Ride"] = 401.16, ["Mega|Fly|Ride"] = 414.68}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.82, ["Fly"] = 105, ["Ride"] = 26.25, ["Fly|Ride"] = 59.07, ["Neon"] = 15.75, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 185.51, ["Mega"] = 187.52, ["Mega|Fly"] = 426.46, ["Mega|Ride"] = 171.45, ["Mega|Fly|Ride"] = 321.46}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 34.13, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 17.41, ["Neon|Fly|Ride"] = 34.12, ["Mega"] = 11.8, ["Mega|Fly"] = 61.89, ["Mega|Ride"] = 42.88}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 7.87, ["Ride"] = 26.25, ["Fly|Ride"] = 57.87, ["Neon"] = 43.32, ["Neon|Fly"] = 387.41, ["Neon|Ride"] = 92.17, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 155.36, ["Mega|Ride"] = 170.19, ["Mega|Fly|Ride"] = 183.74}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 255.94, ["Ride"] = 262.5, ["Fly|Ride"] = 391.13, ["Neon"] = 1008.25, ["Neon|Ride"] = 853.13, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 3936.82}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 91.88, ["Ride"] = 149.63, ["Fly|Ride"] = 714.7, ["Neon"] = 398.77, ["Neon|Ride"] = 572.18, ["Mega"] = 2142.48, ["Mega|Ride"] = 2142.97, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.11, ["Ride"] = 17.05, ["Fly|Ride"] = 39.37, ["Neon"] = 13.13, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega|Fly"] = 213.24, ["Mega|Ride"] = 155.36, ["Mega|Fly|Ride"] = 143.59}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 17.39, ["Ride"] = 15.74, ["Fly|Ride"] = 32.82, ["Neon"] = 6.57, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 55.74, ["Mega"] = 97.13, ["Mega|Fly"] = 155.36, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 164.06}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.63, ["Ride"] = 21.19, ["Fly|Ride"] = 98.44, ["Neon"] = 39.38, ["Mega"] = 139.31, ["Mega|Ride"] = 105}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 255.94, ["Fly"] = 301.4, ["Ride"] = 223.13, ["Fly|Ride"] = 315, ["Neon|Ride"] = 2571.86, ["Mega|Fly|Ride"] = 4601.63}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 18.36, ["Ride"] = 16.09, ["Fly|Ride"] = 35.44, ["Neon"] = 15.96, ["Neon|Fly"] = 155.44, ["Neon|Ride"] = 31.47, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 105, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 286.1}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 2.63, ["Ride"] = 42.88, ["Fly|Ride"] = 214.32, ["Neon"] = 21.45, ["Neon|Ride"] = 30.19, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 263.17}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 5.25, ["Neon|Ride"] = 61.69, ["Mega"] = 31.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 182.16}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 15.74, ["Fly"] = 54.95, ["Ride"] = 24.94, ["Fly|Ride"] = 143.59, ["Neon"] = 111.57, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 512.45, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 52.45, ["Ride"] = 80.5, ["Fly|Ride"] = 204.74, ["Neon"] = 117.66, ["Neon|Ride"] = 200.41, ["Neon|Fly|Ride"] = 310.8, ["Mega"] = 439.69, ["Mega|Fly"] = 2250.11, ["Mega|Ride"] = 423.94, ["Mega|Fly|Ride"] = 494.69}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 32.82, ["Fly"] = 91.88, ["Ride"] = 45.91, ["Fly|Ride"] = 80.21, ["Neon"] = 174, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 135.03, ["Neon|Fly|Ride"] = 236.25, ["Mega|Ride"] = 945}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 105, ["Neon|Ride"] = 15.91, ["Neon|Fly|Ride"] = 36.94, ["Mega"] = 13.11, ["Mega|Ride"] = 33.66, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 177.01, ["Fly"] = 243.24, ["Ride"] = 170.63, ["Fly|Ride"] = 236.25, ["Neon"] = 684.69, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 781.18, ["Mega|Fly|Ride"] = 3149.99}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 11.81, ["Fly"] = 65.63, ["Ride"] = 36.8, ["Neon"] = 61.69, ["Neon|Ride"] = 143.59, ["Mega"] = 400.75, ["Mega|Ride"] = 419.99}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 23.59, ["Ride"] = 19.67, ["Fly|Ride"] = 59.07, ["Neon"] = 5.25, ["Mega"] = 60.37, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 145.14}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.94, ["Ride"] = 17.07, ["Fly|Ride"] = 42, ["Neon"] = 2.1, ["Neon|Ride"] = 19.3, ["Neon|Fly|Ride"] = 59.1, ["Mega"] = 13.13, ["Mega|Fly"] = 113.58, ["Mega|Ride"] = 38.07, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 2.63, ["Ride"] = 26.24, ["Fly|Ride"] = 141.91, ["Neon"] = 7.87, ["Neon|Fly|Ride"] = 7143.54, ["Mega"] = 64.32, ["Mega|Ride"] = 122.07, ["Mega|Fly|Ride"] = 354.38}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 11.82, ["Fly"] = 31.1, ["Ride"] = 28.94, ["Fly|Ride"] = 56.88, ["Neon"] = 26.25, ["Neon|Ride"] = 52.56, ["Neon|Fly|Ride"] = 123.52, ["Mega"] = 327.08, ["Mega|Ride"] = 282.14, ["Mega|Fly|Ride"] = 321.56}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 13.13, ["Neon"] = 40.3, ["Neon|Ride"] = 78.75, ["Mega"] = 227.16, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 313.95}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Fly|Ride"] = 139.31, ["Neon"] = 6.13, ["Neon|Ride"] = 42, ["Mega"] = 22.67, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 72.12, ["Mega|Fly|Ride"] = 242.18}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 7.88, ["Ride"] = 28.86, ["Fly|Ride"] = 95.82, ["Neon"] = 20.36, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 118.23, ["Mega"] = 143.59, ["Mega|Ride"] = 104.99, ["Mega|Fly|Ride"] = 212.31}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Fly"] = 42.88, ["Ride"] = 210, ["Neon"] = 3.93, ["Neon|Ride"] = 53.8, ["Mega"] = 24.94, ["Mega|Ride"] = 52.48, ["Mega|Fly|Ride"] = 154.61}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.1, ["Fly"] = 18.9, ["Ride"] = 23.63, ["Fly|Ride"] = 131.25, ["Neon"] = 3.94, ["Neon|Ride"] = 21.45, ["Neon|Fly|Ride"] = 100.12, ["Mega"] = 60.02, ["Mega|Ride"] = 62.79, ["Mega|Fly|Ride"] = 139.14}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1229.13, ["Ride"] = 1181.25, ["Fly|Ride"] = 1207.5, ["Neon"] = 5451.33, ["Neon|Fly|Ride"] = 4969.19, ["Mega|Fly|Ride"] = 14694.75}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 17.05, ["Ride"] = 14.44, ["Fly|Ride"] = 42, ["Neon"] = 18.43, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 41.81, ["Neon|Fly|Ride"] = 69.06, ["Mega"] = 155.36, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.1, ["Ride"] = 79.06, ["Neon"] = 8.97, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 57.87, ["Mega"] = 33.23, ["Mega|Fly"] = 196.88, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 7.77, ["Fly"] = 36.44, ["Ride"] = 28.94, ["Fly|Ride"] = 52.5, ["Neon"] = 41.89, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 91.88, ["Mega|Ride"] = 832.13, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 85.05, ["Ride"] = 16.09, ["Fly|Ride"] = 31.5, ["Neon"] = 5.25, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 24.66, ["Neon|Fly|Ride"] = 64.31, ["Mega"] = 131.25, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 188.66}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 62.35, ["Fly"] = 143.59, ["Ride"] = 122.16, ["Neon"] = 262.5}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 5.23, ["Neon|Ride"] = 70.88, ["Mega"] = 49.88, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 249.1}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 3.68, ["Fly"] = 72.7, ["Ride"] = 26.67, ["Fly|Ride"] = 92.74, ["Neon"] = 16.09, ["Neon|Ride"] = 32.8, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 77.41, ["Mega|Ride"] = 141.46, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 131.23, ["Fly|Ride"] = 65.85, ["Neon"] = 16.79, ["Neon|Fly"] = 62.65, ["Neon|Fly|Ride"] = 106.09, ["Mega"] = 97.52, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 17.39, ["Fly|Ride"] = 44.63, ["Neon"] = 3.94, ["Neon|Ride"] = 26.24, ["Neon|Fly|Ride"] = 59.01, ["Mega"] = 36.44, ["Mega|Fly"] = 428.61, ["Mega|Ride"] = 46.17, ["Mega|Fly|Ride"] = 137.17}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 35.25, ["Fly"] = 21, ["Ride"] = 24.66, ["Fly|Ride"] = 43.04, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 114.66, ["Mega|Ride"] = 286.1, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 853.13, ["Fly"] = 1215.06, ["Ride"] = 853.13, ["Fly|Ride"] = 983.07, ["Neon"] = 2624.99, ["Neon|Ride"] = 2034.38, ["Neon|Fly|Ride"] = 2198.62, ["Mega"] = 10714.77, ["Mega|Fly|Ride"] = 5217.18}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 16.86, ["Ride"] = 21.27, ["Fly|Ride"] = 42.88, ["Neon"] = 2.52, ["Neon|Fly"] = 37.53, ["Neon|Ride"] = 19.25, ["Neon|Fly|Ride"] = 56.37, ["Mega"] = 32.82, ["Mega|Ride"] = 49.79, ["Mega|Fly|Ride"] = 104.9}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 15.75, ["Ride"] = 32.17, ["Fly|Ride"] = 116.82, ["Neon"] = 284.82, ["Neon|Fly"] = 309.7, ["Neon|Ride"] = 231, ["Neon|Fly|Ride"] = 428.61, ["Mega|Ride"] = 357, ["Mega|Fly|Ride"] = 400}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 61.15, ["Fly"] = 100.74, ["Ride"] = 65.63, ["Fly|Ride"] = 113.55, ["Neon"] = 428.66, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 420, ["Mega|Fly|Ride"] = 1680}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 60.35, ["Fly"] = 113.58, ["Ride"] = 45.94, ["Fly|Ride"] = 301.88, ["Neon"] = 155.34, ["Neon|Ride"] = 143.59, ["Neon|Fly|Ride"] = 906.63, ["Mega"] = 525, ["Mega|Ride"] = 881.11, ["Mega|Fly|Ride"] = 692.9}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 13.13, ["Ride"] = 155.34, ["Fly|Ride"] = 143.16, ["Neon"] = 46.49, ["Neon|Ride"] = 64.32, ["Neon|Fly|Ride"] = 141.46, ["Mega"] = 257.17, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 341.25}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 27.57, ["Ride"] = 459.38, ["Neon"] = 71.8, ["Neon|Ride"] = 356.09, ["Neon|Fly|Ride"] = 170.04, ["Mega"] = 210, ["Mega|Fly"] = 231.89, ["Mega|Ride"] = 338.63, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 43.5, ["Neon"] = 242.82, ["Neon|Ride"] = 357.94, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 628.04, ["Mega|Ride"] = 767.2, ["Mega|Fly|Ride"] = 660.85}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 7.85}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 5.91, ["Ride"] = 23.59, ["Fly|Ride"] = 64.98, ["Neon"] = 26.23, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 203.13, ["Mega|Ride"] = 216.57, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 2.1, ["Neon"] = 19.69, ["Mega"] = 705.58}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 31.23, ["Fly"] = 424.94, ["Ride"] = 39.38, ["Fly|Ride"] = 95.82, ["Neon"] = 150.84, ["Neon|Fly"] = 192.91, ["Neon|Ride"] = 127.52, ["Neon|Fly|Ride"] = 162.88, ["Mega|Ride"] = 563.33, ["Mega|Fly|Ride"] = 535.22}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 3.94, ["Fly"] = 26.25, ["Ride"] = 17.07, ["Fly|Ride"] = 40.69, ["Neon"] = 15.75, ["Neon|Fly"] = 50.24, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 328.13, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.78, ["Fly"] = 214.32, ["Ride"] = 25.99, ["Fly|Ride"] = 81.38, ["Neon"] = 27.57, ["Neon|Fly"] = 77.44, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 106.32, ["Mega"] = 105, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 197.71}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 4.3, ["Neon|Ride"] = 42.88, ["Mega"] = 26.25}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 48.57, ["Ride"] = 52.5, ["Fly|Ride"] = 101.07, ["Neon"] = 130.53, ["Neon|Ride"] = 182.19, ["Neon|Fly|Ride"] = 229.31, ["Mega"] = 500.39, ["Mega|Ride"] = 572.23, ["Mega|Fly|Ride"] = 705.37}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 126.04, ["Ride"] = 24.94, ["Neon"] = 15.74, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 72.19, ["Mega"] = 69.58}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 2.63, ["Ride"] = 78.75, ["Neon"] = 44.06, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 300.02, ["Mega"] = 301.88, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 18.36, ["Fly|Ride"] = 62.16, ["Neon"] = 15.74, ["Neon|Ride"] = 20.36, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 131.25, ["Mega|Ride"] = 171.45, ["Mega|Fly|Ride"] = 203.44}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 8.58, ["Fly"] = 52.5, ["Ride"] = 23.63, ["Neon"] = 78.75, ["Neon|Ride"] = 428.61, ["Neon|Fly|Ride"] = 262.02, ["Mega"] = 210, ["Mega|Ride"] = 192, ["Mega|Fly|Ride"] = 414.68}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 5.25, ["Neon"] = 15.74, ["Neon|Ride"] = 108.23, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 105, ["Mega|Ride"] = 261.85}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 26.25, ["Fly|Ride"] = 248.07, ["Neon"] = 168.2, ["Neon|Ride"] = 177.9, ["Mega"] = 628.69, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 677.07}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 33.23, ["Ride"] = 279.57, ["Neon"] = 113.61, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 214.32, ["Mega"] = 656.25, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 642.91}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 13.13, ["Ride"] = 65.63, ["Fly|Ride"] = 231.84, ["Neon"] = 41.91, ["Mega"] = 431.82, ["Mega|Ride"] = 451.7, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 96.46, ["Ride"] = 170.63, ["Fly|Ride"] = 248.08, ["Neon"] = 133.23, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 309.57, ["Mega"] = 347.82, ["Mega|Ride"] = 1082.84, ["Mega|Fly|Ride"] = 700.75}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.94, ["Ride"] = 127.42, ["Neon"] = 11.58, ["Mega"] = 131.25, ["Mega|Ride"] = 328.96}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 17.07, ["Fly|Ride"] = 39.34, ["Neon"] = 6.44, ["Neon|Fly"] = 37.17, ["Neon|Ride"] = 35.7, ["Neon|Fly|Ride"] = 137.81, ["Mega"] = 36.09, ["Mega|Ride"] = 118.95, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 2.63, ["Fly"] = 19.67, ["Ride"] = 25.98, ["Neon"] = 13.13, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 309.57, ["Mega"] = 118.13, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 286.1}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 19.3, ["Fly|Ride"] = 69.57, ["Neon"] = 6.56, ["Neon|Ride"] = 21.84, ["Neon|Fly|Ride"] = 85.73, ["Mega"] = 46.33, ["Mega|Ride"] = 56.41, ["Mega|Fly|Ride"] = 155.36}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.63, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 14.43, ["Neon|Ride"] = 42.6, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 242.82, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 297.21}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.73, ["Ride"] = 26.25, ["Fly|Ride"] = 114.66, ["Neon"] = 87.88, ["Neon|Ride"] = 78.75, ["Mega"] = 463.75, ["Mega|Ride"] = 428.61, ["Mega|Fly|Ride"] = 381.46}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 16.09, ["Ride"] = 23.18, ["Neon"] = 17.39, ["Neon|Fly"] = 57.88, ["Neon|Ride"] = 34.3, ["Neon|Fly|Ride"] = 78.59, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 303.24}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.1, ["Fly"] = 33.71, ["Ride"] = 22.32, ["Fly|Ride"] = 80.93, ["Neon"] = 15.75, ["Neon|Ride"] = 70.74, ["Neon|Fly|Ride"] = 85.73, ["Mega"] = 131.25, ["Mega|Ride"] = 611.83, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.93, ["Fly"] = 36.44, ["Ride"] = 55.74, ["Neon"] = 14.33, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 145.56, ["Mega"] = 60.47, ["Mega|Fly"] = 357.89, ["Mega|Ride"] = 129.93, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 16.09, ["Ride"] = 65.63, ["Fly|Ride"] = 143.59, ["Neon"] = 65.5, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 284.82, ["Mega"] = 249.9, ["Mega|Ride"] = 337.32, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 57.75, ["Ride"] = 79.31, ["Fly|Ride"] = 139.13, ["Neon"] = 208.69, ["Neon|Ride"] = 244.13, ["Neon|Fly|Ride"] = 284.81, ["Mega"] = 918.75, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 917.16}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 42.88, ["Neon"] = 3.61, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 31.5, ["Mega"] = 31.1, ["Mega|Fly"] = 85.73, ["Mega|Ride"] = 71.14, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 15.52, ["Neon"] = 69.57, ["Mega"] = 508.6, ["Mega|Ride"] = 454.13, ["Mega|Fly|Ride"] = 1271.86}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 68.4, ["Ride"] = 82.69, ["Fly|Ride"] = 214.32, ["Neon"] = 213.42, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 285.07, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 1107.95}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 10.77, ["Fly"] = 190.32, ["Ride"] = 56.05, ["Fly|Ride"] = 89.25, ["Neon"] = 85.73, ["Neon|Ride"] = 185.18, ["Neon|Fly|Ride"] = 321.46, ["Mega"] = 175.88, ["Mega|Ride"] = 190.32, ["Mega|Fly|Ride"] = 309.57}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 59.13, ["Fly|Ride"] = 79.31, ["Neon"] = 3.28, ["Neon|Ride"] = 25.35, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 18.41, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 2782.04, ["Ride"] = 17.07, ["Fly|Ride"] = 31.14, ["Neon"] = 15.74, ["Neon|Fly"] = 71.55, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 231.89, ["Mega|Fly"] = 201.75, ["Mega|Ride"] = 211.02, ["Mega|Fly|Ride"] = 183.74}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 21.45, ["Ride"] = 17.07, ["Neon"] = 2.63, ["Neon|Fly"] = 22.05, ["Neon|Ride"] = 15.9, ["Neon|Fly|Ride"] = 77.97, ["Mega"] = 27.88, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 128.63}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 24.94, ["Fly|Ride"] = 91.32, ["Neon"] = 3.76, ["Neon|Fly"] = 42.02, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 92.76, ["Mega"] = 28.88, ["Mega|Fly"] = 168, ["Mega|Ride"] = 49.92, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.88, ["Neon"] = 2.1, ["Neon|Ride"] = 52.66, ["Mega"] = 15.74, ["Mega|Fly|Ride"] = 572.18}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 6.57, ["Ride"] = 47.25, ["Neon"] = 32.8, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 642.91, ["Mega"] = 294, ["Mega|Fly|Ride"] = 214.32}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 9.19, ["Ride"] = 50.38, ["Fly|Ride"] = 71.8, ["Neon"] = 52.45, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 345.85, ["Mega|Fly|Ride"] = 364.88}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 16.09, ["Fly"] = 33.23, ["Ride"] = 19.69, ["Fly|Ride"] = 46.09, ["Neon"] = 35.95, ["Neon|Fly"] = 105, ["Neon|Ride"] = 44.19, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 714.7, ["Mega|Ride"] = 355.93, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 78.68, ["Ride"] = 160.13, ["Fly|Ride"] = 196.87, ["Neon"] = 300.02, ["Neon|Ride"] = 530.46, ["Mega"] = 1909.69, ["Mega|Ride"] = 1036.88, ["Mega|Fly|Ride"] = 1854.96}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 11.48, ["Ride"] = 65.63, ["Fly|Ride"] = 151.87, ["Neon"] = 155.34, ["Neon|Ride"] = 155.44, ["Mega"] = 500.39, ["Mega|Fly"] = 657.9, ["Mega|Ride"] = 567.67}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 24.66, ["Ride"] = 19.48, ["Fly|Ride"] = 42.31, ["Neon"] = 3.94, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 20.39, ["Neon|Fly|Ride"] = 53.76}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 17.39, ["Ride"] = 15.9, ["Fly|Ride"] = 40.69, ["Neon"] = 3.78, ["Neon|Fly"] = 23.36, ["Neon|Ride"] = 19.19, ["Neon|Fly|Ride"] = 42, ["Mega"] = 28.88, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 87.94}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 444.93, ["Ride"] = 421.8, ["Fly|Ride"] = 430.5, ["Neon|Fly|Ride"] = 1761.97, ["Mega|Fly|Ride"] = 7001.05}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 5.92, ["Ride"] = 78.75, ["Fly|Ride"] = 262.5, ["Neon"] = 43.23, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 171.45, ["Mega"] = 323.6, ["Mega|Ride"] = 364.31, ["Mega|Fly|Ride"] = 466.31}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 19.28, ["Fly|Ride"] = 28.94, ["Neon"] = 4.44, ["Neon|Ride"] = 17.15, ["Neon|Fly|Ride"] = 142.23, ["Mega"] = 40.3, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 118.95}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 74.82, ["Ride"] = 135.02, ["Fly|Ride"] = 535.76, ["Neon"] = 218.98, ["Neon|Ride"] = 357.89, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 787.5, ["Mega|Ride"] = 808.05, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 45.94, ["Neon"] = 11.75, ["Neon|Fly"] = 66.26, ["Neon|Ride"] = 23.56, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 91.88, ["Mega|Ride"] = 97.13, ["Mega|Fly|Ride"] = 196.69}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly|Ride"] = 155.34, ["Neon"] = 2.63, ["Neon|Ride"] = 37.02, ["Neon|Fly|Ride"] = 130.73, ["Mega"] = 13.13, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 39.38, ["Ride"] = 74.82, ["Neon"] = 200.93, ["Neon|Ride"] = 244.48, ["Neon|Fly|Ride"] = 300.57, ["Mega"] = 1159.35, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 28.88, ["Neon"] = 5.17, ["Neon|Ride"] = 55.74, ["Mega"] = 49.88, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 262.48}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 31.46, ["Ride"] = 57.28, ["Fly|Ride"] = 141.46, ["Neon"] = 355.62, ["Neon|Ride"] = 402.48, ["Mega|Ride"] = 1714.38, ["Mega|Fly|Ride"] = 963.26}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 3.93, ["Ride"] = 51.19, ["Neon"] = 56.75, ["Neon|Ride"] = 70.81, ["Mega"] = 194.92, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.63, ["Fly"] = 71.8, ["Ride"] = 26.25, ["Neon"] = 13.81, ["Neon|Ride"] = 127.52, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 22.3, ["Ride"] = 31.31, ["Fly|Ride"] = 328.13, ["Neon"] = 184.32, ["Neon|Ride"] = 259.31, ["Mega"] = 393.75, ["Mega|Ride"] = 2598.75}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 107.17, ["Ride"] = 27.08, ["Fly|Ride"] = 239.39, ["Neon"] = 3.89, ["Neon|Fly"] = 65.62, ["Neon|Ride"] = 37.51, ["Neon|Fly|Ride"] = 168, ["Mega"] = 33.6, ["Mega|Ride"] = 80.01, ["Mega|Fly|Ride"] = 136.1}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 13.12, ["Ride"] = 23.61, ["Fly|Ride"] = 38.99, ["Neon"] = 65.63, ["Neon|Ride"] = 17.41, ["Mega"] = 306.09}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 6.97, ["Ride"] = 31.05, ["Fly|Ride"] = 155.34, ["Neon"] = 32.8, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 254.49, ["Mega|Ride"] = 216.82, ["Mega|Fly|Ride"] = 408.84}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 11.78, ["Ride"] = 40.69, ["Fly|Ride"] = 99.8, ["Neon"] = 57.74, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 341.25, ["Mega|Ride"] = 384.57, ["Mega|Fly|Ride"] = 409.5}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 31.11, ["Fly"] = 77.52, ["Ride"] = 28.76, ["Fly|Ride"] = 55.13, ["Neon"] = 102.38, ["Neon|Ride"] = 102.88, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 425.25, ["Mega|Ride"] = 280.88, ["Mega|Fly|Ride"] = 535.76}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 76.13, ["Ride"] = 99.75, ["Fly|Ride"] = 259.88, ["Neon"] = 236.25, ["Neon|Fly"] = 411.24, ["Neon|Ride"] = 288.69, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 1050, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1086.96}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.94, ["Ride"] = 36.44, ["Fly|Ride"] = 262.5, ["Neon"] = 9.19, ["Neon|Fly"] = 41.82, ["Neon|Ride"] = 64.31, ["Neon|Fly|Ride"] = 319.4, ["Mega"] = 77.32, ["Mega|Ride"] = 110.44, ["Mega|Fly|Ride"] = 272.55}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 7.88, ["Ride"] = 28.88, ["Fly|Ride"] = 65.63, ["Neon"] = 31.29, ["Neon|Ride"] = 80.38, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 92.76, ["Mega|Fly"] = 286.1}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 10.5, ["Ride"] = 28.94, ["Fly|Ride"] = 1429.36, ["Neon"] = 39.38, ["Neon|Ride"] = 67.18, ["Neon|Fly|Ride"] = 158.11, ["Mega|Ride"] = 402.89, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 11.82, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 41.25, ["Mega"] = 11.19, ["Mega|Fly"] = 77.68, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 57.75}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 56.32, ["Ride"] = 108.86, ["Neon"] = 223.13, ["Neon|Fly"] = 2429.35, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 500.39, ["Mega"] = 943.72, ["Mega|Ride"] = 708.75, ["Mega|Fly|Ride"] = 931.88}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21, ["Fly|Ride"] = 72.19, ["Neon"] = 3.92, ["Neon|Ride"] = 186.44, ["Mega"] = 46.05, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 21, ["Fly|Ride"] = 64.31, ["Neon"] = 24.94, ["Neon|Ride"] = 28.95, ["Neon|Fly|Ride"] = 54.49, ["Mega"] = 134.37, ["Mega|Ride"] = 418.69, ["Mega|Fly|Ride"] = 410.17}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 69.57, ["Ride"] = 118.11, ["Fly|Ride"] = 257.17, ["Neon"] = 222.92, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 514.32, ["Mega"] = 800.63, ["Mega|Ride"] = 903, ["Mega|Fly|Ride"] = 1020.73}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 36.75, ["Neon"] = 7.86, ["Neon|Ride"] = 1417.21, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 49.88, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 143.59, ["Mega|Fly|Ride"] = 238.02}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 25.67}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 59.07, ["Fly|Ride"] = 262.47, ["Neon"] = 5.25, ["Neon|Ride"] = 32.55, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 28.3, ["Mega|Ride"] = 105.57, ["Mega|Fly|Ride"] = 245.69}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 103.68, ["Ride"] = 143.59, ["Fly|Ride"] = 290.97, ["Neon"] = 638.96, ["Neon|Ride"] = 786.19, ["Neon|Fly|Ride"] = 726.48, ["Mega|Ride"] = 2937.79, ["Mega|Fly|Ride"] = 2296.88}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.82, ["Ride"] = 52.5, ["Neon"] = 18.38, ["Neon|Ride"] = 61.64, ["Mega"] = 131.25, ["Mega|Ride"] = 155.36}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.63, ["Fly"] = 71.8, ["Ride"] = 19.69, ["Neon"] = 3.93, ["Neon|Ride"] = 23.4, ["Neon|Fly|Ride"] = 90.02, ["Mega"] = 24.94, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 227.07}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 5.25, ["Fly"] = 131.25, ["Ride"] = 26.25, ["Neon"] = 36.68, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 428.61, ["Mega"] = 342.89, ["Mega|Ride"] = 321.46, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 10.17, ["Fly"] = 75.17, ["Ride"] = 21.38, ["Fly|Ride"] = 39.38, ["Neon"] = 40.58, ["Neon|Ride"] = 92.17, ["Neon|Fly|Ride"] = 257.17, ["Mega"] = 393.75, ["Mega|Ride"] = 385.74, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 21.45, ["Ride"] = 56.44, ["Fly|Ride"] = 100.74, ["Neon"] = 155.34, ["Neon|Ride"] = 171.45, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 497.44, ["Mega|Ride"] = 418.94, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 118.12, ["Fly"] = 341.25, ["Ride"] = 192.94, ["Fly|Ride"] = 208.69, ["Neon"] = 630, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 511.88, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 6.57, ["Fly"] = 19.24, ["Ride"] = 19.22, ["Fly|Ride"] = 26.25, ["Neon"] = 35.43, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 32.81, ["Neon|Fly|Ride"] = 87.03, ["Mega|Ride"] = 303.75, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 2.63, ["Ride"] = 24.66, ["Neon"] = 13.13, ["Neon|Ride"] = 41.75, ["Mega"] = 145.69, ["Mega|Ride"] = 157.33, ["Mega|Fly|Ride"] = 483.25}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 10.76, ["Fly"] = 218.02, ["Neon"] = 76.13, ["Mega"] = 420, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 543.25}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 34.33, ["Ride"] = 48.57, ["Fly|Ride"] = 91.88, ["Neon"] = 157.49, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 249.38, ["Mega|Ride"] = 728.44, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 10.4, ["Ride"] = 210, ["Neon"] = 127.14, ["Neon|Ride"] = 158.62, ["Mega"] = 339.94, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 619.11}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 267.88, ["Ride"] = 367.5, ["Fly|Ride"] = 393.75, ["Neon"] = 1312.5, ["Neon|Ride"] = 1050, ["Mega"] = 5429.19}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 27.18, ["Fly"] = 32.82, ["Ride"] = 31.08, ["Fly|Ride"] = 62.99, ["Neon"] = 190.97, ["Neon|Ride"] = 167.19, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 1019.82, ["Mega|Ride"] = 927.49, ["Mega|Fly|Ride"] = 548.63}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 28.93, ["Ride"] = 14.44, ["Fly|Ride"] = 39.38, ["Neon"] = 2.63, ["Neon|Fly"] = 51.19, ["Neon|Ride"] = 16.56, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 14.44, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 87.94}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.63, ["Ride"] = 52.41, ["Neon"] = 16.06, ["Neon|Fly|Ride"] = 200.39, ["Mega"] = 105, ["Mega|Ride"] = 219.19, ["Mega|Fly|Ride"] = 383.92}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.56, ["Ride"] = 32.82, ["Fly|Ride"] = 100.09, ["Neon"] = 13.11, ["Neon|Ride"] = 66.45, ["Neon|Fly|Ride"] = 122.49, ["Mega"] = 116.81, ["Mega|Fly"] = 572.18, ["Mega|Ride"] = 113.93, ["Mega|Fly|Ride"] = 342.57}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 393.75, ["Fly"] = 579.6, ["Ride"] = 431.82, ["Fly|Ride"] = 459.38, ["Neon"] = 2142.97, ["Neon|Ride"] = 1714.59, ["Neon|Fly|Ride"] = 1522.5, ["Mega|Ride"] = 6428.87, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 18.38, ["Fly|Ride"] = 34.12, ["Neon"] = 34.13, ["Neon|Ride"] = 31.08, ["Neon|Fly|Ride"] = 62.62, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 242.18}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.81, ["Fly"] = 21.21, ["Ride"] = 21, ["Fly|Ride"] = 57.75, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 295.74, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 857.2}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 6.44, ["Fly"] = 71.8, ["Ride"] = 30.19, ["Fly|Ride"] = 71.8, ["Neon"] = 17.39, ["Neon|Fly"] = 47.16, ["Neon|Ride"] = 57.88, ["Neon|Fly|Ride"] = 105.03, ["Mega"] = 120.47, ["Mega|Fly"] = 114.66, ["Mega|Ride"] = 111.56, ["Mega|Fly|Ride"] = 294.49}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 71.38, ["Fly"] = 94.5, ["Ride"] = 52.5, ["Fly|Ride"] = 85.73, ["Neon"] = 139.31, ["Mega"] = 646.12, ["Mega|Ride"] = 612.9, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 28.04, ["Fly|Ride"] = 57.87, ["Neon"] = 10.49, ["Neon|Fly|Ride"] = 210, ["Mega"] = 94.31, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 184.31, ["Mega|Fly|Ride"] = 849.85}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 5.24, ["Fly"] = 52.49, ["Ride"] = 23.63, ["Fly|Ride"] = 76.1, ["Neon"] = 121.04, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 92.76, ["Mega"] = 711.38, ["Mega|Ride"] = 572.25, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 19.69, ["Fly|Ride"] = 286.1, ["Neon"] = 3.93, ["Neon|Ride"] = 42.75, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 26.25, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 6.41, ["Ride"] = 1325.43, ["Neon"] = 71.6, ["Mega"] = 265.75}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 14.21, ["Ride"] = 26.25, ["Neon"] = 36.75, ["Neon|Ride"] = 151.96, ["Mega"] = 263.38, ["Mega|Ride"] = 321.46, ["Mega|Fly|Ride"] = 570.05}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 10.49, ["Fly"] = 34.3, ["Ride"] = 26.38, ["Fly|Ride"] = 82.89, ["Neon"] = 54.66, ["Neon|Fly"] = 44.09, ["Neon|Ride"] = 59.06, ["Neon|Fly|Ride"] = 105, ["Mega"] = 619.11, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 334.36}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 172.75, ["Fly"] = 309.51, ["Ride"] = 170.63, ["Fly|Ride"] = 203.44, ["Neon"] = 706.13, ["Neon|Ride"] = 809.08, ["Neon|Fly|Ride"] = 656.25, ["Mega|Fly|Ride"] = 4011}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 56.95, ["Neon"] = 36.18, ["Neon|Ride"] = 36.45, ["Neon|Fly|Ride"] = 130.6, ["Mega"] = 200.82, ["Mega|Ride"] = 284.28, ["Mega|Fly|Ride"] = 309.57}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 2.1, ["Fly"] = 71.8, ["Ride"] = 21.04, ["Neon"] = 11.8, ["Neon|Ride"] = 274.32, ["Neon|Fly|Ride"] = 142.8, ["Mega"] = 163.15, ["Mega|Ride"] = 182.16, ["Mega|Fly|Ride"] = 391.79}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 39.38, ["Ride"] = 97.13, ["Fly|Ride"] = 196.88, ["Neon"] = 63.58, ["Neon|Ride"] = 131.14, ["Neon|Fly|Ride"] = 315, ["Mega"] = 308.44, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 45.91, ["Fly"] = 393.75, ["Ride"] = 74.82, ["Fly|Ride"] = 131.25, ["Neon"] = 286.1, ["Neon|Ride"] = 219.19, ["Neon|Fly|Ride"] = 328.96, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1107.95}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 13.13, ["Fly"] = 88.11, ["Ride"] = 45.94, ["Fly|Ride"] = 103.69, ["Neon"] = 34.23, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 355.93, ["Mega"] = 154.2, ["Mega|Fly"] = 476.83, ["Mega|Ride"] = 157.49, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.5, ["Fly"] = 26.25, ["Ride"] = 16.09, ["Fly|Ride"] = 59.06, ["Neon"] = 9.19, ["Neon|Ride"] = 33.5, ["Mega"] = 286.1, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 6.57, ["Ride"] = 37.22, ["Fly|Ride"] = 428.61, ["Neon"] = 23.19, ["Neon|Ride"] = 76.49, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 110.25, ["Mega|Fly"] = 286.1, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 341.97}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 58.32, ["Ride"] = 115.5, ["Fly|Ride"] = 183.75, ["Neon"] = 165.8, ["Neon|Ride"] = 239.96, ["Neon|Fly|Ride"] = 297.93, ["Mega"] = 577.5, ["Mega|Ride"] = 454.99, ["Mega|Fly|Ride"] = 589.31}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 2.63, ["Neon"] = 6.55, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 51.18, ["Mega|Ride"] = 118.01, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 3.94, ["Ride"] = 212.63, ["Neon"] = 42, ["Neon|Ride"] = 714.78, ["Neon|Fly|Ride"] = 428.61, ["Mega"] = 206.07, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 402.31}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1181.25, ["Fly"] = 2142.97, ["Ride"] = 1179.94, ["Fly|Ride"] = 1298.07, ["Neon|Ride"] = 4332.07, ["Neon|Fly|Ride"] = 3937.5, ["Mega|Ride"] = 12715.22, ["Mega|Fly|Ride"] = 13695.93}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 11.81, ["Ride"] = 35.44, ["Neon"] = 65.63, ["Neon|Ride"] = 170.4, ["Neon|Fly|Ride"] = 155.36, ["Mega"] = 281.53, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 339.94}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 6.41, ["Fly"] = 143.59, ["Ride"] = 27.78, ["Fly|Ride"] = 94.31, ["Neon"] = 11.81, ["Neon|Fly"] = 30.96, ["Neon|Ride"] = 43.2, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 94.31, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 9.18, ["Ride"] = 71.8, ["Neon"] = 39.35, ["Mega|Ride"] = 385.88}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Ride"] = 23.59, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 15.74, ["Mega|Ride"] = 57.86, ["Mega|Fly|Ride"] = 103.69}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 76.06, ["Ride"] = 129.94, ["Fly|Ride"] = 293.67, ["Neon"] = 311.72, ["Neon|Ride"] = 476.87, ["Neon|Fly|Ride"] = 547.03, ["Mega"] = 1050, ["Mega|Ride"] = 1008, ["Mega|Fly|Ride"] = 1102.5}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.94, ["Ride"] = 22.03, ["Fly|Ride"] = 131.25, ["Neon"] = 23.63, ["Neon|Ride"] = 84, ["Mega"] = 158.59, ["Mega|Ride"] = 220.82, ["Mega|Fly|Ride"] = 248.6}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.5, ["Ride"] = 22.32, ["Neon"] = 10.5, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 114.63, ["Mega|Ride"] = 141.46, ["Mega|Fly|Ride"] = 259.56}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 30.98, ["Fly"] = 65.63, ["Ride"] = 32.82, ["Fly|Ride"] = 257.17, ["Neon"] = 76.13, ["Neon|Ride"] = 122.18, ["Neon|Fly|Ride"] = 215.31, ["Mega"] = 308.7, ["Mega|Ride"] = 309.57, ["Mega|Fly|Ride"] = 418.69}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 3.94, ["Fly"] = 170.63, ["Ride"] = 31.5, ["Fly|Ride"] = 71.8, ["Neon"] = 36.74, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 199.8, ["Mega"] = 195.02, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 417.89}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 40.94, ["Neon"] = 400.75, ["Neon|Ride"] = 933.19, ["Neon|Fly|Ride"] = 889.23, ["Mega"] = 1312.5, ["Mega|Ride"] = 927.49, ["Mega|Fly|Ride"] = 1391.22}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.89, ["Ride"] = 67.6, ["Neon"] = 15.1, ["Neon|Ride"] = 83.22, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 80.07, ["Mega|Ride"] = 106.76, ["Mega|Fly|Ride"] = 237.05}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 6.57, ["Fly"] = 65.63, ["Ride"] = 24.5, ["Fly|Ride"] = 49.24, ["Neon"] = 66.66, ["Neon|Ride"] = 77.17, ["Neon|Fly|Ride"] = 280.88, ["Mega"] = 215.52, ["Mega|Ride"] = 288.75, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 103.84, ["Ride"] = 139.13, ["Fly|Ride"] = 260.82, ["Neon"] = 527.84, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 577.5, ["Mega|Ride"] = 1706.25, ["Mega|Fly|Ride"] = 2474.05}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 6562.5, ["Neon"] = 15.64, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 63, ["Mega"] = 92.76, ["Mega|Ride"] = 99.71, ["Mega|Fly|Ride"] = 182.44}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 4.25, ["Fly"] = 52.65, ["Ride"] = 18.56, ["Fly|Ride"] = 39.38, ["Neon"] = 23.61, ["Neon|Ride"] = 31.34, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 157.5, ["Mega|Ride"] = 158.59, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 18.36, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Fly"] = 22.97, ["Neon|Ride"] = 13.79, ["Neon|Fly|Ride"] = 42.57, ["Mega"] = 11.75, ["Mega|Ride"] = 31.5, ["Mega|Fly|Ride"] = 75.84}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.59, ["Ride"] = 15.75, ["Neon"] = 3.29, ["Neon|Ride"] = 42.88, ["Neon|Fly|Ride"] = 77.68, ["Mega"] = 14.44, ["Mega|Fly"] = 85.73, ["Mega|Ride"] = 64.32, ["Mega|Fly|Ride"] = 143.59}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.1, ["Fly"] = 134.36, ["Ride"] = 42.88, ["Neon"] = 11.81, ["Neon|Ride"] = 64.32, ["Mega"] = 147, ["Mega|Ride"] = 207.88, ["Mega|Fly|Ride"] = 486.46}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 42, ["Ride"] = 143.59, ["Neon"] = 126, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 463.75, ["Mega|Ride"] = 572.18}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 3.81, ["Fly"] = 17.07, ["Ride"] = 17.05, ["Fly|Ride"] = 26.25, ["Neon"] = 13.13, ["Neon|Fly"] = 32.91, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 52.74, ["Mega"] = 105, ["Mega|Fly"] = 213.67, ["Mega|Ride"] = 114.66, ["Mega|Fly|Ride"] = 165.02}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 3.03, ["Fly"] = 39.38, ["Ride"] = 18.47, ["Fly|Ride"] = 58.47, ["Neon"] = 11.81, ["Neon|Fly"] = 52.79, ["Neon|Ride"] = 23.72, ["Neon|Fly|Ride"] = 59.01, ["Mega"] = 108.94, ["Mega|Fly"] = 186.44, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 3.94, ["Fly"] = 129.94, ["Ride"] = 28.86, ["Fly|Ride"] = 115.71, ["Neon"] = 28.88, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 93.85, ["Mega|Fly"] = 213.67, ["Mega|Ride"] = 107.17, ["Mega|Fly|Ride"] = 185.51}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 7.64, ["Fly"] = 91.88, ["Ride"] = 27.88, ["Fly|Ride"] = 85.32, ["Neon"] = 59.85, ["Neon|Ride"] = 92.08, ["Neon|Fly|Ride"] = 199.11, ["Mega"] = 255.02, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 356.9}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 5.39, ["Neon"] = 45.94, ["Mega"] = 548.63, ["Mega|Ride"] = 313.69, ["Mega|Fly|Ride"] = 619.11}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.76, ["Fly"] = 62.61, ["Ride"] = 18.15, ["Fly|Ride"] = 61.58, ["Neon"] = 14.12, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 56.44, ["Neon|Fly|Ride"] = 105, ["Mega"] = 286.1, ["Mega|Ride"] = 185.51, ["Mega|Fly|Ride"] = 320.25}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Ride"] = 15.96, ["Fly|Ride"] = 46.37, ["Neon"] = 15.74, ["Neon|Fly"] = 77.73, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 135.02, ["Mega|Ride"] = 160.74, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 174.57, ["Fly"] = 393.75, ["Ride"] = 213.94, ["Fly|Ride"] = 236.25, ["Neon"] = 904.32, ["Neon|Ride"] = 883.98, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 3.94, ["Fly|Ride"] = 107.17, ["Neon"] = 15.99, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 102.87, ["Mega|Ride"] = 309.57}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 2.63, ["Ride"] = 19.69, ["Fly|Ride"] = 72.58, ["Neon"] = 23.59, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 107.17, ["Mega"] = 141.75, ["Mega|Fly"] = 286.1, ["Mega|Ride"] = 195.56, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 3.83, ["Ride"] = 33.23, ["Fly|Ride"] = 143.59, ["Neon"] = 40.69, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 642.91, ["Mega"] = 278.25, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 944.35}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 23.59, ["Ride"] = 15.72, ["Fly|Ride"] = 34.47, ["Neon"] = 2.1, ["Neon|Fly"] = 21.45, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 42, ["Mega"] = 16.09, ["Mega|Fly"] = 84, ["Mega|Ride"] = 35.59, ["Mega|Fly|Ride"] = 95.55}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 3.94, ["Fly"] = 31.5, ["Ride"] = 19.69, ["Fly|Ride"] = 91.65, ["Neon"] = 10.5, ["Neon|Ride"] = 34.42, ["Neon|Fly|Ride"] = 80.38, ["Mega"] = 141.48, ["Mega|Ride"] = 85.73, ["Mega|Fly|Ride"] = 129.94}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 5.24, ["Ride"] = 65.63, ["Neon"] = 8.55, ["Neon|Ride"] = 285.07, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 34.8, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 69.57, ["Fly"] = 143.59, ["Ride"] = 85.49, ["Fly|Ride"] = 141.75, ["Neon|Fly|Ride"] = 443.63, ["Mega|Ride"] = 3573.39, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 6.44, ["Fly"] = 78.75, ["Ride"] = 20.2, ["Fly|Ride"] = 143.59, ["Neon"] = 27.88, ["Neon|Ride"] = 66.13, ["Neon|Fly|Ride"] = 100.74, ["Mega"] = 126.24, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 303.85}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Fly|Ride"] = 143.59, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 520.56, ["Mega"] = 81.38, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 56.39, ["Fly"] = 143.59, ["Ride"] = 72.19, ["Fly|Ride"] = 110.25, ["Neon"] = 155.34, ["Neon|Ride"] = 214.32, ["Neon|Fly|Ride"] = 339.94, ["Mega"] = 507.97, ["Mega|Ride"] = 642.91, ["Mega|Fly|Ride"] = 682.5}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 13.11, ["Ride"] = 14.44, ["Fly|Ride"] = 321.46, ["Neon"] = 2.1, ["Neon|Fly"] = 16.09, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 34.69, ["Mega"] = 21.25, ["Mega|Ride"] = 25.73, ["Mega|Fly|Ride"] = 65.35}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 3.94, ["Neon|Ride"] = 28.93, ["Mega"] = 19.3, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 59.07, ["Mega|Fly|Ride"] = 178.52}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 7.28, ["Neon|Ride"] = 69.28, ["Mega"] = 45.8, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 8.45, ["Fly"] = 56.47, ["Ride"] = 19.69, ["Fly|Ride"] = 143.07, ["Neon"] = 11.21, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 91.88, ["Mega|Fly"] = 185.51, ["Mega|Ride"] = 99.64, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 42.73, ["Neon"] = 2.1, ["Neon|Ride"] = 20.89, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 14.44, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 32.17, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 14.44, ["Ride"] = 42, ["Fly|Ride"] = 143.59, ["Neon"] = 42.72, ["Neon|Fly"] = 185.59, ["Neon|Ride"] = 114.68, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 414.68, ["Mega|Ride"] = 463.75, ["Mega|Fly|Ride"] = 407.4}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2100, ["Fly"] = 2126.25, ["Ride"] = 2218.13, ["Fly|Ride"] = 2315.25, ["Neon|Ride"] = 7887.03, ["Neon|Fly|Ride"] = 7714.64, ["Mega|Fly|Ride"] = 22858.89}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 28.94, ["Ride"] = 19.69, ["Fly|Ride"] = 45.83, ["Neon"] = 6.4, ["Neon|Fly"] = 61.99, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 46.07, ["Mega"] = 69.13, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 137.82}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 2.63, ["Neon"] = 17.73, ["Neon|Ride"] = 33.24, ["Neon|Fly|Ride"] = 248.12, ["Mega"] = 118.13, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 642.91}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 28.87, ["Ride"] = 94.5, ["Fly|Ride"] = 157.5, ["Neon"] = 84, ["Neon|Ride"] = 118.13, ["Mega"] = 381.94, ["Mega|Ride"] = 382.86, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 40.22, ["Ride"] = 157.5, ["Neon"] = 140.38, ["Mega"] = 773.29, ["Mega|Ride"] = 532.88, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 134.67, ["Fly"] = 283.42, ["Ride"] = 183.75, ["Fly|Ride"] = 269.07, ["Neon"] = 1158.05, ["Neon|Fly"] = 857.3, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 742.88, ["Mega"] = 6428.87, ["Mega|Fly|Ride"] = 3091.97}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 7.69, ["Ride"] = 31.11, ["Fly|Ride"] = 96.15, ["Neon"] = 20.84, ["Neon|Fly"] = 36.45, ["Neon|Ride"] = 114.68, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 140.38, ["Mega|Fly"] = 150.02, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.63, ["Ride"] = 64.31, ["Neon"] = 11.81, ["Mega"] = 90.02, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Ride"] = 31.8, ["Fly|Ride"] = 91.88, ["Neon"] = 7.76, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 106.09, ["Mega"] = 69.07, ["Mega|Fly"] = 155.36, ["Mega|Ride"] = 82.69, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 11.82, ["Neon"] = 286.1, ["Neon|Ride"] = 250.78, ["Mega"] = 257.39, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 16.54, ["Mega|Ride"] = 100.74, ["Mega|Fly|Ride"] = 257.17}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 90.57, ["Fly"] = 139.11, ["Ride"] = 135.53, ["Fly|Ride"] = 143.59, ["Neon"] = 379.07, ["Neon|Ride"] = 355.79, ["Neon|Fly|Ride"] = 427.53, ["Mega"] = 3937.5, ["Mega|Fly|Ride"] = 1697.7}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 6.44, ["Neon|Ride"] = 155.36, ["Mega"] = 108.99}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 42.81, ["Ride"] = 71.8, ["Fly|Ride"] = 128.6, ["Neon"] = 257.01, ["Neon|Ride"] = 557.52, ["Neon|Fly|Ride"] = 570.05, ["Mega"] = 1857.96, ["Mega|Ride"] = 2857.64, ["Mega|Fly|Ride"] = 1376.82}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 16.72, ["Fly|Ride"] = 71.28, ["Neon"] = 3.92, ["Neon|Fly"] = 81.2, ["Neon|Ride"] = 39.38, ["Mega"] = 28.87, ["Mega|Ride"] = 136.82, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.63, ["Ride"] = 2849.02, ["Neon"] = 12.49, ["Mega"] = 66.94, ["Mega|Ride"] = 185.89, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 4.97, ["Ride"] = 39.38, ["Fly|Ride"] = 143.07, ["Neon"] = 27.03, ["Neon|Fly"] = 291.38, ["Neon|Fly|Ride"] = 286.1, ["Mega"] = 107.63, ["Mega|Ride"] = 316.1, ["Mega|Fly|Ride"] = 309.57}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 375.38, ["Ride"] = 535.76, ["Fly|Ride"] = 506.63, ["Neon"] = 905.63, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 1279.69, ["Mega"] = 4071.63, ["Mega|Ride"] = 2690.63, ["Mega|Fly|Ride"] = 3149.65}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 30.75, ["Ride"] = 39.37, ["Fly|Ride"] = 101.3, ["Neon"] = 155.34, ["Neon|Ride"] = 160.74, ["Neon|Fly|Ride"] = 207.88, ["Mega"] = 1086.49, ["Mega|Ride"] = 682.5, ["Mega|Fly|Ride"] = 769.67}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 19.67, ["Fly|Ride"] = 39.38, ["Neon"] = 7.86, ["Neon|Ride"] = 20.89, ["Neon|Fly|Ride"] = 118.95, ["Mega"] = 46.39, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 195.57}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 8.23, ["Fly"] = 110.36, ["Ride"] = 26.25, ["Fly|Ride"] = 158.59, ["Neon"] = 36.74, ["Neon|Ride"] = 55.74, ["Neon|Fly|Ride"] = 149.15, ["Mega"] = 232, ["Mega|Fly"] = 855.74, ["Mega|Ride"] = 252.33, ["Mega|Fly|Ride"] = 350.44}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.35, ["Ride"] = 19.69, ["Fly|Ride"] = 107.17, ["Neon"] = 45.94, ["Neon|Ride"] = 428.66, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 347.82, ["Mega|Fly|Ride"] = 363.25}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 2.63, ["Neon"] = 16.05, ["Mega"] = 59.07, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 4.3, ["Fly"] = 86.62, ["Ride"] = 17.07, ["Fly|Ride"] = 55.13, ["Neon"] = 7.88, ["Neon|Ride"] = 65.58, ["Mega"] = 143.42, ["Mega|Ride"] = 341.83}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 105, ["Ride"] = 112.88, ["Fly|Ride"] = 157.35, ["Neon|Fly"] = 714.78, ["Neon|Ride"] = 535.5, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 2857.64}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 36.74, ["Ride"] = 63.24, ["Neon"] = 141.46, ["Neon|Ride"] = 93.22, ["Mega|Fly|Ride"] = 689.06}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1876.88, ["Ride"] = 1900.5, ["Fly|Ride"] = 1883.44, ["Neon"] = 12857.74, ["Neon|Fly|Ride"] = 4593.75, ["Mega|Fly|Ride"] = 19815.9}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 42.57, ["Neon"] = 10.01, ["Neon|Fly"] = 155.44, ["Neon|Ride"] = 59.05, ["Neon|Fly|Ride"] = 187.52, ["Mega"] = 54.85, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 80.07, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 5.86, ["Ride"] = 34.13, ["Neon"] = 21, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 192.88, ["Mega"] = 95.82, ["Mega|Ride"] = 204.1, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1181.25, ["Fly"] = 1576.16, ["Ride"] = 1168.13, ["Fly|Ride"] = 1220.63, ["Neon"] = 4313.35, ["Neon|Ride"] = 4065.69, ["Neon|Fly|Ride"] = 3674.99, ["Mega"] = 17777.33, ["Mega|Ride"] = 16225.38, ["Mega|Fly|Ride"] = 12677.44}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 50.91, ["Ride"] = 75.02, ["Neon"] = 258.66, ["Neon|Ride"] = 342.89, ["Neon|Fly|Ride"] = 750.1, ["Mega"] = 763.88, ["Mega|Ride"] = 654.94, ["Mega|Fly|Ride"] = 761.25}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 3.81, ["Ride"] = 104.99, ["Neon"] = 13.13, ["Mega"] = 231.84, ["Mega|Fly"] = 213.24, ["Mega|Ride"] = 224.94, ["Mega|Fly|Ride"] = 360.29}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 3.93, ["Neon|Fly"] = 60.33, ["Neon|Ride"] = 32.82, ["Mega"] = 15.74, ["Mega|Ride"] = 68.25}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 71.8, ["Ride"] = 85.73, ["Fly|Ride"] = 143.59, ["Neon"] = 620.18, ["Neon|Fly"] = 459.38, ["Neon|Fly|Ride"] = 1069.35, ["Mega"] = 8571.83, ["Mega|Fly|Ride"] = 2318.7}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 3.93, ["Ride"] = 79.06, ["Neon"] = 18.38, ["Neon|Ride"] = 153.02, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 135.85, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 428.61}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 78.75, ["Ride"] = 157.5, ["Neon"] = 587.19, ["Neon|Ride"] = 498.75, ["Neon|Fly|Ride"] = 642.91, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 1857.96}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 8.58, ["Fly"] = 98.44, ["Ride"] = 39.38, ["Neon"] = 62.19, ["Neon|Ride"] = 70.35, ["Mega"] = 110.25, ["Mega|Ride"] = 328.96, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 205.72, ["Fly"] = 371.82, ["Ride"] = 307.13, ["Fly|Ride"] = 293.61, ["Neon|Ride"] = 1065.45, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 4637.38}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 3.56, ["Fly"] = 32.82, ["Ride"] = 19.3, ["Fly|Ride"] = 588, ["Neon"] = 143.59, ["Neon|Ride"] = 91.76, ["Neon|Fly|Ride"] = 100.74, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 333.38}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 15.73, ["Ride"] = 15.75, ["Fly|Ride"] = 39.38, ["Neon"] = 3.84, ["Neon|Fly"] = 32.82, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 52.41, ["Mega"] = 39.38, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 918.75, ["Fly"] = 1084.34, ["Ride"] = 984.38, ["Fly|Ride"] = 918.75, ["Neon"] = 4482.6, ["Neon|Fly|Ride"] = 7574.44, ["Mega|Fly|Ride"] = 17544.37}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.94, ["Fly"] = 980.19, ["Ride"] = 53.06, ["Neon"] = 16.96, ["Neon|Ride"] = 92.76, ["Mega"] = 104.36, ["Mega|Ride"] = 360.85, ["Mega|Fly|Ride"] = 307.53}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 8.4, ["Fly"] = 66.94, ["Ride"] = 32.69, ["Fly|Ride"] = 91.88, ["Neon"] = 18.38, ["Neon|Fly"] = 127.54, ["Neon|Ride"] = 51.69, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 138.7, ["Mega|Ride"] = 232.32, ["Mega|Fly|Ride"] = 321.46}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 35.23, ["Fly"] = 39.38, ["Ride"] = 36.72, ["Fly|Ride"] = 72.74, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 163.62, ["Neon|Fly|Ride"] = 190.32, ["Mega|Fly|Ride"] = 640.5}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 16.41, ["Fly"] = 65.63, ["Ride"] = 34.13, ["Fly|Ride"] = 84, ["Neon"] = 57.7, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 171.45, ["Mega"] = 1143.29, ["Mega|Ride"] = 428.61, ["Mega|Fly|Ride"] = 381.96}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 32.82, ["Ride"] = 69.57, ["Fly|Ride"] = 509.23, ["Neon"] = 78.75, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 656.25, ["Mega|Ride"] = 494.82, ["Mega|Fly|Ride"] = 397.53}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.43, ["Fly|Ride"] = 154.23, ["Neon"] = 2.1, ["Neon|Ride"] = 91.65, ["Mega"] = 16.07, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 154.3}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 38.07, ["Fly"] = 46.03, ["Ride"] = 43.32, ["Fly|Ride"] = 82.69, ["Neon"] = 245.74, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 241.5, ["Mega"] = 3428.74, ["Mega|Ride"] = 714.7, ["Mega|Fly|Ride"] = 1000.77}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.63, ["Fly"] = 752.32, ["Ride"] = 18.52, ["Fly|Ride"] = 105, ["Neon"] = 10.26, ["Neon|Ride"] = 56.63, ["Mega"] = 463.75, ["Mega|Ride"] = 1714.38}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 36.44, ["Ride"] = 18.35, ["Fly|Ride"] = 45.02, ["Neon"] = 49.88, ["Neon|Ride"] = 64.32, ["Mega"] = 472.54, ["Mega|Ride"] = 187.52, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 3.5, ["Ride"] = 61.69, ["Neon"] = 44.58, ["Neon|Fly|Ride"] = 533.31, ["Mega"] = 210, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 28.94, ["Fly"] = 182.16, ["Ride"] = 44.63, ["Fly|Ride"] = 106.09, ["Neon"] = 139.13, ["Neon|Ride"] = 211.31, ["Neon|Fly|Ride"] = 275.63, ["Mega"] = 630, ["Mega|Ride"] = 459.36, ["Mega|Fly|Ride"] = 523.95}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 3.94, ["Fly"] = 65.63, ["Neon"] = 20.2, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 90.57}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Neon"] = 2.1, ["Neon|Ride"] = 24.33, ["Mega"] = 11.81, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 16.05, ["Neon"] = 2.1, ["Neon|Ride"] = 31.06, ["Mega"] = 13.11, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 115.5}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 29.6, ["Ride"] = 17.4, ["Fly|Ride"] = 59.01, ["Neon"] = 9.64, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 22.93, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 32.82, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 111.57}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.37, ["Ride"] = 28.88, ["Fly|Ride"] = 65.63, ["Neon"] = 6.57}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 19.66, ["Ride"] = 17.07, ["Fly|Ride"] = 39.37, ["Neon"] = 15.74, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 143.59, ["Mega"] = 144.38, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 61.62, ["Ride"] = 117.91, ["Fly|Ride"] = 535.76, ["Neon"] = 143.59, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 538.13, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 812.2}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 19.48, ["Ride"] = 18.47, ["Fly|Ride"] = 133.88, ["Neon"] = 2.1, ["Neon|Fly"] = 36.45, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 39.38, ["Mega"] = 19.69, ["Mega|Ride"] = 59.14, ["Mega|Fly|Ride"] = 106.54}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 7.61, ["Fly"] = 57.87, ["Ride"] = 27.49, ["Fly|Ride"] = 68.59, ["Neon"] = 24.94, ["Neon|Fly"] = 55.13, ["Neon|Ride"] = 39.43, ["Neon|Fly|Ride"] = 124.07, ["Mega"] = 262.5, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 291.38}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 14.43, ["Fly"] = 41.64, ["Ride"] = 33.23, ["Fly|Ride"] = 68.61, ["Neon"] = 55.95, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 100.44, ["Mega"] = 463.75, ["Mega|Ride"] = 317.63, ["Mega|Fly|Ride"] = 379.32}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 4.24, ["Fly"] = 140.44, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 8.55, ["Neon|Ride"] = 55.74, ["Mega"] = 177.19, ["Mega|Ride"] = 181.01, ["Mega|Fly|Ride"] = 200.39}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 23.19, ["Ride"] = 16.09, ["Fly|Ride"] = 38.59, ["Neon"] = 3.63, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 57.87, ["Mega"] = 46.39, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 52.74, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 3.93, ["Ride"] = 28.94, ["Neon"] = 13.6, ["Neon|Ride"] = 62.15, ["Neon|Fly|Ride"] = 128.6, ["Mega"] = 85.32, ["Mega|Fly"] = 735, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1019.82, ["Ride"] = 1050, ["Fly|Ride"] = 1128.75, ["Neon|Ride"] = 2700.36, ["Neon|Fly|Ride"] = 2283.75, ["Mega|Fly|Ride"] = 6693.75}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 62.16, ["Ride"] = 112.88, ["Neon"] = 262.5, ["Neon|Ride"] = 225.03, ["Neon|Fly|Ride"] = 500.39, ["Mega"] = 853.13, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.98, ["Ride"] = 131.25, ["Neon"] = 5.16, ["Neon|Ride"] = 75.66, ["Neon|Fly|Ride"] = 315, ["Mega"] = 34.13, ["Mega|Fly"] = 196.88, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 31.17, ["Ride"] = 57.96, ["Fly|Ride"] = 139.31, ["Neon"] = 166.69, ["Neon|Ride"] = 174.57, ["Neon|Fly|Ride"] = 261.19, ["Mega"] = 857.2, ["Mega|Ride"] = 851.82, ["Mega|Fly|Ride"] = 778.31}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 3.83, ["Ride"] = 27.29, ["Neon"] = 27.57, ["Neon|Ride"] = 79.23, ["Neon|Fly|Ride"] = 114.66, ["Mega"] = 139.85, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 1071.5}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 244.39, ["Fly"] = 927.35, ["Ride"] = 277.08, ["Fly|Ride"] = 349.13, ["Neon|Ride"] = 1273.13, ["Neon|Fly|Ride"] = 1443.3, ["Mega|Fly|Ride"] = 3936.19}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.63, ["Ride"] = 52.5, ["Fly|Ride"] = 202.64, ["Neon"] = 59.13, ["Mega"] = 84.67, ["Mega|Fly"] = 286.1, ["Mega|Fly|Ride"] = 1311.19}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Fly|Ride"] = 85.79, ["Neon"] = 105, ["Mega"] = 427.53}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 17.03, ["Fly"] = 39.38, ["Ride"] = 69.57, ["Fly|Ride"] = 171.45, ["Neon"] = 63, ["Neon|Ride"] = 214.32, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 656.25, ["Mega|Ride"] = 471.47, ["Mega|Fly|Ride"] = 411.64}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.1, ["Ride"] = 70.86, ["Neon"] = 21, ["Mega"] = 200.39, ["Mega|Ride"] = 463.75}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 16.09, ["Fly|Ride"] = 45.93, ["Neon"] = 3.89, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 17.15, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 28.92, ["Mega|Ride"] = 34.43, ["Mega|Fly|Ride"] = 135.02}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5035.95, ["Ride"] = 4067.44, ["Fly|Ride"] = 3806.25, ["Neon"] = 32144.3, ["Neon|Fly|Ride"] = 15750, ["Mega|Fly|Ride"] = 57145.07}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 20.79, ["Ride"] = 280.21, ["Neon"] = 106.04, ["Neon|Ride"] = 107.18, ["Mega"] = 277.6, ["Mega|Ride"] = 385.74, ["Mega|Fly|Ride"] = 424.6}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 33.23, ["Ride"] = 20.36, ["Fly|Ride"] = 74.06, ["Neon"] = 10.5, ["Neon|Fly"] = 46.41, ["Neon|Ride"] = 42.88, ["Neon|Fly|Ride"] = 44.63, ["Mega"] = 113.58, ["Mega|Ride"] = 124.07, ["Mega|Fly|Ride"] = 208.69}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 446.24, ["Fly"] = 840, ["Ride"] = 450.19, ["Fly|Ride"] = 546, ["Neon"] = 1857.96, ["Neon|Ride"] = 1082.82, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 5327.39}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 8.58, ["Ride"] = 52.5, ["Neon"] = 21, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 78.75, ["Mega|Ride"] = 195.57, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 12.87, ["Neon"] = 42.6, ["Neon|Fly"] = 171.47, ["Neon|Ride"] = 143.6, ["Neon|Fly|Ride"] = 14287.08, ["Mega"] = 196.88, ["Mega|Ride"] = 360.94}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 24.66, ["Neon"] = 3.92, ["Neon|Ride"] = 24.18, ["Neon|Fly|Ride"] = 92.76, ["Mega"] = 32.82, ["Mega|Ride"] = 58.97, ["Mega|Fly|Ride"] = 210.03}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 590.63, ["Ride"] = 590.63, ["Fly|Ride"] = 727.73, ["Neon|Ride"] = 3403.03, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.75, ["Ride"] = 61.93, ["Neon"] = 18.35, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 124.69, ["Mega|Ride"] = 162.75, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 3.93, ["Fly"] = 236.25, ["Ride"] = 62.99, ["Fly|Ride"] = 141.75, ["Neon"] = 19.67, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 161.81, ["Mega"] = 171.45, ["Mega|Ride"] = 156.19, ["Mega|Fly|Ride"] = 287.91}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 3.94, ["Fly"] = 26.25, ["Ride"] = 16.7, ["Fly|Ride"] = 40.61, ["Neon"] = 11.43, ["Neon|Ride"] = 28.95, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 118.13, ["Mega|Ride"] = 158.59, ["Mega|Fly|Ride"] = 200.82}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 19.69, ["Ride"] = 92.4, ["Fly|Ride"] = 123.23, ["Neon"] = 24.66, ["Neon|Fly"] = 357.94, ["Neon|Ride"] = 143.6, ["Neon|Fly|Ride"] = 525, ["Mega"] = 511.29, ["Mega|Ride"] = 484.33, ["Mega|Fly|Ride"] = 702.91}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly"] = 165.02, ["Fly|Ride"] = 262.5, ["Neon"] = 3.5, ["Neon|Fly|Ride"] = 320.38, ["Mega"] = 23.03, ["Mega|Ride"] = 82.55, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 457.89, ["Ride"] = 512.48, ["Fly|Ride"] = 452.82, ["Neon"] = 2966.25, ["Neon|Ride"] = 2715.46, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Ride"] = 9042.87, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 62.15, ["Neon"] = 9.19, ["Neon|Ride"] = 48.38, ["Neon|Fly|Ride"] = 357.89, ["Mega"] = 98.84, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.33, ["Neon"] = 3.82, ["Neon|Ride"] = 143.6, ["Mega"] = 24.18, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 39.38, ["Neon"] = 3.82, ["Neon|Ride"] = 57.7, ["Mega"] = 23.63, ["Mega|Fly"] = 105.03, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.96, ["Ride"] = 68.25, ["Fly|Ride"] = 107.17, ["Neon"] = 14.18, ["Neon|Ride"] = 57.88, ["Mega|Ride"] = 140.38}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 36.75, ["Ride"] = 47.25, ["Fly|Ride"] = 185.48, ["Neon"] = 85.23, ["Neon|Ride"] = 125.89, ["Neon|Fly|Ride"] = 328.96, ["Mega"] = 393.75, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 19.09, ["Ride"] = 81.38, ["Fly|Ride"] = 169.32, ["Neon"] = 72.12, ["Neon|Ride"] = 129.31, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 390.13, ["Mega|Ride"] = 447.04, ["Mega|Fly|Ride"] = 1080.6}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 19.3, ["Fly|Ride"] = 39.38, ["Neon"] = 18.24, ["Neon|Ride"] = 23.22, ["Neon|Fly|Ride"] = 68.82, ["Mega"] = 265.79, ["Mega|Fly|Ride"] = 234.66}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 10.5, ["Ride"] = 45.2, ["Neon"] = 214.34, ["Mega"] = 417.38, ["Mega|Ride"] = 829.34}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Fly"] = 196.88, ["Ride"] = 26.25, ["Fly|Ride"] = 262.5, ["Neon"] = 10.48, ["Neon|Ride"] = 65.62, ["Mega"] = 83.34, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 24.66, ["Ride"] = 19.69, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Ride"] = 586.11, ["Mega|Fly|Ride"] = 684.69}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 44.63, ["Neon"] = 130.91, ["Mega"] = 508.97, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 51.19, ["Fly"] = 114.66, ["Ride"] = 78.75, ["Fly|Ride"] = 126, ["Neon"] = 320.52, ["Neon|Fly"] = 430.8, ["Neon|Ride"] = 336.51, ["Neon|Fly|Ride"] = 328.13, ["Mega|Ride"] = 1298.09, ["Mega|Fly|Ride"] = 1266.75}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 65.63, ["Fly"] = 143.59, ["Ride"] = 105, ["Fly|Ride"] = 183.75, ["Neon"] = 214.32, ["Neon|Ride"] = 212.75, ["Mega"] = 531.56, ["Mega|Ride"] = 696.87, ["Mega|Fly|Ride"] = 637.24}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 26.25, ["Ride"] = 72.19, ["Neon"] = 128.86, ["Neon|Ride"] = 251.99, ["Mega"] = 568.97, ["Mega|Ride"] = 625.76, ["Mega|Fly|Ride"] = 649.34}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 18.26, ["Fly"] = 55.06, ["Ride"] = 28.86, ["Fly|Ride"] = 105, ["Neon"] = 31.17, ["Neon|Fly"] = 420, ["Neon|Ride"] = 65.35, ["Mega"] = 393.75, ["Mega|Ride"] = 428.61, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 3.29, ["Neon|Ride"] = 28.95, ["Neon|Fly|Ride"] = 91.86, ["Mega"] = 28.94, ["Mega|Ride"] = 54.22, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 874.13}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 21, ["Ride"] = 45.91, ["Fly|Ride"] = 210, ["Neon"] = 106.32, ["Neon|Ride"] = 118.12, ["Neon|Fly|Ride"] = 201.75, ["Mega"] = 355.76, ["Mega|Ride"] = 518.44, ["Mega|Fly|Ride"] = 570.05}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 28.95, ["Neon"] = 3.93, ["Neon|Ride"] = 28.95, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 30.98, ["Mega|Ride"] = 77.68, ["Mega|Fly|Ride"] = 142.94}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 30.19, ["Ride"] = 76.13, ["Fly|Ride"] = 218.59, ["Neon"] = 135.72, ["Neon|Ride"] = 190.32, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 711.38, ["Mega|Ride"] = 685.76, ["Mega|Fly|Ride"] = 851.84}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 21, ["Mega|Ride"] = 128.6}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Mega"] = 19.21, ["Mega|Ride"] = 105.52, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 116.81, ["Ride"] = 129.94, ["Fly|Ride"] = 155.34, ["Neon"] = 448.88, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 564.69, ["Mega"] = 2678.7, ["Mega|Ride"] = 2571.56, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 18.38, ["Fly|Ride"] = 155.34, ["Neon"] = 10.49, ["Neon|Ride"] = 27.88, ["Neon|Fly|Ride"] = 171.6, ["Mega"] = 100.89, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 572.18}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 39.15, ["Fly|Ride"] = 86.63, ["Neon"] = 3.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 107.17, ["Mega"] = 28.88, ["Mega|Fly"] = 128.6, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 165.2}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Ride"] = 22.32, ["Neon"] = 3.94, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 24.66, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 219.19}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 5.25, ["Neon|Ride"] = 61.69, ["Mega"] = 31.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 182.16}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 30.19, ["Ride"] = 101.16, ["Fly|Ride"] = 309.51, ["Neon"] = 262.5, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1429.36, ["Mega|Ride"] = 1362.94, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 5.25, ["Neon"] = 15.74, ["Neon|Ride"] = 108.23, ["Neon|Fly|Ride"] = 451.5, ["Mega"] = 105, ["Mega|Ride"] = 261.85}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 287.16, ["Ride"] = 341.25, ["Fly|Ride"] = 462.53, ["Neon"] = 1815.35, ["Neon|Ride"] = 1567.52, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 3675}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 65.63}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 38.94}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 21.45}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 21.81}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 43.29}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 89.93}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 15.44}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 9.19}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.19}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 21}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 41.82}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 8.82}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 8.9}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 157.5}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 7.88}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 9.61}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 6.57}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 6.56}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 20.88}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 721.88}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 656.25}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 10.49}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1312.47}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 86.6}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 7.88}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 23.62}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.1}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.1}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 3.94}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 46.78}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 59.06}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 22.31}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 11.8}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 36.74}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 4.99}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 45.92}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 2.63}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 23.19}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 15.73}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 4.11}},
    ["rbxassetid://7475653998"] = {name = "Fossil Paw Helicopter", prices = {["default"] = 3.82}},
    ["rbxassetid://9406027381"] = {name = "Starter Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://6475609765"] = {name = "Futuristic Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291832"] = {name = "Ghost Vehicle", prices = {["default"] = 1312.5}},
    ["rbxassetid://10905638416"] = {name = "Ancient Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760422"] = {name = "Bat Face Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://10919870588"] = {name = "Dapper Friend Carrier", prices = {["default"] = 2.1}},
    ["rbxassetid://8978760559"] = {name = "Dirt Bike Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10967588257"] = {name = "Hot Tub Muscle Car", prices = {["default"] = 65.63}},
    ["rbxassetid://10905207734"] = {name = "Soapy Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 170.63}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 7.88}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.63}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 8.81}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 11.6}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 43.32}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 131.14}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 7.85}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 17.07}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 91.88}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 11.82}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.94}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 33.17}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 8.38}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 4.08}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 92.37}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 24.2}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 21.34}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.63}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 15.75}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 131.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 3.93}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 34.07}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 118.13}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 196.69}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 3.94}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 143.59}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 22.29}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 26.25}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 66.7}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 23.15}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1509342852"] = {name = "Neon Black Scooter", prices = {["default"] = 18546.83}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 170.63}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 81.38}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 32.16}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 34.12}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 28.87}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 45.94}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 73.5}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 59.07}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 49.88}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 42}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 40.66}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 61.69}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 65.61}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 3091.54}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 10.49}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 9.19}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 52.5}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 34.13}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.15}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 6.44}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 6.97}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 5.92}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.61}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1035.06}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 10.13}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 630.67}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 15.74}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.63}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://1265142495"] = {name = "Snow Snowboard", prices = {["default"] = 378.84}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 39.68}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12996592162"] = {name = "Lavender Teapot Carriage", prices = {["default"] = 29.56}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 34.13}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 143.01}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 19.3}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 5.25}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 10.5}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.63}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.68}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 6.45}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 51.19}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 3.91}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 6.97}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 17.39}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 23.62}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 171.94}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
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
    ["rbxassetid://1265135075"] = {name = "White Neon Snowboard", prices = {["default"] = 324.18}},
    ["rbxassetid://1509328859"] = {name = "White Scooter", prices = {["default"] = 9.06}},
    ["rbxassetid://1306898856"] = {name = "White Skateboard", prices = {["default"] = 8.81}},
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 10.18}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 18}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 15.43}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 7.25}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 9.19}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 9.08}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 14.44}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 56.43}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 28.27}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.1}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 36.44}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.63}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 6.57}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 3.94}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 10.74}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 13.13}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 4.9}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 61.45}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 5.24}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 4.7}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6851.25}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 6.97}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 23.87}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.46}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 31.65}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 5.64}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 16.69}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 6.57}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.33}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 2.51}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.2}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 54.66}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 77.44}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.81}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.89}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 3.56}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 6.55}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 3814.47}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 84.18}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 52.5}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 2.63}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 2.1}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 590.63}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.61}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.92}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.5}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 14.59}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.63}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 3.4}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 9.19}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 21}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 3.92}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 8.97}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.92}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 3.34}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.41}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 11.7}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.37}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 2.47}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 11.46}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 3.28}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 524.99}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 57.73}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 3.04}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1072.32}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 9.19}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 7.51}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.92}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 22.77}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 2.1}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 17.04}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 5.25}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 5.85}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 9.17}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.51}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 21.45}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 27.57}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.63}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 6.12}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.99}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3.03}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 21}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 19.69}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 24.94}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 2.63}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 6.45}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 5.16}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 15.67}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 6.4}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 5.25}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 68.59}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 32.49}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 6.34}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 6.57}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 56.43}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 8.9}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 3.29}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.92}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.59}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 3.93}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 5.2}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 15.04}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 71.99}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 3.6}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.63}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 91.7}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 10.5}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1053.94}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.49}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 179.82}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 6.91}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 5.91}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 50.97}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 3.94}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 3.39}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.89}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 27.55}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 9.08}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 6.19}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.23}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.57}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 13.13}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 9.19}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 61.32}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.77}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 66.85}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 3.61}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 3.91}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 26.17}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 141.46}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 4.3}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 59.07}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 3.62}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 3.2}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 185.91}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 23.14}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 229.69}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 90.48}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 94.5}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.94}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 3.93}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.1}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 15.52}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 90.37}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.37}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 37.51}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 3.13}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 9.97}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 8.91}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 8.81}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 3.61}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.73}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 26.52}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 51.19}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.14}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.82}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 36.74}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 8.54}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.6}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 5.98}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 59.07}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 4.29}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 45.94}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 36.74}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2097.97}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 9.97}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 10.28}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 32.82}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 231.5}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 19.25}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 7.88}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 12.85}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 15.75}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.3}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 302.98}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 63}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 60.29}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 6.44}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 6.44}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 78.75}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 95.08}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 45.91}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1246.88}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 189}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 6.57}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 2286.55}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 460.69}},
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