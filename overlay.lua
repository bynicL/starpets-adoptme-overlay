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
    ["rbxassetid://137637490639925"] = {name = "Royal Mistletroll", prices = {["default"] = 328.13, ["Fly"] = 853.17, ["Ride"] = 418.69, ["Fly|Ride"] = 551.25, ["Neon"] = 9187.5, ["Neon|Ride"] = 3885, ["Neon|Fly|Ride"] = 2844.55, ["Mega"] = 8400, ["Mega|Fly|Ride"] = 9694.12}},
    ["rbxassetid://140355753768438"] = {name = "Moonbeam Peacock", prices = {["default"] = 389.95, ["Fly"] = 498.04, ["Ride"] = 383.85, ["Fly|Ride"] = 373.64, ["Neon|Ride"] = 2047.5, ["Neon|Fly|Ride"] = 2091.55, ["Mega|Fly|Ride"] = 7110.83}},
    ["rbxassetid://18117855573"] = {name = "Balloon Unicorn", prices = {["default"] = 5250, ["Ride"] = 5906.25, ["Fly|Ride"] = 4707.94, ["Neon|Fly|Ride"] = 21628.7, ["Mega|Fly|Ride"] = 63994.01}},
    ["rbxassetid://75782719698946"] = {name = "Red Dutch Guinea Pig", prices = {["default"] = 110.44, ["Ride"] = 154.5, ["Fly|Ride"] = 362.61, ["Neon"] = 787.5, ["Neon|Ride"] = 896.03, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 3205.47}},
    ["rbxassetid://5067924142"] = {name = "Albino Monkey", prices = {["default"] = 573.18, ["Ride"] = 518.47, ["Fly|Ride"] = 538.13, ["Neon|Ride"] = 2137.67, ["Neon|Fly|Ride"] = 1490.55, ["Mega|Fly|Ride"] = 6490.32}},
    ["rbxassetid://108312620331321"] = {name = "Villain Gibbon", prices = {["default"] = 7.46, ["Ride"] = 31.5, ["Fly|Ride"] = 142.92, ["Neon"] = 30.29, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 284.79, ["Mega"] = 177.19, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 465.94}},
    ["rbxassetid://17255958862"] = {name = "Alicorn", prices = {["default"] = 3.29, ["Fly"] = 26.25, ["Ride"] = 21.69, ["Fly|Ride"] = 57.33, ["Neon"] = 15.58, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 90.96, ["Mega"] = 124.47, ["Mega|Fly"] = 192, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://90170598608675"] = {name = "Moonbeam Butterfly", prices = {["default"] = 115.19, ["Ride"] = 127.76, ["Fly|Ride"] = 144.38, ["Neon"] = 426.69, ["Neon|Fly"] = 853.37, ["Neon|Ride"] = 405.36, ["Neon|Fly|Ride"] = 409.5, ["Mega"] = 1878.24, ["Mega|Fly|Ride"] = 1598.8}},
    ["rbxassetid://7126722445"] = {name = "Goldhorn", prices = {["default"] = 29.7, ["Fly"] = 106.32, ["Ride"] = 36.72, ["Fly|Ride"] = 79.26, ["Neon"] = 223.13, ["Neon|Ride"] = 171.94, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 2100, ["Mega|Ride"] = 2730, ["Mega|Fly|Ride"] = 707.44}},
    ["rbxassetid://13186021971"] = {name = "Cuddly Candle", prices = {["default"] = 19.67, ["Fly"] = 52.5, ["Ride"] = 30.29, ["Fly|Ride"] = 57.83, ["Neon"] = 85.36, ["Neon|Ride"] = 131.21, ["Neon|Fly|Ride"] = 194.13, ["Mega|Ride"] = 711.42, ["Mega|Fly|Ride"] = 616.49}},
    ["rbxassetid://14146196672"] = {name = "Gargoyle", prices = {["default"] = 50.14, ["Fly"] = 50.13, ["Ride"] = 39.38, ["Fly|Ride"] = 114.15, ["Neon"] = 230.67, ["Neon|Ride"] = 307.94, ["Neon|Fly|Ride"] = 255.98, ["Mega"] = 876.32, ["Mega|Ride"] = 883.13, ["Mega|Fly|Ride"] = 765.19}},
    ["rbxassetid://129762233626342"] = {name = "Royal Moon Egg", prices = {["default"] = 58.8}},
    ["rbxassetid://89693546199400"] = {name = "Cupid Dragon", prices = {["default"] = 351.99, ["Fly"] = 440.4, ["Ride"] = 412.72, ["Fly|Ride"] = 386.32, ["Neon"] = 1277.07, ["Neon|Ride"] = 1275.75, ["Neon|Fly|Ride"] = 1049.92, ["Mega|Fly|Ride"] = 4009.69}},
    ["rbxassetid://8665606875"] = {name = "Dancing Dragon", prices = {["default"] = 103.67, ["Fly"] = 184.47, ["Ride"] = 101.61, ["Fly|Ride"] = 140.83, ["Neon"] = 1422.99, ["Neon|Ride"] = 525, ["Neon|Fly|Ride"] = 554.36, ["Mega|Fly|Ride"] = 1914.93}},
    ["rbxassetid://110411427278536"] = {name = "Huntsman Robin", prices = {["default"] = 2.1, ["Ride"] = 78.75, ["Fly|Ride"] = 52.5, ["Neon"] = 14.38, ["Neon|Ride"] = 71.48, ["Mega"] = 116.57, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 213.47}},
    ["rbxassetid://10925517718"] = {name = "Lava Dragon", prices = {["default"] = 120.68, ["Ride"] = 118.13, ["Fly|Ride"] = 138.33, ["Neon"] = 769.22, ["Neon|Ride"] = 615.85, ["Neon|Fly|Ride"] = 458.07, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://4797806482"] = {name = "Diamond Griffin", prices = {["default"] = 2.6, ["Fly"] = 21, ["Ride"] = 19.69, ["Fly|Ride"] = 39.38, ["Neon"] = 42.69, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 42.69, ["Neon|Fly|Ride"] = 115.32, ["Mega"] = 170.66, ["Mega|Ride"] = 326.82, ["Mega|Fly|Ride"] = 412.78}},
    ["rbxassetid://122648024705835"] = {name = "Scarebear", prices = {["default"] = 23.63, ["Ride"] = 39.38, ["Fly|Ride"] = 96.5, ["Neon"] = 128.04, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 212.26, ["Mega"] = 636.22, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 605.67}},
    ["rbxassetid://13104102169"] = {name = "Danger Egg", prices = {["default"] = 34.91}},
    ["rbxassetid://133163961974577"] = {name = "2D Doggy", prices = {["default"] = 58.47, ["Ride"] = 99.75, ["Fly|Ride"] = 459.38, ["Neon"] = 514.5, ["Mega|Fly|Ride"] = 1783.77}},
    ["rbxassetid://126071806166898"] = {name = "Evil Chick", prices = {["default"] = 10.5, ["Fly"] = 393.75, ["Ride"] = 26.23, ["Fly|Ride"] = 132.97, ["Neon"] = 82.69, ["Neon|Ride"] = 92.28, ["Neon|Fly|Ride"] = 337.04, ["Mega"] = 1670.26, ["Mega|Ride"] = 461.23, ["Mega|Fly|Ride"] = 1706.52}},
    ["rbxassetid://5721843247"] = {name = "Dodo", prices = {["default"] = 32.82, ["Fly"] = 71.48, ["Ride"] = 39.38, ["Fly|Ride"] = 95.85, ["Neon"] = 157.5, ["Neon|Ride"] = 194.44, ["Neon|Fly|Ride"] = 203.25, ["Mega"] = 1681.32, ["Mega|Fly|Ride"] = 679.85}},
    ["rbxassetid://119640582603552"] = {name = "Violet Butterfly", prices = {["default"] = 45.82, ["Ride"] = 89.59, ["Fly|Ride"] = 196.88, ["Neon"] = 213.35, ["Neon|Ride"] = 283.42, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 1194.57, ["Mega|Ride"] = 1230.31, ["Mega|Fly|Ride"] = 1383.66}},
    ["rbxassetid://16088264958"] = {name = "Volcanic Rhino", prices = {["default"] = 27.57, ["Ride"] = 34.13, ["Fly|Ride"] = 110.92, ["Neon"] = 96.02, ["Neon|Ride"] = 183.49, ["Neon|Fly|Ride"] = 408.19, ["Mega"] = 711.42, ["Mega|Ride"] = 1422.75, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://75251818654427"] = {name = "Apple Owl", prices = {["default"] = 44.63, ["Ride"] = 73.43, ["Fly|Ride"] = 132.57, ["Neon"] = 177.61, ["Neon|Fly"] = 1138.17, ["Neon|Ride"] = 170.63, ["Neon|Fly|Ride"] = 181.33, ["Mega|Ride"] = 1196.87, ["Mega|Fly|Ride"] = 769.09}},
    ["rbxassetid://3181727433"] = {name = "Dragon", prices = {["default"] = 3.93, ["Fly"] = 20.76, ["Ride"] = 18.38, ["Fly|Ride"] = 45.82, ["Neon"] = 17.07, ["Neon|Fly"] = 91.88, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 90.96, ["Mega"] = 170.89, ["Mega|Fly"] = 206.07, ["Mega|Ride"] = 142.87, ["Mega|Fly|Ride"] = 257.94}},
    ["rbxassetid://121496682360324"] = {name = "Sugar Axolotl", prices = {["default"] = 272.82, ["Ride"] = 229.17, ["Fly|Ride"] = 341.36, ["Neon|Ride"] = 2986.76, ["Neon|Fly|Ride"] = 1380.16, ["Mega"] = 10523.83, ["Mega|Fly|Ride"] = 4499.85}},
    ["rbxassetid://11694854226"] = {name = "Shetland Pony Light Brown", prices = {["default"] = 15.73, ["Ride"] = 34.13, ["Fly|Ride"] = 64.32, ["Neon"] = 142.95, ["Neon|Ride"] = 185.62, ["Neon|Fly|Ride"] = 264.52, ["Mega|Fly|Ride"] = 681.55}},
    ["rbxassetid://4797806957"] = {name = "Golden Unicorn", prices = {["default"] = 3.91, ["Fly"] = 35.44, ["Ride"] = 17.52, ["Fly|Ride"] = 35.44, ["Neon"] = 74.82, ["Neon|Ride"] = 57.49, ["Neon|Fly|Ride"] = 114.19, ["Mega|Ride"] = 922.44, ["Mega|Fly|Ride"] = 442.31}},
    ["rbxassetid://110822620060051"] = {name = "Frost Phoenix", prices = {["default"] = 64.32, ["Fly"] = 85.32, ["Ride"] = 82.47, ["Fly|Ride"] = 106.85, ["Neon"] = 280.38, ["Neon|Ride"] = 262.23, ["Neon|Fly|Ride"] = 365.84, ["Mega"] = 1166.84, ["Mega|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://13894724323"] = {name = "Billy Goat", prices = {["default"] = 12.7, ["Ride"] = 24.94, ["Fly|Ride"] = 115.5, ["Neon"] = 76.13, ["Neon|Ride"] = 142.95, ["Neon|Fly|Ride"] = 147, ["Mega"] = 484.24, ["Mega|Ride"] = 412.78, ["Mega|Fly|Ride"] = 447.97}},
    ["rbxassetid://123037843357105"] = {name = "Glormy Leo", prices = {["default"] = 146.99, ["Ride"] = 171.3, ["Fly|Ride"] = 212.22, ["Neon"] = 996.31, ["Neon|Ride"] = 607.77, ["Neon|Fly|Ride"] = 590.63, ["Mega"] = 6399.41, ["Mega|Ride"] = 2767.31, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://12479078933"] = {name = "Southeast Asia Egg", prices = {["default"] = 29.82}},
    ["rbxassetid://122739780018633"] = {name = "Quetzalcoatl", prices = {["default"] = 2.63, ["Fly"] = 27.53, ["Ride"] = 28.88, ["Fly|Ride"] = 53.82, ["Neon"] = 18.17, ["Neon|Fly"] = 5333.49, ["Neon|Ride"] = 71.48, ["Neon|Fly|Ride"] = 203.73, ["Mega"] = 104.9, ["Mega|Fly"] = 224.1, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 253.37}},
    ["rbxassetid://70953296065239"] = {name = "Frostbite Bear", prices = {["default"] = 291.38, ["Fly"] = 382.91, ["Ride"] = 261.73, ["Fly|Ride"] = 356.21, ["Neon"] = 2154.25, ["Neon|Ride"] = 2133.41, ["Neon|Fly|Ride"] = 1706.25, ["Mega"] = 12372.19, ["Mega|Ride"] = 51886.73, ["Mega|Fly|Ride"] = 6398.35}},
    ["rbxassetid://14978701948"] = {name = "Scarecrow Crow", prices = {["default"] = 9.18, ["Ride"] = 27.75, ["Fly|Ride"] = 74.23, ["Neon"] = 41.99, ["Neon|Ride"] = 71.48, ["Neon|Fly|Ride"] = 178.13, ["Mega"] = 708.75, ["Mega|Fly"] = 1076.96, ["Mega|Ride"] = 519.43, ["Mega|Fly|Ride"] = 668.75}},
    ["rbxassetid://11191341630"] = {name = "Jousting Horse", prices = {["default"] = 78.48, ["Ride"] = 77.44, ["Fly|Ride"] = 151.49, ["Neon"] = 720.03, ["Neon|Ride"] = 393.75, ["Neon|Fly|Ride"] = 551.25, ["Mega|Ride"] = 6074.25, ["Mega|Fly|Ride"] = 1707.45}},
    ["rbxassetid://76801905892592"] = {name = "Royal Aztec Egg", prices = {["default"] = 31.49}},
    ["rbxassetid://98801943598121"] = {name = "Priceless Shrimp", prices = {["default"] = 14.32, ["Ride"] = 49.07, ["Fly|Ride"] = 262.5, ["Neon"] = 142.91, ["Neon|Fly|Ride"] = 307.88, ["Mega"] = 611.63, ["Mega|Ride"] = 723.19, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://95214789806437"] = {name = "Aztec Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://18515755354"] = {name = "Cheetah", prices = {["default"] = 133.83, ["Ride"] = 164.07, ["Fly|Ride"] = 276.8, ["Neon"] = 561.75, ["Neon|Ride"] = 711.51, ["Neon|Fly|Ride"] = 801.01, ["Mega"] = 2844.55, ["Mega|Fly|Ride"] = 2334.29}},
    ["rbxassetid://18117855114"] = {name = "Corn Doggo", prices = {["default"] = 82.67, ["Ride"] = 134.08, ["Fly|Ride"] = 246.75, ["Neon"] = 356.29, ["Neon|Ride"] = 405.57, ["Neon|Fly|Ride"] = 627.38, ["Mega"] = 1564.66, ["Mega|Ride"] = 1423.37, ["Mega|Fly|Ride"] = 1468.69}},
    ["rbxassetid://8972175010"] = {name = "Woodland Egg", prices = {["default"] = 46.08}},
    ["rbxassetid://3710823011"] = {name = "Golden Penguin", prices = {["default"] = 59.25, ["Fly"] = 113.07, ["Ride"] = 65.63, ["Fly|Ride"] = 86, ["Neon|Ride"] = 1138.17, ["Neon|Fly|Ride"] = 341.25, ["Mega"] = 4266.28, ["Mega|Fly|Ride"] = 1418.54}},
    ["rbxassetid://136490701345923"] = {name = "Glormy Crab", prices = {["default"] = 5.13, ["Fly"] = 41.74, ["Ride"] = 28.69, ["Fly|Ride"] = 64, ["Neon"] = 26.25, ["Neon|Ride"] = 156.19, ["Neon|Fly|Ride"] = 228.26, ["Mega"] = 105, ["Mega|Fly"] = 377.06, ["Mega|Fly|Ride"] = 714}},
    ["rbxassetid://14782580581"] = {name = "Vampire Dragon", prices = {["default"] = 315, ["Fly"] = 361.53, ["Ride"] = 288.74, ["Fly|Ride"] = 321.96, ["Neon|Ride"] = 3840.13, ["Neon|Fly|Ride"] = 977.82, ["Mega|Fly|Ride"] = 5073.38}},
    ["rbxassetid://88405494856204"] = {name = "Solaris", prices = {["default"] = 52.5, ["Fly"] = 77.25, ["Ride"] = 73.8, ["Fly|Ride"] = 121.62, ["Neon"] = 280.88, ["Neon|Ride"] = 307.88, ["Neon|Fly|Ride"] = 315, ["Mega|Fly|Ride"] = 1155}},
    ["rbxassetid://84468510887759"] = {name = "Orchid Butterfly", prices = {["default"] = 2362.5, ["Ride"] = 3281.25, ["Fly|Ride"] = 2613.19, ["Neon"] = 15377.22, ["Neon|Fly|Ride"] = 16758.28}},
    ["rbxassetid://11109286837"] = {name = "Lava Wolf", prices = {["default"] = 29.91, ["Fly"] = 228.24, ["Ride"] = 39.38, ["Fly|Ride"] = 85.5, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 1919.84, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1216.47}},
    ["rbxassetid://12403863809"] = {name = "Albino Gorilla", prices = {["default"] = 57.96, ["Ride"] = 57.61, ["Fly|Ride"] = 135.49, ["Neon"] = 315, ["Neon|Ride"] = 461.31, ["Neon|Fly|Ride"] = 639.96, ["Mega"] = 6399.41, ["Mega|Ride"] = 1844.88, ["Mega|Fly|Ride"] = 2194.24}},
    ["rbxassetid://6060988121"] = {name = "Snow Owl", prices = {["default"] = 19.69, ["Fly"] = 49.59, ["Ride"] = 41.52, ["Fly|Ride"] = 91.88, ["Neon"] = 170.63, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 2598.75, ["Mega|Ride"] = 736.8, ["Mega|Fly|Ride"] = 582.47}},
    ["rbxassetid://112630556645658"] = {name = "Moon Egg", prices = {["default"] = 7.76}},
    ["rbxassetid://10357473556"] = {name = "Golden Chow-Chow", prices = {["default"] = 72.19, ["Ride"] = 78.75, ["Fly|Ride"] = 105, ["Neon"] = 362.7, ["Neon|Ride"] = 256.03, ["Neon|Fly|Ride"] = 442.32, ["Mega|Fly|Ride"] = 1691.52}},
    ["rbxassetid://5721843384"] = {name = "Fossil Egg", prices = {["default"] = 39.32}},
    ["rbxassetid://92775688228060"] = {name = "Papa Moose", prices = {["default"] = 222.26, ["Ride"] = 271.35, ["Fly|Ride"] = 341.24, ["Neon|Fly|Ride"] = 1227.19, ["Mega|Fly|Ride"] = 5775}},
    ["rbxassetid://12479991588"] = {name = "Frost Unicorn", prices = {["default"] = 418.69, ["Ride"] = 480.45, ["Fly|Ride"] = 505.32, ["Neon|Ride"] = 2417.15, ["Neon|Fly|Ride"] = 1535.63, ["Mega"] = 10665.67, ["Mega|Fly|Ride"] = 7780.62}},
    ["rbxassetid://9661880325"] = {name = "Zodiac Minion Egg", prices = {["default"] = 8.55}},
    ["rbxassetid://7126719832"] = {name = "Phoenix", prices = {["default"] = 33.08, ["Fly"] = 63.03, ["Ride"] = 39.37, ["Fly|Ride"] = 54.69, ["Neon"] = 199.48, ["Neon|Fly"] = 307.94, ["Neon|Ride"] = 159, ["Neon|Fly|Ride"] = 183.75, ["Mega|Ride"] = 923.66, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://119386690822810"] = {name = "Royal Fairytale Egg", prices = {["default"] = 9.18}},
    ["rbxassetid://4440866299"] = {name = "Crow", prices = {["default"] = 6174.32, ["Fly"] = 6398.64, ["Ride"] = 6562.5, ["Fly|Ride"] = 5124.42, ["Neon|Fly|Ride"] = 10500, ["Mega|Fly|Ride"] = 39819.22}},
    ["rbxassetid://4797806531"] = {name = "Diamond Unicorn", prices = {["default"] = 6.18, ["Fly"] = 57.61, ["Ride"] = 19.69, ["Fly|Ride"] = 63, ["Neon"] = 73.35, ["Neon|Ride"] = 80, ["Neon|Fly|Ride"] = 219.93, ["Mega"] = 455.46, ["Mega|Ride"] = 385.94, ["Mega|Fly|Ride"] = 562.1}},
    ["rbxassetid://88817325500927"] = {name = "Kraken", prices = {["default"] = 11.82, ["Fly"] = 79.99, ["Ride"] = 27.57, ["Fly|Ride"] = 114.19, ["Neon"] = 114.15, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 711.42, ["Mega|Ride"] = 489.57, ["Mega|Fly|Ride"] = 426.64}},
    ["rbxassetid://9490243442"] = {name = "Diamond King Penguin", prices = {["default"] = 78.75, ["Fly"] = 139.13, ["Ride"] = 91.87, ["Fly|Ride"] = 124.69, ["Neon|Ride"] = 1138.17, ["Neon|Fly|Ride"] = 583.43}},
    ["rbxassetid://107787284008278"] = {name = "Primal Kaijunior", prices = {["default"] = 7.44, ["Ride"] = 24.92, ["Fly|Ride"] = 142.95, ["Neon"] = 32.82, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 307.88, ["Mega"] = 459.38, ["Mega|Fly"] = 597.29, ["Mega|Ride"] = 561.54, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://4506837037"] = {name = "Arctic Reindeer", prices = {["default"] = 1955.46, ["Fly"] = 2471.44, ["Ride"] = 1535.63, ["Fly|Ride"] = 1599.66, ["Neon|Ride"] = 3998.27, ["Neon|Fly|Ride"] = 3543.04, ["Mega|Fly|Ride"] = 9975}},
    ["rbxassetid://4184878149"] = {name = "Bat Dragon", prices = {["default"] = 35360.09, ["Fly"] = 56877.39, ["Ride"] = 24018.75, ["Fly|Ride"] = 22312.5, ["Neon|Ride"] = 65625, ["Neon|Fly|Ride"] = 58306.02, ["Mega"] = 210000, ["Mega|Fly|Ride"] = 215234.18}},
    ["rbxassetid://118641789458122"] = {name = "Gilded Snake", prices = {["default"] = 15.28, ["Ride"] = 59.07, ["Fly|Ride"] = 91.88, ["Neon"] = 131.14, ["Neon|Ride"] = 142.95, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 1468.69, ["Mega|Ride"] = 741.57, ["Mega|Fly|Ride"] = 994.41}},
    ["rbxassetid://71844856693163"] = {name = "Purrowl", prices = {["default"] = 2.1, ["Fly"] = 64.97, ["Ride"] = 31.23, ["Fly|Ride"] = 100.22, ["Neon"] = 13.11, ["Neon|Fly"] = 130.15, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 111.57, ["Mega"] = 109.01, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 259.88}},
    ["rbxassetid://7195311687"] = {name = "Mythic Egg", prices = {["default"] = 21.92}},
    ["rbxassetid://102330087609546"] = {name = "Fire Mare", prices = {["default"] = 5.64, ["Ride"] = 62.99, ["Fly|Ride"] = 78.75, ["Neon"] = 34.13, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 177.19, ["Mega"] = 215.25, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 385.13}},
    ["rbxassetid://16659215347"] = {name = "Candyfloss Chick", prices = {["default"] = 1061.25, ["Ride"] = 840, ["Fly|Ride"] = 761.25, ["Neon|Ride"] = 3075.69, ["Neon|Fly|Ride"] = 2165.63, ["Mega|Fly|Ride"] = 10893.75}},
    ["rbxassetid://9281950769"] = {name = "Sugar Glider", prices = {["default"] = 1125.32, ["Fly"] = 1294.82, ["Ride"] = 1023.75, ["Fly|Ride"] = 1299.35, ["Neon|Fly|Ride"] = 3412.5, ["Mega|Ride"] = 17680.7, ["Mega|Fly|Ride"] = 15318.19}},
    ["rbxassetid://15485137935"] = {name = "Fleur De Ice", prices = {["default"] = 12.7, ["Fly"] = 367.5, ["Ride"] = 30.95, ["Fly|Ride"] = 84, ["Neon"] = 129.94, ["Neon|Ride"] = 100.28, ["Neon|Fly|Ride"] = 183.35, ["Mega"] = 459.71, ["Mega|Ride"] = 459.37, ["Mega|Fly|Ride"] = 497.04}},
    ["rbxassetid://6498256269"] = {name = "Ocean Egg", prices = {["default"] = 34.07}},
    ["rbxassetid://8704877940"] = {name = "Lavender Dragon", prices = {["default"] = 61.89, ["Fly"] = 92.64, ["Ride"] = 76.13, ["Fly|Ride"] = 100.7, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 333.94, ["Mega"] = 2133.14, ["Mega|Fly|Ride"] = 1462.13}},
    ["rbxassetid://13685038182"] = {name = "Leviathan", prices = {["default"] = 92.08, ["Fly"] = 213.32, ["Ride"] = 92.24, ["Fly|Ride"] = 195.57, ["Neon"] = 437.07, ["Neon|Ride"] = 615.85, ["Neon|Fly|Ride"] = 567.42, ["Mega"] = 2149.39, ["Mega|Fly|Ride"] = 1949.07}},
    ["rbxassetid://4797806358"] = {name = "Diamond Dragon", prices = {["default"] = 2.63, ["Ride"] = 20.76, ["Fly|Ride"] = 46.7, ["Neon"] = 32.12, ["Neon|Ride"] = 76.82, ["Neon|Fly|Ride"] = 223.13, ["Mega"] = 252, ["Mega|Ride"] = 255.53, ["Mega|Fly|Ride"] = 394.52}},
    ["rbxassetid://5862774327"] = {name = "Cerberus", prices = {["default"] = 52.5, ["Fly"] = 70.09, ["Ride"] = 60.48, ["Fly|Ride"] = 105, ["Neon|Ride"] = 362.25, ["Neon|Fly|Ride"] = 282.45, ["Mega|Fly|Ride"] = 1100.86}},
    ["rbxassetid://74012786571707"] = {name = "Three Blind Mice", prices = {["default"] = 2.63, ["Ride"] = 33.26, ["Neon"] = 30.18, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 142.94, ["Mega"] = 118.12, ["Mega|Fly"] = 421.31, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 385.88}},
    ["rbxassetid://15931348363"] = {name = "Criosphinx", prices = {["default"] = 11.8, ["Fly"] = 65.63, ["Ride"] = 28.75, ["Fly|Ride"] = 80.07, ["Neon"] = 157.5, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 164.27, ["Mega"] = 615.74, ["Mega|Fly|Ride"] = 497.04}},
    ["rbxassetid://118278167134251"] = {name = "Influencer Gibbon", prices = {["default"] = 19.95, ["Ride"] = 59.73, ["Fly|Ride"] = 213.35, ["Neon"] = 157.5, ["Neon|Ride"] = 157.5, ["Mega"] = 853.27, ["Mega|Ride"] = 711.42, ["Mega|Fly|Ride"] = 1427.35}},
    ["rbxassetid://17059982206"] = {name = "Dimorphodon", prices = {["default"] = 10.5, ["Fly"] = 33.07, ["Ride"] = 28.81, ["Fly|Ride"] = 71.47, ["Neon"] = 107.63, ["Neon|Ride"] = 123.38, ["Neon|Fly|Ride"] = 183.75, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://119212313534429"] = {name = "Giant Panda", prices = {["default"] = 5095.44, ["Ride"] = 6071.92, ["Fly|Ride"] = 4723.69, ["Neon"] = 35429.63, ["Neon|Fly|Ride"] = 24742.23, ["Mega|Fly|Ride"] = 85325.34}},
    ["rbxassetid://6060998707"] = {name = "Frost Fury", prices = {["default"] = 196.88, ["Fly"] = 206.07, ["Ride"] = 201.99, ["Fly|Ride"] = 255.1, ["Neon"] = 656.25, ["Neon|Ride"] = 640.5, ["Neon|Fly|Ride"] = 525, ["Mega|Fly|Ride"] = 2005.16}},
    ["rbxassetid://88882779021298"] = {name = "Kitty Bat", prices = {["default"] = 19.48, ["Fly"] = 57.06, ["Ride"] = 40.77, ["Fly|Ride"] = 101.2, ["Neon"] = 42, ["Neon|Fly"] = 147.62, ["Neon|Ride"] = 76.46, ["Neon|Fly|Ride"] = 144.22, ["Mega"] = 249.46, ["Mega|Ride"] = 281.58, ["Mega|Fly|Ride"] = 365.6}},
    ["rbxassetid://16441372760"] = {name = "Diamond Mahi Mahi", prices = {["default"] = 2.1, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon"] = 17.07, ["Neon|Ride"] = 184.53, ["Mega"] = 137.82}},
    ["rbxassetid://3199974169"] = {name = "Royal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://84714602656867"] = {name = "Slimingo", prices = {["default"] = 19.69, ["Fly"] = 120.73, ["Ride"] = 53.82, ["Fly|Ride"] = 128.04, ["Neon"] = 78.75, ["Neon|Fly"] = 307.94, ["Neon|Ride"] = 126.09, ["Neon|Fly|Ride"] = 285.65, ["Mega"] = 308.44, ["Mega|Ride"] = 385.08, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://3409443710"] = {name = "Giraffe", prices = {["default"] = 16496.46, ["Ride"] = 16406.25, ["Fly|Ride"] = 10937.07, ["Neon|Fly|Ride"] = 21000, ["Mega|Fly|Ride"] = 95977.14}},
    ["rbxassetid://121215031043780"] = {name = "Velocirooster", prices = {["default"] = 55.13, ["Ride"] = 101.07, ["Fly|Ride"] = 142.95, ["Neon"] = 470.43, ["Neon|Ride"] = 365.33, ["Neon|Fly|Ride"] = 456.5, ["Mega"] = 2276.08, ["Mega|Fly|Ride"] = 2369.92}},
    ["rbxassetid://5067925034"] = {name = "Ninja Monkey", prices = {["default"] = 56.95, ["Fly"] = 100.09, ["Ride"] = 66.88, ["Fly|Ride"] = 78.75, ["Neon"] = 284.83, ["Neon|Fly"] = 461.31, ["Neon|Fly|Ride"] = 367.5, ["Mega|Fly|Ride"] = 1417.5}},
    ["rbxassetid://10618035564"] = {name = "Baku", prices = {["default"] = 11.54, ["Ride"] = 18.38, ["Fly|Ride"] = 43.32, ["Neon"] = 72.19, ["Neon|Ride"] = 69.09, ["Neon|Fly|Ride"] = 140.44, ["Mega"] = 2559.78, ["Mega|Ride"] = 492.19, ["Mega|Fly|Ride"] = 382.12}},
    ["rbxassetid://13665641282"] = {name = "Shark Puppy", prices = {["default"] = 380.63, ["Fly"] = 554.63, ["Ride"] = 439.69, ["Fly|Ride"] = 452.82, ["Neon"] = 1640.63, ["Neon|Ride"] = 1404.38, ["Neon|Fly|Ride"] = 1443.75, ["Mega|Fly|Ride"] = 4579.32}},
    ["rbxassetid://119447343321908"] = {name = "Tealwood Monster", prices = {["default"] = 3.92, ["Ride"] = 37.16, ["Fly|Ride"] = 78.95, ["Neon"] = 21.5, ["Neon|Ride"] = 135.49, ["Mega"] = 162.41, ["Mega|Ride"] = 177.7, ["Mega|Fly|Ride"] = 398.96}},
    ["rbxassetid://85568505745239"] = {name = "Latte Kitsune", prices = {["default"] = 91.88, ["Fly"] = 154.88, ["Ride"] = 102.22, ["Fly|Ride"] = 181.78, ["Neon"] = 334.69, ["Neon|Ride"] = 354.2, ["Neon|Fly|Ride"] = 426.56, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://3181727727"] = {name = "Griffin", prices = {["default"] = 10.5, ["Fly"] = 17.97, ["Ride"] = 19.69, ["Fly|Ride"] = 26.25, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 114.19, ["Mega"] = 2559.78, ["Mega|Fly|Ride"] = 538.49}},
    ["rbxassetid://4822753215"] = {name = "Golden Egg", prices = {["default"] = 9.59}},
    ["rbxassetid://116463571924920"] = {name = "Prismatic Butterfly", prices = {["default"] = 67.25, ["Fly"] = 65.62, ["Ride"] = 78.75, ["Fly|Ride"] = 284.83, ["Neon"] = 236.25, ["Neon|Fly"] = 1706.73, ["Neon|Ride"] = 323.23, ["Neon|Fly|Ride"] = 567.42, ["Mega"] = 1849.44, ["Mega|Ride"] = 1352.43, ["Mega|Fly|Ride"] = 1498.96}},
    ["rbxassetid://8596153183"] = {name = "Chameleon", prices = {["default"] = 11.75, ["Ride"] = 30.15, ["Fly|Ride"] = 52.5, ["Neon"] = 85.36, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 179.82, ["Mega"] = 469.09, ["Mega|Ride"] = 465.11, ["Mega|Fly|Ride"] = 510.14}},
    ["rbxassetid://110774856122162"] = {name = "Gemstone Egg", prices = {["default"] = 12.74}},
    ["rbxassetid://14892649590"] = {name = "Dire Stag", prices = {["default"] = 15.75, ["Fly"] = 210, ["Ride"] = 28.88, ["Fly|Ride"] = 124.25, ["Neon"] = 408.19, ["Neon|Ride"] = 211.32, ["Neon|Fly|Ride"] = 853.27, ["Mega"] = 1564.66, ["Mega|Ride"] = 711.42, ["Mega|Fly|Ride"] = 591.94}},
    ["rbxassetid://106744890070136"] = {name = "Oakee Wizard", prices = {["default"] = 3.84, ["Ride"] = 30.19, ["Neon"] = 17.07, ["Neon|Ride"] = 142.95, ["Neon|Fly|Ride"] = 321.57, ["Mega"] = 108.94, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 356.25}},
    ["rbxassetid://9938967576"] = {name = "Chocolate Chow-Chow", prices = {["default"] = 13.11, ["Ride"] = 24.28, ["Fly|Ride"] = 78.75, ["Neon"] = 142.7, ["Neon|Ride"] = 105.61, ["Neon|Fly|Ride"] = 153.6, ["Mega"] = 533.3, ["Mega|Ride"] = 615.74, ["Mega|Fly|Ride"] = 569.57}},
    ["rbxassetid://9174893483"] = {name = "Mechapup", prices = {["default"] = 262.5, ["Ride"] = 314.62, ["Fly|Ride"] = 307.81, ["Neon"] = 1560.6, ["Neon|Fly|Ride"] = 1821.75, ["Mega|Fly|Ride"] = 8959.17}},
    ["rbxassetid://15292843858"] = {name = "Mecha Meow", prices = {["default"] = 35.4, ["Ride"] = 59.73, ["Fly|Ride"] = 65.63, ["Neon"] = 142.95, ["Neon|Ride"] = 236.25, ["Mega"] = 656.25, ["Mega|Ride"] = 433.13, ["Mega|Fly|Ride"] = 475.71}},
    ["rbxassetid://15931200262"] = {name = "Cactus Friend", prices = {["default"] = 34.1, ["Ride"] = 39.35, ["Fly|Ride"] = 140.44, ["Neon"] = 853.37, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 282.19, ["Mega"] = 996.18, ["Mega|Fly|Ride"] = 853.27}},
    ["rbxassetid://127221459636244"] = {name = "Strawberry Shortcake Ducky", prices = {["default"] = 14.44, ["Fly"] = 57.61, ["Ride"] = 65.63, ["Fly|Ride"] = 154.5, ["Neon"] = 72.19, ["Neon|Fly"] = 242.15, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 238.88, ["Mega|Ride"] = 334.68, ["Mega|Fly|Ride"] = 398.72}},
    ["rbxassetid://4470748644"] = {name = "Frost Dragon", prices = {["default"] = 11287.5, ["Fly"] = 11530.34, ["Ride"] = 10060.32, ["Fly|Ride"] = 8137.49, ["Neon|Fly|Ride"] = 13779.94, ["Mega|Fly|Ride"] = 41998.95}},
    ["rbxassetid://15365667976"] = {name = "Chocolate Chip Bat Dragon", prices = {["default"] = 1487.07, ["Ride"] = 1286.24, ["Fly|Ride"] = 1165.5, ["Neon"] = 4725, ["Neon|Ride"] = 4978.29, ["Neon|Fly|Ride"] = 3018.75, ["Mega|Fly|Ride"] = 12600}},
    ["rbxassetid://16898343164"] = {name = "Pirate Ghost Capuchin Monkey", prices = {["default"] = 354.38, ["Ride"] = 334.69, ["Fly|Ride"] = 426.6, ["Neon"] = 1705.66, ["Neon|Ride"] = 3200.1, ["Neon|Fly|Ride"] = 2276.08, ["Mega"] = 14437.5, ["Mega|Fly|Ride"] = 6115.71}},
    ["rbxassetid://6404812772"] = {name = "Golden Ladybug", prices = {["default"] = 14.44, ["Fly"] = 22.32, ["Ride"] = 19.29, ["Fly|Ride"] = 40.68, ["Neon|Ride"] = 88.68, ["Neon|Fly|Ride"] = 104.31, ["Mega|Ride"] = 566.36, ["Mega|Fly|Ride"] = 458.83}},
    ["rbxassetid://95029455226760"] = {name = "Easter Bunny", prices = {["default"] = 3.82, ["Fly"] = 78.75, ["Ride"] = 51.2, ["Neon"] = 22.05, ["Neon|Ride"] = 44.82, ["Mega"] = 103.59, ["Mega|Ride"] = 142.94, ["Mega|Fly|Ride"] = 284.79}},
    ["rbxassetid://5307473113"] = {name = "Kitsune", prices = {["default"] = 25.99, ["Fly"] = 36.28, ["Ride"] = 41.99, ["Fly|Ride"] = 91.22, ["Neon|Ride"] = 170.69, ["Neon|Fly|Ride"] = 140.89, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://4797806780"] = {name = "Golden Dragon", prices = {["default"] = 2.63, ["Fly"] = 27.61, ["Ride"] = 19.21, ["Fly|Ride"] = 28.87, ["Neon"] = 20.35, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 51.22, ["Neon|Fly|Ride"] = 91.8, ["Mega"] = 472.5, ["Mega|Fly|Ride"] = 499.47}},
    ["rbxassetid://135649428081307"] = {name = "Sakura Spirit", prices = {["default"] = 247.44, ["Fly"] = 283.68, ["Ride"] = 231.16, ["Fly|Ride"] = 298.5, ["Neon"] = 2306.48, ["Neon|Ride"] = 1213.92, ["Neon|Fly|Ride"] = 984.38, ["Mega|Fly|Ride"] = 4440.19}},
    ["rbxassetid://11109110190"] = {name = "White Amazon", prices = {["default"] = 19.57, ["Fly"] = 45.76, ["Ride"] = 26.21, ["Fly|Ride"] = 70.42, ["Neon"] = 77.38, ["Neon|Ride"] = 153.92, ["Neon|Fly|Ride"] = 219.1, ["Mega"] = 627.16, ["Mega|Ride"] = 639.96, ["Mega|Fly|Ride"] = 648.57}},
    ["rbxassetid://9475753542"] = {name = "Golden Albatross", prices = {["default"] = 9.19, ["Fly"] = 28.81, ["Ride"] = 18.16, ["Fly|Ride"] = 44.82, ["Neon"] = 70.88, ["Neon|Fly"] = 113.7, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 184.5, ["Mega"] = 1575, ["Mega|Ride"] = 569.57, ["Mega|Fly|Ride"] = 757.29}},
    ["rbxassetid://12778628831"] = {name = "Emperor Gorilla", prices = {["default"] = 401.47, ["Fly"] = 525, ["Ride"] = 449.61, ["Fly|Ride"] = 426.69, ["Mega|Ride"] = 5709.85, ["Mega|Fly|Ride"] = 8532.55}},
    ["rbxassetid://13672542902"] = {name = "Hot Doggo", prices = {["default"] = 1273.13, ["Ride"] = 1312.5, ["Fly|Ride"] = 1181.25, ["Neon"] = 6151.36, ["Neon|Fly|Ride"] = 3983.64, ["Mega|Ride"] = 14931.94, ["Mega|Fly|Ride"] = 14930.88}},
    ["rbxassetid://8070897995"] = {name = "Ice Golem", prices = {["default"] = 55.49, ["Fly"] = 79.32, ["Ride"] = 52.45, ["Fly|Ride"] = 78.75, ["Neon"] = 507.76, ["Neon|Ride"] = 228.29, ["Neon|Fly|Ride"] = 314.65, ["Mega|Fly|Ride"] = 987}},
    ["rbxassetid://128225904426926"] = {name = "Rose Dragon", prices = {["default"] = 161.59, ["Fly"] = 171.94, ["Ride"] = 175.53, ["Fly|Ride"] = 170.69, ["Neon"] = 552.23, ["Neon|Ride"] = 904.57, ["Neon|Fly|Ride"] = 590.62, ["Mega"] = 2844.55, ["Mega|Fly|Ride"] = 2745.47}},
    ["rbxassetid://13883274830"] = {name = "Pirate Hermit Crab", prices = {["default"] = 23.61, ["Ride"] = 46.13, ["Fly|Ride"] = 144.38, ["Neon"] = 398.95, ["Neon|Ride"] = 6543.12, ["Neon|Fly|Ride"] = 426.64, ["Mega"] = 922.44, ["Mega|Ride"] = 711.42, ["Mega|Fly|Ride"] = 810.6}},
    ["rbxassetid://95213400890066"] = {name = "Diamond Hummingbird", prices = {["default"] = 143.07, ["Ride"] = 586.56, ["Fly|Ride"] = 307.94, ["Neon"] = 540.83, ["Neon|Fly|Ride"] = 1706.52, ["Mega|Fly|Ride"] = 3845.4}},
    ["rbxassetid://10453528102"] = {name = "Diamond Butterfly", prices = {["default"] = 1443.75, ["Ride"] = 1701.94, ["Fly|Ride"] = 1378.13, ["Neon|Fly|Ride"] = 4725, ["Mega|Fly|Ride"] = 25490.96}},
    ["rbxassetid://12778628650"] = {name = "Astronaut Gorilla", prices = {["default"] = 57.61, ["Ride"] = 65.62, ["Fly|Ride"] = 175.88, ["Neon"] = 511.88, ["Neon|Fly|Ride"] = 769.09, ["Mega"] = 1706.52, ["Mega|Ride"] = 2346.46, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://4708551306"] = {name = "Kangaroo", prices = {["default"] = 614.6, ["Ride"] = 605.49, ["Fly|Ride"] = 612.94, ["Neon|Ride"] = 1614.55, ["Neon|Fly|Ride"] = 1161.57, ["Mega|Fly|Ride"] = 2625}},
    ["rbxassetid://9542440966"] = {name = "Capricorn", prices = {["default"] = 36.28, ["Fly"] = 42, ["Ride"] = 40.69, ["Fly|Ride"] = 71.48, ["Neon|Ride"] = 513.45, ["Neon|Fly|Ride"] = 196.88, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://9678195673"] = {name = "Ancient Dragon", prices = {["default"] = 2.63, ["Fly"] = 25.29, ["Ride"] = 17.07, ["Fly|Ride"] = 42.14, ["Neon"] = 17, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 84.39, ["Mega"] = 111.57, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 225.75}},
    ["rbxassetid://132388343771587"] = {name = "Kelp Captain", prices = {["default"] = 32.73, ["Ride"] = 66.94, ["Fly|Ride"] = 244.13, ["Neon"] = 190.95, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 1383.66}},
    ["rbxassetid://15148532648"] = {name = "Werewolf", prices = {["default"] = 336.27, ["Fly"] = 484.24, ["Ride"] = 331.85, ["Fly|Ride"] = 360.94, ["Neon|Ride"] = 1575, ["Neon|Fly|Ride"] = 1321.16, ["Mega|Fly|Ride"] = 6457.03}},
    ["rbxassetid://86323568215409"] = {name = "Tortoiseshell Guinea Pig", prices = {["default"] = 426.06, ["Ride"] = 436.46, ["Fly|Ride"] = 569.49, ["Neon|Fly|Ride"] = 1893.18, ["Mega|Fly|Ride"] = 7463.85}},
    ["rbxassetid://5973019152"] = {name = "Robo Dog", prices = {["default"] = 13.12, ["Fly"] = 28.76, ["Ride"] = 20.77, ["Fly|Ride"] = 32.82, ["Neon|Ride"] = 98.16, ["Neon|Fly|Ride"] = 91.88, ["Mega|Fly|Ride"] = 594.61}},
    ["rbxassetid://7734928470"] = {name = "Halloween Golden Mummy Cat", prices = {["default"] = 6.57, ["Ride"] = 22.99, ["Fly|Ride"] = 57.86, ["Neon"] = 72.19, ["Neon|Ride"] = 103.68, ["Neon|Fly|Ride"] = 153.6, ["Mega"] = 711.42, ["Mega|Ride"] = 3304.88, ["Mega|Fly|Ride"] = 477.75}},
    ["rbxassetid://137429532189183"] = {name = "Fire Stallion", prices = {["default"] = 3.94, ["Ride"] = 19.69, ["Fly|Ride"] = 196.88, ["Neon"] = 14.44, ["Neon|Fly"] = 307.61, ["Neon|Ride"] = 38.07, ["Neon|Fly|Ride"] = 124.69, ["Mega"] = 108.68, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 284.82}},
    ["rbxassetid://7215324578"] = {name = "Axolotl", prices = {["default"] = 36.31, ["Fly"] = 60.38, ["Ride"] = 35.44, ["Fly|Ride"] = 78.72, ["Neon"] = 262.5, ["Neon|Ride"] = 752.04, ["Neon|Fly|Ride"] = 245.44, ["Mega|Fly|Ride"] = 762.33}},
    ["rbxassetid://111805565268081"] = {name = "Black Widow", prices = {["default"] = 26.25, ["Ride"] = 106.65, ["Fly|Ride"] = 307.94, ["Neon"] = 262.5, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1422.82, ["Mega|Ride"] = 1356.69, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://103653773461193"] = {name = "Sunglider", prices = {["default"] = 9.19, ["Fly"] = 39.37, ["Ride"] = 28.5, ["Fly|Ride"] = 65.14, ["Neon"] = 59.75, ["Neon|Ride"] = 71.8, ["Neon|Fly|Ride"] = 118.13, ["Mega|Ride"] = 333.36, ["Mega|Fly|Ride"] = 417.38}},
    ["rbxassetid://6498256069"] = {name = "Shark", prices = {["default"] = 28.88, ["Fly"] = 70.47, ["Ride"] = 34.12, ["Fly|Ride"] = 92.24, ["Neon"] = 170.69, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 196.86, ["Mega"] = 996.18, ["Mega|Fly|Ride"] = 749.44}},
    ["rbxassetid://8663440945"] = {name = "Lunar Gold Tiger", prices = {["default"] = 2.63, ["Fly"] = 47.25, ["Ride"] = 18.38, ["Fly|Ride"] = 44.18, ["Neon"] = 28.82, ["Neon|Ride"] = 41.97, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 1706.52, ["Mega|Ride"] = 283.73, ["Mega|Fly|Ride"] = 249.38}},
    ["rbxassetid://94185217299816"] = {name = "Dracula Parrot", prices = {["default"] = 3.93, ["Ride"] = 21, ["Fly|Ride"] = 108.42, ["Neon"] = 14.43, ["Neon|Fly"] = 244.29, ["Neon|Ride"] = 39.23, ["Neon|Fly|Ride"] = 123.39, ["Mega"] = 105, ["Mega|Fly"] = 213.32, ["Mega|Ride"] = 170.46, ["Mega|Fly|Ride"] = 422.38}},
    ["rbxassetid://4621220431"] = {name = "Golden Rat", prices = {["default"] = 32.82, ["Fly"] = 39.53, ["Ride"] = 50.13, ["Fly|Ride"] = 72.66, ["Neon"] = 221.89, ["Neon|Ride"] = 178.23, ["Neon|Fly|Ride"] = 228.38, ["Mega"] = 1066.58, ["Mega|Fly|Ride"] = 839.7}},
    ["rbxassetid://11506045996"] = {name = "Strawberry Shortcake Bat Dragon", prices = {["default"] = 1443.75, ["Fly"] = 1992.36, ["Ride"] = 1283.68, ["Fly|Ride"] = 1285.09, ["Neon|Fly|Ride"] = 3675, ["Mega|Fly|Ride"] = 12383.44}},
    ["rbxassetid://11758583912"] = {name = "Winged Tiger", prices = {["default"] = 360.94, ["Fly"] = 456.46, ["Ride"] = 328.13, ["Fly|Ride"] = 399, ["Neon|Ride"] = 1917.93, ["Neon|Fly|Ride"] = 2019.02, ["Mega|Fly|Ride"] = 7481.25}},
    ["rbxassetid://101160794933271"] = {name = "Matcha Cat", prices = {["default"] = 178.5, ["Fly"] = 345.86, ["Ride"] = 192.96, ["Fly|Ride"] = 285.1, ["Neon"] = 1201.11, ["Neon|Ride"] = 1188.31, ["Neon|Fly|Ride"] = 1259.93, ["Mega|Fly|Ride"] = 3543.75}},
    ["rbxassetid://13892790514"] = {name = "Urban Egg", prices = {["default"] = 39.38}},
    ["rbxassetid://13104109574"] = {name = "Spinosaurus", prices = {["default"] = 29.99, ["Ride"] = 40.37, ["Fly|Ride"] = 142.95, ["Neon"] = 276.8, ["Neon|Ride"] = 307.88, ["Neon|Fly|Ride"] = 298.65, ["Mega"] = 1153.05, ["Mega|Fly|Ride"] = 1230.31}},
    ["rbxassetid://4115248712"] = {name = "Shadow Dragon", prices = {["default"] = 31997.01, ["Fly"] = 32812.5, ["Ride"] = 30742.28, ["Fly|Ride"] = 15617.44, ["Neon|Fly|Ride"] = 35043.75, ["Mega|Fly|Ride"] = 107617.68}},
    ["rbxassetid://71457697470071"] = {name = "Arctic Dusk Dragon", prices = {["default"] = 109.87, ["Fly"] = 182.16, ["Ride"] = 129.92, ["Fly|Ride"] = 183.75, ["Neon"] = 476.73, ["Neon|Fly"] = 1086.37, ["Neon|Ride"] = 503.44, ["Neon|Fly|Ride"] = 450.18, ["Mega"] = 6399.41, ["Mega|Ride"] = 6457.03, ["Mega|Fly|Ride"] = 1503.62}},
    ["rbxassetid://8566683457"] = {name = "Giant Gold Scarab", prices = {["default"] = 5250, ["Ride"] = 298.61, ["Fly|Ride"] = 212.63, ["Neon|Fly|Ride"] = 1691.52}},
    ["rbxassetid://16116063171"] = {name = "Rainbow Dragon", prices = {["default"] = 111.56, ["Fly"] = 426.6, ["Ride"] = 138.35, ["Fly|Ride"] = 220.71, ["Neon"] = 442.7, ["Neon|Ride"] = 615.72, ["Neon|Fly|Ride"] = 525, ["Mega"] = 14221.61, ["Mega|Fly|Ride"] = 3199.71}},
    ["rbxassetid://9938967130"] = {name = "Black Chow-Chow", prices = {["default"] = 15.74, ["Fly"] = 57.61, ["Ride"] = 34.13, ["Fly|Ride"] = 126, ["Neon"] = 192.03, ["Neon|Ride"] = 84, ["Neon|Fly|Ride"] = 155.73, ["Mega|Fly|Ride"] = 582.37}},
    ["rbxassetid://116467943923352"] = {name = "Haetae", prices = {["default"] = 3780.18, ["Ride"] = 3150, ["Fly|Ride"] = 3018.75, ["Neon|Fly|Ride"] = 9973.69, ["Mega|Fly|Ride"] = 52333.24}},
    ["rbxassetid://6531232495"] = {name = "Peacock", prices = {["default"] = 30.19, ["Fly"] = 49.46, ["Ride"] = 34.13, ["Fly|Ride"] = 54.57, ["Neon"] = 314.7, ["Neon|Ride"] = 276.94, ["Neon|Fly|Ride"] = 137.82, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://12557346746"] = {name = "Naga Dragon", prices = {["default"] = 28.86, ["Fly"] = 39.38, ["Ride"] = 34.13, ["Fly|Ride"] = 81.23, ["Neon"] = 129.94, ["Neon|Fly|Ride"] = 275.19, ["Mega|Ride"] = 1172.18, ["Mega|Fly|Ride"] = 1171.14}},
    ["rbxassetid://127697654557674"] = {name = "Candicorn", prices = {["default"] = 597.19, ["Ride"] = 563.07, ["Fly|Ride"] = 686.44, ["Neon"] = 1312.5, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1351.88, ["Mega|Fly|Ride"] = 5534.6}},
    ["rbxassetid://4281674580"] = {name = "King Bee", prices = {["default"] = 13.13, ["Fly"] = 24.68, ["Ride"] = 21.36, ["Fly|Ride"] = 39.38, ["Neon"] = 123.41, ["Neon|Ride"] = 76.13, ["Neon|Fly|Ride"] = 105, ["Mega|Fly|Ride"] = 484.24}},
    ["rbxassetid://17822543288"] = {name = "Blue Betta Fish", prices = {["default"] = 11.71, ["Ride"] = 517.63, ["Fly|Ride"] = 138.69, ["Neon|Ride"] = 87.48, ["Neon|Fly|Ride"] = 615.74, ["Mega|Fly|Ride"] = 498.1}},
    ["rbxassetid://102300026415493"] = {name = "Moose Calf", prices = {["default"] = 78.75, ["Ride"] = 101.07, ["Fly|Ride"] = 249.38, ["Neon"] = 922.6, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 612.23, ["Mega|Fly|Ride"] = 2203.55}},
    ["rbxassetid://78419574214060"] = {name = "Christmas Spirit", prices = {["default"] = 10.48, ["Ride"] = 38.88, ["Fly|Ride"] = 138.26, ["Neon"] = 43.6, ["Neon|Fly"] = 92.28, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 177.19, ["Mega|Ride"] = 187.25, ["Mega|Fly|Ride"] = 316.32}},
    ["rbxassetid://130642623661179"] = {name = "Cryptid", prices = {["default"] = 3601.5, ["Ride"] = 3543.75, ["Fly|Ride"] = 3642.19, ["Neon"] = 9225.88, ["Neon|Ride"] = 12800.37, ["Neon|Fly|Ride"] = 7350, ["Mega"] = 63994.01, ["Mega|Fly|Ride"] = 30434.5}},
    ["rbxassetid://101130894252942"] = {name = "Peach Owl", prices = {["default"] = 52.5, ["Fly"] = 210, ["Ride"] = 69.19, ["Fly|Ride"] = 123.38, ["Neon"] = 858.38, ["Neon|Ride"] = 142.94, ["Neon|Fly|Ride"] = 340.16, ["Mega|Ride"] = 744.49, ["Mega|Fly|Ride"] = 767.94}},
    ["rbxassetid://4440866649"] = {name = "Owl", prices = {["default"] = 6300, ["Ride"] = 8182.74, ["Fly|Ride"] = 6300, ["Neon|Fly|Ride"] = 14962.5, ["Mega|Fly|Ride"] = 56741.36}},
    ["rbxassetid://6836687169"] = {name = "Golden Griffin", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.06, ["Fly|Ride"] = 34.13, ["Neon"] = 15.74, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 36.75, ["Neon|Fly|Ride"] = 76.07, ["Mega"] = 142.94, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://76198828333546"] = {name = "Hippogriff", prices = {["default"] = 11.82, ["Fly"] = 23.62, ["Ride"] = 23.45, ["Fly|Ride"] = 46.15, ["Neon"] = 36.28, ["Neon|Fly"] = 284.83, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 153.57, ["Mega|Fly"] = 354.38, ["Mega|Ride"] = 1204.24, ["Mega|Fly|Ride"] = 624.75}},
    ["rbxassetid://112567270488274"] = {name = "Crystal Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://10695038557"] = {name = "Maneki-Neko", prices = {["default"] = 10.43, ["Ride"] = 34.1, ["Fly|Ride"] = 196.88, ["Neon"] = 86.96, ["Neon|Ride"] = 131.21, ["Neon|Fly|Ride"] = 114.19, ["Mega|Ride"] = 610.32, ["Mega|Fly|Ride"] = 748.13}},
    ["rbxassetid://16911441596"] = {name = "Royal Capuchin Monkey", prices = {["default"] = 42.29, ["Fly"] = 112.27, ["Ride"] = 51.14, ["Fly|Ride"] = 99.75, ["Neon"] = 284.83, ["Neon|Ride"] = 213.32, ["Mega"] = 2047.5, ["Mega|Fly|Ride"] = 1099.88}},
    ["rbxassetid://6963387165"] = {name = "Cobra", prices = {["default"] = 14.27, ["Fly"] = 31.14, ["Ride"] = 19.24, ["Fly|Ride"] = 38.85, ["Neon"] = 85.36, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 138.37, ["Mega"] = 1139.11, ["Mega|Ride"] = 536.5, ["Mega|Fly|Ride"] = 639.96}},
    ["rbxassetid://3409444171"] = {name = "Safari Egg", prices = {["default"] = 8888.24}},
    ["rbxassetid://3743740864"] = {name = "Jungle Egg", prices = {["default"] = 3185.14}},
    ["rbxassetid://10321884333"] = {name = "Japan Egg", prices = {["default"] = 23.57}},
    ["rbxassetid://11109117895"] = {name = "Diamond Amazon", prices = {["default"] = 242.82, ["Fly"] = 142.94, ["Fly|Ride"] = 590.63, ["Neon|Fly|Ride"] = 1706.52}},
    ["rbxassetid://102144672439627"] = {name = "Berry Cool Cube", prices = {["default"] = 19.21, ["Fly"] = 132.25, ["Ride"] = 40.69, ["Fly|Ride"] = 307.94, ["Neon"] = 105, ["Neon|Ride"] = 106.68, ["Mega"] = 393.75, ["Mega|Ride"] = 367.5, ["Mega|Fly|Ride"] = 628.69}},
    ["rbxassetid://17183502626"] = {name = "Garden Egg", prices = {["default"] = 11.81}},
    ["rbxassetid://16722909609"] = {name = "Striped Eggy", prices = {["default"] = 9.9, ["Ride"] = 26.25, ["Neon"] = 262.5, ["Neon|Ride"] = 249.38, ["Mega"] = 1050, ["Mega|Fly"] = 846.86, ["Mega|Ride"] = 767.94}},
    ["rbxassetid://4440866155"] = {name = "Farm Egg", prices = {["default"] = 2559.38}},
    ["rbxassetid://88361277330582"] = {name = "Naughty Mistletroll", prices = {["default"] = 87.17, ["Ride"] = 122.66, ["Fly|Ride"] = 170.69, ["Neon"] = 423.51, ["Neon|Ride"] = 320.02, ["Neon|Fly|Ride"] = 840, ["Mega|Fly|Ride"] = 1181.25}},
    ["rbxassetid://12778919221"] = {name = "Yule Log Dog", prices = {["default"] = 39.38, ["Ride"] = 77.25, ["Fly|Ride"] = 198.38, ["Neon"] = 185.07, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 615.74, ["Mega|Ride"] = 967.39, ["Mega|Fly|Ride"] = 892.5}},
    ["rbxassetid://13104112588"] = {name = "Owlbear", prices = {["default"] = 136.43, ["Ride"] = 160.49, ["Fly|Ride"] = 212.63, ["Neon"] = 1280.1, ["Neon|Ride"] = 689.07, ["Neon|Fly|Ride"] = 922.44, ["Mega"] = 3731.94, ["Mega|Fly|Ride"] = 2821.88}},
    ["rbxassetid://11192035130"] = {name = "Undead Jousting Horse", prices = {["default"] = 916.32, ["Fly"] = 2559.46, ["Ride"] = 787.5, ["Fly|Ride"] = 840, ["Neon|Fly|Ride"] = 3281.25, ["Mega|Fly|Ride"] = 17065.08}},
    ["rbxassetid://106575933009346"] = {name = "Fairytale Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://96044273915258"] = {name = "Endangered Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://129993159377616"] = {name = "Peahen", prices = {["default"] = 10.49, ["Fly"] = 145.69, ["Ride"] = 32.82, ["Fly|Ride"] = 85.36, ["Neon"] = 84.93, ["Neon|Ride"] = 100.28, ["Neon|Fly|Ride"] = 255.98, ["Mega"] = 922.44, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://12732812236"] = {name = "Tio De Nadal", prices = {["default"] = 307.88, ["Fly"] = 2100, ["Ride"] = 262.5, ["Fly|Ride"] = 384.03, ["Neon|Ride"] = 2517.42, ["Neon|Fly|Ride"] = 2559.78, ["Mega"] = 9243.95, ["Mega|Fly|Ride"] = 9670.58}},
    ["rbxassetid://13936755787"] = {name = "Wrapped Doll", prices = {["default"] = 35.44}},
    ["rbxassetid://136441478335419"] = {name = "Emberlight", prices = {["default"] = 10.5, ["Ride"] = 40.69, ["Fly|Ride"] = 128.02, ["Neon"] = 63, ["Neon|Ride"] = 128, ["Neon|Fly|Ride"] = 498.1, ["Mega"] = 327.48, ["Mega|Ride"] = 458.07, ["Mega|Fly|Ride"] = 415.9}},
    ["rbxassetid://17120184484"] = {name = "Rosy Maple Moth", prices = {["default"] = 6.56, ["Fly"] = 345.93, ["Ride"] = 26.25, ["Fly|Ride"] = 77.27, ["Neon"] = 39.38, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 111.57, ["Mega|Ride"] = 525, ["Mega|Fly|Ride"] = 305.82}},
    ["rbxassetid://15932251755"] = {name = "Royal Desert Egg", prices = {["default"] = 61.69}},
    ["rbxassetid://8143039289"] = {name = "Golden Walrus", prices = {["default"] = 20.98, ["Ride"] = 42.67, ["Fly|Ride"] = 54.22, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 254.63, ["Mega"] = 804.2, ["Mega|Ride"] = 1207.37, ["Mega|Fly|Ride"] = 556.94}},
    ["rbxassetid://12187391973"] = {name = "Firefly", prices = {["default"] = 21.35, ["Fly"] = 32.82, ["Ride"] = 35.44, ["Fly|Ride"] = 45.94, ["Neon"] = 178.15, ["Neon|Fly"] = 239.89, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 195.57, ["Mega|Ride"] = 823.4, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://3743647944"] = {name = "Parrot", prices = {["default"] = 7110.83, ["Fly"] = 10368.75, ["Ride"] = 5511.19, ["Fly|Ride"] = 4987.5, ["Neon|Fly|Ride"] = 9026.07, ["Mega|Fly|Ride"] = 32901.95}},
    ["rbxassetid://128454622445076"] = {name = "Dimension Drifter", prices = {["default"] = 6.55, ["Fly"] = 154.52, ["Ride"] = 31.5, ["Fly|Ride"] = 77.27, ["Neon"] = 42, ["Neon|Fly"] = 136.1, ["Neon|Ride"] = 69.21, ["Neon|Fly|Ride"] = 242.12, ["Mega"] = 307.88, ["Mega|Ride"] = 327.45, ["Mega|Fly|Ride"] = 424.91}},
    ["rbxassetid://15931761708"] = {name = "Desert Egg", prices = {["default"] = 22.29}},
    ["rbxassetid://17747001377"] = {name = "Majestic Pony", prices = {["default"] = 103.19, ["Ride"] = 140.42, ["Fly|Ride"] = 235.25, ["Neon"] = 500.52, ["Neon|Ride"] = 392.7, ["Neon|Fly|Ride"] = 430.49, ["Mega"] = 2231.25, ["Mega|Fly|Ride"] = 1906.74}},
    ["rbxassetid://94487786469241"] = {name = "Vanilla Penguin", prices = {["default"] = 52.5, ["Fly"] = 100.26, ["Ride"] = 87.87, ["Fly|Ride"] = 141.75, ["Neon"] = 270.63, ["Neon|Ride"] = 296.09, ["Neon|Fly|Ride"] = 351.99, ["Mega|Ride"] = 1076.96, ["Mega|Fly|Ride"] = 981.08}},
    ["rbxassetid://6498256211"] = {name = "Octopus", prices = {["default"] = 28.6, ["Fly"] = 70.88, ["Ride"] = 27.57, ["Fly|Ride"] = 64.13, ["Neon"] = 118.8, ["Neon|Ride"] = 124.69, ["Neon|Fly|Ride"] = 181.13, ["Mega"] = 590.63, ["Mega|Ride"] = 569.57, ["Mega|Fly|Ride"] = 587.89}},
    ["rbxassetid://110654583245787"] = {name = "Sea Turtle", prices = {["default"] = 3.94, ["Fly"] = 58.93, ["Ride"] = 23.6, ["Fly|Ride"] = 97.08, ["Neon"] = 18.88, ["Neon|Ride"] = 52.5, ["Neon|Fly|Ride"] = 126, ["Mega"] = 151.82, ["Mega|Fly"] = 918.75, ["Mega|Ride"] = 135.85, ["Mega|Fly|Ride"] = 251.87}},
    ["rbxassetid://8596147681"] = {name = "Squid", prices = {["default"] = 10.5, ["Ride"] = 27.4, ["Fly|Ride"] = 110.92, ["Neon"] = 63.88, ["Neon|Ride"] = 78.96, ["Neon|Fly|Ride"] = 168.92, ["Mega"] = 461.23, ["Mega|Ride"] = 395.79, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://9226723356"] = {name = "Winged Horse", prices = {["default"] = 25.62, ["Fly"] = 24.94, ["Ride"] = 22.32, ["Fly|Ride"] = 45.94, ["Neon"] = 138.69, ["Neon|Fly"] = 212.63, ["Neon|Ride"] = 128.02, ["Neon|Fly|Ride"] = 123.19, ["Mega|Fly|Ride"] = 534.96}},
    ["rbxassetid://4733386633"] = {name = "Aussie Egg", prices = {["default"] = 196.88}},
    ["rbxassetid://121951206021245"] = {name = "Kiwi Kiwi", prices = {["default"] = 15.75, ["Ride"] = 115.5, ["Neon"] = 121.62, ["Neon|Fly|Ride"] = 711.42, ["Mega"] = 422.63, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 769.09}},
    ["rbxassetid://9602676771"] = {name = "Diamond Albatross", prices = {["default"] = 138.67, ["Fly"] = 120.54, ["Ride"] = 426.6, ["Fly|Ride"] = 132.29}},
    ["rbxassetid://79965389436178"] = {name = "Sushi Penguin", prices = {["default"] = 42.68, ["Ride"] = 77.25, ["Fly|Ride"] = 226.15, ["Neon"] = 254.1, ["Neon|Ride"] = 284.79, ["Neon|Fly|Ride"] = 315.67, ["Mega"] = 729.75, ["Mega|Ride"] = 894.15, ["Mega|Fly|Ride"] = 958.18}},
    ["rbxassetid://126930507653265"] = {name = "Grim Dragon", prices = {["default"] = 594.57, ["Fly"] = 661.74, ["Ride"] = 514.5, ["Fly|Ride"] = 509.25, ["Neon|Ride"] = 2100, ["Neon|Fly|Ride"] = 1509.38, ["Mega|Fly|Ride"] = 6113.57}},
    ["rbxassetid://87328715505907"] = {name = "Silverback Gorilla", prices = {["default"] = 179.81, ["Ride"] = 183.75, ["Fly|Ride"] = 276.94, ["Neon"] = 1050, ["Neon|Ride"] = 1538.42, ["Neon|Fly|Ride"] = 993.57, ["Mega"] = 8248.84, ["Mega|Fly|Ride"] = 3839.66}},
    ["rbxassetid://12733311267"] = {name = "Fool Egg", prices = {["default"] = 66.54}},
    ["rbxassetid://139472202653768"] = {name = "Admin Abuse Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://8938702589"] = {name = "Hawk", prices = {["default"] = 7.87, ["Fly"] = 21, ["Ride"] = 24.43, ["Fly|Ride"] = 50.76, ["Neon"] = 114.15, ["Neon|Ride"] = 84.58, ["Neon|Fly|Ride"] = 127.32, ["Mega|Fly|Ride"] = 538.49}},
    ["rbxassetid://8938703243"] = {name = "Fallow Deer", prices = {["default"] = 282.19, ["Fly"] = 461.14, ["Ride"] = 288.75, ["Fly|Ride"] = 397.36, ["Neon|Ride"] = 1138.17, ["Neon|Fly|Ride"] = 1031.89, ["Mega|Fly|Ride"] = 4005.2}},
    ["rbxassetid://4822753124"] = {name = "Diamond Egg", prices = {["default"] = 14.06}},
    ["rbxassetid://114823420678686"] = {name = "Dragonfruit Fox", prices = {["default"] = 54.22, ["Fly"] = 590.63, ["Ride"] = 87.89, ["Fly|Ride"] = 163.94, ["Neon"] = 333.04, ["Neon|Fly"] = 590.63, ["Neon|Ride"] = 301.88, ["Neon|Fly|Ride"] = 361.11, ["Mega"] = 1279.9, ["Mega|Ride"] = 1422.82, ["Mega|Fly|Ride"] = 1282.95}},
    ["rbxassetid://102844319137806"] = {name = "Pineapple Owl", prices = {["default"] = 210, ["Ride"] = 142.92, ["Fly|Ride"] = 374.33, ["Neon|Ride"] = 903.51, ["Neon|Fly|Ride"] = 1066.58}},
    ["rbxassetid://82296650763619"] = {name = "Angus Bull", prices = {["default"] = 5.92, ["Fly"] = 62.27, ["Ride"] = 23.68, ["Fly|Ride"] = 131.14, ["Neon"] = 31.15, ["Neon|Ride"] = 153.49, ["Mega"] = 240.19, ["Mega|Ride"] = 212.81, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://12917347755"] = {name = "Sunrise Duckling", prices = {["default"] = 13.78, ["Fly"] = 46.13, ["Ride"] = 34.6, ["Fly|Ride"] = 68.29, ["Neon"] = 71.48, ["Neon|Ride"] = 114.14, ["Neon|Fly|Ride"] = 127.32}},
    ["rbxassetid://139217275750567"] = {name = "Winter Buck", prices = {["default"] = 8.52, ["Ride"] = 31.5, ["Fly|Ride"] = 85.36, ["Neon"] = 59.07, ["Neon|Ride"] = 80.01, ["Neon|Fly|Ride"] = 170.66, ["Mega"] = 315, ["Mega|Ride"] = 325.5, ["Mega|Fly|Ride"] = 572.2}},
    ["rbxassetid://114331718573822"] = {name = "Mochi Meow", prices = {["default"] = 3.93, ["Fly"] = 339.28, ["Ride"] = 42.67, ["Fly|Ride"] = 91.88, ["Neon"] = 24.68, ["Neon|Fly"] = 100.28, ["Neon|Ride"] = 44.99, ["Neon|Fly|Ride"] = 116.82, ["Mega"] = 115.39, ["Mega|Fly"] = 307.88, ["Mega|Ride"] = 168.14, ["Mega|Fly|Ride"] = 247.91}},
    ["rbxassetid://112560568221286"] = {name = "Strawberry Penguin", prices = {["default"] = 259.88, ["Fly"] = 421.25, ["Ride"] = 262.5, ["Fly|Ride"] = 392.44, ["Neon|Ride"] = 1601.25, ["Neon|Fly|Ride"] = 1847.3, ["Mega|Fly|Ride"] = 5458.5}},
    ["rbxassetid://116818749091454"] = {name = "Dango Penguins", prices = {["default"] = 41.61, ["Fly"] = 142.94, ["Ride"] = 65.7, ["Fly|Ride"] = 162.16, ["Neon"] = 332.85, ["Neon|Ride"] = 412.83, ["Neon|Fly|Ride"] = 524.99, ["Mega"] = 1115.63, ["Mega|Ride"] = 1230.31, ["Mega|Fly|Ride"] = 1313.82}},
    ["rbxassetid://12480100169"] = {name = "Tree Kangaroo", prices = {["default"] = 51.19, ["Ride"] = 68.19, ["Fly|Ride"] = 175.3, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 354.12, ["Mega|Fly|Ride"] = 1377.67}},
    ["rbxassetid://75106733244906"] = {name = "Golden Hummingbird", prices = {["default"] = 13.47, ["Fly"] = 65.63, ["Ride"] = 58.22, ["Fly|Ride"] = 208.03, ["Neon|Ride"] = 385.19, ["Mega|Fly|Ride"] = 691.69}},
    ["rbxassetid://76354526914534"] = {name = "Frostclaw", prices = {["default"] = 19.2, ["Ride"] = 34.13, ["Fly|Ride"] = 104.72, ["Neon"] = 94.5, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 393.75, ["Mega|Ride"] = 349.13, ["Mega|Fly|Ride"] = 426.64}},
    ["rbxassetid://121712578077668"] = {name = "Blue Whale", prices = {["default"] = 2.63, ["Fly"] = 74.67, ["Ride"] = 18.06, ["Fly|Ride"] = 134.42, ["Neon"] = 13.53, ["Neon|Ride"] = 28.86, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 110.83, ["Mega|Ride"] = 104.62, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://76035105070441"] = {name = "Fairy Bat Dragon", prices = {["default"] = 754.68, ["Fly"] = 866.35, ["Ride"] = 695.63, ["Fly|Ride"] = 749.74, ["Neon"] = 2982.5, ["Neon|Ride"] = 1968.75, ["Neon|Fly|Ride"] = 1844.64, ["Mega"] = 5381.25, ["Mega|Fly|Ride"] = 5859.67}},
    ["rbxassetid://105346917979221"] = {name = "Aurora Fox", prices = {["default"] = 156.19, ["Fly"] = 307.81, ["Ride"] = 199.44, ["Fly|Ride"] = 204.75, ["Neon"] = 769.22, ["Neon|Fly"] = 2133.41, ["Neon|Ride"] = 711.51, ["Neon|Fly|Ride"] = 767.94, ["Mega"] = 10665.67, ["Mega|Ride"] = 5842.47, ["Mega|Fly|Ride"] = 2943.74}},
    ["rbxassetid://120475294381736"] = {name = "Glormy Hound", prices = {["default"] = 71.48, ["Fly"] = 100.27, ["Ride"] = 91.8, ["Fly|Ride"] = 142.95, ["Neon"] = 276.8, ["Neon|Ride"] = 296.63, ["Neon|Fly|Ride"] = 367.5, ["Mega|Ride"] = 1224.57, ["Mega|Fly|Ride"] = 1331.66}},
    ["rbxassetid://15570696642"] = {name = "Glacier Kitsune", prices = {["default"] = 138.91, ["Fly"] = 268.79, ["Ride"] = 136.5, ["Fly|Ride"] = 200.55, ["Neon|Fly|Ride"] = 577.5, ["Mega"] = 5689.08, ["Mega|Fly|Ride"] = 3983.64}},
    ["rbxassetid://16548792521"] = {name = "Golden Hamster", prices = {["default"] = 18.38, ["Ride"] = 28.66, ["Fly|Ride"] = 76.82, ["Neon"] = 157.5, ["Neon|Ride"] = 133.66, ["Neon|Fly|Ride"] = 213.32, ["Mega|Ride"] = 711.42, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://12935498875"] = {name = "Field Mouse", prices = {["default"] = 239.29, ["Ride"] = 357.32, ["Fly|Ride"] = 533.36, ["Neon"] = 1044.31, ["Neon|Ride"] = 787.5, ["Neon|Fly|Ride"] = 853.13, ["Mega"] = 5250, ["Mega|Fly|Ride"] = 3412.5}},
    ["rbxassetid://16548793509"] = {name = "Diamond Hamster", prices = {["default"] = 109.55, ["Ride"] = 393.75, ["Neon|Ride"] = 327.53, ["Mega|Fly|Ride"] = 2239.8}},
    ["rbxassetid://78823655016197"] = {name = "Jekyll Hydra", prices = {["default"] = 1066.58, ["Fly"] = 1314.23, ["Ride"] = 971.25, ["Fly|Ride"] = 1019.82, ["Neon"] = 13125, ["Neon|Ride"] = 4266.28, ["Neon|Fly|Ride"] = 3839.66, ["Mega"] = 51195.21, ["Mega|Fly|Ride"] = 15093.75}},
    ["rbxassetid://96735424372947"] = {name = "Glormy Dolphin", prices = {["default"] = 9.09, ["Fly"] = 65.63, ["Ride"] = 31.12, ["Fly|Ride"] = 82.21, ["Neon"] = 62.95, ["Neon|Fly"] = 183.9, ["Neon|Ride"] = 52.45, ["Neon|Fly|Ride"] = 153.57, ["Mega"] = 234.94, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://16898331554"] = {name = "Princess Capuchin Monkey", prices = {["default"] = 39.38, ["Fly"] = 142.92, ["Ride"] = 45.94, ["Fly|Ride"] = 187.95, ["Neon"] = 315, ["Neon|Ride"] = 237.57, ["Neon|Fly|Ride"] = 569.57, ["Mega|Fly|Ride"] = 1372.11}},
    ["rbxassetid://4315743450"] = {name = "Queen Bee", prices = {["default"] = 57.2, ["Fly"] = 69.57, ["Ride"] = 52.5, ["Fly|Ride"] = 65.63, ["Neon|Ride"] = 410.82, ["Neon|Fly|Ride"] = 388.12, ["Mega|Fly|Ride"] = 1195.69}},
    ["rbxassetid://5067924789"] = {name = "Monkey King", prices = {["default"] = 1568.14, ["Ride"] = 846.57, ["Fly|Ride"] = 721.88, ["Neon|Fly|Ride"] = 4690.77, ["Mega|Fly|Ride"] = 15750}},
    ["rbxassetid://10284283561"] = {name = "Black-Chested Pheasant", prices = {["default"] = 426.57, ["Ride"] = 745.5, ["Fly|Ride"] = 356.29, ["Neon|Ride"] = 1706.73, ["Neon|Fly|Ride"] = 1260, ["Mega|Fly|Ride"] = 7533.96}},
    ["rbxassetid://15504845135"] = {name = "Candy Hare", prices = {["default"] = 77.44, ["Fly"] = 100.26, ["Ride"] = 125.36, ["Fly|Ride"] = 220.01, ["Neon|Ride"] = 456.75, ["Neon|Fly|Ride"] = 515.17, ["Mega"] = 2024.36, ["Mega|Ride"] = 4266.28, ["Mega|Fly|Ride"] = 2047.82}},
    ["rbxassetid://11758575657"] = {name = "Lunar Moon Bear", prices = {["default"] = 6.92, ["Fly"] = 65.63, ["Ride"] = 18.38, ["Fly|Ride"] = 89.97, ["Neon"] = 110.25, ["Neon|Ride"] = 121.61, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 656.25, ["Mega|Ride"] = 583.43, ["Mega|Fly|Ride"] = 569.57}},
    ["rbxassetid://10318105392"] = {name = "Green Butterfly", prices = {["default"] = 42, ["Fly"] = 45.94, ["Ride"] = 38.03, ["Fly|Ride"] = 60.82, ["Neon"] = 170.69, ["Neon|Ride"] = 203.86, ["Neon|Fly|Ride"] = 192.94, ["Mega"] = 2077.69, ["Mega|Ride"] = 1076.96, ["Mega|Fly|Ride"] = 984.38}},
    ["rbxassetid://84813815094145"] = {name = "Mermicorn", prices = {["default"] = 853.13, ["Fly"] = 1383.41, ["Ride"] = 1124.04, ["Fly|Ride"] = 1118.25, ["Neon"] = 4978.29, ["Neon|Ride"] = 3069.97, ["Neon|Fly|Ride"] = 2802.78, ["Mega|Fly|Ride"] = 16497.67}},
    ["rbxassetid://4507163112"] = {name = "Christmas Egg", prices = {["default"] = 812.44}},
    ["rbxassetid://14689005829"] = {name = "Blazing Lion", prices = {["default"] = 4593.75, ["Ride"] = 3689.04, ["Fly|Ride"] = 3435.44, ["Neon"] = 21333.93, ["Neon|Ride"] = 30572.58, ["Neon|Fly|Ride"] = 12798.81, ["Mega|Fly|Ride"] = 49773.49}},
    ["rbxassetid://123647431892215"] = {name = "Hero Gibbon", prices = {["default"] = 168.56, ["Fly"] = 210.67, ["Ride"] = 461.14, ["Fly|Ride"] = 367.5, ["Neon"] = 721.88, ["Neon|Ride"] = 1230.51, ["Neon|Fly|Ride"] = 721.88, ["Mega"] = 6399.41, ["Mega|Fly|Ride"] = 3532.93}},
    ["rbxassetid://106457467498193"] = {name = "Scorching Kaijunior", prices = {["default"] = 45.94, ["Fly"] = 142.94, ["Ride"] = 90.92, ["Fly|Ride"] = 142.53, ["Neon"] = 996.31, ["Neon|Ride"] = 569.57, ["Neon|Fly|Ride"] = 380.63, ["Mega|Fly|Ride"] = 2559.78}},
    ["rbxassetid://10926054030"] = {name = "Chimera", prices = {["default"] = 11.02, ["Fly"] = 46.12, ["Ride"] = 27.56, ["Fly|Ride"] = 68.29, ["Neon"] = 154.54, ["Neon|Ride"] = 100.28, ["Neon|Fly|Ride"] = 157.63, ["Mega"] = 420, ["Mega|Ride"] = 482.1, ["Mega|Fly|Ride"] = 595.17}},
    ["rbxassetid://9490242683"] = {name = "Golden King Penguin", prices = {["default"] = 25.38, ["Fly"] = 42.61, ["Ride"] = 28.81, ["Fly|Ride"] = 42, ["Neon"] = 84.28, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 304.42, ["Mega"] = 1312.5, ["Mega|Ride"] = 569.57, ["Mega|Fly|Ride"] = 732.75}},
    ["rbxassetid://17119623510"] = {name = "Mushroom Friend", prices = {["default"] = 14.41, ["Ride"] = 32.9, ["Fly|Ride"] = 72.19, ["Neon"] = 87.76, ["Neon|Ride"] = 85.36, ["Neon|Fly|Ride"] = 154.52, ["Mega|Ride"] = 958.86, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://17174656536"] = {name = "Golden Tortoise Beetle", prices = {["default"] = 3.92, ["Fly"] = 39.38, ["Ride"] = 21.35, ["Fly|Ride"] = 65.63, ["Neon"] = 27.75, ["Neon|Fly"] = 154.54, ["Neon|Ride"] = 38.29, ["Neon|Fly|Ride"] = 112.88, ["Mega"] = 229.47, ["Mega|Ride"] = 192.94, ["Mega|Fly|Ride"] = 330.74}},
    ["rbxassetid://84310117840681"] = {name = "Super Saru", prices = {["default"] = 21, ["Ride"] = 55.47, ["Neon"] = 126.95, ["Neon|Ride"] = 143.01, ["Neon|Fly|Ride"] = 213.32, ["Mega"] = 551.25, ["Mega|Ride"] = 769.09, ["Mega|Fly|Ride"] = 633.56}},
    ["rbxassetid://77177643028234"] = {name = "Phantom Dragon", prices = {["default"] = 206.57, ["Fly"] = 233.63, ["Ride"] = 161.44, ["Fly|Ride"] = 236.25, ["Neon"] = 724.5, ["Neon|Fly"] = 616.88, ["Neon|Ride"] = 721.1, ["Neon|Fly|Ride"] = 628.68, ["Mega"] = 6562.5, ["Mega|Fly|Ride"] = 3112.26}},
    ["rbxassetid://6245080265"] = {name = "Metal Ox", prices = {["default"] = 2.1, ["Fly"] = 21.35, ["Ride"] = 15.74, ["Fly|Ride"] = 36.21, ["Neon"] = 19.69, ["Neon|Fly"] = 100.28, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 63, ["Mega"] = 150.94, ["Mega|Ride"] = 738.94, ["Mega|Fly|Ride"] = 154.52}},
    ["rbxassetid://3181728194"] = {name = "Unicorn", prices = {["default"] = 35.07, ["Fly"] = 65.63, ["Ride"] = 60.99, ["Fly|Ride"] = 101.07, ["Neon"] = 170.63, ["Neon|Fly"] = 461.31, ["Neon|Ride"] = 181.26, ["Neon|Fly|Ride"] = 242.59, ["Mega"] = 569.57, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 498.75}},
    ["rbxassetid://4708551322"] = {name = "Turtle", prices = {["default"] = 813.75, ["Ride"] = 721.88, ["Fly|Ride"] = 787.5, ["Neon|Fly|Ride"] = 1575, ["Mega|Fly|Ride"] = 4186.88}},
    ["rbxassetid://5721844281"] = {name = "T-Rex", prices = {["default"] = 36.75, ["Fly"] = 107.56, ["Ride"] = 45.94, ["Fly|Ride"] = 78.75, ["Neon|Fly"] = 461.31, ["Neon|Ride"] = 166.26, ["Neon|Fly|Ride"] = 196.81, ["Mega"] = 1575, ["Mega|Fly|Ride"] = 717.43}},
    ["rbxassetid://16127039676"] = {name = "Midnight Dragon", prices = {["default"] = 279.14, ["Ride"] = 223.12, ["Fly|Ride"] = 262.24, ["Neon|Ride"] = 1246.88, ["Neon|Fly|Ride"] = 992.25, ["Mega|Fly|Ride"] = 3963.75}},
    ["rbxassetid://7734925172"] = {name = "Halloween White Ghost Dragon", prices = {["default"] = 105, ["Fly"] = 152.24, ["Ride"] = 92.97, ["Fly|Ride"] = 127.18, ["Neon"] = 640.03, ["Neon|Fly"] = 569.64, ["Neon|Ride"] = 616.88, ["Neon|Fly|Ride"] = 510.14, ["Mega|Fly|Ride"] = 2231.25}},
    ["rbxassetid://18508016126"] = {name = "Bush Elephant", prices = {["default"] = 595.88, ["Ride"] = 525, ["Fly|Ride"] = 557.82, ["Neon|Ride"] = 2291, ["Neon|Fly|Ride"] = 2229.99, ["Mega|Fly|Ride"] = 7912.15}},
    ["rbxassetid://78218981883168"] = {name = "Coconut Friend", prices = {["default"] = 18.43, ["Fly"] = 85.32, ["Ride"] = 38.07, ["Neon"] = 39.35, ["Neon|Fly"] = 185.62, ["Neon|Ride"] = 80.07, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 374.89, ["Mega|Ride"] = 333.59, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://4184878050"] = {name = "Evil Unicorn", prices = {["default"] = 3150, ["Ride"] = 4068.75, ["Fly|Ride"] = 3228.75, ["Neon"] = 13838.81, ["Neon|Fly|Ride"] = 6729.19, ["Mega|Fly|Ride"] = 25058.25}},
    ["rbxassetid://103896000727935"] = {name = "Aestus", prices = {["default"] = 49.69, ["Fly"] = 65.63, ["Ride"] = 70.88, ["Fly|Ride"] = 100.28, ["Neon"] = 207.38, ["Neon|Ride"] = 326.42, ["Neon|Fly|Ride"] = 356.25, ["Mega|Fly|Ride"] = 1307.62}},
    ["rbxassetid://9922229151"] = {name = "Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 50.3, ["Ride"] = 20.76, ["Fly|Ride"] = 40.69, ["Neon"] = 13.13, ["Neon|Fly"] = 77.26, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 81.06, ["Mega"] = 95.76, ["Mega|Fly"] = 452.82, ["Mega|Ride"] = 140.8, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://82820245821381"] = {name = "Temple Friend", prices = {["default"] = 3.68, ["Ride"] = 17.07, ["Fly|Ride"] = 65.63, ["Neon"] = 17.05, ["Neon|Ride"] = 34.12, ["Neon|Fly|Ride"] = 284.48, ["Mega"] = 142.94, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://6404812861"] = {name = "Diamond Ladybug", prices = {["default"] = 49.88, ["Fly"] = 170.63, ["Ride"] = 73.5, ["Fly|Ride"] = 142.92, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1252.16}},
    ["rbxassetid://107535752953647"] = {name = "Strawberry Tortle", prices = {["default"] = 426.57, ["Ride"] = 524.99, ["Fly|Ride"] = 643.13, ["Neon"] = 3178.76, ["Neon|Ride"] = 4930.28, ["Neon|Fly|Ride"] = 3263.71, ["Mega"] = 11812.5, ["Mega|Fly|Ride"] = 11377.09}},
    ["rbxassetid://95844539868957"] = {name = "Amethyst Penguin", prices = {["default"] = 3281.25, ["Ride"] = 3150, ["Fly|Ride"] = 3601.19}},
    ["rbxassetid://6240249282"] = {name = "Guardian Lion", prices = {["default"] = 14.33, ["Fly"] = 30.95, ["Ride"] = 26.25, ["Fly|Ride"] = 49.09, ["Neon|Ride"] = 138.41, ["Neon|Fly|Ride"] = 138.67, ["Mega"] = 2559.78, ["Mega|Ride"] = 2020.13, ["Mega|Fly|Ride"] = 537.83}},
    ["rbxassetid://11496077150"] = {name = "Ice Moth Dragon", prices = {["default"] = 11.79, ["Fly"] = 32.01, ["Ride"] = 27.44, ["Fly|Ride"] = 68.25, ["Neon"] = 40.69, ["Neon|Fly"] = 105.61, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 493.52, ["Mega|Ride"] = 319.98, ["Mega|Fly|Ride"] = 456.58}},
    ["rbxassetid://5862774166"] = {name = "Skele-Rex", prices = {["default"] = 39.38, ["Fly"] = 72.19, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 275.35, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 223.13, ["Mega|Fly|Ride"] = 853.27}},
    ["rbxassetid://11773429123"] = {name = "Nessie", prices = {["default"] = 170.61, ["Ride"] = 194.88, ["Fly|Ride"] = 221.61, ["Neon|Ride"] = 918.75, ["Neon|Fly|Ride"] = 1074.65, ["Mega"] = 10665.67, ["Mega|Fly|Ride"] = 3281.25}},
    ["rbxassetid://121782270350526"] = {name = "Dark Choccybunny", prices = {["default"] = 3.78, ["Ride"] = 32.82, ["Neon"] = 15.99, ["Neon|Fly"] = 656.25, ["Neon|Ride"] = 52.5, ["Mega"] = 119.44, ["Mega|Ride"] = 129.94, ["Mega|Fly|Ride"] = 314.35}},
    ["rbxassetid://129591977577854"] = {name = "Ballet Swan", prices = {["default"] = 131.25, ["Fly"] = 210, ["Ride"] = 162.4, ["Fly|Ride"] = 246.5, ["Neon"] = 534.19, ["Neon|Fly"] = 967.51, ["Neon|Ride"] = 562.16, ["Neon|Fly|Ride"] = 603.75, ["Mega"] = 1992.36, ["Mega|Ride"] = 3125.06, ["Mega|Fly|Ride"] = 1722.37}},
    ["rbxassetid://9669227320"] = {name = "Zodiac Minion Chick", prices = {["default"] = 2.63, ["Fly"] = 25.3, ["Ride"] = 21.31, ["Fly|Ride"] = 48.07, ["Neon"] = 17.2, ["Neon|Ride"] = 32.17, ["Neon|Fly|Ride"] = 105.74, ["Mega"] = 284.79, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://13462536955"] = {name = "Caelum Cervi", prices = {["default"] = 178.13, ["Fly"] = 194.91, ["Ride"] = 199.44, ["Fly|Ride"] = 213.35, ["Neon"] = 1538.42, ["Neon|Fly|Ride"] = 1194.57, ["Mega"] = 10665.67, ["Mega|Fly|Ride"] = 5689.11}},
    ["rbxassetid://10137833794"] = {name = "Green-Chested Pheasant", prices = {["default"] = 11.82, ["Fly"] = 64, ["Ride"] = 27.68, ["Fly|Ride"] = 242.15, ["Neon"] = 87.48, ["Neon|Fly"] = 292.93, ["Neon|Ride"] = 89.62, ["Neon|Fly|Ride"] = 284.79, ["Mega|Ride"] = 498.1, ["Mega|Fly|Ride"] = 525}},
    ["rbxassetid://16994954002"] = {name = "Brachiosaurus", prices = {["default"] = 6.41, ["Neon"] = 17.31, ["Neon|Fly"] = 123.22, ["Neon|Ride"] = 49.09, ["Neon|Fly|Ride"] = 141.75, ["Mega"] = 98.4, ["Mega|Fly"] = 426.64, ["Mega|Ride"] = 142.94, ["Mega|Fly|Ride"] = 205.06}},
    ["rbxassetid://121938982134212"] = {name = "Gecko Ducky", prices = {["default"] = 2.1, ["Ride"] = 42.67, ["Neon"] = 3.73, ["Mega"] = 18.35}},
    ["rbxassetid://17649624018"] = {name = "Kid Goat", prices = {["default"] = 4.62, ["Fly"] = 64.32, ["Ride"] = 55.35, ["Fly|Ride"] = 101.07, ["Neon"] = 7.87, ["Neon|Ride"] = 108.42, ["Neon|Fly|Ride"] = 98.44, ["Mega"] = 59.25, ["Mega|Fly"] = 202788.47, ["Mega|Ride"] = 89.81, ["Mega|Fly|Ride"] = 204.75}},
    ["rbxassetid://4440867127"] = {name = "Chicken", prices = {["default"] = 98.44, ["Fly"] = 90.57, ["Ride"] = 97.74, ["Fly|Ride"] = 164.07, ["Neon"] = 236.24, ["Neon|Ride"] = 249.38, ["Neon|Fly|Ride"] = 329.43, ["Mega|Ride"] = 1138.05, ["Mega|Fly|Ride"] = 1168.13}},
    ["rbxassetid://5721844165"] = {name = "Tasmanian Tiger", prices = {["default"] = 2.1, ["Fly"] = 45.82, ["Ride"] = 24.5, ["Fly|Ride"] = 142.95, ["Neon"] = 5.91, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 54.22, ["Mega"] = 140.8, ["Mega|Ride"] = 120.54, ["Mega|Fly|Ride"] = 261.19}},
    ["rbxassetid://14146063876"] = {name = "Cockroach", prices = {["default"] = 12.7, ["Neon"] = 58.74, ["Neon|Ride"] = 299.25, ["Mega"] = 296.89, ["Mega|Ride"] = 410.17, ["Mega|Fly|Ride"] = 426.64}},
    ["rbxassetid://135555287601448"] = {name = "Rubber Ducky", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 28.82, ["Neon|Fly|Ride"] = 242.12, ["Mega"] = 13.11, ["Mega|Fly"] = 114.19, ["Mega|Ride"] = 56.11, ["Mega|Fly|Ride"] = 212.26}},
    ["rbxassetid://9664487060"] = {name = "Ant", prices = {["default"] = 2.1, ["Fly"] = 15.12, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Ride"] = 13.11, ["Neon|Fly|Ride"] = 40.69, ["Mega"] = 8.56, ["Mega|Fly"] = 33.01, ["Mega|Ride"] = 21.72, ["Mega|Fly|Ride"] = 46.18}},
    ["rbxassetid://3293758505"] = {name = "Otter", prices = {["default"] = 2.1, ["Fly"] = 14.78, ["Ride"] = 13.7, ["Fly|Ride"] = 42.6, ["Neon"] = 2.63, ["Neon|Fly"] = 30.19, ["Neon|Ride"] = 19.21, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 42.69, ["Mega|Fly"] = 70.88, ["Mega|Ride"] = 51.19, ["Mega|Fly|Ride"] = 87.94}},
    ["rbxassetid://79698905581979"] = {name = "Ms. Muffet", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Mega"] = 13.13, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 213.32}},
    ["rbxassetid://13620861015"] = {name = "Flying Fish", prices = {["default"] = 2.1, ["Fly"] = 32.01, ["Ride"] = 26.4, ["Fly|Ride"] = 77.27, ["Neon"] = 5.25, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 36.33, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 41.52, ["Mega|Fly|Ride"] = 93.64}},
    ["rbxassetid://100439668574210"] = {name = "Jiggly Jerboa", prices = {["default"] = 2.1, ["Neon"] = 2.52, ["Neon|Ride"] = 142.95, ["Mega"] = 15.48, ["Mega|Ride"] = 128}},
    ["rbxassetid://14815828879"] = {name = "Ghost", prices = {["default"] = 2.1, ["Fly"] = 42, ["Ride"] = 15.63, ["Fly|Ride"] = 53.34, ["Neon"] = 5.24, ["Neon|Fly"] = 37.96, ["Neon|Ride"] = 20.98, ["Neon|Fly|Ride"] = 66.85, ["Mega"] = 59.95, ["Mega|Fly"] = 85.32, ["Mega|Ride"] = 70.71, ["Mega|Fly|Ride"] = 113.7}},
    ["rbxassetid://140565380261180"] = {name = "Galapagos Sea Lion", prices = {["default"] = 2.1, ["Neon"] = 2.1, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 307.88, ["Mega"] = 14.44, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 78.75}},
    ["rbxassetid://14146188240"] = {name = "Bluebottle Fly", prices = {["default"] = 2.1, ["Ride"] = 140.44, ["Fly|Ride"] = 283.76, ["Neon"] = 17.32, ["Mega"] = 131.25, ["Mega|Fly"] = 393.75, ["Mega|Ride"] = 170.66, ["Mega|Fly|Ride"] = 416.73}},
    ["rbxassetid://15930540035"] = {name = "Sandfish", prices = {["default"] = 2.1, ["Ride"] = 56.41, ["Neon"] = 28.39}},
    ["rbxassetid://74774507671765"] = {name = "Island Tarsier", prices = {["default"] = 2.1, ["Neon"] = 3.94, ["Neon|Fly"] = 53.34, ["Neon|Ride"] = 32.79, ["Mega"] = 23.63, ["Mega|Ride"] = 45.93, ["Mega|Fly|Ride"] = 196.87}},
    ["rbxassetid://9678196095"] = {name = "Mouse", prices = {["default"] = 2.1, ["Fly"] = 29.99, ["Ride"] = 15.74, ["Fly|Ride"] = 26.25, ["Neon"] = 2.1, ["Neon|Fly"] = 30.19, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 44.63, ["Mega"] = 8.56, ["Mega|Fly"] = 52.47, ["Mega|Ride"] = 17.07, ["Mega|Fly|Ride"] = 46.4}},
    ["rbxassetid://100695038890951"] = {name = "Basic Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13104111122"] = {name = "Piranha", prices = {["default"] = 2.63, ["Fly"] = 72.19, ["Ride"] = 217.88, ["Neon"] = 49.86, ["Neon|Ride"] = 57.62}},
    ["rbxassetid://110856597065248"] = {name = "Bakeneko", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 34.09, ["Fly|Ride"] = 78.73, ["Neon"] = 6.57, ["Neon|Ride"] = 28.88, ["Mega"] = 26.24, ["Mega|Ride"] = 56.38, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://128979941112615"] = {name = "Dirty Ducky", prices = {["default"] = 6.5, ["Ride"] = 59.07, ["Neon"] = 11.71, ["Mega"] = 78.49, ["Mega|Ride"] = 233.63}},
    ["rbxassetid://12479656052"] = {name = "Maleo Bird", prices = {["default"] = 2.1, ["Fly"] = 30.19, ["Ride"] = 20.25, ["Fly|Ride"] = 194.15, ["Neon"] = 17.4, ["Neon|Ride"] = 90.57, ["Neon|Fly|Ride"] = 77.26, ["Mega"] = 42.69, ["Mega|Ride"] = 85.35, ["Mega|Fly|Ride"] = 426.64}},
    ["rbxassetid://3200646599"] = {name = "Cat", prices = {["default"] = 2.1, ["Fly"] = 17.31, ["Ride"] = 27.2, ["Fly|Ride"] = 43.32, ["Neon"] = 2.1, ["Neon|Ride"] = 13.12, ["Neon|Fly|Ride"] = 36.91, ["Mega"] = 15.73, ["Mega|Fly"] = 24.94, ["Mega|Ride"] = 20.98, ["Mega|Fly|Ride"] = 87.47}},
    ["rbxassetid://12479810452"] = {name = "Bali Starling", prices = {["default"] = 2.1, ["Ride"] = 27.57, ["Fly|Ride"] = 50.06, ["Neon"] = 17.07, ["Neon|Ride"] = 85.35, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 106.45, ["Mega|Ride"] = 70.88, ["Mega|Fly|Ride"] = 199.46}},
    ["rbxassetid://9982819219"] = {name = "Dugong", prices = {["default"] = 3.93, ["Fly|Ride"] = 154.23, ["Neon"] = 102.38, ["Neon|Ride"] = 58.09, ["Neon|Fly|Ride"] = 108.41, ["Mega"] = 273.68, ["Mega|Ride"] = 298.7, ["Mega|Fly|Ride"] = 705.48}},
    ["rbxassetid://3181727229"] = {name = "Buffalo", prices = {["default"] = 2.1, ["Fly"] = 45.87, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Fly"] = 36.9, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 42, ["Mega|Ride"] = 31.48, ["Mega|Fly|Ride"] = 101.14}},
    ["rbxassetid://99694153348188"] = {name = "Urchin", prices = {["default"] = 2.63, ["Ride"] = 31.5, ["Neon"] = 6.57, ["Neon|Ride"] = 65.63, ["Mega"] = 55.13, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 307.88}},
    ["rbxassetid://84089584046947"] = {name = "Blue Butterfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Fly|Ride"] = 131.25, ["Neon"] = 3.93, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 310.37, ["Mega"] = 26.13, ["Mega|Ride"] = 52.01, ["Mega|Fly|Ride"] = 162.75}},
    ["rbxassetid://124485808787576"] = {name = "Tegu", prices = {["default"] = 2.1, ["Fly"] = 57.61, ["Ride"] = 20.25, ["Neon"] = 2.1, ["Neon|Fly"] = 40.69, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 3150, ["Mega"] = 12.89, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 142.94}},
    ["rbxassetid://8938703774"] = {name = "Bullfrog", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 17.09, ["Fly|Ride"] = 59.07, ["Neon"] = 13.13, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 84.27, ["Mega"] = 108.93, ["Mega|Fly"] = 75.74, ["Mega|Ride"] = 140.44}},
    ["rbxassetid://102746202827395"] = {name = "Hopbop", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Mega"] = 36.75, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 192}},
    ["rbxassetid://6498255997"] = {name = "Stingray", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 15.75, ["Fly|Ride"] = 51.19, ["Neon"] = 4.19, ["Neon|Fly"] = 71.55, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 89.21, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://13104106555"] = {name = "Mosquito", prices = {["default"] = 2.5, ["Ride"] = 48.57, ["Mega"] = 195.2, ["Mega|Ride"] = 370.11, ["Mega|Fly|Ride"] = 1173.24}},
    ["rbxassetid://5721843483"] = {name = "Ground Sloth", prices = {["default"] = 2.1, ["Ride"] = 17.07, ["Fly|Ride"] = 711.33, ["Neon"] = 9.19, ["Neon|Fly"] = 142.95, ["Neon|Ride"] = 22.92, ["Neon|Fly|Ride"] = 61.69, ["Mega"] = 137.23, ["Mega|Ride"] = 146.66, ["Mega|Fly|Ride"] = 161.44}},
    ["rbxassetid://4506925908"] = {name = "Robin", prices = {["default"] = 2.1, ["Fly"] = 24.94, ["Ride"] = 39.38, ["Neon"] = 210, ["Neon|Fly"] = 29.39, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 105, ["Mega"] = 143.38, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 194.25}},
    ["rbxassetid://10382786163"] = {name = "Sado Mole", prices = {["default"] = 3.92, ["Ride"] = 65.56, ["Neon"] = 39.37, ["Mega|Ride"] = 497.04}},
    ["rbxassetid://14471275373"] = {name = "Ash Zebra", prices = {["default"] = 91.88, ["Mega|Fly|Ride"] = 567}},
    ["rbxassetid://15923574361"] = {name = "Armadillo", prices = {["default"] = 27.75, ["Neon"] = 52.45, ["Neon|Ride"] = 131.25, ["Mega"] = 284.79, ["Mega|Ride"] = 283.74}},
    ["rbxassetid://15921927876"] = {name = "Coyote", prices = {["default"] = 5.25, ["Ride"] = 52.8, ["Neon"] = 68.25, ["Neon|Ride"] = 87.55, ["Mega|Ride"] = 511.96, ["Mega|Fly|Ride"] = 568.61}},
    ["rbxassetid://74353184935672"] = {name = "Sheepdog Ducky", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Neon"] = 3.93, ["Neon|Ride"] = 37.34, ["Mega"] = 14.44, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 284.79}},
    ["rbxassetid://4748889845"] = {name = "Easter 2020 Egg", prices = {["default"] = 55.28}},
    ["rbxassetid://4752655872"] = {name = "Chick", prices = {["default"] = 8.21, ["Fly"] = 72.19, ["Ride"] = 25.33, ["Fly|Ride"] = 49.69, ["Neon"] = 61.77, ["Neon|Fly"] = 73.5, ["Neon|Ride"] = 52.56, ["Neon|Fly|Ride"] = 95.59, ["Mega"] = 358.38, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 246.47}},
    ["rbxassetid://17174085645"] = {name = "Garden Snake", prices = {["default"] = 2.1, ["Fly"] = 70.81, ["Ride"] = 15.74, ["Fly|Ride"] = 50.76, ["Neon"] = 3.92, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 39.38, ["Mega|Ride"] = 39.38, ["Mega|Fly|Ride"] = 263.82}},
    ["rbxassetid://17661844380"] = {name = "Show Pony", prices = {["default"] = 2.1, ["Neon"] = 5.25, ["Neon|Ride"] = 27.54, ["Mega"] = 32.82, ["Mega|Ride"] = 53.23, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://8077196440"] = {name = "Walrus", prices = {["default"] = 2.1, ["Fly"] = 45.94, ["Ride"] = 28.81, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 71.48, ["Mega|Ride"] = 154.52, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13104118499"] = {name = "Liger", prices = {["default"] = 3.91, ["Neon"] = 45.88, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 257.92, ["Mega|Ride"] = 356.25, ["Mega|Fly|Ride"] = 390.48}},
    ["rbxassetid://120937667166493"] = {name = "Aye Aye", prices = {["default"] = 2.63, ["Ride"] = 31.14, ["Neon"] = 2.5, ["Neon|Ride"] = 43.6, ["Mega"] = 13.13, ["Mega|Fly"] = 118.13, ["Mega|Ride"] = 34.12, ["Mega|Fly|Ride"] = 132.56}},
    ["rbxassetid://3199974297"] = {name = "Cracked Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15348350458"] = {name = "Beluga Whale", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 18.38, ["Fly|Ride"] = 5250, ["Neon"] = 3.92, ["Neon|Ride"] = 27.27, ["Neon|Fly|Ride"] = 52.45, ["Mega"] = 31.49, ["Mega|Ride"] = 140.8, ["Mega|Fly|Ride"] = 110.25}},
    ["rbxassetid://7126719464"] = {name = "Wolpertinger", prices = {["default"] = 2.1, ["Ride"] = 14.44, ["Fly|Ride"] = 42, ["Neon"] = 6.57, ["Neon|Fly"] = 34.61, ["Neon|Ride"] = 18.38, ["Neon|Fly|Ride"] = 83.21, ["Mega"] = 65.63, ["Mega|Ride"] = 72.19, ["Mega|Fly|Ride"] = 154.52}},
    ["rbxassetid://125112456358906"] = {name = "Frankenfeline", prices = {["default"] = 2.1, ["Fly"] = 95.82, ["Ride"] = 70.81, ["Neon"] = 3.15, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 17.07, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 93.19}},
    ["rbxassetid://80556114592490"] = {name = "Japanese Snow Fairy", prices = {["default"] = 2.63, ["Neon"] = 3.92, ["Neon|Fly"] = 13.79, ["Neon|Ride"] = 71.48, ["Neon|Fly|Ride"] = 159701.3, ["Mega"] = 13.84, ["Mega|Fly"] = 105, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 123.44}},
    ["rbxassetid://124671555129102"] = {name = "Ratatoskr", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 17.09, ["Neon"] = 2.63, ["Neon|Fly"] = 45.94, ["Neon|Ride"] = 23.48, ["Neon|Fly|Ride"] = 60.38, ["Mega"] = 18.38, ["Mega|Ride"] = 36.75, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://116184296449988"] = {name = "Pinkypillar", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Neon|Ride"] = 19.69, ["Mega"] = 20.69, ["Mega|Ride"] = 255.98}},
    ["rbxassetid://74353532164157"] = {name = "Red Panda Ducky", prices = {["default"] = 2.63, ["Ride"] = 44.63, ["Neon"] = 3.93, ["Neon|Fly"] = 57.62, ["Neon|Ride"] = 92.81, ["Neon|Fly|Ride"] = 420, ["Mega"] = 20.98, ["Mega|Ride"] = 93.4}},
    ["rbxassetid://4708551264"] = {name = "Bandicoot", prices = {["default"] = 2.1, ["Fly"] = 18.38, ["Neon"] = 3.81, ["Neon|Ride"] = 17.05, ["Neon|Fly|Ride"] = 57.28, ["Mega"] = 40.69, ["Mega|Ride"] = 43.32, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://12480314681"] = {name = "Malaysian Tapir", prices = {["default"] = 12.44, ["Ride"] = 105, ["Neon"] = 114.68, ["Mega"] = 389.17, ["Mega|Ride"] = 454.13, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://17482380743"] = {name = "Classic Teapot", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Fly|Ride"] = 196.88, ["Neon"] = 49.08, ["Mega"] = 305.82, ["Mega|Ride"] = 337.98, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://14146142724"] = {name = "Mongoose", prices = {["default"] = 3.13, ["Ride"] = 31.14, ["Fly|Ride"] = 422.04, ["Neon"] = 26.24, ["Neon|Ride"] = 84.28, ["Mega"] = 138.87, ["Mega|Ride"] = 247.46, ["Mega|Fly|Ride"] = 207.79}},
    ["rbxassetid://3181727351"] = {name = "Dog", prices = {["default"] = 2.1, ["Fly"] = 14.44, ["Ride"] = 14.44, ["Fly|Ride"] = 77.27, ["Neon"] = 2.1, ["Neon|Fly"] = 21.31, ["Neon|Ride"] = 12.17, ["Neon|Fly|Ride"] = 19.69, ["Mega"] = 10.5, ["Mega|Fly"] = 22.32, ["Mega|Ride"] = 19.21, ["Mega|Fly|Ride"] = 45.94}},
    ["rbxassetid://14267322852"] = {name = "Angelfish", prices = {["default"] = 2.5, ["Neon"] = 5.25, ["Neon|Fly"] = 142.95, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 78.75, ["Mega|Ride"] = 157.86}},
    ["rbxassetid://110130591707207"] = {name = "California Condor", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Neon"] = 2.1, ["Neon|Fly"] = 31.15, ["Neon|Fly|Ride"] = 78.9, ["Mega"] = 13.12, ["Mega|Ride"] = 45.77, ["Mega|Fly|Ride"] = 201.48}},
    ["rbxassetid://123567499475377"] = {name = "Forest Sprite", prices = {["default"] = 2.1, ["Ride"] = 55.47, ["Neon"] = 2.63, ["Neon|Fly"] = 42, ["Mega"] = 15.75}},
    ["rbxassetid://8663441035"] = {name = "Lunar White Tiger", prices = {["default"] = 2.1, ["Ride"] = 18.9, ["Fly|Ride"] = 42.68, ["Neon"] = 9.28, ["Neon|Fly"] = 76.9, ["Neon|Ride"] = 25.66, ["Neon|Fly|Ride"] = 615.74, ["Mega"] = 106.76, ["Mega|Ride"] = 169.32, ["Mega|Fly|Ride"] = 215.78}},
    ["rbxassetid://16000498338"] = {name = "Groundhog", prices = {["default"] = 155.76, ["Fly"] = 284.75, ["Ride"] = 249.38, ["Fly|Ride"] = 301.88, ["Neon"] = 746.7, ["Neon|Ride"] = 896.03, ["Neon|Fly|Ride"] = 922.44, ["Mega"] = 8532.55, ["Mega|Fly|Ride"] = 3209.11}},
    ["rbxassetid://73268582142443"] = {name = "Kelp Raider", prices = {["default"] = 2.9, ["Neon"] = 10.5, ["Neon|Ride"] = 32.8, ["Mega"] = 91.88, ["Mega|Fly|Ride"] = 420.19}},
    ["rbxassetid://16369178617"] = {name = "Ornate Horned Frog", prices = {["default"] = 5.92, ["Fly"] = 103.68, ["Ride"] = 39.38, ["Neon"] = 19.19, ["Neon|Ride"] = 167.84, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 236.79, ["Mega|Ride"] = 699.57, ["Mega|Fly|Ride"] = 461.23}},
    ["rbxassetid://6245080170"] = {name = "Lunar Ox", prices = {["default"] = 2.1, ["Fly"] = 22.32, ["Ride"] = 14.85, ["Fly|Ride"] = 36.75, ["Neon"] = 4.67, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 23.05, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 57.59, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 140.44}},
    ["rbxassetid://92652981666929"] = {name = "Starmite", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 26.25, ["Fly|Ride"] = 123.72, ["Neon"] = 10.68, ["Neon|Fly"] = 42.69, ["Neon|Ride"] = 103.52, ["Mega"] = 153.57, ["Mega|Ride"] = 184.5}},
    ["rbxassetid://9482496753"] = {name = "King Penguin", prices = {["default"] = 10.68, ["Fly"] = 22.31, ["Ride"] = 15.74, ["Fly|Ride"] = 36.01, ["Neon"] = 35.44, ["Neon|Ride"] = 57.62, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 144.38, ["Mega|Ride"] = 142.94, ["Mega|Fly|Ride"] = 249.59}},
    ["rbxassetid://10489161125"] = {name = "Tanuki", prices = {["default"] = 2.63, ["Ride"] = 25.6, ["Fly|Ride"] = 246.75, ["Neon"] = 63, ["Neon|Ride"] = 137.45, ["Neon|Fly|Ride"] = 633.56, ["Mega"] = 264.52, ["Mega|Ride"] = 347.72, ["Mega|Fly|Ride"] = 485.63}},
    ["rbxassetid://7126720060"] = {name = "Wyvern", prices = {["default"] = 3.91, ["Fly"] = 15.74, ["Ride"] = 14.44, ["Fly|Ride"] = 35.44, ["Neon"] = 19.69, ["Neon|Fly"] = 39.34, ["Neon|Ride"] = 25.99, ["Neon|Fly|Ride"] = 62.28, ["Mega"] = 233.63, ["Mega|Ride"] = 418.78, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://4506925800"] = {name = "Swan", prices = {["default"] = 68.13, ["Fly"] = 102.39, ["Ride"] = 91.88, ["Fly|Ride"] = 135.69, ["Neon"] = 405.96, ["Neon|Fly"] = 394.42, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 393.75, ["Mega|Fly|Ride"] = 1328.09}},
    ["rbxassetid://13621428133"] = {name = "Tortuga de la Isla", prices = {["default"] = 194.25, ["Fly"] = 385.06, ["Ride"] = 210, ["Fly|Ride"] = 249.62, ["Neon|Ride"] = 832.04, ["Neon|Fly|Ride"] = 844.04, ["Mega"] = 10665.67, ["Mega|Fly|Ride"] = 3668.44}},
    ["rbxassetid://6684832189"] = {name = "Lamb", prices = {["default"] = 63.97, ["Fly"] = 84, ["Ride"] = 74.95, ["Fly|Ride"] = 105, ["Neon|Ride"] = 284.83, ["Neon|Fly|Ride"] = 363.01, ["Mega|Fly|Ride"] = 1115.63}},
    ["rbxassetid://122365328950491"] = {name = "Blossom Snake", prices = {["default"] = 8.52, ["Ride"] = 24.94, ["Fly|Ride"] = 153.51, ["Neon"] = 42, ["Neon|Ride"] = 57.68, ["Mega"] = 128.19, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 352.42}},
    ["rbxassetid://14360919997"] = {name = "Toasty Red Panda", prices = {["default"] = 11.48, ["Ride"] = 22.31, ["Fly|Ride"] = 39.38, ["Neon"] = 61.69, ["Neon|Ride"] = 101.35, ["Neon|Fly|Ride"] = 185.6, ["Mega"] = 273, ["Mega|Ride"] = 309.83, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://3181727278"] = {name = "Rabbit", prices = {["default"] = 2.1, ["Fly"] = 31.49, ["Ride"] = 17.07, ["Neon"] = 3.84, ["Neon|Ride"] = 23.04, ["Neon|Fly|Ride"] = 57.61, ["Mega"] = 99.8, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 103.8, ["Mega|Fly|Ride"] = 153.57}},
    ["rbxassetid://14782579567"] = {name = "Nightmare Owl", prices = {["default"] = 3.91, ["Fly"] = 26.25, ["Ride"] = 27.57, ["Fly|Ride"] = 307.94, ["Neon"] = 59.06, ["Neon|Ride"] = 89.18, ["Neon|Fly|Ride"] = 138.37, ["Mega"] = 284.79, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 268.78}},
    ["rbxassetid://6498256342"] = {name = "Narwhal", prices = {["default"] = 2.1, ["Fly"] = 28.81, ["Ride"] = 15.75, ["Fly|Ride"] = 42.68, ["Neon"] = 12.81, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 113.07, ["Mega"] = 124.69, ["Mega|Ride"] = 145.06, ["Mega|Fly|Ride"] = 177.07}},
    ["rbxassetid://9227407648"] = {name = "Ibex", prices = {["default"] = 3.93, ["Ride"] = 28.87, ["Fly|Ride"] = 328.13, ["Neon"] = 26.25, ["Neon|Ride"] = 73.82, ["Mega"] = 132.26, ["Mega|Ride"] = 164.46}},
    ["rbxassetid://16440727263"] = {name = "Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 27.68, ["Ride"] = 15.74, ["Neon"] = 2.1, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 71.35, ["Mega"] = 11.38, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 81.03}},
    ["rbxassetid://10318106327"] = {name = "Yellow Butterfly", prices = {["default"] = 3.56, ["Fly"] = 28.81, ["Ride"] = 18.38, ["Fly|Ride"] = 50.14, ["Neon"] = 12.74, ["Neon|Fly"] = 71.48, ["Neon|Ride"] = 34.72, ["Neon|Fly|Ride"] = 55.12, ["Mega"] = 103.69, ["Mega|Ride"] = 103.8, ["Mega|Fly|Ride"] = 157.86}},
    ["rbxassetid://13894169749"] = {name = "Black Kite", prices = {["default"] = 2.1, ["Fly"] = 31.95, ["Ride"] = 19.69, ["Fly|Ride"] = 53.07, ["Neon"] = 23.51, ["Neon|Fly"] = 69.21, ["Neon|Ride"] = 42.69, ["Neon|Fly|Ride"] = 569.57, ["Mega"] = 108.41, ["Mega|Fly|Ride"] = 271.69}},
    ["rbxassetid://4506925595"] = {name = "Polar Bear", prices = {["default"] = 102.26, ["Fly"] = 164.85, ["Ride"] = 131.25, ["Fly|Ride"] = 171.94, ["Neon"] = 504, ["Neon|Fly"] = 526.32, ["Neon|Ride"] = 432.87, ["Neon|Fly|Ride"] = 450.19, ["Mega|Fly|Ride"] = 1837.5}},
    ["rbxassetid://14639006189"] = {name = "Canada Goose", prices = {["default"] = 5.24, ["Ride"] = 49.59, ["Neon"] = 55.49, ["Neon|Ride"] = 108.42, ["Neon|Fly|Ride"] = 899.13, ["Mega"] = 286.13, ["Mega|Ride"] = 341.32}},
    ["rbxassetid://5721844402"] = {name = "Triceratops", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 20.76, ["Fly|Ride"] = 49.28, ["Neon"] = 25.62, ["Neon|Fly"] = 154.54, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 249.9, ["Mega|Ride"] = 245.33, ["Mega|Fly|Ride"] = 408.19}},
    ["rbxassetid://83805820117149"] = {name = "Golden Jaguar", prices = {["default"] = 18.41, ["Ride"] = 65.63, ["Fly|Ride"] = 154.54, ["Neon"] = 87.91, ["Neon|Ride"] = 99.73, ["Neon|Fly|Ride"] = 178.74, ["Mega"] = 490.64, ["Mega|Ride"] = 445.12, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://13936754497"] = {name = "Pinocchio", prices = {["default"] = 3.7}},
    ["rbxassetid://17059776562"] = {name = "Ankylosaurus", prices = {["default"] = 2.1, ["Ride"] = 34.15, ["Fly|Ride"] = 213.35, ["Neon"] = 4.29, ["Neon|Fly|Ride"] = 426.64, ["Mega"] = 139.47, ["Mega|Ride"] = 426.64, ["Mega|Fly|Ride"] = 494.82}},
    ["rbxassetid://3181727813"] = {name = "Horse", prices = {["default"] = 27.57, ["Fly"] = 32.82, ["Ride"] = 31.48, ["Fly|Ride"] = 59.93, ["Neon|Fly"] = 101818.18, ["Neon|Ride"] = 142.94, ["Neon|Fly|Ride"] = 187.11, ["Mega"] = 2133.14, ["Mega|Fly|Ride"] = 524.99}},
    ["rbxassetid://101098195340953"] = {name = "Mexican Wolf", prices = {["default"] = 2.1, ["Ride"] = 64.32, ["Neon"] = 2.63, ["Neon|Ride"] = 38.33, ["Neon|Fly|Ride"] = 215.63, ["Mega"] = 21, ["Mega|Fly"] = 154.52, ["Mega|Ride"] = 64.98, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://13894408663"] = {name = "Seagull", prices = {["default"] = 3.94, ["Ride"] = 39.35, ["Neon"] = 17.09, ["Neon|Fly|Ride"] = 191.94, ["Mega"] = 157.5, ["Mega|Fly"] = 385.13, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://6998403532"] = {name = "Sasquatch", prices = {["default"] = 2.63, ["Fly"] = 39.38, ["Ride"] = 26.25, ["Fly|Ride"] = 46.15, ["Neon"] = 23.08, ["Neon|Fly"] = 37.34, ["Neon|Ride"] = 31.5, ["Neon|Fly|Ride"] = 89.25, ["Mega"] = 104.74, ["Mega|Ride"] = 121.33, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://108348392849720"] = {name = "Water Opossum", prices = {["default"] = 2.1, ["Ride"] = 65.63, ["Neon"] = 3.89, ["Neon|Ride"] = 27.72, ["Mega"] = 25.66, ["Mega|Ride"] = 61.9, ["Mega|Fly|Ride"] = 232.32}},
    ["rbxassetid://11758575705"] = {name = "Moon Rabbit", prices = {["default"] = 28.87, ["Fly"] = 154.5, ["Ride"] = 142.92, ["Neon"] = 184.94, ["Neon|Ride"] = 223.13, ["Neon|Fly|Ride"] = 360.94, ["Mega"] = 710.79, ["Mega|Ride"] = 769.13, ["Mega|Fly|Ride"] = 813.75}},
    ["rbxassetid://15922874831"] = {name = "Roadrunner", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 19.2, ["Fly|Ride"] = 170.63, ["Neon"] = 139.75, ["Neon|Ride"] = 48.45, ["Mega"] = 190.11, ["Mega|Ride"] = 263.44, ["Mega|Fly|Ride"] = 356.25}},
    ["rbxassetid://6060988175"] = {name = "Snowman", prices = {["default"] = 6.48, ["Fly"] = 92.11, ["Ride"] = 23.07, ["Fly|Ride"] = 69.57, ["Neon"] = 23.61, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 40.66, ["Neon|Fly|Ride"] = 77.26, ["Mega"] = 274.73, ["Mega|Ride"] = 266.46, ["Mega|Fly|Ride"] = 264.52}},
    ["rbxassetid://12720029414"] = {name = "Wood Pigeon", prices = {["default"] = 53.82, ["Fly"] = 433.13, ["Ride"] = 105, ["Fly|Ride"] = 179.22, ["Neon"] = 298.69, ["Mega|Ride"] = 1753.5, ["Mega|Fly|Ride"] = 1677.42}},
    ["rbxassetid://136340738568203"] = {name = "Mr Whiskerpips", prices = {["default"] = 14.36, ["Ride"] = 32.48, ["Fly|Ride"] = 89.18, ["Neon"] = 64.99, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 305.23, ["Mega|Ride"] = 353.07, ["Mega|Fly|Ride"] = 310.28}},
    ["rbxassetid://127204329704553"] = {name = "German Shepherd", prices = {["default"] = 65.63, ["Ride"] = 88.86, ["Fly|Ride"] = 215.66, ["Neon"] = 254.63, ["Neon|Ride"] = 271.35, ["Neon|Fly|Ride"] = 354.38, ["Mega"] = 1998.23, ["Mega|Ride"] = 816.89, ["Mega|Fly|Ride"] = 865.49}},
    ["rbxassetid://99868640713300"] = {name = "Puptune", prices = {["default"] = 20.94, ["Ride"] = 39.35, ["Fly|Ride"] = 119.44, ["Neon"] = 78.75, ["Neon|Fly"] = 249.38, ["Neon|Ride"] = 96.01, ["Neon|Fly|Ride"] = 174.57, ["Mega"] = 300.79, ["Mega|Ride"] = 236.25, ["Mega|Fly|Ride"] = 384.99}},
    ["rbxassetid://9993276067"] = {name = "2022 Uplift Butterfly", prices = {["default"] = 7.88, ["Ride"] = 105, ["Fly|Ride"] = 105, ["Neon"] = 114.15, ["Neon|Ride"] = 270.96, ["Neon|Fly|Ride"] = 383.98, ["Mega|Ride"] = 1066.58, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://136574776317301"] = {name = "Sweetheart Rat", prices = {["default"] = 21, ["Ride"] = 64.95, ["Neon"] = 72.19, ["Neon|Ride"] = 77.44, ["Neon|Fly|Ride"] = 524.93, ["Mega"] = 281.46, ["Mega|Ride"] = 258.57, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://17649489402"] = {name = "Cow Calf", prices = {["default"] = 7.51, ["Ride"] = 43.32, ["Neon"] = 59.93, ["Neon|Ride"] = 103.69, ["Neon|Fly|Ride"] = 284.79, ["Mega"] = 222.29, ["Mega|Ride"] = 254.92, ["Mega|Fly|Ride"] = 381.72}},
    ["rbxassetid://77869404304609"] = {name = "Budgie Witch", prices = {["default"] = 2.1, ["Fly"] = 5403.66, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 2.1, ["Neon|Ride"] = 32.82, ["Mega"] = 14.44, ["Mega|Ride"] = 61.88, ["Mega|Fly|Ride"] = 711.42}},
    ["rbxassetid://111676861947081"] = {name = "The Black Dog", prices = {["default"] = 3.83, ["Ride"] = 23.05, ["Neon"] = 8.58, ["Neon|Fly"] = 106.68, ["Neon|Ride"] = 59.75, ["Neon|Fly|Ride"] = 114.14, ["Mega"] = 91.72, ["Mega|Ride"] = 268.9, ["Mega|Fly|Ride"] = 307.88}},
    ["rbxassetid://13104122472"] = {name = "Borhyaena Gigantica", prices = {["default"] = 4.29, ["Neon"] = 23.63, ["Neon|Ride"] = 305.84, ["Neon|Fly|Ride"] = 199.46, ["Mega"] = 213.32, ["Mega|Ride"] = 284.79, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://105232492496005"] = {name = "Firefighter Gibbon", prices = {["default"] = 7.87, ["Ride"] = 142.92, ["Neon"] = 18.38, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 123.38, ["Mega|Ride"] = 154.52, ["Mega|Fly|Ride"] = 512.54}},
    ["rbxassetid://3409443514"] = {name = "Elephant", prices = {["default"] = 528.94, ["Ride"] = 564.38, ["Fly|Ride"] = 563.07, ["Neon|Ride"] = 1538.42, ["Neon|Fly|Ride"] = 1470, ["Mega|Fly|Ride"] = 5249.99}},
    ["rbxassetid://10137833682"] = {name = "Brown-Chested Pheasant", prices = {["default"] = 7.87, ["Fly"] = 57.22, ["Ride"] = 21, ["Fly|Ride"] = 42.69, ["Neon"] = 30.96, ["Neon|Ride"] = 118.78, ["Mega"] = 108.41, ["Mega|Ride"] = 284.91}},
    ["rbxassetid://12490691849"] = {name = "Gecko", prices = {["default"] = 6.45, ["Fly"] = 70.88, ["Ride"] = 28.35, ["Fly|Ride"] = 132.29, ["Neon"] = 50.79, ["Neon|Fly"] = 315, ["Neon|Ride"] = 80.91, ["Mega"] = 284.31, ["Mega|Ride"] = 221.03, ["Mega|Fly|Ride"] = 327.67}},
    ["rbxassetid://9913459163"] = {name = "Trapdoor Snail", prices = {["default"] = 2.1, ["Fly"] = 91.88, ["Ride"] = 23.23, ["Fly|Ride"] = 320.02, ["Neon"] = 18.54, ["Mega"] = 293.35, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://124413732651376"] = {name = "Gumball Caterpillar", prices = {["default"] = 2.1, ["Fly"] = 32.01, ["Ride"] = 23.63, ["Fly|Ride"] = 73.5, ["Neon"] = 7.8, ["Neon|Ride"] = 26.07, ["Neon|Fly|Ride"] = 105, ["Mega"] = 48.57, ["Mega|Ride"] = 89.81, ["Mega|Fly|Ride"] = 198.72}},
    ["rbxassetid://96107383056013"] = {name = "Gummy Guana", prices = {["default"] = 2.1, ["Ride"] = 19.15, ["Neon"] = 2.52, ["Neon|Ride"] = 40.57, ["Neon|Fly|Ride"] = 70.88, ["Mega"] = 26.25, ["Mega|Ride"] = 142.94, ["Mega|Fly|Ride"] = 114.65}},
    ["rbxassetid://3261465951"] = {name = "Blue Egg", prices = {["default"] = 1564.66}},
    ["rbxassetid://11245006051"] = {name = "Therapy Dog", prices = {["default"] = 3.94, ["Ride"] = 40.69, ["Neon"] = 52.5, ["Neon|Ride"] = 53.69, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 554.54, ["Mega|Ride"] = 769.09, ["Mega|Fly|Ride"] = 484.24}},
    ["rbxassetid://76323474173289"] = {name = "Kelp Crewmate", prices = {["default"] = 2.63, ["Neon"] = 7.22, ["Neon|Ride"] = 45.94, ["Mega"] = 36.75, ["Mega|Ride"] = 85.32, ["Mega|Fly|Ride"] = 353.73}},
    ["rbxassetid://14978701264"] = {name = "Scarecrow Horse", prices = {["default"] = 2.1, ["Fly"] = 42.67, ["Ride"] = 21, ["Fly|Ride"] = 424.96, ["Neon"] = 6.57, ["Neon|Fly"] = 42, ["Neon|Ride"] = 31.14, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 100.33, ["Mega|Ride"] = 140.44, ["Mega|Fly|Ride"] = 206.93}},
    ["rbxassetid://3409443801"] = {name = "Lion", prices = {["default"] = 462, ["Fly"] = 540.7, ["Ride"] = 452.19, ["Fly|Ride"] = 525, ["Neon|Ride"] = 1571.07, ["Neon|Fly|Ride"] = 1246.88, ["Mega|Fly|Ride"] = 7238.8}},
    ["rbxassetid://13979014954"] = {name = "Fossa", prices = {["default"] = 6.57, ["Fly"] = 196.88, ["Ride"] = 84.62, ["Neon"] = 32.59, ["Neon|Ride"] = 130.19, ["Mega"] = 211.87, ["Mega|Ride"] = 194.13, ["Mega|Fly|Ride"] = 481.99}},
    ["rbxassetid://137886461285917"] = {name = "Angus Cow", prices = {["default"] = 2.1, ["Neon"] = 3.31, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 92.26, ["Mega"] = 28.28, ["Mega|Fly"] = 189, ["Mega|Ride"] = 80.57, ["Mega|Fly|Ride"] = 168}},
    ["rbxassetid://128343324254978"] = {name = "Blue Cat", prices = {["default"] = 2.1, ["Ride"] = 28.81, ["Neon"] = 3.94, ["Neon|Ride"] = 66.14, ["Mega"] = 18.38, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 313.69}},
    ["rbxassetid://79274485636628"] = {name = "Indian Flying Fox", prices = {["default"] = 12.48, ["Fly"] = 61.87, ["Ride"] = 39.38, ["Fly|Ride"] = 105, ["Neon"] = 83.35, ["Neon|Ride"] = 110.95, ["Neon|Fly|Ride"] = 156.71, ["Mega"] = 282.19, ["Mega|Ride"] = 565.69, ["Mega|Fly|Ride"] = 278.85}},
    ["rbxassetid://96039704958671"] = {name = "Singularity Pisces", prices = {["default"] = 9.09, ["Neon"] = 61.69, ["Neon|Fly|Ride"] = 853.27, ["Mega"] = 236.25, ["Mega|Ride"] = 470.36, ["Mega|Fly|Ride"] = 1024.42}},
    ["rbxassetid://12489494348"] = {name = "Komodo Dragon", prices = {["default"] = 2.63, ["Neon"] = 106.45, ["Mega"] = 582.75, ["Mega|Fly|Ride"] = 922.44}},
    ["rbxassetid://14360919129"] = {name = "Flaming Zebra", prices = {["default"] = 21.93, ["Ride"] = 65.63, ["Fly|Ride"] = 230.67, ["Neon"] = 110.25, ["Neon|Ride"] = 92.12, ["Neon|Fly|Ride"] = 769.09, ["Mega"] = 569.57, ["Mega|Ride"] = 393.75, ["Mega|Fly|Ride"] = 639.19}},
    ["rbxassetid://108242367048842"] = {name = "Honey Badger", prices = {["default"] = 354.38, ["Ride"] = 341.25, ["Fly|Ride"] = 477.89, ["Neon"] = 1762.2, ["Neon|Ride"] = 1567.52, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 4805.97}},
    ["rbxassetid://11119262646"] = {name = "Evil Chickatrice", prices = {["default"] = 3.93, ["Fly"] = 39.35, ["Ride"] = 44.63, ["Fly|Ride"] = 236.25, ["Neon"] = 57.62, ["Neon|Ride"] = 94.5, ["Neon|Fly|Ride"] = 189.87, ["Mega"] = 213.32, ["Mega|Ride"] = 209.98, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://120631772928905"] = {name = "Subzero Scorpion", prices = {["default"] = 3.92, ["Ride"] = 28.88, ["Fly|Ride"] = 284.83, ["Neon|Ride"] = 196.88, ["Mega"] = 228.38, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://70394243440806"] = {name = "Ghostly Cat", prices = {["default"] = 9.63, ["Ride"] = 39.38, ["Fly|Ride"] = 230.67, ["Neon"] = 25.99, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 426.64, ["Mega"] = 157.49, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://108186720416551"] = {name = "Storm Condor", prices = {["default"] = 2.1, ["Ride"] = 31.5, ["Fly|Ride"] = 85.32, ["Neon"] = 6.29, ["Neon|Fly"] = 57.62, ["Neon|Ride"] = 30.19, ["Mega"] = 31.5, ["Mega|Fly"] = 108.41, ["Mega|Ride"] = 70.41, ["Mega|Fly|Ride"] = 307.88}},
    ["rbxassetid://11181152874"] = {name = "Mule", prices = {["default"] = 36.74, ["Ride"] = 57.47, ["Neon"] = 196.88, ["Neon|Ride"] = 299.85, ["Neon|Fly|Ride"] = 382.91, ["Mega"] = 2493.75, ["Mega|Ride"] = 1074.05, ["Mega|Fly|Ride"] = 891.62}},
    ["rbxassetid://94781392732758"] = {name = "Onza", prices = {["default"] = 2.63, ["Ride"] = 26.25, ["Neon"] = 8.07, ["Neon|Fly"] = 185.62, ["Neon|Ride"] = 36.28, ["Neon|Fly|Ride"] = 113.14, ["Mega"] = 52.5, ["Mega|Ride"] = 70.18, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://102763887893057"] = {name = "Cherub Chipmunk", prices = {["default"] = 2.1, ["Ride"] = 26.23, ["Neon"] = 3.89, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 146.46, ["Mega"] = 30.19, ["Mega|Ride"] = 76.8, ["Mega|Fly|Ride"] = 145.17}},
    ["rbxassetid://104845330408668"] = {name = "Icy Porcupine", prices = {["default"] = 2.1, ["Fly"] = 1519.88, ["Ride"] = 71.47, ["Fly|Ride"] = 262.5, ["Neon"] = 10.5, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 472.5, ["Mega"] = 112.09, ["Mega|Ride"] = 194.13, ["Mega|Fly|Ride"] = 323.18}},
    ["rbxassetid://12597275903"] = {name = "White Sand Dollar", prices = {["default"] = 71.48, ["Ride"] = 105, ["Fly|Ride"] = 149.36, ["Neon"] = 337.98, ["Neon|Fly"] = 426.69, ["Neon|Ride"] = 426.69, ["Neon|Fly|Ride"] = 672.67, ["Mega|Fly|Ride"] = 819}},
    ["rbxassetid://9901393350"] = {name = "Irish Water Spaniel", prices = {["default"] = 273.21, ["Ride"] = 347.67, ["Fly|Ride"] = 389.82, ["Neon"] = 1422.99, ["Neon|Ride"] = 1089.38, ["Neon|Fly|Ride"] = 1124.18, ["Mega"] = 12798.81, ["Mega|Fly|Ride"] = 6385.55}},
    ["rbxassetid://128640048014369"] = {name = "River Otter", prices = {["default"] = 4.6, ["Neon"] = 19.66, ["Mega"] = 97.13, ["Mega|Ride"] = 142.93, ["Mega|Fly|Ride"] = 421.31}},
    ["rbxassetid://138984599254588"] = {name = "Tree Sasquatch", prices = {["default"] = 2.63, ["Ride"] = 78.75, ["Neon"] = 6.41, ["Neon|Ride"] = 101, ["Mega"] = 57.75, ["Mega|Ride"] = 114.19, ["Mega|Fly|Ride"] = 274.32}},
    ["rbxassetid://15870220155"] = {name = "Vulture", prices = {["default"] = 3.94, ["Ride"] = 53.82, ["Fly|Ride"] = 52.5, ["Neon"] = 46.15, ["Mega"] = 288.1, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 307.88}},
    ["rbxassetid://7734902490"] = {name = "Halloween Black Mummy Cat", prices = {["default"] = 2.1, ["Ride"] = 30.19, ["Fly|Ride"] = 26.25, ["Neon"] = 6.57, ["Neon|Ride"] = 23.08, ["Neon|Fly|Ride"] = 71.51, ["Mega"] = 45.91, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 141.4}},
    ["rbxassetid://116677376014234"] = {name = "Sunflower Friend", prices = {["default"] = 2.63, ["Ride"] = 162.11, ["Neon"] = 9.19, ["Mega"] = 64.11, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://13186022212"] = {name = "Grinmoire", prices = {["default"] = 2.1, ["Fly"] = 57.33, ["Ride"] = 19.48, ["Fly|Ride"] = 45.94, ["Neon"] = 3.47, ["Neon|Ride"] = 28.87, ["Neon|Fly|Ride"] = 129.94, ["Mega"] = 31.49, ["Mega|Ride"] = 95.82, ["Mega|Fly|Ride"] = 174.57}},
    ["rbxassetid://11119263014"] = {name = "Chickatrice", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 18.36, ["Fly|Ride"] = 41.61, ["Neon"] = 15.15, ["Neon|Ride"] = 28.82, ["Neon|Fly|Ride"] = 94.49, ["Mega"] = 130.14, ["Mega|Ride"] = 149.33, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://13104110160"] = {name = "Blue Ringed Octopus", prices = {["default"] = 39.34, ["Fly"] = 70.88, ["Ride"] = 52.5, ["Fly|Ride"] = 196.88, ["Neon"] = 154.54, ["Neon|Ride"] = 200.68, ["Mega"] = 456.62, ["Mega|Ride"] = 404.25, ["Mega|Fly|Ride"] = 523.93}},
    ["rbxassetid://16088265753"] = {name = "Flaming Fox", prices = {["default"] = 61.88, ["Fly"] = 123.75, ["Ride"] = 77.88, ["Fly|Ride"] = 209.09, ["Neon"] = 426.69, ["Neon|Ride"] = 386.32, ["Mega"] = 1691.52, ["Mega|Ride"] = 1392.8, ["Mega|Fly|Ride"] = 1294.41}},
    ["rbxassetid://84105347355723"] = {name = "Gibbon", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Fly|Ride"] = 131.25, ["Neon"] = 3.93, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 228.38, ["Mega"] = 39.22, ["Mega|Ride"] = 92.82, ["Mega|Fly|Ride"] = 210}},
    ["rbxassetid://9543194411"] = {name = "Swordfish", prices = {["default"] = 2.1, ["Fly"] = 13.84, ["Ride"] = 13.13, ["Fly|Ride"] = 39.31, ["Neon"] = 3.82, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 41.99, ["Mega"] = 24.94, ["Mega|Fly"] = 157.5, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 124.69}},
    ["rbxassetid://11706157391"] = {name = "Steppe Lion", prices = {["default"] = 7.18, ["Ride"] = 45.94, ["Fly|Ride"] = 1312.5, ["Neon"] = 59.06, ["Neon|Ride"] = 426.69, ["Mega"] = 618.93, ["Mega|Ride"] = 502.37, ["Mega|Fly|Ride"] = 637.23}},
    ["rbxassetid://18119064023"] = {name = "Bald Eagle", prices = {["default"] = 276.74, ["Fly"] = 270.88, ["Ride"] = 292.83, ["Fly|Ride"] = 262.5, ["Neon|Ride"] = 1280.06, ["Neon|Fly|Ride"] = 1422.82, ["Mega"] = 6257.56, ["Mega|Fly|Ride"] = 5631.49}},
    ["rbxassetid://6060991172"] = {name = "Lynx", prices = {["default"] = 20.98, ["Fly"] = 209.9, ["Ride"] = 55.41, ["Fly|Ride"] = 142.95, ["Neon"] = 213.35, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 235.73, ["Mega|Ride"] = 899.13, ["Mega|Fly|Ride"] = 654.94}},
    ["rbxassetid://10614198346"] = {name = "Pomeranian", prices = {["default"] = 2.1, ["Ride"] = 23.42, ["Neon"] = 6.55, ["Neon|Ride"] = 30.76, ["Mega"] = 62.99, ["Mega|Ride"] = 87.84, ["Mega|Fly|Ride"] = 236.93}},
    ["rbxassetid://13663102008"] = {name = "Angler Fish", prices = {["default"] = 2.63, ["Fly"] = 213.3, ["Ride"] = 42, ["Neon"] = 109.88, ["Neon|Ride"] = 213.35, ["Mega"] = 238.88}},
    ["rbxassetid://5067925193"] = {name = "Toy Monkey", prices = {["default"] = 46.13, ["Fly"] = 260.26, ["Ride"] = 54.39, ["Fly|Ride"] = 55.12, ["Neon"] = 275.22, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 246.39, ["Mega"] = 2559.78, ["Mega|Ride"] = 2100, ["Mega|Fly|Ride"] = 831.94}},
    ["rbxassetid://15698960105"] = {name = "Kookaburra", prices = {["default"] = 68.25, ["Fly"] = 105, ["Ride"] = 64.24, ["Fly|Ride"] = 113.08, ["Neon"] = 426.69, ["Neon|Ride"] = 335.61, ["Neon|Fly|Ride"] = 262.5, ["Mega"] = 3129.32, ["Mega|Fly|Ride"] = 2100}},
    ["rbxassetid://14266900917"] = {name = "Ring-tailed Lemur", prices = {["default"] = 295.32, ["Fly"] = 507.7, ["Ride"] = 284.28, ["Fly|Ride"] = 566.44, ["Neon"] = 853.13, ["Neon|Ride"] = 1181.25, ["Neon|Fly|Ride"] = 958.13, ["Mega"] = 4977.69, ["Mega|Fly|Ride"] = 3845.4}},
    ["rbxassetid://10467419131"] = {name = "Leopard Cat", prices = {["default"] = 12.59, ["Ride"] = 7465.07, ["Fly|Ride"] = 65.58, ["Neon"] = 95.21, ["Neon|Ride"] = 143.32, ["Neon|Fly|Ride"] = 769.09, ["Mega"] = 364.88, ["Mega|Ride"] = 374.64, ["Mega|Fly|Ride"] = 546}},
    ["rbxassetid://6498256485"] = {name = "Crab", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.96, ["Fly|Ride"] = 62.29, ["Neon"] = 7.88, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 30, ["Neon|Fly|Ride"] = 74.82, ["Mega"] = 142.94, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 149.63}},
    ["rbxassetid://5721843587"] = {name = "Glyptodon", prices = {["default"] = 3.93, ["Fly"] = 36.37, ["Ride"] = 21.35, ["Fly|Ride"] = 38.58, ["Neon"] = 22.32, ["Neon|Ride"] = 36.28, ["Neon|Fly|Ride"] = 97.05, ["Mega"] = 167.21, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 230.99}},
    ["rbxassetid://13979141397"] = {name = "Giant Anteater", prices = {["default"] = 242.82, ["Ride"] = 307.81, ["Fly|Ride"] = 315, ["Neon"] = 1312.5, ["Neon|Ride"] = 1400.44, ["Neon|Fly|Ride"] = 1538.17, ["Mega|Fly|Ride"] = 5995.82}},
    ["rbxassetid://109730629255705"] = {name = "Ruddy Duck", prices = {["default"] = 2.1, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 118125, ["Mega"] = 78.75, ["Mega|Ride"] = 160}},
    ["rbxassetid://6498259006"] = {name = "Clownfish", prices = {["default"] = 3.93, ["Fly"] = 21.32, ["Ride"] = 14.44, ["Fly|Ride"] = 36.69, ["Neon"] = 36.28, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 173.76, ["Mega|Ride"] = 307.88, ["Mega|Fly|Ride"] = 205.26}},
    ["rbxassetid://11758569695"] = {name = "Amami Rabbit", prices = {["default"] = 17.07, ["Ride"] = 140.17, ["Fly|Ride"] = 426.69, ["Neon"] = 93.19, ["Neon|Fly|Ride"] = 498.75, ["Mega"] = 569.57, ["Mega|Ride"] = 468.35, ["Mega|Fly|Ride"] = 745.55}},
    ["rbxassetid://11505509482"] = {name = "Ice Wolf", prices = {["default"] = 65.54, ["Fly"] = 100.26, ["Ride"] = 91.88, ["Fly|Ride"] = 98.76, ["Neon|Ride"] = 461.31, ["Neon|Fly|Ride"] = 377.58, ["Mega|Fly|Ride"] = 1535.88}},
    ["rbxassetid://9994480266"] = {name = "Royal Palace Spaniel", prices = {["default"] = 20.97, ["Fly"] = 45.04, ["Ride"] = 26.23, ["Fly|Ride"] = 65.45, ["Neon"] = 124.57, ["Neon|Fly"] = 118.41, ["Neon|Ride"] = 111.57, ["Neon|Fly|Ride"] = 147.13, ["Mega"] = 875.44, ["Mega|Fly|Ride"] = 399.58}},
    ["rbxassetid://100897154120273"] = {name = "Clumpty", prices = {["default"] = 2.1, ["Ride"] = 57.61, ["Neon"] = 2.1, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 198.4, ["Mega"] = 17.07, ["Mega|Fly|Ride"] = 426.64}},
    ["rbxassetid://11108831285"] = {name = "Ocelot", prices = {["default"] = 2.1, ["Fly"] = 23.07, ["Ride"] = 19.69, ["Neon"] = 2.5, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 23.51, ["Neon|Fly|Ride"] = 66.42, ["Mega"] = 17.07, ["Mega|Ride"] = 35.88, ["Mega|Fly|Ride"] = 102.25}},
    ["rbxassetid://99323773370664"] = {name = "Dire Wolf", prices = {["default"] = 5.67, ["Ride"] = 41.51, ["Fly|Ride"] = 108.66, ["Neon"] = 15.74, ["Neon|Ride"] = 52.45, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 122.3, ["Mega|Fly"] = 307.88, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 229.69}},
    ["rbxassetid://17649307413"] = {name = "Mini Pig", prices = {["default"] = 1706.25, ["Ride"] = 1627.6, ["Fly|Ride"] = 1758.75, ["Neon"] = 6826.86, ["Neon|Fly|Ride"] = 4057.06, ["Mega"] = 18344.96, ["Mega|Fly|Ride"] = 13636.88}},
    ["rbxassetid://12720029753"] = {name = "Border Collie", prices = {["default"] = 449.95, ["Fly"] = 595.91, ["Ride"] = 486.94, ["Fly|Ride"] = 512.1, ["Neon|Ride"] = 1312.5, ["Neon|Fly|Ride"] = 1886.68, ["Mega"] = 13836.47, ["Mega|Fly|Ride"] = 7087.5}},
    ["rbxassetid://4440866760"] = {name = "Pig", prices = {["default"] = 322.9, ["Fly"] = 447.92, ["Ride"] = 355.82, ["Fly|Ride"] = 420, ["Neon"] = 740.31, ["Neon|Ride"] = 721.88, ["Neon|Fly|Ride"] = 796.83, ["Mega|Fly|Ride"] = 2611.87}},
    ["rbxassetid://4506925854"] = {name = "Arctic Fox", prices = {["default"] = 248.07, ["Fly"] = 356.99, ["Ride"] = 298.94, ["Fly|Ride"] = 391.2, ["Neon"] = 656.25, ["Neon|Fly"] = 3075.69, ["Neon|Ride"] = 815.92, ["Neon|Fly|Ride"] = 679.88, ["Mega|Fly|Ride"] = 2674.77}},
    ["rbxassetid://11758575618"] = {name = "Black Moon Bear", prices = {["default"] = 2.1, ["Ride"] = 17.28, ["Fly|Ride"] = 66.94, ["Neon"] = 7.87, ["Neon|Fly"] = 154.54, ["Neon|Ride"] = 40.37, ["Neon|Fly|Ride"] = 68.29, ["Mega"] = 53.34, ["Mega|Ride"] = 72.65, ["Mega|Fly|Ride"] = 155.73}},
    ["rbxassetid://15547272520"] = {name = "Christmas Pudding Pup", prices = {["default"] = 159.54, ["Fly"] = 398.86, ["Ride"] = 164.3, ["Fly|Ride"] = 255.94, ["Neon"] = 1064.58, ["Neon|Ride"] = 636.3, ["Neon|Fly|Ride"] = 624.75, ["Mega"] = 3133.98, ["Mega|Ride"] = 4692.91, ["Mega|Fly|Ride"] = 2401.88}},
    ["rbxassetid://78519945248690"] = {name = "Zombie Chick", prices = {["default"] = 2.63, ["Fly"] = 183.75, ["Neon"] = 6.55, ["Neon|Ride"] = 41.62, ["Neon|Fly|Ride"] = 154.52, ["Mega"] = 49.83, ["Mega|Ride"] = 91.8, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://10357178561"] = {name = "Ibis", prices = {["default"] = 2.1, ["Fly"] = 20.28, ["Ride"] = 18.38, ["Fly|Ride"] = 49.08, ["Neon"] = 6.3, ["Neon|Ride"] = 49.08, ["Neon|Fly|Ride"] = 687.26, ["Mega"] = 142.94, ["Mega|Fly"] = 144, ["Mega|Ride"] = 136.55, ["Mega|Fly|Ride"] = 144.38}},
    ["rbxassetid://96759122303055"] = {name = "Clubtail Dragonfly", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Neon"] = 3.02, ["Neon|Fly|Ride"] = 114.14, ["Mega"] = 26.22, ["Mega|Ride"] = 128.63, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://12778628897"] = {name = "Karate Gorilla", prices = {["default"] = 40.62, ["Ride"] = 65.58, ["Fly|Ride"] = 210, ["Neon"] = 215.66, ["Neon|Ride"] = 420, ["Mega"] = 461.23, ["Mega|Ride"] = 775.41, ["Mega|Fly|Ride"] = 721.88}},
    ["rbxassetid://13104121371"] = {name = "Poison Dart Frog", prices = {["default"] = 2.63, ["Fly"] = 65.6, ["Ride"] = 26.25, ["Neon"] = 27.57, ["Neon|Fly|Ride"] = 185.6, ["Mega"] = 104.54, ["Mega|Ride"] = 206.93}},
    ["rbxassetid://71881209536633"] = {name = "Humbug", prices = {["default"] = 2.1, ["Ride"] = 53.82, ["Neon"] = 3.29, ["Neon|Ride"] = 31.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 17.05, ["Mega|Ride"] = 142.94, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://11109314958"] = {name = "Ghost Wolf", prices = {["default"] = 2.1, ["Fly"] = 32.82, ["Ride"] = 20.36, ["Fly|Ride"] = 50.13, ["Neon"] = 10.5, ["Neon|Fly"] = 31.15, ["Neon|Ride"] = 27.57, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 48.57, ["Mega|Fly"] = 105, ["Mega|Ride"] = 110.25, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://16088267136"] = {name = "Wildfire Hawk", prices = {["default"] = 6.93, ["Fly"] = 42.75, ["Ride"] = 21.35, ["Fly|Ride"] = 55.26, ["Neon"] = 26.8, ["Neon|Ride"] = 32.82, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 236.52, ["Mega|Ride"] = 412.78, ["Mega|Fly|Ride"] = 1019.82}},
    ["rbxassetid://16898328648"] = {name = "Preppy Capuchin Monkey", prices = {["default"] = 7.86, ["Ride"] = 52.39, ["Neon"] = 113.54, ["Mega"] = 392.51, ["Mega|Ride"] = 569.57, ["Mega|Fly|Ride"] = 426.64}},
    ["rbxassetid://15921713413"] = {name = "Thorny Devil", prices = {["default"] = 2.84, ["Ride"] = 29.54, ["Neon"] = 42, ["Neon|Ride"] = 210, ["Neon|Fly|Ride"] = 691.84, ["Mega"] = 313.69, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 540.77}},
    ["rbxassetid://16441364976"] = {name = "Gold Mahi Mahi", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 19.69, ["Fly|Ride"] = 84, ["Neon"] = 3.29, ["Neon|Ride"] = 104.96, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 26.25, ["Mega|Fly"] = 142.94, ["Mega|Ride"] = 124.95, ["Mega|Fly|Ride"] = 140.44}},
    ["rbxassetid://8077189117"] = {name = "Puffin", prices = {["default"] = 105, ["Fly"] = 284.75, ["Ride"] = 142.92, ["Fly|Ride"] = 131.25, ["Neon"] = 676.31, ["Neon|Ride"] = 562.16, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 8532.55, ["Mega|Fly|Ride"] = 3041.85}},
    ["rbxassetid://8663441120"] = {name = "Lunar Tiger", prices = {["default"] = 2.1, ["Fly"] = 18.31, ["Ride"] = 15.64, ["Fly|Ride"] = 62.29, ["Neon"] = 5.25, ["Neon|Ride"] = 20.28, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 50.75, ["Mega|Ride"] = 65.73, ["Mega|Fly|Ride"] = 98.44}},
    ["rbxassetid://17174216294"] = {name = "Skunk", prices = {["default"] = 5.25, ["Fly"] = 65.63, ["Ride"] = 45.93, ["Neon"] = 71.48, ["Neon|Ride"] = 128.02, ["Mega"] = 229.69, ["Mega|Ride"] = 293.28, ["Mega|Fly|Ride"] = 426.64}},
    ["rbxassetid://13981141292"] = {name = "Kiwi", prices = {["default"] = 30.77, ["Ride"] = 53.74, ["Neon"] = 212.63, ["Neon|Ride"] = 355.69, ["Neon|Fly|Ride"] = 421.31, ["Mega"] = 640.05, ["Mega|Ride"] = 932.19, ["Mega|Fly|Ride"] = 853.27}},
    ["rbxassetid://3409443617"] = {name = "Meerkat", prices = {["default"] = 160.99, ["Ride"] = 208.69, ["Fly|Ride"] = 277.36, ["Neon"] = 734.99, ["Neon|Ride"] = 769.22, ["Neon|Fly|Ride"] = 782.88, ["Mega|Fly|Ride"] = 2844.55}},
    ["rbxassetid://99042906016947"] = {name = "Seafoam Butterfly", prices = {["Neon"] = 92.28, ["Mega"] = 287.44, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 470.36}},
    ["rbxassetid://15504847683"] = {name = "Gingerbread Hare", prices = {["default"] = 7.82, ["Ride"] = 53.82, ["Fly|Ride"] = 426.69, ["Neon"] = 123.76, ["Neon|Ride"] = 142.95, ["Neon|Fly|Ride"] = 318.92, ["Mega"] = 421.31, ["Mega|Ride"] = 426.64, ["Mega|Fly|Ride"] = 426.64}},
    ["rbxassetid://15302316802"] = {name = "Peppermint Penguin", prices = {["default"] = 965.88, ["Fly"] = 1439.82, ["Ride"] = 1109.07, ["Fly|Ride"] = 1036.88, ["Neon|Ride"] = 3675, ["Neon|Fly|Ride"] = 3213, ["Mega|Fly|Ride"] = 10500}},
    ["rbxassetid://10318106124"] = {name = "Scarlet Butterfly", prices = {["default"] = 4.72, ["Fly"] = 43.32, ["Ride"] = 24.94, ["Fly|Ride"] = 52.5, ["Neon"] = 40.53, ["Neon|Fly"] = 111.57, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 180.55, ["Mega"] = 302.54, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 290.12}},
    ["rbxassetid://14145989411"] = {name = "Toy Poodle", prices = {["default"] = 8.55, ["Fly"] = 14078.7, ["Ride"] = 52.5, ["Neon"] = 31.5, ["Neon|Ride"] = 71.48, ["Neon|Fly|Ride"] = 144.74, ["Mega"] = 183.75, ["Mega|Ride"] = 426.57, ["Mega|Fly|Ride"] = 408.85}},
    ["rbxassetid://82833859118891"] = {name = "Snowy Mammoth", prices = {["default"] = 2.1, ["Ride"] = 18.43, ["Fly|Ride"] = 942.38, ["Neon"] = 14.44, ["Neon|Ride"] = 42.69, ["Neon|Fly|Ride"] = 254.92, ["Mega"] = 93.19, ["Mega|Ride"] = 120.38, ["Mega|Fly|Ride"] = 277.32}},
    ["rbxassetid://12917346501"] = {name = "Happy Duckling", prices = {["default"] = 13.12, ["Fly"] = 42.21, ["Ride"] = 52.48, ["Fly|Ride"] = 91.76, ["Neon"] = 83.09, ["Neon|Ride"] = 97.13, ["Neon|Fly|Ride"] = 198.19, ["Mega"] = 420.33, ["Mega|Ride"] = 372.58, ["Mega|Fly|Ride"] = 922.44}},
    ["rbxassetid://7064993901"] = {name = "2021 Uplift Butterfly", prices = {["default"] = 6.41, ["Fly"] = 28.81, ["Ride"] = 23.63, ["Fly|Ride"] = 42.71, ["Neon"] = 41.62, ["Neon|Ride"] = 35.77, ["Neon|Fly|Ride"] = 78.75, ["Mega"] = 184.5, ["Mega|Fly"] = 157.61, ["Mega|Ride"] = 179.2, ["Mega|Fly|Ride"] = 179.32}},
    ["rbxassetid://10926054144"] = {name = "Slug", prices = {["default"] = 2.1, ["Ride"] = 27.75, ["Neon"] = 12.7, ["Neon|Fly"] = 13125, ["Neon|Ride"] = 61.88, ["Mega"] = 74.64, ["Mega|Ride"] = 129.94}},
    ["rbxassetid://11571113906"] = {name = "Glacier Moth", prices = {["default"] = 131.25, ["Fly"] = 213.32, ["Ride"] = 189.06, ["Fly|Ride"] = 301.88, ["Neon|Fly"] = 1077.14, ["Neon|Ride"] = 922.6, ["Neon|Fly|Ride"] = 1054.85, ["Mega|Fly|Ride"] = 3557.02}},
    ["rbxassetid://73641371341710"] = {name = "Ice Cube", prices = {["default"] = 2.1, ["Ride"] = 77.25, ["Neon"] = 7.4, ["Neon|Ride"] = 31.18, ["Mega"] = 51.66, ["Mega|Ride"] = 77.18, ["Mega|Fly|Ride"] = 221.86}},
    ["rbxassetid://13077767764"] = {name = "Eel", prices = {["default"] = 5.25, ["Fly"] = 42.69, ["Neon"] = 59.06, ["Neon|Ride"] = 284.83, ["Mega"] = 164.07, ["Mega|Ride"] = 163.7, ["Mega|Fly|Ride"] = 397.69}},
    ["rbxassetid://134995672989153"] = {name = "Hammerhead Shark", prices = {["default"] = 2.63, ["Fly"] = 64, ["Ride"] = 22.32, ["Neon"] = 14.43, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 144.38, ["Mega"] = 99.43, ["Mega|Ride"] = 114.71, ["Mega|Fly|Ride"] = 284.79}},
    ["rbxassetid://15555939727"] = {name = "Snow Monkey", prices = {["default"] = 91.86, ["Fly"] = 196.24, ["Ride"] = 131.25, ["Fly|Ride"] = 262.5, ["Neon"] = 419.99, ["Neon|Ride"] = 526.43, ["Neon|Fly|Ride"] = 810.6, ["Mega"] = 1581.57, ["Mega|Ride"] = 1680, ["Mega|Fly|Ride"] = 1550.07}},
    ["rbxassetid://11758575992"] = {name = "Water Rabbit", prices = {["default"] = 34.13, ["Ride"] = 183.75, ["Fly|Ride"] = 533.36, ["Neon"] = 131.25, ["Neon|Ride"] = 203.7, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 567.42, ["Mega|Fly|Ride"] = 590.63}},
    ["rbxassetid://90987982535884"] = {name = "Great Pyrenees", prices = {["default"] = 22.3, ["Ride"] = 51.14, ["Neon"] = 112.29, ["Neon|Ride"] = 139.5, ["Neon|Fly|Ride"] = 206.93, ["Mega"] = 393.75, ["Mega|Ride"] = 433.12, ["Mega|Fly|Ride"] = 472.5}},
    ["rbxassetid://84560154336174"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 3.42, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 34.13, ["Mega|Ride"] = 65.58}},
    ["rbxassetid://4506847061"] = {name = "Reindeer", prices = {["default"] = 52.5, ["Fly"] = 90.57, ["Ride"] = 83.2, ["Fly|Ride"] = 157.11, ["Neon"] = 225.75, ["Neon|Fly"] = 262.42, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 269.07, ["Mega|Fly|Ride"] = 1048.95}},
    ["rbxassetid://98687388677942"] = {name = "Moonpine", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Neon"] = 6.57, ["Neon|Ride"] = 23.48, ["Neon|Fly|Ride"] = 588, ["Mega"] = 57.22, ["Mega|Ride"] = 135.47}},
    ["rbxassetid://11109032702"] = {name = "Green Amazon", prices = {["default"] = 14.33, ["Fly"] = 142.94, ["Ride"] = 30.7, ["Fly|Ride"] = 91.75, ["Neon"] = 108.42, ["Neon|Ride"] = 105, ["Neon|Fly|Ride"] = 183.75, ["Mega"] = 392.51, ["Mega|Fly"] = 889.52, ["Mega|Ride"] = 241.06, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://3743730108"] = {name = "Black Panther", prices = {["default"] = 45.52, ["Ride"] = 82.69, ["Fly|Ride"] = 131.25, ["Neon|Ride"] = 351.75, ["Neon|Fly|Ride"] = 404.24, ["Mega|Fly|Ride"] = 1254.75}},
    ["rbxassetid://3181727398"] = {name = "Chocolate Labrador", prices = {["default"] = 2.1, ["Fly"] = 16.01, ["Ride"] = 14.44, ["Fly|Ride"] = 47.25, ["Neon"] = 2.63, ["Neon|Fly"] = 27.57, ["Neon|Ride"] = 18.47, ["Neon|Fly|Ride"] = 35.44, ["Mega"] = 15.73, ["Mega|Ride"] = 31.48, ["Mega|Fly|Ride"] = 80.26}},
    ["rbxassetid://134636987874448"] = {name = "Nebula Snake", prices = {["default"] = 3.81, ["Ride"] = 45.94, ["Fly|Ride"] = 1345.32, ["Neon"] = 14.39, ["Neon|Ride"] = 92.28, ["Neon|Fly|Ride"] = 426.64, ["Mega"] = 210, ["Mega|Ride"] = 199.46, ["Mega|Fly|Ride"] = 255.98}},
    ["rbxassetid://13104122150"] = {name = "Hippo", prices = {["default"] = 15.04, ["Ride"] = 46.13, ["Neon"] = 85.32, ["Neon|Ride"] = 307.88, ["Neon|Fly|Ride"] = 236.25, ["Mega"] = 502.48, ["Mega|Ride"] = 389.82, ["Mega|Fly|Ride"] = 838.28}},
    ["rbxassetid://103821295208934"] = {name = "Black Rhino", prices = {["default"] = 2.1, ["Ride"] = 23.34, ["Fly|Ride"] = 213.35, ["Neon"] = 2.1, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 142.94, ["Mega"] = 16.14, ["Mega|Ride"] = 44.35, ["Mega|Fly|Ride"] = 314.65}},
    ["rbxassetid://14782580070"] = {name = "Undead Elk", prices = {["default"] = 5.99, ["Fly"] = 210, ["Ride"] = 23.63, ["Fly|Ride"] = 124.69, ["Neon"] = 26.25, ["Neon|Ride"] = 108.94, ["Neon|Fly|Ride"] = 307.88, ["Mega"] = 210, ["Mega|Fly"] = 787.5, ["Mega|Ride"] = 307.88, ["Mega|Fly|Ride"] = 324.19}},
    ["rbxassetid://8566683782"] = {name = "Giant Blue Scarab", prices = {["default"] = 10.48, ["Ride"] = 28.81, ["Fly|Ride"] = 107.63, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 288.75, ["Mega|Ride"] = 493.52, ["Mega|Fly|Ride"] = 569.57}},
    ["rbxassetid://14850232913"] = {name = "Cute-A-Cabra", prices = {["default"] = 3.94, ["Ride"] = 27.68, ["Fly|Ride"] = 77.7, ["Neon"] = 17.05, ["Neon|Ride"] = 42.47, ["Mega"] = 121.61, ["Mega|Ride"] = 183.35, ["Mega|Fly|Ride"] = 241.5}},
    ["rbxassetid://15508248825"] = {name = "Eggnog Dog", prices = {["default"] = 18.38, ["Fly"] = 2132.89, ["Ride"] = 105, ["Neon"] = 70.73, ["Neon|Ride"] = 112.18, ["Neon|Fly|Ride"] = 6149.17, ["Mega"] = 306.27, ["Mega|Ride"] = 355.04, ["Mega|Fly|Ride"] = 426.64}},
    ["rbxassetid://17822797244"] = {name = "Orange Betta Fish", prices = {["default"] = 2.63, ["Ride"] = 145.68, ["Fly|Ride"] = 196.88, ["Neon"] = 6.57, ["Neon|Ride"] = 20.72, ["Mega"] = 65.63, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 231}},
    ["rbxassetid://9922274393"] = {name = "Retired Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://103431939950304"] = {name = "Pink Dog", prices = {["default"] = 2.1, ["Fly"] = 62.28, ["Fly|Ride"] = 100.28, ["Neon"] = 6.3, ["Neon|Fly|Ride"] = 691.84, ["Mega"] = 23.63, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15227882502"] = {name = "Christmas Future Egg", prices = {["default"] = 28.81}},
    ["rbxassetid://12597276740"] = {name = "Red Sand Dollar", prices = {["default"] = 52.5, ["Fly"] = 78.75, ["Ride"] = 70.32, ["Fly|Ride"] = 118.13, ["Neon"] = 128.02, ["Neon|Ride"] = 284.83, ["Neon|Fly|Ride"] = 1066.58, ["Mega|Ride"] = 461.23, ["Mega|Fly|Ride"] = 889.88}},
    ["rbxassetid://136447612467002"] = {name = "Glyptodon Ducky", prices = {["default"] = 2.1, ["Fly|Ride"] = 140.44, ["Neon"] = 2.1, ["Neon|Ride"] = 52.5, ["Mega"] = 17.3, ["Mega|Ride"] = 93.86, ["Mega|Fly|Ride"] = 57.59}},
    ["rbxassetid://101033810950061"] = {name = "Sea Slug", prices = {["default"] = 534.96, ["Ride"] = 508.16, ["Fly|Ride"] = 1280.06, ["Neon"] = 4265.73, ["Neon|Ride"] = 2199.23, ["Neon|Fly|Ride"] = 2985.33, ["Mega"] = 17065.08, ["Mega|Fly|Ride"] = 8532.55}},
    ["rbxassetid://14353536658"] = {name = "Birthday Butterfly 2023", prices = {["default"] = 9.85, ["Fly"] = 49.88, ["Ride"] = 26.25, ["Fly|Ride"] = 65.63, ["Neon"] = 31.5, ["Neon|Ride"] = 104.57, ["Mega"] = 208.69, ["Mega|Fly|Ride"] = 504.67}},
    ["rbxassetid://9938967851"] = {name = "Tan Chow-Chow", prices = {["default"] = 4.62, ["Fly"] = 17.31, ["Ride"] = 21, ["Fly|Ride"] = 42.55, ["Neon"] = 22.32, ["Neon|Ride"] = 34.17, ["Neon|Fly|Ride"] = 85.32, ["Mega"] = 142.94, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 247.87}},
    ["rbxassetid://14448124117"] = {name = "Chipmunk", prices = {["default"] = 16.01, ["Ride"] = 42.67, ["Fly|Ride"] = 106.32, ["Neon"] = 91.88, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 794.54, ["Mega|Ride"] = 472.5, ["Mega|Fly|Ride"] = 459.37}},
    ["rbxassetid://13104108894"] = {name = "Lammergeier", prices = {["default"] = 3.41, ["Fly"] = 28.81, ["Ride"] = 23.07, ["Fly|Ride"] = 196.88, ["Neon"] = 26.25, ["Mega"] = 98.44, ["Mega|Ride"] = 185.6, ["Mega|Fly|Ride"] = 708.75}},
    ["rbxassetid://14446659851"] = {name = "Raccoon", prices = {["default"] = 17.31, ["Ride"] = 72.19, ["Fly|Ride"] = 284.83, ["Neon"] = 74.49, ["Neon|Fly"] = 28304.79, ["Neon|Ride"] = 115.59, ["Neon|Fly|Ride"] = 551.25, ["Mega"] = 363.57, ["Mega|Ride"] = 382.12, ["Mega|Fly|Ride"] = 412.78}},
    ["rbxassetid://84477079324217"] = {name = "Peachick", prices = {["default"] = 3.82, ["Fly"] = 105, ["Ride"] = 26.25, ["Fly|Ride"] = 59.07, ["Neon"] = 17.04, ["Neon|Ride"] = 77.27, ["Neon|Fly|Ride"] = 184.5, ["Mega"] = 196.88, ["Mega|Fly"] = 424.51, ["Mega|Ride"] = 143.19, ["Mega|Fly|Ride"] = 319.98}},
    ["rbxassetid://9718162456"] = {name = "Donkey", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 17.31, ["Neon|Fly|Ride"] = 34.12, ["Mega"] = 11.8, ["Mega|Fly"] = 61.89}},
    ["rbxassetid://93800993117604"] = {name = "Love Bird", prices = {["default"] = 7.87, ["Ride"] = 26.25, ["Fly|Ride"] = 57.62, ["Neon"] = 43.32, ["Neon|Fly"] = 385.19, ["Neon|Ride"] = 142.95, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 149.33, ["Mega|Ride"] = 169.6, ["Mega|Fly|Ride"] = 183.74}},
    ["rbxassetid://13665143675"] = {name = "Lion Cub", prices = {["default"] = 255.94, ["Ride"] = 317.13, ["Fly|Ride"] = 391.13, ["Neon"] = 1008.25, ["Neon|Ride"] = 853.13, ["Neon|Fly|Ride"] = 918.75, ["Mega|Fly|Ride"] = 3872.72}},
    ["rbxassetid://13883284001"] = {name = "Ice Cream Hermit Crab", prices = {["default"] = 90.96, ["Ride"] = 149.63, ["Fly|Ride"] = 711.51, ["Neon"] = 396.73, ["Neon|Ride"] = 569.64, ["Mega"] = 2130.82, ["Mega|Ride"] = 2026.49, ["Mega|Fly|Ride"] = 1575}},
    ["rbxassetid://8938701212"] = {name = "Woodpecker", prices = {["default"] = 2.1, ["Fly"] = 40.11, ["Ride"] = 17.05, ["Fly|Ride"] = 39.37, ["Neon"] = 9.19, ["Neon|Fly"] = 23.63, ["Neon|Ride"] = 34.13, ["Neon|Fly|Ride"] = 65.63, ["Mega|Fly"] = 212.26, ["Mega|Ride"] = 162.12, ["Mega|Fly|Ride"] = 142.94}},
    ["rbxassetid://4800190034"] = {name = "Toucan", prices = {["default"] = 2.1, ["Fly"] = 71.47, ["Ride"] = 15.73, ["Fly|Ride"] = 25.62, ["Neon"] = 5.86, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 56.44, ["Mega"] = 97.13, ["Mega|Fly"] = 154.52, ["Mega|Ride"] = 93.19, ["Mega|Fly|Ride"] = 164.07}},
    ["rbxassetid://15886122789"] = {name = "Deathstalker Scorpion", prices = {["default"] = 2.63, ["Ride"] = 21.19, ["Fly|Ride"] = 98.44, ["Neon"] = 39.38, ["Mega"] = 1138.05, ["Mega|Ride"] = 105}},
    ["rbxassetid://12139402705"] = {name = "Sheeeeep", prices = {["default"] = 210, ["Fly"] = 299.81, ["Ride"] = 329.44, ["Fly|Ride"] = 315, ["Neon|Ride"] = 2560.09, ["Mega|Fly|Ride"] = 4196.95}},
    ["rbxassetid://7126720389"] = {name = "Hydra", prices = {["default"] = 2.1, ["Fly"] = 18.17, ["Ride"] = 13.13, ["Fly|Ride"] = 38.24, ["Neon"] = 16.02, ["Neon|Fly"] = 154.54, ["Neon|Ride"] = 31.16, ["Neon|Fly|Ride"] = 59.07, ["Mega"] = 105, ["Mega|Ride"] = 177.19, ["Mega|Fly|Ride"] = 284.79}},
    ["rbxassetid://17662289865"] = {name = "Punk Pony", prices = {["default"] = 4.51, ["Fly|Ride"] = 213.3, ["Neon"] = 46.15, ["Neon|Ride"] = 30.19, ["Mega"] = 108.94, ["Mega|Ride"] = 118.13, ["Mega|Fly|Ride"] = 207.31}},
    ["rbxassetid://84009422958505"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 5.25, ["Neon|Ride"] = 61.69, ["Mega"] = 31.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 181.33}},
    ["rbxassetid://9473352533"] = {name = "Space Whale", prices = {["default"] = 15.74, ["Fly"] = 54.95, ["Ride"] = 25.18, ["Fly|Ride"] = 142.95, ["Neon"] = 142.95, ["Neon|Ride"] = 196.88, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 741.57, ["Mega|Ride"] = 501.38, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://71528203783155"] = {name = "Pupcake", prices = {["default"] = 48.74, ["Ride"] = 81.38, ["Fly|Ride"] = 204.74, ["Neon"] = 106.61, ["Neon|Ride"] = 175.81, ["Neon|Fly|Ride"] = 297.41, ["Mega"] = 413.01, ["Mega|Fly"] = 2239.8, ["Mega|Ride"] = 423.94, ["Mega|Fly|Ride"] = 483}},
    ["rbxassetid://4440867010"] = {name = "Drake", prices = {["default"] = 32.82, ["Fly"] = 91.88, ["Ride"] = 48.57, ["Fly|Ride"] = 77.27, ["Neon"] = 154.54, ["Neon|Fly"] = 290.07, ["Neon|Ride"] = 134.42, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 985.52, ["Mega|Ride"] = 945, ["Mega|Fly|Ride"] = 1044.19}},
    ["rbxassetid://9708962205"] = {name = "Parakeet", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 39.38, ["Neon"] = 2.1, ["Neon|Fly"] = 131.25, ["Neon|Ride"] = 15.91, ["Neon|Fly|Ride"] = 36.94, ["Mega"] = 13.11, ["Mega|Ride"] = 33.66, ["Mega|Fly|Ride"] = 91.88}},
    ["rbxassetid://4883302468"] = {name = "Shrew", prices = {["default"] = 175.7, ["Ride"] = 184.84, ["Fly|Ride"] = 235.04, ["Neon"] = 755.68, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 922.44, ["Mega|Fly|Ride"] = 3383.03}},
    ["rbxassetid://11507151679"] = {name = "Irish Elk", prices = {["default"] = 6.43, ["Fly"] = 65.63, ["Ride"] = 37.73, ["Neon"] = 90.57, ["Neon|Ride"] = 142.94, ["Mega"] = 398.91, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 615.74}},
    ["rbxassetid://17163957321"] = {name = "Blue Jay", prices = {["default"] = 2.1, ["Fly"] = 16, ["Ride"] = 28.81, ["Fly|Ride"] = 59.07, ["Neon"] = 5.25, ["Mega"] = 53.82, ["Mega|Fly"] = 111.57, ["Mega|Ride"] = 144.38, ["Mega|Fly|Ride"] = 145.14}},
    ["rbxassetid://8705079225"] = {name = "Abyssinian Cat", prices = {["default"] = 2.1, ["Fly"] = 28.81, ["Ride"] = 17.07, ["Fly|Ride"] = 42, ["Neon"] = 2.35, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 71.35, ["Mega"] = 14.43, ["Mega|Fly"] = 113.07, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 122.24}},
    ["rbxassetid://17059483392"] = {name = "Velociraptor", prices = {["default"] = 5.25, ["Ride"] = 26.25, ["Fly|Ride"] = 141.91, ["Neon"] = 7.87, ["Neon|Fly|Ride"] = 284.79, ["Mega"] = 72.19, ["Mega|Ride"] = 121.61, ["Mega|Fly|Ride"] = 184.5}},
    ["rbxassetid://16548686870"] = {name = "Hamster", prices = {["default"] = 11.81, ["Fly"] = 30.95, ["Ride"] = 26.25, ["Fly|Ride"] = 56.88, ["Neon"] = 33.13, ["Neon|Ride"] = 33.08, ["Neon|Fly|Ride"] = 121.83, ["Mega"] = 298.65, ["Mega|Ride"] = 282.14, ["Mega|Fly|Ride"] = 321.56}},
    ["rbxassetid://13883285383"] = {name = "Castle Hermit Crab", prices = {["default"] = 7.87, ["Neon"] = 40.3, ["Neon|Ride"] = 78.75, ["Mega"] = 183.75, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 461.23}},
    ["rbxassetid://82240382561696"] = {name = "Cocoadile", prices = {["default"] = 2.1, ["Fly|Ride"] = 128.02, ["Neon"] = 6.13, ["Neon|Ride"] = 171.85, ["Mega"] = 22.67, ["Mega|Fly"] = 102.38, ["Mega|Ride"] = 72.12, ["Mega|Fly|Ride"] = 241.06}},
    ["rbxassetid://74702714943302"] = {name = "Grave Owl", prices = {["default"] = 7.87, ["Ride"] = 28.86, ["Fly|Ride"] = 95.82, ["Neon"] = 23.63, ["Neon|Ride"] = 38.74, ["Neon|Fly|Ride"] = 118.23, ["Mega"] = 154.52, ["Mega|Ride"] = 103.69, ["Mega|Fly|Ride"] = 212.31}},
    ["rbxassetid://97556530589327"] = {name = "Bison", prices = {["default"] = 2.1, ["Fly"] = 42.67, ["Ride"] = 210, ["Neon"] = 3.92, ["Neon|Ride"] = 53.8, ["Mega"] = 23.79, ["Mega|Ride"] = 52.48, ["Mega|Fly|Ride"] = 154.61}},
    ["rbxassetid://11694855214"] = {name = "Shetland Pony Dark Brown", prices = {["default"] = 2.63, ["Fly"] = 18.9, ["Ride"] = 23.63, ["Fly|Ride"] = 131.25, ["Neon"] = 3.93, ["Neon|Ride"] = 24.94, ["Neon|Fly|Ride"] = 100.12, ["Mega"] = 57.61, ["Mega|Ride"] = 62.79, ["Mega|Fly|Ride"] = 114.19}},
    ["rbxassetid://14398823196"] = {name = "Alpaca", prices = {["default"] = 1229.13, ["Ride"] = 1181.25, ["Fly|Ride"] = 1312.5, ["Neon"] = 5420.21, ["Neon|Ride"] = 6741.53, ["Neon|Fly|Ride"] = 5245.42, ["Mega|Fly|Ride"] = 17632.5}},
    ["rbxassetid://5721843716"] = {name = "Pterodactyl", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 17.82, ["Fly|Ride"] = 42, ["Neon"] = 18.43, ["Neon|Fly"] = 43.32, ["Neon|Ride"] = 41.61, ["Neon|Fly|Ride"] = 69.2, ["Mega"] = 154.52, ["Mega|Fly|Ride"] = 168.53}},
    ["rbxassetid://82057257613990"] = {name = "Unicorn Ducky", prices = {["default"] = 2.61, ["Ride"] = 78.96, ["Neon"] = 8.97, ["Neon|Ride"] = 131.25, ["Mega"] = 33.08, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 257.24}},
    ["rbxassetid://4708551366"] = {name = "Frog", prices = {["default"] = 6.19, ["Fly"] = 26.92, ["Ride"] = 19.02, ["Fly|Ride"] = 45.94, ["Neon"] = 45.03, ["Neon|Fly"] = 71.48, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 91.88, ["Mega|Ride"] = 426.64, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://4800189682"] = {name = "Starfish", prices = {["default"] = 2.1, ["Fly"] = 85.05, ["Ride"] = 16.01, ["Fly|Ride"] = 31.5, ["Neon"] = 5.25, ["Neon|Fly"] = 52.5, ["Neon|Ride"] = 23.51, ["Neon|Fly|Ride"] = 67.85, ["Mega"] = 131.25, ["Mega|Ride"] = 76.85, ["Mega|Fly|Ride"] = 188.66}},
    ["rbxassetid://16736753854"] = {name = "Candy Cane Snail", prices = {["default"] = 66.94, ["Fly"] = 142.92, ["Ride"] = 122.66, ["Mega"] = 1230.31}},
    ["rbxassetid://10393730410"] = {name = "Orca", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 5.25, ["Neon|Ride"] = 70.88, ["Mega"] = 51.19, ["Mega|Ride"] = 93.11, ["Mega|Fly|Ride"] = 234.45}},
    ["rbxassetid://111642509798043"] = {name = "Toxic Kaijunior", prices = {["default"] = 2.77, ["Fly"] = 72.7, ["Ride"] = 26.53, ["Fly|Ride"] = 92.28, ["Neon"] = 15.74, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 74.82, ["Mega|Ride"] = 140.8, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14146181621"] = {name = "Tawny Frogmouth", prices = {["default"] = 2.1, ["Ride"] = 131.23, ["Neon"] = 16.8, ["Neon|Fly"] = 62.29, ["Mega"] = 97.07, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://9474010501"] = {name = "Ribbon Seal", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 17.31, ["Fly|Ride"] = 44.63, ["Neon"] = 3.94, ["Neon|Ride"] = 20.51, ["Neon|Fly|Ride"] = 59.01, ["Mega"] = 29.99, ["Mega|Fly"] = 426.64, ["Mega|Ride"] = 45.94, ["Mega|Fly|Ride"] = 102.9}},
    ["rbxassetid://6776872152"] = {name = "Red Squirrel", prices = {["default"] = 19.15, ["Fly"] = 26.25, ["Ride"] = 28.88, ["Fly|Ride"] = 43, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 131.25, ["Mega|Ride"] = 307.88, ["Mega|Fly|Ride"] = 420.33}},
    ["rbxassetid://84140820920420"] = {name = "Siamese Cat", prices = {["default"] = 840, ["Fly"] = 1209.5, ["Ride"] = 853.11, ["Fly|Ride"] = 905.63, ["Neon"] = 2555.82, ["Neon|Ride"] = 2034.38, ["Neon|Fly|Ride"] = 2158.41, ["Mega"] = 10239.06, ["Mega|Fly|Ride"] = 5217.18}},
    ["rbxassetid://3181727773"] = {name = "Bunny", prices = {["default"] = 2.1, ["Fly"] = 16.86, ["Ride"] = 21.27, ["Fly|Ride"] = 42.69, ["Neon"] = 2.63, ["Neon|Fly"] = 37.34, ["Neon|Ride"] = 19.25, ["Neon|Fly|Ride"] = 55.13, ["Mega"] = 32.82, ["Mega|Ride"] = 49.79, ["Mega|Fly|Ride"] = 113.56}},
    ["rbxassetid://17120012859"] = {name = "Praying Mantis", prices = {["default"] = 5.24, ["Ride"] = 32.01, ["Fly|Ride"] = 116.82, ["Neon"] = 68.35, ["Neon|Fly"] = 307.94, ["Neon|Ride"] = 154.54, ["Neon|Fly|Ride"] = 426.64, ["Mega|Ride"] = 357, ["Mega|Fly|Ride"] = 400}},
    ["rbxassetid://4440866528"] = {name = "Turkey", prices = {["default"] = 56.38, ["Fly"] = 100.26, ["Ride"] = 73.5, ["Fly|Ride"] = 164.07, ["Neon|Ride"] = 328.13, ["Neon|Fly|Ride"] = 365.85, ["Mega|Fly|Ride"] = 1680}},
    ["rbxassetid://9287841987"] = {name = "Black Springer Spaniel", prices = {["default"] = 51.6, ["Fly"] = 113.07, ["Ride"] = 74.82, ["Fly|Ride"] = 301.88, ["Neon"] = 154.54, ["Neon|Ride"] = 213.94, ["Neon|Fly|Ride"] = 853.27, ["Mega"] = 525, ["Mega|Ride"] = 711.42, ["Mega|Fly|Ride"] = 706.92}},
    ["rbxassetid://87613898139280"] = {name = "Ranger Beaver", prices = {["default"] = 13.13, ["Ride"] = 154.5, ["Fly|Ride"] = 131.25, ["Neon"] = 46.49, ["Neon|Ride"] = 57.61, ["Neon|Fly|Ride"] = 140.8, ["Mega"] = 255.98, ["Mega|Ride"] = 249.38, ["Mega|Fly|Ride"] = 405.57}},
    ["rbxassetid://88389663444803"] = {name = "Mirai Moth", prices = {["default"] = 33.08, ["Ride"] = 459.38, ["Neon"] = 71.48, ["Neon|Ride"] = 100.09, ["Neon|Fly|Ride"] = 170.04, ["Mega"] = 210, ["Mega|Fly"] = 230.62, ["Mega|Ride"] = 338.63, ["Mega|Fly|Ride"] = 461.23}},
    ["rbxassetid://128469688002747"] = {name = "Moonlight Moth", prices = {["default"] = 41.93, ["Neon"] = 242.82, ["Neon|Ride"] = 356.29, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 569.57, ["Mega|Ride"] = 599.6, ["Mega|Fly|Ride"] = 660.85}},
    ["rbxassetid://13936753561"] = {name = "Dylan", prices = {["default"] = 10.61}},
    ["rbxassetid://10606175827"] = {name = "Koi Carp", prices = {["default"] = 3.92, ["Ride"] = 23.47, ["Fly|Ride"] = 65.63, ["Neon"] = 26.23, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 142.94, ["Mega"] = 307.88, ["Mega|Ride"] = 192.98, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://84529929751558"] = {name = "Old King Coal", prices = {["default"] = 3.56, ["Neon"] = 26.25, ["Mega"] = 861.33}},
    ["rbxassetid://11706110842"] = {name = "Snowball Pet", prices = {["default"] = 31.24, ["Fly"] = 424.94, ["Ride"] = 45.94, ["Fly|Ride"] = 95.82, ["Neon"] = 150.84, ["Neon|Ride"] = 126.94, ["Neon|Fly|Ride"] = 183.75, ["Mega|Ride"] = 564.38, ["Mega|Fly|Ride"] = 532.49}},
    ["rbxassetid://6404812664"] = {name = "Ladybug", prices = {["default"] = 6.3, ["Fly"] = 15.74, ["Ride"] = 17.05, ["Fly|Ride"] = 40.69, ["Neon"] = 15.74, ["Neon|Fly"] = 50.13, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 56.11, ["Mega"] = 385.13, ["Mega|Ride"] = 157.5, ["Mega|Fly|Ride"] = 223.13}},
    ["rbxassetid://95046891836017"] = {name = "Clover Cow", prices = {["default"] = 3.6, ["Fly"] = 213.3, ["Ride"] = 25.49, ["Fly|Ride"] = 81.38, ["Neon"] = 15.74, ["Neon|Ride"] = 38.06, ["Mega"] = 105, ["Mega|Ride"] = 111.57, ["Mega|Fly|Ride"] = 205.15}},
    ["rbxassetid://123759251940984"] = {name = "Oakee Knight", prices = {["default"] = 2.1, ["Neon"] = 4.29, ["Neon|Ride"] = 42.69, ["Mega"] = 26.25}},
    ["rbxassetid://9287842106"] = {name = "Brown Springer Spaniel", prices = {["default"] = 49.69, ["Ride"] = 52.5, ["Fly|Ride"] = 123.38, ["Neon"] = 131.85, ["Neon|Ride"] = 181.35, ["Neon|Fly|Ride"] = 228.26, ["Mega"] = 723.15, ["Mega|Ride"] = 572.23, ["Mega|Fly|Ride"] = 690.09}},
    ["rbxassetid://83890934284839"] = {name = "Zeopod", prices = {["default"] = 2.1, ["Fly"] = 131.25, ["Ride"] = 24.94, ["Neon"] = 15.74, ["Neon|Fly"] = 145.69, ["Neon|Ride"] = 72.19, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 69.2}},
    ["rbxassetid://107096792267421"] = {name = "General Sheepdog", prices = {["default"] = 5.76, ["Ride"] = 78.75, ["Neon"] = 43.84, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 298.65, ["Mega"] = 301.88, ["Mega|Ride"] = 459.38, ["Mega|Fly|Ride"] = 321.57}},
    ["rbxassetid://5721844511"] = {name = "Woolly Mammoth", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 61.88, ["Neon"] = 15.74, ["Neon|Ride"] = 40.69, ["Neon|Fly|Ride"] = 81.38, ["Mega|Ride"] = 170.66, ["Mega|Fly|Ride"] = 213.32}},
    ["rbxassetid://8143039445"] = {name = "Summer Walrus", prices = {["default"] = 9.23, ["Fly"] = 52.5, ["Ride"] = 23.63, ["Neon"] = 78.75, ["Neon|Ride"] = 426.69, ["Neon|Fly|Ride"] = 260.6, ["Mega"] = 208, ["Mega|Ride"] = 192, ["Mega|Fly|Ride"] = 412.78}},
    ["rbxassetid://136696735147963"] = {name = "Chilling Spider", prices = {["default"] = 5.25, ["Neon"] = 15.74, ["Neon|Ride"] = 110.44, ["Mega"] = 105, ["Mega|Ride"] = 230.62}},
    ["rbxassetid://133768672320906"] = {name = "Catte", prices = {["default"] = 25.99, ["Fly|Ride"] = 248.07, ["Neon"] = 147.15, ["Neon|Ride"] = 178.5, ["Mega"] = 569.57, ["Mega|Ride"] = 569.57, ["Mega|Fly|Ride"] = 669.96}},
    ["rbxassetid://12139319231"] = {name = "Feesh", prices = {["default"] = 22.32, ["Ride"] = 279.57, ["Neon"] = 91.88, ["Neon|Ride"] = 590.63, ["Neon|Fly|Ride"] = 213.32, ["Mega"] = 656.25, ["Mega|Ride"] = 656.25, ["Mega|Fly|Ride"] = 767.94}},
    ["rbxassetid://13685039170"] = {name = "Lobster", prices = {["default"] = 5.25, ["Fly|Ride"] = 230.58, ["Neon"] = 51.18, ["Mega"] = 431.82, ["Mega|Ride"] = 451.7, ["Mega|Fly|Ride"] = 551.25}},
    ["rbxassetid://87668315398037"] = {name = "Mecha R4BBIT", prices = {["default"] = 43.32, ["Ride"] = 170.63, ["Fly|Ride"] = 246.81, ["Neon"] = 133.09, ["Neon|Ride"] = 853.37, ["Neon|Fly|Ride"] = 307.88, ["Mega"] = 322.87, ["Mega|Ride"] = 533.3, ["Mega|Fly|Ride"] = 697.55}},
    ["rbxassetid://120262676323297"] = {name = "Kelp Hunter", prices = {["default"] = 3.93, ["Ride"] = 127.42, ["Neon"] = 11.59, ["Mega"] = 131.25, ["Mega|Ride"] = 340.16}},
    ["rbxassetid://12403864254"] = {name = "Gorilla", prices = {["default"] = 2.1, ["Fly"] = 23.63, ["Ride"] = 17.07, ["Fly|Ride"] = 63, ["Neon"] = 5.25, ["Neon|Fly"] = 37.17, ["Neon|Ride"] = 35.7, ["Neon|Fly|Ride"] = 137.81, ["Mega"] = 40.31, ["Mega|Ride"] = 77.26, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://124908510040897"] = {name = "Mistletroll", prices = {["default"] = 3.93, ["Fly"] = 19.67, ["Ride"] = 25.98, ["Neon"] = 15.74, ["Neon|Ride"] = 48.57, ["Neon|Fly|Ride"] = 307.88, ["Mega"] = 118.13, ["Mega|Ride"] = 130.15, ["Mega|Fly|Ride"] = 284.79}},
    ["rbxassetid://11189235896"] = {name = "Persian Cat", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 19.21, ["Fly|Ride"] = 69.57, ["Neon"] = 4.19, ["Neon|Ride"] = 21.84, ["Neon|Fly|Ride"] = 105, ["Mega"] = 45.93, ["Mega|Ride"] = 80, ["Mega|Fly|Ride"] = 154.52}},
    ["rbxassetid://14457148635"] = {name = "Magma Snail", prices = {["default"] = 2.63, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 14.43, ["Neon|Ride"] = 42.6, ["Neon|Fly|Ride"] = 142.94, ["Mega"] = 242.82, ["Mega|Ride"] = 150.94}},
    ["rbxassetid://11694853423"] = {name = "Shetland Pony White", prices = {["default"] = 3.73, ["Ride"] = 28.81, ["Fly|Ride"] = 533.36, ["Neon"] = 87.48, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 162.12, ["Mega"] = 461.23, ["Mega|Ride"] = 426.64, ["Mega|Fly|Ride"] = 379.71}},
    ["rbxassetid://4621220568"] = {name = "Rat", prices = {["default"] = 8.55, ["Ride"] = 23.07, ["Neon|Fly"] = 57.62, ["Neon|Ride"] = 57.67, ["Neon|Fly|Ride"] = 94.5, ["Mega"] = 236.25, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 351.99}},
    ["rbxassetid://8938702150"] = {name = "Pine Marten", prices = {["default"] = 2.63, ["Fly"] = 33.71, ["Ride"] = 20.76, ["Fly|Ride"] = 80.93, ["Neon"] = 15.75, ["Neon|Ride"] = 70.42, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 131.25, ["Mega|Ride"] = 609.03, ["Mega|Fly|Ride"] = 420}},
    ["rbxassetid://120359009390464"] = {name = "Turtle Doves", prices = {["default"] = 3.93, ["Ride"] = 69.19, ["Neon"] = 10.39, ["Neon|Fly"] = 437.07, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 145.53, ["Mega"] = 45.87, ["Mega|Fly"] = 150.84, ["Mega|Ride"] = 128.63, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://71032455578324"] = {name = "Chihuahua", prices = {["default"] = 4.29, ["Ride"] = 65.63, ["Fly|Ride"] = 142.95, ["Neon"] = 64.32, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 569.57, ["Mega"] = 261.19, ["Mega|Ride"] = 328.63, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://11505487641"] = {name = "Ram", prices = {["default"] = 52.91, ["Ride"] = 85.72, ["Fly|Ride"] = 139.13, ["Neon"] = 208.69, ["Neon|Ride"] = 244.13, ["Neon|Fly|Ride"] = 305.82, ["Mega"] = 918.75, ["Mega|Ride"] = 918.75, ["Mega|Fly|Ride"] = 917.16}},
    ["rbxassetid://117821626163847"] = {name = "Chanekeh", prices = {["default"] = 2.1, ["Ride"] = 42.67, ["Neon"] = 3.94, ["Neon|Fly"] = 26.25, ["Neon|Ride"] = 31.49, ["Mega"] = 32.03, ["Mega|Fly"] = 85.35, ["Mega|Ride"] = 71.14, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://14266737982"] = {name = "Cassowary", prices = {["default"] = 15.52, ["Neon"] = 69.57, ["Mega"] = 504.67, ["Mega|Ride"] = 454.13, ["Mega|Fly|Ride"] = 1279.9}},
    ["rbxassetid://13693650831"] = {name = "Leopard Shark", prices = {["default"] = 66.94, ["Ride"] = 82.69, ["Fly|Ride"] = 213.35, ["Neon"] = 266.44, ["Neon|Fly"] = 1479.19, ["Neon|Ride"] = 283.76, ["Neon|Fly|Ride"] = 525, ["Mega|Ride"] = 995.42, ["Mega|Fly|Ride"] = 1101.93}},
    ["rbxassetid://100909868233186"] = {name = "Kappakid", prices = {["default"] = 10.44, ["Fly"] = 190.32, ["Ride"] = 56.11, ["Fly|Ride"] = 89.25, ["Neon"] = 84, ["Neon|Ride"] = 185.18, ["Neon|Fly|Ride"] = 319.98, ["Mega"] = 175.88, ["Mega|Ride"] = 190.32, ["Mega|Fly|Ride"] = 298.65}},
    ["rbxassetid://127061844219486"] = {name = "Patchy Bear", prices = {["default"] = 2.1, ["Fly"] = 157.5, ["Ride"] = 58.82, ["Fly|Ride"] = 78.95, ["Neon"] = 3.28, ["Neon|Ride"] = 27.76, ["Neon|Fly|Ride"] = 42.69, ["Mega"] = 21, ["Mega|Ride"] = 59.92, ["Mega|Fly|Ride"] = 117.6}},
    ["rbxassetid://6998402749"] = {name = "Merhorse", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 15.75, ["Fly|Ride"] = 31.14, ["Neon"] = 15.74, ["Neon|Fly"] = 71.48, ["Neon|Ride"] = 34.61, ["Neon|Fly|Ride"] = 85.3, ["Mega"] = 344.77, ["Mega|Ride"] = 207.57, ["Mega|Fly|Ride"] = 183.75}},
    ["rbxassetid://3181727196"] = {name = "Beaver", prices = {["default"] = 2.1, ["Fly"] = 14.7, ["Ride"] = 13.13, ["Neon"] = 2.63, ["Neon|Fly"] = 21.93, ["Neon|Ride"] = 22.32, ["Neon|Fly|Ride"] = 77.97, ["Mega"] = 21.98, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 128}},
    ["rbxassetid://10377935981"] = {name = "Badger", prices = {["default"] = 2.1, ["Fly"] = 64.32, ["Ride"] = 24.94, ["Fly|Ride"] = 93.19, ["Neon"] = 3.6, ["Neon|Fly"] = 42.02, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 92.26, ["Mega"] = 26.25, ["Mega|Fly"] = 168, ["Mega|Ride"] = 47.23, ["Mega|Fly|Ride"] = 131.24}},
    ["rbxassetid://118143096743818"] = {name = "Granny Wolf", prices = {["default"] = 2.1, ["Ride"] = 42.67, ["Neon"] = 2.1, ["Neon|Ride"] = 54.42, ["Mega"] = 17.07}},
    ["rbxassetid://18819382634"] = {name = "Singularity Beetle", prices = {["default"] = 16.01, ["Ride"] = 157.5, ["Fly|Ride"] = 362.7, ["Neon"] = 32.8, ["Neon|Ride"] = 315, ["Neon|Fly|Ride"] = 639.96, ["Mega"] = 294, ["Mega|Fly|Ride"] = 246.77}},
    ["rbxassetid://13664716167"] = {name = "Ostrich", prices = {["default"] = 9.19, ["Ride"] = 50.38, ["Fly|Ride"] = 213.3, ["Neon"] = 52.45, ["Neon|Ride"] = 69.57, ["Neon|Fly|Ride"] = 288.75, ["Mega"] = 345.85, ["Mega|Fly|Ride"] = 728.44}},
    ["rbxassetid://3710822879"] = {name = "Penguin", prices = {["default"] = 6.14, ["Fly"] = 27.68, ["Ride"] = 19.69, ["Fly|Ride"] = 56.44, ["Neon"] = 60.38, ["Neon|Fly"] = 105, ["Neon|Ride"] = 44.19, ["Neon|Fly|Ride"] = 80.07, ["Mega"] = 711.42, ["Mega|Ride"] = 354, ["Mega|Fly|Ride"] = 362.25}},
    ["rbxassetid://12778628745"] = {name = "Chef Gorilla", prices = {["default"] = 78.68, ["Ride"] = 160.13, ["Fly|Ride"] = 196.87, ["Neon"] = 284.83, ["Neon|Ride"] = 888.57, ["Mega"] = 1909.69, ["Mega|Ride"] = 1036.88, ["Mega|Fly|Ride"] = 1691.52}},
    ["rbxassetid://138841259551372"] = {name = "Vermilion Butterfly", prices = {["default"] = 11.48, ["Ride"] = 65.63, ["Fly|Ride"] = 151.04, ["Neon"] = 138.41, ["Neon|Ride"] = 154.54, ["Mega"] = 498.1, ["Mega|Fly"] = 654.89, ["Mega|Ride"] = 567.67}},
    ["rbxassetid://3181727125"] = {name = "Snow Puma", prices = {["default"] = 2.1, ["Fly"] = 24.54, ["Ride"] = 19.48, ["Fly|Ride"] = 42.31, ["Neon"] = 3.94, ["Neon|Fly"] = 41.99, ["Neon|Ride"] = 28.82, ["Neon|Fly|Ride"] = 53.76}},
    ["rbxassetid://3181728160"] = {name = "Shiba Inu", prices = {["default"] = 2.1, ["Fly"] = 17.31, ["Ride"] = 15.89, ["Fly|Ride"] = 46.15, ["Neon"] = 3.81, ["Neon|Fly"] = 23.36, ["Neon|Ride"] = 19.69, ["Neon|Fly|Ride"] = 42.37, ["Mega"] = 28.88, ["Mega|Ride"] = 41.91, ["Mega|Fly|Ride"] = 87.94}},
    ["rbxassetid://3261465893"] = {name = "Blue Dog", prices = {["default"] = 443.62, ["Ride"] = 393.75, ["Fly|Ride"] = 430.5, ["Neon|Ride"] = 1956.34, ["Neon|Fly|Ride"] = 1753.9, ["Mega|Fly|Ride"] = 6968.96}},
    ["rbxassetid://15504846154"] = {name = "Eggnog Hare", prices = {["default"] = 6.57, ["Ride"] = 78.75, ["Fly|Ride"] = 262.5, ["Neon"] = 32.82, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 171.94, ["Mega"] = 322.12, ["Mega|Ride"] = 364.79, ["Mega|Fly|Ride"] = 463.11}},
    ["rbxassetid://4708551244"] = {name = "Dingo", prices = {["default"] = 2.1, ["Fly"] = 15.94, ["Ride"] = 15.94, ["Fly|Ride"] = 28.82, ["Neon"] = 4.44, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 142.94, ["Mega"] = 40.27, ["Mega|Ride"] = 48.57, ["Mega|Fly|Ride"] = 118.4}},
    ["rbxassetid://140434791311540"] = {name = "French Bulldog", prices = {["default"] = 68.87, ["Ride"] = 114.63, ["Fly|Ride"] = 533.36, ["Neon"] = 219.19, ["Neon|Ride"] = 280.9, ["Neon|Fly|Ride"] = 459.38, ["Mega"] = 787.5, ["Mega|Ride"] = 790.98, ["Mega|Fly|Ride"] = 840}},
    ["rbxassetid://5067924710"] = {name = "Monkey", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 18.36, ["Fly|Ride"] = 45.91, ["Neon"] = 10.5, ["Neon|Fly"] = 66.26, ["Neon|Ride"] = 21, ["Neon|Fly|Ride"] = 91.88, ["Mega"] = 91.88, ["Mega|Ride"] = 97.13, ["Mega|Fly|Ride"] = 196.69}},
    ["rbxassetid://73677246948616"] = {name = "Black Tiger", prices = {["default"] = 2.1, ["Fly|Ride"] = 154.54, ["Neon"] = 2.52, ["Neon|Ride"] = 27.92, ["Neon|Fly|Ride"] = 130.14, ["Mega"] = 15.75, ["Mega|Ride"] = 63.72, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://17662893972"] = {name = "Pretty Pony", prices = {["default"] = 39.37, ["Ride"] = 74.82, ["Neon"] = 212.35, ["Neon|Ride"] = 244.48, ["Neon|Fly|Ride"] = 300.57, ["Mega"] = 1138.05, ["Mega|Ride"] = 627.38, ["Mega|Fly|Ride"] = 702.19}},
    ["rbxassetid://16722908853"] = {name = "Dotted Eggy", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 57.61, ["Neon"] = 6.95, ["Neon|Ride"] = 230.62, ["Mega"] = 49.88, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 262.49}},
    ["rbxassetid://3409443896"] = {name = "Wild Boar", prices = {["default"] = 31.5, ["Ride"] = 57.28, ["Fly|Ride"] = 140.82, ["Neon"] = 348.5, ["Neon|Ride"] = 307.94, ["Mega|Ride"] = 1706.52, ["Mega|Fly|Ride"] = 958.86}},
    ["rbxassetid://12432807176"] = {name = "Possum", prices = {["default"] = 6.57, ["Ride"] = 51.19, ["Neon"] = 56.75, ["Neon|Ride"] = 56.44, ["Mega"] = 194.92, ["Mega|Ride"] = 182.44, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://94550121082603"] = {name = "Lionfish", prices = {["default"] = 2.63, ["Ride"] = 26.25, ["Neon"] = 11.82, ["Neon|Ride"] = 126.94, ["Neon|Fly|Ride"] = 406.88, ["Mega"] = 98.44, ["Mega|Ride"] = 251.72, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15096097714"] = {name = "Evil Rock", prices = {["default"] = 22.29, ["Ride"] = 69.88, ["Fly|Ride"] = 328.13, ["Neon"] = 183.38, ["Mega"] = 393.75, ["Mega|Ride"] = 2598.75}},
    ["rbxassetid://117664495619345"] = {name = "Fire Foal", prices = {["default"] = 2.1, ["Fly"] = 106.65, ["Ride"] = 27.68, ["Fly|Ride"] = 239.39, ["Neon"] = 3.75, ["Neon|Ride"] = 37.34, ["Neon|Fly|Ride"] = 168, ["Mega"] = 45.88, ["Mega|Ride"] = 80.57, ["Mega|Fly|Ride"] = 135.47}},
    ["rbxassetid://8938701683"] = {name = "Red Cardinal", prices = {["default"] = 2.1, ["Fly"] = 57.6, ["Ride"] = 23.62, ["Fly|Ride"] = 38.99, ["Neon"] = 52.5, ["Neon|Ride"] = 64.02, ["Mega"] = 118.13}},
    ["rbxassetid://12489700965"] = {name = "Tarsier", prices = {["default"] = 8.54, ["Ride"] = 25.51, ["Fly|Ride"] = 154.54, ["Neon"] = 32.78, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 217.88, ["Mega"] = 255.98, ["Mega|Ride"] = 210, ["Mega|Fly|Ride"] = 406.95}},
    ["rbxassetid://11765322595"] = {name = "Gingerbread Reindeer", prices = {["default"] = 10.5, ["Ride"] = 32.82, ["Fly|Ride"] = 99.8, ["Neon"] = 57.17, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 142.94, ["Mega"] = 382.12, ["Mega|Ride"] = 384.57, ["Mega|Fly|Ride"] = 399}},
    ["rbxassetid://16382424275"] = {name = "Nautilus", prices = {["default"] = 30.48, ["Fly"] = 77.25, ["Ride"] = 32.82, ["Fly|Ride"] = 55.13, ["Neon"] = 103.69, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 108.94, ["Mega"] = 422.38, ["Mega|Ride"] = 280.88, ["Mega|Fly|Ride"] = 772.86}},
    ["rbxassetid://93997399823425"] = {name = "Chocolate Dutch Guinea Pig", prices = {["default"] = 64.04, ["Ride"] = 99.75, ["Fly|Ride"] = 258.57, ["Neon"] = 240.77, ["Neon|Ride"] = 288.75, ["Neon|Fly|Ride"] = 380.63, ["Mega"] = 1050, ["Mega|Ride"] = 1102.5, ["Mega|Fly|Ride"] = 1085.88}},
    ["rbxassetid://75866760046580"] = {name = "Skelebat", prices = {["default"] = 3.94, ["Ride"] = 39.22, ["Fly|Ride"] = 262.5, ["Neon"] = 9.19, ["Neon|Fly"] = 57.62, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 319.4, ["Mega"] = 77.32, ["Mega|Ride"] = 116.6, ["Mega|Fly|Ride"] = 272.55}},
    ["rbxassetid://111661922676557"] = {name = "Momma Moose", prices = {["default"] = 8.55, ["Ride"] = 28.88, ["Fly|Ride"] = 65.63, ["Neon"] = 31.15, ["Neon|Ride"] = 80, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 154.52, ["Mega|Fly"] = 284.79}},
    ["rbxassetid://17059860310"] = {name = "Elasmosaurus", prices = {["default"] = 10.5, ["Ride"] = 22.95, ["Fly|Ride"] = 1422.99, ["Neon"] = 52.45, ["Neon|Ride"] = 67.18, ["Neon|Fly|Ride"] = 158.11, ["Mega|Ride"] = 398.91, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://10306934599"] = {name = "Camel", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 15.75, ["Fly|Ride"] = 32.82, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 14.44, ["Neon|Fly|Ride"] = 41.25, ["Mega"] = 11.15, ["Mega|Fly"] = 77.26, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 91.35}},
    ["rbxassetid://13104107016"] = {name = "Puffer Fish", prices = {["default"] = 55.18, ["Ride"] = 108.39, ["Fly|Ride"] = 285.23, ["Neon"] = 223.13, ["Neon|Fly"] = 2418.21, ["Neon|Ride"] = 255.94, ["Neon|Fly|Ride"] = 498.1, ["Mega"] = 938.59, ["Mega|Ride"] = 787.5, ["Mega|Fly|Ride"] = 931.88}},
    ["rbxassetid://17183022910"] = {name = "Mole", prices = {["default"] = 2.1, ["Fly"] = 21, ["Fly|Ride"] = 72.19, ["Neon"] = 3.94, ["Neon|Ride"] = 185.6, ["Mega"] = 46.13, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://5721844051"] = {name = "Stegosaurus", prices = {["default"] = 2.1, ["Fly"] = 28.49, ["Ride"] = 21, ["Fly|Ride"] = 64, ["Neon"] = 24.94, ["Neon|Ride"] = 61.69, ["Neon|Fly|Ride"] = 54.49, ["Mega"] = 134.37, ["Mega|Ride"] = 115.32, ["Mega|Fly|Ride"] = 410.17}},
    ["rbxassetid://114921997566126"] = {name = "S'mores Raccoon", prices = {["default"] = 73.5, ["Ride"] = 118.11, ["Neon"] = 223.13, ["Neon|Ride"] = 314.7, ["Mega"] = 800.63, ["Mega|Ride"] = 903, ["Mega|Fly|Ride"] = 1168.13}},
    ["rbxassetid://93038040448121"] = {name = "Nurse Shark", prices = {["default"] = 2.1, ["Ride"] = 36.75, ["Neon"] = 7.86, ["Neon|Ride"] = 1417.21, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 49.79, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 142.94, ["Mega|Fly|Ride"] = 236.93}},
    ["rbxassetid://13936750528"] = {name = "River", prices = {["default"] = 9.02}},
    ["rbxassetid://103142927308458"] = {name = "Black-Footed Ferret", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 65.63, ["Fly|Ride"] = 262.47, ["Neon"] = 6.57, ["Neon|Ride"] = 32.55, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 28.67, ["Mega|Ride"] = 105.11, ["Mega|Fly|Ride"] = 369.05}},
    ["rbxassetid://3199974219"] = {name = "Pet Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://13803784751"] = {name = "Happy Clam", prices = {["default"] = 120.38, ["Ride"] = 230.58, ["Fly|Ride"] = 289.47, ["Neon"] = 638.96, ["Neon|Ride"] = 786.19, ["Neon|Fly|Ride"] = 723.14, ["Mega|Ride"] = 2921.81, ["Mega|Fly|Ride"] = 2296.88}},
    ["rbxassetid://13665210525"] = {name = "Warthog", prices = {["default"] = 3.82, ["Ride"] = 52.5, ["Neon"] = 18.38, ["Neon|Ride"] = 61.64, ["Mega"] = 131.25, ["Mega|Ride"] = 157.5}},
    ["rbxassetid://18515939072"] = {name = "Black Marlin", prices = {["default"] = 2.63, ["Fly"] = 71.47, ["Ride"] = 23.07, ["Neon"] = 6.57, ["Neon|Ride"] = 23.41, ["Neon|Fly|Ride"] = 89.6, ["Mega"] = 26.25, ["Mega|Ride"] = 99.8, ["Mega|Fly|Ride"] = 227.07}},
    ["rbxassetid://16075008092"] = {name = "Fanghorn Tortoise", prices = {["default"] = 5.25, ["Fly"] = 131.25, ["Ride"] = 26.25, ["Neon"] = 36.68, ["Neon|Ride"] = 39.38, ["Mega"] = 341.32, ["Mega|Ride"] = 319.98, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://8566684181"] = {name = "Giant Black Scarab", prices = {["default"] = 10.17, ["Fly"] = 75.17, ["Ride"] = 21.35, ["Fly|Ride"] = 39.38, ["Neon"] = 40.38, ["Neon|Ride"] = 91.75, ["Neon|Fly|Ride"] = 255.98, ["Mega"] = 393.75, ["Mega|Ride"] = 383.98, ["Mega|Fly|Ride"] = 328.13}},
    ["rbxassetid://118691035196137"] = {name = "Shiver Wolf", prices = {["default"] = 47.25, ["Ride"] = 56.44, ["Neon"] = 128.34, ["Neon|Ride"] = 170.69, ["Neon|Fly|Ride"] = 283.5, ["Mega"] = 460.77, ["Mega|Ride"] = 419.99, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://3743735223"] = {name = "Brown Bear", prices = {["default"] = 118.11, ["Fly"] = 154.5, ["Ride"] = 192.94, ["Fly|Ride"] = 208.69, ["Neon"] = 597.36, ["Neon|Ride"] = 432.7, ["Neon|Fly|Ride"] = 623.44, ["Mega|Fly|Ride"] = 1968.75}},
    ["rbxassetid://3934251801"] = {name = "Sloth", prices = {["default"] = 3.93, ["Fly"] = 24.54, ["Ride"] = 12.85, ["Fly|Ride"] = 37.62, ["Neon"] = 35.43, ["Neon|Fly"] = 98.44, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 86.94, ["Mega|Ride"] = 314.65, ["Mega|Fly|Ride"] = 279.38}},
    ["rbxassetid://12139338880"] = {name = "Frogspawn", prices = {["default"] = 4.29, ["Fly|Ride"] = 142.95, ["Neon"] = 13.13, ["Neon|Ride"] = 41.53, ["Mega"] = 145.69, ["Mega|Ride"] = 157.33, ["Mega|Fly|Ride"] = 483.13}},
    ["rbxassetid://8070926551"] = {name = "Snow Leopard", prices = {["default"] = 7.96, ["Fly"] = 13.12, ["Ride"] = 72.12, ["Neon"] = 76.13, ["Mega"] = 569.57, ["Mega|Ride"] = 406.88, ["Mega|Fly|Ride"] = 540.77}},
    ["rbxassetid://76712147705770"] = {name = "Tuxedo Cat", prices = {["default"] = 34.33, ["Ride"] = 64.97, ["Fly|Ride"] = 59.07, ["Neon"] = 157.49, ["Neon|Ride"] = 183.75, ["Neon|Fly|Ride"] = 249.38, ["Mega"] = 825.55, ["Mega|Ride"] = 728.44, ["Mega|Fly|Ride"] = 630}},
    ["rbxassetid://15685468962"] = {name = "Tasmanian Devil", prices = {["default"] = 16.06, ["Ride"] = 210, ["Neon"] = 131.25, ["Neon|Ride"] = 157.89, ["Mega"] = 339.94, ["Mega|Ride"] = 380.63, ["Mega|Fly|Ride"] = 615.74}},
    ["rbxassetid://123288277753363"] = {name = "Tri-horned Treehopper", prices = {["default"] = 308.44, ["Ride"] = 367.5, ["Fly|Ride"] = 385.19, ["Neon"] = 1312.5, ["Neon|Ride"] = 1050, ["Mega"] = 5404.31}},
    ["rbxassetid://6060987821"] = {name = "Yeti", prices = {["default"] = 26.24, ["Fly"] = 28.88, ["Ride"] = 31.08, ["Fly|Ride"] = 72.19, ["Neon"] = 190.97, ["Neon|Ride"] = 161.09, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 1019.82, ["Mega|Ride"] = 746.61, ["Mega|Fly|Ride"] = 527.33}},
    ["rbxassetid://9549841158"] = {name = "Zebra", prices = {["default"] = 2.1, ["Fly"] = 28.81, ["Ride"] = 16.01, ["Fly|Ride"] = 50.13, ["Neon"] = 2.1, ["Neon|Fly"] = 39.38, ["Neon|Ride"] = 16.4, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 14.91, ["Mega|Ride"] = 30.19, ["Mega|Fly|Ride"] = 87.78}},
    ["rbxassetid://13883282884"] = {name = "Hermit Crab", prices = {["default"] = 2.63, ["Ride"] = 52.41, ["Neon"] = 21.35, ["Neon|Ride"] = 70.42, ["Neon|Fly|Ride"] = 199.46, ["Mega"] = 105, ["Mega|Ride"] = 166.69, ["Mega|Fly|Ride"] = 383.92}},
    ["rbxassetid://92626539723202"] = {name = "Sea Angel", prices = {["default"] = 3.89, ["Ride"] = 32.82, ["Fly|Ride"] = 100.09, ["Neon"] = 12.59, ["Neon|Ride"] = 76.86, ["Neon|Fly|Ride"] = 122.49, ["Mega"] = 123.39, ["Mega|Fly"] = 569.57, ["Mega|Ride"] = 113.07, ["Mega|Fly|Ride"] = 341.32}},
    ["rbxassetid://15848329383"] = {name = "Jellyfish", prices = {["default"] = 401.22, ["Fly"] = 576.42, ["Ride"] = 415.17, ["Fly|Ride"] = 459.38, ["Neon"] = 2133.41, ["Neon|Ride"] = 1443.75, ["Neon|Fly|Ride"] = 1691.52, ["Mega|Ride"] = 6399.41, ["Mega|Fly|Ride"] = 5034.75}},
    ["rbxassetid://5721843846"] = {name = "Sabertooth", prices = {["default"] = 2.1, ["Fly"] = 71.47, ["Ride"] = 15.75, ["Fly|Ride"] = 67.2, ["Neon"] = 21.36, ["Neon|Ride"] = 28.82, ["Neon|Fly|Ride"] = 81.38, ["Mega"] = 196.88, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 314.35}},
    ["rbxassetid://9475753090"] = {name = "Albatross", prices = {["default"] = 3.81, ["Fly"] = 21.21, ["Ride"] = 17.09, ["Fly|Ride"] = 57.75, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 196.88, ["Mega"] = 294.38, ["Mega|Fly"] = 291.38, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 853.13}},
    ["rbxassetid://96894173636082"] = {name = "Clementine Owl", prices = {["default"] = 5.25, ["Fly"] = 71.51, ["Ride"] = 30.19, ["Fly|Ride"] = 154.54, ["Neon"] = 17.31, ["Neon|Fly"] = 78.75, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 105.6, ["Mega"] = 112.73, ["Mega|Fly"] = 164.27, ["Mega|Ride"] = 111.56, ["Mega|Fly|Ride"] = 292.89}},
    ["rbxassetid://10318105683"] = {name = "Orange Butterfly", prices = {["default"] = 53.34, ["Fly"] = 94.5, ["Ride"] = 52.5, ["Fly|Ride"] = 103.84, ["Neon"] = 139.75, ["Mega"] = 643.16, ["Mega|Ride"] = 610.09, ["Mega|Fly|Ride"] = 603.75}},
    ["rbxassetid://15937689999"] = {name = "Rattlesnake", prices = {["default"] = 2.1, ["Ride"] = 28.04, ["Fly|Ride"] = 57.62, ["Neon"] = 12.47, ["Neon|Fly|Ride"] = 210, ["Mega"] = 93.86, ["Mega|Fly"] = 262.5, ["Mega|Ride"] = 183.46, ["Mega|Fly|Ride"] = 849.85}},
    ["rbxassetid://10971808447"] = {name = "Evil Basilisk", prices = {["default"] = 5.24, ["Fly"] = 52.5, ["Ride"] = 23.39, ["Fly|Ride"] = 75.75, ["Neon"] = 121.04, ["Neon|Ride"] = 157.5, ["Neon|Fly|Ride"] = 92.26, ["Mega"] = 711.38, ["Mega|Ride"] = 569.57, ["Mega|Fly|Ride"] = 780.94}},
    ["rbxassetid://99104623628550"] = {name = "Snorgle", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 19.69, ["Fly|Ride"] = 284.83, ["Neon"] = 3.92, ["Neon|Ride"] = 51.22, ["Neon|Fly|Ride"] = 99.75, ["Mega"] = 26.25, ["Mega|Ride"] = 69.57, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://136705425555561"] = {name = "Emperor Shrimp", prices = {["default"] = 6.57, ["Ride"] = 1319.2, ["Neon"] = 71.48, ["Mega"] = 255.98}},
    ["rbxassetid://14398819258"] = {name = "Longhorn Cow", prices = {["default"] = 14.21, ["Ride"] = 19.69, ["Neon"] = 30.19, ["Neon|Ride"] = 151.09, ["Mega"] = 223.13, ["Mega|Ride"] = 314.65, ["Mega|Fly|Ride"] = 567.42}},
    ["rbxassetid://4708551284"] = {name = "Koala", prices = {["default"] = 11.58, ["Fly"] = 36.27, ["Ride"] = 26.25, ["Fly|Ride"] = 55.2, ["Neon"] = 45.91, ["Neon|Fly"] = 71.48, ["Neon|Ride"] = 58.99, ["Neon|Fly|Ride"] = 103.95, ["Mega"] = 615.74, ["Mega|Ride"] = 311.05, ["Mega|Fly|Ride"] = 337.39}},
    ["rbxassetid://4115249264"] = {name = "Zombie Buffalo", prices = {["default"] = 177.19, ["Fly"] = 307.88, ["Ride"] = 188.03, ["Fly|Ride"] = 203.44, ["Neon"] = 706.13, ["Neon|Ride"] = 805.38, ["Neon|Fly|Ride"] = 656.25, ["Mega|Fly|Ride"] = 4011}},
    ["rbxassetid://8939633862"] = {name = "Salamander", prices = {["default"] = 2.1, ["Ride"] = 18.38, ["Fly|Ride"] = 56.96, ["Neon"] = 36.18, ["Neon|Ride"] = 36.28, ["Neon|Fly|Ride"] = 130.6, ["Mega"] = 200.65, ["Mega|Ride"] = 284.28, ["Mega|Fly|Ride"] = 304.42}},
    ["rbxassetid://7734902431"] = {name = "Halloween White Mummy Cat", prices = {["default"] = 3.28, ["Fly"] = 71.48, ["Ride"] = 21.05, ["Neon"] = 11.81, ["Neon|Ride"] = 273.06, ["Neon|Fly|Ride"] = 142.8, ["Mega"] = 144.38, ["Mega|Ride"] = 260.54, ["Mega|Fly|Ride"] = 393.1}},
    ["rbxassetid://115869632070663"] = {name = "Snowball Pug", prices = {["default"] = 32.69, ["Ride"] = 98.44, ["Fly|Ride"] = 196.88, ["Neon"] = 65.63, ["Neon|Ride"] = 131.14, ["Neon|Fly|Ride"] = 315, ["Mega"] = 307.13, ["Mega|Ride"] = 341.25, ["Mega|Fly|Ride"] = 406.88}},
    ["rbxassetid://8077189379"] = {name = "Husky", prices = {["default"] = 45.76, ["Fly"] = 393.75, ["Ride"] = 72.49, ["Fly|Ride"] = 131.25, ["Neon"] = 268.83, ["Neon|Ride"] = 228.37, ["Neon|Fly|Ride"] = 341.32, ["Mega|Ride"] = 1050, ["Mega|Fly|Ride"] = 1210.56}},
    ["rbxassetid://98003529163435"] = {name = "Maine Coon", prices = {["default"] = 12.07, ["Ride"] = 57.32, ["Fly|Ride"] = 103.69, ["Neon"] = 34.16, ["Neon|Ride"] = 99.75, ["Neon|Fly|Ride"] = 367.5, ["Mega"] = 154.2, ["Mega|Fly"] = 474.65, ["Mega|Ride"] = 183.75, ["Mega|Fly|Ride"] = 363.57}},
    ["rbxassetid://12488273089"] = {name = "Yellow-lipped Sea Krait", prices = {["default"] = 2.63, ["Ride"] = 16.01, ["Fly|Ride"] = 59.07, ["Neon"] = 9.19, ["Neon|Ride"] = 33.5, ["Mega"] = 284.79, ["Mega|Fly|Ride"] = 252}},
    ["rbxassetid://96760582519875"] = {name = "Cozy Mistletroll", prices = {["default"] = 6.54, ["Ride"] = 56.44, ["Fly|Ride"] = 426.69, ["Neon"] = 23.04, ["Neon|Ride"] = 76.49, ["Neon|Fly|Ride"] = 136.49, ["Mega"] = 110.25, ["Mega|Fly"] = 284.79, ["Mega|Ride"] = 151.91, ["Mega|Fly|Ride"] = 315}},
    ["rbxassetid://85229142142232"] = {name = "Bunny Swirl", prices = {["default"] = 63.63, ["Fly"] = 78.75, ["Ride"] = 84.04, ["Fly|Ride"] = 183.75, ["Neon"] = 142.94, ["Neon|Ride"] = 212.8, ["Neon|Fly|Ride"] = 307.79, ["Mega"] = 569.57, ["Mega|Ride"] = 451.5, ["Mega|Fly|Ride"] = 549.94}},
    ["rbxassetid://121192022038625"] = {name = "Stygian Owl", prices = {["default"] = 3.84, ["Neon"] = 6.3, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 91.87, ["Neon|Fly|Ride"] = 212.26, ["Mega"] = 51.14, ["Mega|Ride"] = 118.01, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://83732262844708"] = {name = "Pain au Chat", prices = {["default"] = 4.14, ["Ride"] = 212.24, ["Neon"] = 41.97, ["Neon|Ride"] = 711.51, ["Neon|Fly|Ride"] = 426.64, ["Mega"] = 206.07, ["Mega|Ride"] = 354.38, ["Mega|Fly|Ride"] = 426.64}},
    ["rbxassetid://12792506715"] = {name = "Goose", prices = {["default"] = 1312.5, ["Fly"] = 1849.44, ["Ride"] = 1115.63, ["Fly|Ride"] = 1443.75, ["Neon|Ride"] = 4307.35, ["Neon|Fly|Ride"] = 3279.94, ["Mega|Ride"] = 12656.97, ["Mega|Fly|Ride"] = 13661.82}},
    ["rbxassetid://12779257292"] = {name = "Pudding Cat", prices = {["default"] = 11.8, ["Ride"] = 61.87, ["Neon"] = 65.63, ["Neon|Ride"] = 157.89, ["Neon|Fly|Ride"] = 154.52, ["Mega"] = 281.53, ["Mega|Ride"] = 234.94, ["Mega|Fly|Ride"] = 339.94}},
    ["rbxassetid://83376259738301"] = {name = "Mrs. Whiskerpips", prices = {["default"] = 4.62, ["Fly"] = 142.92, ["Ride"] = 27.75, ["Fly|Ride"] = 93.89, ["Neon"] = 10.5, ["Neon|Fly"] = 31.01, ["Neon|Ride"] = 39.01, ["Neon|Fly|Ride"] = 65.63, ["Mega"] = 140.8, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 118.13}},
    ["rbxassetid://110894046614323"] = {name = "Partridge", prices = {["default"] = 9.18, ["Ride"] = 70.82, ["Neon"] = 91.11, ["Mega"] = 853.27, ["Mega|Ride"] = 385.88, ["Mega|Fly|Ride"] = 426.64}},
    ["rbxassetid://114034119324343"] = {name = "Muskrat", prices = {["default"] = 2.1, ["Fly"] = 29.99, ["Ride"] = 23.59, ["Fly|Ride"] = 78.75, ["Neon"] = 2.1, ["Neon|Ride"] = 21, ["Mega"] = 12.59, ["Mega|Ride"] = 57.64, ["Mega|Fly|Ride"] = 98.96}},
    ["rbxassetid://15547904644"] = {name = "Harp Seal", prices = {["default"] = 75.54, ["Ride"] = 129.94, ["Fly|Ride"] = 242.5, ["Neon"] = 326.82, ["Neon|Ride"] = 508.59, ["Neon|Fly|Ride"] = 544.79, ["Mega"] = 1049.98, ["Mega|Ride"] = 1008, ["Mega|Fly|Ride"] = 1050}},
    ["rbxassetid://14978702254"] = {name = "Scarecrow Cat", prices = {["default"] = 3.94, ["Ride"] = 31.14, ["Fly|Ride"] = 131.25, ["Neon"] = 22.23, ["Neon|Ride"] = 84, ["Mega"] = 157.86, ["Mega|Ride"] = 220.82, ["Mega|Fly|Ride"] = 247.46}},
    ["rbxassetid://95871612352029"] = {name = "Cold Cube", prices = {["default"] = 2.63, ["Ride"] = 22.32, ["Neon"] = 9.19, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 114.63, ["Mega|Ride"] = 120.75, ["Mega|Fly|Ride"] = 259.56}},
    ["rbxassetid://114456035353449"] = {name = "Bauble Buddies", prices = {["default"] = 28.86, ["Fly"] = 65.63, ["Ride"] = 38.07, ["Fly|Ride"] = 258.16, ["Neon"] = 78.75, ["Neon|Ride"] = 114.15, ["Neon|Fly|Ride"] = 215.31, ["Mega"] = 308.7, ["Mega|Ride"] = 307.88, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://15383967605"] = {name = "Gingerbread Mouse", prices = {["default"] = 3.93, ["Fly"] = 170.63, ["Ride"] = 31.5, ["Fly|Ride"] = 71.47, ["Neon"] = 35.44, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 199.8, ["Mega"] = 170.66, ["Mega|Ride"] = 150.94, ["Mega|Fly|Ride"] = 415.98}},
    ["rbxassetid://11767069383"] = {name = "Woolly Rhino", prices = {["default"] = 40.94, ["Neon"] = 398.95, ["Neon|Ride"] = 933.19, ["Neon|Fly|Ride"] = 889.23, ["Mega"] = 1312.5, ["Mega|Ride"] = 1018.59, ["Mega|Fly|Ride"] = 1383.66}},
    ["rbxassetid://95133623103638"] = {name = "Samoyed", prices = {["default"] = 3.93, ["Ride"] = 67.6, ["Neon"] = 15.1, ["Neon|Ride"] = 83.06, ["Neon|Fly|Ride"] = 138.67, ["Mega"] = 70.71, ["Mega|Ride"] = 106.67, ["Mega|Fly|Ride"] = 229.27}},
    ["rbxassetid://8071236757"] = {name = "St Bernard", prices = {["default"] = 6.07, ["Fly"] = 65.63, ["Ride"] = 27.75, ["Fly|Ride"] = 49.09, ["Neon"] = 66.66, ["Neon|Ride"] = 76.82, ["Neon|Fly|Ride"] = 122.24, ["Mega"] = 347.82, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 367.5}},
    ["rbxassetid://14276930615"] = {name = "Alley Cat", prices = {["default"] = 98.44, ["Ride"] = 140.44, ["Fly|Ride"] = 246.5, ["Neon"] = 417.37, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 577.5, ["Mega|Ride"] = 2559.78, ["Mega|Fly|Ride"] = 2342.2}},
    ["rbxassetid://6498256417"] = {name = "Dolphin", prices = {["default"] = 2.1, ["Ride"] = 15.74, ["Fly|Ride"] = 32.82, ["Neon"] = 15.64, ["Neon|Fly"] = 65.63, ["Neon|Ride"] = 25.62, ["Neon|Fly|Ride"] = 68.29, ["Mega"] = 128, ["Mega|Ride"] = 99.18, ["Mega|Fly|Ride"] = 181.52}},
    ["rbxassetid://7734900468"] = {name = "Halloween White Skeleton Dog", prices = {["default"] = 3.15, ["Fly"] = 52.59, ["Ride"] = 21.88, ["Fly|Ride"] = 38.96, ["Neon"] = 23.6, ["Neon|Ride"] = 31.15, ["Neon|Fly|Ride"] = 105, ["Mega"] = 157.5, ["Mega|Ride"] = 157.86, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://9982202041"] = {name = "Poodle", prices = {["default"] = 2.1, ["Fly"] = 18.36, ["Ride"] = 15.75, ["Fly|Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Fly"] = 22.97, ["Neon|Ride"] = 15.74, ["Neon|Fly|Ride"] = 42.52, ["Mega"] = 10.49, ["Mega|Ride"] = 26.25, ["Mega|Fly|Ride"] = 85.35}},
    ["rbxassetid://73671766703168"] = {name = "Pilot Gull", prices = {["default"] = 2.1, ["Fly"] = 38.59, ["Ride"] = 15.75, ["Neon"] = 3.29, ["Neon|Ride"] = 42.69, ["Neon|Fly|Ride"] = 77.26, ["Mega"] = 13.12, ["Mega|Fly"] = 85.35, ["Mega|Ride"] = 57.61, ["Mega|Fly|Ride"] = 142.94}},
    ["rbxassetid://14146127209"] = {name = "Indian Leopard", prices = {["default"] = 2.63, ["Fly"] = 133.74, ["Ride"] = 42.67, ["Neon"] = 11.81, ["Neon|Ride"] = 64.32, ["Mega"] = 147, ["Mega|Ride"] = 211.2, ["Mega|Fly|Ride"] = 484.24}},
    ["rbxassetid://113558592714438"] = {name = "Seabed Creeper", prices = {["default"] = 42, ["Ride"] = 142.92, ["Neon"] = 126, ["Neon|Ride"] = 656.25, ["Neon|Fly|Ride"] = 630, ["Mega"] = 461.23, ["Mega|Ride"] = 569.57}},
    ["rbxassetid://4281674713"] = {name = "Bee", prices = {["default"] = 2.1, ["Fly"] = 17.07, ["Ride"] = 16.58, ["Fly|Ride"] = 35.43, ["Neon"] = 10.5, ["Neon|Fly"] = 33.08, ["Neon|Ride"] = 21.48, ["Neon|Fly|Ride"] = 45.94, ["Mega"] = 116.57, ["Mega|Fly"] = 213.32, ["Mega|Ride"] = 114.14, ["Mega|Fly|Ride"] = 141.88}},
    ["rbxassetid://5862774392"] = {name = "Bat", prices = {["default"] = 3.29, ["Fly"] = 27.57, ["Ride"] = 27.57, ["Fly|Ride"] = 58.47, ["Neon"] = 11.8, ["Neon|Fly"] = 42, ["Neon|Ride"] = 23.63, ["Neon|Fly|Ride"] = 56.01, ["Mega"] = 108.94, ["Mega|Fly"] = 185.6, ["Mega|Ride"] = 98.44, ["Mega|Fly|Ride"] = 172.41}},
    ["rbxassetid://18223359092"] = {name = "Birthday Butterfly 2024", prices = {["default"] = 5.25, ["Fly"] = 129.94, ["Ride"] = 28.81, ["Fly|Ride"] = 115.71, ["Neon"] = 7.88, ["Neon|Ride"] = 31.49, ["Neon|Fly|Ride"] = 132.26, ["Mega"] = 93.85, ["Mega|Fly"] = 213.44, ["Mega|Ride"] = 98.4, ["Mega|Fly|Ride"] = 184.5}},
    ["rbxassetid://17822765706"] = {name = "Pink Betta Fish", prices = {["default"] = 8.59, ["Fly"] = 78.75, ["Ride"] = 131.25, ["Fly|Ride"] = 85.32, ["Neon"] = 76.13, ["Neon|Ride"] = 92.09, ["Neon|Fly|Ride"] = 199.11, ["Mega"] = 253.86, ["Mega|Ride"] = 273, ["Mega|Fly|Ride"] = 356.25}},
    ["rbxassetid://14146174264"] = {name = "Rock Pigeon", prices = {["default"] = 6.33, ["Neon"] = 81.03, ["Mega"] = 235.73, ["Mega|Ride"] = 420, ["Mega|Fly|Ride"] = 615.74}},
    ["rbxassetid://11758575946"] = {name = "Water Moon Bear", prices = {["default"] = 3.75, ["Fly"] = 62.2, ["Ride"] = 18.15, ["Fly|Ride"] = 61.58, ["Neon"] = 14.11, ["Neon|Fly"] = 196.65, ["Neon|Ride"] = 60.82, ["Neon|Fly|Ride"] = 105, ["Mega"] = 284.79, ["Mega|Ride"] = 408.19, ["Mega|Fly|Ride"] = 320.25}},
    ["rbxassetid://6498256132"] = {name = "Seahorse", prices = {["default"] = 2.1, ["Ride"] = 15.96, ["Fly|Ride"] = 46.08, ["Neon"] = 15.74, ["Neon|Fly"] = 77.27, ["Neon|Ride"] = 28.88, ["Neon|Fly|Ride"] = 142.94, ["Mega"] = 142.94, ["Mega|Ride"] = 160, ["Mega|Fly|Ride"] = 131.25}},
    ["rbxassetid://13664973582"] = {name = "Many Mackerel", prices = {["default"] = 174.57, ["Fly"] = 393.75, ["Ride"] = 223.67, ["Fly|Ride"] = 236.25, ["Neon"] = 1785, ["Neon|Ride"] = 879.93, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 3661.88}},
    ["rbxassetid://114806716799554"] = {name = "Ringmaster Gibbon", prices = {["default"] = 5.16, ["Fly|Ride"] = 106.68, ["Neon"] = 15.99, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 102.4, ["Mega|Ride"] = 307.88}},
    ["rbxassetid://14360917588"] = {name = "Magma Moose", prices = {["default"] = 3.84, ["Ride"] = 26.25, ["Fly|Ride"] = 72.56, ["Neon"] = 15.1, ["Neon|Ride"] = 57.75, ["Neon|Fly|Ride"] = 106.66, ["Mega"] = 141.75, ["Mega|Fly"] = 284.79, ["Mega|Ride"] = 195.2, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://18957942216"] = {name = "Starhopper", prices = {["default"] = 6.56, ["Ride"] = 33.07, ["Fly|Ride"] = 142.95, ["Neon"] = 40.69, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 639.96, ["Mega"] = 276.74, ["Mega|Ride"] = 315, ["Mega|Fly|Ride"] = 944.35}},
    ["rbxassetid://3181727071"] = {name = "Puma", prices = {["default"] = 2.1, ["Fly"] = 23.47, ["Ride"] = 15.72, ["Fly|Ride"] = 34.47, ["Neon"] = 2.1, ["Neon|Fly"] = 21.35, ["Neon|Ride"] = 15.89, ["Neon|Fly|Ride"] = 42, ["Mega"] = 16.02, ["Mega|Fly"] = 84, ["Mega|Ride"] = 35.59, ["Mega|Fly|Ride"] = 95.55}},
    ["rbxassetid://4841039508"] = {name = "Rock", prices = {["default"] = 4.92, ["Fly"] = 31.5, ["Ride"] = 21.35, ["Fly|Ride"] = 131.25, ["Neon"] = 17.31, ["Neon|Ride"] = 42, ["Neon|Fly|Ride"] = 85.35, ["Mega"] = 141.48, ["Mega|Ride"] = 92.26, ["Mega|Fly|Ride"] = 181.13}},
    ["rbxassetid://94235745630523"] = {name = "Rainbow Trout", prices = {["default"] = 5.24, ["Ride"] = 65.63, ["Neon"] = 10.68, ["Neon|Ride"] = 283.76, ["Neon|Fly|Ride"] = 393.75, ["Mega"] = 33.43, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://4440867249"] = {name = "Llama", prices = {["default"] = 69.57, ["Fly"] = 142.92, ["Ride"] = 79.29, ["Fly|Ride"] = 131.25, ["Neon|Ride"] = 426.69, ["Neon|Fly|Ride"] = 443.63, ["Mega|Ride"] = 3557.02, ["Mega|Fly|Ride"] = 1706.25}},
    ["rbxassetid://11571113805"] = {name = "Bloodhound", prices = {["default"] = 6.5, ["Fly"] = 78.75, ["Fly|Ride"] = 142.95, ["Neon"] = 100.28, ["Neon|Ride"] = 65.75, ["Neon|Fly|Ride"] = 100.27, ["Mega"] = 126.24, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 456.75}},
    ["rbxassetid://78423968285099"] = {name = "Wren", prices = {["default"] = 2.1, ["Ride"] = 71.47, ["Fly|Ride"] = 142.95, ["Neon"] = 6.57, ["Neon|Fly|Ride"] = 517.73, ["Mega"] = 77.26, ["Mega|Ride"] = 126, ["Mega|Fly|Ride"] = 381.94}},
    ["rbxassetid://110871792705214"] = {name = "Burger Bear", prices = {["default"] = 51.19, ["Fly"] = 142.92, ["Ride"] = 84.83, ["Fly|Ride"] = 131.25, ["Neon"] = 154.72, ["Neon|Ride"] = 208.28, ["Neon|Fly|Ride"] = 328.13, ["Mega"] = 507.97, ["Mega|Ride"] = 569.57, ["Mega|Fly|Ride"] = 662.96}},
    ["rbxassetid://3181727637"] = {name = "Fennec Fox", prices = {["default"] = 2.1, ["Fly"] = 13.11, ["Ride"] = 14.44, ["Fly|Ride"] = 320.02, ["Neon"] = 2.1, ["Neon|Fly"] = 16.02, ["Neon|Ride"] = 16.88, ["Neon|Fly|Ride"] = 34.69, ["Mega"] = 21.25, ["Mega|Ride"] = 29.56, ["Mega|Fly|Ride"] = 60.52}},
    ["rbxassetid://115530716039589"] = {name = "Milk Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 3.71, ["Neon|Ride"] = 28.84, ["Neon|Fly|Ride"] = 284.79, ["Mega"] = 19.21, ["Mega|Fly"] = 131.25, ["Mega|Ride"] = 55.62, ["Mega|Fly|Ride"] = 165.25}},
    ["rbxassetid://83001092186817"] = {name = "White Choccybunny", prices = {["default"] = 2.1, ["Ride"] = 39.38, ["Neon"] = 7.29, ["Neon|Ride"] = 69.28, ["Mega"] = 52.5, ["Mega|Ride"] = 114.08, ["Mega|Fly|Ride"] = 255.94}},
    ["rbxassetid://103795616446776"] = {name = "Waffle Wyrm", prices = {["default"] = 3.92, ["Fly"] = 56.47, ["Ride"] = 33.07, ["Fly|Ride"] = 143.07, ["Neon"] = 12.44, ["Neon|Ride"] = 39.38, ["Neon|Fly|Ride"] = 142.94, ["Mega"] = 91.88, ["Mega|Fly"] = 184.5, ["Mega|Ride"] = 99.64, ["Mega|Fly|Ride"] = 177.19}},
    ["rbxassetid://9982358951"] = {name = "Orangutan", prices = {["default"] = 2.1, ["Ride"] = 13.13, ["Fly|Ride"] = 42.73, ["Neon"] = 2.1, ["Neon|Fly"] = 15.84, ["Neon|Ride"] = 20.77, ["Neon|Fly|Ride"] = 54.41, ["Mega"] = 14.3, ["Mega|Ride"] = 35.44, ["Mega|Fly|Ride"] = 105}},
    ["rbxassetid://129021417712364"] = {name = "Kage Crow", prices = {["default"] = 6.82, ["Ride"] = 42, ["Fly|Ride"] = 142.95, ["Neon"] = 42.72, ["Neon|Fly"] = 184.53, ["Neon|Ride"] = 114.15, ["Neon|Fly|Ride"] = 142.94, ["Mega|Ride"] = 461.23, ["Mega|Fly|Ride"] = 407.4}},
    ["rbxassetid://4849941238"] = {name = "Hedgehog", prices = {["default"] = 2100, ["Fly"] = 2126.25, ["Ride"] = 2218.13, ["Fly|Ride"] = 2296.88, ["Neon|Ride"] = 7380.71, ["Neon|Fly|Ride"] = 7612.5, ["Mega|Fly|Ride"] = 22754.16}},
    ["rbxassetid://4800190144"] = {name = "Ginger Cat", prices = {["default"] = 2.1, ["Fly"] = 26.25, ["Ride"] = 15.59, ["Fly|Ride"] = 50.14, ["Neon"] = 6.39, ["Neon|Fly"] = 61.88, ["Neon|Ride"] = 24.19, ["Neon|Fly|Ride"] = 52.5, ["Mega"] = 65.63, ["Mega|Ride"] = 78.75, ["Mega|Fly|Ride"] = 146.87}},
    ["rbxassetid://18119333909"] = {name = "Rodeo Bull", prices = {["default"] = 9.23, ["Neon"] = 17.73, ["Neon|Ride"] = 33.08, ["Neon|Fly|Ride"] = 246.77, ["Mega"] = 118.13, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 639.96}},
    ["rbxassetid://11837080223"] = {name = "Highland Cow", prices = {["default"] = 27.76, ["Ride"] = 93.56, ["Fly|Ride"] = 154.54, ["Neon"] = 84, ["Neon|Ride"] = 118.13, ["Mega"] = 381.94, ["Mega|Ride"] = 435.62, ["Mega|Fly|Ride"] = 573.18}},
    ["rbxassetid://14398816006"] = {name = "Rooster", prices = {["default"] = 40.22, ["Ride"] = 175.88, ["Neon"] = 139.75, ["Mega"] = 583.43, ["Mega|Ride"] = 532.88, ["Mega|Fly|Ride"] = 774.38}},
    ["rbxassetid://3409444089"] = {name = "Hyena", prices = {["default"] = 131.25, ["Fly"] = 284.79, ["Ride"] = 175.76, ["Fly|Ride"] = 284.83, ["Neon"] = 1152.1, ["Neon|Ride"] = 774.38, ["Neon|Fly|Ride"] = 742.88, ["Mega"] = 6399.41, ["Mega|Fly|Ride"] = 3214.65}},
    ["rbxassetid://127067345833475"] = {name = "Hummingbird", prices = {["default"] = 4.29, ["Ride"] = 32.82, ["Fly|Ride"] = 96.02, ["Neon"] = 38.4, ["Neon|Fly"] = 36.28, ["Neon|Ride"] = 451.5, ["Neon|Fly|Ride"] = 115.5, ["Mega"] = 142.94, ["Mega|Fly"] = 149.33, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://130497948875084"] = {name = "Marabou Stork", prices = {["default"] = 2.63, ["Ride"] = 64, ["Neon"] = 12.7, ["Mega"] = 85.35, ["Mega|Ride"] = 196.88, ["Mega|Fly|Ride"] = 282.19}},
    ["rbxassetid://127017727552531"] = {name = "Angus Calf", prices = {["default"] = 2.1, ["Ride"] = 31.8, ["Fly|Ride"] = 100.31, ["Neon"] = 7.76, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 104.7, ["Mega"] = 65.58, ["Mega|Ride"] = 76.13, ["Mega|Fly|Ride"] = 213.94}},
    ["rbxassetid://12779130089"] = {name = "Sprout Snail", prices = {["default"] = 16.01, ["Neon"] = 327.5, ["Neon|Ride"] = 249.62, ["Mega"] = 461.23, ["Mega|Ride"] = 523.7, ["Mega|Fly|Ride"] = 262.5}},
    ["rbxassetid://117824155556510"] = {name = "Princess Mare", prices = {["default"] = 2.1, ["Ride"] = 52.5, ["Neon"] = 2.1, ["Neon|Ride"] = 26.25, ["Mega"] = 16.54, ["Mega|Ride"] = 100.27, ["Mega|Fly|Ride"] = 255.98}},
    ["rbxassetid://122766274014139"] = {name = "Gaelic Fae", prices = {["default"] = 78.75, ["Fly"] = 138.35, ["Ride"] = 133.88, ["Fly|Ride"] = 142.95, ["Neon"] = 452.82, ["Neon|Ride"] = 409.5, ["Neon|Fly|Ride"] = 425.58, ["Mega"] = 3937.5, ["Mega|Ride"] = 1209.5, ["Mega|Fly|Ride"] = 1433.25}},
    ["rbxassetid://17255807019"] = {name = "Weevil", prices = {["default"] = 2.1, ["Ride"] = 32.29, ["Neon"] = 6.42, ["Neon|Ride"] = 154.54, ["Neon|Fly|Ride"] = 284.79, ["Mega"] = 91.74, ["Mega|Ride"] = 123.38}},
    ["rbxassetid://3743720235"] = {name = "Capybara", prices = {["default"] = 65.61, ["Ride"] = 87.87, ["Fly|Ride"] = 128.02, ["Neon"] = 256.06, ["Neon|Ride"] = 557.52, ["Neon|Fly|Ride"] = 540.77, ["Mega"] = 1849.44, ["Mega|Ride"] = 2844.55, ["Mega|Fly|Ride"] = 1376.82}},
    ["rbxassetid://106815320234576"] = {name = "Ehecatl", prices = {["default"] = 2.1, ["Fly"] = 52.5, ["Ride"] = 17.05, ["Fly|Ride"] = 71.28, ["Neon"] = 3.92, ["Neon|Fly"] = 80.74, ["Neon|Ride"] = 39.38, ["Mega"] = 28.87, ["Mega|Ride"] = 136.07, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://110449571836616"] = {name = "Irish Setter", prices = {["default"] = 2.63, ["Ride"] = 2844.2, ["Neon"] = 14.69, ["Neon|Fly|Ride"] = 426.64, ["Mega"] = 66.83, ["Mega|Ride"] = 184.87, ["Mega|Fly|Ride"] = 299.25}},
    ["rbxassetid://93751644677101"] = {name = "Winter Doe", prices = {["default"] = 4.97, ["Ride"] = 39.38, ["Fly|Ride"] = 143.07, ["Neon"] = 31.34, ["Neon|Fly"] = 291.38, ["Neon|Ride"] = 44.63, ["Neon|Fly|Ride"] = 284.79, ["Mega"] = 107.63, ["Mega|Fly|Ride"] = 307.88}},
    ["rbxassetid://90667836208550"] = {name = "Munchkin Cat", prices = {["default"] = 367.5, ["Ride"] = 498.04, ["Fly|Ride"] = 502.56, ["Neon"] = 1076.25, ["Neon|Ride"] = 1069.09, ["Neon|Fly|Ride"] = 1279.69, ["Mega"] = 4052.97, ["Mega|Ride"] = 2690.63, ["Mega|Fly|Ride"] = 3132.35}},
    ["rbxassetid://3743734696"] = {name = "Rhino", prices = {["default"] = 32.82, ["Ride"] = 50.23, ["Fly|Ride"] = 101.3, ["Neon"] = 153.86, ["Neon|Ride"] = 186.38, ["Neon|Fly|Ride"] = 71.48, ["Mega"] = 1081.52, ["Mega|Ride"] = 937.53, ["Mega|Fly|Ride"] = 766.15}},
    ["rbxassetid://7734928397"] = {name = "Halloween Blue Scorpion", prices = {["default"] = 2.1, ["Fly"] = 39.38, ["Ride"] = 21.35, ["Fly|Ride"] = 91.88, ["Neon"] = 7.87, ["Neon|Ride"] = 20.77, ["Neon|Fly|Ride"] = 118.4, ["Mega"] = 46.13, ["Mega|Ride"] = 68.25, ["Mega|Fly|Ride"] = 196.88}},
    ["rbxassetid://116859365721104"] = {name = "Shadow Dragon Ducky", prices = {["default"] = 6.92, ["Fly"] = 109.86, ["Ride"] = 24.94, ["Fly|Ride"] = 157.85, ["Neon"] = 36.28, ["Neon|Ride"] = 57.61, ["Neon|Fly|Ride"] = 149.15, ["Mega"] = 232.32, ["Mega|Fly"] = 855.74, ["Mega|Ride"] = 252.2, ["Mega|Fly|Ride"] = 358.24}},
    ["rbxassetid://6060991084"] = {name = "Musk Ox", prices = {["default"] = 6.36, ["Ride"] = 19.69, ["Fly|Ride"] = 106.68, ["Neon"] = 45.94, ["Neon|Ride"] = 426.69, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 330.93, ["Mega|Ride"] = 298.13, ["Mega|Fly|Ride"] = 362.64}},
    ["rbxassetid://119284351481681"] = {name = "Violet Friend", prices = {["default"] = 3.94, ["Neon"] = 19.22, ["Mega"] = 58.94, ["Mega|Ride"] = 91.88, ["Mega|Fly|Ride"] = 511.88}},
    ["rbxassetid://10971808356"] = {name = "Basilisk", prices = {["default"] = 2.63, ["Fly"] = 86.62, ["Ride"] = 17.07, ["Fly|Ride"] = 55.13, ["Neon"] = 11.63, ["Neon|Ride"] = 65.58, ["Mega"] = 143.42, ["Mega|Ride"] = 341.83}},
    ["rbxassetid://3744706727"] = {name = "Platypus", prices = {["default"] = 100.44, ["Ride"] = 118.13, ["Fly|Ride"] = 157.35, ["Neon|Fly"] = 711.51, ["Neon|Ride"] = 535.5, ["Neon|Fly|Ride"] = 787.5, ["Mega|Fly|Ride"] = 2844.55}},
    ["rbxassetid://12480556316"] = {name = "Black Macaque", prices = {["default"] = 42, ["Ride"] = 210, ["Neon"] = 149.93, ["Neon|Ride"] = 208.03, ["Mega|Ride"] = 661.86, ["Mega|Fly|Ride"] = 659.15}},
    ["rbxassetid://4849941000"] = {name = "Dalmatian", prices = {["default"] = 1876.88, ["Ride"] = 1896.56, ["Fly|Ride"] = 1799.44, ["Neon"] = 12800.37, ["Neon|Fly|Ride"] = 4725, ["Mega|Fly|Ride"] = 19725.11}},
    ["rbxassetid://139319822015938"] = {name = "Sea Skeleton Panda", prices = {["default"] = 2.1, ["Fly"] = 65625, ["Ride"] = 22.32, ["Fly|Ride"] = 42.57, ["Neon"] = 10.8, ["Neon|Ride"] = 59.05, ["Neon|Fly|Ride"] = 186.66, ["Mega"] = 54.85, ["Mega|Fly"] = 786.19, ["Mega|Ride"] = 104.94, ["Mega|Fly|Ride"] = 412.78}},
    ["rbxassetid://104838807480936"] = {name = "Winter Fawn", prices = {["default"] = 5.86, ["Ride"] = 26.24, ["Neon"] = 23.63, ["Neon|Ride"] = 59.07, ["Neon|Fly|Ride"] = 185.6, ["Mega"] = 89.81, ["Mega|Ride"] = 202.42, ["Mega|Fly|Ride"] = 301.88}},
    ["rbxassetid://100705885132301"] = {name = "Cabbit", prices = {["default"] = 1271.82, ["Fly"] = 1568.75, ["Ride"] = 1141.88, ["Fly|Ride"] = 1200.94, ["Neon|Ride"] = 4096.13, ["Neon|Fly|Ride"] = 3723.67, ["Mega"] = 17219.49, ["Mega|Ride"] = 16151.03, ["Mega|Fly|Ride"] = 12677.44}},
    ["rbxassetid://12480406935"] = {name = "Binturong", prices = {["default"] = 50.91, ["Ride"] = 74.67, ["Neon"] = 258.66, ["Neon|Ride"] = 341.36, ["Neon|Fly|Ride"] = 746.03, ["Mega"] = 763.88, ["Mega|Ride"] = 654.94, ["Mega|Fly|Ride"] = 743.8}},
    ["rbxassetid://73245262062822"] = {name = "Prism Snake", prices = {["default"] = 3.81, ["Ride"] = 105, ["Fly|Ride"] = 426.69, ["Neon"] = 13.12, ["Mega"] = 228.26, ["Mega|Ride"] = 223.71, ["Mega|Fly|Ride"] = 360.29}},
    ["rbxassetid://113717425344888"] = {name = "Magpie", prices = {["default"] = 2.1, ["Ride"] = 32.82, ["Neon"] = 3.92, ["Neon|Fly"] = 59.99, ["Neon|Ride"] = 32.82, ["Mega"] = 15.73, ["Mega|Ride"] = 68.25}},
    ["rbxassetid://10318105900"] = {name = "Purple Butterfly", prices = {["default"] = 90.01, ["Ride"] = 144.82, ["Fly|Ride"] = 142.95, ["Neon"] = 617, ["Neon|Fly|Ride"] = 1064.44, ["Mega"] = 8532.55, ["Mega|Fly|Ride"] = 2306.09}},
    ["rbxassetid://95049698731940"] = {name = "Throwback Egg", prices = {["default"] = 2.1}},
    ["rbxassetid://15503941919"] = {name = "Arctic Hare", prices = {["default"] = 2.1, ["Ride"] = 78.93, ["Neon"] = 18.38, ["Neon|Ride"] = 152.19, ["Neon|Fly|Ride"] = 318.94, ["Mega"] = 131.84, ["Mega|Ride"] = 221.86, ["Mega|Fly|Ride"] = 426.64}},
    ["rbxassetid://10274421272"] = {name = "Royal Corgi", prices = {["default"] = 103.69, ["Neon"] = 583.5, ["Neon|Ride"] = 584.56, ["Neon|Fly|Ride"] = 660.22, ["Mega"] = 3017.44, ["Mega|Ride"] = 2493.75, ["Mega|Fly|Ride"] = 1849.44}},
    ["rbxassetid://13978968837"] = {name = "Bird of Paradise", prices = {["default"] = 8.55, ["Fly"] = 98.44, ["Ride"] = 39.38, ["Neon"] = 62.19, ["Neon|Ride"] = 70.35, ["Mega"] = 110.24, ["Mega|Ride"] = 327.45, ["Mega|Fly|Ride"] = 288.75}},
    ["rbxassetid://3261465850"] = {name = "Pink Cat", prices = {["default"] = 255.94, ["Fly"] = 319.95, ["Ride"] = 307.13, ["Fly|Ride"] = 291.29, ["Neon|Ride"] = 1059.66, ["Neon|Fly|Ride"] = 853.13, ["Mega|Fly|Ride"] = 4612.16}},
    ["rbxassetid://8969010905"] = {name = "Red Fox", prices = {["default"] = 8.55, ["Fly"] = 32.82, ["Ride"] = 20.28, ["Fly|Ride"] = 588, ["Neon"] = 72.4, ["Neon|Ride"] = 91.76, ["Mega|Ride"] = 209.99, ["Mega|Fly|Ride"] = 333.38}},
    ["rbxassetid://3181728128"] = {name = "Red Panda", prices = {["default"] = 2.1, ["Fly"] = 15.73, ["Ride"] = 15.74, ["Fly|Ride"] = 39.37, ["Neon"] = 3.56, ["Neon|Fly"] = 39.14, ["Neon|Ride"] = 23.48, ["Neon|Fly|Ride"] = 49.88, ["Mega"] = 39.38, ["Mega|Ride"] = 52.5, ["Mega|Fly|Ride"] = 65.63}},
    ["rbxassetid://13077769577"] = {name = "Pelican", prices = {["default"] = 892.5, ["Fly"] = 1079.25, ["Ride"] = 984.38, ["Fly|Ride"] = 918.75, ["Neon"] = 4459.56, ["Neon|Fly|Ride"] = 7574.44, ["Mega|Fly|Ride"] = 17463.97}},
    ["rbxassetid://115281603518501"] = {name = "DJ Snooze", prices = {["default"] = 3.81, ["Fly"] = 980.19, ["Ride"] = 53.06, ["Neon"] = 16.96, ["Neon|Ride"] = 92.26, ["Mega"] = 96.88, ["Mega|Ride"] = 359.2, ["Mega|Fly|Ride"] = 314.65}},
    ["rbxassetid://111847888001946"] = {name = "Choco Penguin", prices = {["default"] = 5.25, ["Fly"] = 66.94, ["Ride"] = 32.69, ["Fly|Ride"] = 91.88, ["Neon"] = 18.38, ["Neon|Ride"] = 49.08, ["Neon|Fly|Ride"] = 118.13, ["Mega"] = 129.93, ["Mega|Ride"] = 232.32, ["Mega|Fly|Ride"] = 421.32}},
    ["rbxassetid://4621220487"] = {name = "Panda", prices = {["default"] = 31.16, ["Fly"] = 39.38, ["Ride"] = 36.21, ["Fly|Ride"] = 72.65, ["Neon|Fly"] = 12600, ["Neon|Ride"] = 174.96, ["Neon|Fly|Ride"] = 190.32, ["Mega|Ride"] = 737.97, ["Mega|Fly|Ride"] = 640.5}},
    ["rbxassetid://12917347184"] = {name = "Flower Power Duckling", prices = {["default"] = 13.13, ["Fly"] = 65.63, ["Ride"] = 32.96, ["Fly|Ride"] = 52.5, ["Neon"] = 69.49, ["Neon|Ride"] = 78.75, ["Neon|Fly|Ride"] = 223.71, ["Mega"] = 1138.05, ["Mega|Ride"] = 426.64, ["Mega|Fly|Ride"] = 452.82}},
    ["rbxassetid://93775555430694"] = {name = "Pumpkin Friend", prices = {["default"] = 32.82, ["Ride"] = 69.19, ["Fly|Ride"] = 509.23, ["Neon"] = 65.63, ["Neon|Ride"] = 262.5, ["Neon|Fly|Ride"] = 656.25, ["Mega"] = 656.25, ["Mega|Ride"] = 494.82, ["Mega|Fly|Ride"] = 395.71}},
    ["rbxassetid://83317902236850"] = {name = "Kakapo", prices = {["default"] = 2.1, ["Ride"] = 98.44, ["Fly|Ride"] = 154.54, ["Neon"] = 2.1, ["Neon|Ride"] = 91.11, ["Mega"] = 16.01, ["Mega|Ride"] = 108.94, ["Mega|Fly|Ride"] = 153.6}},
    ["rbxassetid://5862774043"] = {name = "Ghost Bunny", prices = {["default"] = 38.06, ["Fly"] = 52.5, ["Ride"] = 43.32, ["Fly|Ride"] = 93.66, ["Neon"] = 314.7, ["Neon|Fly"] = 288.75, ["Neon|Ride"] = 250.69, ["Neon|Fly|Ride"] = 270.38, ["Mega"] = 3413.03, ["Mega|Fly|Ride"] = 1076.96}},
    ["rbxassetid://10639131895"] = {name = "Spider Crab", prices = {["default"] = 2.1, ["Fly"] = 748.33, ["Ride"] = 18.52, ["Fly|Ride"] = 105, ["Neon"] = 10.48, ["Neon|Ride"] = 56.63, ["Mega"] = 461.23}},
    ["rbxassetid://10193736072"] = {name = "Red Crowned Crane", prices = {["default"] = 2.1, ["Fly"] = 36.27, ["Ride"] = 18.36, ["Fly|Ride"] = 44.82, ["Neon"] = 49.88, ["Neon|Ride"] = 64.32, ["Mega"] = 538.49, ["Mega|Ride"] = 186.66, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://13804047294"] = {name = "Arctic Tern", prices = {["default"] = 3.93, ["Ride"] = 61.69, ["Neon"] = 44.58, ["Neon|Fly|Ride"] = 530.41, ["Mega"] = 210, ["Mega|Fly|Ride"] = 459.38}},
    ["rbxassetid://14883937353"] = {name = "Ghost Dog", prices = {["default"] = 19.59, ["Fly"] = 131.25, ["Ride"] = 44.63, ["Fly|Ride"] = 105.61, ["Neon"] = 139.13, ["Neon|Ride"] = 211.31, ["Neon|Fly|Ride"] = 298.65, ["Mega"] = 630, ["Mega|Ride"] = 459.36, ["Mega|Fly|Ride"] = 523.95}},
    ["rbxassetid://103241919688695"] = {name = "2025 Birthday Butterfly", prices = {["default"] = 10.5, ["Fly"] = 65.63, ["Neon"] = 55.49, ["Neon|Ride"] = 78.75, ["Mega"] = 124.04}},
    ["rbxassetid://86594144838863"] = {name = "Tree Frog", prices = {["default"] = 2.1, ["Ride"] = 15.75, ["Neon"] = 2.37, ["Neon|Ride"] = 24.54, ["Mega"] = 11.82, ["Mega|Ride"] = 32.82, ["Mega|Fly|Ride"] = 189}},
    ["rbxassetid://99048375832409"] = {name = "Shih Tzu", prices = {["default"] = 2.1, ["Fly"] = 34.13, ["Ride"] = 14.63, ["Neon"] = 2.1, ["Neon|Fly"] = 16.07, ["Neon|Ride"] = 46.15, ["Mega"] = 13.11, ["Mega|Ride"] = 39.48, ["Mega|Fly|Ride"] = 115.39}},
    ["rbxassetid://6998403122"] = {name = "Kirin", prices = {["default"] = 2.1, ["Fly"] = 29.6, ["Ride"] = 13.12, ["Fly|Ride"] = 59.01, ["Neon"] = 9.64, ["Neon|Ride"] = 20.76, ["Neon|Fly|Ride"] = 72.19, ["Mega"] = 32.82, ["Mega|Ride"] = 73.5, ["Mega|Fly|Ride"] = 149.33}},
    ["rbxassetid://15930472964"] = {name = "Gila Monster", prices = {["default"] = 2.1, ["Ride"] = 28.88, ["Fly|Ride"] = 65.63, ["Neon"] = 6.57}},
    ["rbxassetid://5721843144"] = {name = "Dilophosaurus", prices = {["default"] = 2.1, ["Fly"] = 19.66, ["Ride"] = 17.07, ["Fly|Ride"] = 21, ["Neon"] = 5.25, ["Neon|Ride"] = 30.19, ["Neon|Fly|Ride"] = 106.66, ["Mega"] = 192, ["Mega|Fly|Ride"] = 278.25}},
    ["rbxassetid://109520235810036"] = {name = "Mini Schnauzer", prices = {["default"] = 60.38, ["Ride"] = 117.91, ["Fly|Ride"] = 533.36, ["Neon"] = 142.95, ["Neon|Ride"] = 266.68, ["Neon|Fly|Ride"] = 492.19, ["Mega"] = 569.57, ["Mega|Ride"] = 551.25, ["Mega|Fly|Ride"] = 808.48}},
    ["rbxassetid://3181728229"] = {name = "Snow Cat", prices = {["default"] = 2.1, ["Fly"] = 10.65, ["Ride"] = 32.82, ["Fly|Ride"] = 133.88, ["Neon"] = 2.1, ["Neon|Fly"] = 36.28, ["Neon|Ride"] = 15.27, ["Neon|Fly|Ride"] = 57.61, ["Mega"] = 24.55, ["Mega|Fly"] = 46.95, ["Mega|Ride"] = 65.63, ["Mega|Fly|Ride"] = 113.99}},
    ["rbxassetid://4506925747"] = {name = "Wolf", prices = {["default"] = 8.55, ["Fly"] = 57.61, ["Ride"] = 27.49, ["Fly|Ride"] = 65.63, ["Neon"] = 27.57, ["Neon|Fly"] = 49.88, ["Neon|Ride"] = 46.76, ["Neon|Fly|Ride"] = 109.48, ["Mega"] = 523.69, ["Mega|Ride"] = 196.87, ["Mega|Fly|Ride"] = 291.37}},
    ["rbxassetid://5862774473"] = {name = "Albino Bat", prices = {["default"] = 12.63, ["Fly"] = 41.64, ["Ride"] = 24.81, ["Fly|Ride"] = 68.61, ["Neon"] = 59.01, ["Neon|Ride"] = 49.88, ["Neon|Fly|Ride"] = 114.14, ["Mega"] = 461.23, ["Mega|Ride"] = 317.63, ["Mega|Fly|Ride"] = 370.67}},
    ["rbxassetid://14978701751"] = {name = "Scarecrow", prices = {["default"] = 4.25, ["Fly"] = 140.44, ["Ride"] = 39.38, ["Fly|Ride"] = 65.63, ["Neon"] = 7.86, ["Neon|Fly"] = 77.27, ["Neon|Ride"] = 55.49, ["Mega"] = 177.19, ["Mega|Ride"] = 181.01}},
    ["rbxassetid://10235589000"] = {name = "Corgi", prices = {["default"] = 2.1, ["Fly"] = 21, ["Ride"] = 16.02, ["Fly|Ride"] = 33.08, ["Neon"] = 3.62, ["Neon|Fly"] = 60.9, ["Neon|Ride"] = 23.48, ["Neon|Fly|Ride"] = 57.61, ["Mega"] = 152.21, ["Mega|Fly"] = 91.88, ["Mega|Ride"] = 53.82, ["Mega|Fly|Ride"] = 117.74}},
    ["rbxassetid://103710623311342"] = {name = "Ghost Chick", prices = {["default"] = 3.92, ["Ride"] = 85.33, ["Neon"] = 14.43, ["Neon|Ride"] = 62.29, ["Neon|Fly|Ride"] = 128, ["Mega"] = 94.5, ["Mega|Fly"] = 735, ["Mega|Ride"] = 141.75, ["Mega|Fly|Ride"] = 157.5}},
    ["rbxassetid://4440866423"] = {name = "Cow", prices = {["default"] = 1018.5, ["Fly"] = 1246.88, ["Ride"] = 1165.5, ["Fly|Ride"] = 1082.8, ["Neon|Ride"] = 2700.36, ["Neon|Fly|Ride"] = 2428.13, ["Mega|Fly|Ride"] = 6693.75}},
    ["rbxassetid://15093139154"] = {name = "Slime", prices = {["default"] = 62.28, ["Ride"] = 112.88, ["Fly|Ride"] = 230.67, ["Neon"] = 262.5, ["Neon|Ride"] = 522.38, ["Neon|Fly|Ride"] = 498.1, ["Mega"] = 853.13, ["Mega|Fly|Ride"] = 1141.88}},
    ["rbxassetid://82170828935980"] = {name = "Dracula Fish", prices = {["default"] = 2.1, ["Fly"] = 62.98, ["Ride"] = 71.47, ["Neon"] = 5.17, ["Neon|Ride"] = 75.66, ["Neon|Fly|Ride"] = 315, ["Mega"] = 34.13, ["Mega|Fly"] = 196.88, ["Mega|Ride"] = 91.88}},
    ["rbxassetid://11109302289"] = {name = "Zombie Wolf", prices = {["default"] = 31.17, ["Ride"] = 76.13, ["Fly|Ride"] = 154.54, ["Neon"] = 182.49, ["Neon|Ride"] = 208.69, ["Neon|Fly|Ride"] = 567.42, ["Mega"] = 959.93, ["Mega|Ride"] = 851.82, ["Mega|Fly|Ride"] = 787.5}},
    ["rbxassetid://15369729071"] = {name = "Nutcracker Squirrel", prices = {["default"] = 6.57, ["Ride"] = 27.29, ["Neon"] = 27.57, ["Neon|Ride"] = 78.95, ["Neon|Fly|Ride"] = 230.62, ["Mega"] = 139.13, ["Mega|Ride"] = 131.25, ["Mega|Fly|Ride"] = 937.53}},
    ["rbxassetid://9800792849"] = {name = "Goat", prices = {["default"] = 249.38, ["Fly"] = 922.44, ["Ride"] = 276.55, ["Fly|Ride"] = 349.13, ["Neon|Ride"] = 1273.13, ["Neon|Fly|Ride"] = 1557.2, ["Mega|Fly|Ride"] = 3924.98}},
    ["rbxassetid://12509687499"] = {name = "Banded Palm Civet", prices = {["default"] = 2.63, ["Ride"] = 52.5, ["Neon"] = 58.52, ["Mega"] = 85.35, ["Mega|Fly"] = 284.79, ["Mega|Fly|Ride"] = 1311.19}},
    ["rbxassetid://10381386150"] = {name = "Rhino Beetle", prices = {["default"] = 2.1, ["Fly|Ride"] = 50.76, ["Neon"] = 46.15, ["Mega"] = 425.58}},
    ["rbxassetid://130734656883878"] = {name = "Merry Mistletroll", prices = {["default"] = 14.44, ["Fly"] = 39.38, ["Ride"] = 91.88, ["Neon"] = 76.13, ["Neon|Ride"] = 213.32, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 639.96, ["Mega|Ride"] = 466.1, ["Mega|Fly|Ride"] = 412.13}},
    ["rbxassetid://15923337068"] = {name = "Oryx", prices = {["default"] = 2.63, ["Ride"] = 70.88, ["Neon"] = 21, ["Mega"] = 215.63, ["Mega|Ride"] = 461.23}},
    ["rbxassetid://6245080365"] = {name = "Ox", prices = {["default"] = 2.1, ["Fly"] = 15.79, ["Ride"] = 16.01, ["Fly|Ride"] = 45.88, ["Neon"] = 2.63, ["Neon|Fly"] = 29.58, ["Neon|Ride"] = 17.07, ["Neon|Fly|Ride"] = 41.52, ["Mega"] = 28.92, ["Mega|Ride"] = 31.98, ["Mega|Fly|Ride"] = 134.4}},
    ["rbxassetid://13810870050"] = {name = "African Wild Dog", prices = {["default"] = 5012.87, ["Ride"] = 4067.44, ["Fly|Ride"] = 4102.45, ["Neon"] = 32000.89, ["Neon|Fly|Ride"] = 19909.62, ["Mega|Fly|Ride"] = 56883.21}},
    ["rbxassetid://12596400214"] = {name = "Goldfish", prices = {["default"] = 11.95, ["Ride"] = 280.21, ["Neon"] = 105.93, ["Mega"] = 277.6, ["Mega|Ride"] = 370.11, ["Mega|Fly|Ride"] = 432.48}},
    ["rbxassetid://4736656915"] = {name = "Australian Kelpie", prices = {["default"] = 2.1, ["Fly"] = 33.07, ["Ride"] = 20.98, ["Fly|Ride"] = 74.06, ["Neon"] = 10.5, ["Neon|Fly"] = 46.15, ["Neon|Ride"] = 39.22, ["Neon|Fly|Ride"] = 68.25, ["Mega"] = 114.14, ["Mega|Ride"] = 123.39, ["Mega|Fly|Ride"] = 208.69}},
    ["rbxassetid://3743711305"] = {name = "Crocodile", prices = {["default"] = 446.13, ["Fly"] = 840, ["Ride"] = 431.61, ["Fly|Ride"] = 497.44, ["Neon"] = 1849.67, ["Neon|Ride"] = 1050, ["Neon|Fly|Ride"] = 1312.5, ["Mega|Fly|Ride"] = 5302.99}},
    ["rbxassetid://74373220330198"] = {name = "Officer Gibbon", prices = {["default"] = 3.94, ["Ride"] = 52.5, ["Neon"] = 57.62, ["Neon|Ride"] = 291.38, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 78.75, ["Mega|Ride"] = 195.57, ["Mega|Fly|Ride"] = 577.5}},
    ["rbxassetid://18508184138"] = {name = "Peregrine Falcon", prices = {["default"] = 13.13, ["Neon"] = 42.6, ["Neon|Fly"] = 170.69, ["Neon|Ride"] = 142.95, ["Neon|Fly|Ride"] = 14221.61, ["Mega"] = 196.88, ["Mega|Ride"] = 360.94}},
    ["rbxassetid://92389214029179"] = {name = "Kaijunior", prices = {["default"] = 2.1, ["Ride"] = 19.69, ["Neon"] = 3.92, ["Neon|Ride"] = 25.35, ["Neon|Fly|Ride"] = 92.26, ["Mega"] = 32.82, ["Mega|Ride"] = 43.31, ["Mega|Fly|Ride"] = 215.63}},
    ["rbxassetid://3409443986"] = {name = "Flamingo", prices = {["default"] = 757.32, ["Ride"] = 653.57, ["Fly|Ride"] = 721.17, ["Neon|Ride"] = 3383.61, ["Neon|Fly|Ride"] = 2205, ["Mega|Fly|Ride"] = 8751.75}},
    ["rbxassetid://126933432685319"] = {name = "Cattuccino", prices = {["default"] = 3.15, ["Ride"] = 64, ["Neon"] = 17.07, ["Neon|Ride"] = 91.88, ["Neon|Fly|Ride"] = 157.5, ["Mega"] = 100.42, ["Mega|Ride"] = 162.75, ["Mega|Fly|Ride"] = 261.77}},
    ["rbxassetid://11631390464"] = {name = "Ermine", prices = {["default"] = 3.93, ["Fly"] = 236.25, ["Ride"] = 59.07, ["Fly|Ride"] = 141.75, ["Neon"] = 24.93, ["Neon|Ride"] = 65.63, ["Neon|Fly|Ride"] = 161.06, ["Mega"] = 142.99, ["Mega|Ride"] = 167.19, ["Mega|Fly|Ride"] = 261.77}},
    ["rbxassetid://4708551221"] = {name = "Emu", prices = {["default"] = 2.63, ["Fly"] = 26.25, ["Ride"] = 16.99, ["Fly|Ride"] = 36.75, ["Neon"] = 16.02, ["Neon|Ride"] = 22.3, ["Neon|Fly|Ride"] = 73.5, ["Mega"] = 118.13, ["Mega|Ride"] = 157.86, ["Mega|Fly|Ride"] = 200.82}},
    ["rbxassetid://16088266364"] = {name = "Burning Bunny", prices = {["default"] = 30.19, ["Ride"] = 39.38, ["Fly|Ride"] = 122.69, ["Neon"] = 459.38, ["Neon|Fly"] = 356.29, ["Neon|Ride"] = 142.95, ["Neon|Fly|Ride"] = 525, ["Mega"] = 493.52, ["Mega|Fly|Ride"] = 703.95}},
    ["rbxassetid://80832101513100"] = {name = "2026 Birthday Butterfly", prices = {["default"] = 2.1, ["Fly|Ride"] = 262.5, ["Neon"] = 3.5, ["Neon|Fly|Ride"] = 318.92, ["Mega"] = 23.03, ["Mega|Ride"] = 118.4, ["Mega|Fly|Ride"] = 141.75}},
    ["rbxassetid://14639007389"] = {name = "Caterpillar", prices = {["default"] = 420.33, ["Ride"] = 510.36, ["Fly|Ride"] = 553.56, ["Neon"] = 2133.41, ["Neon|Ride"] = 2703.02, ["Neon|Fly|Ride"] = 2362.5, ["Mega|Ride"] = 8993.71, ["Mega|Fly|Ride"] = 7350}},
    ["rbxassetid://82920146813845"] = {name = "Little Lamb", prices = {["default"] = 2.1, ["Ride"] = 62.09, ["Neon"] = 8.55, ["Neon|Ride"] = 48.38, ["Mega"] = 97.13, ["Mega|Ride"] = 137.82, ["Mega|Fly|Ride"] = 222.92}},
    ["rbxassetid://96424154406922"] = {name = "Crimson Cape", prices = {["default"] = 2.1, ["Ride"] = 25.33, ["Neon"] = 3.82, ["Neon|Ride"] = 170.69, ["Mega"] = 27.57, ["Mega|Fly|Ride"] = 236.25}},
    ["rbxassetid://109008428989602"] = {name = "Pangolin", prices = {["default"] = 2.1, ["Fly"] = 28.88, ["Ride"] = 29.96, ["Neon"] = 3.82, ["Neon|Ride"] = 57.61, ["Mega"] = 24.94, ["Mega|Fly"] = 104.54, ["Mega|Ride"] = 59.01, ["Mega|Fly|Ride"] = 232.53}},
    ["rbxassetid://16722909218"] = {name = "Floral Eggy", prices = {["default"] = 2.93, ["Ride"] = 68.25, ["Fly|Ride"] = 106.65, ["Neon"] = 14.18, ["Neon|Ride"] = 57.62, ["Mega|Ride"] = 139.74}},
    ["rbxassetid://76735046136809"] = {name = "Frostbite Cub", prices = {["default"] = 32.16, ["Ride"] = 46.12, ["Fly|Ride"] = 184.53, ["Neon"] = 85.23, ["Neon|Ride"] = 125.89, ["Neon|Fly|Ride"] = 335.35, ["Mega"] = 393.75, ["Mega|Ride"] = 392.44, ["Mega|Fly|Ride"] = 446.25}},
    ["rbxassetid://15684947715"] = {name = "Quokka", prices = {["default"] = 16.94, ["Ride"] = 87.94, ["Fly|Ride"] = 229.5, ["Neon"] = 79.99, ["Neon|Ride"] = 106.68, ["Neon|Fly|Ride"] = 170.63, ["Mega"] = 390.13, ["Mega|Ride"] = 457.51, ["Mega|Fly|Ride"] = 1174.4}},
    ["rbxassetid://5721843001"] = {name = "Deinonychus", prices = {["default"] = 2.1, ["Fly"] = 19.69, ["Ride"] = 17.19, ["Fly|Ride"] = 26.24, ["Neon"] = 18.04, ["Neon|Ride"] = 23.18, ["Neon|Fly|Ride"] = 68.82, ["Mega"] = 265.79, ["Mega|Fly|Ride"] = 267.72}},
    ["rbxassetid://16999461770"] = {name = "Inmate Capuchin Monkey", prices = {["default"] = 10.5, ["Ride"] = 45.2, ["Neon"] = 213.35, ["Mega"] = 415.11, ["Mega|Ride"] = 825.55}},
    ["rbxassetid://119664699815373"] = {name = "Frozen Penguin", prices = {["default"] = 2.1, ["Ride"] = 31.49, ["Fly|Ride"] = 259.88, ["Neon"] = 9.18, ["Neon|Ride"] = 21.35, ["Mega"] = 83.34, ["Mega|Ride"] = 124.69, ["Mega|Fly|Ride"] = 314.65}},
    ["rbxassetid://5067924307"] = {name = "Business Monkey", prices = {["default"] = 29.4, ["Ride"] = 40.55, ["Fly|Ride"] = 78.75, ["Neon|Ride"] = 131.25, ["Neon|Fly|Ride"] = 210, ["Mega"] = 1050, ["Mega|Ride"] = 583.43, ["Mega|Fly|Ride"] = 681.55}},
    ["rbxassetid://126192643157832"] = {name = "Manta Ray", prices = {["default"] = 44.63, ["Neon"] = 131.25, ["Mega"] = 533.3, ["Mega|Fly|Ride"] = 656.25}},
    ["rbxassetid://4440866911"] = {name = "Silly Duck", prices = {["default"] = 56.36, ["Fly"] = 114.13, ["Ride"] = 78.75, ["Fly|Ride"] = 126, ["Neon"] = 315, ["Neon|Fly"] = 428.82, ["Neon|Ride"] = 381.73, ["Neon|Fly|Ride"] = 426.64, ["Mega|Ride"] = 1279.9, ["Mega|Fly|Ride"] = 1266.75}},
    ["rbxassetid://110544962124445"] = {name = "Cake Friend", prices = {["default"] = 61.69, ["Fly"] = 142.94, ["Ride"] = 105, ["Fly|Ride"] = 177.19, ["Neon"] = 170.36, ["Neon|Ride"] = 212.75, ["Mega"] = 531.56, ["Mega|Ride"] = 612.23, ["Mega|Fly|Ride"] = 711.42}},
    ["rbxassetid://16127157068"] = {name = "Rice Cake Rabbit", prices = {["default"] = 26.25, ["Ride"] = 72.19, ["Neon"] = 136.56, ["Neon|Ride"] = 252, ["Mega"] = 566.36, ["Mega|Ride"] = 622.89, ["Mega|Fly|Ride"] = 644.22}},
    ["rbxassetid://7734900613"] = {name = "Halloween Evil Dachshund", prices = {["default"] = 5.25, ["Fly"] = 55.06, ["Ride"] = 26.23, ["Fly|Ride"] = 106.68, ["Neon"] = 31.17, ["Neon|Fly"] = 420, ["Neon|Ride"] = 40.85, ["Mega"] = 393.75, ["Mega|Ride"] = 426.64, ["Mega|Fly|Ride"] = 393.75}},
    ["rbxassetid://9664282145"] = {name = "Robot", prices = {["default"] = 2.1, ["Fly"] = 15.75, ["Ride"] = 13.13, ["Fly|Ride"] = 52.5, ["Neon"] = 3.29, ["Neon|Ride"] = 28.82, ["Neon|Fly|Ride"] = 91.86, ["Mega"] = 28.81, ["Mega|Ride"] = 54.22, ["Mega|Fly|Ride"] = 150.94}},
    ["rbxassetid://3261465791"] = {name = "Pink Egg", prices = {["default"] = 874.13}},
    ["rbxassetid://126725051633301"] = {name = "Headless Horse", prices = {["default"] = 28.75, ["Ride"] = 45.94, ["Fly|Ride"] = 210, ["Neon"] = 106.32, ["Neon|Ride"] = 118.13, ["Neon|Fly|Ride"] = 200.65, ["Mega"] = 341.32, ["Mega|Ride"] = 518.44, ["Mega|Fly|Ride"] = 540.77}},
    ["rbxassetid://88554799028713"] = {name = "Sneak Weasel", prices = {["default"] = 2.1, ["Ride"] = 56.44, ["Neon"] = 3.94, ["Neon|Ride"] = 28.86, ["Neon|Fly|Ride"] = 292.57, ["Mega"] = 30.98, ["Mega|Ride"] = 84.96, ["Mega|Fly|Ride"] = 142.94}},
    ["rbxassetid://14639008203"] = {name = "English Sheepdog", prices = {["default"] = 30.19, ["Ride"] = 76.13, ["Fly|Ride"] = 217.63, ["Neon"] = 135.72, ["Neon|Ride"] = 190.32, ["Neon|Fly|Ride"] = 544.69, ["Mega"] = 711.38, ["Mega|Ride"] = 682.62, ["Mega|Fly|Ride"] = 671.4}},
    ["rbxassetid://133131190079833"] = {name = "Oakee", prices = {["default"] = 2.1, ["Neon"] = 2.63, ["Mega"] = 23.48, ["Mega|Ride"] = 128}},
    ["rbxassetid://79856043024325"] = {name = "Chestnut Glyptodon", prices = {["default"] = 2.1, ["Neon"] = 3.93, ["Mega"] = 17.07, ["Mega|Ride"] = 104.94, ["Mega|Fly|Ride"] = 273}},
    ["rbxassetid://12720028898"] = {name = "Hare", prices = {["default"] = 85.32, ["Ride"] = 138.55, ["Fly|Ride"] = 154.54, ["Neon"] = 480.38, ["Neon|Ride"] = 459.38, ["Neon|Fly|Ride"] = 568.4, ["Mega"] = 2276.08, ["Mega|Ride"] = 2559.78, ["Mega|Fly|Ride"] = 1968.74}},
    ["rbxassetid://16897788024"] = {name = "Capuchin Monkey", prices = {["default"] = 2.1, ["Fly"] = 65.63, ["Ride"] = 18.38, ["Fly|Ride"] = 154.5, ["Neon"] = 11.43, ["Neon|Ride"] = 45.94, ["Neon|Fly|Ride"] = 170.66, ["Mega"] = 100.33, ["Mega|Ride"] = 328.13, ["Mega|Fly|Ride"] = 284.79}},
    ["rbxassetid://121639546210522"] = {name = "Amber Butterfly", prices = {["default"] = 2.1, ["Fly"] = 39.22, ["Ride"] = 19.69, ["Fly|Ride"] = 86.63, ["Neon"] = 3.94, ["Neon|Ride"] = 26.25, ["Neon|Fly|Ride"] = 106.66, ["Mega"] = 32.82, ["Mega|Fly"] = 128, ["Mega|Ride"] = 105, ["Mega|Fly|Ride"] = 163.64}},
    ["rbxassetid://79005166120532"] = {name = "Jumping Spider", prices = {["default"] = 2.1, ["Neon"] = 3.42, ["Neon|Fly"] = 262.5, ["Neon|Ride"] = 35.44, ["Neon|Fly|Ride"] = 131.25, ["Mega"] = 34.13, ["Mega|Ride"] = 65.58}},
    ["rbxassetid://138741319376538"] = {name = "Tarantula", prices = {["default"] = 2.1, ["Fly"] = 144.38, ["Ride"] = 91.87, ["Neon"] = 5.25, ["Neon|Ride"] = 61.69, ["Mega"] = 31.5, ["Mega|Ride"] = 262.5, ["Mega|Fly|Ride"] = 181.33}},
    ["rbxassetid://133558151150234"] = {name = "Black Widow", prices = {["default"] = 26.25, ["Ride"] = 106.65, ["Fly|Ride"] = 307.94, ["Neon"] = 262.5, ["Neon|Ride"] = 406.88, ["Neon|Fly|Ride"] = 695.63, ["Mega"] = 1422.82, ["Mega|Ride"] = 1356.69, ["Mega|Fly|Ride"] = 1312.5}},
    ["rbxassetid://122945704087152"] = {name = "Chilling Spider", prices = {["default"] = 5.25, ["Neon"] = 15.74, ["Neon|Ride"] = 110.44, ["Mega"] = 105, ["Mega|Ride"] = 230.62}},
    ["rbxassetid://1373237029"] = {name = "Big Head Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://2657668946"] = {name = "Cure All Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://1373237971"] = {name = "Grow Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4315743582"] = {name = "Honey Badger", prices = {["default"] = 354.38, ["Ride"] = 341.25, ["Fly|Ride"] = 477.89, ["Neon"] = 1762.2, ["Neon|Ride"] = 1567.52, ["Neon|Fly|Ride"] = 1405.69, ["Mega|Fly|Ride"] = 4805.97}},
    ["rbxassetid://1373208271"] = {name = "Hyperspeed Potion", prices = {["default"] = 2.1}},
    ["rbxassetid://4047157976"] = {name = "Fly Potion", prices = {["default"] = 64.23}},
    ["rbxassetid://3342628435"] = {name = "Ride Potion", prices = {["default"] = 37.91}},
    ["rbxassetid://1509389697"] = {name = "Adopt Me Boy Scooter", prices = {["default"] = 19.21}},
    ["rbxassetid://1509384540"] = {name = "Adopt Me Girl Scooter", prices = {["default"] = 21.81}},
    ["rbxassetid://1256627798"] = {name = "Adopt Me Snowboard 1", prices = {["default"] = 43.29}},
    ["rbxassetid://1256627585"] = {name = "Adopt Me Snowboard 2", prices = {["default"] = 85.35}},
    ["rbxassetid://2782643682"] = {name = "Axel", prices = {["default"] = 15.44}},
    ["rbxassetid://3009779146"] = {name = "Banana Car", prices = {["default"] = 7.28}},
    ["rbxassetid://1306904296"] = {name = "Bathtub", prices = {["default"] = 219.19}},
    ["rbxassetid://1307341557"] = {name = "Bethink Skateboard", prices = {["default"] = 21}},
    ["rbxassetid://908269395"] = {name = "Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://1509319125"] = {name = "Black Scooter", prices = {["default"] = 32.82}},
    ["rbxassetid://1306898658"] = {name = "Black Skateboard", prices = {["default"] = 7.76}},
    ["rbxassetid://1256625297"] = {name = "Black Snowboard", prices = {["default"] = 8.9}},
    ["rbxassetid://1266478264"] = {name = "Blue Neon Snowboard", prices = {["default"] = 157.5}},
    ["rbxassetid://4800244517"] = {name = "Blue Rider", prices = {["default"] = 2.1}},
    ["rbxassetid://1509318734"] = {name = "Blue Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306898360"] = {name = "Blue Skateboard", prices = {["default"] = 7.7}},
    ["rbxassetid://1256625905"] = {name = "Blue Snowboard", prices = {["default"] = 6.57}},
    ["rbxassetid://7165481985"] = {name = "Bubble Car", prices = {["default"] = 6.56}},
    ["rbxassetid://12115176522"] = {name = "Toxic Barrel", prices = {["default"] = 106.66}},
    ["rbxassetid://2657667116"] = {name = "Bunny Carriage", prices = {["default"] = 721.88}},
    ["rbxassetid://6475610034"] = {name = "Butterfly Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264167"] = {name = "Camper Van", prices = {["default"] = 2.1}},
    ["rbxassetid://2758237053"] = {name = "Car", prices = {["default"] = 2.1}},
    ["rbxassetid://14465252948"] = {name = "Super Jetpack", prices = {["default"] = 656.25}},
    ["rbxassetid://4754697599"] = {name = "Choo Choo Train", prices = {["default"] = 10.48}},
    ["rbxassetid://2408035766"] = {name = "Cloud", prices = {["default"] = 1370.25}},
    ["rbxassetid://5057099424"] = {name = "Clown Car", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099515"] = {name = "Clown Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2860616529"] = {name = "Convertible", prices = {["default"] = 86.6}},
    ["rbxassetid://4470750671"] = {name = "Cookie Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8203695278"] = {name = "Snowmobile", prices = {["default"] = 10.61}},
    ["rbxassetid://8243269978"] = {name = "Zamboni", prices = {["default"] = 2.1}},
    ["rbxassetid://1509385561"] = {name = "Cupcake Scooter", prices = {["default"] = 23.62}},
    ["rbxassetid://4822522305"] = {name = "Daisy Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8517689681"] = {name = "Landsailer", prices = {["default"] = 2.63}},
    ["rbxassetid://8566306089"] = {name = "Trireme", prices = {["default"] = 2.63}},
    ["rbxassetid://6504033614"] = {name = "Dino Truck", prices = {["default"] = 4.29}},
    ["rbxassetid://1307341942"] = {name = "Doge Skateboard", prices = {["default"] = 46.8}},
    ["rbxassetid://3486906742"] = {name = "Dogmobile", prices = {["default"] = 59.05}},
    ["rbxassetid://2880427418"] = {name = "Donut Cycle", prices = {["default"] = 31.5}},
    ["rbxassetid://3486907843"] = {name = "Donut Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://2782643731"] = {name = "Douglas", prices = {["default"] = 11.68}},
    ["rbxassetid://1509391407"] = {name = "Duck Scooter", prices = {["default"] = 36.75}},
    ["rbxassetid://9291032374"] = {name = "Egg Delivery Machine", prices = {["default"] = 5.25}},
    ["rbxassetid://1509377123"] = {name = "Emoji Scooter", prices = {["default"] = 45.29}},
    ["rbxassetid://9973767611"] = {name = "Harvest Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://9973768669"] = {name = "Tractor", prices = {["default"] = 3.62}},
    ["rbxassetid://1307341332"] = {name = "Fidget Skateboard", prices = {["default"] = 20.77}},
    ["rbxassetid://1306904101"] = {name = "Fissy Skateboard", prices = {["default"] = 15.73}},
    ["rbxassetid://4823285384"] = {name = "Flower Wagon", prices = {["default"] = 3.93}},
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
    ["rbxassetid://9037078630"] = {name = "Horse And Carriage", prices = {["default"] = 170.46}},
    ["rbxassetid://10913434990"] = {name = "Unstable Triangle Car", prices = {["default"] = 7.88}},
    ["rbxassetid://8979306571"] = {name = "Wizard Caravan", prices = {["default"] = 2.63}},
    ["rbxassetid://1512770654"] = {name = "Glass Scooter", prices = {["default"] = 8.81}},
    ["rbxassetid://1306903971"] = {name = "Glass Skateboard", prices = {["default"] = 11.54}},
    ["rbxassetid://1256627375"] = {name = "Glass Snowboard", prices = {["default"] = 43.32}},
    ["rbxassetid://1064481531"] = {name = "GoKart", prices = {["default"] = 131.14}},
    ["rbxassetid://1509326491"] = {name = "Gold Scooter", prices = {["default"] = 7.85}},
    ["rbxassetid://1306902802"] = {name = "Gold Skateboard", prices = {["default"] = 17.07}},
    ["rbxassetid://12519249137"] = {name = "Bumper Car", prices = {["default"] = 2.1}},
    ["rbxassetid://12519249424"] = {name = "Circus Ball Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1265134428"] = {name = "Green Neon Snowboard", prices = {["default"] = 72.19}},
    ["rbxassetid://7839195952"] = {name = "Halloween Black Ponycycle", prices = {["default"] = 11.8}},
    ["rbxassetid://11119263404"] = {name = "Headless Horseman's Biplane", prices = {["default"] = 3.93}},
    ["rbxassetid://10920073281"] = {name = "Throwing Knife Target", prices = {["default"] = 2.1}},
    ["rbxassetid://10920073157"] = {name = "Shadow Rider", prices = {["default"] = 20.08}},
    ["rbxassetid://11125166616"] = {name = "Unicorn Zombie Ponycycle", prices = {["default"] = 8.74}},
    ["rbxassetid://2848331544"] = {name = "Heart Hoverboard", prices = {["default"] = 3.78}},
    ["rbxassetid://2657670919"] = {name = "Horse Cycle", prices = {["default"] = 92.37}},
    ["rbxassetid://3163531592"] = {name = "Traveling House", prices = {["default"] = 24.19}},
    ["rbxassetid://4382798606"] = {name = "Hoverboard", prices = {["default"] = 9.75}},
    ["rbxassetid://6475613264"] = {name = "Hovercar", prices = {["default"] = 2.63}},
    ["rbxassetid://4797807001"] = {name = "Human Bubble", prices = {["default"] = 2.1}},
    ["rbxassetid://4588192578"] = {name = "Ice Cream Truck", prices = {["default"] = 11.1}},
    ["rbxassetid://4470749585"] = {name = "Ice Queen Sleigh", prices = {["default"] = 2.1}},
    ["rbxassetid://1509333762"] = {name = "Ice Scooter", prices = {["default"] = 10.5}},
    ["rbxassetid://1265129203"] = {name = "Ice Snowboard", prices = {["default"] = 131.25}},
    ["rbxassetid://6504033516"] = {name = "Imagination Box", prices = {["default"] = 2.1}},
    ["rbxassetid://10619155042"] = {name = "Street Racer", prices = {["default"] = 34.07}},
    ["rbxassetid://2749267159"] = {name = "Limo", prices = {["default"] = 2.1}},
    ["rbxassetid://8665606953"] = {name = "Dragon Train", prices = {["default"] = 131.25}},
    ["rbxassetid://11758583286"] = {name = "Crescent Moon Car", prices = {["default"] = 196.69}},
    ["rbxassetid://6276452323"] = {name = "Lunar Muscle Car", prices = {["default"] = 6.41}},
    ["rbxassetid://7165482478"] = {name = "Magical Girl Car", prices = {["default"] = 8.55}},
    ["rbxassetid://7368045552"] = {name = "Magical Princess Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://1306902978"] = {name = "Melon Skateboard", prices = {["default"] = 22.29}},
    ["rbxassetid://3009779540"] = {name = "Monocycle", prices = {["default"] = 26.25}},
    ["rbxassetid://1512742703"] = {name = "Mono-Moped", prices = {["default"] = 85.32}},
    ["rbxassetid://2758236960"] = {name = "Moped", prices = {["default"] = 23.15}},
    ["rbxassetid://2758237011"] = {name = "Motorcycle", prices = {["default"] = 2.1}},
    ["rbxassetid://3206264226"] = {name = "Muscle Car", prices = {["default"] = 2.1}},
    ["rbxassetid://1306911569"] = {name = "Neon Black Skateboard", prices = {["default"] = 170.63}},
    ["rbxassetid://1306907175"] = {name = "Neon Blue Skateboard", prices = {["default"] = 42.75}},
    ["rbxassetid://1509342200"] = {name = "Neon Green Scooter", prices = {["default"] = 30.19}},
    ["rbxassetid://1306907671"] = {name = "Neon Green Skateboard", prices = {["default"] = 34.12}},
    ["rbxassetid://1509338451"] = {name = "Neon Orange Scooter", prices = {["default"] = 31.5}},
    ["rbxassetid://1306907450"] = {name = "Neon Orange Skateboard", prices = {["default"] = 45.87}},
    ["rbxassetid://1509339156"] = {name = "Neon Pink Scooter", prices = {["default"] = 65.63}},
    ["rbxassetid://1306911771"] = {name = "Neon Pink Skateboard", prices = {["default"] = 59.07}},
    ["rbxassetid://1509341495"] = {name = "Neon Red Scooter", prices = {["default"] = 49.88}},
    ["rbxassetid://1306907886"] = {name = "Neon Red Skateboard", prices = {["default"] = 42}},
    ["rbxassetid://1256625563"] = {name = "Orange Neon Snowboard", prices = {["default"] = 40.66}},
    ["rbxassetid://1509340494"] = {name = "Neon White Scooter", prices = {["default"] = 63.55}},
    ["rbxassetid://1309919907"] = {name = "Neon White Skateboard", prices = {["default"] = 90.56}},
    ["rbxassetid://2860616613"] = {name = "Offroader", prices = {["default"] = 2.1}},
    ["rbxassetid://1265130049"] = {name = "Pink Neon Snowboard", prices = {["default"] = 3075.15}},
    ["rbxassetid://1509329807"] = {name = "Pink Scooter", prices = {["default"] = 7.87}},
    ["rbxassetid://1306898507"] = {name = "Pink Skateboard", prices = {["default"] = 10.5}},
    ["rbxassetid://4361545125"] = {name = "Pizza Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://7368040075"] = {name = "Plant Powered Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://9837424665"] = {name = "Rainbow Trail Magic Carpet", prices = {["default"] = 31.15}},
    ["rbxassetid://2854601262"] = {name = "Prince Carriage", prices = {["default"] = 9.18}},
    ["rbxassetid://2854601314"] = {name = "Princess Carriage", prices = {["default"] = 52.5}},
    ["rbxassetid://4115248893"] = {name = "Pumpkin Carriage", prices = {["default"] = 39.38}},
    ["rbxassetid://7475654312"] = {name = "Racing Monoplane", prices = {["default"] = 2.15}},
    ["rbxassetid://10967874847"] = {name = "Galleon", prices = {["default"] = 7.88}},
    ["rbxassetid://10967808228"] = {name = "Old Sail Boat", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992442"] = {name = "RGB Monster Truck", prices = {["default"] = 2.1}},
    ["rbxassetid://8481992324"] = {name = "RGB UFO", prices = {["default"] = 3.94}},
    ["rbxassetid://5882026006"] = {name = "Ribcage Carriage", prices = {["default"] = 5.92}},
    ["rbxassetid://1265128894"] = {name = "Roblox Snowboard", prices = {["default"] = 590.61}},
    ["rbxassetid://4797807111"] = {name = "Rocket Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://7368052482"] = {name = "Rocket Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://1257419042"] = {name = "Rocket Sled", prices = {["default"] = 1028.19}},
    ["rbxassetid://4564588042"] = {name = "Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://2854601162"] = {name = "Royal Carriage", prices = {["default"] = 10.28}},
    ["rbxassetid://13741294258"] = {name = "Giant Cheetah Mount", prices = {["default"] = 671.09}},
    ["rbxassetid://4470749525"] = {name = "Santa's Sleigh", prices = {["default"] = 15.74}},
    ["rbxassetid://4470749209"] = {name = "Sled", prices = {["default"] = 2.1}},
    ["rbxassetid://9342853829"] = {name = "Snow Plow", prices = {["default"] = 2.63}},
    ["rbxassetid://9343367876"] = {name = "Tundra Exploration Machine", prices = {["default"] = 2.1}},
    ["rbxassetid://7165482648"] = {name = "Speedboat", prices = {["default"] = 2.1}},
    ["rbxassetid://12719600101"] = {name = "Daisymobile", prices = {["default"] = 39.19}},
    ["rbxassetid://12792507038"] = {name = "Flower Truck", prices = {["default"] = 112.88}},
    ["rbxassetid://12917527253"] = {name = "Rabbit Helicopter", prices = {["default"] = 34.13}},
    ["rbxassetid://12996592079"] = {name = "Rose Petal Carriage", prices = {["default"] = 161.88}},
    ["rbxassetid://12996592010"] = {name = "Royal Crown Carriage", prices = {["default"] = 42.69}},
    ["rbxassetid://6504033423"] = {name = "Squirrel Car", prices = {["default"] = 5.09}},
    ["rbxassetid://6798176757"] = {name = "Standard Roller Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://6797010981"] = {name = "Standard Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://10224002323"] = {name = "Emperor's Chariot", prices = {["default"] = 9.24}},
    ["rbxassetid://10202931873"] = {name = "Orchid Racer", prices = {["default"] = 2.1}},
    ["rbxassetid://10202932215"] = {name = "Hovercraft", prices = {["default"] = 2.1}},
    ["rbxassetid://10224209770"] = {name = "Planetary Core Car", prices = {["default"] = 2.1}},
    ["rbxassetid://10203332627"] = {name = "Medieval Wagon", prices = {["default"] = 2.1}},
    ["rbxassetid://13607580379"] = {name = "Beach Buggy", prices = {["default"] = 3.68}},
    ["rbxassetid://13683681091"] = {name = "Beachgoer", prices = {["default"] = 6.45}},
    ["rbxassetid://13683679951"] = {name = "Crabby Cruiser", prices = {["default"] = 51.19}},
    ["rbxassetid://3579315827"] = {name = "Surfboard", prices = {["default"] = 2.1}},
    ["rbxassetid://3186425945"] = {name = "SUV", prices = {["default"] = 6.57}},
    ["rbxassetid://1614139188"] = {name = "Multi-Bike", prices = {["default"] = 2.1}},
    ["rbxassetid://8727492188"] = {name = "Black Cab", prices = {["default"] = 2.63}},
    ["rbxassetid://8727477150"] = {name = "Yellow Taxi Cab", prices = {["default"] = 19.22}},
    ["rbxassetid://2783002443"] = {name = "Tiffany", prices = {["default"] = 21.35}},
    ["rbxassetid://3206264796"] = {name = "Tiny Convertible", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671636"] = {name = "Unicorn Cycle", prices = {["default"] = 170.2}},
    ["rbxassetid://3142180107"] = {name = "Unicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://8859231299"] = {name = "Bicycle", prices = {["default"] = 2.1}},
    ["rbxassetid://9108506670"] = {name = "Family Car", prices = {["default"] = 2.1}},
    ["rbxassetid://8925104785"] = {name = "Gyrocopter", prices = {["default"] = 13.13}},
    ["rbxassetid://8859231666"] = {name = "Classic Helicopter", prices = {["default"] = 2.57}},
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
    ["rbxassetid://1256624956"] = {name = "White Snowboard", prices = {["default"] = 9.38}},
    ["rbxassetid://7165482807"] = {name = "Wing Trunk Car", prices = {["default"] = 14.44}},
    ["rbxassetid://8080952782"] = {name = "Festive Deliveries Present Truck", prices = {["default"] = 15.73}},
    ["rbxassetid://8190703270"] = {name = "Festive Deliveries Sleigh", prices = {["default"] = 7.54}},
    ["rbxassetid://7975097837"] = {name = "Festive Ice Skates", prices = {["default"] = 2.1}},
    ["rbxassetid://8190703329"] = {name = "Toy Rescue Helicopter", prices = {["default"] = 9.19}},
    ["rbxassetid://11697121962"] = {name = "Candy Snowmobile", prices = {["default"] = 8.95}},
    ["rbxassetid://11574949668"] = {name = "Giant Snowball", prices = {["default"] = 154.47}},
    ["rbxassetid://11764928443"] = {name = "Gingerbread Sleigh", prices = {["default"] = 55.13}},
    ["rbxassetid://11706055135"] = {name = "Husky Sled", prices = {["default"] = 28.34}},
    ["rbxassetid://11466900358"] = {name = "Icebreaker Ship", prices = {["default"] = 2.63}},
    ["rbxassetid://11768005537"] = {name = "Ice Plane", prices = {["default"] = 36.28}},
    ["rbxassetid://11706157454"] = {name = "Snowblower Toboggan", prices = {["default"] = 2.63}},
    ["rbxassetid://11582939967"] = {name = "Strawberry Shortcake Skates", prices = {["default"] = 11.82}},
    ["rbxassetid://11582928541"] = {name = "Strawberry Shortcake Unicycle", prices = {["default"] = 2.63}},
    ["rbxassetid://4797807321"] = {name = "Witch's Caravan", prices = {["default"] = 2.1}},
    ["rbxassetid://1509321524"] = {name = "Wood Scooter", prices = {["default"] = 6.91}},
    ["rbxassetid://1306899055"] = {name = "Wood Skateboard", prices = {["default"] = 12.21}},
    ["rbxassetid://4361544852"] = {name = "Airplane Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4797806115"] = {name = "Angelic Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671618"] = {name = "Anna Rattle", prices = {["default"] = 3.28}},
    ["rbxassetid://4712355837"] = {name = "Astro Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4115251996"] = {name = "Axe Rattle", prices = {["default"] = 4.9}},
    ["rbxassetid://2657667102"] = {name = "Balloon", prices = {["default"] = 57.73}},
    ["rbxassetid://3009779116"] = {name = "Balloons", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779170"] = {name = "Banana Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3009779233"] = {name = "Banana Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248143"] = {name = "Banjo", prices = {["default"] = 5.24}},
    ["rbxassetid://4470749845"] = {name = "Bauble Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468615"] = {name = "Briefcase Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://3486907018"] = {name = "Bubblegum Machine Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046064"] = {name = "Bunny Plush", prices = {["default"] = 14.44}},
    ["rbxassetid://4470749083"] = {name = "Candle", prices = {["default"] = 2.1}},
    ["rbxassetid://6710107927"] = {name = "Candy Cannon", prices = {["default"] = 6851.25}},
    ["rbxassetid://3082046250"] = {name = "Carrot Rattle", prices = {["default"] = 6.92}},
    ["rbxassetid://2408035756"] = {name = "Cat Plush", prices = {["default"] = 23.12}},
    ["rbxassetid://3009779289"] = {name = "Caticorn Rattle", prices = {["default"] = 2.63}},
    ["rbxassetid://3082047003"] = {name = "Chick Plush", prices = {["default"] = 31.48}},
    ["rbxassetid://3082046215"] = {name = "Chocolate Bunny Balloon", prices = {["default"] = 142.99}},
    ["rbxassetid://1257271764"] = {name = "Christmas Cat Rattle", prices = {["default"] = 3.94}},
    ["rbxassetid://1257273388"] = {name = "Christmas Doge Rattle", prices = {["default"] = 17.07}},
    ["rbxassetid://4470749153"] = {name = "Cookie Dough Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://10979219546"] = {name = "Cotton Candy Stand", prices = {["default"] = 6.56}},
    ["rbxassetid://4115248463"] = {name = "Creepy Balloon", prices = {["default"] = 2.33}},
    ["rbxassetid://2408035767"] = {name = "Croc Plush", prices = {["default"] = 2.51}},
    ["rbxassetid://4115248599"] = {name = "Crossbow Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468734"] = {name = "Cymbal Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://4822522594"] = {name = "Dandelion Propeller", prices = {["default"] = 5.2}},
    ["rbxassetid://4797806584"] = {name = "Didgeridoo", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779323"] = {name = "Donut Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3454109877"] = {name = "Donut Throw Toy", prices = {["default"] = 54.41}},
    ["rbxassetid://3486907555"] = {name = "Dragon Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779349"] = {name = "Duck Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3082046102"] = {name = "Easter Bunny Plush", prices = {["default"] = 8.58}},
    ["rbxassetid://1555803323"] = {name = "Egg Rattle", prices = {["default"] = 3.93}},
    ["rbxassetid://2408051109"] = {name = "Elephant Plush", prices = {["default"] = 3.89}},
    ["rbxassetid://4470750254"] = {name = "Elf Plush", prices = {["default"] = 4.29}},
    ["rbxassetid://2657668953"] = {name = "Elf Rattle", prices = {["default"] = 3.56}},
    ["rbxassetid://5882028408"] = {name = "Eyeball Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2408035763"] = {name = "Fancy Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052395"] = {name = "Fancy Umbrella", prices = {["default"] = 6.55}},
    ["rbxassetid://3009779377"] = {name = "Flower Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://2466291815"] = {name = "Flying Broomstick", prices = {["default"] = 3557.02}},
    ["rbxassetid://3454109803"] = {name = "Football Throw Toy", prices = {["default"] = 83.13}},
    ["rbxassetid://7368042855"] = {name = "Galaxy Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749638"] = {name = "Gift Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://1310513344"] = {name = "Glider", prices = {["default"] = 45.91}},
    ["rbxassetid://6936627177"] = {name = "Golden Maned Unicorn Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3142180004"] = {name = "Grappling Hook", prices = {["default"] = 3.03}},
    ["rbxassetid://3486907282"] = {name = "Griffin Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://1419098937"] = {name = "Heart Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://1419099271"] = {name = "Heart Plushie", prices = {["default"] = 31.5}},
    ["rbxassetid://2848331436"] = {name = "Heart Rattle", prices = {["default"] = 590.63}},
    ["rbxassetid://2657670910"] = {name = "Horse Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://3818347838"] = {name = "Hotdog Stand", prices = {["default"] = 3.93}},
    ["rbxassetid://4470749277"] = {name = "Ice Club Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779419"] = {name = "Ice Cream Plush", prices = {["default"] = 2.63}},
    ["rbxassetid://4361546643"] = {name = "Ice Cream Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749342"] = {name = "Ice Pick Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052390"] = {name = "Inflatable Sword", prices = {["default"] = 2.5}},
    ["rbxassetid://2408051119"] = {name = "Jackhammer", prices = {["default"] = 14.59}},
    ["rbxassetid://3486908136"] = {name = "Kangaroo Pogo", prices = {["default"] = 2.63}},
    ["rbxassetid://4822522509"] = {name = "Lavender Bundle", prices = {["default"] = 2.1}},
    ["rbxassetid://3523677453"] = {name = "Lemonade Stand", prices = {["default"] = 2.63}},
    ["rbxassetid://6475613071"] = {name = "Lime Slice Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051107"] = {name = "Llama Plush", prices = {["default"] = 9.18}},
    ["rbxassetid://4661940658"] = {name = "Magic House Door", prices = {["default"] = 20.77}},
    ["rbxassetid://3009779472"] = {name = "Marsh Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779496"] = {name = "Marsh Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099190"] = {name = "Monkey Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5057099046"] = {name = "Monkey Propeller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670913"] = {name = "Noob Balloon", prices = {["default"] = 3.92}},
    ["rbxassetid://3009779607"] = {name = "Octopus Plush", prices = {["default"] = 4.29}},
    ["rbxassetid://4470749788"] = {name = "Ornament Throw Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670921"] = {name = "Phoenix Plush", prices = {["default"] = 8.97}},
    ["rbxassetid://7368034465"] = {name = "Pink Cat Balloon", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544972"] = {name = "Plunger Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408051114"] = {name = "Puppy Plush", prices = {["default"] = 3.92}},
    ["rbxassetid://3082046011"] = {name = "Rabbit Rattle", prices = {["default"] = 3.34}},
    ["rbxassetid://2408055079"] = {name = "Rainbow Wand", prices = {["default"] = 3.29}},
    ["rbxassetid://4470749750"] = {name = "Reindeer Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://3009779583"] = {name = "Rocket Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4470749474"] = {name = "Santa Leash", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750189"] = {name = "Santa Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://5061468835"] = {name = "Scroll Ingredient", prices = {["default"] = 2.1}},
    ["rbxassetid://6475612857"] = {name = "Shuttle Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://5882028350"] = {name = "Skull Drum", prices = {["default"] = 6.09}},
    ["rbxassetid://4470749413"] = {name = "Sleigh Bells Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://6059308940"] = {name = "Snowball Launcher", prices = {["default"] = 2.1}},
    ["rbxassetid://2657671626"] = {name = "Snowman Plush", prices = {["default"] = 2.37}},
    ["rbxassetid://4470749691"] = {name = "Snowman Rattle", prices = {["default"] = 2.1}},
    ["rbxassetid://4470750120"] = {name = "Sock Chew Toy", prices = {["default"] = 2.1}},
    ["rbxassetid://2408052387"] = {name = "Squid Plush", prices = {["default"] = 3.94}},
    ["rbxassetid://5061468930"] = {name = "Staff Ingredient", prices = {["default"] = 11.46}},
    ["rbxassetid://6768659222"] = {name = "Standard Grappling Hook", prices = {["default"] = 2.1}},
    ["rbxassetid://2408055085"] = {name = "Starpower Wand", prices = {["default"] = 3.29}},
    ["rbxassetid://3009779638"] = {name = "Telescope Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4710374217"] = {name = "Tennis Ball", prices = {["default"] = 2.1}},
    ["rbxassetid://4464390422"] = {name = "Turkey Plush", prices = {["default"] = 2.1}},
    ["rbxassetid://3570154347"] = {name = "Unicorn Plush", prices = {["default"] = 524.98}},
    ["rbxassetid://2408055086"] = {name = "Wooden Pogo", prices = {["default"] = 2.1}},
    ["rbxassetid://4155284126"] = {name = "Zombie Buffalo Plush", prices = {["default"] = 57.16}},
    ["rbxassetid://4880426741"] = {name = "Adventurer's Hood", prices = {["default"] = 4.24}},
    ["rbxassetid://4880426585"] = {name = "Adventurer's Sword", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048254"] = {name = "Amber Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973461"] = {name = "Angel Wings", prices = {["default"] = 1085.21}},
    ["rbxassetid://6380734633"] = {name = "Antenna", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972567"] = {name = "Aviators", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973554"] = {name = "Bat Wings", prices = {["default"] = 9.17}},
    ["rbxassetid://6380843886"] = {name = "Bee Hive", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734557"] = {name = "Bee Wings", prices = {["default"] = 7.51}},
    ["rbxassetid://4849973352"] = {name = "Beret", prices = {["default"] = 2.1}},
    ["rbxassetid://5881347869"] = {name = "Bewitched Hat", prices = {["default"] = 3.92}},
    ["rbxassetid://5415514537"] = {name = "Black 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415514707"] = {name = "Black Boots", prices = {["default"] = 32.82}},
    ["rbxassetid://5415514845"] = {name = "Black Cozy Hood", prices = {["default"] = 3.93}},
    ["rbxassetid://5415515017"] = {name = "Black Designer Backpack", prices = {["default"] = 17.07}},
    ["rbxassetid://4849975075"] = {name = "Black Fedora", prices = {["default"] = 6.57}},
    ["rbxassetid://5415515284"] = {name = "Black Hightops", prices = {["default"] = 6.57}},
    ["rbxassetid://5415515507"] = {name = "Black Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426690"] = {name = "Black Scarf", prices = {["default"] = 10.71}},
    ["rbxassetid://5415515653"] = {name = "Black Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5444594385"] = {name = "Blue Butterfly Wings", prices = {["default"] = 32.69}},
    ["rbxassetid://4849980085"] = {name = "Blue Cat Ear Headphones", prices = {["default"] = 18.84}},
    ["rbxassetid://5415515800"] = {name = "Blue Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048365"] = {name = "Bone Wings", prices = {["default"] = 2.1}},
    ["rbxassetid://4880426624"] = {name = "Briefcase", prices = {["default"] = 2.1}},
    ["rbxassetid://6706595341"] = {name = "Bunny Ear Tiara", prices = {["default"] = 2.63}},
    ["rbxassetid://4849975457"] = {name = "Buttoned Ushanka", prices = {["default"] = 2.63}},
    ["rbxassetid://4849978837"] = {name = "Buzz Off! Skateboard", prices = {["default"] = 5.99}},
    ["rbxassetid://5415516304"] = {name = "Cassette", prices = {["default"] = 3.03}},
    ["rbxassetid://4849975557"] = {name = "Chef Hat", prices = {["default"] = 18.14}},
    ["rbxassetid://6380734302"] = {name = "Cherry Earrings", prices = {["default"] = 19.69}},
    ["rbxassetid://6706591422"] = {name = "Chick Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://6706592723"] = {name = "Chick Hat", prices = {["default"] = 6.92}},
    ["rbxassetid://4849975633"] = {name = "Chicken Hat", prices = {["default"] = 24.94}},
    ["rbxassetid://4849972658"] = {name = "Clout Goggles", prices = {["default"] = 2.63}},
    ["rbxassetid://4849975702"] = {name = "Conductor Hat", prices = {["default"] = 32.82}},
    ["rbxassetid://4936545219"] = {name = "Cutlass", prices = {["default"] = 2.1}},
    ["rbxassetid://4849972740"] = {name = "Cyborg Shades", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037745"] = {name = "Daisy Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7601648534"] = {name = "Eco Blue Reusable Bottle Backpack", prices = {["default"] = 11.81}},
    ["rbxassetid://7542826699"] = {name = "Eco Blue Solar Panel Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810947"] = {name = "Eco Brown Branch Headphones", prices = {["default"] = 5.16}},
    ["rbxassetid://7542815049"] = {name = "Eco Brown Hiking Backpack", prices = {["default"] = 15.67}},
    ["rbxassetid://7542816175"] = {name = "Eco Green Leaf Afro", prices = {["default"] = 2.1}},
    ["rbxassetid://7542816369"] = {name = "Eco Green Leaf Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://7542810810"] = {name = "Eco Orange Leaf Wings", prices = {["default"] = 2.63}},
    ["rbxassetid://7542820583"] = {name = "Eco Orange Maple Cape", prices = {["default"] = 6.4}},
    ["rbxassetid://7542810709"] = {name = "Eco Orange Maple Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://7542817978"] = {name = "Eco Orange Maple Leaf Scarf", prices = {["default"] = 2.63}},
    ["rbxassetid://7542823324"] = {name = "Eco Orange Pumpkin Eyepatch", prices = {["default"] = 5.15}},
    ["rbxassetid://7542824283"] = {name = "Eco Orange Pumpkin Pie Wings", prices = {["default"] = 33.08}},
    ["rbxassetid://7542813412"] = {name = "Eco Red Cranberry Branch Wings", prices = {["default"] = 32.49}},
    ["rbxassetid://7542821672"] = {name = "Eco Red Mushroom Hood", prices = {["default"] = 6.39}},
    ["rbxassetid://6706593596"] = {name = "Egg Barrette", prices = {["default"] = 2.1}},
    ["rbxassetid://6706594347"] = {name = "Egg Glasses", prices = {["default"] = 3.93}},
    ["rbxassetid://4850383048"] = {name = "Elf Hat", prices = {["default"] = 40.69}},
    ["rbxassetid://4849976006"] = {name = "Explorer Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495463"] = {name = "Eyepatch", prices = {["default"] = 8.87}},
    ["rbxassetid://6060998776"] = {name = "Festive Tree Hat", prices = {["default"] = 3.29}},
    ["rbxassetid://4853278462"] = {name = "Firey Aura", prices = {["default"] = 3.1}},
    ["rbxassetid://4849979365"] = {name = "First Aid Bag", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976218"] = {name = "Flamenco Hat", prices = {["default"] = 3.94}},
    ["rbxassetid://6437127230"] = {name = "Flower Collar", prices = {["default"] = 3.94}},
    ["rbxassetid://6380734218"] = {name = "Flower Crown", prices = {["default"] = 3.93}},
    ["rbxassetid://5415517076"] = {name = "Flowery Hair Bow", prices = {["default"] = 5.1}},
    ["rbxassetid://5726048455"] = {name = "Forgotten Flower", prices = {["default"] = 2.1}},
    ["rbxassetid://6380734014"] = {name = "Froggy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://6060998635"] = {name = "Fur Boots", prices = {["default"] = 15.04}},
    ["rbxassetid://5415517473"] = {name = "Gold Chain", prices = {["default"] = 71.27}},
    ["rbxassetid://5415517604"] = {name = "Gold Circle Glasses", prices = {["default"] = 3.6}},
    ["rbxassetid://5415517745"] = {name = "Gold Tiara", prices = {["default"] = 2.1}},
    ["rbxassetid://4849979471"] = {name = "Golden Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730894"] = {name = "Goth Shoes", prices = {["default"] = 91.7}},
    ["rbxassetid://4849976420"] = {name = "Green Lotus", prices = {["default"] = 10.5}},
    ["rbxassetid://7368039312"] = {name = "Growing Flower Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4489907389"] = {name = "Halo", prices = {["default"] = 1278.17}},
    ["rbxassetid://5444594659"] = {name = "Handheld", prices = {["default"] = 2.5}},
    ["rbxassetid://4849976512"] = {name = "Head Chef", prices = {["default"] = 177.84}},
    ["rbxassetid://5067924536"] = {name = "Head Tie", prices = {["default"] = 13.13}},
    ["rbxassetid://6404037642"] = {name = "Headband", prices = {["default"] = 5.92}},
    ["rbxassetid://4849979572"] = {name = "Headset", prices = {["default"] = 2.63}},
    ["rbxassetid://5415521592"] = {name = "Hoop Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991420"] = {name = "Ice Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991330"] = {name = "Ice Earrings", prices = {["default"] = 2.1}},
    ["rbxassetid://6060991245"] = {name = "Ice Wings", prices = {["default"] = 2.63}},
    ["rbxassetid://4849973617"] = {name = "Jade Moth Wings", prices = {["default"] = 5.25}},
    ["rbxassetid://4849979214"] = {name = "Jeff's Nametag", prices = {["default"] = 50.46}},
    ["rbxassetid://5415517859"] = {name = "Jetpack", prices = {["default"] = 4.62}},
    ["rbxassetid://5067924626"] = {name = "Kitsune Mask", prices = {["default"] = 3.39}},
    ["rbxassetid://4849973992"] = {name = "Lavender Scarf", prices = {["default"] = 2.1}},
    ["rbxassetid://6380730364"] = {name = "Leaf Wings", prices = {["default"] = 3.89}},
    ["rbxassetid://6380730271"] = {name = "Leprechaun Hat", prices = {["default"] = 2.63}},
    ["rbxassetid://4853278902"] = {name = "Luggage", prices = {["default"] = 2.1}},
    ["rbxassetid://5067924890"] = {name = "Monkey King Crown", prices = {["default"] = 27.56}},
    ["rbxassetid://4849977086"] = {name = "Monocle", prices = {["default"] = 5.97}},
    ["rbxassetid://4849979887"] = {name = "Moon Tome", prices = {["default"] = 6.2}},
    ["rbxassetid://4849976759"] = {name = "Morion", prices = {["default"] = 2.1}},
    ["rbxassetid://5726048545"] = {name = "Nautilus Shell Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://4849976912"] = {name = "Ninja Headband", prices = {["default"] = 2.21}},
    ["rbxassetid://6404037449"] = {name = "Orange Backpack", prices = {["default"] = 2.63}},
    ["rbxassetid://6380727237"] = {name = "Orange Glasses", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977244"] = {name = "Party Crown", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523249"] = {name = "Pearl Necklace", prices = {["default"] = 2.1}},
    ["rbxassetid://6380727177"] = {name = "Picnic Basket", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518324"] = {name = "Pink 5 Panel Cap", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518474"] = {name = "Pink Boots", prices = {["default"] = 13.11}},
    ["rbxassetid://5444594884"] = {name = "Pink Butterfly Wings", prices = {["default"] = 4.08}},
    ["rbxassetid://4849979637"] = {name = "Pink Cat Ear Headphones", prices = {["default"] = 55.49}},
    ["rbxassetid://5415518613"] = {name = "Pink Designer Backpack", prices = {["default"] = 5.76}},
    ["rbxassetid://4849972826"] = {name = "Pink Heart Glasses", prices = {["default"] = 84.32}},
    ["rbxassetid://5457768184"] = {name = "Pink Hightops", prices = {["default"] = 2.1}},
    ["rbxassetid://5415518811"] = {name = "Pink Instant Camera", prices = {["default"] = 3.61}},
    ["rbxassetid://4849977427"] = {name = "Pink Lotus", prices = {["default"] = 2.1}},
    ["rbxassetid://5415520296"] = {name = "Pink Sneakers", prices = {["default"] = 3.91}},
    ["rbxassetid://4849977514"] = {name = "Pirate Hat", prices = {["default"] = 3.86}},
    ["rbxassetid://5444711861"] = {name = "Platinum Tiara", prices = {["default"] = 25.62}},
    ["rbxassetid://4849977607"] = {name = "Propeller Hat", prices = {["default"] = 114.63}},
    ["rbxassetid://4849972928"] = {name = "Purple Heart Glasses", prices = {["default"] = 3.29}},
    ["rbxassetid://6380727007"] = {name = "Purple Masquerade Mask", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977695"] = {name = "Purple Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://6404037362"] = {name = "Rain Boots", prices = {["default"] = 59.07}},
    ["rbxassetid://5415520831"] = {name = "Rain Hat", prices = {["default"] = 3.62}},
    ["rbxassetid://7498079214"] = {name = "RB Battles Trophy Hat", prices = {["default"] = 2.1}},
    ["rbxassetid://4849977830"] = {name = "Red Beanie", prices = {["default"] = 2.1}},
    ["rbxassetid://6380847814"] = {name = "Red Masquerade Mask", prices = {["default"] = 6.41}},
    ["rbxassetid://5415520972"] = {name = "Red Purse", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521183"] = {name = "Red Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973276"] = {name = "Reindeer Antlers", prices = {["default"] = 3.29}},
    ["rbxassetid://4933495361"] = {name = "Respectful Mustache", prices = {["default"] = 96.13}},
    ["rbxassetid://8151013513"] = {name = "RGB Headset", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978102"] = {name = "Rose", prices = {["default"] = 2.1}},
    ["rbxassetid://4933495425"] = {name = "Ruff", prices = {["default"] = 21.34}},
    ["rbxassetid://4850382817"] = {name = "Santa Hat", prices = {["default"] = 213.32}},
    ["rbxassetid://5881348094"] = {name = "Scythe", prices = {["default"] = 2.1}},
    ["rbxassetid://4853278537"] = {name = "Shadow Aura", prices = {["default"] = 90.48}},
    ["rbxassetid://4849980009"] = {name = "Shadow Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://4849973681"] = {name = "Shadow Wings", prices = {["default"] = 94.5}},
    ["rbxassetid://4849972466"] = {name = "Shark Fin", prices = {["default"] = 3.94}},
    ["rbxassetid://4849973100"] = {name = "Shuriken", prices = {["default"] = 2.1}},
    ["rbxassetid://5415521379"] = {name = "Silver Chain", prices = {["default"] = 11.43}},
    ["rbxassetid://4849974099"] = {name = "Skeleton Shell", prices = {["default"] = 2.63}},
    ["rbxassetid://4849974434"] = {name = "Spike Collar", prices = {["default"] = 15.37}},
    ["rbxassetid://6380723429"] = {name = "Strawberry Hat", prices = {["default"] = 89.29}},
    ["rbxassetid://4849975162"] = {name = "Sun Tome", prices = {["default"] = 2.37}},
    ["rbxassetid://4849976090"] = {name = "Sushi Skateboard", prices = {["default"] = 37.35}},
    ["rbxassetid://4849976985"] = {name = "Turtle Shell", prices = {["default"] = 2.1}},
    ["rbxassetid://4849978035"] = {name = "Watermelon Backpack", prices = {["default"] = 9.18}},
    ["rbxassetid://5415522308"] = {name = "White Designer Backpack", prices = {["default"] = 16.01}},
    ["rbxassetid://5415522533"] = {name = "White Purse", prices = {["default"] = 2.63}},
    ["rbxassetid://4849979019"] = {name = "Windup Key", prices = {["default"] = 8.81}},
    ["rbxassetid://4849977314"] = {name = "Witch Hat", prices = {["default"] = 4.56}},
    ["rbxassetid://4849978608"] = {name = "Wizard Hat", prices = {["default"] = 3.73}},
    ["rbxassetid://5415522859"] = {name = "Yellow Designer Backpack", prices = {["default"] = 2.1}},
    ["rbxassetid://5415522973"] = {name = "Yellow Instant Camera", prices = {["default"] = 2.1}},
    ["rbxassetid://5415523115"] = {name = "Yellow Sneakers", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277758"] = {name = "Airplane Stroller", prices = {["default"] = 27.57}},
    ["rbxassetid://2657667120"] = {name = "Baby Basket Stroller", prices = {["default"] = 51.14}},
    ["rbxassetid://2761277454"] = {name = "Balloon Stroller", prices = {["default"] = 3.15}},
    ["rbxassetid://3009779202"] = {name = "Banana Stroller", prices = {["default"] = 3.82}},
    ["rbxassetid://3082046286"] = {name = "Bunny Stroller", prices = {["default"] = 36.74}},
    ["rbxassetid://3009779260"] = {name = "Cannon Stroller", prices = {["default"] = 3.5}},
    ["rbxassetid://3269748269"] = {name = "Car Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://6475616233"] = {name = "Catapult Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4115248341"] = {name = "Cauldron Stroller", prices = {["default"] = 5.99}},
    ["rbxassetid://2408051111"] = {name = "Cradle Stroller", prices = {["default"] = 52.5}},
    ["rbxassetid://4361544460"] = {name = "Crate Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://3486905775"] = {name = "Dog House Stroller", prices = {["default"] = 4.62}},
    ["rbxassetid://1408016951"] = {name = "Double Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://1406692267"] = {name = "Droplet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277656"] = {name = "Duck Stroller", prices = {["default"] = 45.91}},
    ["rbxassetid://3082046174"] = {name = "Easter Egg Stroller", prices = {["default"] = 38.17}},
    ["rbxassetid://2761277703"] = {name = "Egg Stroller", prices = {["default"] = 2088.36}},
    ["rbxassetid://4822522123"] = {name = "Flower Stroller", prices = {["default"] = 9.97}},
    ["rbxassetid://3009779395"] = {name = "French Fries Stroller", prices = {["default"] = 9.19}},
    ["rbxassetid://3082046130"] = {name = "Half Egg Stroller", prices = {["default"] = 28.88}},
    ["rbxassetid://3486906113"] = {name = "Hatched Egg Stroller", prices = {["default"] = 2.63}},
    ["rbxassetid://2848462165"] = {name = "Heart Stroller", prices = {["default"] = 196.88}},
    ["rbxassetid://6475613319"] = {name = "High Heel Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6967530077"] = {name = "Hover Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670917"] = {name = "Ice Cream Stroller", prices = {["default"] = 25.6}},
    ["rbxassetid://3486906383"] = {name = "Kangaroo Stroller", prices = {["default"] = 7.87}},
    ["rbxassetid://7368046225"] = {name = "Lunar Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936630605"] = {name = "Magic Carpet Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936629525"] = {name = "Magic Moon Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6309085791"] = {name = "Palanquin Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936631399"] = {name = "Pelican Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2657670918"] = {name = "Pizza Stroller", prices = {["default"] = 13.54}},
    ["rbxassetid://3009779443"] = {name = "Popsicle Stroller", prices = {["default"] = 7.88}},
    ["rbxassetid://6936628317"] = {name = "Princess Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://5882036757"] = {name = "Pumpkin Stroller", prices = {["default"] = 3.93}},
    ["rbxassetid://2408052388"] = {name = "Quad Stroller", prices = {["default"] = 303.07}},
    ["rbxassetid://2408035750"] = {name = "Race Car Stroller", prices = {["default"] = 62.95}},
    ["rbxassetid://6710108407"] = {name = "Rainbow Stroller", prices = {["default"] = 60.25}},
    ["rbxassetid://4470748252"] = {name = "Reindeer Stroller", prices = {["default"] = 6.56}},
    ["rbxassetid://8526099597"] = {name = "RGB Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2981204560"] = {name = "Rocket Ship Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://13986982302"] = {name = "Shopping Cart Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://6936628967"] = {name = "Teacup Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2982964426"] = {name = "Throne Stroller", prices = {["default"] = 6.57}},
    ["rbxassetid://2657671637"] = {name = "Trike Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://4361544584"] = {name = "Triple Stroller", prices = {["default"] = 2.1}},
    ["rbxassetid://2761277803"] = {name = "Unicorn Stroller", prices = {["default"] = 78.75}},
    ["rbxassetid://2466291803"] = {name = "Vampire Stroller", prices = {["default"] = 94.98}},
    ["rbxassetid://3066606234"] = {name = "Wheelbarrow Stroller", prices = {["default"] = 2.37}},
    ["rbxassetid://113061955717247"] = {name = "Admin Abuse Box", prices = {["default"] = 2.1}},
    ["rbxassetid://5888839551"] = {name = "Bat Box", prices = {["default"] = 47.11}},
    ["rbxassetid://4510471983"] = {name = "Golden Gift", prices = {["default"] = 1246.88}},
    ["rbxassetid://5057100696"] = {name = "Monkey Box", prices = {["default"] = 187.11}},
    ["rbxassetid://6240246974"] = {name = "Ox Box", prices = {["default"] = 6.57}},
    ["rbxassetid://5067925110"] = {name = "Premium Monkey Box", prices = {["default"] = 2276.08}},
    ["rbxassetid://4621220017"] = {name = "Rat Box", prices = {["default"] = 459.38}},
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